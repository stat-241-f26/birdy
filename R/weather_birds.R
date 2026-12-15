#' Plot the most common temperatures in which birds are observed.
#' 
#' Creates a bar graph of the most common temperatures at the time of observation.
#'
#' @returns A ggplot2 bar graph.
#' @export
#'
#' @examples
#' # default
#' weather_birds()
weather_birds <- function() {
  ggplot2::ggplot(data = birds, 
                mapping = ggplot2::aes(x = Temp)) +
    ggplot2::geom_bar() +
    ggplot2::labs(x = "Temperature Recorded in Degrees Celcius",
                  y = "Number of Birds Sighted")
}

