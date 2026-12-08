# 0-color_palettes.R ------------------------------------------------------


#' Color palette for PFAS in sediments
#'
#' Character vector containing the colors used to represent
#' the different PFAS compounds in figures related to sediments.
#'
#' @format A character vector.
#'
#' @examples
#' PALETTE_PFAS_sed
"PALETTE_PFAS_sed"


#' Color palette for PFAS in benthic macro-invertebrates
#'
#' Character vector containing the colors used to represent
#' the different PFAS compounds in figures related to benthos.
#'
#' @format A character vector.
#'
#' @examples
#' PALETTE_PFAS_benthos
"PALETTE_PFAS_benthos"





#' Color palette for PFAS in juvenile soles
#'
#' Character vector containing the colors used to represent
#' the different PFAS compounds in figures related to soles.
#'
#' @format A character vector.
#'
#' @examples
#' PALETTE_PFAS_soles
"PALETTE_PFAS_soles"



# 1-data_formatting_contaminants.R ----------------------------------------






#' PCB compounds analysed in all samples
#'
#' Character vector containing the internal identifiers of the
#' polychlorinated biphenyl (PCB) congeners analysed in all samples.
#'
#' The values are extracted from \code{contam_info$chemical}.
#'
#' @format A character vector.
#' @seealso \code{\link{contam_info}}
#' @keywords datasets
#' @name PCB
NULL


#' HBCDD compounds analysed in all samples
#'
#' Character vector containing the internal identifiers of the
#' hexabromocyclododecane (HBCDD) isomers analysed in all samples.
#'
#' The values are extracted from \code{contam_info$chemical}.
#'
#' @format A character vector.
#' @seealso \code{\link{contam_info}}
#' @keywords datasets
#' @name HBCDD
NULL


#' All PFAS compounds analysed in the CHOPIN project
#'
#' Character vector containing the internal identifiers of all
#' per- and polyfluoroalkyl substances (PFAS) analysed in the CHOPIN project
#' across sediment and biota samples.
#'
#' The \code{_ALL} suffix indicates that the vector includes the complete set
#' of compounds analysed across both matrices. This set therefore overlaps
#' substantially with \code{PFAS}, which contains the compounds analysed in
#' biota samples.
#'
#' @format A character vector.
#' @seealso \code{\link{PFAS}},
#'   \code{\link{contam_info}}
#' @keywords datasets
#' @name PFAS_ALL
NULL

#' PFAS compounds analysed in all samples
#'
#' Character vector containing the internal identifiers of the
#' per- and polyfluoroalkyl substances (PFAS) analysed in all samples.
#'
#' This vector is a matrix-specific subset of the compounds represented in
#' \code{PFAS_ALL}.
#'
#' @format A character vector.
#' @seealso \code{\link{PFAS_ALL}},
#'   \code{\link{contam_info}}
#' @keywords datasets
#' @name PFAS
NULL


#' PFAS subfamilies represented across all analysed compounds
#'
#' Character vector containing the PFAS subfamily assignments for all PFAS
#' analysed in the CHOPIN project across sediment and biota samples.
#'
#' The \code{_ALL} suffix indicates that the vector covers the complete set
#' of compounds analysed across both matrices.
#'
#' @format A character vector.
#' @seealso \code{\link{sub_family}}, \code{\link{contam_info}}
#' @keywords datasets
#' @name sub_family_ALL
NULL


#' PFAS subfamilies represented in biota samples
#'
#' Character vector containing the PFAS subfamily assignments for compounds
#' analysed in biota samples.
#'
#' @format A character vector.
#' @seealso \code{\link{sub_family_ALL}}, \code{\link{contam_info}}
#' @keywords datasets
#' @name sub_family
NULL


#' Perfluoroalkyl carboxylic acids analysed in all samples
#'
#' Character vector containing the internal identifiers of
#' perfluoroalkyl carboxylic acids (PFCAs) analysed in all samples.
#'
#' @format A character vector.
#' @seealso \code{\link{PFAS}}, \code{\link{contam_info}}
#' @keywords datasets
#' @name PFCAs
NULL


#' Perfluoroalkyl sulfonates analysed in all samples
#'
#' Character vector containing the internal identifiers of
#' perfluoroalkyl sulfonates (PFSAs) analysed in all samples.
#'
#' @format A character vector.
#' @seealso \code{\link{PFAS}}, \code{\link{contam_info}}
#' @keywords datasets
#' @name PFSAs
NULL


#' Combined FOSA and FOSAA identifiers for biota
#'
#' Character vector containing the internal identifiers of
#' the historical combined FOSA and FOSAA group, excluding MeFOSA and EtFOSA. Select sub_family directly in contam_info for FOSAs alone.
#'
#' @format A character vector.
#' @seealso \code{\link{FOSAs_ALL}}, \code{\link{PFAS}},
#'   \code{\link{contam_info}}
#' @keywords datasets
#' @name FOSAs
NULL


