# Run from the repository root: Rscript 00_RUN_ALL_FROM_SCRATCH.R
# Rebuild the final R datasets, diagnostic CSVs and build provenance.
local({
  if (!file.exists("DESCRIPTION") || !file.exists("dev/flat_build.Rmd"))
    stop("Run from the chopin.data repository root")
  required <- c("dplyr", "tidyr", "tibble", "readxl", "readr", "digest", "stringr")
  missing <- required[!vapply(required, requireNamespace, logical(1), quietly = TRUE)]
  if (length(missing)) stop("Install rebuild dependencies: ", paste(missing, collapse = ", "))
  if (utils::packageVersion("dplyr") < "1.1.1") stop("dplyr >= 1.1.1 required")
  suppressPackageStartupMessages(library(dplyr))
  suppressPackageStartupMessages(library(tibble))
  build_env <- environment()
  source_path <- "inst/extdata/CHOPIN_general_DB.xlsx"
  # Source the generated internal helpers from this checkout, not a loaded package.
  helpers <- c("build_keys", "read_source_sheet", "harmonize_sample_type",
               "harmonize_season", "assert_key", "read_hbcdd_loq",
               "prepare_contamination_long", "sample_metadata")
  for (helper in helpers) {
    source(file.path("R", paste0(helper, ".R")), local = build_env)
  }
  keys <- build_keys()
  sample_key <- keys$sample
  analytical_key <- keys$analytical
  # Run data transformations in their dependency order.
  for (script in sort(list.files("data-raw", pattern = "^[0-7]-.*[.]R$", full.names = TRUE))) {
    message("Building: ", script)
    source(script, local = build_env)
  }
  objects <- c("PALETTE_PFAS_sed", "PALETTE_PFAS_benthos", "PALETTE_PFAS_soles",
    "contam_info", "hbcdd_loq", "PCB", "HBCDD", "PFAS_ALL", "PFAS", "sub_family_ALL", "sub_family",
    "PFCAs", "PFSAs", "FOSAs", "FOSAAs", "FOSAs_ALL", "FTSAs", "diPAP", "other_PFAS",
    "sediment_samples", "benthos_samples", "soles_samples", "benthos_info", "soles_info",
    "soles_G0_pools_biometrics", "contaminant_concentrations", "isotopes", "soles_stomach", "species_classif")
  # Stage outputs only after all transformations have succeeded.
  stage <- tempfile("chopin-build-"); dir.create(stage)
  for (nm in objects) save(list = nm, file = file.path(stage, paste0(nm, ".rda")),
                           envir = build_env, compress = "xz", version = 3)
  dir.create("data", showWarnings = FALSE)
  files <- list.files(stage, full.names = TRUE)
  if (!all(file.copy(files, "data", overwrite = TRUE))) stop("Failed to publish R datasets")
  unlink(stage, recursive = TRUE)
  # Remove only explicitly obsolete generated outputs if rebuilding in an older checkout.
  unlink(file.path("data", c("sed_contam.rda", "benthos_contam.rda", "soles_contam.rda",
     "sed_contam_long.rda", "benthos_contam_long.rda", "soles_contam_long.rda")))
  unlink(file.path("inst", c("sed_contam.csv", "benthos_contam.csv", "soles_contam.csv",
     "isotopes.csv", "contaminant_concentrations.csv")))
  unlink("data-raw/validation/censoring_summary.csv")
  dir.create("data-raw/validation", recursive = TRUE, showWarnings = FALSE)
  readr::write_csv(concentrations_below_loq, "data-raw/validation/concentrations_below_loq.csv")
  readr::write_csv(isotope_conflicts, "data-raw/validation/isotope_conflicts.csv")
  # The manifest covers data-build inputs and products, not later roxygen outputs.
  # The Git commit identifies the complete software/manuscript release.
  paths <- c(source_path, "inst/extdata/WoRMS_species_classif_snapshot.rda",
             "00_RUN_ALL_FROM_SCRATCH.R", sort(list.files("data-raw", pattern = "[.]R$", full.names = TRUE)),
             file.path("R", paste0(helpers, ".R")), "dev/flat_build.Rmd",
             file.path("data", paste0(objects, ".rda")))
  manifest <- tibble::tibble(path = paths, sha256 = vapply(paths, digest::digest, character(1),
                                      algo = "sha256", file = TRUE))
  manifest$n_rows <- NA_integer_; manifest$n_cols <- NA_integer_
  for (nm in objects) {
    object <- get(nm, envir = build_env, inherits = FALSE)
    i <- match(file.path("data", paste0(nm, ".rda")), manifest$path)
    manifest$n_rows[i] <- if (is.data.frame(object)) nrow(object) else length(object)
    manifest$n_cols[i] <- if (is.data.frame(object)) ncol(object) else 1L
  }
  readr::write_tsv(manifest, "data-raw/validation/build_manifest.tsv")
  writeLines(capture.output(utils::sessionInfo()), "data-raw/validation/sessionInfo.txt")
  message("Rebuild complete. Run devtools::test() and devtools::check() before release.")
})
