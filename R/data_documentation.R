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
#' Feeding-mode and mobility categories follow a simplified
#' functional classification developed specifically for the
#' CHOPIN project, based on the scientific expertise of the
#' Cellule de Suivi du Littoral Normand (CSLN).
#' These categories represent taxon-level functional
#' assignments rather than individual-level measurements.
#' The original classification is retained unchanged.
#'
#' @source
#' CHOPIN project benthic trait reference table,
#' based on the scientific expertise of the Cellule
#' de Suivi du Littoral Normand (CSLN).
#'
#' @keywords datasets
#'
#' @name benthos_info
NULL






# 4-data_formatting_soles.R -----------------------------------------------



#' Individual biometrics of age-0 common sole allocated to pooled samples
#'
#' @description
#' Individual-level biometric and sampling records for
#' young-of-the-year (G0) common sole (*Solea solea*)
#' allocated to pooled biological samples in the Seine estuary, France, during 2017.
#' Fish originate from the CHOPIN, CAPES+ and P2000 sampling programmes.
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
#' **Biometric measurements and sampling information:**
#'
#' - All wet mass measurements are expressed in grams
#'   of wet weight (g ww).
#' - Unavailable biometric measurements are represented
#'   by missing values (NA).
#' - Sampling programmes are recorded at the individual
#'   fish level. Programme assignments for autumn records
#'   were harmonised using the naming conventions of the
#'   associated pool identifiers.
#' - Otoliths recorded as "stored" were collected and
#'   preserved but were not analysed within the CHOPIN
#'   or CAPES+ projects.
#'
#' **Biological material used for chemical analysis:**
#'
#' G0 individuals were eviscerated before pooling and
#' homogenisation. The digestive tract was excluded,
#' whereas the liver was retained in the biological
#' material prepared for chemical analysis.
#'
#' When the liver was weighed separately, its mass was
#' excluded from the recorded eviscerated fish mass.
#' Otherwise, the recorded eviscerated fish mass already
#' included the liver.
#'
#' Individual eviscerated wet masses including the liver
#' were harmonised according to these two weighing
#' procedures. No mass imputation was performed.
#'
#' **Biometric quality control:**
#'
#' - One eviscerated wet mass exceeding the corresponding
#'   total wet mass was considered invalid and set to NA
#'   in the distributed dataset. The original measurement
#'   is retained in the source workbook.
#'
#' @format A tibble with 303 rows and 18 variables:
#' \describe{
#'   \item{season}{Character. Sampling season: spring or autumn.}
#'
#'   \item{date}{Local sampling calendar date in metropolitan
#'     France, retained in its original imported representation.
#'     UTC storage does not imply UTC sampling time.}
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
#'   \item{program}{Character. Sampling programme
#'     associated with the individual fish: CHOPIN,
#'     CAPES+ or P2000. A pooled sample may contain
#'     individuals from more than one programme.}
#'
#'   \item{length_TL_cm}{Numeric. Total length of the individual fish,
#'     expressed in centimetres (cm).}
#'
#'   \item{length_SL_cm}{Numeric. Standard length of the individual fish,
#'     expressed in centimetres (cm).}
#'
#'   \item{mass_tot_gww}{Numeric. Total individual wet mass (g ww).}
#'
#'   \item{mass_liver_gww}{Numeric. Individual liver wet mass (g ww).
#'   NA when the liver was not weighed separately.}
#'
#'   \item{mass_tract_gww}{Numeric. Individual digestive tract wet mass (g ww).}
#'
#'   \item{mass_eviscerated_gww}{Numeric. Recorded individual eviscerated fish
#'   wet mass (g ww). Excludes the liver when it was weighed separately and
#'   includes it otherwise.}
#'
#'   \item{mass_eviscerated_with_liver_gww}{Numeric.
#'     Harmonised individual eviscerated wet mass including the liver but
#'     excluding the digestive tract (g ww). Calculated by adding liver mass
#'     to the recorded eviscerated mass when the liver was weighed separately,
#'     or by retaining the recorded eviscerated mass otherwise.
#'     NA when the recorded eviscerated mass is missing.}
#'
#'   \item{observations}{Character. Optional field and
#'     laboratory notes concerning specimen condition,
#'     dissection, mass measurement and subsequent
#'     data-quality decisions.}
#'
#'   \item{otolith}{Character. "stored" indicates that
#'     otoliths were collected and preserved but were
#'     not analysed within the CHOPIN or CAPES+ projects.
#'     "not collected" indicates that otoliths were not
#'     collected during dissection.}
#'
#'   \item{source_sheet}{Excel worksheet.}
#'   \item{source_row}{Excel row number.}
#' }
#'
#' @source CHOPIN, CAPES+ and P2000 sampling programmes,
#' Seine estuary, France. Juvenile common sole sampling
#' and individual biometric records, 2017.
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
#' Each row represents a taxon recorded in the stomach
#' content dataset. Taxonomic classification is retained as a frozen snapshot
#' originally obtained using the R package \code{worrms},
#' which provides access to the World Register of Marine
#' Species (WoRMS). The taxonomic reference snapshot was uploaded on
#' 15 October 2026 and is retained unchanged to ensure
#' reproducibility. No live WoRMS query is performed during
#' the data rebuild.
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
#' @description
#' One row per matrix, sample_TAG, sample_type and compound.
#' The expected panels are 54 compounds in sediments and 52
#' in biological samples.
#' Zeros are source censoring codes indicating concentrations
#' below their applicable limits of quantification (LOQs),
#' not measured zero concentrations.
#' All left-censored observations have an associated numerical LOQ.
#' Positive concentrations below reference LOQs are retained
#' and flagged; this flag is not necessarily a sample-specific
#' laboratory qualifier.
#' No numerical substitution or conversion is performed.
#' @format A data frame with the following variables:
#' \describe{
#'   \item{matrix}{Analytical compartment (sediment, benthos or sole).}
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type for chemical sample identity.}
#'   \item{sample_type}{Analytical sampling unit:
#'     sediment, pool, whole body, rest, liver or gonads.
#'     For sole, whole body refers to an eviscerated individual fish and rest
#'     refers to the eviscerated body excluding liver and gonads.
#'     Detailed sole sample preparation is provided in soles_samples.}
#'   \item{compound}{Chemical identifier linked to contam_info$chemical.}
#'   \item{family}{Contaminant family: PCB, HBCDD or PFAS.}
#'   \item{sub_family}{Chemical subclass where available.}
#'   \item{unit}{Concentration and LOQ unit, ng_gdw (ng/g dry weight).}
#'   \item{reported_value}{Unchanged source numerical entry.
#'   Zero indicates a concentration below its applicable LOQ;
#'   NA indicates a missing or unavailable measurement.}
#'   \item{concentration}{Quantified or estimated positive concentration; NA for censored or missing results.}
#'   \item{censored}{TRUE for observations below their applicable
#'   LOQ and coded as zero in the source workbook, FALSE for
#'   positive source values, and NA for missing measurements.}
#'   \item{estimated}{Logical flag for a positive concentration below the reference LOQ. TRUE for positive
#'   concentrations identified below the reference LOQ, FALSE for other positive or left-censored observations, and NA
#'   when the estimation status is unknown or the measurement is missing. Quantified status may be
#'   established independently of numerical LOQ availability.}
#'   \item{loq}{Numerical limit of quantification in ng/g dry weight.
#'   For left-censored observations, this value is the applicable
#'   censoring threshold. Compound- and matrix-specific LOQs
#'   are used for PFAS and sediment HBCDD observations.
#'   Sample-specific LOQs are used for censored biological HBCDD
#'   observations. Missing numerical LOQs may occur for positive
#'   concentrations confirmed to be above their analytical LOQ.}
#'   \item{loq_source}{Worksheet supplying the numerical LOQ
#'   and, for left-censored observations, the corresponding
#'   censoring threshold; NA if unavailable.}
#'   \item{source_sheet}{Worksheet in CHOPIN_general_DB.xlsx.}
#'   \item{source_row}{One-based Excel row number, including header.}
#' }
#' @details
#' The data producers confirmed that source zeros for PFAS
#' and HBCDD represent concentrations below their applicable
#' LOQs. All left-censored observations have finite and
#' strictly positive censoring thresholds.
#'
#' No PCB observations are left-censored in the source database.
#' PCB reference LOQs correspond to the upper bounds of the
#' laboratory-reported LOQ ranges.
#'
#' Positive concentrations flagged below reference LOQs are
#' retained as numerical observations and are not automatically
#' treated as left-censored.
#'
#' Observation-specific limits of detection are not available.
#'
#' @seealso \code{\link{contam_info}},
#' \code{\link{hbcdd_loq}},
#' \code{\link{substitute_censored}}
#' @source CHOPIN/CAPES source workbook and data-raw scripts.
#' @keywords datasets
"contaminant_concentrations"

