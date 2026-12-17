# CG-FEM — Coarse-Graining and Finite Element Analysis of AlphaFold Confidence Fields

Independent research track extending the original confidence-field manuscript. Current work uses graph-based Galerkin reduction; continuous-space FEM and enriched bases are future work.

Run notebooks from the repository root or CG-FEM/notebooks, in numerical order. Shared input archives and Python modules remain in repository-level data/ and src/. Outputs go to CG-FEM/results/. Notebook 15 reads notebook 14 results; notebook 16 reads notebook 15 results.

| Notebook | Purpose |
|---|---|
| 12 | Residue-level spatial confidence graphs |
| 13 | Illustrative V2–V7 Cartesian embeddings (not physical displacements) |
| 14 | Chain-level network and degree-weighted Galerkin projection |
| 15 | Five AF3 models of 6:6 |
| 16 | All samples of 0:6 and 3:6; comparison with 6:6 |

Original manuscript notebooks 00–11 and their results are unchanged. Future work: multidomain systems, basis enrichment, spectral convergence, adaptive resolution and sigma sensitivity. Confidence coupling is not physical stiffness or binding energy.
