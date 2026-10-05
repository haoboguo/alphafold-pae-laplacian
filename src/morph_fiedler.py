import copy
from pathlib import Path

import numpy as np
from Bio.PDB import PDBParser, PDBIO
from Bio.PDB.Polypeptide import is_aa

from load_pae import load_pae
from build_laplacian import pae_to_affinity, normalized_laplacian


def load_structure_residues(pdb_file, chain_id=None):
    """
    Load structure and return a list of amino-acid residues
    that contain a CA atom.
    """
    parser = PDBParser(QUIET=True)
    structure = parser.get_structure("af_model", pdb_file)

    model = next(structure.get_models())

    residues = []

    for chain in model:
        if chain_id is not None and chain.id != chain_id:
            continue

        for residue in chain:
            if is_aa(residue, standard=True) and "CA" in residue:
                residues.append(residue)

    return structure, residues


def get_ca_coords(residues):
    """
    Return Nx3 array of CA coordinates.
    """
    coords = np.array([res["CA"].coord for res in residues], dtype=float)
    return coords


def compute_fiedler_vector(pae_json, sigma=5.0):
    """
    Compute the Fiedler vector from PAE.
    """
    pae = load_pae(pae_json)
    W = pae_to_affinity(pae, sigma=sigma)
    Lnorm = normalized_laplacian(W)

    eigvals, eigvecs = np.linalg.eigh(Lnorm)

    fiedler = eigvecs[:, 1]

    return eigvals, eigvecs, fiedler


def build_cartesian_displacements(fiedler, ca_coords):
    """
    Convert the scalar Fiedler vector into a 3D displacement field.

    Strategy:
    - split residues by sign of Fiedler vector
    - define axis between the two domain centroids
    - move residues along that axis with amplitude proportional to Fiedler value
    """

    # Normalize to max absolute value = 1
    f = fiedler / np.max(np.abs(fiedler))

    domain_neg = f < 0
    domain_pos = f >= 0

    if domain_neg.sum() == 0 or domain_pos.sum() == 0:
        raise ValueError("Fiedler vector does not split residues into two groups.")

    centroid_neg = ca_coords[domain_neg].mean(axis=0)
    centroid_pos = ca_coords[domain_pos].mean(axis=0)

    axis = centroid_pos - centroid_neg
    axis /= np.linalg.norm(axis)

    # Residue displacement vectors
    disp = f[:, None] * axis[None, :]

    # Remove mean displacement so the whole protein does not drift
    disp -= disp.mean(axis=0, keepdims=True)

    return disp, axis, centroid_neg, centroid_pos


def apply_displacements_to_structure(structure, displacement_per_residue, scale=1.0):
    """
    Return a new structure in which each residue is displaced
    by scale * displacement_per_residue[i].
    """
    new_structure = copy.deepcopy(structure)

    model = next(new_structure.get_models())

    new_residues = []
    for chain in model:
        for residue in chain:
            if is_aa(residue, standard=True) and "CA" in residue:
                new_residues.append(residue)

    if len(new_residues) != len(displacement_per_residue):
        raise ValueError("Residue count mismatch between structure and displacement field.")

    for residue, dxyz in zip(new_residues, displacement_per_residue):
        shift = scale * dxyz
        for atom in residue:
            atom.coord = atom.coord + shift

    return new_structure


def save_structure(structure, filename):
    io = PDBIO()
    io.set_structure(structure)
    io.save(str(filename))


def main():
    pdb_file = "data/AF-Q9Y223-F1-model_v6.pdb"
    pae_file = "data/AF-Q9Y223-F1-predicted_aligned_error_v6.json"

    sigma = 5.0
    amplitude = 8.0   # overall motion scale in Å
    n_frames = 11

    outdir = Path("results/fiedler_morph_sigma5")
    outdir.mkdir(parents=True, exist_ok=True)

    structure, residues = load_structure_residues(pdb_file)
    ca_coords = get_ca_coords(residues)

    eigvals, eigvecs, fiedler = compute_fiedler_vector(pae_file, sigma=sigma)

    if len(fiedler) != len(residues):
        raise ValueError(
            f"Length mismatch: Fiedler vector has {len(fiedler)} elements, "
            f"but structure has {len(residues)} residues."
        )

    disp, axis, centroid_neg, centroid_pos = build_cartesian_displacements(
        fiedler,
        ca_coords
    )

    np.savetxt(outdir / "fiedler_vector.txt", fiedler)
    np.savetxt(outdir / "displacement_vectors.txt", disp)

    print("lambda2 =", eigvals[1])
    print("lambda3 =", eigvals[2])
    print("Domain axis =", axis)
    print("Writing frames to:", outdir)

    # Generate frames from -1 to +1
    scales = np.linspace(-1.0, 1.0, n_frames)

    for i, s in enumerate(scales):
        new_structure = apply_displacements_to_structure(
            structure,
            amplitude * disp,
            scale=s
        )

        outfile = outdir / f"Q9Y223_fiedler_frame_{i:02d}.pdb"
        save_structure(new_structure, outfile)

        print(f"Saved {outfile}")


if __name__ == "__main__":
    main()
