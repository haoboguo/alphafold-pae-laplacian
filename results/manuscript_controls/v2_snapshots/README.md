# V2 snapshot PDBs

These files reorganize the existing V2 visualization-only pseudo-morph snapshots from the exploratory ACP and FabZ homodimer analyses.

Structure:

- `acp/model_0` through `acp/model_4`
- `fabz/model_0` through `fabz/model_4`
- each model contains `frame_00.pdb` through `frame_10.pdb`

Thus each system contains 5 AF3 models × 11 frames = 55 PDB files (110 total).

The frames span the same radial pseudo-morph convention used by the original notebooks. They are visualization aids for the scalar graph-Laplacian V2 coordinate and must not be interpreted as molecular dynamics or Cartesian normal-mode trajectories.
