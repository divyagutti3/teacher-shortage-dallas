library(tigris)
library(sf)
library(dplyr)
library(readr)
library(tibble)

options(tigris_use_cache = TRUE)

# District identifiers: TEA district codes and Census 2025 unified district GEOIDs
# Census source: https://tigerweb.geo.census.gov/tigerwebmain/Files/acs26/tigerweb_acs26_sduni_2025_acs25_tx.html
# Highland Park ISD is the Dallas County district, not the Potter County district.
districts <- tribble(
  ~district, ~tea_district_id, ~census_geoid,
  "Carrollton-Farmers Branch ISD", "057903", "4813050",
  "Cedar Hill ISD", "057904", "4813230",
  "Coppell ISD", "057922", "4815210",
  "Dallas ISD", "057905", "4816230",
  "DeSoto ISD", "057906", "4816860",
  "Duncanville ISD", "057907", "4817640",
  "Ferris ISD", "070905", "4819170",
  "Garland ISD", "057909", "4820340",
  "Grand Prairie ISD", "057910", "4821420",
  "Grapevine-Colleyville ISD", "220906", "4821660",
  "Highland Park ISD", "057911", "4823250",
  "Irving ISD", "057912", "4824420",
  "Lancaster ISD", "057913", "4826670",
  "Mesquite ISD", "057914", "4830390",
  "Richardson ISD", "057916", "4837020",
  "Sunnyvale ISD", "057919", "4841880"
)

# Run from the repository root.
if (!dir.exists("data")) {
  stop("Open the teacher-shortage-dallas repository and set its root as the working directory.")
}

tx <- school_districts(state = "TX", type = "unified", year = 2025, cb = FALSE)

boundaries <- tx |>
  transmute(census_geoid = as.character(GEOID), census_district_name = NAME) |>
  inner_join(districts, by = "census_geoid") |>
  arrange(district) |>
  select(district, tea_district_id, census_geoid, census_district_name) |>
  st_transform(4326)

if (nrow(boundaries) != nrow(districts) ||
    anyDuplicated(boundaries$census_geoid) ||
    !setequal(boundaries$census_geoid, districts$census_geoid)) {
  print(anti_join(districts, st_drop_geometry(boundaries), by = "census_geoid"))
  stop("District matching is incomplete or ambiguous; no files written.")
}

boundaries <- boundaries |>
  mutate(boundary_year = 2025,
         geography_source = "U.S. Census Bureau TIGER/Line")

# Representative interior points, not district office locations.
points <- st_geometry(boundaries) |>
  st_transform(3081) |>
  st_make_valid() |>
  st_point_on_surface() |>
  st_transform(4326)

xy <- st_coordinates(points)

stopifnot(nrow(xy) == nrow(boundaries))
crosswalk <- st_drop_geometry(boundaries) |>
  mutate(longitude = xy[, 1], latitude = xy[, 2])

out_dir <- file.path("data", "processed")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

write_csv(crosswalk, file.path(out_dir, "district_geocode_crosswalk.csv"))
st_write(boundaries, file.path(out_dir, "dallas_county_school_districts.gpkg"),
         layer = "school_districts", delete_layer = TRUE, quiet = TRUE)

message("Matched ", nrow(boundaries), " of ", nrow(districts), " study districts.")
message("Saved district crosswalk and boundary polygons to ", out_dir)

plot(st_geometry(boundaries), col = "lightblue", border = "gray40",
     main = "School Districts in the Study Area")
