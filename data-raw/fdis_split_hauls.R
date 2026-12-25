# data-raw/fdis_split_hauls.R
# ---------------------------------------------------------------------------
# Rows of the FDIS export that read as one haul typed in once per species (#499), for a reader to settle group by group
# in data/fdis_split_hauls.csv, which 0230 reads (knw_fdis_hauls()).
#
# WHY: one row of visits.csv is meant to be one electrofishing pass. Some crews entered a haul once per species instead,
# so its fishing time and area repeat on every row and a visit's sum counts them several times. Equal time does not
# settle it alone: a real series of passes can carry equal times too (92 groups here hold the same species on every
# row), and the electrofisher settings and clock times are equal in nearly every group of both kinds. So the rows are
# listed and read.
#   - A GROUP is the rows of a kept visit that share a method and a fishing time (blank, 0 and the 9999 no-data values
#     left out), hold a fish code on each, and two or more species between them. A row's species are those counted on it
#     (counts.csv), or its measured fish where nothing is counted; the measured fish are printed beside, since they show
#     which row each fish was filed under.
#   - A row with no fish at the same time as a row with fish is left as recorded (it may be a pass that caught nothing),
#     and is no row of a group; the log lists the visits. #499 counted 67 visits of the first shape because it asked
#     that every row at that time hold fish; the 68th here, 101383_40_1, has a third such row that caught nothing.
#   - THE READING BY SHAPE (rule_reading() below), from which the list was seeded:
#       one_species_each          one species a row, none repeated: one haul, unless the visit has a reason against
#       one_species_repeated      one species a row, one on two rows: one haul, unless a whole run repeats in order
#       several_species           a row with several species, none repeated between rows: one haul from three rows up
#       several_species_repeated  a row with several species, one repeated: passes, an ordinary repeat series
#     and unsure where the hauls are not consecutive or, in every shape but the last, the fished length or width differs.
#   - THE LIST WINS. It is seeded once (no file present) and then read and edited by hand; `reason` says why a group
#     departs from its shape's reading, and the log marks each such group.
#
# INPUT:  data/fdis/2020-11-16/{visits,counts}.csv, data/fdis/2022-03-22-ef-export/*.csv (0230 syncs and md5-checks
#         them),
#         data/fdis_species_codes.csv, data/fdis_repeat_surveys.csv (the visits 0230 drops)
# OUTPUT: scripts/logs/fdis/<yyyymmdd>_fdis_split_hauls[-<n>].csv, one row per group, and the same name .txt, the
#         counts;
#         data/fdis_split_hauls.csv, only where it is absent
# CHECKS: stops, writing nothing, where a candidate row is not in the list, a listed KEY is not in the export or in no
#         group, or a row's shape or haul is not its group's
# RUN:    Rscript data-raw/fdis_split_hauls.R   (repo root; about 15 s, no database)
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr)
  library(readr)
})
pkgload::load_all(quiet = TRUE)

cache <- "data/fdis"
f_list <- "data/fdis_split_hauls.csv"
sentinel <- 9999
rd <- function(f) {
  read_csv(f, col_types = cols(.default = "c"), locale = locale(encoding = "latin1"), na = c("", "NA"),
           progress = FALSE)
}
num <- function(x) suppressWarnings(as.numeric(x))
site_of <- function(key) sub("^([^_]+_[^_]+_[^_]+)_.*$", "\\1", key)

codes <- read_csv("data/fdis_species_codes.csv", col_types = cols(.default = "c"), na = "")
fish_codes <- codes$code[codes$catch_class == "fish"]
repeats <- read_csv("data/fdis_repeat_surveys.csv", col_types = cols(.default = "c"))
dropped <- repeats$site_visit[repeats$status == "dropped"]

visits <- rd(file.path(cache, "2020-11-16/visits.csv")) |>
  transmute(KEY, site_visit = site_of(KEY), method = as.integer(METHOD_NUMBER), haul_no = as.integer(HAUL_OR_PASS),
            time_s = num(FISHING_TIME), length_m = num(FISHING_AREA_LENGTH), width_m = num(FISHING_AREA_WIDTH),
            agency = NAME, year = substr(IN_DATE, 1, 4))
counted <- rd(file.path(cache, "2020-11-16/counts.csv")) |>
  transmute(KEY, code = SPECIES_CODE, n = num(NUMBER_CAUGHT)) |>
  filter(code %in% fish_codes, is.na(n) | n > 0) |>
  distinct(KEY, code)
measured <- list.files(file.path(cache, "2022-03-22-ef-export"), pattern = "\\.csv$", full.names = TRUE) |>
  lapply(\(f) rd(f) |> select(KEY, code = SPECIES_CODE)) |>
  bind_rows() |>
  filter(code %in% fish_codes) |>
  distinct()
by_key <- function(x) split(x$code, factor(x$KEY, levels = visits$KEY)) |> lapply(sort, method = "radix")
visits$counted <- unname(by_key(counted))
visits$measured <- unname(by_key(measured))
visits$species <- ifelse(lengths(visits$counted) > 0, visits$counted, visits$measured)
visits <- visits |> filter(!site_visit %in% dropped) |> arrange(site_visit, method, haul_no)

