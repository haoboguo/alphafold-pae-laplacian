# AF3 ACP–FabZ 6:6: ECC, interface area, and residue coupling profiles

This notebook analyzes **all five AlphaFold 3 models** in an AlphaFold Server ZIP for the ACP–FabZ 6:6 complex.

It records and compares:

- **ECC (expected contact count)** for every inter-chain pair
  \[
  ECC_{\alpha\beta}=\sum_{i\in\alpha,\,j\in\beta} P^{contact}_{ij}
  \]
- **IA (interface area)** from SASA differences
  \[
  IA_{\alpha\beta}=SASA_\alpha+SASA_\beta-SASA_{\alpha\beta}
  \]
- **PAE-derived residue coupling profiles** using
  \[
  W_{ij}=\exp\left[-\frac{(PAE^{sym}_{ij})^2}{2\sigma^2}\right]
  \]
- residue-level **expected contact contributions** from AF3 contact probabilities
- mean / SD summaries across all five AF3 models
- ECC–IA comparisons and correlations

**Important:** the five AF3 outputs are prediction samples, not independent experimental replicates or a Boltzmann ensemble. IA is a geometric descriptor and depends on SASA settings. ECC is the sum of AF3 residue-pair contact probabilities, so it is best interpreted as an expected/contact-propensity count rather than a literal number of independent contacts.


