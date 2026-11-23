"""Shared spectral helpers for PAE-derived graph analysis."""

import numpy as np
from scipy.linalg import eigh

from .operators import gaussian_coupling, normalized_laplacian


def pae_laplacian(pae, sigma=5.0):
    w = gaussian_coupling(pae, sigma=sigma, symmetrize=True)
    return w, normalized_laplacian(w)


def lowest_modes(laplacian, n_modes=8):
    n_modes = min(int(n_modes), laplacian.shape[0])
    evals, evecs = eigh(
        laplacian,
        subset_by_index=[0, n_modes - 1],
        driver="evr",
    )
    order = np.argsort(evals)
    return evals[order], evecs[:, order]


def chain_participation(vector, chain_ids):
    chain_ids = np.asarray(chain_ids)
    return {
        str(chain): float(np.sum(vector[chain_ids == chain] ** 2))
        for chain in dict.fromkeys(chain_ids.tolist())
    }


def largest_adjacent_gap(values, start_index=1):
    """Return the largest adjacent gap after start_index (0-based)."""
    v = np.asarray(values, dtype=float)
    gaps = np.diff(v)
    if start_index >= len(gaps):
        return None
    i = start_index + int(np.argmax(gaps[start_index:]))
    return {
        "after_index_0based": i,
        "gap": float(gaps[i]),
        "before": float(v[i]),
        "after": float(v[i + 1]),
    }
