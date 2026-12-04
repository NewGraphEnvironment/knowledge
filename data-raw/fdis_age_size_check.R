# data-raw/fdis_age_size_check.R
# ---------------------------------------------------------------------------
# How the FDIS age codes sit against the size classes 0240 assigns from lengths. Issue #245 (#270).
#
# 0240 classes measured fish by length (data/fdis_size_breaks.csv, chinook and the char group only); the export also
# records an age code on some measured fish and on some counts. This sets the two side by side, on the kept visits of
# the build (sites.rds):
#   1. measured fish: each fish's own age, read through data/fdis_age_codes.csv, against its size class;
#   2. counts: the export's count rows (through 0230's reader, not the age tables, which sum length bins) whose length
#      bounds both fall in one size class, against their age, after screening rows with a bound at or above 9999, a
#      minimum above the maximum, or one bound only, each counted;
#   3. how much of the catch carries a read age: the share of fish counted (sentinel counts excluded) whose age code
#      reads as an age (known, range, set or open), by decade, overall and for the species counted most.
# What it can show: whether an age code agrees with the size class a length gives, where both are recorded; not
# whether either is right.
#
# INPUT:  data/fdis/build/{sites,fish}.rds (0230), data/fdis/2020-11-16/counts.csv (0230's cache),
#         data/fdis_age_codes.csv, data/fdis_size_breaks.csv, data/fdis_species_codes.csv
# OUTPUT: scripts/logs/fdis/<yyyymmdd>_fdis_age_size_check.txt
# RUN:    Rscript data-raw/fdis_age_size_check.R   (from the repo root; no database)
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr)
  library(readr)
  library(tidyr)
})
pkgload::load_all(quiet = TRUE)
options(width = 200)

build <- "data/fdis/build"
sentinel_min <- 9999   # 0230's: counts and lengths use 9999, 9999.9, 99999
# 0230's reader: a blank, a written NA and a lone space are one NA code
rd <- function(f) read_csv(f, col_types = cols(.default = col_character()),
                           locale = locale(encoding = "latin1"), na = c("", "NA"),
                           trim_ws = TRUE, progress = FALSE)
num <- function(x) suppressWarnings(as.numeric(x))
site_of <- function(key) sub("^([^_]+_[^_]+_[^_]+)_.*$", "\\1", key)

ages <- .knw_age_codes_check(read_csv("data/fdis_age_codes.csv",
                                     col_types = cols(.default = "c", age_min = "i", age_max = "i"), na = "",
                                     trim_ws = FALSE))
breaks <- read_csv("data/fdis_size_breaks.csv", col_types = cols(.default = "c", length_min_mm = "d",
                                                                 length_max_mm = "d"), na = "")
species_codes <- read_csv("data/fdis_species_codes.csv", col_types = cols(.default = "c"), na = "")
fish_codes <- species_codes$code[species_codes$catch_class == "fish"]
group_of <- function(code) species_codes$species_group[match(code, species_codes$code)]
class_levels <- unique(breaks$size_class)

sites <- readRDS(file.path(build, "sites.rds"))
fish <- readRDS(file.path(build, "fish.rds"))

# an age code as the reading's class: a single whole year (3 and above pooled), several ages, a life stage named with
# no age, unreadable, unknown, or no code
age_class <- function(code) {
  m <- match(code, ages$age_code)
  if (anyNA(m)) stop("age codes not in data/fdis_age_codes.csv: ", paste(unique(code[is.na(m)]), collapse = ", "))
  a <- ages[m, ]
  out <- case_when(
    is.na(code) ~ "no code",
    a$age_status == "known" & a$age_min >= 3 ~ "age 3+",
    a$age_status == "known" ~ paste("age", a$age_min),
    a$age_status %in% c("range", "set", "open") ~ "several ages",
    a$age_status == "unreadable" ~ "unreadable",
    !is.na(a$life_stage) ~ paste("stage", a$life_stage),
    TRUE ~ "unknown"
  )
  factor(out, levels = c("age 0", "age 1", "age 2", "age 3+", "several ages", "stage fry", "stage parr",
                         "stage juvenile", "stage adult", "unreadable", "unknown", "no code"))
}
is_read <- function(code) ages$age_status[match(code, ages$age_code)] %in% c("known", "range", "set", "open")
tab <- function(x) {
  w <- x |> pivot_wider(names_from = age, values_from = n, values_fill = 0, names_sort = TRUE)
  capture.output(print(as.data.frame(w), row.names = FALSE))
}

# ---- 1. measured fish: own age against size class --------------------------
mf <- fish |>
  filter(site_visit %in% sites$site_visit, !is_nfc, species_code %in% fish_codes,
         group_of(species_code) %in% breaks$species_group) |>
  mutate(group = group_of(species_code),
         size_class = factor(knw_size_class(group, length_mm, breaks), levels = class_levels),
         age = age_class(age))
mf_tab <- mf |> filter(!is.na(size_class)) |> count(group, size_class, age, .drop = TRUE)
mf_aged <- mf |>
  filter(!is.na(size_class)) |>
  group_by(group) |>
  summarise(measured = n(), with_single_age = sum(grepl("^age ", age)), .groups = "drop")

