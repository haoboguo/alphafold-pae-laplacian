# ACP–FabZ manuscript workflow

Main is the publication candidate. It contains eleven principal notebooks.

| Notebook | Analysis | Outputs under repository root |
| --- | --- | --- |
| [00_combined_control.ipynb](00_combined_control.ipynb) | AF3 ZIP loading, common spectrum and V2 visualization exports | `results/v2_snapshots/` |
| [01_stoichiometry_1to6.ipynb](01_stoichiometry_1to6.ipynb) | 1:1–6:6 spectral staircase; reads the spectrum from 00 | `results/acp_fabz_oligomer_spectral_summary/` |
| [03_four_operator_6x6_allmodels.ipynb](03_four_operator_6x6_allmodels.ipynb) | M0–M3 comparison across five 6:6 models | `results/acp_fabz_6x6_four_operators_all5/` |
| [04_chain_subspace_analysis.ipynb](04_chain_subspace_analysis.ipynb) | Chain/residue participation and H2 low-subspace profiles | `results/acp_fabz_oligomer_profiles_summary/` |
| [05_h2_interface_analysis.ipynb](05_h2_interface_analysis.ipynb) | Geometric and expected contacts, recurrence and H2 enrichment | `results/acp_fabz_h2_anchor_analysis/` |
| [06_asymmetric_2to1_3to1.ipynb](06_asymmetric_2to1_3to1.ipynb) | Asymmetric ACP attachment controls (2:1, 3:1) | `results/acp2_3_fabz1_h2_anchor_analysis/` |
| [07_constraint_entropy_6x6.ipynb](07_constraint_entropy_6x6.ipynb) | Coupling entropy, kernel-width sensitivity and spectral participation | `results/acp_fabz_6x6_constraint_entropy/` |
| [08_entropy_plddt_6x6.ipynb](08_entropy_plddt_6x6.ipynb) | Residue coupling entropy vs AF3 pLDDT in 6:6 | `results/acp_fabz_6x6_entropy_plddt/` |
| [09_entropy_plddt_controls.ipynb](09_entropy_plddt_controls.ipynb) | PAE, degree and intra/inter-chain entropy controls | `results/acp_fabz_entropy_plddt_controls/` |
| [10_acp_occupancy_scaffold_controls.ipynb](10_acp_occupancy_scaffold_controls.ipynb) | ACP occupancy and FabZ-only scaffold controls | `results/acp_fabz_occupancy_controls/` |
| [11_fig7_spectral_participation.ipynb](11_fig7_spectral_participation.ipynb) | V2–V7 projector-diagonal participation mapped onto structure | `results/fig7_spectral_participation/` |

See [WORKFLOW.md](WORKFLOW.md) for dependencies and run order, [root README](../README.md) for installation and working-directory notes, and [reproducibility record](../docs/REPRODUCIBILITY.md) for the historical test on manuscript-refactor. Notebook 02 belongs to that separate branch and is not a required main workflow file. Main's newer notebooks have not been covered by that validation.

The AF3 inputs and legacy filenames remain unchanged. V2 pseudo-morphs and V2–V7 structure mappings are graph-mode visualizations, not molecular dynamics trajectories.
