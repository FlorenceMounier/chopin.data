# Sediment preparation
# Assign sample identity, harmonize seasonal labels, build the long concentration table and separate sediment characteristics.
# Inputs and outputs are local to the build environment in 00_RUN_ALL_FROM_SCRATCH.R.

sediment_raw <- read_source_sheet(source_path, "sediment", "sample_TAG") |>
  mutate(matrix = "sediment", sample_type = "sediment", season = harmonize_season(season))

# Convert raw measurements without substitution; retain blanks and source zeros.
sed_contam_long <- prepare_contamination_long(sediment_raw, contam_info, "sediment", hbcdd_loq)

# Keep sample descriptors separate to avoid repeating sediment properties for every analyte.
sediment_samples <- sample_metadata(sediment_raw)
