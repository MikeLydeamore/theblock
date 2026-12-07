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
  # Wikipedia calls total take-home (profit plus prize money) "Total Winnings"
  # up to Season 17 and "Total Profit" from Season 18.
  mutate(total_profit = coalesce(total_profit, total_winnings)) |>
  select(
    rank, couple, reserve, auction_result, amount_sold_for_after_auction,
    profit, total_profit, auction_order, season, bought_by
  ) |>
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
