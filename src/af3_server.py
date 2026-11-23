"""Helpers for reading AlphaFold Server ZIP archives.

Keeps ZIP parsing out of notebooks so the manuscript workflow uses one
implementation for model detection, PAE, metadata, and structures.
"""
from __future__ import annotations

from io import StringIO
from pathlib import Path
import json
import re
import zipfile

import numpy as np
from Bio.PDB import MMCIFParser


def detect_models(zip_file):
    """Return (job_name, sorted_model_indices) from *_full_data_N.json files."""
    zip_file = Path(zip_file)
    with zipfile.ZipFile(zip_file) as zf:
        names = [Path(name).name for name in zf.namelist()]

    pattern = re.compile(r"^(.*)_full_data_(\d+)\.json$")
    hits = [(m.group(1), int(m.group(2))) for name in names if (m := pattern.match(name))]
    if not hits:
        raise ValueError(f"No *_full_data_N.json files found in {zip_file}")

    jobs = sorted({job for job, _ in hits})
    if len(jobs) != 1:
        raise ValueError(f"Expected one AlphaFold Server job, found {jobs}")

    job = jobs[0]
    return job, sorted(i for j, i in hits if j == job)


def load_model(zip_file, job_name, model_index):
    """Load PAE, contact probabilities, token mapping, and confidence summary."""
    full_name = f"{job_name}_full_data_{model_index}.json"
    summary_name = f"{job_name}_summary_confidences_{model_index}.json"

    with zipfile.ZipFile(zip_file) as zf:
        with zf.open(full_name) as handle:
            full = json.load(handle)
        with zf.open(summary_name) as handle:
            summary = json.load(handle)

    pae_key = "pae" if "pae" in full else "full_pae" if "full_pae" in full else None
    if pae_key is None:
        raise KeyError(f"No PAE matrix found in {full_name}")

    return {
        "model": int(model_index),
        "pae": np.asarray(full[pae_key], dtype=float),
        "contact_probs": np.asarray(full.get("contact_probs"), dtype=float)
            if full.get("contact_probs") is not None else None,
        "token_chain_ids": np.asarray(full["token_chain_ids"], dtype=str),
        "token_res_ids": np.asarray(full["token_res_ids"]),
        "summary": summary,
    }


def load_all_models(zip_file):
    """Detect and load every sampled model in one AlphaFold Server ZIP."""
    job_name, indices = detect_models(zip_file)
    return job_name, [load_model(zip_file, job_name, i) for i in indices]


def _find_cif_member(zf, job_name, model_index):
    """Locate a model CIF while tolerating minor AlphaFold Server naming changes."""
    basenames = {Path(name).name: name for name in zf.namelist()}
    exact = [
        f"{job_name}_model_{model_index}.cif",
        f"{job_name}_model_{model_index}.mmcif",
    ]
    for name in exact:
        if name in basenames:
            return basenames[name]

    patterns = [
        re.compile(rf"^{re.escape(job_name)}.*model[_-]?{model_index}\.cif$", re.I),
        re.compile(rf".*model[_-]?{model_index}\.cif$", re.I),
    ]
    for pattern in patterns:
        matches = [original for base, original in basenames.items() if pattern.match(base)]
        if len(matches) == 1:
            return matches[0]

    raise FileNotFoundError(
        f"Could not identify the CIF for model {model_index}. "
        "Inspect ZIP member names if AlphaFold Server changed its naming convention."
    )


def load_structure(zip_file, job_name, model_index, structure_id=None):
    """Read one AF3 model structure directly from the ZIP without manual extraction."""
    with zipfile.ZipFile(zip_file) as zf:
        member = _find_cif_member(zf, job_name, model_index)
        text = zf.read(member).decode("utf-8")

    parser = MMCIFParser(QUIET=True)
    return parser.get_structure(
        structure_id or f"{job_name}_model_{model_index}",
        StringIO(text),
    )
