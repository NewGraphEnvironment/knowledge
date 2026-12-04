# data-raw/fdis_age_codes.R
# ---------------------------------------------------------------------------
# The FDIS age codes and the reading of each. Issue #245 (#270).
#
# The export's `AGE` field is free text: whole years (`2`, `2+`), ranges (`2+-3+`), sets (`1+,2+`), an open bound
# (`>2`), life-stage words (`YOY`, `PARR`, `J`), scale-reading marks (`REGEN`, `NO SCAL`) and typos. The age tables
# 0230 builds (catch_age.rds, pass_catch_age.rds) carry the code as recorded; data/fdis_age_codes.csv (tracked,
# hand-maintained) holds one row per distinct code and its reading, so a reading can be revised without touching the
# age tables. Its columns: `age_code` (unique; the empty value is the one row for no code), `age_min` and `age_max`
# (whole years, blank where not read), `age_status` (`known`, `range`, `set`, `open`, `unreadable` or `unknown`),
# `life_stage` (`fry`, `parr`, `juvenile`, `adult` or blank) and `note`. An ambiguous letter is `unknown`, never guessed.
#
# This script lists every distinct code 0230's reader returns from counts.csv and the 2022 fish files, weighted by
# rows and fish counted, so a reviewer of a reading sees how many fish it carries, and stops on a code the table lacks
# (a new export), a repeated code, or a value outside the vocabularies.
#
# INPUT:  data/fdis/2020-11-16/counts.csv, data/fdis/2022-03-22-ef-export/*.csv (0230's cache), data/fdis_age_codes.csv,
#         data/fdis_species_codes.csv
# OUTPUT: scripts/logs/fdis/<yyyymmdd>_fdis_age_codes.txt
# RUN:    Rscript data-raw/fdis_age_codes.R   (from the repo root)
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr)
  library(readr)
  library(purrr)
})
cache <- "data/fdis"
# 0230's reader: a blank, a written NA and a lone space are one NA code
rd <- function(f) read_csv(f, col_types = cols(.default = col_character()),
                           locale = locale(encoding = "latin1"), na = c("", "NA"),
                           trim_ws = TRUE, progress = FALSE)
ages <- read_csv("data/fdis_age_codes.csv", col_types = cols(.default = "c", age_min = "i", age_max = "i"),
                 na = "")
species_codes <- read_csv("data/fdis_species_codes.csv", col_types = cols(.default = "c"), na = "")
fish_codes <- species_codes$code[species_codes$catch_class == "fish"]

if (anyDuplicated(ages$age_code)) stop("data/fdis_age_codes.csv repeats a code")
if (sum(is.na(ages$age_code)) != 1) stop("data/fdis_age_codes.csv needs one row for no code (an empty age_code)")
bad_status <- setdiff(ages$age_status, c("known", "range", "set", "open", "unreadable", "unknown"))
bad_stage  <- setdiff(na.omit(ages$life_stage), c("fry", "parr", "juvenile", "adult"))
if (length(bad_status) || length(bad_stage)) {
  stop("outside the vocabularies: ", paste(c(bad_status, bad_stage), collapse = ", "))
}
read_ok <- with(ages, case_when(
  age_status == "known" ~ !is.na(age_min) & age_min == age_max,
  age_status %in% c("range", "set") ~ !is.na(age_min) & !is.na(age_max) & age_min < age_max,
  age_status == "open" ~ xor(is.na(age_min), is.na(age_max)),
  TRUE ~ is.na(age_min) & is.na(age_max)
))
if (!all(read_ok)) stop("age_min and age_max do not fit age_status for: ", paste(ages$age_code[!read_ok], collapse = ", "))

counts <- rd(file.path(cache, "2020-11-16/counts.csv"))
n <- suppressWarnings(as.numeric(counts$NUMBER_CAUGHT))
counts <- counts |>
  mutate(n = if_else(!is.na(n) & n >= 9999, NA_real_, n), is_fish = SPECIES_CODE %in% fish_codes)
fish <- map(list.files(file.path(cache, "2022-03-22-ef-export"), pattern = "\\.csv$", full.names = TRUE), rd) |>
  list_rbind()
weights <- full_join(
  counts |> group_by(age_code = AGE) |>
    summarise(count_rows = n(), counted_fish = sum(n[is_fish], na.rm = TRUE), .groups = "drop"),
  fish |> count(age_code = AGE, name = "fish_rows"),
  by = "age_code"
) |>
  mutate(across(c(count_rows, counted_fish, fish_rows), ~ coalesce(.x, 0))) |>
  left_join(ages |> select(age_code, age_status, life_stage), by = "age_code") |>
  arrange(desc(counted_fish + fish_rows), age_code)

missing <- weights$age_code[is.na(weights$age_status)]
if (length(missing)) stop("codes in the export that data/fdis_age_codes.csv lacks: ", paste(missing, collapse = ", "))
unused <- setdiff(ages$age_code, weights$age_code)

log <- file.path("scripts/logs/fdis", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_fdis_age_codes.txt"))
out <- c(
  "# FDIS age codes, weighted (data-raw/fdis_age_codes.R)",
  paste("# run", format(Sys.time(), "%Y-%m-%d %H:%M:%S", tz = "UTC"), "UTC; knowledge",
        system2("git", c("rev-parse", "--short", "HEAD"), stdout = TRUE)),
  "# counts.csv and the 2022 fish files through 0230's reader, before the repeat drop; counted_fish sums",
  "# NUMBER_CAUGHT on fish species codes with sentinels (9999 and above) excluded; fish_rows counts measured fish rows.",
  paste0("# ", nrow(weights), " distinct codes, every one in data/fdis_age_codes.csv (", nrow(ages), " rows; ",
         length(unused), " unused)"),
  "",
  "## by status",
  capture.output(print(as.data.frame(weights |> group_by(age_status) |>
                                       summarise(codes = n(), count_rows = sum(count_rows),
                                                 counted_fish = sum(counted_fish), fish_rows = sum(fish_rows)) |>
                                       arrange(desc(counted_fish))), row.names = FALSE)),
  "",
  "## by code",
  capture.output(print(as.data.frame(weights), row.names = FALSE))
)
writeLines(out, log)
message("Wrote ", log, ": ", nrow(weights), " codes, all read")
