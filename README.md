
<!-- README.md is generated from README.Rmd. Please edit that file -->

# birdy

<!-- badges: start -->

<img src="birdy_hexsticker.png" align="right" height="139" alt="" />
<!-- badges: end -->

The goal of birdy is to provide R users with a large dataset for
modeling, while also including a few internal functions for data
exploration about the birds.

## Installation

You can install the development version of birdy from
[GitHub](https://github.com/) with:

``` r
# devtools::install_github()
```

## About the data

The data we use in this R package was collected by the U.S. National
Parks Service on birds in the National Capital Region. There is one main
dataset in the package called `birds` which can be accessed by running

``` r
library(birdy)
head(birds)
#>   Latitude Longitude       Date     Time VisitNumber        SkyCondition
#> 1 39.48762 -77.74998 2025-05-20 10:27:00           1 Clear or Few Clouds
#> 2 39.48762 -77.74998 2025-05-20 10:27:00           1 Clear or Few Clouds
#> 3 39.48762 -77.74998 2025-05-20 10:27:00           1 Clear or Few Clouds
#> 4 39.48762 -77.74998 2025-05-20 10:27:00           1 Clear or Few Clouds
#> 5 39.48762 -77.74998 2025-05-20 10:27:00           1 Clear or Few Clouds
#> 6 39.48762 -77.74998 2025-05-20 10:27:00           1 Clear or Few Clouds
#>               Wind Temp     ID           CommonName       ScientificName
#> 1 Light breeze 4-7   23 249550          House Finch Haemorhous mexicanus
#> 2 Light breeze 4-7   23 249548        Blue Grosbeak   Passerina caerulea
#> 3 Light breeze 4-7   23 249611     Baltimore Oriole      Icterus galbula
#> 4 Light breeze 4-7   23 249555 Brown-headed Cowbird       Molothrus ater
#> 5 Light breeze 4-7   23 249553    European Starling     Sturnus vulgaris
#> 6 Light breeze 4-7   23 249610   American Goldfinch       Spinus tristis
#>   BirdCount IdentificationMethod Distance
#> 1         1              Singing    <= 25
#> 2         1              Calling    <= 25
#> 3         2        Visualization    <= 25
#> 4         1        Visualization    <= 50
#> 5         1              Calling    <= 50
#> 6         1              Calling    <= 50
```

See `?birds` to view a more in-depth explination of the data and the
variable in the dataset.

## Example

Our dataset has a couple of functions that allow users to explore the
birds in the dataset, including

``` r
count_birds() #creates the base graph used to observe bird counts in the observed forest.
```

<img src="man/figures/README-unnamed-chunk-4-1.png" alt="" width="100%" />

This function shows the distributions of different types of birds in the
dataset. Other functions show the type of weather that birds appear in,
using the function `weather_birds()`

``` r
weather_birds() #creates a graph with temperature on the x-axis and the bird count during that temperature on the y-axis. 
```

<img src="man/figures/README-unnamed-chunk-5-1.png" alt="" width="100%" />

More examples are availible in the `birdy` vignette!

## References

**Data originally published in:**

- Published by National Park Service \| Department of the Interior \|
  Catalog Last Checked: November 12, 2026 at 02:53 AM \| Dataset Last
  Updated: March 13, 2026 at 12:00 AM
  <https://catalog.data.gov/dataset/national-capital-region-network-forest-and-grassland-bird-monitoring-data-package-cum-2025>
  (Accessed 2026-12-02)
