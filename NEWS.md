# chopin.data 0.1.0 (development)

Breaking changes:

- Removed sed_contam, benthos_contam and soles_contam and all wide-format concentration helpers. Replaced with contaminant_concentrations and three keyed metadata tables.
- Added explicit censoring substitution, long-format concentration/LOQ conversion, strict/partial sums and relative contributions.
- Retained positive measurements below reference LOQs and exported a diagnostic rather than recoding them.
- Preserved G0 mean individual wet mass and separated recorded pool sums; harmonized G2 species and tissue keys.
- Preserved all stomach observations; use eligible_prey for the historical subset.
- Rebuild reads the source workbook and frozen taxonomy snapshot without an installed copy of chopin.data.
- Removed redundant CSVs and stale compiled manuscript files; rebuilt artifacts must be regenerated in R.

Maintenance and analytical updates:

- PFBA retained as non-detections or missing results; PFOS and HBCDD reference LOQs harmonized. Individual biological HBCDD LOQs are available as `hbcdd_loq`.
- Added the `estimated` reference-LOQ flag while retaining source concentrations.
- Internal data-build helpers migrated to `dev/flat_build.Rmd`; rebuild uses generated local R files.
- Updated reproducibility, manuscript checks, and Git maintenance instructions.
