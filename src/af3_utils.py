"""Shared AlphaFold3 ZIP and structure helpers for manuscript notebooks."""

from copy import deepcopy
from pathlib import Path
import io
import json
import re
import zipfile

import numpy as np
from Bio.PDB import MMCIFParser, PDBIO


def detect_af3_files(zip_path):
    """Return model ids and matching full-data/CIF members from an AF3 server ZIP."""
    with zipfile.ZipFile(zip_path) as z:
        names = z.namelist()

    full_data, cif_files = {}, {}
    for name in names:
        base = Path(name).name
        m = re.search(r"_full_data_(\d+)\.json$", base)
        if m:
            full_data[int(m.group(1))] = name
        m = re.search(r"_model_(\d+)\.cif$", base)
        if m:
            cif_files[int(m.group(1))] = name

    model_ids = sorted(set(full_data) & set(cif_files))
    if not model_ids:
        raise RuntimeError("No matching AF3 full_data/model CIF pairs found.")
    return model_ids, full_data, cif_files


def load_full_data_from_zip(zip_path, member):
    with zipfile.ZipFile(zip_path) as z:
        with z.open(member) as f:
            return json.load(f)


def load_cif_from_zip(zip_path, member, structure_id="af3"):
    with zipfile.ZipFile(zip_path) as z:
        cif_text = z.read(member).decode("utf-8")
    parser = MMCIFParser(QUIET=True)
    return parser.get_structure(structure_id, io.StringIO(cif_text))


def protein_residues(chain):
    return [r for r in chain.get_residues() if r.id[0] == " "]


def heavy_atom_xyz(residue):
    return np.array([
        atom.coord
        for atom in residue.get_atoms()
        if (atom.element or "").strip().upper() != "H"
    ], dtype=float)


def heavy_atom_center(entity):
    xyz = [
        atom.coord
        for atom in entity.get_atoms()
        if (atom.element or "").strip().upper() != "H"
    ]
    return np.asarray(xyz, dtype=float).mean(axis=0)


def build_token_lookup(chain_ids, res_ids):
    return {(str(c), int(r)): i for i, (c, r) in enumerate(zip(chain_ids, res_ids))}


def residue_token_mapping(chain, chain_ids, res_ids):
    residues = protein_residues(chain)
    lookup = build_token_lookup(chain_ids, res_ids)
    exact = [lookup.get((chain.id, int(r.id[1]))) for r in residues]
    if all(x is not None for x in exact):
        return residues, exact

    idx = np.where(np.asarray(chain_ids) == chain.id)[0]
    if len(idx) == len(residues):
        return residues, list(idx)

    raise ValueError(f"Could not map chain {chain.id} to AF3 tokens.")


def assign_residue_values_to_bfactors(structure, chain_ids, res_ids, values, scale=100.0):
    s = deepcopy(structure)
    model = next(s.get_models())
    m = max(float(np.max(np.abs(values))), 1e-12)

    for chain in model:
        if chain.id not in set(chain_ids):
            continue
        residues, mapping = residue_token_mapping(chain, chain_ids, res_ids)
        for res, idx in zip(residues, mapping):
            beta = scale * float(values[idx]) / m
            for atom in res.get_atoms():
                atom.set_bfactor(beta)
    return s


def residue_level_radial_morph(structure, chain_ids, res_ids, values, frame_scale, amplitude_A=8.0):
    """Visualization-only pseudo-morph driven by a scalar graph mode."""
    s = deepcopy(structure)
    model = next(s.get_models())
    center = heavy_atom_center(model)
    m = max(float(np.max(np.abs(values))), 1e-12)

    for chain in model:
        if chain.id not in set(chain_ids):
            continue
        residues, mapping = residue_token_mapping(chain, chain_ids, res_ids)
        for res, idx in zip(residues, mapping):
            rc = heavy_atom_center(res)
            radial = rc - center
            norm = np.linalg.norm(radial)
            if norm == 0:
                continue
            disp = frame_scale * amplitude_A * float(values[idx]) / m * radial / norm
            for atom in res.get_atoms():
                atom.coord = atom.coord + disp
    return s


def write_pdb(structure, path):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    io_writer = PDBIO()
    io_writer.set_structure(structure)
    io_writer.save(str(path))


def write_vmd_morph_loader(files, tcl_file):
    files = [Path(f) for f in files]
    script = f"mol new {files[0]} type pdb waitfor all\n"
    for f in files[1:]:
        script += f"mol addfile {f} type pdb waitfor all\n"
    Path(tcl_file).write_text(script)
