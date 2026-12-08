# AlphaFold PAE Laplacian

Graph-spectral analysis of AlphaFold predicted aligned error (PAE), with AcpP (ACP)–FabZ assemblies as the principal manuscript case study. This independent research project investigates how confidence-derived network operators reveal low-dimensional organization in predicted protein complexes.

## Scientific framework

```text
PAE -> Gaussian effective coupling -> graph Laplacian -> low-dimensional spectrum
```

The four-operator comparison separates symmetrization from the nonlinear uncertainty-to-coupling transform.

| Operator | Representation |
| --- | --- |
| M0 | Symmetric raw PAE |
| M1 | Symmetric Gaussian coupling and normalized graph Laplacian |
| M2 | Asymmetric Gaussian coupling and directed transition operator |
| M3 | Raw asymmetric PAE |

Analyses address stoichiometric spectral organization, low-mode subspaces, structural interfaces, row-wise coupling entropy, pLDDT associations, occupancy and scaffold controls. Graph modes are not physical normal modes; AF3 models are not a thermodynamic ensemble. Coupling entropy is a descriptor of normalized effective weights, not thermodynamic entropy. See [analysis map](docs/ANALYSIS_MAP.md).

## Getting started

```bash
git clone https://github.com/haoboguo/alphafold-pae-laplacian.git
cd alphafold-pae-laplacian
git switch main
python -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python -m jupyterlab
```

Select the corresponding Python 3 kernel. Requirements are unpinned and based on imports; clean-environment installation of the current main revision has not been verified. Some notebooks have their own package-install cells.

Start from the repository root. Notebooks 03 and 06 use relative paths; in a fresh kernel, if the working directory is the manuscript folder, run this temporary setup cell before existing code:

```python
from pathlib import Path
import os
if Path.cwd().name == "manuscript":
    os.chdir(Path.cwd().parent)
assert Path("data").is_dir() and Path("src").is_dir()
```

No new AF3 prediction is needed for these notebooks. Run 00 before 01 to regenerate its common spectrum table, and 03 before 07 if regenerating the participation comparison. See [workflow](manuscript/WORKFLOW.md). Some calculations and visualization exports may be expensive or produce substantial output.

## Manuscript workflow (main)

| Notebook | Analysis | Outputs under repository root |
| --- | --- | --- |
| [00_combined_control.ipynb](manuscript/00_combined_control.ipynb) | AF3 ZIP loading, common spectrum and V2 visualization exports | `results/v2_snapshots/` |
| [01_stoichiometry_1to6.ipynb](manuscript/01_stoichiometry_1to6.ipynb) | 1:1–6:6 spectral staircase; reads the spectrum from 00 | `results/acp_fabz_oligomer_spectral_summary/` |
| [03_four_operator_6x6_allmodels.ipynb](manuscript/03_four_operator_6x6_allmodels.ipynb) | M0–M3 comparison across five 6:6 models | `results/acp_fabz_6x6_four_operators_all5/` |
| [04_chain_subspace_analysis.ipynb](manuscript/04_chain_subspace_analysis.ipynb) | Chain/residue participation and H2 low-subspace profiles | `results/acp_fabz_oligomer_profiles_summary/` |
| [05_h2_interface_analysis.ipynb](manuscript/05_h2_interface_analysis.ipynb) | Geometric and expected contacts, recurrence and H2 enrichment | `results/acp_fabz_h2_anchor_analysis/` |
| [06_asymmetric_2to1_3to1.ipynb](manuscript/06_asymmetric_2to1_3to1.ipynb) | Asymmetric ACP attachment controls (2:1, 3:1) | `results/acp2_3_fabz1_h2_anchor_analysis/` |
| [07_constraint_entropy_6x6.ipynb](manuscript/07_constraint_entropy_6x6.ipynb) | Coupling entropy, kernel-width sensitivity and spectral participation | `results/acp_fabz_6x6_constraint_entropy/` |
| [08_entropy_plddt_6x6.ipynb](manuscript/08_entropy_plddt_6x6.ipynb) | Residue coupling entropy vs AF3 pLDDT in 6:6 | `results/acp_fabz_6x6_entropy_plddt/` |
| [09_entropy_plddt_controls.ipynb](manuscript/09_entropy_plddt_controls.ipynb) | PAE, degree and intra/inter-chain entropy controls | `results/acp_fabz_entropy_plddt_controls/` |
| [10_acp_occupancy_scaffold_controls.ipynb](manuscript/10_acp_occupancy_scaffold_controls.ipynb) | ACP occupancy and FabZ-only scaffold controls | `results/acp_fabz_occupancy_controls/` |
| [11_fig7_spectral_participation.ipynb](manuscript/11_fig7_spectral_participation.ipynb) | V2–V7 projector-diagonal participation mapped onto structure | `results/fig7_spectral_participation/` |

