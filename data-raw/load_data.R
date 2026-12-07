# Build the package datasets from the per-season CSVs in data-raw/.
# Run from the package root:  Rscript data-raw/load_data.R

library(readr)
library(dplyr)
library(tidyr)

source("data-raw/clean_label.R")

seasons <- 5:22

## Auction results

auction_results <- lapply(seasons, function(season) {
  result <- read_csv(
    paste0("data-raw/auction_results_season_", season, ".csv"),
    show_col_types = FALSE
  )

  if (any(is.na(result$rank))) {
    result$rank <- rank(-result$profit)
  }

  result$season <- season
  result
}) |>
  bind_rows() |>
  as.data.frame() |>
  as_tibble()

usethis::use_data(auction_results, overwrite = TRUE)

## Room results

room_results <- lapply(seasons, function(season) {
  result <- read_csv(
    paste0("data-raw/room_scores_season_", season, ".csv"),
    show_col_types = FALSE
  ) |>
    pivot_longer(!c(week, area, scores), names_to = "couple", values_to = "score") |>
    rename(judge = "scores")

  result$season <- season
  result
}) |>
  bind_rows() |>
  mutate(
    area = clean_label(area),
    judge = clean_label(judge)
  ) |>
  # Teams that weren't competing in a given week, or rooms a judge didn't
  # score, have no score.
  filter(!is.na(score)) |>
  as.data.frame() |>
  as_tibble()

usethis::use_data(room_results, overwrite = TRUE)
