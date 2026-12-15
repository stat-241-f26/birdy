#' Turn 'birds' into an sf object
#' 
#' Function that turns `birds` dataset into an `sf` object using the `sf` package and coordinate reference system.
#'
#' @param crs the coordinate reference system assigned to data; map projection.
#'
#' @returns 'birds' dataframe as sf object (replaces Latitude, Longitude columns with geometry column).
#' @export
#'
#' @examples
#' # default behavior
#' default_birds_sf <- get_birds_sf()
#' head(default_birds_sf)
#' 
#' # different projection (Mercator)
#' birds_sf_proj <- get_birds_sf(crs = "EPSG:3857")
#' head(birds_sf_proj)

get_birds_sf <- function(crs = "EPSG:26985") {

  if(!is.character(crs)) {
    stop(
      "This function only takes character input for CRS.\n",
      "You provided an object of class: ", class(crs))
  }
  
  birds_sf <- birds |>
    sf::st_as_sf(
      coords = c("Longitude", "Latitude"),
      crs = crs)

}
