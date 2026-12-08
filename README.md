# AlphaFold PAE Laplacian

Graph-spectral analysis of AlphaFold predicted aligned error (PAE), with the ACP–FabZ assemblies as the principal case study. This independent research project investigates how confidence-derived network operators reveal low-dimensional organization in predicted protein complexes.

## Scientific framework

```text
PAE -> Gaussian effective coupling -> graph Laplacian -> low-dimensional spectrum
```

For symmetric PAE, the Gaussian coupling matrix defines an undirected normalized graph Laplacian. The four-operator comparison separates the effects of symmetrization and the nonlinear uncertainty-to-coupling transform:

| Operator | Representation |
| --- | --- |
| M0 | Symmetric raw PAE |
| M1 | Symmetric Gaussian coupling and normalized graph Laplacian |
| M2 | Asymmetric Gaussian coupling and directed transition operator |
| M3 | Raw asymmetric PAE |

The ACP–FabZ case study examines stoichiometry, homodimer controls, low-dimensional subspace organization, and structural interface evidence. Graph modes are not physical normal modes, and AF3 models are not a thermodynamic ensemble. See [analysis map](docs/ANALYSIS_MAP.md) for interpretation guardrails.

## Getting started

Clone the repository and install the core notebook dependencies in a Python 3 environment:

```bash
git clone https://github.com/haoboguo/alphafold-pae-laplacian.git
cd alphafold-pae-laplacian
git switch manuscript-refactor
python -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python -m jupyterlab
```

In GitHub Codespaces, use the existing Python environment if preferred and install the requirements there. Select the corresponding Python kernel. The six manuscript notebooks were tested with their input and output paths resolved relative to the repository root. Launching Jupyter from that root is recommended. Some existing notebooks also include a package-install cell; it may be skipped if dependencies are already installed. Exact package versions for the validation run were not captured, so the requirements are a starting environment rather than a reproducible lockfile.

No new AlphaFold prediction or external data download is needed for these six notebooks; they use the inputs or intermediate tables already tracked in this repository.

## Manuscript workflow

The following notebooks are in [manuscript/](manuscript/). Figure topics are provisional until the manuscript layout is finalized.

| Notebook | Analysis and figure topic | Main outputs |
| --- | --- | --- |
| [01](manuscript/01_stoichiometry_1to6.ipynb) | 1:1 to 6:6 spectral staircase; summarizes existing CSVs | `results/acp_fabz_oligomer_spectral_summary/` |
| [02](manuscript/02_homodimer_controls.ipynb) | ACP and FabZ homodimer controls; V2 profiles | `results/manuscript_controls/` |
| [03](manuscript/03_four_operator_6x6_allmodels.ipynb) | M0–M3 comparison for five 6:6 AF3 models | `results/acp_fabz_6x6_four_operators_all5/` |
| [04](manuscript/04_chain_subspace_analysis.ipynb) | Chain/residue participation and low-mode organization | `results/acp_fabz_oligomer_profiles_summary/` |
| [05](manuscript/05_h2_interface_analysis.ipynb) | H2 contacts, expected contacts and recurrence | `results/acp_fabz_h2_anchor_analysis/` |
| [06](manuscript/06_asymmetric_2to1_3to1.ipynb) | Asymmetric 2:1 and 3:1 attachment controls | `results/acp2_3_fabz1_h2_anchor_analysis/` |

Notebook 07 is a planned figure-assembly step, not an existing validated notebook. The Q9Y223 example and entropy/pLDDT analyses are outside the six-notebook execution validation. Older exploratory workflows are retained for provenance, and may have additional dependencies.

## Reproducibility

On 2026-12-08, the repository owner successfully executed all six manuscript notebooks in GitHub Codespaces after fixing relative paths. Four CSVs from the 6:6 four-operator analysis passed numerical comparison against the tracked reference results (relative tolerance 1e-6; absolute tolerance 1e-8). The maximum reported absolute difference across those tables was 5.457e-11.

See [the reproducibility record](docs/REPRODUCIBILITY.md) for the validated commit, per-table differences, comparison script and limitations. This is a reported execution test and numerical comparison, not a CI result, experimental validation or independent reproduction of every analysis.

## Repository layout

- [manuscript/](manuscript/) — principal analysis notebooks
- [src/](src/) — reusable PAE operators, spectral routines, AF3 ZIP parsing and interface utilities
- [data/](data/) — AlphaFold inputs and example assets
- [results/](results/) — computed numerical and visualization outputs
- [docs/](docs/) — analysis map, reproducibility and release documentation
- [archive/](archive/) — superseded exploratory workflows retained for provenance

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
