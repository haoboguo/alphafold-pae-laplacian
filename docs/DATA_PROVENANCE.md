# Data provenance and release checklist

## Project scope

The repository owner states that this independent research uses no data from prior research projects or former employers, including AFRL. This is an author declaration, not an independent audit of all Git history.

## Input data and third-party terms

- AlphaFold Protein Structure Database (AFDB): the Q9Y223 version 6 coordinate and PAE files in `data/` are AFDB inputs. AFDB data are available under CC BY 4.0; retain attribution, source/version and notice of modifications. See [AFDB downloads and license](https://alphafold.ebi.ac.uk/download) and [Q9Y223 entry](https://alphafold.ebi.ac.uk/entry/Q9Y223).
- AlphaFold 3: the ACP–FabZ and homodimer ZIP inputs are AF3 predictions, not experimental structures. For predictions obtained from AlphaFold Server, consult the [AlphaFold Server Additional Terms of Service](https://www.gstatic.com/alphafoldserver/app/app/routes/terms_text/AlphaFold-Server-Additional-Terms-of-Service.pdf), [Output Terms of Use](https://www.gstatic.com/alphafoldserver/app/app/routes/terms_output/AlphaFold-Server-Output-Terms-of-Use.pdf) and [Prohibited Use Policy](https://www.gstatic.com/alphafoldserver/app/app/routes/prohibited_use/AlphaFold-Server-Prohibited-Use-Policy.pdf). Ongoing use of AlphaFold Server outputs and derivatives is subject to the applicable output terms, including use restrictions. Retain the required notices and disclose modifications. See also [EMBL-EBI guidance](https://www.ebi.ac.uk/training/online/courses/alphafold/alphafold-3-and-alphafold-server/alphafold-server-your-gateway-to-alphafold-3/). If inputs were generated with a local AF3 installation, verify the corresponding [local AF3 output terms](https://github.com/google-deepmind/alphafold3/blob/main/OUTPUT_TERMS_OF_USE.md) instead.
- Derived data: coupling matrices, graph spectra, contact statistics, figures and coordinate pseudo-morphs are analysis outputs. Pseudo-morphs are modified predicted coordinates, not molecular dynamics trajectories. Applicable third-party data/output conditions must be carried through to redistribution where required.

The repository owner has selected the [MIT License](../LICENSE) for original author-owned analysis software and associated software documentation, including original Python code and notebook code cells. The scope is defined in the [README](../README.md#license-and-scope). Third-party inputs, applicable derivatives, data, numerical results, figures, notebook outputs and manuscript materials are not covered by the blanket MIT grant. The software license does not relicense AFDB/AF3 data or override upstream restrictions.

## Before public release

- [ ] Confirm the source, applicable terms and required notices for each AF3 ZIP; inspect included terms and retain required notices for outputs and derivatives.
- [ ] Confirm attribution and modification notices for AFDB inputs and generated products.
- [ ] Review all branches, tags, Git history, notebook outputs, author metadata and archives for secrets, private or restricted material; current-tree review alone is insufficient.
- [ ] Confirm ownership and permissions for any third-party code, figures and other assets.
- [x] Select an original-code license (MIT) and define its scope in the README; exclude prediction files and other non-software materials from the blanket grant.
- [ ] Verify clean-environment installation and document dependency versions.
- [ ] Review and merge the manuscript branch, then change repository visibility only after owner approval.

The oversized locally generated entropy residue-descriptor CSV is intentionally excluded from the ordinary Git release; the remaining analysis and provenance are retained.
