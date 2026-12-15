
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
# install.packages("birdy")
pak::pak("stat-241-f26/rPkgGrp2")
```

## About the data

The data we use in this R package was collected by the U.S. National
Parks Service on birds in the National Capital Region. There is one main
dataset in the package called `birds` which can be accessed by running

``` r
#head(birds)
```

See `?birds` to view a more in-depth explination of the data and the
variable in the dataset.

## Example

Our dataset has a couple of functions that allow users to explore the
birds in the dataset, including

``` r
#bird_count() #creates the base graph used to observe bird counts in the observed forest.
```

This function shows the distributions of different types of birds in the
dataset. Other functions show the type of weather that birds appear in,
using the function `bird_weather()`

``` r
#bird_weather() #creates a graph with temperature on the x-axis and the bird count during that temperature on the y-axis. 
```

More examples are availible in the `birdy` vignette!

## References

**Data originally published in:**

- Published by National Park Service \| Department of the Interior \|
  Catalog Last Checked: November 12, 2026 at 02:53 AM \| Dataset Last
  Updated: March 13, 2026 at 12:00 AM
  <https://catalog.data.gov/dataset/national-capital-region-network-forest-and-grassland-bird-monitoring-data-package-cum-2025>
  (Accessed 2026-12-02)