#' Perfluorooctanesulfonamidoacetic acids analysed in all samples
#'
#' Character vector containing the internal identifiers of
#' perfluorooctanesulfonamidoacetic acids (FOSAAs) analysed in all samples.
#'
#' @format A character vector.
#' @seealso \code{\link{PFAS}}, \code{\link{contam_info}}
#' @keywords datasets
#' @name FOSAAs
NULL


#' All perfluorooctanesulfonamides analysed in the CHOPIN project
#'
#' Character vector containing the internal identifiers of all
#' the historical combined FOSA and FOSAA group across sediment and biota
#' samples in the CHOPIN project.
#'
#' The \code{_ALL} suffix indicates that the vector contains the complete set
#' analysed across both matrices.
#'
#' @format A character vector.
#' @seealso \code{\link{FOSAs}},
#'   \code{\link{contam_info}}
#' @keywords datasets
#' @name FOSAs_ALL
NULL


#' Fluorotelomer sulfonates analysed in biota
#'
#' Character vector containing the internal identifiers of
#' fluorotelomer sulfonates (FTSAs) analysed in biota samples.
#'
#' @format A character vector.
#' @seealso \code{\link{PFAS}}, \code{\link{contam_info}}
#' @keywords datasets
#' @name FTSAs
NULL


#' Di-substituted polyfluorinated phosphate esters analysed in all samples
#'
#' Character vector containing the internal identifiers of
#' di-substituted polyfluorinated phosphate esters (diPAPs) analysed in
#' all samples.
#'
#' @format A character vector.
#' @seealso \code{\link{PFAS}}, \code{\link{contam_info}}
#' @keywords datasets
#' @name diPAP
NULL


#' Other PFAS compounds analysed in all samples
#'
#' Character vector containing the internal identifiers of PFAS compounds
#' classified outside the main PFAS subfamilies and analysed in all samples.
#'
#' @format A character vector.
#' @seealso \code{\link{PFAS}}, \code{\link{contam_info}}
#' @keywords datasets
#' @name other_PFAS
NULL



# 2-data_formatting_sediment ----------------------------------------------






# 3-data_formatting_benthos -----------------------------------------------


#' Biological traits of benthic taxa
#'
#' Reference table describing the benthic taxa analysed in the CHOPIN
#' project and their main biological and functional traits.
#'
#' The dataset provides taxonomic labels, broad taxonomic groups, feeding
#' modes, and mobility categories for the benthic species used in the
#' contamination analyses.
#'
#' @format A tibble with 16 rows and 5 variables:
#' \describe{
#'
#'   \item{species}{
#'     Character. Taxonomic identifier used in the CHOPIN datasets and
#'     analysis scripts. Genus and species names are separated by an
#'     underscore.
#'   }
#'
#'   \item{labels}{
#'     Character. Abbreviated taxonomic label used for figures and tables.
#'   }
#'
#'   \item{taxa}{
#'     Character. Broad taxonomic group of the organism, with values
#'     \code{"Bivalves"}, \code{"Polychaetes"}, and \code{"Crustaceans"}.
#'   }
#'
#'   \item{feeding_mode}{
#'     Character. Feeding-mode category of the benthic organism.
#'     Categories are:
#'     \code{"Susp."} for suspension feeder,
#'     \code{"Dep.sur."} for surface deposit feeder,
#'     \code{"Dep.sub."} for subsurface deposit feeder,
#'     \code{"Susp.Dep.sur."} for suspension and surface deposit feeder,
#'     and \code{"Omnivore"} for omnivore.
#'   }
#'
#'   \item{mobility}{
#'     Character. Functional mobility category of the benthic organism, with
#'     values \code{"Sedentary"}, \code{"Low mobility"}, and \code{"Mobile"}.
#'     \code{"Sedentary"} identifies largely sessile or strongly site-attached
#'     taxa, \code{"Low mobility"} identifies taxa capable of limited local
#'     movement or repositioning within or on the sediment, and
#'     \code{"Mobile"} identifies actively moving taxa.
#'   }
#' }
#'
#' @details
#' This table is intended to be joined to benthic contamination datasets
#' using the \code{species} variable.
#'
#' Feeding-mode categories describe the dominant trophic strategy assigned
#' to each taxon, whereas mobility categories describe the general degree
#' of movement of organisms within or over the sediment.
#'
#' @source
#' CHOPIN project benthic trait reference table.
#'
#' @keywords datasets
#'
#' @name benthos_info
NULL






