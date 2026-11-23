"""Shared structural-interface helpers for ACP–FabZ manuscript analyses."""

import numpy as np
from scipy.spatial import cKDTree

from .af3_utils import (
    heavy_atom_xyz,
    load_cif_from_zip,
    load_full_data_from_zip,
    protein_residues,
)


def structure_model_from_zip(system_info, model_id):
    structure = load_cif_from_zip(
        system_info["zip_path"],
        system_info["cif_files"][model_id],
        structure_id=f"m{model_id}",
    )
    return next(structure.get_models())


def residue_records_for_chains(model, chain_ids):
    records = []
    for chain_id in chain_ids:
        for residue in protein_residues(model[chain_id]):
            coords = heavy_atom_xyz(residue)
            if len(coords) == 0:
                continue
            records.append({
                "chain": chain_id,
                "resid": int(residue.id[1]),
                "resname": residue.resname,
                "coords": coords,
            })
    return records


def gcc_contacts_for_model(system_info, model_id, cutoff=3.5):
    """Return unique ACP–FabZ residue pairs with any heavy-atom distance < cutoff."""
    model = structure_model_from_zip(system_info, model_id)
    acp_records = residue_records_for_chains(model, system_info["acp_chains"])
    fabz_records = residue_records_for_chains(model, system_info["fabz_chains"])

    fabz_atom_coords = []
    fabz_atom_owner = []
    for j, rec in enumerate(fabz_records):
        for xyz in rec["coords"]:
            fabz_atom_coords.append(xyz)
            fabz_atom_owner.append(j)

    if not fabz_atom_coords:
        return []

    tree = cKDTree(np.asarray(fabz_atom_coords, dtype=float))
    contacts = set()

    for acp_rec in acp_records:
        hit_lists = tree.query_ball_point(acp_rec["coords"], r=cutoff)
        partner_residue_indices = {
            fabz_atom_owner[atom_idx]
            for hits in hit_lists
            for atom_idx in hits
        }
        for j in partner_residue_indices:
            f = fabz_records[j]
            contacts.add((
                acp_rec["chain"],
                acp_rec["resid"],
                acp_rec["resname"],
                f["chain"],
                f["resid"],
                f["resname"],
            ))

    return sorted(contacts)


def load_contact_data(system_info, model_id):
    """Load AF3 expected-contact probabilities and token annotations."""
    data = load_full_data_from_zip(
        system_info["zip_path"],
        system_info["full_data_files"][model_id],
    )
    if "contact_probs" not in data:
        raise KeyError(
            f"'contact_probs' not present. Keys include: {list(data.keys())[:20]}"
        )
    return (
        np.asarray(data["contact_probs"], dtype=float),
        np.asarray(data["token_chain_ids"], dtype=str),
        np.asarray(data["token_res_ids"], dtype=int),
    )
