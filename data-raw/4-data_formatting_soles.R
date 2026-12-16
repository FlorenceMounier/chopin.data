# Sole preparation
# Combine G0/G1 pools or individuals with G2 tissue records; keep original source rows.
# Reconstruct eviscerated wet masses for G0 pools and G2
# individuals where the required component masses are available.
# Do not infer extracted mass, pre-dissection G2 total mass,
# contaminant burdens or organosomatic indices.
# Inputs and outputs are local to the build environment in 00_RUN_ALL_FROM_SCRATCH.R.

soles_G0_G1_raw <- read_source_sheet(source_path, "soles", "sample_TAG")
soles_G2_raw <- read_source_sheet(source_path, "soles_G2_organotr", "sample_TAG")

# ---- Import individual G0 biometric records ----

soles_G0_pools_biometrics <- read_source_sheet(
  source_path,
  "solesG0pools",
  "sample_TAG"
) |>
  mutate(

    # Exclude the invalid eviscerated wet mass.
    # The original value remains in the source workbook.
    mass_eviscerated_gww = if_else(
      fish_TAG == "4-10-17/FN1-Sole-G0/5",
      NA_real_,
      mass_eviscerated_gww
    ),

    # Harmonise eviscerated wet mass including the liver.
    # When weighed separately, liver mass is added.
    # Otherwise, it is already included.
    mass_eviscerated_with_liver_gww =
      mass_eviscerated_gww + coalesce(mass_liver_gww, 0)

  )

# Preserve both source sheets and distinguish the G2 tissues via sample_type.
soles_raw <- bind_rows(soles_G0_G1_raw, soles_G2_raw) |>
  mutate(matrix = "sole", sample_type = harmonize_sample_type(sample_type),
         species_raw = species, species = recode(species, "Solea solea" = "Solea_solea"))
soles_info <- tibble::tibble(species = "Solea_solea", labels = "Solea s.", taxa = "Fish",
                            feeding_mode = "Omnivore", mobility = "Mobile")

# The analytical key identifies a tissue or pool, not just an individual fish.
soles_contam_long <- prepare_contamination_long(soles_raw, contam_info, "sole", hbcdd_loq)


# Reconstruct pool-level wet masses from individual records.
# Total fish mass includes the digestive tract.
# Eviscerated mass includes the liver but excludes the tract.
# Pool masses are reconstructed only when all individual
# measurements required for the calculation are available.

pool_summary <- soles_G0_pools_biometrics |>
  group_by(sample_TAG) |>
  summarise(

    n_fish = n(),

    mass_sum_fish_gww = sum(mass_tot_gww),

    mass_mean_recorded_gww = mean(mass_tot_gww),

    n_fish_eviscerated_mass = sum(
      !is.na(mass_eviscerated_with_liver_gww)
    ),

    eviscerated_mass_completeness =
      n_fish_eviscerated_mass / n_fish,

    mass_pool_eviscerated_gww =
      if (anyNA(mass_eviscerated_with_liver_gww)) {
        NA_real_
      } else {
        sum(mass_eviscerated_with_liver_gww)
      },

    .groups = "drop"
  )


# ---- Reconstruct G2 individual eviscerated wet mass ----
# G2 fish are females dissected into three compartments:
# liver, gonads and the remaining eviscerated body.
# The digestive tract is excluded from all compartments.
# All three tissue masses are required for reconstruction.

g2_summary <- soles_raw |>
  filter(class == "G2") |>
  group_by(sample_TAG) |>
  summarise(

    mass_G2_eviscerated_gww = if (
      n() == 3L &&
      setequal(sample_type, c("rest", "liver", "gonads")) &&
      all(is.finite(mass_tissue_gww) & mass_tissue_gww > 0)
    ) {
      sum(mass_tissue_gww)
    } else {
      NA_real_
    },

    .groups = "drop"
  )

# ---- Assemble sole sampling and biological metadata ----
# Preserve the analytical sampling key.
# Describe biological preparation and concentration reporting basis.
# Keep measured and reconstructed wet masses distinct.

soles_samples <- sample_metadata(soles_raw) |>
  mutate(

    # G0 source mass represents a mean individual mass
    mass_mean_ind_gww = if_else(
      class == "G0",
      mass_tot_gww,
      NA_real_
    ),

    mass_tot_gww = if_else(
      class == "G0",
      NA_real_,
      mass_tot_gww
    ),

    # Biological material prepared for chemical analysis
    sample_preparation = case_when(
      class == "G0" & sample_type == "pool" ~ "pooled eviscerated fish",
      class == "G1" & sample_type == "whole body" ~ "individual eviscerated fish",
      class == "G2" & sample_type == "rest" ~ "eviscerated body excluding liver and gonads",
      class == "G2" & sample_type == "liver" ~"isolated liver",
      class == "G2" & sample_type == "gonads" ~ "isolated gonads",
      TRUE ~ NA_character_
    ),

    # Biological reference mass used to express concentrations
    # G0/G1: whole-fish mass before dissection, with dry and
    # lipid fractions extrapolated from the eviscerated material.
    # G2: mass of the analysed body compartment.
    concentration_basis = case_when(
      class %in% c("G0", "G1") ~ "whole fish before dissection",
      class == "G2" ~ sample_type,
      TRUE ~ NA_character_
    )

  ) |>
  left_join(soles_info, by = "species", relationship = "many-to-one" ) |>
  left_join(pool_summary, by = "sample_TAG", relationship = "many-to-one") |>
  left_join(g2_summary, by = "sample_TAG", relationship = "many-to-one")

# ---- Validate sole metadata ----

if (
  anyNA(soles_samples$taxa) ||
  anyNA(soles_samples$sample_preparation) ||
  anyNA(soles_samples$concentration_basis) ||
  anyNA(soles_samples$n_fish[soles_samples$class == "G0"])
) {
  stop("Incomplete sole metadata")
}

# No extracted mass, contaminant burden, reconstructed
# whole-body concentration or organosomatic index
# is inferred during data preparation.
