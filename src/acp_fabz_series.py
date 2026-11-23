"""Shared ACP–FabZ stoichiometry helpers for manuscript notebooks.

The goal is to keep AF3 archive parsing, chain classification, and the
PAE->Gaussian-coupling->normalized-Laplacian calculation in one place.
Notebook-specific biological summaries and plots should remain in the
manuscript notebooks.
"""
from __future__ import annotations

from pathlib import Path

import numpy as np

try:
    from .af3_server import detect_models, load_model, load_structure
    from .operators import gaussian_coupling, normalized_laplacian, symmetrize_pae
except ImportError:  # notebook / direct src-on-sys.path use
    from af3_server import detect_models, load_model, load_structure
    from operators import gaussian_coupling, normalized_laplacian, symmetrize_pae


def protein_residues(chain):
    """Standard amino-acid residues in one Biopython chain."""
    return [res for res in chain.get_residues() if res.id[0] == " "]


def classify_protein_chains(structure, acp_max_length=100):
    """Classify short chains as ACP and longer chains as FabZ.

    This reproduces the manuscript's existing ACP/FabZ convention and is
    intentionally system-specific rather than a general protein classifier.
    """
    model = next(structure.get_models())
    chain_lengths = {
        chain.id: len(protein_residues(chain))
        for chain in model
        if len(protein_residues(chain)) > 0
    }
    acp_chains = [cid for cid, n in chain_lengths.items() if n < acp_max_length]
    fabz_chains = [cid for cid, n in chain_lengths.items() if n >= acp_max_length]
    return chain_lengths, acp_chains, fabz_chains


def inspect_af3_zip(zip_path, acp_max_length=100):
    """Inspect one AF3 ZIP and return model IDs plus ACP/FabZ chain metadata."""
    zip_path = Path(zip_path)
    job_name, model_ids = detect_models(zip_path)
    if not model_ids:
        return None

    structure = load_structure(
        zip_path,
        job_name,
        model_ids[0],
        structure_id=f"{job_name}_probe",
    )
    chain_lengths, acp_chains, fabz_chains = classify_protein_chains(
        structure,
        acp_max_length=acp_max_length,
    )
    return {
        "zip_path": zip_path,
        "job_name": job_name,
        "model_ids": model_ids,
        "chain_lengths": chain_lengths,
        "acp_chains": acp_chains,
        "fabz_chains": fabz_chains,
    }


def discover_equal_stoichiometry_series(
    data_dir="data",
    min_size=1,
    max_size=6,
    acp_max_length=100,
):
    """Auto-detect the first ACP_n:FabZ_n archive for each requested size."""
    data_dir = Path(data_dir)
    series = {}

    for zip_path in sorted(data_dir.glob("*.zip")):
        try:
            info = inspect_af3_zip(zip_path, acp_max_length=acp_max_length)
        except Exception:
            continue
        if info is None:
            continue

        n_acp = len(info["acp_chains"])
        n_fabz = len(info["fabz_chains"])
        if n_acp == n_fabz and min_size <= n_acp <= max_size:
            series.setdefault(n_acp, info)

    missing = [n for n in range(min_size, max_size + 1) if n not in series]
    if missing:
        raise RuntimeError(
            "Could not auto-detect ACP:FabZ AF3 ZIPs for stoichiometries: "
            + ", ".join(f"{n}:{n}" for n in missing)
        )
    return series


def pae_graph_from_model(system_info, model_id, sigma=5.0):
    """Load one AF3 model and build the shared symmetric PAE graph."""
    model = load_model(
        system_info["zip_path"],
        system_info["job_name"],
        model_id,
    )
    pae = np.asarray(model["pae"], dtype=float)
    pae_sym = symmetrize_pae(pae)
    weights = gaussian_coupling(
        pae_sym,
        sigma=sigma,
        symmetrize=False,
        zero_diagonal=True,
    )
    laplacian = normalized_laplacian(weights)

    return {
        **model,
        "pae_sym": pae_sym,
        "W": weights,
        "L": laplacian,
    }


def structure_model(system_info, model_id):
    """Return the first Biopython model from one AF3 structure."""
    structure = load_structure(
        system_info["zip_path"],
        system_info["job_name"],
        model_id,
        structure_id=f"{system_info['job_name']}_m{model_id}",
    )
    return next(structure.get_models())
