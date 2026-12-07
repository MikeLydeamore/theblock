# Build the package datasets from the CSVs in data-raw/.
# Run from the package root:  Rscript data-raw/load_data.R

library(readr)
library(dplyr)
library(tidyr)

source("data-raw/clean_label.R")
source("data-raw/room_type.R")

seasons <- 4:22

# The same team should have the same key in every season they appear in.
standardise_couple <- function(couple) {
  recode(couple, dani_dan = "dan_dani", amie_katrina = "katrina_amie")
}

as_whole <- function(x) {
  stopifnot(all(is.na(x) | x == round(x)))
  as.integer(x)
}

## Auction results

auction_results <- lapply(seasons, function(season) {
  result <- read_csv(
    paste0("data-raw/auction_results_season_", season, ".csv"),
    show_col_types = FALSE
  )

  if (any(is.na(result$rank))) {
    result$rank <- rank(-result$profit, ties.method = "min")
  }

  result$season <- season
  result
}) |>
  bind_rows() |>
  # Wikipedia calls total take-home (profit plus prize money) "Total Winnings"
  # up to Season 17 and "Total Profit" from Season 18.
  mutate(
    total_profit = coalesce(total_profit, total_winnings),
    couple = standardise_couple(couple),
    rank = as_whole(rank),
    auction_order = as_whole(auction_order),
    season = as.integer(season)
  ) |>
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
    week = as_whole(week),
    area = clean_label(area),
    room_type = classify_room(area),
    judge = clean_label(judge),
    couple = standardise_couple(couple),
    season = as.integer(season)
  ) |>
  # Teams that weren't competing in a given week, or rooms a judge didn't
  # score, have no score.
  filter(!is.na(score)) |>
  select(season, week, area, room_type, judge, couple, score) |>
  as.data.frame() |>
  as_tibble()

usethis::use_data(room_results, overwrite = TRUE)

## Teams

# teams.csv is hand-checked (see get_teams.R). Its previous_season column only
# records returns from before Season 5; later returns are found here.
teams <- read_csv("data-raw/teams.csv", show_col_types = FALSE) |>
  mutate(season = as.integer(season)) |>
  arrange(season) |>
  group_by(couple) |>
  mutate(
    previous_season = as.integer(coalesce(previous_season, lag(season)))
  ) |>
  ungroup() |>
  select(season, couple, team, state, relationship, previous_season) |>
  as.data.frame() |>
  as_tibble()

usethis::use_data(teams, overwrite = TRUE)