# 4-data_formatting_soles.R -----------------------------------------------



#' Individual biometrics of age-0 common sole allocated to pooled samples
#'
#' @description
#' Individual-level biometric and sampling records for young-of-the-year
#' (G0) common sole (*Solea solea*) allocated to pooled biological samples
#' during the 2017 CHOPIN sampling campaigns in the Seine estuary, France.
#' Each row represents one fish, not one pooled chemical measurement.
#'
#' @details
#' The dataset comprises 303 individual fish (205 recorded in spring and
#' 98 in autumn), assigned to 16 distinct pooled samples (six spring and
#' ten autumn pools). Fish were sampled between June and October 2017
#' in four sectors: Embouchure, Fosse Nord, Fosse Sud and Chenal.
#'
#' The variable `sample_TAG` identifies the pooled biological sample,
#' whereas `fish_TAG` identifies each individual fish. Individual fish
#' should therefore not be interpreted as independent replicate pools
#' when linking biometric characteristics to pool-level chemical data.
#'
#' **Data-quality and unit precautions:**
#'
#' - `mass_tot_gww` contains numeric total wet masses in grams.
#' - `mass_liver_gww` and `mass_tract_gww` are stored as character
#'   variables, including missing or non-numeric entries. Their values
#'   appear consistent with milligrams rather than grams; the original
#'   measurement units should be verified before conversion.
#' - `mass_eviscerated_gww` appears to contain measurements expressed
#'   in different units across campaigns: spring values are consistent
#'   with milligrams, whereas autumn values are consistent with grams.
#'   Unit harmonisation is required before quantitative comparisons.
#' - `program` is not consistently coded: spring records include
#'   sampling programme names, whereas several autumn records contain
#'   strings resembling individual fish identifiers.
#' - The source field `otholith` is preserved under its original name.
#'   Its exact operational meaning requires confirmation.
#'
#' @format A tibble with 303 rows and 17 variables:
#' \describe{
#'   \item{season}{Character. Sampling season: spring or autumn.}
#'
#'   \item{date}{POSIXct/POSIXt. Date of the sampling record.}
#'
#'   \item{zone}{Character. Estuarine sampling sector:
#'     Embouchure, Fosse Nord, Fosse Sud or Chenal.}
#'
#'   \item{sample_TAG}{Character. Identifier of the pooled biological
#'     sample containing the individual fish.}
#'
#'   \item{fish_TAG}{Character. Unique individual fish identifier.}
#'
#'   \item{traits}{Character. Field sampling or trawl-haul identifier,
#'     rather than a biological trait.}
#'
#'   \item{program}{Character. Recorded sampling programme or associated
#'     identifier; coding varies among sampling campaigns.}
#'
#'   \item{length_TL_cm}{Numeric. Total length of the individual fish,
#'     expressed in centimetres (cm).}
#'
#'   \item{length_SL_cm}{Numeric. Standard length of the individual fish,
#'     expressed in centimetres (cm).}
#'
#'   \item{mass_tot_gww}{Numeric. Total individual wet mass,
#'     expressed in grams of wet weight (g ww).}
#'
#'   \item{mass_liver_gww}{Character. Recorded liver wet mass.
#'     Values appear to be expressed in milligrams (mg ww), despite
#'     the variable suffix; source units require verification.
#'     Includes missing values and non-numeric codes such as "ND".}
#'
#'   \item{mass_tract_gww}{Character. Recorded digestive-tract wet mass.
#'     Values appear to be expressed in milligrams (mg ww), despite
#'     the variable suffix; source units require verification.
#'     Includes missing values and the character code "NA".}
#'
#'   \item{mass_eviscerated_gww}{Numeric. Recorded wet mass of the
#'     eviscerated fish. Spring and autumn observations appear to use
#'     different measurement scales (mg and g, respectively).
#'     Values have not been harmonised in this dataset.}
#'
#'   \item{observations}{Character. Optional field and laboratory notes
#'     concerning specimen condition, dissection or mass measurement.}
#'
#'   \item{otholith}{Character. Original indicator field containing
#'     "x" or missing values. Its precise meaning should be checked
#'     against the source metadata.}
#'   \item{source_sheet}{Excel worksheet.}
#'   \item{source_row}{Excel row number.}
#' }
#'
#' @source CHOPIN programme, Seine estuary, France.
#' Juvenile common sole sampling and individual biometric records, 2017.
#'
#' @md
#' @docType data
#' @keywords datasets
"soles_G0_pools_biometrics"


