# ACP–FabZ manuscript analysis map

This branch reorganizes the repository around the first ACP–FabZ manuscript while preserving the exploratory history on `main`.

## Scope

This branch is limited to analyses already present in this repository. It does not fetch new structures, sequences, AlphaFold predictions, or external datasets.

## Scientific storyline

1. **Stoichiometric spectral organization**
   - ACP:FabZ 1:1 through 6:6
   - Main result: low nontrivial spectral dimensionality tracks ACP copy number.

2. **Controls**
   - ACP homodimer
   - FabZ homodimer
   - Purpose: show that the spectrum is not merely counting chains.

3. **Four PAE representations/operators**
   - M0: symmetric raw PAE
   - M1: symmetric Gaussian coupling + normalized Laplacian
   - M2: asymmetric Gaussian coupling + directed transition operator
   - M3: raw asymmetric PAE
   - Main question: which organizational features survive symmetrization and which are sharpened by the uncertainty-to-coupling transform?

4. **Chain and residue participation**
   - ACP versus FabZ participation in the low-dimensional subspace
   - Per-chain and per-residue profiles
   - Subspace comparisons where mathematically appropriate

5. **Structural interface support**
   - Geometric contacts (GCC)
   - AF3 expected-contact probabilities (ECC)
   - Interface area where already available
   - Cross-model contact recurrence
   - H2 enrichment as structural/interface evidence

6. **Asymmetric complexes**
   - 2 ACP : 1 FabZ
   - 3 ACP : 1 FabZ
   - Purpose: distinguish conserved H2 recognition geometry from variable occupancy/attachment.

7. **Manuscript summary figures**
   - Final figures should read standardized CSV/NPZ outputs when possible instead of recomputing the complete analysis.

## Notebook consolidation target

The cleaned workflow should converge toward:

- `01_stoichiometry_1to6.ipynb`
- `02_homodimer_controls.ipynb`
- `03_four_operator_6x6_allmodels.ipynb`
- `04_chain_subspace_analysis.ipynb`
- `05_h2_interface_analysis.ipynb`
- `06_asymmetric_2to1_3to1.ipynb`
- `07_summary_figures.ipynb`

Existing exploratory notebooks remain part of the history and should be archived rather than silently discarded.

## Interpretation guardrails

- Graph Laplacian eigenvectors are graph modes, not Cartesian normal modes.
- AF3 predictions are not a Boltzmann ensemble.
- PAE-derived Gaussian weights are effective confidence/coupling weights, not binding free energies.
- Interface area is not a binding free energy.
- Cross-model recurrence is not temporal persistence.
- M0/M3 raw-PAE modes and M1/M2 coupling modes do not have identical spectral semantics.
- PAE coevolutionary origin is a hypothesis, not an established identity.

## Refactor principle

The repository should separate:

- reusable implementation in `src/`,
- system-level analysis notebooks,
- standardized numerical outputs in `results/`,
- manuscript-only figure assembly,
- exploratory/obsolete versions in `archive/`.
