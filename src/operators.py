"""PAE-derived matrix and graph operators used by the manuscript workflow.

The module deliberately separates raw uncertainty representations from
uncertainty-to-coupling transforms so that symmetrization and nonlinear
mapping can be tested independently.
"""

import numpy as np


def symmetrize_pae(pae):
    """Return (PAE + PAE.T) / 2 as a float array."""
    p = np.asarray(pae, dtype=float)
    return 0.5 * (p + p.T)


def gaussian_coupling(pae, sigma=5.0, symmetrize=True, zero_diagonal=True):
    """Convert PAE to Gaussian effective coupling weights.

    Parameters
    ----------
    pae : array_like
        Directional AlphaFold PAE matrix.
    sigma : float
        Gaussian scale in the same units as PAE (normally Angstrom).
    symmetrize : bool
        If True, apply the kernel to symmetric PAE. If False, preserve
        PAE directionality.
    zero_diagonal : bool
        Remove self-connections after applying the kernel.
    """
    p = symmetrize_pae(pae) if symmetrize else np.asarray(pae, dtype=float)
    w = np.exp(-(p ** 2) / (2.0 * sigma ** 2))
    if zero_diagonal:
        np.fill_diagonal(w, 0.0)
    return w


def normalized_laplacian(weights):
    """Symmetric normalized Laplacian I - D^(-1/2) W D^(-1/2).

    This function is intended for symmetric weight matrices.
    """
    w = np.asarray(weights, dtype=float)
    degree = w.sum(axis=1)
    inv_sqrt = np.zeros_like(degree)
    mask = degree > 0
    inv_sqrt[mask] = 1.0 / np.sqrt(degree[mask])
    return np.eye(w.shape[0]) - inv_sqrt[:, None] * w * inv_sqrt[None, :]


def directed_transition(weights):
    """Row-stochastic transition matrix D_out^(-1) W."""
    w = np.asarray(weights, dtype=float)
    out_degree = w.sum(axis=1)
    return np.divide(
        w,
        out_degree[:, None],
        out=np.zeros_like(w),
        where=out_degree[:, None] > 0,
    )


def four_operators(pae, sigma=5.0):
    """Build the four manuscript representations from one PAE matrix.

    Returns
    -------
    dict
        M0_PAE_symmetric:
            Raw symmetric PAE.
        M1_W_symmetric:
            Symmetric Gaussian effective coupling.
        M1_L_normalized:
            Normalized Laplacian derived from M1_W_symmetric.
        M2_W_directed:
            Direction-preserving Gaussian effective coupling.
        M2_T_directed:
            Row-stochastic directed transition operator.
        M3_PAE_raw:
            Raw asymmetric PAE.

    Notes
    -----
    M0/M3 are uncertainty representations. M1/M2 are effective-coupling
    representations. Their spectra therefore do not have identical
    semantics.
    """
    p = np.asarray(pae, dtype=float)
    p_sym = symmetrize_pae(p)
    w_sym = gaussian_coupling(p_sym, sigma=sigma, symmetrize=False)
    w_dir = gaussian_coupling(p, sigma=sigma, symmetrize=False)

    return {
        "M0_PAE_symmetric": p_sym,
        "M1_W_symmetric": w_sym,
        "M1_L_normalized": normalized_laplacian(w_sym),
        "M2_W_directed": w_dir,
        "M2_T_directed": directed_transition(w_dir),
        "M3_PAE_raw": p,
    }


def frobenius_asymmetry(matrix):
    """Return ||A-A.T||_F / ||A||_F."""
    a = np.asarray(matrix, dtype=float)
    denom = np.linalg.norm(a, ord="fro")
    if denom == 0:
        return np.nan
    return np.linalg.norm(a - a.T, ord="fro") / denom