#' Biological traits of common sole
#'
#' Reference table describing the taxonomic identity and main biological
#' and functional traits assigned to common sole (\emph{Solea solea}) in
#' the CHOPIN project.
#'
#' @format A tibble with 1 row and 5 variables:
#' \describe{
#'
#'   \item{species}{
#'     Character. Taxonomic identifier used in the CHOPIN datasets and
#'     analysis scripts. Genus and species names are separated by an
#'     underscore.
#'   }
#'
#'   \item{labels}{
#'     Character. Abbreviated taxonomic label used for figures and tables.
#'   }
#'
#'   \item{taxa}{
#'     Character. Broad taxonomic group of the organism. For this dataset,
#'     the value is \code{"Fish"}.
#'   }
#'
#'   \item{feeding_mode}{
#'     Character. Feeding-mode category assigned to common sole. For this
#'     dataset, the value is \code{"Omnivore"}.
#'   }
#'
#'   \item{mobility}{
#'     Character. Functional mobility category assigned to common sole.
#'     For this dataset, the value is \code{"Mobile"}.
#'   }
#' }
#'
#' @details
#' This table is intended to provide a trait reference for common sole and
#' can be joined to fish contamination datasets using the \code{species}
#' variable.
#'
#' @source
#' CHOPIN project fish trait reference table.
#'
#' @keywords datasets
#'
#' @name soles_info
NULL





# 5-data_formatting_isotopes.R --------------------------------------------






# 6-data_formatting_stomach_content.R -------------------------------------





#' Taxonomic classification of prey identified in common sole
#'
#' Reference table providing the taxonomic classification of organisms
#' identified in the digestive tract contents of common sole
#' (\emph{Solea solea}) during the CAPES project.
#'
#' Taxonomic information was retrieved historically from the World Register of Marine
#' Species (WoRMS). The dataset contains the scientific name recorded
#' in the stomach content data and its corresponding taxonomic hierarchy,
#' from kingdom to species or the lowest available taxonomic rank.
#'
#' @format A tibble with 29 variables:
#' \describe{
#'
#'   \item{scientific_name}{
#'     Character. Scientific name or taxonomic identifier recorded in
#'     the stomach content dataset. Names may correspond to species,
#'     genera, families, or higher taxonomic groups.
#'   }
#'
#'   \item{Kingdom}{
#'     Character. Taxonomic kingdom.
#'   }
#'
#'   \item{Subkingdom}{
#'     Character. Taxonomic subkingdom.
#'   }
#'
#'   \item{Infrakingdom}{
#'     Character. Taxonomic infrakingdom.
#'   }
#'
#'   \item{Phylum}{
#'     Character. Taxonomic phylum.
#'   }
#'
#'   \item{Subphylum}{
#'     Character. Taxonomic subphylum.
#'   }
#'
#'   \item{Infraphylum, Parvphylum}{
#'     Character. Additional taxonomic subdivisions of the phylum.
#'   }
#'
#'   \item{Gigaclass, Superclass, Class, Subclass, Infraclass,
#'   Subterclass}{
#'     Character. Taxonomic class and its subdivisions or higher
#'     classification levels.
#'   }
#'
#'   \item{Superorder, Order, Suborder, Infraorder, Parvorder}{
#'     Character. Taxonomic order and its subdivisions or higher
#'     classification levels.
#'   }
#'
#'   \item{Section, Subsection}{
#'     Character. Additional intermediate taxonomic ranks.
#'   }
#'
#'   \item{Superfamily, Family, Subfamily, Tribe}{
#'     Character. Taxonomic family and its subdivisions or higher
#'     classification levels.
#'   }
#'
#'   \item{Genus}{
#'     Character. Taxonomic genus.
#'   }
#'
#'   \item{Subgenus}{
#'     Character. Taxonomic subgenus, when applicable.
#'   }
#'
#'   \item{Species}{
#'     Character. Scientific name at the species level, when the
#'     organism was identified to species.
#'   }
#'
#'   \item{Subspecies}{
#'     Character. Scientific name at the subspecies level, when
#'     applicable.
#'   }
#' }
#'
#' @details
#' Each row represents a taxon recorded in the stomach content dataset.
#' Taxonomic classification is retained as a frozen snapshot from the supplied package, originally obtained using the R package
#' \code{worrms}, which provides access to the World Register of Marine
#' Species (WoRMS).
#'
#' Taxa identified only to genus or a higher taxonomic rank retain their
#' available classification without being assigned to an arbitrary species.
#' For example, a record identified as \code{"Spisula sp"} may have a
#' classification extending to the genus \code{"Spisula"}, while its
#' \code{Species} field remains missing.
#'
#' Missing values indicate that the corresponding taxonomic rank was not
#' available or was not applicable to the taxon. Some ranks are specific
#' to particular taxonomic groups and are therefore not populated for
#' all organisms.
#'
#' The \code{scientific_name} variable can be used to join this reference
#' table to the stomach content dataset.
#'
#' @source
#' CAPES project stomach content dataset.
#' Taxonomic classification retrieved from the World Register of Marine
#' Species (WoRMS).
#'
#' @seealso
#' \code{\link{soles_stomach}},
#' \code{\link{benthos_info}}
#'
#' @keywords datasets
#'
#' @name species_classif
NULL


