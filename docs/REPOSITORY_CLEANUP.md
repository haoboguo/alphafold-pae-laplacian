# Repository cleanup and reproducibility

Baseline commit: `f542e1ac1358f69b1b7fb5bacfda8642593a99ee`.

## Retained

All original input archives, shared source modules, manuscript notebooks, numerical tables, plots, static signed B-factor PDBs, and Figure 7 outputs. Scientific parameters and calculations are unchanged. Existing exported reports are retained.

## Removed from the working tree

- 3355 generated PDB trajectory frames (not original structural models or static participation PDBs).
- 256 generated VMD trajectory loaders/commands that reference those frames.
- One tracked macOS metadata file (`.DS_Store`).
- Two redundant root-level notebooks whose cell sources match their manuscript versions: `af3_acp_fabz_6x6_four_operators_all5.ipynb` → `manuscript/03_four_operator_6x6_allmodels.ipynb`; `acp2_3_fabz1_h2_anchor_analysis.ipynb` → `manuscript/06_asymmetric_2to1_3to1.ipynb`.
- Three earlier notebook versions moved into `archive/superseded/`, rather than discarded: `acp_fabz_oligomer_spectral_summary_fixed.ipynb`, `acp_fabz_chain_residue_profiles_summary.ipynb`, `acp_fabz_h2_anchor_analysis.ipynb`.

Git history is not rewritten. Exact baseline files are recoverable from the commit above. Stored snapshot manifests describe generated outputs; rerun the generating notebook before using the trajectory paths listed there.

## Regeneration map

| Output | Generating notebook (run from repository root) |
| --- | --- |
| `results/v2_snapshots/` | `manuscript/00_combined_control.ipynb` |
| `results/acp1_fabz1_network_laplacian/` | `af3_acp1_fabz1_network_laplacian.ipynb` |
| `results/acp2_fabz2_network_laplacian/` | `af3_acp2_fabz2_network_laplacian.ipynb` |
| `results/acp3_fabz3_network_laplacian/` | `acp3_fabz3_network_laplacian.ipynb` |
| `results/acp5_fabz5_network_laplacian/` | `acp5_fabz5_network_laplacian.ipynb` |
| `results/acp_homodimer_network_laplacian/` | `acp_homodimer_network_laplacian.ipynb` |
| `results/fabz_homodimer_network_laplacian/` | `fabz_homodimer_network_laplacian.ipynb` |
| `results/acp_fabz_hexamer_rin_workflow/` | `archive/rin/af3_hexamer_rin_igraph_workflow_v6_fixed3.ipynb` |

Older notebooks may require their original settings or kernel dependencies. Regeneration has not been executed as part of this cleanup.

## Historical naming

The correct biological name is FabZ, not FebZ. Some original AF3 ZIP filenames use `febz`, including `fold_e_coli_acp_febz_hexamer.zip` and the `*febz*` scaffold-control archives. These names and the embedded AF3 job identifiers are preserved deliberately: renaming only the ZIP or globally replacing strings risks breaking existing notebooks and output paths. Use **AcpP–FabZ** in prose and figures.

## Public release checklist

Review data/code redistribution rights and the complete Git history before changing repository visibility. This cleanup does not remove historical data or certify release permissions. Choose a license only after verifying rights. Pin a manuscript release tag and add citation metadata when appropriate.
