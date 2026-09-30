import json
import numpy as np


def load_pae(filename):
    """
    Load AlphaFold predicted aligned error (PAE) matrix from JSON.

    Returns
    -------
    np.ndarray
        NxN PAE matrix.
    """

    with open(filename, "r") as f:
        data = json.load(f)

    # AlphaFold DB PAE JSON is usually a list with one dictionary
    if isinstance(data, list):
        data = data[0]

    if "predicted_aligned_error" in data:
        pae = data["predicted_aligned_error"]
    elif "pae" in data:
        pae = data["pae"]
    else:
        raise KeyError(
            "Could not find predicted_aligned_error or pae field"
        )

    return np.array(pae, dtype=float)


if __name__ == "__main__":

    pae = load_pae(
        "data/AF-Q9Y223-F1-predicted_aligned_error_v6.json"
    )

    print("PAE matrix shape:", pae.shape)
    print("Minimum PAE:", pae.min())
    print("Maximum PAE:", pae.max())
    print("Mean PAE:", pae.mean())