# BUILD DOCUMENTATION -----------------------------------------------------

# devtools::document()

#' Long-format contaminant concentrations
#'
#' @description One row per matrix, sample_TAG, sample_type and compound. The expected panels are 54 compounds in
#' sediments and 52 in biological samples. Zeros are source censoring codes, not measured concentrations.
#' Positive concentrations below reference LOQs are retained and flagged; this is not a sample-specific laboratory qualifier. No numerical substitution
#' or conversion is performed.
#' @format A data frame with the following variables:
#' \describe{
#'   \item{matrix}{Analytical compartment (sediment, benthos or sole).}
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type for chemical sample identity.}
#'   \item{sample_type}{Analytical sampling unit: sediment, pool, whole body, rest, liver or gonads.}
#'   \item{compound}{Chemical identifier linked to contam_info$chemical.}
#'   \item{family}{Contaminant family: PCB, HBCDD or PFAS.}
#'   \item{sub_family}{Chemical subclass where available.}
#'   \item{unit}{Concentration and LOQ unit, ng_gdw (ng/g dry weight).}
#'   \item{reported_value}{Unchanged source numerical entry; 0 source censoring code, NA for missing/unavailable result.}
#'   \item{concentration}{Quantified or estimated positive concentration; NA for censored or missing results.}
#'   \item{censored}{TRUE if source value is zero, FALSE if positive, NA if missing.}
#'   \item{estimated}{Logical flag for a positive concentration below the reference LOQ. TRUE for positive
#'   concentrations identified below the reference LOQ, FALSE for other positive or left-censored observations, and NA
#'   when the estimation status is unknown or the measurement is missing. Quantified status may be
#'   established independently of numerical LOQ availability.}
#'   \item{loq}{Numerical limit of quantification in ng/g dry weight. Compound- and matrix-specific reference
#'   LOQs or sample-specific analytical LOQs are provided when available. Missing LOQs may occur for concentrations
#'   confirmed to be above their analytical LOQ.}
#'   \item{loq_source}{Worksheet from which LOQ was obtained; NA if unavailable.}
#'   \item{source_sheet}{Worksheet in CHOPIN_general_DB.xlsx.}
#'   \item{source_row}{One-based Excel row number, including header.}
#' }
#' @source CHOPIN/CAPES source workbook and data-raw scripts.
#' @keywords datasets
"contaminant_concentrations"

#' Sediment sampling metadata
#'
#' @description One row per sediment sampling unit; no contaminant concentration columns. Join to contaminant_concentrations using matrix, sample_TAG and sample_type.
#' @format A data frame with the following variables:
#' \describe{
#'   \item{year}{Sampling year.}
#'   \item{season}{Harmonized sampling season (spring/autumn where applicable).}
#'   \item{zone}{Sampling sector.}
#'   \item{type}{Source sediment sample type.}
#'   \item{site}{Source sampling station identifier.}
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type for chemical sample identity.}
#'   \item{lat}{Recorded latitude (source notation).}
#'   \item{lon}{Recorded longitude (source notation).}
#'   \item{date}{Sampling date (as imported by readxl).}
#'   \item{hour}{Recorded sampling time (as imported by readxl).}
#'   \item{Corg_percent}{Organic carbon mass percentage on dry weight.}
#'   \item{N_percent}{Nitrogen mass percentage on dry weight.}
#'   \item{Corg_ng_g}{Source organic carbon concentration field. Its values equal Corg_percent multiplied by 10, consistent with mg/g rather than ng/g. The original name is retained pending unit confirmation; use Corg_percent for conversions.}
#'   \item{Norg_mg_g}{Organic nitrogen mass concentration as named in source (mg/g).}
#'   \item{Corg_mol}{Source molar organic carbon field; exact basis requires confirmation.}
#'   \item{Norg_mol}{Source molar organic nitrogen field; exact basis requires confirmation.}
#'   \item{C_over_N_mol}{Molar carbon-to-nitrogen ratio.}
#'   \item{0-63}{Source grain-size class (0-63 µm), percentage.}
#'   \item{63_125}{Source grain-size class (63–125 µm), percentage.}
#'   \item{125_250}{Source grain-size class (125–250 µm), percentage.}
#'   \item{250_500}{Source grain-size class (250–500 µm), percentage.}
#'   \item{500_750}{Source grain-size class (500–750 µm), percentage.}
#'   \item{750_1000}{Source grain-size class (750–1000 µm), percentage.}
#'   \item{1000_2000}{Source grain-size class (1000–2000 µm), percentage.}
#'   \item{loss_of_ignition_percent}{Loss on ignition (percent).}
#'   \item{Ctot_mg_g}{Total carbon mass concentration (mg/g).}
#'   \item{Cmineral_mg_g}{Mineral carbon mass concentration (mg/g).}
#'   \item{porosity_percent}{Porosity (percent).}
#'   \item{water_percent}{Water content (percent); original basis retained.}
#'   \item{source_sheet}{Worksheet in CHOPIN_general_DB.xlsx.}
#'   \item{source_row}{One-based Excel row number, including header.}
#'   \item{matrix}{Analytical compartment (sediment, benthos or sole).}
#'   \item{sample_type}{Analytical sampling unit: sediment, pool, whole body, rest, liver or gonads.}
#' }
#' @source CHOPIN/CAPES source workbook and data-raw scripts.
#' @keywords datasets
"sediment_samples"