txt <- function(x) paste(vapply(x, paste, "", collapse = "+"), collapse = " | ")
# is the sequence of rows one run of two or more rows, repeated in the same order?
run_repeats <- function(x) {
  s <- vapply(x, paste, "", collapse = "+")
  k <- seq_len(length(s) %/% 2)
  any(vapply(k[k > 1 & length(s) %% k == 0], function(i) identical(s, rep(s[seq_len(i)], length(s) / i)), TRUE))
}
# the visit's rows outside a group: is one of the group's species alone on a row at another time, or do they hold
# several?
others_of <- function(sv, keys) visits[visits$site_visit == sv & !visits$KEY %in% keys, ]

timed <- visits |> filter(!is.na(time_s), time_s > 0, time_s < sentinel)
grouped <- timed |> filter(lengths(species) > 0) |> group_by(site_visit, method, time_s) |> filter(n() > 1)
groups <- grouped |>
  summarise(agency = first(agency), year = first(year), hauls = paste(haul_no, collapse = ","), n_rows = n(),
            consecutive = all(diff(haul_no) == 1), n_species = n_distinct(unlist(species)),
            repeated = anyDuplicated(unlist(species)) > 0,
            measured_on_first = length(measured[[1]]) > 1 && all(lengths(measured)[-1] == 0),
            several = any(lengths(species) > 1),
            run_twice = run_repeats(species), counted_on_rows = txt(species), measured_on_rows = txt(measured),
            lengths_m = paste(unique(length_m), collapse = "/"), widths_m = paste(unique(width_m), collapse = "/"),
            keys = list(KEY), all_species = list(unique(unlist(species))), .groups = "drop") |>
  mutate(same_area = !grepl("/", lengths_m) & !grepl("/", widths_m))
n_same_species <- sum(groups$n_species == 1)
groups <- groups |>
  filter(n_species > 1) |>
  mutate(shape = case_when(!several & !repeated ~ "one_species_each", !several ~ "one_species_repeated",
                           !repeated ~ "several_species", TRUE ~ "several_species_repeated"))
no_fish_row <- timed |>
  group_by(site_visit, method, time_s) |>
  filter(any(lengths(species) > 0), any(lengths(species) == 0)) |>
  summarise(no_fish_hauls = paste(haul_no[lengths(species) == 0], collapse = ","),
            fish_rows = sum(lengths(species) > 0), .groups = "drop")
groups <- groups |>
  left_join(no_fish_row, by = c("site_visit", "method", "time_s")) |>
  group_by(site_visit) |>
  mutate(groups_in_visit = n()) |>
  ungroup()
o <- Map(others_of, groups$site_visit, groups$keys)
groups$n_other_rows <- vapply(o, nrow, 1L)
with_fish <- lapply(o, \(x) x[lengths(x$species) > 0, ])
alone <- function(x, sp) any(lengths(x$species) == 1 & unlist(lapply(x$species, `[`, 1)) %in% sp)
groups$alone_elsewhere <- mapply(alone, with_fish, groups$all_species)
groups$several_elsewhere <- vapply(o, \(x) any(lengths(x$species) > 1), TRUE)

# the reading by shape, with its reason
rule_reading <- function(g) {
  if (!g$consecutive) return(c("unsure", "the haul numbers are not consecutive"))
  if (g$shape == "several_species_repeated") {
    return(c("passes", "a row holds several species and one comes again on another row, as on repeat passes"))
  }
  if (!g$same_area) return(c("unsure", "the fished length or width differs between the rows"))
  if (g$shape == "one_species_repeated") {
    if (g$run_twice) return(c("passes", "a whole run of species comes twice in the same order"))
    return(c("one_haul", "one species a row at one fishing time; a species on two rows is one count split in two"))
  }
  if (g$shape == "several_species") {
    if (g$n_rows < 3) return(c("unsure", "two rows only, and one holds several species"))
    return(c("one_haul", "no species comes twice over three or more rows at one fishing time"))
  }
  # one species each. A pair that is the visit's only group, where the visit's other rows were not entered that way
  if (g$n_rows == 2 && g$groups_in_visit == 1) {
    if (g$several_elsewhere) return(c("unsure", "two rows only, and the visit's other rows hold several species each"))
    if (g$alone_elsewhere) {
      return(c("unsure", "two rows only, and one of the species comes alone at another time in the visit"))
    }
  }
  c("one_haul", "one species a row at one fishing time, no species twice")
}
rr <- lapply(seq_len(nrow(groups)), \(i) rule_reading(groups[i, ]))
groups$rule_reading <- vapply(rr, `[`, "", 1)
groups$rule_reason <- vapply(rr, `[`, "", 2)

rows <- groups |>
  select(site_visit, shape, rule_reading, rule_reason, keys) |>
  mutate(first = vapply(keys, `[`, "", 1)) |>
  tidyr::unnest_longer(keys, values_to = "KEY")
