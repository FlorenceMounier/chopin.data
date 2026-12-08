# Sole preparation
# Combine G0/G1 pools or individuals with G2 tissue records; keep original source rows. Do not infer extracted mass, total G2 mass or organosomatic indices.
# Inputs and outputs are local to the build environment in 00_RUN_ALL_FROM_SCRATCH.R.

soles_G0_G1_raw <- read_source_sheet(source_path, "soles", "sample_TAG")
soles_G2_raw <- read_source_sheet(source_path, "soles_G2_organotr", "sample_TAG")
soles_G0_pools_biometrics <- read_source_sheet(source_path, "solesG0pools", "sample_TAG")

# Preserve both source sheets and distinguish the G2 tissues via sample_type.
soles_raw <- bind_rows(soles_G0_G1_raw, soles_G2_raw) |>
  mutate(matrix = "sole", sample_type = harmonize_sample_type(sample_type),
         species_raw = species, species = recode(species, "Solea solea" = "Solea_solea"))
soles_info <- tibble::tibble(species = "Solea_solea", labels = "Solea s.", taxa = "Fish",
                            feeding_mode = "Omnivore", mobility = "Mobile")

# The analytical key identifies a tissue or pool, not just an individual fish.
soles_contam_long <- prepare_contamination_long(soles_raw, contam_info, "sole", hbcdd_loq)
# G0 source mass is a mean individual mass, not the measured pool mass.
# Retain a clearly labelled sum of recorded individuals, not a measured extracted mass.
pool_summary <- soles_G0_pools_biometrics |>
  group_by(sample_TAG) |>
  summarise(n_fish = n(),
            mass_sum_fish_gww = if (anyNA(mass_tot_gww)) NA_real_ else sum(mass_tot_gww),
            mass_mean_recorded_gww = if (anyNA(mass_tot_gww)) NA_real_ else mean(mass_tot_gww),
            .groups = "drop")

# Replace the misleading G0 total mass field with an explicit mean; keep the individual-record sum separately.
soles_samples <- sample_metadata(soles_raw) |>
  mutate(mass_mean_ind_gww = if_else(class == "G0", mass_tot_gww, NA_real_),
         mass_tot_gww = if_else(class == "G0", NA_real_, mass_tot_gww)) |>
  left_join(soles_info, by = "species", relationship = "many-to-one") |>
  left_join(pool_summary, by = "sample_TAG", relationship = "many-to-one")
if (anyNA(soles_samples$taxa) || anyNA(soles_samples$n_fish[soles_samples$class == "G0"]))
  stop("Incomplete sole metadata")
# No dry mass, burden or organosomatic index is inferred from incomplete measurements.
