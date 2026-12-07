# Changelog

## theblock 0.1.0

### New features

- New `teams` dataset: one row per team per season, with a display name
  (e.g. “Steph & Gian”), home state, relationship, and the previous
  season for returning teams.
- New
  [`room_winners()`](http://www.michaellydeamore.com/theblock/reference/room_winners.md)
  function returns the winner of every room, with a choice of how to
  handle tied scores.
- `room_results` has a new `room_type` column that groups the 131
  different room descriptions into 11 standard types (`"kitchen"`,
  `"main_bedroom"`, `"outdoor"`, …).

### Data changes

- Added seasons 20 (2024), 21 (2025) and 22 (2026) to `room_results` and
  `auction_results`.
- Added Season 4. It was scored on “Design” and “Execution” rather than
  by individual judges; these appear in the `judge` column.
- Cleaned up scraping artefacts in `room_results`: judge names and room
  descriptions no longer contain Wikipedia footnote markers or leaked
  CSS (e.g. `"John.mw-parser-output .citation{...}[c]"` is now
  `"John"`).
- `room_results` no longer contains rows with a missing score (rooms a
  judge didn’t score, or weeks a team wasn’t competing).
- `auction_results$total_winnings` (Seasons 5 to 17) has been merged
  into `total_profit`, which is now complete for every season. These
  were the same quantity under different Wikipedia column names.
  **Breaking change:** code using `total_winnings` should use
  `total_profit` instead.
- `auction_results` is now a plain tibble, without leftover readr
  attributes.
- The scraper in `data-raw/get_data.R` handles current Wikipedia
  formatting (`8+1⁄2` half points, bonus points, footnotes inside money
  values) and no longer overwrites hand-corrected seasons.
- `room_results` columns are reordered to
  `season, week, area, room_type, judge, couple, score`.
- `week`, `season`, `rank` and `auction_order` are now integers.
- Dan & Dani’s Season 6 couple key is now `dan_dani` (was `dani_dan`),
  to match Season 5. A returning team now always has the same key.
- Tied teams in Season 9’s auction now share rank 4 (previously 4.5), as
  Wikipedia does for Season 21.
- The vignette now uses Spearman’s correlation and a within-season
  comparison, and its figures are calculated from the data.

### Other

- Added data integrity tests and an R CMD check GitHub Action.
- Removed the unused renv lockfile.
