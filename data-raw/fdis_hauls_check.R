# data-raw/fdis_hauls_check.R
# ---------------------------------------------------------------------------
# The corrected site table (#499, #277) against the published build: what moved, that nothing else did, and what a
# retune on it would read differently. It scores nothing.
#
# WHY: 0230 joins the hauls typed in once per species (data/fdis_split_hauls.csv) and data/fdis_species_codes.csv lets
# an unidentified fish block more species. Both reach sites.rds only at the next evidence build, so the corrected build
# is made beside the published one, on its placement (PLACE=KEEP), and held to it here:
#   - the same visits; every column identical but n_pass, fishing_time_s, area_m2 and blocks_absence_of; the first three
#     on visits with a haul in the list alone, and blocks_absence_of only where a visit caught a code whose list changed
#   - the effort removed, added up again from the list and visits.csv alone, without the load's code
#   - the site table 0240 wrote from it: that build's effort and blocks, every other column as published
#   - fish.rds and catch.rds byte for byte, and the tracked tables 0240 writes unchanged in git
#   - what the tuning reads: visits changed on link's segments, those on the stream branch within the fished-area limits
#     before and after, and per species the ones in its range with no block, with fish or not
#
# INPUT:  data/fdis/build and data/fdis/derived, the published build (0336 PULL=TRUE), its md5s held to the grade
#         record's;
#         BUILD_DIR (data/fdis/build_hauls) and SITES_DIR (data/fdis/derived_hauls), the corrected one, from
#           PLACE=KEEP BUILD_DIR=data/fdis/build_hauls Rscript scripts/0230-fdis-load.R
#           BUILD_DIR=data/fdis/build_hauls SITES_DIR=data/fdis/derived_hauls Rscript scripts/0240-fdis-evidence.R
#         data/fdis_split_hauls.csv, data/fdis_species_codes.csv, data/fdis/2020-11-16/visits.csv
# OUTPUT: scripts/logs/fdis/<yyyymmdd>_fdis_hauls_check[-<n>].csv (step, n, note): counts, md5s, R version, the commit
# RUN:    Rscript data-raw/fdis_hauls_check.R   (repo root; about 15 s, no database; stops at the first thing that moved
#         and should not have, writing nothing)
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr)
  library(readr)
})
pkgload::load_all(quiet = TRUE)

build_was <- "data/fdis/build"
derived_was <- "data/fdis/derived"
build_now <- Sys.getenv("BUILD_DIR", "data/fdis/build_hauls")
derived_now <- Sys.getenv("SITES_DIR", "data/fdis/derived_hauls")
md5 <- function(f) unname(tools::md5sum(f))
settings <- read_csv("inst/method/settings.csv", col_types = cols(.default = "c"))
log <- list()
add <- function(step, n, note = "") log[[length(log) + 1]] <<- data.frame(step = step, n = n, note = note)

# ---- the published build is the one the grades name --------------------------
record <- knw_grade_record_read("data/tune/CH_rear_grades_record.csv")
led <- read_csv(record$evidence_ledger, col_types = cols(.default = "c"))
for (f in c("sites", "fish", "catch")) {
  if (!identical(led$note[led$step == paste0("md5_", f)], md5(file.path(build_was, paste0(f, ".rds"))))) {
    stop(build_was, "/", f, ".rds is not the published build's (", record$evidence_ledger, ")")
  }
}
was <- readRDS(file.path(build_was, "sites.rds"))
now <- readRDS(file.path(build_now, "sites.rds"))
for (f in c("fish.rds", "catch.rds")) {
  if (md5(file.path(build_was, f)) != md5(file.path(build_now, f))) stop(f, " moved")
}

# ---- what moved, and only where it may ---------------------------------------
if (!identical(names(was), names(now)) || !identical(was$site_visit, now$site_visit)) {
  stop("the visits or columns moved")
}
effort <- c("n_pass", "fishing_time_s", "area_m2")
moved_cols <- names(was)[!mapply(identical, was, now)]
if (!setequal(moved_cols, c(effort, "blocks_absence_of"))) stop("columns moved: ", paste(moved_cols, collapse = ", "))
differs <- function(a, b) !((is.na(a) & is.na(b)) | (!is.na(a) & !is.na(b) & a == b))
moved <- lapply(setNames(nm = moved_cols), \(cc) differs(was[[cc]], now[[cc]]))
hauls <- read_csv("data/fdis_split_hauls.csv", col_types = cols(.default = "c"))
joined <- hauls[!is.na(hauls$haul), ]
if (!setequal(was$site_visit[moved$n_pass], joined$site_visit)) stop("n_pass moved on other visits than the list's")
if (any((moved$fishing_time_s | moved$area_m2) & !moved$n_pass)) stop("effort moved on a visit whose passes did not")

