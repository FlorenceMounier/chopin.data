# Reviewed source — 2026-12-14

The review preserves all 29 .rda files and analytical measurements. The original build manifest and session information are historical, not evidence of a post-review R build. Review hashes are recorded separately under data-raw/validation/review_manifest.tsv. The source workbook changes are limited to its INFO_BDD metadata. The candidate CSV archive is not a public deposit or a grant of data reuse rights.

From the repository root in the intended locked R environment:

```r
renv::restore()
source("data-raw/validation/verify_locked_environment.R")
source("data-raw/validation/verify_rebuild.R") # compares before replacing anything
source("00_RUN_ALL_FROM_SCRATCH.R")
devtools::document()
devtools::test()
devtools::check()
source("data-raw/validation/export_archive.R")
```

Restart R, install with `devtools::install(upgrade = "never", build = TRUE)`, restart again, then run `source("01_RENDER_MANUSCRIPT.R")` and `devtools::build_readme()`. Inspect the rendered files and validate citations, references and the final data deposit. No fusen inflation is required for these edits to scripts, tests and dataset documentation. The manually updated Rd files must be regenerated with roxygen2.

The locked workflow is manually triggered; the compatibility workflows use an independent reconstruction rather than replacing committed objects before testing. Neither workflow has been executed by the reviewer. REVIEW_2026-12-08.md is an internal historical review, not current validation. Do not publish it or third-party materials without approval. Old compiled manuscript files were omitted from the reviewed archive; source files and templates are preserved.
