# ACP–FabZ manuscript analysis map

This map describes the ACP–FabZ manuscript workflow on `main`, preserving the exploratory history and separate manuscript-refactor branch.

## Scope

The documented workflow is limited to analyses and inputs already present in this repository. It does not fetch new structures, sequences, AlphaFold predictions, or external datasets.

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

7. **Coupling entropy and pLDDT**
   - Row-normalized Gaussian weights define Shannon coupling entropy, with kernel-width sensitivity and comparisons to local pLDDT.
   - Compare alternative descriptors and within-/between-chain coupling; descriptive correlations do not establish causal or thermodynamic equivalence.

8. **ACP occupancy and FabZ scaffold controls**
   - Compare 1:2, 3:6 and 0:6 systems with selected equal-stoichiometry and homodimer controls; treat low-mode counts as a test, not a preset outcome.

9. **Manuscript structural mapping and figures**
   - Map the diagonal of the V2–V7 orthogonal subspace projector to residues; it is invariant to rotations of that basis.
   - Final figures should read standardized outputs when possible rather than recompute unrelated analyses.

## Current notebook organization

See [manuscript README](../manuscript/README.md) and [workflow](../manuscript/WORKFLOW.md) for the current eleven-notebook sequence (00, 01, 03–11). The six-notebook validation belongs to an earlier separate branch revision. Preserve historical analyses for provenance.

## Interpretation guardrails

- Graph Laplacian eigenvectors are graph modes, not Cartesian normal modes.
- AF3 predictions are not a Boltzmann ensemble.
- PAE-derived Gaussian weights are effective confidence/coupling weights, not binding free energies.
- Interface area is not a binding free energy.
- Cross-model recurrence is not temporal persistence.
- M0/M3 raw-PAE modes and M1/M2 coupling modes do not have identical spectral semantics.
- PAE coevolutionary origin is a hypothesis, not an established identity.
- Coupling entropy is an information-theoretic descriptor of effective weights, not conformational or thermodynamic entropy.
- Residues, chain copies and AF3 predictions are not independent replicates; nominal correlation p-values are descriptive.

## Refactor principle

The repository should separate:

- reusable implementation in `src/`,
- system-level analysis notebooks,
- standardized numerical outputs in `results/`,
- manuscript-only figure assembly,
- exploratory/obsolete versions in `archive/`.
