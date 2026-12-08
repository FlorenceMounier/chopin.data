# Rebuild and release

Follow the maintenance workflow in `dev/0-dev_history.Rmd`. The canonical helper sources are `dev/flat_build.Rmd` and `dev/flat_utils.Rmd`; generated internal helper files in `R/` are sourced directly by the rebuild, without requiring an installed package. The archived final `.rda` files are preserved from the user's successful rebuild. No data values changed in this review. The previous manifest/session log were removed because the code changed; regenerate them with `source("00_RUN_ALL_FROM_SCRATCH.R")`.

After inflation of modified flat files, run the rebuild, documentation, tests, and check. Restart R before installing and again before rendering. Inspect both newly rendered Word documents. Use the actual tested environment for renv and the release tag. Keep final R objects in Git for standard installation. See `REVIEW_2026-12-08.md` for scientific and release blockers.
