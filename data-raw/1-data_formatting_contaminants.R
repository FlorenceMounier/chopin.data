# Chemical metadata and panels
# Read the metadata and the individual HBCDD limits before the matrix-specific scripts. Panel vectors are derived from the chemical metadata; MeFOSA/EtFOSA are sediment-only.
# Inputs and outputs are local to the build environment in 00_RUN_ALL_FROM_SCRATCH.R.

contam_info <- read_source_sheet(source_path, "INFO_contam", "chemical") |>
  mutate(across(where(is.character), trimws)) |>
  select(-source_sheet, -source_row)

# The chemical identifier is the join key, independent of display labels.
assert_key(contam_info, "chemical", "chemical metadata")
for (nm in c("LOQ_sediment", "LOQ_biote")) {
  v <- contam_info[[nm]]
  if (!is.numeric(v) || any(!is.na(v) & (!is.finite(v) | v <= 0))) stop("Invalid reference LOQ")
}

# Biological HBCDD thresholds are individual, not generic chemical metadata.
hbcdd_loq <- read_hbcdd_loq(source_path)

# Build selection vectors for all target families and the biological PFAS subset.
PCB <- contam_info$chemical[contam_info$family == "PCB"]
HBCDD <- contam_info$chemical[contam_info$family == "HBCDD"]
PFAS_ALL <- contam_info$chemical[contam_info$family == "PFAS"]
PFAS <- setdiff(PFAS_ALL, c("MeFOSA", "EtFOSA"))
sub_family_ALL <- contam_info$sub_family[match(PFAS_ALL, contam_info$chemical)]
sub_family <- contam_info$sub_family[match(PFAS, contam_info$chemical)]
select_group <- function(group) contam_info$chemical[which(contam_info$sub_family == group)]
PFCAs <- select_group("PFCAs")
PFSAs <- select_group("PFSAs")
FOSAAs <- select_group("FOSAAs")
FOSAs_ALL <- c(select_group("FOSAs"), FOSAAs)
FOSAs <- setdiff(FOSAs_ALL, c("MeFOSA", "EtFOSA"))
FTSAs <- select_group("FTSAs")
diPAP <- select_group("di.PAPs")
other_PFAS <- select_group("other")
