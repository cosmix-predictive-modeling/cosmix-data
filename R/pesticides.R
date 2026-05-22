#' Pesticides
#'
#' @description Pesticide-level metadata and physicochemical properties.
#'
#' @format ## `cosmix_pesticides`
#' The cardinality of the data is one row per pesticide.
#' The dataset features the following columns:
#' \describe{
#'   \item{pesticide}{Pesticide name, in lower case.}
#'   \item{pesticide_type}{Pesticide type, e.g. insecticide, herbicide, or fungicide.}
#'   \item{tmoa}{Toxic mode of action.}
#'   \item{molecule_group}{Chemical molecule group.}
#'   \item{dt50}{Degradation half-life.}
#'   \item{hc50}{Hazardous concentration affecting 50% of species.}
#'   \item{henry}{Henry's law constant.}
#'   \item{koc}{Organic carbon-water partition coefficient.}
#'   \item{casrn}{CAS Registry Number.}
#' }
#'
#' @source PERPEST database, May 2026 version.
"cosmix_pesticides"
