import numpy as np


def symmetrize_pae(pae):
    """
    Symmetrize the directional AlphaFold PAE matrix.
    """
    return 0.5 * (pae + pae.T)


def pae_to_affinity(pae, sigma=5.0):
    """
    Convert PAE to a Gaussian affinity matrix.

    Low PAE  -> strong affinity
    High PAE -> weak affinity
    """
    pae_sym = symmetrize_pae(pae)

    W = np.exp(-(pae_sym ** 2) / (2.0 * sigma ** 2))

    # Remove self-connections
    np.fill_diagonal(W, 0.0)

    return W


def graph_laplacian(W):
    """
    Unnormalized graph Laplacian:
    L = D - W
    """
    degree = np.sum(W, axis=1)
    D = np.diag(degree)

    return D - W


def normalized_laplacian(W):
    """
    Symmetric normalized graph Laplacian:
    L_norm = I - D^(-1/2) W D^(-1/2)
    """
    degree = np.sum(W, axis=1)

    inv_sqrt_degree = np.zeros_like(degree)
    mask = degree > 0
    inv_sqrt_degree[mask] = 1.0 / np.sqrt(degree[mask])

    D_inv_sqrt = np.diag(inv_sqrt_degree)

    I = np.eye(W.shape[0])

    return I - D_inv_sqrt @ W @ D_inv_sqrt
