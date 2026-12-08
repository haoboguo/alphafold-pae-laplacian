# AlphaFold PAE–Laplacian analysis

Graph-spectral analysis of AlphaFold predicted aligned error (PAE), with the E. coli AcpP–FabZ assemblies as the principal case study.

## Overview

The analysis transforms directional PAE into symmetric Gaussian effective coupling weights and a normalized graph Laplacian. It examines low nontrivial eigenvalues, individual eigenvectors, and collective low-frequency spectral subspaces. Residue participation is the diagonal of the orthogonal projector onto the selected subspace. These are confidence-derived graph descriptors, not Cartesian normal modes or experimentally measured dynamics.

## Start here

- [Manuscript workflow](manuscript/WORKFLOW.md): notebook order, dependencies, and output locations.
- [Analysis map](docs/ANALYSIS_MAP.md): scientific questions and interpretation guardrails.
- [Figure 7 spectral participation](manuscript/11_fig7_spectral_participation.ipynb): export the V2–V7 residue scores to the PDB B-factor field for VMD and plot chain participation.
- [Repository cleanup notes](docs/REPOSITORY_CLEANUP.md): legacy filenames, regenerated outputs, and retained provenance.

## Repository layout

| Directory | Purpose |
| --- | --- |
| `src/` | Shared AF3 ZIP readers, PAE operators, graph construction and snapshot export |
| `manuscript/` | Manuscript-oriented notebooks |
| `data/` | Original AF3 Server archives and AFDB example |
| `results/` | Numerical tables, plots, static visualization PDBs and Figure 7 outputs |
| `archive/` | Superseded exploratory notebooks |

Some original standalone notebooks and exported reports remain at the repository root, including the AFDB example and legacy residue-interaction network workflows. Run the legacy notebooks from the repository root, not from inside archive directories.

## Getting started

Use a Python/Jupyter environment with NumPy, SciPy, pandas, matplotlib and Biopython; individual notebooks declare their additional dependencies. Run from the repository root or follow the notebook's path setup. See the workflow for the order of dependent analyses.

Original AF3 archives are kept unchanged, including historic filenames with the spelling `febz`. The biological protein name is **FabZ**. This preserves existing job identifiers, path references and reproducibility.

Generated trajectory frames are intentionally not tracked; the notebooks can recreate them. No scientific input data or numerical result tables have been removed by this cleanup. The manuscript is in preparation; no release DOI or publication is claimed here.