Notebook 02 is not present on main; the separate homodimer notebook remains on manuscript-refactor, while main uses the broader combined-control workflow (00). Figure assignments are provisional except for the existing Fig. 7 mapping notebook. The Q9Y223 example and exploratory notebooks remain available separately.

## Reproducibility

On 2026-12-08 the repository owner ran six notebooks on a separate manuscript-refactor revision ([validated commit](https://github.com/haoboguo/alphafold-pae-laplacian/commit/34202af0d75c8c2b1f09cb8b4e7d1e0fdb02672f)). Four reference CSVs from the four-operator analysis passed numerical comparison (rtol=1e-6; atol=1e-8; maximum reported absolute difference 5.457e-11). See [validation record](docs/REPRODUCIBILITY.md) for precise scope, procedure and limitations.

Main contains newer and different workflows, including notebooks 07–11. The six-notebook test does not certify current main revisions or all manuscript conclusions. No independent CI or experimental validation is claimed.

## Repository layout

- [manuscript/](manuscript/) — principal analysis notebooks and workflow.
- [src/](src/) — shared operators, AF3 Server parsing, series discovery and V2 export.
- [data/](data/) — AlphaFold inputs and example assets.
- [results/](results/) — numerical and visualization outputs.
- [docs/](docs/) — analysis map, reproducibility and provenance.
- [archive/](archive/) and root exploratory notebooks — historical analyses.

## Legacy filenames

Some legacy data filenames contain `febz` instead of `fabz` (FabZ). These filenames are retained for backward compatibility with existing notebooks and data-loading paths.

## Data provenance, licensing and citation

### License and scope

Copyright (c) 2026 Hao-Bo Guo.

- **Original software:** the author-owned Python analysis code in `src/`, original code cells in Jupyter notebooks (including exploratory and archived notebooks), and associated author-owned software documentation are licensed under the [MIT License](LICENSE), unless explicitly indicated otherwise. The MIT License permits reuse, modification, redistribution and commercial use of that software, subject to retention of the copyright and permission notices.
- **Third-party data and materials:** AlphaFold Protein Structure Database (AFDB) inputs, AlphaFold 3 predictions, third-party code and other third-party materials are not relicensed under MIT. They remain subject to their respective upstream licenses, terms of use and attribution requirements.
- **Analysis outputs and manuscript materials:** data files, numerical results, figures, notebook outputs, predicted or modified structures and manuscript materials are outside the blanket MIT grant. Applicable upstream conditions continue to govern third-party data and derivatives; no additional permission to reuse these materials is granted by the software license.

See [data provenance and release checklist](docs/DATA_PROVENANCE.md) for source attribution and applicable third-party terms. The MIT License does not override any applicable third-party conditions. For AlphaFold Server predictions and substantially derived materials, see the [required output terms notice](Legally%20Binding%20Terms%20of%20Use.txt) and the [AlphaFold Server Output Terms of Use](https://alphafoldserver.com/output-terms). The outputs and derivatives remain subject to applicable use restrictions, including restrictions on commercial use. Analysis modifications include PAE-derived transformations, graph spectra, contact analyses and modified predicted-coordinate pseudo-morphs. This repository is an independent research project and is not affiliated with or endorsed by the AlphaFold developers.

The manuscript is in preparation. For background on AlphaFold 3, cite Abramson et al., *Nature* (2024), [doi:10.1038/s41586-024-07487-w](https://doi.org/10.1038/s41586-024-07487-w), as well as the applicable AFDB source and prediction notices. A formal citation for this project will be added when the manuscript or archived release is available.