```python
# Install missing packages in the current Jupyter kernel if needed.
import importlib.util, subprocess, sys

required = {
    "numpy": "numpy",
    "pandas": "pandas",
    "matplotlib": "matplotlib",
    "scipy": "scipy",
    "Bio": "biopython",
}

missing = [pip_name for module, pip_name in required.items()
           if importlib.util.find_spec(module) is None]

if missing:
    print("Installing:", missing)
    subprocess.check_call([sys.executable, "-m", "pip", "install", *missing])
else:
    print("All required packages are available.")
```

    Installing: ['numpy', 'pandas', 'matplotlib', 'scipy', 'biopython']
    Collecting numpy
      Downloading numpy-2.5.4-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl.metadata (6.6 kB)
    Collecting pandas
      Downloading pandas-3.0.6-cp314-cp314-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl.metadata (79 kB)
    Collecting matplotlib
      Downloading matplotlib-3.11.2-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl.metadata (80 kB)
    Collecting scipy
      Downloading scipy-1.18.1-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl.metadata (62 kB)
    Collecting biopython
      Downloading biopython-1.88-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl.metadata (13 kB)
    Requirement already satisfied: python-dateutil>=2.8.2 in /home/codespace/.local/lib/python3.14/site-packages (from pandas) (2.9.0.post0)
    Collecting contourpy>=1.0.1 (from matplotlib)
      Downloading contourpy-1.4.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl.metadata (3.8 kB)
    Collecting cycler>=0.10 (from matplotlib)
      Downloading cycler-0.12.1-py3-none-any.whl.metadata (3.8 kB)
    Collecting fonttools>=4.28.2 (from matplotlib)
      Downloading fonttools-4.67.0-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.whl.metadata (137 kB)
    Collecting kiwisolver>=1.3.1 (from matplotlib)
      Downloading kiwisolver-1.5.1-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.whl.metadata (5.2 kB)
    Requirement already satisfied: packaging>=20.0 in /home/codespace/.local/lib/python3.14/site-packages (from matplotlib) (26.3)
    Collecting pillow>=9 (from matplotlib)
      Downloading pillow-13.0.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl.metadata (9.1 kB)
    Collecting pyparsing>=3 (from matplotlib)
      Downloading pyparsing-3.3.3-py3-none-any.whl.metadata (5.9 kB)
    Requirement already satisfied: six>=1.5 in /home/codespace/.local/lib/python3.14/site-packages (from python-dateutil>=2.8.2->pandas) (1.17.0)
    Downloading numpy-2.5.4-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl (16.7 MB)
    [2K   [90m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━[0m [32m16.7/16.7 MB[0m [31m38.1 MB/s[0m  [33m0:00:00[0m6m0:00:01[0m
    [?25hDownloading pandas-3.0.6-cp314-cp314-manylinux_2_24_x86_64.manylinux_2_28_x86_64.whl (10.8 MB)
    [2K   [90m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━[0m [32m10.8/10.8 MB[0m [31m39.6 MB/s[0m  [33m0:00:00[0m6m0:00:01[0m
    [?25hDownloading matplotlib-3.11.2-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl (11.0 MB)
    [2K   [90m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━[0m [32m11.0/11.0 MB[0m [31m40.1 MB/s[0m  [33m0:00:00[0m6m0:00:01[0m
    [?25hDownloading scipy-1.18.1-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl (35.3 MB)
    [2K   [90m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━[0m [32m35.3/35.3 MB[0m [31m41.2 MB/s[0m  [33m0:00:00[0m6m0:00:01[0m
    [?25hDownloading biopython-1.88-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl (3.2 MB)
    [2K   [90m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━[0m [32m3.2/3.2 MB[0m [31m38.9 MB/s[0m  [33m0:00:00[0m
    [?25hDownloading contourpy-1.4.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl (384 kB)
    Downloading cycler-0.12.1-py3-none-any.whl (8.3 kB)
    Downloading fonttools-4.67.0-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.whl (5.3 MB)
    [2K   [90m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━[0m [32m5.3/5.3 MB[0m [31m35.9 MB/s[0m  [33m0:00:00[0m
    [?25hDownloading kiwisolver-1.5.1-cp314-cp314-manylinux2014_x86_64.manylinux_2_17_x86_64.whl (1.5 MB)
    [2K   [90m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━[0m [32m1.5/1.5 MB[0m [31m32.3 MB/s[0m  [33m0:00:00[0m
    [?25hDownloading pillow-13.0.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl (7.1 MB)
    [2K   [90m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━[0m [32m7.1/7.1 MB[0m [31m42.7 MB/s[0m  [33m0:00:00[0m
    [?25hDownloading pyparsing-3.3.3-py3-none-any.whl (126 kB)
    Installing collected packages: pyparsing, pillow, numpy, kiwisolver, fonttools, cycler, scipy, pandas, contourpy, biopython, matplotlib
    [2K   [90m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━[0m [32m11/11[0m [matplotlib]1[0m [matplotlib]
    [1A[2KSuccessfully installed biopython-1.88 contourpy-1.4.0 cycler-0.12.1 fonttools-4.67.0 kiwisolver-1.5.1 matplotlib-3.11.2 numpy-2.5.4 pandas-3.0.6 pillow-13.0.0 pyparsing-3.3.3 scipy-1.18.1



```python
from pathlib import Path
from copy import deepcopy
import json
import re
import zipfile
import warnings

import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

from scipy.stats import pearsonr, spearmanr
from Bio.PDB import MMCIFParser, Structure, Model
from Bio.PDB.SASA import ShrakeRupley

warnings.filterwarnings("ignore", category=RuntimeWarning)

# ---------------------------
# User settings
# ---------------------------
ZIP_CANDIDATES = [
    Path("data/fold_e_coli_acp_febz_hexamer.zip"),
    Path("fold_e_coli_acp_febz_hexamer.zip"),
    Path("/mnt/data/fold_e_coli_acp_febz_hexamer.zip"),
]

SIGMA = 5.0            # Angstrom, for PAE-derived Gaussian affinity
PROBE_RADIUS = 1.4     # Angstrom, Shrake-Rupley SASA
N_POINTS = 100         # 100 for final analysis; lower (e.g. 60) is faster for testing
RECOMPUTE_IA = False   # cached per-model IA tables will be reused when available

ACP_CHAINS = list("ABCDEF")
FABZ_CHAINS = list("GHIJKL")
CHAIN_IDS = ACP_CHAINS + FABZ_CHAINS

RESULTS_DIR = Path("results/acp_fabz_hexamer_ecc_ia_all5")
RESULTS_DIR.mkdir(parents=True, exist_ok=True)
STRUCTURE_DIR = RESULTS_DIR / "structures"
STRUCTURE_DIR.mkdir(exist_ok=True)

# Find the ZIP.
ZIP_FILE = next((p for p in ZIP_CANDIDATES if p.exists()), None)
if ZIP_FILE is None:
    # fallback: search the current tree for a likely file
    hits = list(Path(".").rglob("*acp*febz*hexamer*.zip"))
    if not hits:
        raise FileNotFoundError("Could not find the ACP-FabZ hexamer AlphaFold Server ZIP.")
    ZIP_FILE = hits[0]

print("ZIP:", ZIP_FILE)
print("Results:", RESULTS_DIR.resolve())
```

    ZIP: data/fold_e_coli_acp_febz_hexamer.zip
    Results: /workspaces/alphafold-pae-laplacian/results/acp_fabz_hexamer_ecc_ia_all5



```python
# Detect the AlphaFold Server job name and the available model indices.
with zipfile.ZipFile(ZIP_FILE) as z:
    names = z.namelist()

full_data_names = [n for n in names if re.search(r"_full_data_\d+\.json$", n)]
if not full_data_names:
    raise ValueError("No *_full_data_N.json files found in the ZIP.")

first = Path(full_data_names[0]).name
JOB_NAME = re.sub(r"_full_data_\d+\.json$", "", first)
MODEL_INDICES = sorted(
    int(re.search(r"_full_data_(\d+)\.json$", Path(n).name).group(1))
    for n in full_data_names
)

print("Job name:", JOB_NAME)
print("Models:", MODEL_INDICES)

# Inspect chain/token counts from model 0.
with zipfile.ZipFile(ZIP_FILE) as z:
    d0 = json.loads(z.read(f"{JOB_NAME}_full_data_{MODEL_INDICES[0]}.json"))

token_chain_ids0 = np.asarray(d0["token_chain_ids"])
counts = pd.Series(token_chain_ids0).value_counts().reindex(CHAIN_IDS)
print("\nToken counts by chain:")
display(counts.rename("n_tokens").to_frame())

missing_chains = [c for c in CHAIN_IDS if c not in set(token_chain_ids0)]
if missing_chains:
    raise ValueError(f"Expected chains missing from AF3 output: {missing_chains}")
```

    Job name: fold_e_coli_acp_febz_hexamer
    Models: [0, 1, 2, 3, 4]
    
    Token counts by chain:



<div>
<style scoped>
    .dataframe tbody tr th:only-of-type {
        vertical-align: middle;
    }

    .dataframe tbody tr th {
        vertical-align: top;
    }

    .dataframe thead th {
        text-align: right;
    }
</style>
<table border="1" class="dataframe">
  <thead>
    <tr style="text-align: right;">
      <th></th>
      <th>n_tokens</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>A</th>
      <td>78</td>
    </tr>
    <tr>
      <th>B</th>
      <td>78</td>
    </tr>
    <tr>
      <th>C</th>
      <td>78</td>
    </tr>
    <tr>
      <th>D</th>
      <td>78</td>
    </tr>
    <tr>
      <th>E</th>
      <td>78</td>
    </tr>
    <tr>
      <th>F</th>
      <td>78</td>
    </tr>
    <tr>
      <th>G</th>
      <td>151</td>
    </tr>
    <tr>
      <th>H</th>
      <td>151</td>
    </tr>
    <tr>
      <th>I</th>
      <td>151</td>
    </tr>
    <tr>
      <th>J</th>
      <td>151</td>
    </tr>
    <tr>
      <th>K</th>
      <td>151</td>
    </tr>
    <tr>
      <th>L</th>
      <td>151</td>
    </tr>
  </tbody>
</table>
</div>



```python
# Helper functions

def load_full_data(model_index):
    with zipfile.ZipFile(ZIP_FILE) as z:
        return json.loads(z.read(f"{JOB_NAME}_full_data_{model_index}.json"))


def load_summary(model_index):
    with zipfile.ZipFile(ZIP_FILE) as z:
        return json.loads(z.read(f"{JOB_NAME}_summary_confidences_{model_index}.json"))


def extract_cif(model_index):
    """Extract a model CIF only once and return its path."""
    out = STRUCTURE_DIR / f"{JOB_NAME}_model_{model_index}.cif"
    if not out.exists():
        with zipfile.ZipFile(ZIP_FILE) as z:
            out.write_bytes(z.read(f"{JOB_NAME}_model_{model_index}.cif"))
    return out


def symmetrized_pae(pae):
    pae = np.asarray(pae, dtype=float)
    return 0.5 * (pae + pae.T)


def gaussian_affinity_from_pae(pae, sigma=5.0):
    psym = symmetrized_pae(pae)
    W = np.exp(-(psym ** 2) / (2.0 * sigma ** 2))
    np.fill_diagonal(W, 0.0)
    return W


def pair_class(a, b):
    aset, bset = set(ACP_CHAINS), set(FABZ_CHAINS)
    if a in aset and b in aset:
        return "ACP-ACP"
    if a in bset and b in bset:
        return "FabZ-FabZ"
    return "ACP-FabZ"


def chain_indices(token_chain_ids, chain):
    return np.where(np.asarray(token_chain_ids) == chain)[0]


def matrix_from_pair_table(df, value_col, chain_ids=CHAIN_IDS):
    M = np.full((len(chain_ids), len(chain_ids)), np.nan, dtype=float)
    index = {c: i for i, c in enumerate(chain_ids)}
    for row in df.itertuples(index=False):
        a, b = row.chain_a, row.chain_b
        v = getattr(row, value_col)
        ia, ib = index[a], index[b]
        M[ia, ib] = v
        M[ib, ia] = v
    return M


def safe_cv(mean, sd):
    return np.nan if (not np.isfinite(mean) or mean == 0) else sd / mean
```

## 1. ECC and residue profiles for all five models

For each chain pair, ECC is the **sum** of the AF3 `contact_probs` block. For ACP–FabZ, where all ACP and FabZ copies have the same lengths, this is exactly the earlier mean contact probability multiplied by the number of possible residue pairs (about 11,800 here).

For each residue we also record:

- `pae_coupling_to_partner_group`: sum of the PAE-derived Gaussian affinities to all residues in the opposite protein group;
- `contact_ecc_to_partner_group`: sum of AF3 contact probabilities to all residues in the opposite protein group.

Thus an ACP residue is profiled against all FabZ chains, and a FabZ residue against all ACP chains.


```python
pair_ecc_rows = []
profile_rows = []
model_summary_rows = []

for model_index in MODEL_INDICES:
    data = load_full_data(model_index)
    summary = load_summary(model_index)

    contact = np.asarray(data["contact_probs"], dtype=float)
    pae = np.asarray(data["pae"], dtype=float)
    token_chain_ids = np.asarray(data["token_chain_ids"])
    token_res_ids = np.asarray(data["token_res_ids"])
    W = gaussian_affinity_from_pae(pae, sigma=SIGMA)

    # Record AF3 model-level confidence values.
    model_summary_rows.append({
        "model": model_index,
        "ranking_score": summary.get("ranking_score", np.nan),
        "iptm": summary.get("iptm", np.nan),
        "ptm": summary.get("ptm", np.nan),
        "fraction_disordered": summary.get("fraction_disordered", np.nan),
        "has_clash": summary.get("has_clash", None),
    })

    # Inter-chain ECC for all unordered chain pairs.
    for i, a in enumerate(CHAIN_IDS):
        ia = chain_indices(token_chain_ids, a)
        for b in CHAIN_IDS[i+1:]:
            ib = chain_indices(token_chain_ids, b)
            block = contact[np.ix_(ia, ib)]
            pair_ecc_rows.append({
                "model": model_index,
                "chain_a": a,
                "chain_b": b,
                "pair_class": pair_class(a, b),
                "n_res_a": len(ia),
                "n_res_b": len(ib),
                "n_possible_pairs": len(ia) * len(ib),
                "mean_contact_probability": float(block.mean()),
                "ECC": float(block.sum()),
            })

    # Residue profiles against the opposite protein group.
    all_acp = np.where(np.isin(token_chain_ids, ACP_CHAINS))[0]
    all_fabz = np.where(np.isin(token_chain_ids, FABZ_CHAINS))[0]

    for chain in CHAIN_IDS:
        idx = chain_indices(token_chain_ids, chain)
        if chain in ACP_CHAINS:
            partner = all_fabz
            protein_type = "ACP"
            partner_group = "all_FabZ"
        else:
            partner = all_acp
            protein_type = "FabZ"
            partner_group = "all_ACP"

        pae_profile = W[np.ix_(idx, partner)].sum(axis=1)
        contact_profile = contact[np.ix_(idx, partner)].sum(axis=1)

        for local_k, global_idx in enumerate(idx):
            profile_rows.append({
                "model": model_index,
                "protein_type": protein_type,
                "chain": chain,
                "residue_index": int(token_res_ids[global_idx]),
                "partner_group": partner_group,
                "pae_coupling_to_partner_group": float(pae_profile[local_k]),
                "contact_ecc_to_partner_group": float(contact_profile[local_k]),
            })

pair_ecc_df = pd.DataFrame(pair_ecc_rows)
profiles_df = pd.DataFrame(profile_rows)
model_summary_df = pd.DataFrame(model_summary_rows)

pair_ecc_df.to_csv(RESULTS_DIR / "pairwise_ECC_all_models.csv", index=False)
profiles_df.to_csv(RESULTS_DIR / "residue_profiles_all_models.csv", index=False)
model_summary_df.to_csv(RESULTS_DIR / "af3_model_confidence_summary.csv", index=False)

print("Saved ECC, residue profiles, and model-confidence tables.")
display(model_summary_df)
display(pair_ecc_df.head())
```

    Saved ECC, residue profiles, and model-confidence tables.



<div>
<style scoped>
    .dataframe tbody tr th:only-of-type {
        vertical-align: middle;
    }

    .dataframe tbody tr th {
        vertical-align: top;
    }

    .dataframe thead th {
        text-align: right;
    }
</style>
<table border="1" class="dataframe">
  <thead>
    <tr style="text-align: right;">
      <th></th>
      <th>model</th>
      <th>ranking_score</th>
      <th>iptm</th>
      <th>ptm</th>
      <th>fraction_disordered</th>
      <th>has_clash</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>0</td>
      <td>0.64</td>
      <td>0.64</td>
      <td>0.67</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>1</th>
      <td>1</td>
      <td>0.64</td>
      <td>0.64</td>
      <td>0.67</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>2</th>
      <td>2</td>
      <td>0.64</td>
      <td>0.64</td>
      <td>0.67</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>3</th>
      <td>3</td>
      <td>0.64</td>
      <td>0.63</td>
      <td>0.66</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>4</th>
      <td>4</td>
      <td>0.63</td>
      <td>0.62</td>
      <td>0.65</td>
      <td>0.0</td>
      <td>0.0</td>
    </tr>
  </tbody>
</table>
</div>



<div>
<style scoped>
    .dataframe tbody tr th:only-of-type {
        vertical-align: middle;
    }

    .dataframe tbody tr th {
        vertical-align: top;
    }

    .dataframe thead th {
        text-align: right;
    }
</style>
<table border="1" class="dataframe">
  <thead>
    <tr style="text-align: right;">
      <th></th>
      <th>model</th>
      <th>chain_a</th>
      <th>chain_b</th>
      <th>pair_class</th>
      <th>n_res_a</th>
      <th>n_res_b</th>
      <th>n_possible_pairs</th>
      <th>mean_contact_probability</th>
      <th>ECC</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>0</td>
      <td>A</td>
      <td>B</td>
      <td>ACP-ACP</td>
      <td>78</td>
      <td>78</td>
      <td>6084</td>
      <td>0.000049</td>
      <td>0.3</td>
    </tr>
    <tr>
      <th>1</th>
      <td>0</td>
      <td>A</td>
      <td>C</td>
      <td>ACP-ACP</td>
      <td>78</td>
      <td>78</td>
      <td>6084</td>
      <td>0.000000</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>2</th>
      <td>0</td>
      <td>A</td>
      <td>D</td>
      <td>ACP-ACP</td>
      <td>78</td>
      <td>78</td>
      <td>6084</td>
      <td>0.000000</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>3</th>
      <td>0</td>
      <td>A</td>
      <td>E</td>
      <td>ACP-ACP</td>
      <td>78</td>
      <td>78</td>
      <td>6084</td>
      <td>0.000000</td>
      <td>0.0</td>
    </tr>
    <tr>
      <th>4</th>
      <td>0</td>
      <td>A</td>
      <td>F</td>
      <td>ACP-ACP</td>
      <td>78</td>
      <td>78</td>
      <td>6084</td>
      <td>0.000000</td>
      <td>0.0</td>
    </tr>
  </tbody>
</table>
</div>


## 2. Pairwise interface area (IA) for all five models

This is the slowest section because SASA must be evaluated for every pair of chains in every model. With 12 chains there are 66 unordered pairs per model, or 330 pair calculations across five models.

The notebook caches each model's IA table as `ia_model_N.csv`. If the calculation is interrupted, rerunning the cell will reuse completed models unless `RECOMPUTE_IA=True`.

For final figures, `N_POINTS=100` is a reasonable Shrake–Rupley setting. For a quick test, you can temporarily use 50–60.


```python
parser = MMCIFParser(QUIET=True)


def build_two_chain_structure(model, chain_a, chain_b):
    """Construct a small Bio.PDB Structure containing only two copied chains."""
    pair_structure = Structure.Structure(f"{chain_a}_{chain_b}")
    pair_model = Model.Model(0)
    pair_structure.add(pair_model)
    pair_model.add(deepcopy(model[chain_a]))
    pair_model.add(deepcopy(model[chain_b]))
    return pair_structure


def calculate_ia_for_model(model_index, probe_radius=1.4, n_points=100):
    cache = RESULTS_DIR / f"ia_model_{model_index}.csv"
    if cache.exists() and not RECOMPUTE_IA:
        print(f"Model {model_index}: loading cached IA table")
        return pd.read_csv(cache)

    cif_file = extract_cif(model_index)
    structure = parser.get_structure(f"af3_model_{model_index}", str(cif_file))
    model = next(structure.get_models())

    available = [c.id for c in model]
    missing = [c for c in CHAIN_IDS if c not in available]
    if missing:
        raise ValueError(f"Model {model_index}: missing chains {missing}")

    sr = ShrakeRupley(probe_radius=probe_radius, n_points=n_points)

    # SASA of isolated chains, using coordinates taken directly from the complex.
    single_sasa = {}
    for chain in CHAIN_IDS:
        chain_copy = deepcopy(model[chain])
        sr.compute(chain_copy, level="C")
        single_sasa[chain] = float(chain_copy.sasa)

    rows = []
    for i, a in enumerate(CHAIN_IDS):
        for b in CHAIN_IDS[i+1:]:
            pair_structure = build_two_chain_structure(model, a, b)
            sr.compute(pair_structure, level="S")
            sasa_ab = float(pair_structure.sasa)
            ia = single_sasa[a] + single_sasa[b] - sasa_ab

            rows.append({
                "model": model_index,
                "chain_a": a,
                "chain_b": b,
                "pair_class": pair_class(a, b),
                "SASA_a": single_sasa[a],
                "SASA_b": single_sasa[b],
                "SASA_ab": sasa_ab,
                "IA": ia,
                "probe_radius_A": probe_radius,
                "n_sphere_points": n_points,
            })

    out = pd.DataFrame(rows)
    out.to_csv(cache, index=False)
    print(f"Model {model_index}: saved {cache}")
    return out


ia_frames = []
for model_index in MODEL_INDICES:
    ia_frames.append(
        calculate_ia_for_model(
            model_index,
            probe_radius=PROBE_RADIUS,
            n_points=N_POINTS,
        )
    )

ia_df = pd.concat(ia_frames, ignore_index=True)
ia_df.to_csv(RESULTS_DIR / "pairwise_IA_all_models.csv", index=False)

print("All IA results recorded.")
display(ia_df.sort_values(["model", "IA"], ascending=[True, False]).head(20))
```

    Model 0: saved results/acp_fabz_hexamer_ecc_ia_all5/ia_model_0.csv
    Model 1: saved results/acp_fabz_hexamer_ecc_ia_all5/ia_model_1.csv
    Model 2: saved results/acp_fabz_hexamer_ecc_ia_all5/ia_model_2.csv
    Model 3: saved results/acp_fabz_hexamer_ecc_ia_all5/ia_model_3.csv
    Model 4: saved results/acp_fabz_hexamer_ecc_ia_all5/ia_model_4.csv
    All IA results recorded.



<div>
<style scoped>
    .dataframe tbody tr th:only-of-type {
        vertical-align: middle;
    }

    .dataframe tbody tr th {
        vertical-align: top;
    }

    .dataframe thead th {
        text-align: right;
    }
</style>
<table border="1" class="dataframe">
  <thead>
    <tr style="text-align: right;">
      <th></th>
      <th>model</th>
      <th>chain_a</th>
      <th>chain_b</th>
      <th>pair_class</th>
      <th>SASA_a</th>
      <th>SASA_b</th>
      <th>SASA_ab</th>
      <th>IA</th>
      <th>probe_radius_A</th>
      <th>n_sphere_points</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>65</th>
      <td>0</td>
      <td>K</td>
      <td>L</td>
      <td>FabZ-FabZ</td>
      <td>9471.468424</td>
      <td>9560.187013</td>
      <td>15846.916263</td>
      <td>3184.739174</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>51</th>
      <td>0</td>
      <td>G</td>
      <td>H</td>
      <td>FabZ-FabZ</td>
      <td>9513.258756</td>
      <td>9531.723756</td>
      <td>15861.330141</td>
      <td>3183.652371</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>60</th>
      <td>0</td>
      <td>I</td>
      <td>J</td>
      <td>FabZ-FabZ</td>
      <td>9558.106286</td>
      <td>9491.577004</td>
      <td>15920.135842</td>
      <td>3129.547448</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>58</th>
      <td>0</td>
      <td>H</td>
      <td>K</td>
      <td>FabZ-FabZ</td>
      <td>9531.723756</td>
      <td>9471.468424</td>
      <td>16580.198194</td>
      <td>2422.993986</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>52</th>
      <td>0</td>
      <td>G</td>
      <td>I</td>
      <td>FabZ-FabZ</td>
      <td>9513.258756</td>
      <td>9558.106286</td>
      <td>16685.793871</td>
      <td>2385.571171</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>64</th>
      <td>0</td>
      <td>J</td>
      <td>L</td>
      <td>FabZ-FabZ</td>
      <td>9491.577004</td>
      <td>9560.187013</td>
      <td>16673.162042</td>
      <td>2378.601975</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>44</th>
      <td>0</td>
      <td>E</td>
      <td>L</td>
      <td>ACP-FabZ</td>
      <td>5051.640636</td>
      <td>9560.187013</td>
      <td>13568.415055</td>
      <td>1043.412594</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>5</th>
      <td>0</td>
      <td>A</td>
      <td>G</td>
      <td>ACP-FabZ</td>
      <td>5045.316535</td>
      <td>9513.258756</td>
      <td>13524.997365</td>
      <td>1033.577926</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>26</th>
      <td>0</td>
      <td>C</td>
      <td>I</td>
      <td>ACP-FabZ</td>
      <td>5035.658940</td>
      <td>9558.106286</td>
      <td>13570.291667</td>
      <td>1023.473559</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>36</th>
      <td>0</td>
      <td>D</td>
      <td>K</td>
      <td>ACP-FabZ</td>
      <td>5028.353619</td>
      <td>9471.468424</td>
      <td>13486.106534</td>
      <td>1013.715508</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>48</th>
      <td>0</td>
      <td>F</td>
      <td>J</td>
      <td>ACP-FabZ</td>
      <td>5001.164466</td>
      <td>9491.577004</td>
      <td>13492.393276</td>
      <td>1000.348195</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>16</th>
      <td>0</td>
      <td>B</td>
      <td>H</td>
      <td>ACP-FabZ</td>
      <td>5033.769661</td>
      <td>9531.723756</td>
      <td>13565.706915</td>
      <td>999.786503</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>6</th>
      <td>0</td>
      <td>A</td>
      <td>H</td>
      <td>ACP-FabZ</td>
      <td>5045.316535</td>
      <td>9531.723756</td>
      <td>14233.399340</td>
      <td>343.640951</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>43</th>
      <td>0</td>
      <td>E</td>
      <td>K</td>
      <td>ACP-FabZ</td>
      <td>5051.640636</td>
      <td>9471.468424</td>
      <td>14192.167319</td>
      <td>330.941741</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>47</th>
      <td>0</td>
      <td>F</td>
      <td>I</td>
      <td>ACP-FabZ</td>
      <td>5001.164466</td>
      <td>9558.106286</td>
      <td>14242.118416</td>
      <td>317.152336</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>27</th>
      <td>0</td>
      <td>C</td>
      <td>J</td>
      <td>ACP-FabZ</td>
      <td>5035.658940</td>
      <td>9491.577004</td>
      <td>14213.249492</td>
      <td>313.986453</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>37</th>
      <td>0</td>
      <td>D</td>
      <td>L</td>
      <td>ACP-FabZ</td>
      <td>5028.353619</td>
      <td>9560.187013</td>
      <td>14282.989682</td>
      <td>305.550950</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>15</th>
      <td>0</td>
      <td>B</td>
      <td>G</td>
      <td>ACP-FabZ</td>
      <td>5033.769661</td>
      <td>9513.258756</td>
      <td>14254.898390</td>
      <td>292.130028</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>53</th>
      <td>0</td>
      <td>G</td>
      <td>J</td>
      <td>FabZ-FabZ</td>
      <td>9513.258756</td>
      <td>9491.577004</td>
      <td>18930.024148</td>
      <td>74.811613</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
    <tr>
      <th>63</th>
      <td>0</td>
      <td>J</td>
      <td>K</td>
      <td>FabZ-FabZ</td>
      <td>9491.577004</td>
      <td>9471.468424</td>
      <td>18888.392114</td>
      <td>74.653314</td>
      <td>1.4</td>
      <td>100</td>
    </tr>
  </tbody>
</table>
</div>


## 3. Merge ECC and IA; summarize all five models


```python
pair_all = pair_ecc_df.merge(
    ia_df[["model", "chain_a", "chain_b", "IA"]],
    on=["model", "chain_a", "chain_b"],
    how="inner",
)

pair_all.to_csv(RESULTS_DIR / "pairwise_ECC_IA_all_models.csv", index=False)

# Mean / SD / CV across the five AF3 models for each chain pair.
summary_rows = []
for (a, b, pclass), g in pair_all.groupby(["chain_a", "chain_b", "pair_class"], sort=False):
    ecc_mean = g["ECC"].mean()
    ecc_sd = g["ECC"].std(ddof=1)
    ia_mean = g["IA"].mean()
    ia_sd = g["IA"].std(ddof=1)
    summary_rows.append({
        "chain_a": a,
        "chain_b": b,
        "pair_class": pclass,
        "ECC_mean": ecc_mean,
        "ECC_sd": ecc_sd,
        "ECC_cv": safe_cv(ecc_mean, ecc_sd),
        "IA_mean": ia_mean,
        "IA_sd": ia_sd,
        "IA_cv": safe_cv(ia_mean, ia_sd),
        "n_models": len(g),
    })

pair_summary = pd.DataFrame(summary_rows)
pair_summary.to_csv(RESULTS_DIR / "pairwise_ECC_IA_summary_mean_sd.csv", index=False)

print("Merged all-model table:", len(pair_all), "rows")
print("Pair summary:", len(pair_summary), "unique chain pairs")
display(pair_summary.sort_values("IA_mean", ascending=False).head(25))
```

    Merged all-model table: 330 rows
    Pair summary: 66 unique chain pairs



<div>
<style scoped>
    .dataframe tbody tr th:only-of-type {
        vertical-align: middle;
    }

    .dataframe tbody tr th {
        vertical-align: top;
    }

    .dataframe thead th {
        text-align: right;
    }
</style>
<table border="1" class="dataframe">
  <thead>
    <tr style="text-align: right;">
      <th></th>
      <th>chain_a</th>
      <th>chain_b</th>
      <th>pair_class</th>
      <th>ECC_mean</th>
      <th>ECC_sd</th>
      <th>ECC_cv</th>
      <th>IA_mean</th>
      <th>IA_sd</th>
      <th>IA_cv</th>
      <th>n_models</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>51</th>
      <td>G</td>
      <td>H</td>
      <td>FabZ-FabZ</td>
      <td>107.42</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>3095.223673</td>
      <td>57.432477</td>
      <td>0.018555</td>
      <td>5</td>
    </tr>
    <tr>
      <th>65</th>
      <td>K</td>
      <td>L</td>
      <td>FabZ-FabZ</td>
      <td>107.00</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>3075.200190</td>
      <td>63.997785</td>
      <td>0.020811</td>
      <td>5</td>
    </tr>
    <tr>
      <th>60</th>
      <td>I</td>
      <td>J</td>
      <td>FabZ-FabZ</td>
      <td>106.92</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>3063.691056</td>
      <td>40.820132</td>
      <td>0.013324</td>
      <td>5</td>
    </tr>
    <tr>
      <th>58</th>
      <td>H</td>
      <td>K</td>
      <td>FabZ-FabZ</td>
      <td>76.54</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>2400.061330</td>
      <td>17.959600</td>
      <td>0.007483</td>
      <td>5</td>
    </tr>
    <tr>
      <th>52</th>
      <td>G</td>
      <td>I</td>
      <td>FabZ-FabZ</td>
      <td>77.68</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>2395.927673</td>
      <td>11.386442</td>
      <td>0.004752</td>
      <td>5</td>
    </tr>
    <tr>
      <th>64</th>
      <td>J</td>
      <td>L</td>
      <td>FabZ-FabZ</td>
      <td>77.06</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>2376.655663</td>
      <td>11.819541</td>
      <td>0.004973</td>
      <td>5</td>
    </tr>
    <tr>
      <th>26</th>
      <td>C</td>
      <td>I</td>
      <td>ACP-FabZ</td>
      <td>15.87</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>1061.361407</td>
      <td>42.557386</td>
      <td>0.040097</td>
      <td>5</td>
    </tr>
    <tr>
      <th>5</th>
      <td>A</td>
      <td>G</td>
      <td>ACP-FabZ</td>
      <td>16.31</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>1057.116420</td>
      <td>33.850353</td>
      <td>0.032021</td>
      <td>5</td>
    </tr>
    <tr>
      <th>48</th>
      <td>F</td>
      <td>J</td>
      <td>ACP-FabZ</td>
      <td>14.59</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>1056.941792</td>
      <td>40.934240</td>
      <td>0.038729</td>
      <td>5</td>
    </tr>
    <tr>
      <th>16</th>
      <td>B</td>
      <td>H</td>
      <td>ACP-FabZ</td>
      <td>15.60</td>
      <td>1.986027e-15</td>
      <td>1.273094e-16</td>
      <td>1049.018763</td>
      <td>39.897630</td>
      <td>0.038033</td>
      <td>5</td>
    </tr>
    <tr>
      <th>44</th>
      <td>E</td>
      <td>L</td>
      <td>ACP-FabZ</td>
      <td>14.95</td>
      <td>1.986027e-15</td>
      <td>1.328446e-16</td>
      <td>902.587144</td>
      <td>352.149579</td>
      <td>0.390156</td>
      <td>5</td>
    </tr>
    <tr>
      <th>36</th>
      <td>D</td>
      <td>K</td>
      <td>ACP-FabZ</td>
      <td>15.67</td>
      <td>1.986027e-15</td>
      <td>1.267407e-16</td>
      <td>898.933635</td>
      <td>345.952811</td>
      <td>0.384848</td>
      <td>5</td>
    </tr>
    <tr>
      <th>37</th>
      <td>D</td>
      <td>L</td>
      <td>ACP-FabZ</td>
      <td>5.14</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>463.149222</td>
      <td>329.610255</td>
      <td>0.711672</td>
      <td>5</td>
    </tr>
    <tr>
      <th>43</th>
      <td>E</td>
      <td>K</td>
      <td>ACP-FabZ</td>
      <td>4.63</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>450.774563</td>
      <td>313.718445</td>
      <td>0.695954</td>
      <td>5</td>
    </tr>
    <tr>
      <th>47</th>
      <td>F</td>
      <td>I</td>
      <td>ACP-FabZ</td>
      <td>4.55</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>300.538466</td>
      <td>42.314380</td>
      <td>0.140795</td>
      <td>5</td>
    </tr>
    <tr>
      <th>6</th>
      <td>A</td>
      <td>H</td>
      <td>ACP-FabZ</td>
      <td>4.93</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>297.309436</td>
      <td>36.579907</td>
      <td>0.123036</td>
      <td>5</td>
    </tr>
    <tr>
      <th>15</th>
      <td>B</td>
      <td>G</td>
      <td>ACP-FabZ</td>
      <td>4.54</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>293.321119</td>
      <td>45.952583</td>
      <td>0.156663</td>
      <td>5</td>
    </tr>
    <tr>
      <th>27</th>
      <td>C</td>
      <td>J</td>
      <td>ACP-FabZ</td>
      <td>5.27</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>290.709274</td>
      <td>21.253893</td>
      <td>0.073110</td>
      <td>5</td>
    </tr>
    <tr>
      <th>63</th>
      <td>J</td>
      <td>K</td>
      <td>FabZ-FabZ</td>
      <td>3.10</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>79.752413</td>
      <td>6.109289</td>
      <td>0.076603</td>
      <td>5</td>
    </tr>
    <tr>
      <th>59</th>
      <td>H</td>
      <td>L</td>
      <td>FabZ-FabZ</td>
      <td>2.78</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>79.072774</td>
      <td>4.862742</td>
      <td>0.061497</td>
      <td>5</td>
    </tr>
    <tr>
      <th>62</th>
      <td>I</td>
      <td>L</td>
      <td>FabZ-FabZ</td>
      <td>2.66</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>77.960125</td>
      <td>3.694196</td>
      <td>0.047386</td>
      <td>5</td>
    </tr>
    <tr>
      <th>54</th>
      <td>G</td>
      <td>K</td>
      <td>FabZ-FabZ</td>
      <td>2.42</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>77.645581</td>
      <td>8.860339</td>
      <td>0.114113</td>
      <td>5</td>
    </tr>
    <tr>
      <th>56</th>
      <td>H</td>
      <td>I</td>
      <td>FabZ-FabZ</td>
      <td>2.78</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>76.811222</td>
      <td>5.139627</td>
      <td>0.066912</td>
      <td>5</td>
    </tr>
    <tr>
      <th>53</th>
      <td>G</td>
      <td>J</td>
      <td>FabZ-FabZ</td>
      <td>2.61</td>
      <td>0.000000e+00</td>
      <td>0.000000e+00</td>
      <td>76.715564</td>
      <td>7.123485</td>
      <td>0.092856</td>
      <td>5</td>
    </tr>
    <tr>
      <th>23</th>
      <td>C</td>
      <td>F</td>
      <td>ACP-ACP</td>
      <td>0.11</td>
      <td>1.551584e-17</td>
      <td>1.410531e-16</td>
      <td>7.350447</td>
      <td>13.080396</td>
      <td>1.779537</td>
      <td>5</td>
    </tr>
  </tbody>
</table>
</div>


## 4. Mean and variability heatmaps in a common A–L coordinate system

Both ECC and IA are plotted as full 12×12 matrices. The diagonal is left undefined because the comparison here is inter-chain.


```python
ecc_mean_M = matrix_from_pair_table(pair_summary, "ECC_mean")
ecc_sd_M   = matrix_from_pair_table(pair_summary, "ECC_sd")
ia_mean_M  = matrix_from_pair_table(pair_summary, "IA_mean")
ia_sd_M    = matrix_from_pair_table(pair_summary, "IA_sd")

fig, axes = plt.subplots(2, 2, figsize=(13, 11))

panels = [
    (axes[0,0], ecc_mean_M, "Mean ECC across five AF3 models", "Expected contact count"),
    (axes[0,1], ia_mean_M,  "Mean IA across five AF3 models",  "IA (Å²)"),
    (axes[1,0], ecc_sd_M,   "ECC SD across five AF3 models",   "ECC SD"),
    (axes[1,1], ia_sd_M,    "IA SD across five AF3 models",    "IA SD (Å²)"),
]

for ax, M, title, cbar_label in panels:
    im = ax.imshow(M, aspect="equal")
    ax.set_xticks(np.arange(len(CHAIN_IDS)))
    ax.set_xticklabels(CHAIN_IDS)
    ax.set_yticks(np.arange(len(CHAIN_IDS)))
    ax.set_yticklabels(CHAIN_IDS)
    ax.set_xlabel("Chain")
    ax.set_ylabel("Chain")
    ax.set_title(title)
    fig.colorbar(im, ax=ax, label=cbar_label, fraction=0.046, pad=0.04)

fig.tight_layout()
out = RESULTS_DIR / "ECC_IA_mean_SD_12x12.png"
fig.savefig(out, dpi=300, bbox_inches="tight")
plt.show()
print("Saved:", out)
```

## 5. ACP–FabZ 6×6 comparison

This isolates the biologically most relevant cross-protein block while retaining ECC and IA in their original physical/statistical units.


```python
acp_fabz_summary = pair_summary[pair_summary["pair_class"] == "ACP-FabZ"].copy()

# Build 6 x 6 matrices with ACP on rows and FabZ on columns.
def cross_matrix(df, value_col):
    M = np.full((len(ACP_CHAINS), len(FABZ_CHAINS)), np.nan)
    amap = {c:i for i,c in enumerate(ACP_CHAINS)}
    fmap = {c:i for i,c in enumerate(FABZ_CHAINS)}
    for row in df.itertuples(index=False):
        a, b = row.chain_a, row.chain_b
        if a in FABZ_CHAINS and b in ACP_CHAINS:
            a, b = b, a
        if a in ACP_CHAINS and b in FABZ_CHAINS:
            M[amap[a], fmap[b]] = getattr(row, value_col)
    return M

ECC_cross = cross_matrix(acp_fabz_summary, "ECC_mean")
IA_cross  = cross_matrix(acp_fabz_summary, "IA_mean")

fig, axes = plt.subplots(1, 2, figsize=(12, 5))
for ax, M, title, label in [
    (axes[0], ECC_cross, "ACP–FabZ mean ECC", "Expected contact count"),
    (axes[1], IA_cross,  "ACP–FabZ mean IA",  "IA (Å²)"),
]:
    im = ax.imshow(M, aspect="equal")
    ax.set_xticks(np.arange(len(FABZ_CHAINS)))
    ax.set_xticklabels(FABZ_CHAINS)
    ax.set_yticks(np.arange(len(ACP_CHAINS)))
    ax.set_yticklabels(ACP_CHAINS)
    ax.set_xlabel("FabZ chain")
    ax.set_ylabel("ACP chain")
    ax.set_title(title)
    fig.colorbar(im, ax=ax, label=label, fraction=0.046, pad=0.04)

fig.tight_layout()
out = RESULTS_DIR / "ACP_FabZ_ECC_vs_IA_6x6.png"
fig.savefig(out, dpi=300, bbox_inches="tight")
plt.show()
print("Saved:", out)
```


    
![png](ACP_FabZ_ECC_IA_results_files/ACP_FabZ_ECC_IA_results_14_0.png)
    


    Saved: results/acp_fabz_hexamer_ecc_ia_all5/ACP_FabZ_ECC_vs_IA_6x6.png


## 6. ECC versus IA

We compare ECC and IA in three subsets:

- all inter-chain pairs;
- ACP–FabZ pairs only;
- FabZ–FabZ pairs only.

Two levels are reported:

1. all individual model/pair observations;
2. five-model mean values for each chain pair.

Pearson measures linear association; Spearman measures rank association.


```python
def correlation_row(df, x="ECC", y="IA", label=""):
    q = df[[x, y]].dropna()
    if len(q) < 3 or q[x].nunique() < 2 or q[y].nunique() < 2:
        return {"subset": label, "n": len(q), "pearson_r": np.nan, "pearson_p": np.nan,
                "spearman_rho": np.nan, "spearman_p": np.nan}
    pr = pearsonr(q[x], q[y])
    sr = spearmanr(q[x], q[y])
    return {"subset": label, "n": len(q), "pearson_r": pr.statistic, "pearson_p": pr.pvalue,
            "spearman_rho": sr.statistic, "spearman_p": sr.pvalue}

corr_rows = []
for label, sub in [
    ("all_pairs_all_models", pair_all),
    ("ACP-FabZ_all_models", pair_all[pair_all.pair_class == "ACP-FabZ"]),
    ("FabZ-FabZ_all_models", pair_all[pair_all.pair_class == "FabZ-FabZ"]),
]:
    corr_rows.append(correlation_row(sub, "ECC", "IA", label))

for label, sub in [
    ("all_pairs_pair_means", pair_summary),
    ("ACP-FabZ_pair_means", pair_summary[pair_summary.pair_class == "ACP-FabZ"]),
    ("FabZ-FabZ_pair_means", pair_summary[pair_summary.pair_class == "FabZ-FabZ"]),
]:
    corr_rows.append(correlation_row(sub, "ECC_mean", "IA_mean", label))

corr_df = pd.DataFrame(corr_rows)
corr_df.to_csv(RESULTS_DIR / "ECC_IA_correlations.csv", index=False)
display(corr_df)

# Scatter plots of five-model pair means.
fig, axes = plt.subplots(1, 2, figsize=(11, 5))

for ax, pclass, title in [
    (axes[0], "ACP-FabZ", "ACP–FabZ pair means"),
    (axes[1], "FabZ-FabZ", "FabZ–FabZ pair means"),
]:
    q = pair_summary[pair_summary.pair_class == pclass].copy()
    ax.scatter(q["ECC_mean"], q["IA_mean"])
    for row in q.itertuples(index=False):
        ax.annotate(f"{row.chain_a}-{row.chain_b}",
                    (row.ECC_mean, row.IA_mean),
                    fontsize=7, alpha=0.75)
    ax.set_xlabel("Mean ECC")
    ax.set_ylabel("Mean IA (Å²)")
    ax.set_title(title)

fig.tight_layout()
out = RESULTS_DIR / "ECC_vs_IA_pair_mean_scatter.png"
fig.savefig(out, dpi=300, bbox_inches="tight")
plt.show()
print("Saved:", out)
```


<div>
<style scoped>
    .dataframe tbody tr th:only-of-type {
        vertical-align: middle;
    }

    .dataframe tbody tr th {
        vertical-align: top;
    }

    .dataframe thead th {
        text-align: right;
    }
</style>
<table border="1" class="dataframe">
  <thead>
    <tr style="text-align: right;">
      <th></th>
      <th>subset</th>
      <th>n</th>
      <th>pearson_r</th>
      <th>pearson_p</th>
      <th>spearman_rho</th>
      <th>spearman_p</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th>0</th>
      <td>all_pairs_all_models</td>
      <td>330</td>
      <td>0.973419</td>
      <td>5.024790e-212</td>
      <td>0.768795</td>
      <td>1.179249e-65</td>
    </tr>
    <tr>
      <th>1</th>
      <td>ACP-FabZ_all_models</td>
      <td>180</td>
      <td>0.957680</td>
      <td>3.330225e-98</td>
      <td>0.697427</td>
      <td>1.497738e-27</td>
    </tr>
    <tr>
      <th>2</th>
      <td>FabZ-FabZ_all_models</td>
      <td>75</td>
      <td>0.998523</td>
      <td>4.193523e-94</td>
      <td>0.932751</td>
      <td>4.510009e-34</td>
    </tr>
    <tr>
      <th>3</th>
      <td>all_pairs_pair_means</td>
      <td>66</td>
      <td>0.977693</td>
      <td>4.303253e-45</td>
      <td>0.755908</td>
      <td>2.185889e-13</td>
    </tr>
    <tr>
      <th>4</th>
      <td>ACP-FabZ_pair_means</td>
      <td>36</td>
      <td>0.992365</td>
      <td>1.710671e-32</td>
      <td>0.656370</td>
      <td>1.381468e-05</td>
    </tr>
    <tr>
      <th>5</th>
      <td>FabZ-FabZ_pair_means</td>
      <td>15</td>
      <td>0.998672</td>
      <td>3.920459e-18</td>
      <td>0.963232</td>
      <td>8.521625e-09</td>
    </tr>
  </tbody>
</table>
</div>



    
![png](ACP_FabZ_ECC_IA_results_files/ACP_FabZ_ECC_IA_results_16_1.png)
    


    Saved: results/acp_fabz_hexamer_ecc_ia_all5/ECC_vs_IA_pair_mean_scatter.png


## 7. Residue coupling profiles for ACP and FabZ

The profiles are averaged across the five AF3 models **for each chain separately**. This preserves the six copies rather than pooling them into one sequence-average.

The plotted PAE-derived coupling is the same type of quantity used previously for the ACP H2 analysis: for each residue, affinities are summed over all residues of the opposite protein group.


```python
profile_summary = (
    profiles_df
    .groupby(["protein_type", "chain", "residue_index", "partner_group"], as_index=False)
    .agg(
        pae_coupling_mean=("pae_coupling_to_partner_group", "mean"),
        pae_coupling_sd=("pae_coupling_to_partner_group", "std"),
        contact_ecc_mean=("contact_ecc_to_partner_group", "mean"),
        contact_ecc_sd=("contact_ecc_to_partner_group", "std"),
        n_models=("model", "nunique"),
    )
)
profile_summary.to_csv(RESULTS_DIR / "residue_profiles_summary_mean_sd.csv", index=False)

# PAE-derived coupling profiles: ACP and FabZ.
fig, axes = plt.subplots(1, 2, figsize=(15, 5))

for chain in ACP_CHAINS:
    q = profile_summary[(profile_summary.protein_type == "ACP") &
                        (profile_summary.chain == chain)]
    axes[0].plot(q.residue_index, q.pae_coupling_mean, label=f"ACP {chain}")
axes[0].set_title("ACP residue coupling to all FabZ chains\nmean over five AF3 models")
axes[0].set_xlabel("ACP residue index")
axes[0].set_ylabel("Total PAE-derived affinity")
axes[0].legend(fontsize=8)

for chain in FABZ_CHAINS:
    q = profile_summary[(profile_summary.protein_type == "FabZ") &
                        (profile_summary.chain == chain)]
    axes[1].plot(q.residue_index, q.pae_coupling_mean, label=f"FabZ {chain}")
axes[1].set_title("FabZ residue coupling to all ACP chains\nmean over five AF3 models")
axes[1].set_xlabel("FabZ residue index")
axes[1].set_ylabel("Total PAE-derived affinity")
axes[1].legend(fontsize=8)

fig.tight_layout()
out = RESULTS_DIR / "PAE_residue_coupling_ACP_and_FabZ.png"
fig.savefig(out, dpi=300, bbox_inches="tight")
plt.show()
print("Saved:", out)
```


    
![png](ACP_FabZ_ECC_IA_results_files/ACP_FabZ_ECC_IA_results_18_0.png)
    


    Saved: results/acp_fabz_hexamer_ecc_ia_all5/PAE_residue_coupling_ACP_and_FabZ.png



```python
# Optional companion plot: residue-level AF3 expected contact contribution.
fig, axes = plt.subplots(1, 2, figsize=(15, 5))

for chain in ACP_CHAINS:
    q = profile_summary[(profile_summary.protein_type == "ACP") &
                        (profile_summary.chain == chain)]
    axes[0].plot(q.residue_index, q.contact_ecc_mean, label=f"ACP {chain}")
axes[0].set_title("ACP residue expected-contact contribution\nmean over five AF3 models")
axes[0].set_xlabel("ACP residue index")
axes[0].set_ylabel("Sum of AF3 contact probabilities")
axes[0].legend(fontsize=8)

for chain in FABZ_CHAINS:
    q = profile_summary[(profile_summary.protein_type == "FabZ") &
                        (profile_summary.chain == chain)]
    axes[1].plot(q.residue_index, q.contact_ecc_mean, label=f"FabZ {chain}")
axes[1].set_title("FabZ residue expected-contact contribution\nmean over five AF3 models")
axes[1].set_xlabel("FabZ residue index")
axes[1].set_ylabel("Sum of AF3 contact probabilities")
axes[1].legend(fontsize=8)

fig.tight_layout()
out = RESULTS_DIR / "contact_residue_profiles_ACP_and_FabZ.png"
fig.savefig(out, dpi=300, bbox_inches="tight")
plt.show()
print("Saved:", out)
```


    
![png](ACP_FabZ_ECC_IA_results_files/ACP_FabZ_ECC_IA_results_19_0.png)
    


    Saved: results/acp_fabz_hexamer_ecc_ia_all5/contact_residue_profiles_ACP_and_FabZ.png


## 8. Per-model ACP–FabZ ECC and IA matrices

This cell makes it easy to inspect whether the interface pattern is stable or rearranged among the five AF3 outputs.


```python
fig, axes = plt.subplots(len(MODEL_INDICES), 2, figsize=(10, 4 * len(MODEL_INDICES)))

for r, model_index in enumerate(MODEL_INDICES):
    q = pair_all[(pair_all.model == model_index) & (pair_all.pair_class == "ACP-FabZ")]
    ecc_m = cross_matrix(q.rename(columns={"ECC": "value"}), "value")
    ia_m = cross_matrix(q.rename(columns={"IA": "value"}), "value")

    for c, (M, title, label) in enumerate([
        (ecc_m, f"Model {model_index}: ACP–FabZ ECC", "ECC"),
        (ia_m,  f"Model {model_index}: ACP–FabZ IA", "IA (Å²)"),
    ]):
        ax = axes[r, c]
        im = ax.imshow(M, aspect="equal")
        ax.set_xticks(np.arange(len(FABZ_CHAINS)))
        ax.set_xticklabels(FABZ_CHAINS)
        ax.set_yticks(np.arange(len(ACP_CHAINS)))
        ax.set_yticklabels(ACP_CHAINS)
        ax.set_xlabel("FabZ chain")
        ax.set_ylabel("ACP chain")
        ax.set_title(title)
        fig.colorbar(im, ax=ax, label=label, fraction=0.046, pad=0.04)

fig.tight_layout()
out = RESULTS_DIR / "ACP_FabZ_ECC_IA_all_five_models.png"
fig.savefig(out, dpi=250, bbox_inches="tight")
plt.show()
print("Saved:", out)
```


    
![png](ACP_FabZ_ECC_IA_results_files/ACP_FabZ_ECC_IA_results_21_0.png)
    


    Saved: results/acp_fabz_hexamer_ecc_ia_all5/ACP_FabZ_ECC_IA_all_five_models.png


## 9. Output files

The most useful tables for later manuscript work are:

- `pairwise_ECC_IA_all_models.csv` — one row per model and chain pair;
- `pairwise_ECC_IA_summary_mean_sd.csv` — five-model mean/SD/CV per pair;
- `residue_profiles_all_models.csv` — every residue, every chain, every model;
- `residue_profiles_summary_mean_sd.csv` — five-model residue summaries;
- `ECC_IA_correlations.csv` — Pearson/Spearman comparisons;
- `af3_model_confidence_summary.csv` — model-level AF3 confidence metadata.


```python
print("Results written to:", RESULTS_DIR.resolve())
for p in sorted(RESULTS_DIR.glob("*")):
    if p.is_file():
        print(f"{p.name:50s} {p.stat().st_size/1024:9.1f} KB")
```

    Results written to: /workspaces/alphafold-pae-laplacian/results/acp_fabz_hexamer_ecc_ia_all5
    ACP_FabZ_ECC_IA_all_five_models.png                    403.6 KB
    ACP_FabZ_ECC_vs_IA_6x6.png                             108.2 KB
    ECC_IA_correlations.csv                                  0.7 KB
    ECC_vs_IA_pair_mean_scatter.png                        133.2 KB
    PAE_residue_coupling_ACP_and_FabZ.png                  779.9 KB
    af3_model_confidence_summary.csv                         0.2 KB
    contact_residue_profiles_ACP_and_FabZ.png              360.8 KB
    ia_model_0.csv                                           6.0 KB
    ia_model_1.csv                                           5.9 KB
    ia_model_2.csv                                           6.0 KB
    ia_model_3.csv                                           5.9 KB
    ia_model_4.csv                                           5.9 KB
    pairwise_ECC_IA_all_models.csv                          22.0 KB
    pairwise_ECC_IA_summary_mean_sd.csv                      5.5 KB
    pairwise_ECC_all_models.csv                             17.8 KB
    pairwise_IA_all_models.csv                              29.3 KB
    residue_profiles_all_models.csv                        309.8 KB
    residue_profiles_summary_mean_sd.csv                    95.7 KB



