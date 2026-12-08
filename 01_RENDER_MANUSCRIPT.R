# Render both submission documents from the repository root in a fresh R process.
# Use Rscript 01_RENDER_MANUSCRIPT.R after installing the rebuilt package.
local({
  if (!file.exists("DESCRIPTION") || !dir.exists("manuscript"))
    stop("Run from the chopin.data repository root")
  if (!requireNamespace("chopin.data", quietly = TRUE))
    stop("Install the rebuilt package first")
  expected_version <- read.dcf("DESCRIPTION", fields = "Version")[[1L]]
  if (as.character(utils::packageVersion("chopin.data")) != expected_version)
    stop("Installed package version differs from DESCRIPTION; reinstall in a fresh session")
  # Matching version numbers alone do not ensure the installed data are current.
  for (nm in c("contaminant_concentrations", "hbcdd_loq", "contam_info",
               "sediment_samples", "benthos_samples", "soles_samples", "soles_G0_pools_biometrics",
               "isotopes", "soles_stomach", "benthos_info", "soles_info", "species_classif")) {
    local_data <- new.env(parent = emptyenv())
    load(file.path("data", paste0(nm, ".rda")), envir = local_data)
    installed <- getExportedValue("chopin.data", nm)
    if (!isTRUE(all.equal(local_data[[nm]], installed)))
      stop("Installed data differ from local rebuild: ", nm, ". Reinstall and restart R.")
  }
  if (!rmarkdown::pandoc_available()) stop("Pandoc is required for manuscript rendering")
  for (f in c("CHOPIN_data_paper.Rmd", "CHOPIN_data_paper_SI.Rmd")) {
    message("Rendering: ", f)
    rmarkdown::render(file.path("manuscript", f), envir = new.env(), clean = TRUE)
  }
})
