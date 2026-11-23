"""Export V2/Fiedler-coordinate snapshots as PDB files."""
from __future__ import annotations

import copy
from pathlib import Path

import numpy as np
from Bio.PDB import PDBIO
from Bio.PDB.Polypeptide import is_aa

try:
    from .operators import gaussian_coupling, normalized_laplacian
except ImportError:
    from operators import gaussian_coupling, normalized_laplacian


def protein_residues(structure):
    """Residues represented by CA atoms, in structure order."""
    model = next(structure.get_models())
    return [
        residue
        for chain in model
        for residue in chain
        if is_aa(residue, standard=True) and "CA" in residue
    ]


def fiedler_from_pae(pae, sigma=5.0):
    """Return eigenvalues, eigenvectors, and V2 for symmetric Gaussian PAE graph."""
    weights = gaussian_coupling(pae, sigma=sigma, symmetrize=True)
    lap = normalized_laplacian(weights)
    eigvals, eigvecs = np.linalg.eigh(lap)
    return eigvals, eigvecs, eigvecs[:, 1].copy()


def scalar_mode_to_cartesian(v2, ca_coords):
    """Map scalar V2 onto the axis connecting its negative/positive centroids."""
    v = np.asarray(v2, dtype=float)
    v = v / np.max(np.abs(v))

    neg = v < 0
    pos = ~neg
    if not neg.any() or not pos.any():
        raise ValueError("V2 does not separate residues into two sign groups.")

    axis = ca_coords[pos].mean(axis=0) - ca_coords[neg].mean(axis=0)
    norm = np.linalg.norm(axis)
    if norm == 0:
        raise ValueError("V2 sign-group centroids coincide; displacement axis is undefined.")
    axis /= norm

    disp = v[:, None] * axis[None, :]
    disp -= disp.mean(axis=0, keepdims=True)
    return disp, axis


def displaced_structure(structure, displacement, scale):
    """Deep-copy a structure and translate every atom residue-wise."""
    new_structure = copy.deepcopy(structure)
    residues = protein_residues(new_structure)
    if len(residues) != len(displacement):
        raise ValueError(
            f"Structure has {len(residues)} CA residues but mode has "
            f"{len(displacement)} elements."
        )

    for residue, vector in zip(residues, displacement):
        shift = scale * vector
        for atom in residue:
            atom.coord = atom.coord + shift
    return new_structure


def export_v2_snapshots(
    structure,
    pae,
    outdir,
    prefix,
    sigma=5.0,
    amplitude=8.0,
    n_frames=11,
):
    """Write a symmetric sequence of PDB snapshots along V2.

    Frames span -amplitude ... +amplitude.  The middle frame is the original
    coordinates (apart from serialization), which makes comparisons easy.
    """
    outdir = Path(outdir)
    outdir.mkdir(parents=True, exist_ok=True)

    residues = protein_residues(structure)
    coords = np.asarray([r["CA"].coord for r in residues], dtype=float)

    eigvals, eigvecs, v2 = fiedler_from_pae(pae, sigma=sigma)
    if len(v2) != len(residues):
        raise ValueError(
            f"PAE/V2 length {len(v2)} does not match CA-residue count {len(residues)}."
        )

    displacement, axis = scalar_mode_to_cartesian(v2, coords)
    np.savetxt(outdir / f"{prefix}_v2.txt", v2)
    np.savetxt(outdir / f"{prefix}_v2_cartesian_unit.txt", displacement)

    scales = np.linspace(-float(amplitude), float(amplitude), int(n_frames))
    written = []
    for frame, scale in enumerate(scales):
        moved = displaced_structure(structure, displacement, scale)
        path = outdir / f"{prefix}_v2_frame_{frame:02d}.pdb"
        writer = PDBIO()
        writer.set_structure(moved)
        writer.save(str(path))
        written.append(path)

    return {
        "eigvals": eigvals,
        "eigvecs": eigvecs,
        "v2": v2,
        "axis": axis,
        "files": written,
    }
