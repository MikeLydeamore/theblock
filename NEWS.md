# theblock 0.1.0

* Added seasons 20 (2024), 21 (2025) and 22 (2026) to `room_results` and
  `auction_results`.
* Cleaned up scraping artefacts in `room_results`: judge names and room
  descriptions no longer contain Wikipedia footnote markers or leaked CSS
  (e.g. `"John.mw-parser-output .citation{...}[c]"` is now `"John"`).
* `room_results` no longer contains rows with a missing score (rooms a judge
  didn't score, or weeks a team wasn't competing).
* `auction_results$total_winnings` (Seasons 5 to 17) has been merged into
  `total_profit`, which is now complete for every season. These were the same
  quantity under different Wikipedia column names. **Breaking change:** code
  using `total_winnings` should use `total_profit` instead.
* `auction_results` is now a plain tibble, without leftover readr attributes.
* The scraper in `data-raw/get_data.R` handles current Wikipedia formatting
  (`8+1⁄2` half points, bonus points, footnotes inside money values) and no
  longer overwrites hand-corrected seasons.
* Added data integrity tests and an R CMD check GitHub Action.
* Removed the unused renv lockfile.
