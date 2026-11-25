#' Cases
#'
#' @description Case-level records of micro- and mesocosm experiments, compiled
#'   for the publication "Predicting pesticide effects on freshwater ecosystems
#'   using machine learning and micro- and mesocosm data" (Gherardi et al.).
#'
#' @format ## `cosmix_cases`
#' A data frame with one row per case-endpoint combination with a reported
#' effect class.
#'
#' The dataset features the following columns:
#' \describe{
#'   \item{case_id}{Case identifier from the source database.}
#'   \item{climate}{Climate classification.}
#'   \item{concentration_ug_L}{Pesticide concentration, in micrograms per litre.}
#'   \item{cosm_type}{Type of cosm experiment.}
#'   \item{dt50}{Water degradation half-life, in days, using experimental values when available and FOOTPRINT values otherwise.}
#'   \item{duration_day}{Experiment duration, in days.}
#'   \item{duration_perpest}{PERPEST exposure duration field or category.}
#'   \item{effect_class}{Recoded effect class: 0 = no effect, 1 = slight effects, 2 = clear effects.}
#'   \item{effect_class_raw}{Original effect class value from the source data, an
#'     integer from -5 to 5. The absolute value is the PERPEST effect class (1 to 5,
#'     see Details); the sign distinguishes the original endpoint-specific source
#'     columns from which the value was extracted.}
#'   \item{effect_type}{Type of effect: `direct` or `indirect`.}
#'   \item{endpoint}{Ecological endpoint, derived from the original endpoint-specific columns.}
#'   \item{endpoint_group}{Endpoint grouped into broader taxonomic/functional categories.}
#'   \item{exposure_type}{Exposure type.}
#'   \item{hc50_acute}{Acute HC50 value, in micrograms per litre.}
#'   \item{hc50_chronic}{Chronic HC50 value, in micrograms per litre.}
#'   \item{hc50_perpest}{PERPEST HC50 value, in micrograms per litre.}
#'   \item{has_macrophytes}{Whether macrophytes were present.}
#'   \item{hydrology}{Hydrological regime.}
#'   \item{indoor_outdoor}{Whether the experiment was conducted indoors or outdoors.}
#'   \item{mu_log10_mg_L_acute}{Acute SSD median, in log10 base, with micrograms per litre as underlying unit.}
#'   \item{mu_log10_mg_L_chronic}{Chronic SSD median, in log10 base, with micrograms per litre as underlying unit.}
#'   \item{n_applications}{Number of pesticide applications.}
#'   \item{nutrient_add}{Whether nutrients were added.}
#'   \item{pesticide}{Pesticide name, in lower case.}
#'   \item{pesticide_cas}{CAS Registry Number.}
#'   \item{pesticide_henry}{Henry's law coefficient at 25 degrees C, in Pa m3 mol-1.}
#'   \item{pesticide_koc}{Organic carbon-water partition coefficient, in L kg-1.}
#'   \item{pesticide_log_kow}{Octanol-water partition coefficient, expressed as log Kow.}
#'   \item{pesticide_molecule_group}{Pesticide molecule group.}
#'   \item{pesticide_tmoa}{Pesticide toxic mode of action.}
#'   \item{pesticide_tmoa_group}{Pesticide toxic mode of action, grouped into broader toxicological categories.}
#'   \item{pesticide_type}{Pesticide type.}
#'   \item{reference_id}{Reference identifier.}
#'   \item{sd_log10_acute}{Acute SSD standard deviation, in log10 base.}
#'   \item{sd_log10_chronic}{Chronic SSD standard deviation, in log10 base.}
#'   \item{sediment}{Whether sediment was present.}
#'   \item{temperature}{Temperature.}
#'   \item{volume_L}{Experimental system volume, in litres.}
#' }
#'
#' @details Cases originating from the same study may be statistically dependent.
#' The dataset treats them as separate observations.
#'
#' The source data classifies the effect demonstrated in each case on an ordinal
#' scale from 1 to 5:
#'
#' \enumerate{
#'   \item No effects demonstrated.
#'   \item Confined effect on individual sampling date directly after treatment.
#'   \item Clear short-term effects on a sequence of sampling dates, recovery
#'     within 8 weeks after last application.
#'   \item Clear effects (abundance reduction, sensible species elimination),
#'     complete recovery not demonstrated within 8 weeks after last treatment due
#'     to study duration shortness.
#'   \item Clear long-term effects (sensible species elimination, effects on
#'     resistant species), recovery, if any, takes place after 8 weeks after last
#'     treatment.
#' }
#'
#' The recoding of \code{effect_class} maps absolute source-effect magnitudes to
#' three classes: source values \code{-1} and \code{1} to \code{0}, \code{-2} and
#' \code{2} to \code{1}, and values \code{-5}, \code{-4}, \code{-3}, \code{3},
#' \code{4}, and \code{5} to \code{2}.
#'
#' @source Dataset compiled for the publication "Predicting pesticide effects
#'   on freshwater ecosystems using machine learning and micro- and mesocosm
#'   data" (Gherardi et al.).
"cosmix_cases"