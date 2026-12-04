#' Map out the birds' locations
#'
#' @param alpha A numeric value between 0 and 1, inclusive. Alpha of 0
#' corresponds to fully transparent points, alpha of 1 corresponds to fully 
#' opaque points.
#'
#' @returns A ggplot2 graph.
#' @export
#'
#' @examples
#' # default behavior
#' map_birds()
#' 
#' # pick a different point transparency
#' map_birds(alpha = 0.75)
#' "birds"
map_birds <- function(alpha = 1) {
  ggplot2::ggplot(data = birds,
                  mapping = ggplot2::aes(x = Longitude, 
                                         y = Latitude,
                                         color = CommonName)) +
    ggplot2::geom_point() +
    ggplot2::theme_bw() +
    ggplot2::theme(legend.position = "none")
}