#' Benthic sampling metadata
#'
#' @description One row per benthic sampling unit. Join to contaminant_concentrations by the three-column sample key.
#' @format A data frame with the following variables:
#' \describe{
#'   \item{year}{Sampling year.}
#'   \item{season}{Harmonized sampling season (spring/autumn where applicable).}
#'   \item{date}{Sampling date (as imported by readxl).}
#'   \item{zone}{Sampling sector.}
#'   \item{site}{Source sampling station identifier.}
#'   \item{species}{Harmonized taxonomic identifier.}
#'   \item{comment}{Source notes.}
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type for chemical sample identity.}
#'   \item{mass_dry_percent}{Dry matter percentage of the benthic sample (dry mass/wet mass).}
#'   \item{lip_dw_percent}{Lipid content (percent of dry mass).}
#'   \item{delta13C}{Carbon stable isotope signature (per mille).}
#'   \item{delta15N}{Nitrogen stable isotope signature (per mille).}
#'   \item{source_sheet}{Worksheet in CHOPIN_general_DB.xlsx.}
#'   \item{source_row}{One-based Excel row number, including header.}
#'   \item{matrix}{Analytical compartment (sediment, benthos or sole).}
#'   \item{sample_type}{Analytical sampling unit: sediment, pool, whole body, rest, liver or gonads.}
#'   \item{labels}{Display label for species.}
#'   \item{taxa}{Broad taxonomic group.}
#'   \item{feeding_mode}{Functional feeding mode.}
#'   \item{mobility}{Functional mobility category.}
#' }
#' @source CHOPIN/CAPES source workbook and data-raw scripts.
#' @keywords datasets
"benthos_samples"

#' Common sole sampling and biological metadata
#'
#' @description 74 sampling units: 16 G0 pools, 25 G1 whole-body samples, and 33 G2 tissue samples from 11 fish. G0 source mass is a mean individual mass, not pool mass. No contaminant burdens or organosomatic indices are inferred. Join using the three-column sample key.
#' @format A data frame with the following variables:
#' \describe{
#'   \item{year}{Sampling year.}
#'   \item{date}{Sampling date (as imported by readxl).}
#'   \item{season}{Harmonized sampling season (spring/autumn where applicable).}
#'   \item{zone}{Sampling sector.}
#'   \item{species}{Harmonized taxonomic identifier.}
#'   \item{class}{Sole age class (G0, G1, G2).}
#'   \item{cohort}{Birth cohort year.}
#'   \item{sample_type}{Analytical sampling unit: sediment, pool, whole body, rest, liver or gonads.}
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type for chemical sample identity.}
#'   \item{sex}{Recorded sex code.}
#'   \item{length_TL_cm}{Total length (cm); G0 pool mean where applicable.}
#'   \item{length_TL_cm_sd}{Standard deviation of individual total lengths in G0 pools (cm).}
#'   \item{length_SL_cm}{Standard length (cm; pool mean where applicable).}
#'   \item{mass_tot_gww}{Total wet mass of an individual fish (g); NA for G0 pooled samples and where unavailable.}
#'   \item{mass_tot_gww_sd}{Source standard deviation of individual wet masses (g), where available.}
#'   \item{dry_content_percent}{Dry mass as a percentage of wet mass.}
#'   \item{lip_dw_percent}{Lipid content (percent of dry mass).}
#'   \item{delta13C}{Carbon stable isotope signature (per mille).}
#'   \item{delta15N}{Nitrogen stable isotope signature (per mille).}
#'   \item{mass_tissue_gww}{Measured tissue wet mass (g).}
#'   \item{source_sheet}{Worksheet in CHOPIN_general_DB.xlsx.}
#'   \item{source_row}{One-based Excel row number, including header.}
#'   \item{matrix}{Analytical compartment (sediment, benthos or sole).}
#'   \item{species_raw}{Taxonomic identifier as provided in the source workbook.}
#'   \item{mass_mean_ind_gww}{Mean individual wet mass recorded for a G0 pool (g), not total pool mass.}
#'   \item{labels}{Display label for species.}
#'   \item{taxa}{Broad taxonomic group.}
#'   \item{feeding_mode}{Functional feeding mode.}
#'   \item{mobility}{Functional mobility category.}
#'   \item{n_fish}{Number of individual records assigned to a G0 pool.}
#'   \item{mass_sum_fish_gww}{Sum of wet masses of the individuals listed in the G0 biometric worksheet (g); not a measured extracted mass.}
#'   \item{mass_mean_recorded_gww}{Mean wet mass of the recorded individuals of a G0 pool (g).}
#' }
#' @source CHOPIN/CAPES source workbook and data-raw scripts.
#' @keywords datasets
"soles_samples"