codes <- read_csv("data/fdis_species_codes.csv", col_types = cols(.default = "c"), na = "")
changed_codes <- c("SP", "AF", "WF", "TR", "SLV")
caught <- readRDS(file.path(build_now, "catch.rds"))
with_code <- unique(caught$site_visit[caught$species_code %in% changed_codes])
if (length(setdiff(was$site_visit[moved$blocks_absence_of], with_code))) {
  stop("blocks_absence_of moved with no changed code")
}
# and everything named before is still named
kept_blocks <- mapply(function(a, b) !length(setdiff(a, b)), strsplit(was$blocks_absence_of, ";"),
                      strsplit(now$blocks_absence_of, ";"))
if (!all(kept_blocks)) stop("a block was lost on ", sum(!kept_blocks), " visits")

# ---- the effort removed, from the list and the export alone ------------------
x <- read_csv("data/fdis/2020-11-16/visits.csv", col_types = cols(.default = "c"), locale = locale(encoding = "latin1"),
              progress = FALSE)
x <- x[match(joined$KEY[joined$KEY != joined$haul], x$KEY), ]      # every row of a haul but the one it is named by
num <- function(v, lo, hi = 9999) {
  v <- suppressWarnings(as.numeric(v))
  ifelse(v >= hi, NA, v)
}
again <- data.frame(site_visit = joined$site_visit[joined$KEY != joined$haul], rows = 1, s = num(x$FISHING_TIME),
                    m2 = num(x$FISHING_AREA_LENGTH) * num(x$FISHING_AREA_WIDTH)) |>
  group_by(site_visit) |>
  summarise(rows = sum(rows), s = sum(s, na.rm = TRUE), m2 = sum(m2, na.rm = TRUE))
i <- match(again$site_visit, was$site_visit)
gap <- function(cc) coalesce(was[[cc]][i], 0) - coalesce(now[[cc]][i], 0)
if (any(gap("n_pass") != again$rows)) stop("the passes removed are not the list's rows")
if (any(abs(gap("fishing_time_s") - again$s) > 1e-6)) stop("the time removed is not the list's")
if (any(abs(gap("area_m2") - again$m2) > 1e-6)) stop("the area removed is not the list's")

tracked <- c("data/fdis_evidence.csv", "data/fdis_summary_ch_bt.csv", "data/fdis_maturity_check.csv",
             "data/fdis_repeat_surveys.csv")
if (length(system2("git", c("status", "--porcelain", "--", tracked), stdout = TRUE))) stop("a tracked table moved")

# the site table 0240 writes from the corrected sites.rds: its effort and blocks are that build's, the rest as published
read_sites <- function(d) read_csv(file.path(d, "fdis_sites.csv"), col_types = cols(.default = "c"), progress = FALSE)
t_was <- read_sites(derived_was)
t_now <- read_sites(derived_now)
rest <- setdiff(names(t_was), moved_cols)
if (!identical(names(t_was), names(t_now)) || !identical(t_was[rest], t_now[rest])) {
  stop(derived_now, "/fdis_sites.csv differs from the published one in more than the effort and the blocks")
}
k <- match(t_now$site_visit, now$site_visit)
for (cc in effort) {
  if (any(differs(round(as.numeric(t_now[[cc]]), 6), round(now[[cc]][k], 6)))) stop(derived_now, ": ", cc, " is stale")
}
if (any(differs(coalesce(t_now$blocks_absence_of, ""), coalesce(now$blocks_absence_of[k], "")))) {
  stop(derived_now, ": blocks_absence_of is stale")
}

add("visits", nrow(now))
add("hauls_joined", length(unique(joined$haul)), "data/fdis_split_hauls.csv, reading one_haul")
add("rows_joined_away", sum(again$rows))
add("visits_n_pass_moved", sum(moved$n_pass))
add("visits_time_moved", sum(moved$fishing_time_s))
add("visits_area_moved", sum(moved$area_m2))
add("seconds_removed", sum(again$s), sprintf("of %.0f", sum(was$fishing_time_s, na.rm = TRUE)))
add("area_removed_m2", round(sum(again$m2), 1), sprintf("of %.0f", sum(was$area_m2, na.rm = TRUE)))
j <- match("151746_1_1", was$site_visit)
add("seconds_151746_1_1", now$fishing_time_s[j], sprintf("was %.0f", was$fishing_time_s[j]))
add("visits_blocks_moved", sum(moved$blocks_absence_of), paste("caught one of", paste(changed_codes, collapse = ", ")))

