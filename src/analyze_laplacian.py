import numpy as np

from load_pae import load_pae
from build_laplacian import (
    pae_to_affinity,
    graph_laplacian,
    normalized_laplacian,
)


pae = load_pae(
    "data/AF-Q9Y223-F1-predicted_aligned_error_v6.json"
)

W = pae_to_affinity(pae, sigma=5.0)

L = graph_laplacian(W)
Lnorm = normalized_laplacian(W)

eigvals, eigvecs = np.linalg.eigh(Lnorm)

print("PAE shape:", pae.shape)
print("Affinity shape:", W.shape)

print("\nFirst 10 eigenvalues:")
print(eigvals[:10])

#Fiedler

import matplotlib.pyplot as plt

fiedler = eigvecs[:, 1]

plt.figure(figsize=(10, 4))
plt.plot(range(1, len(fiedler) + 1), fiedler)

plt.axhline(0, linestyle="--", linewidth=1)

plt.xlabel("Residue number")
plt.ylabel("Fiedler vector")
plt.title("Q9Y223: second eigenvector of normalized Laplacian")

# Identifying boundary
plt.tight_layout()
plt.savefig("data/Q9Y223_fiedler.png", dpi=300)
plt.show()

diff = np.abs(np.diff(fiedler))
boundary = np.argmax(diff) + 1

print("Largest Fiedler-vector jump near residue:", boundary)
