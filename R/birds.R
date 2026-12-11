#' NCRN 2025 Bird Monitoring Dataset
#'
#' Cleaned subset of NCRN forest bird monitoring data, restricted to
#' 2025 survey records across the National Capital Region.
#' Data were collected on avian abundance and distribution as part of the
#' NPS Inventory and Monitoring (I&M) Program in collaboration with the
#' University of Delaware.
#' 
#' @format A tibble with 10,144 rows and 14 variables:
#' \describe{
#'   \item{Latitude}{Latitude, numeric}
#'   \item{Longitude}{Longitude, numeric}
#'   \item{Date}{Date of the survey, character}
#'   \item{Time}{Start time of the survey, character}
#'   \item{VisitNumber}{visit number to the survey, integer}
#'   \item{SkyCondition}{Sky condition during the survey, character}
#'   \item{Wind}{Wind speed description, character}
#'   \item{Temp}{Temperature at the time of survey, numeric}
#'   \item{ID}{Unique observation record identifier, integer}
#'   \item{CommonName}{Common name of the bird species, character}
#'   \item{ScientificName}{Scientific name of the bird species, character}
#'   \item{BirdCount}{Number of individual birds detected in the observation, integer}
#'   \item{IdentificationMethod}{Method used to identify the bird, character}
#'   \item{Distance}{Distance, character}
#' }
#' @source National Park Service | Department of the Interior
#' https://catalog.data.gov/dataset/ncrn-bird-monitoring-data-2019
"birds"