if (!file.exists(f_list)) {
  rows |>
    transmute(KEY, site_visit, haul = if_else(rule_reading == "one_haul", first, NA_character_), reading = rule_reading,
              shape, reason = rule_reason) |>
    write_csv(f_list, na = "")
  message("Seeded ", f_list, " from the rule: read each group in the log, and edit a reading and its reason by hand")
}

# ---- the list against the candidates ---------------------------------------
listed <- read_csv(f_list, col_types = cols(.default = "c"))
if (anyDuplicated(listed$KEY)) stop(f_list, " lists a KEY twice: ", listed$KEY[duplicated(listed$KEY)][1])
said <- function(k) paste0(length(k), " (", paste(utils::head(k, 5), collapse = ", "), ")")
gone <- setdiff(listed$KEY, visits$KEY)
if (length(gone)) stop("listed KEYs that no kept visit of the export holds: ", said(gone))
unread <- setdiff(rows$KEY, listed$KEY)
if (length(unread)) stop("rows of a candidate group that ", f_list, " does not list: ", said(unread))
extra <- setdiff(listed$KEY, rows$KEY)
if (length(extra)) stop("listed KEYs in no candidate group: ", said(extra))
j <- rows |> inner_join(listed, by = "KEY", suffix = c("", "_list"))
if (!all(j$reading %in% c("one_haul", "passes", "unsure"))) {
  stop(f_list, " has a reading outside one_haul, passes, unsure")
}
off <- j$KEY[j$shape != j$shape_list | j$site_visit != j$site_visit_list | is.na(j$reason) |
               !mapply(identical, j$haul, ifelse(j$reading == "one_haul", j$first, NA_character_))]
if (length(off)) stop("listed rows whose visit, shape or haul is not their group's, or with no reason: ", said(off))
one <- j |>
  group_by(first) |>
  summarise(n = n_distinct(reading, reason), reading = first(reading), reason = first(reason))
if (any(one$n > 1)) stop("a group with two readings or reasons: ", said(one$first[one$n > 1]))
groups$first <- vapply(groups$keys, `[`, "", 1)
groups <- groups |>
  left_join(one |> select(first, reading, reason), by = "first") |>
  mutate(departs = reading != rule_reading, extra_s = (n_rows - 1) * time_s)

# ---- log -------------------------------------------------------------------
out <- .knw_free_path(file.path("scripts/logs/fdis",
                                paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_fdis_split_hauls.csv")))
groups |>
  arrange(shape, site_visit, method, time_s) |>
  select(site_visit, agency, year, method, time_s, hauls, n_rows, shape, counted_on_rows, measured_on_rows, lengths_m,
         widths_m, measured_on_first, no_fish_hauls, groups_in_visit, n_other_rows, alone_elsewhere,
         several_elsewhere, extra_s,
         rule_reading, reading, departs, reason) |>
  write_csv(out, na = "")
counts_of <- function(x) {
  # the subset before the sum it is of: summarise() would read a summed extra_s
  summarise(x, groups = n(), visits = n_distinct(site_visit), rows = sum(n_rows),
            extra_s_same_area = sum(extra_s[same_area]), extra_s = sum(extra_s), .groups = "drop")
}
each <- groups |> filter(shape == "one_species_each")
every_row_fish <- each |> filter(is.na(no_fish_hauls))
lines <- c(
  "Rows of kept FDIS visits that share a method and a fishing time, with fish on each and two or more species (#499)",
  paste("extra_s: the seconds counted more than once if the group is one haul;",
        "extra_s_same_area: where length and width agree"),
  "", capture.output(print(as.data.frame(counts_of(group_by(groups, shape))), row.names = FALSE)),
  "", "By reading:",
  capture.output(print(as.data.frame(counts_of(group_by(groups, reading, shape))), row.names = FALSE)),
  "",
  sprintf("one_species_each with fish on every row at that time (#499's count): %d groups, %d visits, %d rows, %.0f s",
              nrow(every_row_fish), n_distinct(every_row_fish$site_visit), sum(every_row_fish$n_rows),
              sum(every_row_fish$extra_s)),
  sprintf("  the rest have a no-fish row at the same time: %s",
          paste(unique(each$site_visit[!is.na(each$no_fish_hauls)]), collapse = ", ")),
  sprintf("groups holding the same species on every row, not listed: %d", n_same_species),
  sprintf(paste("visits with a no-fish row at the same time as a row with fish, left as recorded: %d",
                "(%d where one row holds fish)"),
          n_distinct(no_fish_row$site_visit),
          n_distinct(no_fish_row$site_visit[no_fish_row$fish_rows == 1])),
  strwrap(paste(sort(unique(no_fish_row$site_visit), method = "radix"), collapse = ", "), 118, indent = 2, exdent = 2),
  sprintf("one_haul groups whose measured fish, of two or more species, all sit on the first row: %d",
          sum(groups$reading == "one_haul" & groups$measured_on_first)),
  "", "Read otherwise than by shape:",
  sprintf("  %s (%s): %s, %s", groups$site_visit, groups$counted_on_rows, groups$reading, groups$reason)[groups$departs]
)
writeLines(lines, sub("\\.csv$", ".txt", out))
cat(lines, sep = "\n")
message("Wrote ", out, " and its .txt")