# ---- what a retune would read ------------------------------------------------
ct <- cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c", hydro_zone = "c")
vl <- read_csv(file.path(derived_was, "visits_link.csv"), col_types = ct, guess_max = 1e5, progress = FALSE)
vs <- read_csv(file.path(derived_was, "visits_species.csv"), progress = FALSE,
               col_types = cols(site_visit = "c", species_code = "c", .default = "?"))
for (f in c("visits_link", "visits_species")) {
  if (!grepl(md5(file.path(derived_was, paste0(f, ".csv"))), record$evidence_md5, fixed = TRUE)) {
    stop(f, ".csv is not the evidence the grades name")
  }
}
# the visits as the tables hold them, then with the corrected effort; the population is the tuning's own code
# (.tune_base(), .tune_population()), on the edge types and fished-area limits it runs with. Both areas are read from
# the builds, since the table's went through a CSV
on_link <- match(vl$site_visit, now$site_visit)
if (!identical(as.numeric(vl$n_pass), as.numeric(was$n_pass[on_link]))) {
  stop("visits_link.csv is not the published build's")
}
changed <- vl$site_visit[moved$n_pass[on_link]]
area <- as.numeric(strsplit(settings$value[settings$key == "area_range"], ";")[[1]])
edge_stream <- eval(formals(knw_tune_run)$edge_stream)
base_on <- function(build) .tune_base(mutate(vl, area_m2 = build$area_m2[on_link]), edge_stream, area)
base_was <- base_on(was)
base_now <- base_on(now)
add("changed_on_link", length(changed), sprintf("of %d visits on link's segments", nrow(vl)))
add("changed_area_on_link", sum(moved$area_m2[on_link]))
add("changed_stream", sum(base_now$site_visit %in% changed),
    sprintf("of %d stream-branch visits with a fished area of %g to %g m2", nrow(base_now), area[1], area[2]))
add("stream_visits_gained", length(setdiff(base_now$site_visit, base_was$site_visit)), "by a corrected area")
add("stream_visits_lost", length(setdiff(base_was$site_visit, base_now$site_visit)), "by a corrected area")
for (sp in sort(knw_species())) {
  d <- .tune_population(base_now, vs, sp, "rear")$d
  hit <- d[d$site_visit %in% changed, ]
  add(paste0("changed_rearing_", sp), nrow(hit),
      sprintf("of %d visits the tuning scores; the species caught on %d of them", nrow(d), sum(hit$U)))
}

# ---- record ------------------------------------------------------------------
for (d in c(build_was, build_now)) {
  for (f in c("sites.rds", "fish.rds", "catch.rds", "passes.rds", "pass_catch.rds", "catch_age.rds",
              "pass_catch_age.rds")) {
    add(paste0("md5_", basename(d), "/", f), NA, md5(file.path(d, f)))
  }
}
add("md5_derived/fdis_sites.csv", NA, md5(file.path(derived_was, "fdis_sites.csv")))
add(paste0("md5_", basename(derived_now), "/fdis_sites.csv"), NA, md5(file.path(derived_now, "fdis_sites.csv")))
for (f in c("data/fdis_split_hauls.csv", "data/fdis_species_codes.csv")) add(paste0("md5_", f), NA, md5(f))
add("R", NA, R.version.string)
dirty <- system2("git", c("status", "--porcelain", "--", "R", "scripts/*.R", "data-raw", "data"), stdout = TRUE)
add("commit", NA, paste0(system2("git", c("rev-parse", "HEAD"), stdout = TRUE),
                         if (length(dirty)) " with uncommitted changes"))
add("command", NA, "PLACE=KEEP BUILD_DIR=data/fdis/build_hauls Rscript scripts/0230-fdis-load.R")
add("command", NA,
    "BUILD_DIR=data/fdis/build_hauls SITES_DIR=data/fdis/derived_hauls Rscript scripts/0240-fdis-evidence.R")
log <- bind_rows(log)
out <- .knw_free_path(file.path("scripts/logs/fdis", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"),
                                                            "_fdis_hauls_check.csv")))
write_csv(log, out, na = "")
print(log, right = FALSE, row.names = FALSE)
message("Wrote ", out)
