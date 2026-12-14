#' Map out the birds' locations
#'
#' @param alpha A numeric value between 0 and 1, inclusive. Alpha of 0
#' corresponds to fully transparent points, alpha of 1 corresponds to fully 
#' opaque points.
#' 
#' @param point_shape A numeric value between 0 and 25, inclusive. Different values
#' change the shape of the points displayed on the graph.
#'
#' @returns A ggplot2 graph.
#' @export
#'
#' @examples
#' # default behavior
#' map_birds()
#' 
#' # pick a different point transparency and shape
#' map_birds(alpha = 0.75, point_shape = 23)
#' "birds"
map_birds <- function(alpha = 1, point_shape = 20) {
  
  if(point_shape > 25 | point_shape < 0 ) {
    stop(
      "The point_shape parameter only accepts values between 0 - 25.")
  }
  
  ggplot2::ggplot(data = birds,
                  mapping = ggplot2::aes(x = Longitude, 
                                         y = Latitude,
                                         color = CommonName)) +
    ggplot2::geom_point(alpha = alpha, shape = point_shape) +
    ggplot2::theme_bw() +
    ggplot2::theme(legend.position = "none")
}

