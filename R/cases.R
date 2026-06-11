#' Cases
#'
#' @description Case-level records extracted from the extended PERPEST database.
#'
#' @format ## `cosmix_cases`
#' A data frame with one row per case-endpoint combination with a reported
#' effect class.
#'
#' The dataset features the following columns:
#' \describe{
#'   \item{case_id}{Case identifier from the source database.}
#'   \item{pesticide}{Pesticide name, in lower case.}
#'   \item{pesticide_cas}{CAS Registry Number.}
#'   \item{pesticide_type}{Pesticide type.}
#'   \item{pesticide_tmoa}{Pesticide toxic mode of action.}
#'   \item{pesticide_molecule_group}{Pesticide molecule group.}
#'   \item{dt5}{Water degradation half-life, using experimental values when available and FOOTPRINT values otherwise.}
#'   \item{henry}{Henry's law coefficient at 25 degrees C, in Pa m3 mol-1.}
#'   \item{koc}{Organic carbon-water partition coefficient, in L kg-1.}
#'   \item{log_kow}{Octanol-water partition coefficient, expressed as log Kow.}
#'   \item{hydrology}{Hydrological regime.}
#'   \item{exposure_type}{Exposure type.}
#'   \item{indoor_outdoor}{Whether the experiment was conducted indoors or outdoors.}
#'   \item{climate}{Climate classification.}
#'   \item{temperature}{Temperature.}
#'   \item{sediment_type}{Whether sediment was present.}
#'   \item{nutrient_add}{Whether nutrients were added.}
#'   \item{has_macrophytes}{Whether macrophytes were present.}
#'   \item{volume_L}{Experimental system volume, in litres.}
#'   \item{cosm_type}{Type of cosm experiment.}
#'   \item{duration_day}{Experiment duration, in days.}
#'   \item{duration_perpest}{PERPEST exposure duration field or category.}
#'   \item{hc50_perpest}{PERPEST HC50 value, in micrograms per litre.}
#'   \item{applications}{Number of pesticide applications.}
#'   \item{concentration_ug_L}{Pesticide concentration, in micrograms per litre.}
#'   \item{effect_type}{Type of effect, converted to lower case.}
#'   \item{reference_id}{Reference identifier.}
#'   \item{endpoint}{Ecological endpoint, derived from the original endpoint-specific columns.}
#'   \item{effect_class_raw}{Original effect class value from the source data.}
#'   \item{effect_class}{Recoded effect class: 0 = no effect, 1 = slight effects, 2 = clear effects.}
#' }
#'
#' @details Cases originating from the same study may be statistically dependent.
#' The dataset treats them as separate observations. The recoding of
#' `effect_class` maps absolute source-effect magnitudes to three classes:
#' source values `-1` and `1` to `0`, `-2` and `2` to `1`, and values
#' `-5`, `-4`, `-3`, `3`, `4`, and `5` to `2`.
#'
#' @source PERPEST database, June 2026 version.
"cosmix_cases"