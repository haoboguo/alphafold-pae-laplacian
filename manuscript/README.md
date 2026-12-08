# ACP–FabZ manuscript workflow

This directory contains six execution-tested analysis notebooks for the ACP–FabZ manuscript.

| Notebook | Role | Output directory under repository root |
| --- | --- | --- |
| `01_stoichiometry_1to6.ipynb` | Stoichiometric spectral staircase from existing CSVs | `results/acp_fabz_oligomer_spectral_summary/` |
| `02_homodimer_controls.ipynb` | Combined ACP/FabZ homodimer controls across five AF3 models | `results/manuscript_controls/` |
| `03_four_operator_6x6_allmodels.ipynb` | M0–M3 comparison across five 6:6 models | `results/acp_fabz_6x6_four_operators_all5/` |
| `04_chain_subspace_analysis.ipynb` | Chain/residue participation and low-subspace organization | `results/acp_fabz_oligomer_profiles_summary/` |
| `05_h2_interface_analysis.ipynb` | H2 structural-interface support | `results/acp_fabz_h2_anchor_analysis/` |
| `06_asymmetric_2to1_3to1.ipynb` | Asymmetric occupancy/attachment controls | `results/acp2_3_fabz1_h2_anchor_analysis/` |

Notebook 07 is reserved for future manuscript figure assembly and is not yet present.

## Running the notebooks

Install the core dependencies from [requirements.txt](../requirements.txt), select the corresponding Python kernel and restart the kernel before Run All. Open Jupyter from the repository root. The repaired notebooks resolve paths against the repository root even if started from this directory. A useful initial smoke test is notebook 02, followed by 01 and then 03–06. Notebook 03 performs the full 6:6 four-operator comparison and can be more computationally expensive.

Shared code belongs in `src/`. Notebooks 02, 04, 05 and 06 reuse shared helpers; 03 retains its authoritative executed implementation. Existing exploratory notebooks are retained for provenance.

The organized V2 control pseudo-morph snapshots are in `results/manuscript_controls/v2_snapshots/`. They are visualizations of graph modes, not physical trajectories.

See [the analysis map](../docs/ANALYSIS_MAP.md) and [reproducibility record](../docs/REPRODUCIBILITY.md) for validation scope and numerical results. See [data provenance](../docs/DATA_PROVENANCE.md) before redistributing inputs or derived products.
