import numpy as np
import matplotlib.pyplot as plt

from load_pae import load_pae
from build_laplacian import (
    pae_to_affinity,
    normalized_laplacian,
)


def find_largest_jump(fiedler):
    """
    Return the residue index of the largest jump
    in the Fiedler vector.
    """
    diff = np.abs(np.diff(fiedler))
    return np.argmax(diff) + 1


# Load PAE
pae = load_pae(
    "data/AF-Q9Y223-F1-predicted_aligned_error_v6.json"
)

sigmas = [2.5, 5.0, 10.0, 20.0]

print(
    f"{'sigma':>8} "
    f"{'lambda2':>12} "
    f"{'lambda3':>12} "
    f"{'gap':>12} "
    f"{'boundary':>10}"
)

print("-" * 60)

plt.figure(figsize=(10, 5))

reference_fiedler = None

for sigma in sigmas:

    # Construct affinity and normalized Laplacian
    W = pae_to_affinity(pae, sigma=sigma)
    Lnorm = normalized_laplacian(W)

    # Eigen-decomposition
    eigvals, eigvecs = np.linalg.eigh(Lnorm)

    lambda2 = eigvals[1]
    lambda3 = eigvals[2]
    gap = lambda3 - lambda2

    fiedler = eigvecs[:, 1]

    # Eigenvector sign is arbitrary.
    # Make all curves use the same orientation.
    if reference_fiedler is None:
        reference_fiedler = fiedler.copy()
    else:
        if np.dot(fiedler, reference_fiedler) < 0:
            fiedler = -fiedler

    boundary = find_largest_jump(fiedler)

    print(
        f"{sigma:8.2f} "
        f"{lambda2:12.6g} "
        f"{lambda3:12.6g} "
        f"{gap:12.6g} "
        f"{boundary:10d}"
    )

    plt.plot(
        np.arange(1, len(fiedler) + 1),
        fiedler,
        label=f"sigma={sigma}"
    )


plt.axhline(0, linestyle="--", linewidth=1)

plt.xlabel("Residue number")
plt.ylabel("Fiedler vector")
plt.title("Q9Y223: sigma dependence of Fiedler vector")

plt.legend()
plt.tight_layout()

plt.savefig(
    "data/Q9Y223_sigma_scan.png",
    dpi=300
)

plt.show()