#' Sediment sampling metadata
#'
#' @description One row per sediment sampling unit; no contaminant concentration columns. Join to contaminant_concentrations using matrix, sample_TAG and sample_type.
#' @format A data frame with 24 rows and 35 variables:
#' \describe{
#'   \item{year}{Sampling year.}
#'   \item{season}{Harmonized sampling season (spring/autumn where applicable).}
#'   \item{zone}{Sampling sector.}
#'   \item{type}{Source sediment sample type.}
#'   \item{site}{Source sampling station identifier.}
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type for chemical sample identity.}
#'   \item{lat}{Numeric. Latitude in decimal degrees,
#'     converted from the original degrees and decimal minutes.
#'     WGS84 is assumed.}
#'   \item{lon}{Numeric. Longitude in decimal degrees,
#'     converted from the original degrees and decimal minutes.
#'     WGS84 is assumed.}
#'   \item{lat_raw}{Character. Original latitude in degrees
#'     and decimal minutes, as recorded in the source workbook.}
#'   \item{lon_raw}{Character. Original longitude in degrees
#'     and decimal minutes, as recorded in the source workbook.}
#'   \item{date}{Local sampling calendar date in metropolitan
#'     France, retained in its original imported representation.
#'     UTC storage does not imply UTC sampling time.}
#'   \item{hour}{Local sampling time (Europe/Paris).
#'     Original source representations are retained, including
#'     Excel fractions of a day and textual time intervals.}
#'   \item{Corg_percent}{Numeric. Organic carbon mass percentage relative to sediment dry mass.}
#'   \item{N_percent}{Numeric. Nitrogen mass percentage
#'     relative to sediment dry mass.}
#'   \item{Corg_mg_g}{Numeric. Organic carbon mass concentration (mg/g dw), calculated as
#'     Corg_percent multiplied by 10.}
#'   \item{Norg_mg_g}{Numeric. Nitrogen mass concentration (mg/g dw), calculated as N_percent multiplied by 10.}
#'   \item{Corg_mol_g}{Numeric. Organic carbon molar
#'     concentration (mol/g dw), calculated from Corg_mg_g using a molar mass of 12 g/mol.}
#'   \item{Norg_mol_g}{Numeric. Nitrogen molar concentration (mol/g dw), calculated from Norg_mg_g using
#'     a molar mass of 14 g/mol.}
#'   \item{C_over_N_mol}{Numeric. Molar carbon-to-nitrogen ratio (mol/mol), calculated as Corg_mol_g
#'     divided by Norg_mol_g.}
#'   \item{delta13C}{Numeric. Carbon stable isotope
#'     signature of sediment organic matter (per mille),
#'     measured after carbonate removal.}
#'   \item{delta15N}{Numeric. Nitrogen stable isotope
#'     signature of sediment (per mille), measured
#'     without prior acid treatment.}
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
#' @details
#' **Carbon and nitrogen concentrations:**
#'
#' Mass and molar concentrations of carbon and nitrogen
#' are derived from the recorded elemental mass percentages.
#' These derived variables retain the calculations performed
#' in the original source workbook, using molar masses
#' of 12 g/mol for carbon and 14 g/mol for nitrogen.
#' The original numerical values are retained without
#' recalculation. Organic carbon normalisation of
#' contaminant concentrations uses Corg_percent.
#'
#' **Geographic coordinates.**
#' Geographic coordinates were converted from degrees and
#' decimal minutes to decimal degrees. Original coordinate
#' strings are retained for traceability.
#' A WGS84 geographic coordinate reference system (EPSG:4326)
#' is assumed, although the original geodetic datum was not
#' explicitly documented. No transformation between geodetic
#' reference systems was applied.
#' Sampling dates and times refer to local time in metropolitan
#' France (Europe/Paris). Original temporal representations
#' are retained.
#'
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
#'   \item{date}{Local sampling calendar date in metropolitan
#'     France, retained in its original imported representation.
#'     UTC storage does not imply UTC sampling time.}
#'   \item{zone}{Sampling sector.}
#'   \item{site}{Source sampling station identifier.}
#'   \item{species}{Harmonized taxonomic identifier.}
#'   \item{comment}{Source notes.}
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type for chemical sample identity.}
#'   \item{mass_dry_percent}{Dry matter percentage of the benthic sample (dry mass/wet mass).}
#'   \item{lip_dw_percent}{Lipid content (percent of dry mass).}
#'   \item{delta13C}{Carbon stable isotope signature
#'     (per mille), where available. See the isotopes
#'     dataset for isotope-specific metadata and
#'     analytical protocol information.}
#'   \item{delta15N}{Nitrogen stable isotope signature
#'     (per mille), where available. See the isotopes
#'     dataset for isotope-specific metadata and
#'     analytical protocol information.}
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
#' @description
#' Sampling and biological metadata for 74 analytical units:
#' 16 G0 pools of eviscerated fish, 25 individually
#' analysed eviscerated G1 fish, and 33 tissue samples
#' from 11 G2 females.
#'
#' The digestive tract was excluded from the biological
#' material prepared for chemical analysis in all age classes.
#' G0 and G1 preparations included the liver, whereas
#' G2 liver, gonads and the remaining eviscerated body
#' were analysed separately.
#'
#' Measured biometric masses and reconstructed eviscerated
#' wet masses are distinguished.
#' Join to contaminant_concentrations using matrix,
#' sample_TAG and sample_type.
#' @details
#'
#' **Concentration reporting basis:**
#'
#' For G0 and G1, contaminant concentrations are expressed
#' relative to the total fish mass before dissection,
#' although the digestive tract was excluded from chemical
#' analysis.
#'
#' Reference dry and lipid masses are estimated by applying
#' the dry matter and lipid fractions measured in the
#' eviscerated homogenate to the total wet mass before
#' dissection.
#'
#' For G2, concentrations and biochemical composition
#' refer to the respective analysed body compartment.
#'
#' The concentration reporting basis is distinct from
#' the biological material prepared for chemical analysis.
#' Contaminants present in the excluded digestive tract
#' are not accounted for.
#'
#' **G0 pooled samples:**
#'
#' Source mean individual wet mass and the sum of recorded
#' individual wet masses describe fish before dissection.
#'
#' Individual eviscerated wet masses including the liver
#' are harmonised according to whether the liver was
#' weighed separately or included in the recorded
#' eviscerated fish mass.
#'
#' Pool-level eviscerated wet mass is reconstructed only
#' when harmonised eviscerated wet masses are available
#' for all individuals assigned to the pool.
#'
#' **G1 individual samples:**
#'
#' The sample_type label "whole body" refers to an
#' eviscerated individual homogenate rather than an
#' intact whole fish. Recorded total wet mass is
#' retained as provided in the source workbook.
#'
#' **G2 tissue samples:**
#'
#' All G2 fish are females. Liver, gonads and the remaining
#' eviscerated body were analysed separately.
#' Concentrations for the remaining body (rest) were
#' measured directly.
#'
#' Individual eviscerated wet mass is reconstructed as
#' the sum of the three recorded tissue wet masses.
#' This individual-level mass is repeated across the
#' three corresponding analytical tissue records.
#'
#' Limited tissue availability prevented complete
#' contaminant analysis in some liver and gonad samples.
#' Missing measurements are retained as missing values.
#'
#' Reconstructed wet masses do not represent measured
#' homogenate masses or analytical extraction masses.
#' No reconstructed whole-body contaminant concentration,
#' contaminant burden or organosomatic index is provided.
#' @format A data frame with the following variables:
#' \describe{
#'   \item{year}{Sampling year.}
#'   \item{date}{Local sampling calendar date in metropolitan
#'     France, retained in its original imported representation.
#'     UTC storage does not imply UTC sampling time.}
#'   \item{season}{Harmonized sampling season (spring/autumn where applicable).}
#'   \item{zone}{Sampling sector.}
#'   \item{species}{Harmonized taxonomic identifier.}
#'   \item{class}{Sole age class (G0, G1, G2).}
#'   \item{cohort}{Birth cohort year.}
#'   \item{sample_type}{Analytical sampling unit: pool, whole body, rest, liver or gonads.
#'     The whole body label refers to an eviscerated individual fish. Rest refers to the eviscerated
#'     body excluding the liver and gonads.}
#'   \item{sample_TAG}{Source sample identifier; combine with matrix and sample_type for chemical sample identity.}
#'   \item{sex}{Recorded sex code. All G2 individuals are females (F).}
#'   \item{length_TL_cm}{Total length (cm); G0 pool mean where applicable.}
#'   \item{length_TL_cm_sd}{Standard deviation of individual total lengths in G0 pools (cm).}
#'   \item{length_SL_cm}{Standard length (cm; pool mean where applicable).}
#'   \item{mass_tot_gww}{Recorded total wet mass of an
#'     individual fish before dissection (g ww).
#'     Reference wet mass used for G1 contaminant
#'     concentration reporting.
#'     NA for G0 pools and where unavailable.
#'     This field is distinct from reconstructed
#'     eviscerated wet mass.}
#'   \item{mass_tot_gww_sd}{Source standard deviation of individual wet masses (g), where available.}
#'   \item{dry_content_percent}{Dry matter content
#'     (percent of wet mass), determined after dissection
#'     from weight loss during freeze-drying. For G0 and G1,
#'     it refers to the eviscerated homogenate, including
#'     the liver. For G2, it refers to the analysed
#'     body compartment.}
#'   \item{lip_dw_percent}{Lipid content (percent of dry
#'     mass), measured on the dissected biological material.
#'     For G0 and G1, it refers to the eviscerated
#'     homogenate. For G2, it refers to the analysed
#'     body compartment.}
#'   \item{delta13C}{Carbon stable isotope signature
#'     (per mille), where available. See the isotopes
#'     dataset for isotope-specific metadata and
#'     analytical protocol information.}
#'
#'   \item{delta15N}{Nitrogen stable isotope signature
#'     (per mille), where available. See the isotopes
#'     dataset for isotope-specific metadata and
#'     analytical protocol information.}
#'   \item{mass_tissue_gww}{Measured wet mass of the
#'     corresponding G2 tissue compartment (g ww).}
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
#'   \item{mass_sum_fish_gww}{Sum of recorded individual
#'     total wet masses before dissection for a G0 pool
#'     (g ww). Reference wet mass used for contaminant
#'     concentration reporting. This field does not
#'     represent the measured homogenate or extraction mass.}
#'   \item{mass_mean_recorded_gww}{Mean wet mass of the recorded individuals of a G0 pool (g).}
#'   \item{sample_preparation}{Character. Description
#'     of the biological material prepared for chemical
#'     analysis, including evisceration, pooling and
#'     tissue separation where applicable.}
#'   \item{concentration_basis}{Character. Biological
#'     reference material used to express contaminant
#'     concentrations. For G0 and G1, concentrations
#'     are expressed relative to the total fish mass
#'     before dissection, with dry and lipid reference
#'     masses estimated from the biochemical composition
#'     of the eviscerated homogenate. For G2, concentrations
#'     refer to the analysed body compartment (liver,
#'     gonads or rest).}
#'   \item{n_fish_eviscerated_mass}{Number of individuals
#'     within a G0 pool with available reconstructed
#'     eviscerated wet mass including the liver.}
#'   \item{eviscerated_mass_completeness}{Proportion of
#'     individuals in a G0 pool for which eviscerated
#'     wet mass can be reconstructed (0 to 1).}
#'   \item{mass_pool_eviscerated_gww}{Reconstructed G0
#'     pool wet mass excluding the digestive tract but
#'     including the liver (g ww). NA when any required
#'     individual component mass is missing.}
#'   \item{mass_G2_eviscerated_gww}{Reconstructed individual
#'     G2 eviscerated wet mass (g ww), calculated as the
#'     sum of liver, gonad and remaining body wet masses.
#'     Repeated across the three tissue records of each
#'     individual.}
#' }
#' @source CHOPIN/CAPES source workbook and data-raw scripts.
#' @keywords datasets
"soles_samples"

