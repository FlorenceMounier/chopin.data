# Final review — 2026-12-16

This candidate is based on Git commit `52de2de` (`refactor-long-format`). All 29 `.rda` files and all analytical CSV tables/vectors are unchanged. Only a source workbook documentation typo (INFO_BDD, G0/G1 instead of G0/G2 for CAPES sole isotopes), metadata, code formatting/comments, the test file organisation and manuscript prose were edited. The analytical transformations are intended to be unchanged. R was not available during this review; execution, independent rebuild and manuscript rendering remain mandatory.

The previous `build_manifest.tsv` and `sessionInfo.txt` describe the supplied R build. Their hashes for edited inputs/code will no longer match until a new R rebuild. `review_manifest.tsv` records the reviewed source snapshot, not an R build.

From the repository root in a fresh locked R environment (close Excel first):

```r
renv::status()
# If needed: renv::restore()
source("data-raw/validation/verify_locked_environment.R")
source("data-raw/validation/verify_rebuild.R")
source("00_RUN_ALL_FROM_SCRATCH.R")
devtools::document()
devtools::load_all()
devtools::test()
source("data-raw/validation/export_archive.R")
devtools::check()
```

Restart R, run `devtools::install(upgrade = FALSE, build = TRUE)`, restart again, then run `source("01_RENDER_MANUSCRIPT.R")` and `rmarkdown::render("README.Rmd")`. Inspect Word output, references, tables and citation metadata. No fusen inflation is required (the canonical flat files and generated analytical functions are unchanged).

Before release, confirm rights and data licences, deposit data separately, archive the exact software version with Software Heritage and register it in HAL. Do not publish provisional identifiers, internal review records or third-party documents without approval. Use the separate review report for the full release checklist and Git integration instructions.
