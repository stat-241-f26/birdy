#' Graph the bird counts by their Common Name.
#' 
#' @param ymin filters data to include types of bird spotted greater than this many times
#' @param ymax filters data to include types of bird spotted less than this many times
#' @param direction determines plot direction: -1 for horizontal bars and 1 for vertical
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
#' # adjust direction
#' bird_count(direction = -1)
#' "birds"
bird_count <- function(ymin = 9, ymax = 1500, direction = 1) {

  # error for ymin
  if(!is.numeric(ymin)) {
    stop(
      "This function only takes numeric input for ymin.\n",
      "You provided an object of class: ", class(ymin))
  }

  # error for ymax
  if(!is.numeric(ymax)) {
    stop(
      "This function only takes numeric input for ymax.\n",
      "You provided an object of class: ", class(ymax))
  }

  # error for direction
  if(!(direction %in% c(1, -1))) {
    stop("This function only takes inputs 1 or -1 for direction.\n",
      "You provided this object: ", direction)
  }

  # filter to get ylims
  birds_n <- birds |>
    dplyr::count(CommonName) |>
    dplyr::filter(n > ymin) |>
    dplyr::filter(n < ymax)

  # normal
  if(direction == 1) {
      ggplot2::ggplot(data = birds_n,
                  mapping = ggplot2::aes(x = CommonName,
                                        y = n,
                                         fill = CommonName)) +
    ggplot2::geom_col() +
    ggplot2::theme(axis.title.y = ggplot2::element_blank()) +
    ggplot2::theme(legend.position = "none") +
    ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 60, hjust = 1, size = 4))
  } else if (direction == -1) {
      ggplot2::ggplot(data = birds_n,
                  mapping = ggplot2::aes(x = n,
                                        y = CommonName,
                                         fill = CommonName)) +
    ggplot2::geom_col() +
    ggplot2::theme(axis.title.x = ggplot2::element_blank()) +
    ggplot2::theme(legend.position = "none") +
    ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 60, hjust = 1, size = 4))
  }

}

