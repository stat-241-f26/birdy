## code to prepare `DATASET` dataset goes here

birds <- utils::read.csv("data-raw/bird.csv") |>
  dplyr::select(Latitude, Longitude, EventYear, EventDate, StartTime, VisitNumber, 
                SkyCondition, Wind, AirTemp, ObservationID, CommonName, 
                ScientificName, BirdCount, IdentificationMethod, Distance) |>
  dplyr::filter(EventYear == 2025) |>
  dplyr::rename(
    Date = EventDate,
    Temp = AirTemp,
    Time = StartTime,
    ID = ObservationID
  ) |>
  dplyr::select(-EventYear) |>
  tidyr::drop_na()
usethis::use_data(birds, overwrite = TRUE)