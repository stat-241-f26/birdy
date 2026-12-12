#' Graph the bird counts by their Common Name.
#' 
#' @param ymin filters data to include types of bird spotted greater than this many times
#' @param ymax filters data to include types of bird spotted less than this many times
#'
#' @returns A ggplot graph.
#' @export
#'
#' @examples
#' # default 
#' bird_count()
#' 
#' # adjust ymin and ymax
#' bird_count(ymin = 100, ymax = 200)
#' 
bird_count <- function(ymin = 9, ymax = 1500) {

  # filter to get ylims
  birds_n <- birds |>
    dplyr::count(CommonName) |>
    dplyr::filter(n > ymin) |>
    dplyr::filter(n < ymax)

  # create graph
  ggplot2::ggplot(data = birds_n,
                  mapping = ggplot2::aes(x = CommonName,
                                        y = n,
                                         fill = CommonName)) +
    ggplot2::geom_col() +
    ggplot2::theme(axis.title.y = ggplot2::element_blank()) +
    ggplot2::theme(legend.position = "none") +
    ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 60, hjust = 1, size = 4))
}
