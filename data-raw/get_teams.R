# Draft data-raw/teams_draft.csv from the contestant tables on Wikipedia.
#
# The contestant tables are inconsistent between seasons (name order, location
# formats, eliminated teams listed alongside competing ones), so this only
# produces a starting point. data-raw/teams.csv is the hand-checked version
# that load_data.R uses: copy across new rows from the draft and check them.
#
# Run from the package root, after load_data.R:  Rscript data-raw/get_teams.R

library(rvest)
library(dplyr)

source("data-raw/clean_label.R")
load("data/room_results.rda")

seasons <- 5:22

state_lookup <- c(
  "vic" = "VIC", "victoria" = "VIC", "melbourne" = "VIC", "geelong" = "VIC",
  "nsw" = "NSW", "new south wales" = "NSW", "sydney" = "NSW", "newcastle" = "NSW",
  "qld" = "QLD", "queensland" = "QLD", "brisbane" = "QLD",
  "wa" = "WA", "western australia" = "WA", "perth" = "WA",
  "sa" = "SA", "south australia" = "SA", "adelaide" = "SA",
  "tas" = "TAS", "tasmania" = "TAS", "act" = "ACT", "nt" = "NT"
)

to_state <- function(location) {
  vapply(location, function(loc) {
    if (is.na(loc)) return(NA_character_)
    # "Newcastle, NSW & Melbourne, VIC" -> "NSW & VIC"
    parts <- trimws(strsplit(tolower(loc), "&")[[1]])
    states <- vapply(parts, function(part) {
      words <- trimws(strsplit(part, ",")[[1]])
      hit <- rev(words)[rev(words) %in% names(state_lookup)]
      if (length(hit) == 0) NA_character_ else state_lookup[[hit[1]]]
    }, character(1))
    if (all(is.na(states))) NA_character_ else paste(unique(na.omit(states)), collapse = " & ")
  }, character(1), USE.NAMES = FALSE)
}

normalise <- function(x) gsub("[^a-z ]", "", gsub("-", " ", tolower(x)))

match_score <- function(couple_key, wiki_couple) {
  names <- strsplit(couple_key, "_")[[1]]
  sum(vapply(names, grepl, logical(1), x = normalise(wiki_couple), fixed = TRUE))
}

contestant_table <- function(page, couples) {
  tbls <- html_table(html_nodes(page, "table.wikitable"))
  # Standardise headers like "Couple (ages)[3]". Season 17 has two "Couple"
  # columns (the first says "Fans" or "Faves"), so keep the last one.
  tbls <- lapply(tbls, function(t) {
    nms <- clean_label(names(t))
    out <- list()
    for (col in c("Couple", "Relationship", "Location", "State", "Season")) {
      hit <- which(startsWith(nms, col))
      if (length(hit) > 0) out[[col]] <- as.character(t[[max(hit)]])
    }
    as_tibble(out)
  })
  candidates <- Filter(function(t) all(c("Couple", "Relationship") %in% names(t)), tbls)
  scores <- vapply(candidates, function(t) {
    sum(vapply(couples, function(k) max(vapply(t$Couple, match_score, numeric(1), couple_key = k)), numeric(1)))
  }, numeric(1))
  candidates[[which.max(scores)]]
}

drafts <- lapply(seasons, function(season) {
  couples <- unique(room_results$couple[room_results$season == season])
  page <- read_html(paste0("https://en.wikipedia.org/wiki/The_Block_season_", season))
  tbl <- contestant_table(page, couples)
  location_col <- intersect(c("Location", "State"), names(tbl))
  location <- if (length(location_col) > 0) tbl[[location_col[1]]] else rep(NA_character_, nrow(tbl))

  bind_rows(lapply(couples, function(k) {
    scores <- vapply(tbl$Couple, match_score, numeric(1), couple_key = k)
    row <- which.max(scores)
    tibble(
      season = season,
      couple = k,
      team = paste(tools::toTitleCase(strsplit(k, "_")[[1]]), collapse = " & "),
      state = to_state(location[row]),
      relationship = clean_label(tbl$Relationship[row]),
      previous_season = if ("Season" %in% names(tbl)) as.integer(tbl$Season[row]) else NA_integer_,
      wiki_couple = clean_label(tbl$Couple[row]),
      names_matched = paste0(max(scores), "/", length(strsplit(k, "_")[[1]]))
    )
  }))
})

teams_draft <- bind_rows(drafts)
write.csv(teams_draft, "data-raw/teams_draft.csv", row.names = FALSE)
