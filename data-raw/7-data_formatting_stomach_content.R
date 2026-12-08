# Digestive tract records and taxonomy
# Keep all recorded items; eligible_prey flags the historical prey selection. Reuse the frozen taxonomy snapshot rather than querying WoRMS on every build.
# Inputs and outputs are local to the build environment in 00_RUN_ALL_FROM_SCRATCH.R.

# All source observations are retained, including non-prey and unidentified items.
soles_stomach <- read_source_sheet(source_path, "soles_stomach", "sample_TAG") |>
  mutate(eligible_prey = !is.na(status) & status == "prey" & !is.na(species) & species != "Ponte_nd")
assert_key(soles_stomach, c("source_sheet", "source_row"), "stomach records")
# Frozen taxonomy from the supplied package; no live WoRMS requests in a rebuild.
snapshot <- new.env(parent = emptyenv())
loaded <- load("inst/extdata/WoRMS_species_classif_snapshot.rda", envir = snapshot)
if (!identical(loaded, "species_classif")) stop("Unexpected taxonomy snapshot")
species_classif <- snapshot$species_classif
assert_key(species_classif, "scientific_name", "WoRMS snapshot")

# Validate exact coverage of eligible taxa, without silently refreshing the snapshot.
prey_names <- unique(soles_stomach$species[soles_stomach$eligible_prey])
if (!setequal(prey_names, species_classif$scientific_name))
  stop("Taxonomy snapshot does not match eligible prey; curate and refresh separately")
