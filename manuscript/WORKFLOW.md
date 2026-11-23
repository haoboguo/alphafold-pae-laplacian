# Combined manuscript workflow

This branch introduces a non-destructive cleanup layer. Existing exploratory
notebooks are left in place so no working analysis is lost.

## Main entry point

Run `manuscript/00_combined_control.ipynb`.

The notebook is intentionally thin: it contains project settings and calls
shared functions from `src/` instead of redefining PAE/Laplacian functions in
every notebook.

## Shared modules

- `src/operators.py` — PAE representations, Gaussian coupling, symmetric
  normalized Laplacian, directed transition operator.
- `src/af3_server.py` — AlphaFold Server ZIP detection/loading.
- `src/v2_snapshots.py` — V2/Fiedler analysis and PDB snapshot export.

## Output convention

V2 coordinate snapshots are written under:

`results/v2_snapshots/<job>/model_<N>/`

Each model gets the V2 vector, Cartesian displacement vectors, and a sequence
of PDB files spanning the negative to positive V2 direction.

The old notebooks remain useful as analysis-specific records. As their logic is
migrated into `src/`, they can later be moved to `archive/` without deleting
history.
