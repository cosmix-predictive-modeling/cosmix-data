#' COSMIX modelling dataset
#'
#' @description Clean modelling dataset joining case-level observations with
#' pesticide-level metadata and physicochemical properties.
#'
#' @format ## `cosmix_dataset`
#' The cardinality of the data is one row per modelling case, where a case is
#' defined by the combination of pesticide, test conditions, endpoint, and effect
#' type.
#' The dataset features the following columns:
#' \describe{
#'   \item{y_effect_class}{Response variable: 0 = no effect, 1 = slight effects, 2 = clear effects.}
#'   \item{x_effect_type}{Effect type.}
#'   \item{x_pesticide}{Pesticide name.}
#'   \item{x_pesticide_type}{Pesticide type.}
#'   \item{x_tmoa}{Toxic mode of action.}
#'   \item{x_molecule_group}{Chemical molecule group.}
#'   \item{x_dt50}{Degradation half-life.}
#'   \item{x_hc50}{Hazardous concentration affecting 50% of species.}
#'   \item{x_henry}{Henry's law constant.}
#'   \item{x_koc}{Organic carbon-water partition coefficient.}
#'   \item{x_concentration_ug_L}{Exposure concentration, in micrograms per litre.}
#'   \item{x_hydrology}{Hydrological regime.}
#'   \item{x_exposition_type}{Exposure type.}
#'   \item{x_temperature}{Temperature.}
#'   \item{x_endpoint}{Ecological endpoint.}
#' }
#'
#' @source PERPEST database, May 2026 version.
"cosmix_dataset"