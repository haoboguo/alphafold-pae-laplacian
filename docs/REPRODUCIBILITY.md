# Reproducibility record

## Scope: historical validation of manuscript-refactor, 2026-12-08

**This record documents the tested `manuscript-refactor` revision, not the current `main` workflow.** Main has a different combined control notebook (00 instead of 02), shared modules and additional notebooks 07–11. No new main execution or numerical verification is claimed here. The recorded comparison can be reproduced at the fixed commit below.

Execution environment: GitHub Codespaces, Python 3 Jupyter kernel. Exact Python, OS and dependency versions were not recorded during this run. This record is based on the repository owner's reported execution and terminal comparison output, not an independent CI run.

Validated notebook revision: [34202af0d75c8c2b1f09cb8b4e7d1e0fdb02672f](https://github.com/haoboguo/alphafold-pae-laplacian/commit/34202af0d75c8c2b1f09cb8b4e7d1e0fdb02672f).
The changes resolved data/output paths relative to the repository root, without intentionally changing scientific parameters. All six notebooks in `manuscript/` completed after kernel restart and Run All. Notebook 01 summarizes existing eigenspectrum CSVs rather than recomputing them from raw PAE. Notebook 03 recomputes four operators for the five 6:6 AF3 models. Notebook 02 generated new homodimer summaries and plots.

## Execution coverage

| Notebook | Status |
| --- | --- |
| 01_stoichiometry_1to6.ipynb | PASS |
| 02_homodimer_controls.ipynb | PASS |
| 03_four_operator_6x6_allmodels.ipynb | PASS |
| 04_chain_subspace_analysis.ipynb | PASS |
| 05_h2_interface_analysis.ipynb | PASS |
| 06_asymmetric_2to1_3to1.ipynb | PASS |

## Numerical comparison of the four-operator analysis

The newly generated tables were compared with the previously tracked CSVs in `results/acp_fabz_6x6_four_operators_all5/`. Rows were aligned by their identifiers, columns checked, and numeric columns compared with NumPy allclose (rtol=1e-6, atol=1e-8, equal_nan=True). Non-numeric columns were checked for equality. All four comparisons passed.

| CSV | Maximum reported absolute difference across numeric columns | Status |
| --- | ---: | --- |
| all5_chain_participation.csv | 9.492e-14 | PASS |
| all5_operator_summary.csv | 5.995e-15 | PASS |
| all5_spectra_long.csv | 5.457e-11 | PASS |
| all5_subspace_principal_cosines.csv | 3.959e-12 | PASS |

PAE asymmetry, Gaussian weight asymmetry, detected low-mode counts and spectral-gap indices were identical. The original four CSVs were retained in Git because the recalculated values met the comparison tolerances. The three homodimer outputs were added in the validated commit.

## Re-run the comparison

For the original validated workflow, use a clean checkout of the fixed revision below (e.g. a separate clone or Git worktree). The current main notebook 03 can also be compared with that reference, but must be independently executed before claiming equivalence. Run the notebook with a fresh kernel, then from the repository root compare against the fixed validation commit:

```bash
python - <<'PY'
import io
import subprocess
from pathlib import Path
import numpy as np
import pandas as pd

ref = "34202af0d75c8c2b1f09cb8b4e7d1e0fdb02672f"
root = Path("results/acp_fabz_6x6_four_operators_all5")
keys = {
    "all5_chain_participation.csv": ["model_id", "operator", "chain"],
    "all5_operator_summary.csv": ["model_id"],
    "all5_spectra_long.csv": ["model_id", "operator", "mode_index"],
    "all5_subspace_principal_cosines.csv": ["model_id", "comparison"],
}
passed = True
for name, columns in keys.items():
    path = root / name
    original = subprocess.check_output(
        ["git", "show", f"{ref}:{path.as_posix()}"], text=True
    )
    old = pd.read_csv(io.StringIO(original)).set_index(columns).sort_index()
    new = pd.read_csv(path).set_index(columns).sort_index()
    if (not old.index.is_unique or not new.index.is_unique
        or not old.index.equals(new.index)
        or not old.columns.equals(new.columns)):
        print(name, "FAIL: inconsistent rows or columns")
        passed = False
        continue
    for col in old.columns:
        if pd.api.types.is_numeric_dtype(old[col]):
            a = old[col].to_numpy(dtype=float)
            b = new[col].to_numpy(dtype=float)
            ok = np.allclose(a, b, rtol=1e-6, atol=1e-8, equal_nan=True)
            d = np.abs(a-b)
            finite = d[np.isfinite(d)]
            delta = finite.max() if finite.size else float("nan")
            print(name, col, f"{delta:.3e}", "PASS" if ok else "CHECK")
        else:
            ok = old[col].equals(new[col])
            print(name, col, "PASS" if ok else "CHECK")
        passed = passed and bool(ok)
raise SystemExit(0 if passed else 1)
PY
```

## Interpretation and limits

- This is execution validation of six notebooks and quantitative comparison of four CSVs from notebook 03, not a complete independent reproduction of every manuscript result.
- Graph eigenvectors can change sign; a nearly degenerate subspace may rotate without changing its projector or principal angles. Compare the appropriate invariant quantities.
- No claim of physical dynamics, experimental validation, or independent AF3 prediction reproducibility follows from these tests.
- Exact software versions, fresh-environment installation testing and CI remain outstanding. The unpinned requirements file is an installation starting point, not a verified lockfile.
- The large local entropy residue-descriptor CSV was not committed or part of this validation.
