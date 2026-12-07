# Classify free-text room descriptions ("Master Bedroom and WIR",
# "Main Bedroom & Walk In Robe Week", ...) into a standard room type.
#
# Rules are checked in order and the first match wins, so a combined area
# such as "Kitchen & Laundry" is classified by its main room ("kitchen").
room_type_rules <- c(
  kitchen         = "kitchen",
  living_dining   = "living|dining|lounge|front room",
  main_bedroom    = "(master|main) bedroom",
  guest_bedroom   = "guest bedroom|guest suite|\\d(st|nd) bedroom|second bedroom|studio bedroom",
  kids_bedroom    = "kids",
  ensuite         = "ensuite",
  bathroom        = "bathroom",
  rumpus_study    = "rumpus|study|office|work(ing)? from home|media room",
  outdoor         = "backyard|front ?yard|garden|facade|exterior|terrace|pool|courtyard|landscaping|veranda|rooftop|alfresco",
  laundry_hallway = "laundry|hallway|foyer|\\bstair|powder|mudroom"
)

classify_room <- function(area) {
  area <- tolower(area)
  out <- rep("other", length(area))
  done <- rep(FALSE, length(area))
  for (type in names(room_type_rules)) {
    hit <- !done & grepl(room_type_rules[[type]], area)
    out[hit] <- type
    done <- done | hit
  }
  out
}
