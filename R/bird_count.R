#' Graph the bird counts by their Common Name.
#'
#' @returns A ggplot graph.
#' @export
#'
#' @examples
#' #default 
#' bird_count()
#' 
#' 
bird_count <- function() {
  ggplot2::ggplot(data = birds,
                  mapping = ggplot2::aes(x = CommonName,
                                         fill = CommonName)) +
    ggplot2::geom_bar() +
    ggplot2::theme(legend.position = "none") +
    ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 60, hjust = 1, size = 4))
}
