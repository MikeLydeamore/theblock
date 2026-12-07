# Remove Wikipedia footnote markers and leaked CSS from a text label, e.g.
# "Upstairs[e]", "Indoor Terrace & Re-do^3", "Final Bathroom and\r\nRe-do Room"
# or "John.mw-parser-output .citation{...}[c]".
# Shared by get_data.R (scraping) and load_data.R (building the datasets).
clean_label <- function(x) {
  x <- sub("\\.mw-parser-output.*$", "", x)
  x <- gsub("\\[[^]]*\\]", "", x)
  x <- gsub("\\^\\d+$", "", x)
  x <- gsub("\\s+", " ", x)
  trimws(x)
}
