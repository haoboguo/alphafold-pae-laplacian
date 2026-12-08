# Combined manuscript workflow (main)

This is the current main workflow. Start from the repository root with the core Python dependencies installed; see [root README](../README.md) for a working-directory setup cell for notebooks 03 and 06.

## Suggested run order and dependencies

1. **00** — scans AF3 Server ZIP archives, generates the common low-frequency spectrum and V2 visualization outputs under `results/v2_snapshots/`. Can produce substantial output.
2. **01** — reads the common spectrum from 00 and summarizes equal ACP:FabZ stoichiometry. Existing tracked tables can be inspected without regenerating them.
3. **03** — specialized four-operator comparison across five 6:6 AF3 models. Independent of 01, 04 and 05; regenerate before 07 if comparing with newly computed participation.
4. **04**, **05**, **06** — chain/residue low-subspace profiles, H2 interface evidence and asymmetric attachment controls. These use existing inputs and their own calculations.
5. **07** — coupling entropy and sigma sensitivity; links to 03 chain participation when available.
6. **08**, **09** — entropy–pLDDT comparisons and controls. Both calculate descriptors from existing AF3 data; 09 generates an oversized local descriptor CSV that is ignored by Git.
7. **10** — ACP occupancy and FabZ scaffold controls at fixed sigma, using existing AF3 ZIPs.
8. **11** — V2–V7 participation mapped onto the 6:6 structure, including token-to-residue consistency checks and structure visualization.

The detailed notebook/output map is in [manuscript README](README.md). Notebook 02 is retained on manuscript-refactor, not main. Run the analyses relevant to your question; the whole workflow is not required to view previously stored tables and figures.

## Shared modules

- `src/operators.py`: PAE representations, Gaussian coupling and graph operators.
- `src/af3_server.py`: AF3 ZIP/model and structure loading.
- `src/acp_fabz_series.py`: stoichiometry discovery, chain classification, shared graph and structure helpers.
- `src/v2_snapshots.py`: Fiedler analysis and visualization exports.

## Outputs and limitations

Keep original inputs and compact numerical outputs. Generated pseudo-morph snapshots may be regenerated with the relevant notebook; many historical outputs are still tracked on main. Do not mistake these modified coordinates for physical dynamics. The older six-notebook test is documented in [REPRODUCIBILITY.md](../docs/REPRODUCIBILITY.md); it is not a full execution test of this current workflow. No notebook or data is changed by this documentation update.
