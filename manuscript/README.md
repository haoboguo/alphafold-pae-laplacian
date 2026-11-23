# ACP–FabZ manuscript workflow

This directory contains the cleaned analysis path for the first ACP–FabZ manuscript.

1. `01_stoichiometry_1to6.ipynb` — stoichiometric spectral staircase
2. `02_homodimer_controls.ipynb` — combined ACP/FabZ homodimer controls across all five AF3 models
3. `03_four_operator_6x6_allmodels.ipynb` — M0–M3 comparison for the 6:6 system
4. `04_chain_subspace_analysis.ipynb` — chain/residue participation and low-subspace organization
5. `05_h2_interface_analysis.ipynb` — H2 structural-interface support
6. `06_asymmetric_2to1_3to1.ipynb` — asymmetric occupancy/attachment controls
7. `07_summary_figures.ipynb` — reserved for manuscript-only figure assembly

Shared code belongs in `src/`; manuscript notebooks should avoid re-defining common PAE operators, AF3 ZIP parsing, spectral decomposition, or snapshot helpers.

Existing exploratory notebooks are retained under `archive/` or on `main` for provenance.

The organized V2 control snapshots are under:
`results/manuscript_controls/v2_snapshots/`.
