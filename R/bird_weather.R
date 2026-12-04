#' Plot a boxplot of the average temperature in which birds are observed.
#'
#' @returns A ggplot boxplot.
#' @export
#'
#' @examples
#' # default
#' bird_weather()
bird_weather <- function() {
  ggplot2::ggplot(data = birds, 
                mapping = ggplot2::aes(x = Temp)) +
    ggplot2::geom_boxplot()
  #  ggplot2::theme(axis.title = element_text("Most common temperatures for bird sightings"))
}
