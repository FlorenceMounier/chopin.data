# chopin.data 0.1.0 (development)

### Pre-submission maintenance

- Organised data integrity tests by domain without removing assertions.
- Corrected stale isotope documentation and manuscript citation keys; removed duplicated prose and sample-preparation descriptions.
- Updated source-workbook documentation, archive metadata and development instructions; analytical data and utility behaviour are unchanged.


Breaking changes:

- Removed sed_contam, benthos_contam and soles_contam and all wide-format concentration helpers. Replaced with contaminant_concentrations and three keyed metadata tables.
- Added explicit censoring substitution, long-format concentration/LOQ conversion, strict/partial sums and relative contributions.
- Retained positive measurements below reference LOQs and exported a diagnostic rather than recoding them.
- Preserved G0 mean individual wet mass and separated recorded pool sums; harmonized G2 species and tissue keys.
- Preserved all stomach observations; use eligible_prey for the historical subset.
- Rebuild reads the source workbook and frozen taxonomy snapshot without an installed copy of chopin.data.
- Removed redundant CSVs and stale compiled manuscript files; rebuilt artifacts must be regenerated in R.

Maintenance and analytical updates:

- PFBA retained as non-detections or missing results; PFOS and HBCDD reference LOQs harmonized. Individual biological HBCDD LOQs are available as `hbcdd_loq`.
- Added the `estimated` reference-LOQ flag while retaining source concentrations.
- Internal data-build helpers migrated to `dev/flat_build.Rmd`; rebuild uses generated local R files.
- Updated reproducibility, manuscript checks, and Git maintenance instructions.
- Confirmed that all source zeros for PFAS and HBCDD represent observations left-censored at their applicable LOQs. 
Complete numerical censoring thresholds are available for all 2,936 left-censored analytical records.
- Corrected the source unit of CAPES sole total lengths from cm to mm.
- Harmonised total lengths in the `isotopes` dataset to cm, while retaining original numerical values and units for analytical traceability.
- Harmonised individual G0 sole wet mass measurements to grams.
- Standardised missing biometric measurements to numeric NA.
- Harmonised individual sampling programme identifiers in `soles_G0_pools_biometrics`.
- Clarified otolith collection and storage status and corrected the corresponding variable name to `otolith`.
- Clarified age-specific biological sample preparation for common sole.
- Added explicit sample preparation metadata to `soles_samples`.
- Added reconstructed individual and pool-level eviscerated wet masses for G0 sole, with completeness indicators and no imputation of missing component masses.
- Added reconstructed individual eviscerated wet masses for G2 females based on measured tissue wet masses.
- Clarified the analytical coverage of G2 liver, gonad and remaining body samples.
- Harmonised individual G0 eviscerated wet masses according to whether the liver was weighed separately or already included in the recorded eviscerated mass.
- Added reconstructed G0 pool wet masses with completeness indicators and no imputation of missing measurements.
- Corrected the sediment organic carbon concentration variable name from `Corg_ng_g` to `Corg_mg_g`.
- Renamed `Corg_mol` and `Norg_mol` to `Corg_mol_g` and `Norg_mol_g` to clarify their units.
- Preserved all original numerical values and added automated checks of carbon and nitrogen mass and molar concentration relationships.
- Expanded documentation of compound- and matrix-specific analytical quality-control results.
- Clarified analytical limitations affecting PFBA and gamma-HBCDD.
- Improved documentation of reference and sample-specific limits of quantification.
- Preserved original analytical concentrations without additional recovery-based correction.

- Resolved two CAPES isotope metadata conflicts in the source workbook (283 biological isotope records before sediment integration).
- Clarified empty digestive tracts, waste presence codes and the historical prey selection.
- Added a machine-readable data dictionary and open-format archive preparation files.
- Added a non-destructive comparison of committed and reconstructed datasets in CI and a separate locked-environment validation workflow.
- Updated source manuscript references and shortened tables already represented by machine-readable datasets.
- Added carbon and nitrogen stable isotope signatures
  for all 24 CHOPIN sediment samples collected in
  2017 and 2018.
- Extended the `isotopes` dataset to include sediment,
  increasing its size from 283 to 307 records.
- Improved isotope sampling metadata by retaining
  available years, station identifiers and coordinates.
- Updated the machine-readable data dictionary,
  data integrity tests and open-format archive.
- Corrected the total wet mass of individual `06-17/CC1-FS5-Sole-G0/3` to 1.4671 g
- Added `concentration_basis` to `soles_samples` to distinguish
  the analysed biological material from the reference mass used
  for contaminant concentration reporting.
- Clarified dry-weight, wet-weight and lipid-weight concentration
  reporting conventions for G0, G1 and G2 common sole.
  Original concentration values and conversion formulas remain
  unchanged.
- Documented distinct stable isotope analytical protocols
  for CHOPIN biological samples, CAPES biological samples
  and CHOPIN sediments.
- Added `isotope_protocol`, `isotope_analyst` and
  `isotope_lipid_treatment`, `isotope_material` and `delta13C_value_type` to the `isotopes` dataset.
- Clarified differences between solvent-based lipid
  extraction and C:N-based mathematical normalization.
- Updated the isotope documentation, FAIR data dictionary,
  Data Descriptor and Supplementary Information.
- Original stable isotope values remain unchanged.
- Harmonised geographic coordinates to decimal degrees in
  `sediment_samples` and `isotopes`.
- Added `lat_raw` and `lon_raw` to preserve original
  coordinate representations.
- Documented the assumed WGS84 coordinate reference system
  (EPSG:4326).
- Added the confirmed CAPES sampling year (2019) to
  `isotopes`.
- Documented local sampling time conventions
  (Europe/Paris) without altering source temporal values.
- Documented the upload date of the frozen WoRMS
  taxonomic reference snapshot (15 October 2026).
- Extended data integrity tests and updated the
  machine-readable data dictionary.
- Documented the origin of the benthic functional trait
  classification, based on CSLN scientific expertise.
