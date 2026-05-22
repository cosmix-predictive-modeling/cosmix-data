#' Cases
#'
#' @description Case-level records extracted from the PERPEST (extended) 
#' database.
#'
#' @format ## `cosmix_cases`
#' The cardinality of the data is one row per case, where a case is defined by
#' the combination of pesticide, test conditions, endpoint, and effect type.
#' For example, a study testing two concentrations of one pesticide on two
#' endpoints and reporting both direct and indirect effects contributes
#' 2 x 2 x 2 = 8 cases.
#' The dataset features the following columns:
#' \describe{
#'   \item{endpoint}{Ecological endpoint.}
#'   \item{effect_class_raw}{Original effect class value from the source data.}
#'   \item{effect_class}{Recoded effect class: 0 = no effect, 1 = slight effects, 2 = clear effects.}
#'   \item{effect_type}{Type of effect, e.g. direct or indirect.}
#'   \item{pesticide}{Pesticide name, in lower case.}
#'   \item{pesticide_type}{Pesticide type, in lower case.}
#'   \item{concentration_ug_L}{Pesticide concentration, in micrograms per litre.}
#'   \item{hydrology}{Hydrological regime.}
#'   \item{exposition_type}{Exposure type.}
#'   \item{temperature}{Temperature.}
#'   \item{casrn}{CAS Registry Number.}
#'   \item{climate}{Climate classification.}
#'   \item{season}{Season.}
#'   \item{comm_noec}{Community-level NOEC-like concentration field from the source data.}
#'   \item{applications}{Number or description of pesticide applications.}
#'   \item{has_macrophytes}{Whether macrophytes were present.}
#'   \item{replicates}{Number of replicates.}
#'   \item{pretreatment_period_day}{Pretreatment period, in days.}
#'   \item{volume_L}{Experimental system volume, in litres.}
#'   \item{water_type}{Water type.}
#'   \item{sediment_type}{Sediment type.}
#'   \item{nutrient_add}{Nutrient addition.}
#'   \item{location}{Study location.}
#'   \item{cosm_type}{Type of cosm experiment.}
#'   \item{duration_day}{Experiment duration, in days.}
#'   \item{duration_perpest}{PERPEST duration category or field.}
#'   \item{analysis_method_comm}{Community-level analysis method.}
#'   \item{analysis_method_pop}{Population-level analysis method.}
#'   \item{dataset}{Source database.}
#'   \item{case_id}{Case identifier.}
#'   \item{reference_id}{Reference identifier.}
#'   \item{reference}{Bibliographic reference.}
#' }
#'
#' @details Cases originating from the same study may be statistically dependent.
#' The dataset treats them as separate observations.
#'
#' @source PERPEST database, May 2026 version.
"cosmix_cases"