#' Contaminant characteristics and analytical thresholds
#'
#' @description
#' Chemical characteristics and compound- and matrix-specific
#' limits of quantification (LOQs).
#' For PFAS and sediment HBCDD, the reported LOQs are the
#' applicable thresholds for left-censored observations.
#' PCB reference LOQs correspond to the upper bounds of
#' laboratory-reported LOQ ranges.
#' Reference LOQs are not necessarily individual analytical
#' limits for positive concentration records.
#' Sample-specific biological HBCDD LOQs are distributed
#' separately in the hbcdd_loq dataset.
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
#' @description
#' Carbon and nitrogen stable isotope records for
#' sediment, benthic organisms and common sole sampled
#' within the CAPES and CHOPIN projects in the Seine
#' estuary.
#'
#' Stable isotope analyses of biological samples from
#' both projects were conducted within the CAPES project
#' during the same analytical period.
#'
#' The dataset combines dedicated CAPES isotope
#' worksheets with CHOPIN sediment and biological
#' samples for which at least one stable isotope
#' signature is available.
#'
#' The table contains 307 records: 274 CAPES records
#' and 33 CHOPIN records, including 24 sediment samples.
#' @format A data frame with 307 rows and 29 variables:
#' \describe{
#'   \item{year}{Sampling year. CAPES samples were collected
#'     in 2019. CHOPIN sampling years are retained where
#'     available in the source records.}
#'   \item{sample_TAG}{Character. Original sample identifier
#'     within the corresponding study programme.
#'     This identifier should not be used alone as a
#'     universal key across datasets.}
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
#'   \item{length_TL_cm}{Harmonised total length in cm.
#'   CAPES sole lengths were converted from mm to cm.
#'   CHOPIN lengths were already expressed in cm and may
#'   represent a mean individual length for G0 pools.}
#'   \item{length_TL_source}{Original numerical total length
#'   as recorded in the source workbook, before unit
#'   harmonisation.}
#'   \item{length_TL_source_unit}{Original unit of total length
#'   (mm for CAPES and cm for CHOPIN).
#'   NA when length information is unavailable.}
#'   \item{lon}{Numeric. Harmonised longitude in decimal
#'     degrees. WGS84 is assumed.}
#'   \item{lat}{Numeric. Harmonised latitude in decimal
#'     degrees. WGS84 is assumed.}
#'   \item{lon_raw}{Character. Original longitude as recorded
#'     in the source workbook, before coordinate harmonisation.}
#'   \item{lat_raw}{Character. Original latitude as recorded
#'     in the source workbook, before coordinate harmonisation.}
#'   \item{source_sheet}{Worksheet in CHOPIN_general_DB.xlsx.}
#'   \item{source_row}{One-based Excel row number, including header.}
#'   \item{source}{Character. Sampling programme from which the sample
#'   originated (CAPES or CHOPIN). Stable isotope analyses of biological samples
#'   from both programmes were conducted within the CAPES project.}
#'   \item{matrix}{Character. Analytical matrix: sediment, benthos or sole.}
#'   \item{species_raw}{Taxonomic identifier as provided in the source workbook.}
#'   \item{labels}{Display label for species.}
#'   \item{taxa}{Broad taxonomic group.}
#'   \item{feeding_mode}{Functional feeding mode.}
#'   \item{mobility}{Functional mobility category.}
#'   \item{sample_type}{Chemical sampling unit for CHOPIN-linked records,
#'     when available; not necessarily the material used for isotope analysis.}
#'   \item{lip_dw_percent}{Lipid content (percent of dry mass).}
#'   \item{isotope_protocol}{Character. Identifier
#'     of the isotope preparation and analytical
#'     protocol: CHOPIN_biota, CHOPIN_sediment
#'     or CAPES_biota.}
#'
#'   \item{isotope_analyst}{Character. Researcher
#'     responsible for isotope analyses:
#'     Marine Gallien for CHOPIN biological and
#'     sediment samples, and Louise Day for
#'     CAPES biological samples.}
#'
#'   \item{isotope_lipid_treatment}{Character.
#'     Lipid-treatment strategy used in the
#'     corresponding analytical protocol.
#'     CHOPIN biological samples underwent solvent
#'     extraction before isotope measurements.
#'     CAPES carbon isotope signatures were
#'     mathematically normalized when C:N ratios
#'     exceeded 3.5. Not applicable to sediments.}
#'
#'   \item{isotope_material}{Character. Material
#'     subjected to stable isotope analysis.
#'     CHOPIN sole measurements refer to eviscerated
#'     fish homogenates including the liver,
#'     whereas CAPES sole measurements refer to
#'     white dorsal muscle. Benthos is described
#'     generically where tissue-level metadata
#'     are unavailable.}
#'
#'   \item{delta13C_value_type}{Character.
#'     Methodological status of the distributed
#'     carbon isotope value. CAPES values correspond
#'     to final values after application of the
#'     original lipid normalization protocol.
#'     CHOPIN biological values were measured after
#'     solvent extraction and sediment values
#'     after acidification. NA when delta13C
#'     is missing.}
#' }
#' @details
#' Total lengths recorded in the CAPES sole worksheet were
#' expressed in millimetres and have been converted to
#' centimetres to ensure consistency with CHOPIN biometric
#' measurements.
#'
#' Original numerical values and their associated units
#' are retained for traceability. The length_TL_cm variable
#' should be used for analyses requiring harmonised total
#' lengths.
#'
#' **Sediment stable isotope measurements:**
#'
#' Carbon and nitrogen stable isotope signatures are
#' available for all 24 CHOPIN sediment samples
#' collected in 2017 and 2018.
#'
#' Sediment isotope signatures are also available
#' in sediment_samples. The corresponding records
#' represent the same measurements, not independent
#' analytical replicates.
#'
#' Sediment carbon isotope measurements were performed
#' after carbonate removal, whereas nitrogen isotope
#' measurements were performed without acid treatment.
#'
#' Taxonomic and individual biometric variables are
#' not applicable to sediment samples.
#'
#' **Sample identification and traceability:**
#'
#' Each observation is traceable to its source worksheet
#' and row number in the corresponding version of the
#' source workbook.
#'
#' Sample identifiers should be interpreted in combination
#' with the study programme and biological matrix.
#' Isotope records do not necessarily correspond to
#' samples analysed for contaminants.
#'
#' **Analytical origin:**
#'
#' Stable isotope measurements of CAPES and CHOPIN
#' biological samples were performed within the CAPES
#' project during the same analytical period.
#' The source variable distinguishes sample origin
#' rather than analytical programme.
#'
#' Original stable isotope signatures are retained
#' without numerical correction. Sample tissue, lipid treatment
#' and the CAPES sampling years should be verified before
#' inter-programme comparisons. Two conflicting CAPES metadata
#' records were resolved in the source workbook.
#'
#' **Methodological comparability:**
#'
#' CHOPIN and CAPES isotope observations were obtained
#' using distinct sample preparation protocols.
#'
#' Common sole isotope measurements refer to
#' eviscerated fish homogenates in CHOPIN and
#' white dorsal muscle in CAPES.
#'
#' CHOPIN biological material underwent physical
#' lipid extraction prior to both carbon and
#' nitrogen isotope measurements. CAPES carbon
#' isotope signatures were mathematically normalized
#' when C:N ratios exceeded 3.5.
#'
#' Distributed CAPES carbon isotope values already
#' incorporate the original normalization protocol.
#' No additional lipid normalization should be applied.
#'
#' Users should consider differences in tissue selection
#' and lipid treatment when comparing isotope signatures,
#' elemental composition or estimated trophic positions
#' across projects.
#'
#' Detailed analytical methods are provided in the
#' Supplementary Information of the associated
#' Data Descriptor.
#'
#'
#' **Sampling season**
#' CAPES samples were collected during spring and autumn
#' 2019. Exact sampling dates are not available in the
#' distributed CAPES records.
#'
#' Geographic coordinates are harmonised to decimal degrees.
#' CHOPIN sediment coordinates were converted from degrees
#' and decimal minutes, while CAPES fish coordinates were
#' already expressed in decimal degrees.
#'
#' Original coordinate representations are retained in
#' \code{lat_raw} and \code{lon_raw}. Coordinates are missing
#' where geographic information was not available.
#'
#' WGS84 (EPSG:4326) is assumed for both programmes.
#' No transformation between geodetic reference systems
#' was applied.
#'
#'
#' **Previous scientific applications:**
#'
#' Stable isotope data generated within the CAPES
#' project have previously contributed to research
#' on the trophic functioning and carrying capacity
#' of juvenile fish nursery habitats in the Seine
#' estuary.
#'
#' Previous scientific applications are described in
#' Day (2020), Brind'Amour et al. (2021) and
#' Day et al. (2021).
#'
#' The CAPES-derived records distributed in this
#' dataset represent a subset of the original project
#' data and do not constitute a comprehensive release
#' of the CAPES isotope dataset.
#'
#' @references
#' Brind'Amour, A., et al. (2021).
#' CAPES: Capacité trophique des nourriceries de
#' poissons de l'estuaire de Seine.
#' Rapport de recherche du programme Seine-Aval 6.
#' 70 p.
#' \url{https://archimer.ifremer.fr/doc/00710/82164/}
#'
#' Day, L. (2020).
#' Fonctionnement et capacité trophique des nourriceries
#' côtières et estuariennes : exemple de la Seine.
#' PhD thesis, AGROCAMPUS OUEST.
#' \url{https://halieutique.institut-agro.fr/files/fichiers/pdf/5988.pdf}
#'
#' Day, L., Brind'Amour, A., Cresson, P.,
#' Chouquet, B., and Le Bris, H. (2021).
#' Contribution of Estuarine and Coastal Habitats
#' Within Nursery to the Diets of Juvenile Fish
#' in Spring and Autumn.
#' Estuaries and Coasts, 44, 1100-1117.
#' \doi{10.1007/s12237-020-00823-z}
#' @source CHOPIN/CAPES source workbook and data-raw scripts.
#' @keywords datasets
"isotopes"

