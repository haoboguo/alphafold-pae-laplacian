import matplotlib.pyplot as plt

from load_pae import load_pae


pae = load_pae(
    "data/AF-Q9Y223-F1-predicted_aligned_error_v6.json"
)

plt.figure(figsize=(7, 6))

plt.imshow(
    pae,
    origin="lower",
    aspect="equal"
)

#Fiedler-derived boundary
boundary = 406

plt.axvline(
    boundary,
    linestyle="--",
    linewidth=1.5,
    label=f"Fiedler boundary: {boundary}"
)

plt.axhline(
    boundary,
    linestyle="--",
    linewidth=1.5
)

plt.legend()
#

plt.colorbar(label="PAE (Å)")

plt.xlabel("Residue j")
plt.ylabel("Residue i")
plt.title("Q9Y223 AlphaFold PAE")

plt.tight_layout()

plt.savefig(
    "data/Q9Y223_pae.png",
    dpi=300
)

plt.show()
