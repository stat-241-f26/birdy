#' Plot a bar graph of the most common temperatures in which birds are observed.
#'
#' @returns A ggplot graph.
#' @export
#'
#' @examples
#' # default
#' bird_weather()
#' "birds"
bird_weather <- function() {
  ggplot2::ggplot(data = birds, 
                mapping = ggplot2::aes(x = Temp)) +
    ggplot2::geom_bar() +
    ggplot2::labs(x = "Temperature Recorded in Degrees Celcius",
                  y = "Number of Birds Sighted")
}