#' Contaminant characteristics and analytical thresholds
#'
#' @description Reference LOQs are not necessarily individual analytical limits. No LOQ is invented. HBCDD biota LOQs are taken from INFO_LOQ_HBCDD_biota.
#' @format A data frame with the following variables:
#' \describe{
#'   \item{chemical}{Chemical identifier (unique).}
#'   \item{chem_label}{Display label.}
#'   \item{family}{Contaminant family: PCB, HBCDD or PFAS.}
#'   \item{sub_family}{Chemical subclass where available.}
#'   \item{sub_family_name}{Full chemical subclass name.}
#'   \item{logKow}{Log octanol-water partition coefficient, where provided.}
#'   \item{n_carbon}{PFAS carbon-chain length, where provided.}
#'   \item{LOQ_sediment}{Reference sediment LOQ (ng/g dw); PCB upper bound of laboratory interval.}
#'   \item{LOQ_biote}{Reference biota LOQ (ng/g dw); HBCDD biota thresholds are sample-specific in the dedicated worksheet.}
#' }
#' @source CHOPIN/CAPES source workbook and data-raw scripts.
#' @keywords datasets
"contam_info"

#' Carbon and nitrogen stable isotope records
#'
#' @description Records from CAPES and CHOPIN are concatenated without implicit joins or deduplication. CHOPIN records are retained if either isotope is available. The source worksheet and row uniquely identify each observation. Two repeated CAPES identifiers have conflicting metadata and are retained for laboratory/source review.
#' @format A data frame with the following variables:
#' \describe{
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type for chemical sample identity.}
#'   \item{species}{Harmonized taxonomic identifier.}
#'   \item{season}{Harmonized sampling season (spring/autumn where applicable).}
#'   \item{zone}{Sampling sector.}
#'   \item{site}{Source sampling station identifier.}
#'   \item{num_increment}{Original isotope analysis increment identifier.}
#'   \item{delta13C}{Carbon stable isotope signature (per mille).}
#'   \item{delta15N}{Nitrogen stable isotope signature (per mille).}
#'   \item{C_percent}{Carbon mass percentage in isotope analysis.}
#'   \item{N_percent}{Nitrogen mass percentage on dry weight.}
#'   \item{class}{Sole age class (G0, G1, G2).}
#'   \item{stade}{Recorded developmental stage.}
#'   \item{length_TL_cm}{Total length (cm); G0 pool mean where applicable.}
#'   \item{lon}{Recorded longitude (source notation).}
#'   \item{lat}{Recorded latitude (source notation).}
#'   \item{source_sheet}{Worksheet in CHOPIN_general_DB.xlsx.}
#'   \item{source_row}{One-based Excel row number, including header.}
#'   \item{source}{Study programme (CAPES or CHOPIN).}
#'   \item{matrix}{Analytical compartment (sediment, benthos or sole).}
#'   \item{species_raw}{Taxonomic identifier as provided in the source workbook.}
#'   \item{labels}{Display label for species.}
#'   \item{taxa}{Broad taxonomic group.}
#'   \item{feeding_mode}{Functional feeding mode.}
#'   \item{mobility}{Functional mobility category.}
#'   \item{sample_type}{Analytical sampling unit: sediment, pool, whole body, rest, liver or gonads.}
#'   \item{lip_dw_percent}{Lipid content (percent of dry mass).}
#' }
#' @source CHOPIN/CAPES source workbook and data-raw scripts.
#' @keywords datasets
"isotopes"

