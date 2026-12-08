# alphafold-pae-laplacian

Graph-spectral analysis of AlphaFold predicted aligned error (PAE), with ACP–FabZ assemblies as the principal manuscript case study.

## Current manuscript branch

The `manuscript-refactor` branch reorganizes the exploratory repository into a manuscript-oriented workflow without changing `main`.

Start with:

- `docs/ANALYSIS_MAP.md` — scientific storyline and interpretation guardrails
- `manuscript/` — cleaned manuscript notebooks
- `src/operators.py` — shared PAE/operator definitions
- `archive/` — superseded exploratory versions retained for provenance
- `results/` — existing numerical and visualization outputs

## Core transformation

```text
PAE -> Gaussian effective coupling -> graph Laplacian -> low-dimensional spectrum
```

The refactor also compares symmetric/asymmetric and raw/Gaussian representations so that the effects of symmetrization and uncertainty-to-coupling transformation can be separated.

## Scope

The manuscript refactor uses analyses and data already present in this repository. It does not fetch new structures or sequences.

## Legacy filenames

Some legacy data filenames contain `febz` instead of `fabz` (FabZ). These filenames are retained for backward compatibility with existing notebooks and data-loading paths.
