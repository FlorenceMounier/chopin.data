# Analytical table and diagnostics
# Combine the matrix tables, enforce unique analytical keys and check exact linkage to metadata. Print status counts and retain positive values below reference LOQ.
# Inputs and outputs are local to the build environment in 00_RUN_ALL_FROM_SCRATCH.R.

contaminant_concentrations <- bind_rows(sed_contam_long, benthos_contam_long, soles_contam_long) |>
  arrange(matrix, sample_TAG, sample_type, family, compound)
assert_key(contaminant_concentrations, analytical_key, "global contaminant dataset")

# Validate the relation in both directions: no orphan concentration or metadata sample.
sample_keys <- bind_rows(lapply(list(sediment_samples, benthos_samples, soles_samples),
                                function(x) select(x, all_of(sample_key))))
assert_key(sample_keys, sample_key, "all samples")
if (nrow(anti_join(contaminant_concentrations, sample_keys, by = sample_key)) ||
    nrow(anti_join(sample_keys, contaminant_concentrations, by = sample_key)))
  stop("Concentrations/sample metadata key mismatch")

# Identify positive concentrations below reference LOQs

concentrations_below_loq <- contaminant_concentrations |>
  filter(
    censored %in% FALSE,
    is.finite(loq),
    concentration < loq
  ) |>
  mutate(
    ratio_concentration_loq = concentration / loq
  )

if (nrow(concentrations_below_loq) > 0) {
  message(
    nrow(concentrations_below_loq),
    " positive concentrations below reference LOQs."
  )
}

# Summary of analytical status

censoring_summary <- contaminant_concentrations |>
  group_by(matrix, family) |>
  summarise(
    n_records = n(),

    n_quantified = sum(
      censored %in% FALSE &
        estimated %in% FALSE
    ),

    n_estimated = sum(
      estimated %in% TRUE
    ),

    n_censored = sum(
      censored %in% TRUE
    ),

    n_unknown_status = sum(
      censored %in% FALSE &
        is.na(estimated)
    ),

    n_missing = sum(
      is.na(censored)
    ),

    .groups = "drop"
  )

print(censoring_summary, n = Inf)