#' Common sole digestive-tract observations
#'
#' @description All 3,373 source records from 568 fish are retained, including non-prey and unidentified items. Filter eligible_prey for the historical prey-only selection (2,373 records, 552 fish); fish-level measurements are repeated across prey observations. Source worksheet and row identify individual records. N_stomach, N_gut and N_tract may contain counts or semiquantitative codes, not biomass. The source values are retained without arbitrary numeric conversion.
#' @format A data frame with the following variables:
#' \describe{
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type for chemical sample identity.}
#'   \item{class}{Sole age class (G0, G1, G2).}
#'   \item{zone}{Sampling sector.}
#'   \item{site}{Source sampling station identifier.}
#'   \item{date}{Sampling date (as imported by readxl).}
#'   \item{hour}{Recorded sampling time (as imported by readxl).}
#'   \item{sex}{Recorded sex code.}
#'   \item{mass_stomach_full_g}{Numeric. Mass of the stomach including its contents, expressed
#'   in grams.}
#'   \item{mass_stomach_empty_g}{Numeric. Mass of the empty stomach, expressed in grams.}
#'   \item{mass_stomach_content_g}{Numeric. Mass of the stomach contents, expressed in grams.}
#'   \item{mass_gut_full_g}{Numeric. Mass of the gut including its contents, expressed
#'   in grams.}
#'   \item{mass_gut_empty_g}{Numeric. Mass of the empty gut, expressed in grams.}
#'   \item{mass_gut_content_g}{Numeric. Mass of the gut contents, expressed in grams.}
#'   \item{observations_tutorial}{Character. Additional observations recorded during the examination
#'   of the digestive tract.}
#'   \item{species}{Taxonomic identifier or item label as recorded in the source workbook.}
#'   \item{status}{Character. Status assigned to the identified item, used to
#'   distinguish prey from other recorded material.}
#'   \item{N_stomach}{Source count or semiquantitative observation code; retained as recorded, not necessarily numeric.}
#'   \item{degradation_stage_stomach}{Degradation stage of the prey material found in the stomach.}
#'   \item{N_gut}{Source count or semiquantitative observation code; retained as recorded, not necessarily numeric.}
#'   \item{degradation_stage_gut}{Degradation stage of the prey material found in the gut.}
#'   \item{N_tract}{Source count or semiquantitative observation code; retained as recorded, not necessarily numeric.}
#'   \item{observations}{Character. Optional field and laboratory notes
#'   concerning specimen condition, dissection or mass measurement.}
#'   \item{length_TL_cm}{Individual total length (cm).}
#'   \item{length_SL_cm}{Individual standard length (cm).}
#'   \item{mass_tot_gww}{Total wet mass of the individual fish (g), repeated across observations.}
#'   \item{mass_liver_mgww}{Numeric. Liver wet mass, expressed in milligrams wet weight
#'   (mg ww).}
#'   \item{mass_tractus_mgww}{Numeric. Digestive tract wet mass, expressed in milligrams
#'   wet weight (mg ww).}
#'   \item{mass_gonads_gww}{Numeric. Gonad wet mass, expressed in grams wet weight
#'   (g ww).}
#'   \item{mass_eviscerated_mgww}{Original source field; refer to workbook INFO_BDD and confirm units before quantitative reuse.}
#'   \item{source_sheet}{Worksheet in CHOPIN_general_DB.xlsx.}
#'   \item{source_row}{One-based Excel row number, including header.}
#'   \item{eligible_prey}{TRUE for records with status prey and a non-missing species other than Ponte_nd; reproduces the historical filtering criterion.}
#' }
#' @source CHOPIN/CAPES source workbook and data-raw scripts.
#' @keywords datasets
"soles_stomach"


#' Sample-specific limits of quantification for HBCDD
#'
#' Sample-specific analytical limits of quantification
#' for HBCDD isomers in biological samples with
#' left-censored concentration records.
#'
#' @format A data frame with the following variables:
#' \describe{
#'   \item{matrix}{Biological compartment: benthos or sole.}
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type.}
#'   \item{sample_type}{Analytical sampling unit or tissue.}
#'   \item{compound}{HBCDD diastereoisomer.}
#'   \item{loq}{Sample-specific LOQ in ng/g dry weight.}
#'   \item{unit}{Concentration unit: ng_gdw.}
#'   \item{source_sheet}{Source Excel worksheet.}
#'   \item{source_row}{Source Excel row number.}
#' }
#' @details
#' Numerical LOQs are provided only for left-censored
#' HBCDD observations in biological samples.
#' All positive biological HBCDD concentrations were
#' confirmed to be above their respective analytical LOQs.
#' The same sample-specific LOQs are incorporated into
#' the contaminant_concentrations dataset.
#'
#' @source CHOPIN_general_DB.xlsx, INFO_LOQ_HBCDD_biota.
#' @seealso \code{\link{contaminant_concentrations}}
"hbcdd_loq"