# ---- 2. counts: rows whose bounds fall in one size class --------------------
cn <- rd("data/fdis/2020-11-16/counts.csv") |>
  transmute(KEY, site_visit = site_of(KEY), species_code = SPECIES_CODE, age_code = AGE,
            n = num(NUMBER_CAUGHT), lo = num(MINIMUM_LENGTH), hi = num(MAXIMUM_LENGTH)) |>
  filter(site_visit %in% sites$site_visit, species_code %in% fish_codes,
         group_of(species_code) %in% breaks$species_group) |>
  mutate(group = group_of(species_code),
         n = if_else(!is.na(n) & n >= sentinel_min, NA_real_, n),
         # 0230's reading of a length: 0 is not recorded
         lo = if_else(!is.na(lo) & lo <= 0, NA_real_, lo), hi = if_else(!is.na(hi) & hi <= 0, NA_real_, hi),
         screen = case_when(
           is.na(lo) & is.na(hi) ~ "no bounds",
           (!is.na(lo) & lo >= sentinel_min) | (!is.na(hi) & hi >= sentinel_min) ~ "a bound at or above 9999",
           xor(is.na(lo), is.na(hi)) ~ "one bound only",
           lo > hi ~ "minimum above maximum",
           TRUE ~ "both bounds"))
cn_class <- cn |>
  filter(screen == "both bounds") |>
  mutate(c_lo = knw_size_class(group, lo, breaks), c_hi = knw_size_class(group, hi, breaks),
         one_class = c_lo == c_hi,
         size_class = factor(if_else(one_class, c_lo, NA_character_), levels = class_levels),
         age = age_class(age_code))
cn_screen <- bind_rows(
  cn |> filter(screen != "both bounds") |> mutate(screen = screen),
  cn_class |> mutate(screen = if_else(one_class, "both bounds, one size class", "both bounds, two or more classes"))
) |>
  group_by(group, screen) |>
  summarise(rows = n(), fish_counted = sum(n, na.rm = TRUE), .groups = "drop") |>
  arrange(group, desc(rows))
cn_tab <- cn_class |>
  filter(one_class) |>
  group_by(group, size_class, age) |>
  summarise(n = sum(n, na.rm = TRUE), .groups = "drop")

# ---- 3. the share of fish counted with a read age ---------------------------
dec <- sites |> transmute(site_visit, decade = paste0(10 * (year %/% 10), "s"))
cn_all <- rd("data/fdis/2020-11-16/counts.csv") |>
  transmute(site_visit = site_of(KEY), species_code = SPECIES_CODE, age_code = AGE, n = num(NUMBER_CAUGHT)) |>
  filter(site_visit %in% sites$site_visit, species_code %in% fish_codes, !is.na(n), n < sentinel_min) |>
  left_join(dec, by = "site_visit") |>
  mutate(read = is_read(age_code), coded = !is.na(age_code))
share <- function(x) {
  summarise(x, fish_counted = sum(n), any_code_pct = round(100 * sum(n[coded]) / sum(n), 1),
            read_age_pct = round(100 * sum(n[read]) / sum(n), 1), .groups = "drop")
}
by_decade <- cn_all |> group_by(decade) |> share()
top_sp <- cn_all |> count(species_code, wt = n, sort = TRUE) |> slice_head(n = 8) |> pull(species_code)
by_species <- cn_all |>
  filter(species_code %in% top_sp) |>
  group_by(species_code) |>
  share() |>
  arrange(desc(fish_counted))
by_sp_decade <- cn_all |>
  filter(species_code %in% top_sp) |>
  group_by(species_code, decade) |>
  summarise(read_age_pct = round(100 * sum(n[read]) / sum(n), 1), .groups = "drop") |>
  pivot_wider(names_from = decade, values_from = read_age_pct, names_sort = TRUE)
overall <- cn_all |> share()

log <- file.path("scripts/logs/fdis", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_fdis_age_size_check.txt"))
out <- c(
  "# FDIS age codes against the size classes (data-raw/fdis_age_size_check.R)",
  paste("# run", format(Sys.time(), "%Y-%m-%d %H:%M:%S", tz = "UTC"), "UTC; knowledge",
        system2("git", c("rev-parse", "--short", "HEAD"), stdout = TRUE)),
  paste0("# kept visits: ", nrow(sites), " (sites.rds md5 ", unname(tools::md5sum(file.path(build, "sites.rds"))),
         "; fish.rds md5 ", unname(tools::md5sum(file.path(build, "fish.rds"))), ")"),
  "# size classes from data/fdis_size_breaks.csv (chinook and the char group only); ages read through",
  "# data/fdis_age_codes.csv, a single whole year with 3 and above pooled",
  "",
  "## 1. measured fish (fish.rds, kept visits): own age code against size class, fish",
  capture.output(print(as.data.frame(mf_aged), row.names = FALSE)),
  "",
  tab(mf_tab),
  "",
  "## 2. count rows (counts.csv through 0230's reader, kept visits): length bounds screened, rows and fish counted",
  capture.output(print(as.data.frame(cn_screen), row.names = FALSE)),
  "",
  "## 2b. count rows with both bounds in one size class: age code against that class, fish counted (sentinels",
  "##     excluded)",
  tab(cn_tab),
  "",
  "## 3. fish counted (all fish species, kept visits, sentinel counts excluded) with any age code, and with a read age",
  "##    (known, range, set or open)",
  capture.output(print(as.data.frame(overall), row.names = FALSE)),
  "",
  "### by decade",
  capture.output(print(as.data.frame(by_decade), row.names = FALSE)),
  "",
  "### the eight species counted most",
  capture.output(print(as.data.frame(by_species), row.names = FALSE)),
  "",
  "### read age %, the eight species by decade",
  capture.output(print(as.data.frame(by_sp_decade), row.names = FALSE))
)
writeLines(out, log)
message("Wrote ", log)
