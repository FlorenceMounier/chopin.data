# From repository root: Rscript data-raw/validation/verify_rebuild.R
# Compare committed R objects to a fresh reconstruction without modifying the checkout.
verify_rebuild <- function() {
  root <- normalizePath(".", mustWork = TRUE)
  if (!file.exists("DESCRIPTION") || !file.exists("00_RUN_ALL_FROM_SCRATCH.R"))
    stop("Run from the chopin.data repository root")
  paths <- sort(list.files("data", pattern = "[.]rda$", full.names = TRUE))
  stopifnot(length(paths) == 29L)
  read_object <- function(path) {
    e <- new.env(parent = emptyenv())
    nm <- load(path, envir = e)
    expected <- tools::file_path_sans_ext(basename(path))
    if (!identical(nm, expected)) stop("Unexpected object in ", path)
    e[[nm]]
  }
  before <- setNames(lapply(paths, read_object), paths)
  stage <- tempfile("chopin-verify-")
  dir.create(stage)
  on.exit({ setwd(root); unlink(stage, recursive = TRUE) }, add = TRUE)
  inputs <- c("DESCRIPTION", "00_RUN_ALL_FROM_SCRATCH.R",
    "dev/flat_build.Rmd", list.files("R", pattern = "[.]R$", full.names = TRUE),
    list.files("data-raw", pattern = "^[0-7]-.*[.]R$", full.names = TRUE),
    "inst/extdata/CHOPIN_general_DB.xlsx", "inst/extdata/WoRMS_species_classif_snapshot.rda")
  for (p in inputs) {
    dst <- file.path(stage, p)
    dir.create(dirname(dst), recursive = TRUE, showWarnings = FALSE)
    if (!file.copy(p, dst, overwrite = TRUE)) stop("Cannot stage ", p)
  }
  setwd(stage)
  source("00_RUN_ALL_FROM_SCRATCH.R", local = new.env(parent = globalenv()))
  after <- sort(list.files("data", pattern = "[.]rda$", full.names = TRUE))
  if (!identical(paths, after)) stop("The rebuilt object inventory changed")
  for (p in paths) {
    cmp <- all.equal(before[[p]], read_object(p), tolerance = 1e-10,
      check.attributes = TRUE)
    if (!isTRUE(cmp)) stop(p, ": ", paste(cmp, collapse = "; "))
  }
  message("All 29 committed data objects match the independent rebuild.")
  invisible(TRUE)
}
verify_rebuild()
