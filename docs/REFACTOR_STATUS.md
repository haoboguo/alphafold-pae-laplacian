# Manuscript refactor status

## Completed

- Created `manuscript-refactor` without modifying `main`.
- Added manuscript workflow and analysis map.
- Consolidated ACP and FabZ homodimer controls into `manuscript/02_homodimer_controls.ipynb`.
- Organized all existing V2 pseudo-morph snapshots for ACP/FabZ homodimers:
  5 AF3 models × 11 frames × 2 systems = 110 PDB files.
- Added shared modules:
  - `src/operators.py`
  - `src/af3_utils.py`
  - `src/spectral.py`
  - `src/interfaces.py`
- Refactored the following notebooks to reuse shared code:
  - `02_homodimer_controls.ipynb`
  - `04_chain_subspace_analysis.ipynb`
  - `05_h2_interface_analysis.ipynb`
  - `06_asymmetric_2to1_3to1.ipynb`
- Archived superseded RIN, old control, old oligomer-summary, and old four-operator notebooks.
- Added repository housekeeping rules for macOS/Python/Jupyter artifacts.

## Deliberately left mostly unchanged

### 01_stoichiometry_1to6.ipynb
This notebook is primarily a results-summary notebook that reads existing CSV outputs. It contains little duplicated AF3/graph implementation, so aggressive refactoring is unnecessary.

### 03_four_operator_6x6_allmodels.ipynb
This is currently a large executed notebook (>11 MB). Its four-operator logic matches the shared definitions in `src/operators.py`, but the connector cannot safely replace the entire notebook in one write at this size. The file remains intact and should be treated as the authoritative executed four-operator analysis until a smaller clean version is created.

A future lightweight version should import `src.operators.four_operators` and write compact CSV/NPZ outputs, while the current executed notebook is archived for provenance.

## Principle

Refactoring must not change scientific results. Shared code should reduce implementation drift while preserving the original calculations and outputs.
