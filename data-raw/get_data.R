# Scrape room scores and auction results for The Block from Wikipedia.
#
# Each season is written to data-raw/room_scores_season_<n>.csv and
# data-raw/auction_results_season_<n>.csv. Several of the existing CSVs have
# been corrected by hand after scraping, so by default seasons that already
# have CSVs are skipped. Pass `overwrite = TRUE` to re-scrape them.
#
# Run from the package root:  Rscript data-raw/get_data.R
# then rebuild the package datasets with:  Rscript data-raw/load_data.R

library(rvest)
library(dplyr)

source("data-raw/clean_label.R")

# Convert a judge's score cell to a number.
#
# Wikipedia has written half points as "8.5", "8½" and "8+1⁄2" over the years,
# and marks bonus points as e.g. "9+1⁄2 +1" or "9^+1". Individual judge scores
# exclude bonus points; the "Total" row already includes them. Cells for teams
# who weren't competing that week ("—") become NA.
parse_score <- function(x) {
  x <- gsub("\\[[^]]*\\]|\\([^)]*\\)", "", x)
  x <- gsub("½", "+1⁄2", x)
  x <- gsub("¼", "+1⁄4", x)
  x <- gsub("¾", "+3⁄4", x)
  x <- gsub("\\^.*|\\*", "", x)
  x <- trimws(x)

  parts <- regmatches(
    x,
    regexec("^(\\d+(?:\\.\\d+)?)(?:\\s*\\+\\s*(\\d)⁄(\\d))?", x, perl = TRUE)
  )

  vapply(parts, function(p) {
    if (length(p) == 0) return(NA_real_)
    whole <- as.numeric(p[2])
    if (p[3] == "") whole else whole + as.numeric(p[3]) / as.numeric(p[4])
  }, numeric(1))
}

# Convert money strings like "$1.95m", "$750,000", "$1.9m[25]" or
# "$1.37m & $500k prize pool" to numbers. Takes the first amount in the cell;
# anything without a dollar amount ("Passed in", "—N/a") becomes NA.
convert_money <- function(money_str) {
  # clean_label() first, so leaked CSS like "$832,000.mw-parser-output ..."
  # isn't read as "$832,000m"
  money_str <- tolower(gsub(",", "", clean_label(money_str)))
  pattern <- "\\$[0-9.]+[kmb]?"
  has_amount <- grepl(pattern, money_str)
  amount <- regmatches(money_str, regexpr(pattern, money_str))

  value <- as.numeric(gsub("[^0-9.]", "", amount))
  multiplier <- ifelse(grepl("k$", amount), 1e3,
                ifelse(grepl("m$", amount), 1e6,
                ifelse(grepl("b$", amount), 1e9, 1)))

  out <- rep(NA_real_, length(money_str))
  out[has_amount] <- value * multiplier
  out
}

# "1st" -> 1, "2nd" -> 2, "3" -> 3
convert_ordinals <- function(x) {
  as.numeric(sub("^\\D*(\\d+).*$", "\\1", x))
}

get_scores_table <- function(webpage) {
  tbls <- html_nodes(webpage, "table")
  scores <- html_table(tbls[grep("Judges' Scores", tbls, ignore.case = TRUE)])[[1]]

  if (!"Week" %in% colnames(scores) || "Teams" %in% colnames(scores)) {
    colnames(scores) <- unlist(scores[1, ])
    scores <- scores[-1, ]
  }

  scores |>
    janitor::clean_names() |>
    rename(area = starts_with("area")) |>
    filter(!is.na(scores), scores != "") |>
    mutate(
      week = convert_ordinals(week),
      area = clean_label(area),
      scores = clean_label(scores),
      across(!c(week, area, scores), parse_score)
    )
}

get_auction_table <- function(webpage) {
  tbls <- html_nodes(webpage, "table")
  auction_results <- html_table(
    tbls[grep("(Total Winnings|Total Profit)", tbls, ignore.case = TRUE)]
  )[[1]]

  auction_results |>
    janitor::clean_names() |>
    rename(
      rank = starts_with("rank"),
      couple = starts_with("couple"),
      reserve = starts_with("reserve"),
      auction_result = starts_with("auction_result"),
      profit = starts_with("profit"),
      auction_order = starts_with("auction_order")
    ) |>
    mutate(
      across(any_of(c("reserve", "auction_result", "profit", "total_winnings",
                      "total_profit", "amount_sold_for_after_auction")),
             convert_money),
      auction_order = convert_ordinals(auction_order),
      rank = as.numeric(rank),
      couple = tolower(gsub("\\s+(&|and)\\s+", "_", clean_label(couple)))
    )
}

scrape_season <- function(season, overwrite = FALSE) {
  scores_file <- paste0("data-raw/room_scores_season_", season, ".csv")
  auction_file <- paste0("data-raw/auction_results_season_", season, ".csv")

  if (!overwrite && file.exists(scores_file) && file.exists(auction_file)) {
    message("Season ", season, ": CSVs already exist, skipping")
    return(invisible(NULL))
  }

  url <- paste0("https://en.wikipedia.org/wiki/The_Block_season_", season)
  page <- read_html(url)

  write.csv(get_scores_table(page), scores_file, row.names = FALSE)
  write.csv(get_auction_table(page), auction_file, row.names = FALSE)
  message("Season ", season, ": written")
}

seasons <- 4:22
for (season in seasons) scrape_season(season)