#' Common sole digestive-tract observations
#'
#' @description
#' Digestive tract observations from 568 individual common
#' sole, including prey, waste, parasites and empty
#' digestive tracts.
#'
#' All 3,373 source observations are retained, including records from
#' six fish with empty digestive tracts. The eligible_prey
#' variable reproduces the historical prey selection used
#' for diet reconstruction.
#'
#' Fish-level biometric measurements are repeated across
#' digestive tract observations. Source worksheet and row
#' number identify individual observation records.
#'
#' @format A data frame with the following variables:
#' \describe{
#'   \item{sample_TAG}{Individual fish identifier, repeated across digestive
#'     tract observations. Source worksheet and row identify records.}
#'   \item{class}{Sole age class (G0, G1, G2).}
#'   \item{zone}{Sampling sector.}
#'   \item{site}{Source sampling station identifier.}
#'   \item{date}{Local sampling calendar date in metropolitan
#'     France, retained in its original imported representation.
#'     UTC storage does not imply UTC sampling time.}
#'   \item{hour}{Local sampling time (Europe/Paris), retained
#'     in its original imported representation. Any associated
#'     Excel reference date is a storage artefact and does not
#'     represent the actual sampling date.}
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
#'   \item{species}{Character. Taxonomic identifier or item label recorded
#'   during digestive tract examination. Ponte_nd denotes fish eggs of
#'   undetermined species.}
#'   \item{status}{Character. Classification of the recorded observation as
#'   prey, waste, parasite or empty. Empty denotes an empty digestive tract.}
#'   \item{N_stomach}{Number of individuals of the recorded taxon in the
#'   stomach. The code "+" indicates the presence of waste material without a
#'   numerical count.}
#'   \item{degradation_stage_stomach}{Observer-assessed
#'     degradation stage of prey material in the stomach.
#'     See Details for score definitions.}
#'   \item{N_gut}{Number of individuals of the recorded taxon in the intestine.
#'   The code "+" indicates the presence of waste material without a numerical count.}
#'   \item{degradation_stage_gut}{Observer-assessed
#'     degradation stage of prey material in the intestine.
#'     See Details for score definitions.}
#'   \item{N_tract}{Total number of individuals of the
#'     recorded taxon in the digestive tract, calculated as the sum of stomach
#'     and intestinal counts when numerical counts are available.}
#'   \item{observations}{Character. Optional field and laboratory notes
#'   concerning specimen condition, dissection or mass measurement.}
#'   \item{length_TL_cm}{Individual total length (cm).}
#'   \item{length_SL_cm}{Individual standard length (cm).}
#'   \item{mass_tot_gww}{Total wet mass of the individual fish (g), repeated across observations.}
#'   \item{mass_liver_gww}{Numeric. Liver wet mass, expressed in grams of wet weight (g ww).}
#'   \item{mass_tractus_gww}{Numeric. Digestive tract wet mass, expressed in grams of wet weight (g ww).}
#'   \item{mass_gonads_gww}{Numeric. Gonad wet mass, expressed in grams wet weight (g ww).}
#'   \item{mass_eviscerated_gww}{Numeric. Eviscerated fish wet mass, expressed in grams of wet weight (g ww).}
#'   \item{source_sheet}{Worksheet in CHOPIN_general_DB.xlsx.}
#'   \item{source_row}{One-based Excel row number, including header.}
#'   \item{eligible_prey}{Logical. TRUE for observations
#'     classified as prey with a non-missing taxonomic
#'     identifier other than Ponte_nd.
#'     Reproduces the historical selection used for
#'     diet reconstruction.}
#' }
#' @details
#'
#' **Digestive tract observation categories:**
#'
#' Recorded observations distinguish prey, waste, parasites
#' and empty digestive tracts.
#'
#' Waste includes non-prey material such as plastic,
#' threads and other debris. The presence of waste
#' material may be indicated by the code "+" rather
#' than a numerical count.
#'
#' **Prey abundance:**
#'
#' Prey counts were recorded separately for the stomach
#' and intestine. Total digestive tract abundance
#' corresponds to the sum of these two counts.
#'
#' Non-numerical presence codes are retained without
#' numerical substitution.
#'
#' **Prey degradation stages:**
#'
#' Prey degradation was assessed visually using a
#' semiquantitative ordinal scale based on the
#' observer's experience:
#'
#' - 1: slightly degraded;
#' - 2: moderately degraded;
#' - 3: highly degraded;
#' - 4: unidentifiable material (not observed in the dataset).
#'
#' Combined degradation scores indicate heterogeneous
#' degradation stages among prey items of the same
#' recorded taxon.
#'
#' Degradation scores represent qualitative assessments
#' rather than quantitative measurements of digestion.
#' They are not applicable to non-degradable waste.
#'
#' **Prey selection:**
#'
#' All digestive tract observations are retained,
#' including records from fish with empty digestive tracts.
#'
#' The eligible_prey variable reproduces the historical
#' selection used for diet reconstruction.
#' Waste, parasites, empty digestive tracts and fish eggs
#' of undetermined species (Ponte_nd) are excluded from
#' this selection.
#'
#' Fish eggs remain classified as prey in the original
#' status variable and may be included in alternative
#' dietary analyses.
#'
#' The complete dataset should be used for analyses
#' requiring all examined individuals, such as digestive
#' tract vacuity or occurrence frequencies relative to
#' the total number of fish examined.
#'
#' **Previous scientific applications:**
#'
#' Dietary observations collected within the CAPES
#' project have previously contributed to investigations
#' of juvenile fish feeding strategies and the trophic
#' contribution of estuarine nursery habitats.
#'
#' The records distributed here represent the common
#' sole subset available in the CHOPIN source workbook,
#' rather than the complete CAPES dietary dataset.
#' @references
#' Brind'Amour, A., et al. (2021).
#' CAPES: Capacité trophique des nourriceries de
#' poissons de l'estuaire de Seine.
#' Rapport de recherche du programme Seine-Aval 6.
#' 70 p.
#' \url{https://archimer.ifremer.fr/doc/00710/82164/}
#'
#' Day, L. (2020).
#' Fonctionnement et capacité trophique des nourriceries
#' côtières et estuariennes : exemple de la Seine.
#' PhD thesis, AGROCAMPUS OUEST.
#' \url{https://halieutique.institut-agro.fr/files/fichiers/pdf/5988.pdf}
#'
#' Day, L., Brind'Amour, A., Cresson, P.,
#' Chouquet, B., and Le Bris, H. (2021).
#' Contribution of Estuarine and Coastal Habitats
#' Within Nursery to the Diets of Juvenile Fish
#' in Spring and Autumn.
#' Estuaries and Coasts, 44, 1100-1117.
#' \doi{10.1007/s12237-020-00823-z}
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
#' Individual numerical LOQs are available for all 125
#' left-censored HBCDD observations in biological samples.
#' These values represent the applicable censoring thresholds
#' for the corresponding analytical observations.
#'
#' All positive biological HBCDD concentrations were confirmed
#' to be above their respective analytical LOQs, although their
#' numerical thresholds were not available.
#'
#' The sample-specific censoring thresholds are also incorporated
#' into the contaminant_concentrations dataset.
#'
#' @source CHOPIN_general_DB.xlsx, INFO_LOQ_HBCDD_biota.
#' @seealso \code{\link{contaminant_concentrations}}
"hbcdd_loq"
