# data-raw/workbook_bcfishobs_class.R
# ---------------------------------------------------------------------------
# The Fish Data Submission workbooks as a second source beside bcfishobs (#333): each workbook site x species, on the
# site's date, classed against the bcfishobs records of its own EcoCat report by knw_bcfishobs_match_workbook():
#   in_export         a matched record's FDIS collection is in the export, which already carries its electrofishing
#                     catch;
#   bcfishobs_only    matched, no matched record's collection in the export: the workbook adds its count;
#   not_in_bcfishobs  no record matches: a new observation, on the bcfishobs table read;
#   unmatchable       no Step 1 site, no date, no placeable UTM, or a label the codes table does not read and
#                     bcfishobs does not use as a code.
# The match is the same species, the same day and within 100 m (the owner, #345, 2026-12-06), chosen from the
# sensitivity table this logs (0 and 1 day, 50, 100 and 250 m, exact species and char pooled).
#
# Logs the classes by year, species and method (a unit counted under each of its methods: not additive), the
# non-electrofishing catch at in_export units (which the export lacks), the classes against 0250's FDIS judgement
# (`in_fdis`), and the bcfishobs table's identity (its record count and newest real date). Writes the row-level table
# data/fiss_bcfishobs_class.csv: one row per unit and matched record, with the site's electrofishing effort read by
# knw_fiss_visits() for units fished that way, the unit's estimated totals (n_estimated, #391: withheld from
# n_caught by scripts/0250) and its fish seen and not caught (n_seen, #403: the largest over its methods), joined here
# on the unit key.
#
# Stops unless: the fish caught over the four classes equal those of data/fiss_site_species.csv, and the units
# number its distinct site x species (no unit lost; the unit key is the function's own, so this cannot catch a wrong
# key), and no unit and record pair appears twice in the table; every in_export unit has a matched record whose
# collection is in the export, and no record counted in the export has another collection (both hold by the function's
# construction and guard only the table as written); and at least `agree_min` of the units 0250 judged an FDIS survey
# (`in_fdis`) are in_export, a band set before the first run (2026-12-06), the one check on the classes that the
# function does not itself decide.
#
# INPUT:  data/fiss_site_species.csv (scripts/0250); data/<wsg>/fiss_step2_fishcoll_<wsg>.csv (scripts/0220);
#         data/fdis/build/sites.rds, held to the published run's evidence ledger (the one
#         data/tune/CH_rear_grades_record.csv names); data/fdis_repeat_surveys.csv; the database (PG* or PGSERVICE):
#         TABLE (default bcfishobs.observations), the bcfishobs table read: the database's snapshot, or a fresh load
#         into bcfishobs_<yyyymmdd>.observations (#384), whose classes are a table of their own (the owner, #394's
#         decision 5), never the default file.
# OUTPUT: data/fiss_bcfishobs_class.csv (TABLE the default) or data/fiss_bcfishobs_class_<yyyymmdd>.csv (TABLE
#         bcfishobs_<yyyymmdd>.observations; any other TABLE is refused)
#         scripts/logs/fdis/<yyyymmdd>_workbook_bcfishobs_class[-bcfishobs_<yyyymmdd>][-<n>].txt
# RUN:    Rscript data-raw/workbook_bcfishobs_class.R   (from the repo root)
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr)
  library(readr)
})
pkgload::load_all(quiet = TRUE)
options(warn = 1, width = 200)
if (!nzchar(Sys.getenv("PGCONNECT_TIMEOUT"))) Sys.setenv(PGCONNECT_TIMEOUT = "30")

distance_m <- 100   # the match: same species, same day, within 100 m (the owner, #345)
days <- 0
agree_min <- 0.8    # share of 0250's in_fdis units that must be in_export, set before the first run
char <- c("BT", "DV", "BTxDV", "DVxBT", "CHAR")   # pooled in the sensitivity table only
table_read <- Sys.getenv("TABLE", "bcfishobs.observations")
f_units <- "data/fiss_site_species.csv"
f_sites <- "data/fdis/build/sites.rds"
# the output is named from the table read, so a reading of another load never overwrites the snapshot's (#384)
load_date <- regmatches(table_read, regexec("^bcfishobs_([0-9]{8})\\.observations$", table_read))[[1]][2]
if (identical(table_read, "bcfishobs.observations")) {
  f_out <- "data/fiss_bcfishobs_class.csv"
  log_tag <- ""
} else if (!is.na(load_date)) {
  f_out <- sprintf("data/fiss_bcfishobs_class_%s.csv", load_date)
  log_tag <- paste0("-bcfishobs_", load_date)
} else {
  stop("TABLE is bcfishobs.observations or bcfishobs_<yyyymmdd>.observations, not ", table_read, call. = FALSE)
}
# named on the clock the log stamps inside it, UTC
log_name <- paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_workbook_bcfishobs_class", log_tag, ".txt")
path_log <- .knw_free_path(file.path("scripts/logs/fdis", log_name))
log_lines <- character()
say <- function(...) {
  x <- sprintf(...)
  message(x)
  log_lines <<- c(log_lines, x)
}
block <- function(title, d) {
  x <- c("", paste("##", title), utils::capture.output(print(as.data.frame(d), row.names = FALSE)))
  message(paste(x, collapse = "\n"))
  log_lines <<- c(log_lines, x)
}

# ---- inputs -----------------------------------------------------------------------------
rec <- utils::read.csv("data/tune/CH_rear_grades_record.csv", colClasses = "character")
led <- utils::read.csv(rec$evidence_ledger[1], colClasses = "character")
md5_sites <- unname(tools::md5sum(f_sites))
if (!identical(led$note[led$step == "md5_sites"], md5_sites)) {
  stop(f_sites, " (", md5_sites, ") is not the published build's (", rec$evidence_ledger[1], "): restore it with ",
       "PULL=TRUE scripts/0336-archive.R", call. = FALSE)
}
units <- read_csv(f_units, show_col_types = FALSE,
                  col_types = cols(site_key = "c", report_id = "c", species_code = "c", species = "c", method = "c",
                                   date = "D", date_in = "D", date_out = "D"))
repeats <- read_csv("data/fdis_repeat_surveys.csv", show_col_types = FALSE, col_types = cols(.default = "c"))
coll_of <- function(site_visit) as.integer(sub("_.*$", "", site_visit))
export_coll <- sort(unique(c(coll_of(readRDS(f_sites)$site_visit), coll_of(repeats$site_visit))))
# the commit the log names holds the code that ran only when the tree is clean: say so when it is not
# git's answers, stopping on a failure: a failed status would otherwise read as a clean tree
git_out <- function(args) {
  out <- suppressWarnings(system2("git", args, stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(args, collapse = " "), " failed", call. = FALSE)
  out
}
# the code and tracked tables it reads, untracked files counted: load_all() sources a new file under R/ as readily as a
# tracked one (data/'s ignored caches do not show)
dirty <- length(git_out(c("status", "--porcelain", "--untracked-files=all", "--", "R", "data",
                          "data-raw/workbook_bcfishobs_class.R"))) > 0
say("Workbook records against bcfishobs (#333), %s; knowledge %s%s", format(Sys.time(), "%Y-%m-%d %H:%M UTC", tz = "UTC"),
    substr(git_out(c("rev-parse", "HEAD")), 1, 8),
    if (dirty) " with uncommitted changes to the code or tables it reads" else "")
say("Inputs: %s (%d rows, md5 %s); the export's collections from %s (md5 %s, the ledger %s) and its repeat copies: %d",
    f_units, nrow(units), substr(unname(tools::md5sum(f_units)), 1, 8), f_sites, substr(md5_sites, 1, 8),
    rec$evidence_ledger[1], length(export_coll))

unreachable <- function(e) stop("database unreachable (PG* or PGSERVICE): ", conditionMessage(e), call. = FALSE)
conn <- tryCatch(DBI::dbConnect(RPostgres::Postgres()), error = unreachable)
tbl <- knowledge:::.knw_bcfishobs_table(conn, table_read)
snap <- DBI::dbGetQuery(conn, paste0("SELECT count(*)::integer AS n, max(observation_date) FILTER ",
                                     "(WHERE observation_date <= current_date) AS newest, current_database() AS db ",
                                     "FROM ", tbl))
say("bcfishobs: %s in database %s, %s records, newest real observation_date %s", table_read, snap$db,
    format(snap$n, big.mark = ","), format(snap$newest))
if (!identical(table_read, "bcfishobs.observations")) {
  # a fresh load against the database's snapshot, by key (#384)
  snap0 <- knowledge:::.knw_bcfishobs_table(conn, "bcfishobs.observations")
  keys <- DBI::dbGetQuery(conn, paste0(
    "SELECT (SELECT count(*) FROM ", tbl, " n WHERE NOT EXISTS (SELECT 1 FROM ", snap0,
    " o WHERE o.observation_key = n.observation_key))::integer AS added, (SELECT count(*) FROM ", snap0,
    " o WHERE NOT EXISTS (SELECT 1 FROM ", tbl, " n WHERE n.observation_key = o.observation_key))::integer AS dropped"))
  say("Against bcfishobs.observations by observation_key: %s records added, %s dropped",
      format(keys$added, big.mark = ","), format(keys$dropped, big.mark = ","))
}
res <- knw_bcfishobs_match_workbook(conn, units, export_coll, distance_m = distance_m, days = days, table = table_read)
# the sensitivity table reads the same records once, through the same core
reports <- unique(stats::na.omit(units$report_id))
sql <- paste0("
  SELECT observation_key, fish_observation_point_id, species_code, observation_date, source,
         utm_zone, utm_easting, utm_northing, substring(acat_report_url from 'reportId=([0-9]+)') AS report_id
  FROM ", tbl, " WHERE substring(acat_report_url from 'reportId=([0-9]+)') = ANY($1::text[])")
obs <- DBI::dbGetQuery(conn, sql, params = list(paste0("{", paste(reports, collapse = ","), "}")))
codes <- DBI::dbGetQuery(conn, paste0("SELECT DISTINCT species_code FROM ", tbl))$species_code
DBI::dbDisconnect(conn)
say("Records of the workbooks' %d EcoCat reports: %s (%d reports carry any)", length(reports),
    format(nrow(obs), big.mark = ","), n_distinct(obs$report_id))
stopifnot("the core read again differs from the exported function's" =
            identical(knowledge:::.knw_workbook_class(units, obs, export_coll, codes, distance_m, days), res))

cl <- res$classes
if (anyDuplicated(cl[c("site_key", "species_code", "observation_key")]))
  stop("a unit and record pair appears twice in the class table", call. = FALSE)
un <- cl |>
  distinct(site_key, species_code, .keep_all = TRUE) |>
  select(site_key, species_code, report_id, wsg, date, methods, n_caught, in_fdis, class, reason)
cls <- c("in_export", "bcfishobs_only", "not_in_bcfishobs", "unmatchable")

# ---- the stops ---------------------------------------------------------------------------
n_units_in <- nrow(distinct(units |> mutate(k = coalesce(species_code, species)), site_key, k))
if (nrow(un) != n_units_in || !isTRUE(all.equal(sum(un$n_caught, na.rm = TRUE), sum(units$n_caught, na.rm = TRUE))))
  stop("the classes do not hold every unit and fish of ", f_units, call. = FALSE)
if (!all(cl$fshclctn_id[cl$record_in_export %in% TRUE] %in% export_coll))
  stop("a record counted in the export has a collection the export lacks", call. = FALSE)
ie <- cl |>
  filter(class == "in_export") |>
  group_by(site_key, species_code) |>
  summarise(ok = any(record_in_export), .groups = "drop")
if (!all(ie$ok)) stop("an in_export unit has no matched record in the export", call. = FALSE)
agree <- mean(un$class[un$in_fdis] == "in_export")
say("0250's in_fdis units that are in_export: %.3f (band: at least %.2f)", agree, agree_min)
if (agree < agree_min) stop("in_fdis and in_export agree on ", round(agree, 3), ", under ", agree_min, call. = FALSE)

# ---- the classes ---------------------------------------------------------------------------
tot <- res$summary |> mutate(share = round(units / sum(units), 3))
block(sprintf("Units (site x species) and fish caught by class: same species, same day, within %g m", distance_m), tot)
matchable <- sum(un$class != "unmatchable")
say("Of the %d matchable units, %d (%.1f %%) match no record on %s (%s records, newest %s).", matchable,
    sum(un$class == "not_in_bcfishobs"), 100 * mean(un$class[un$class != "unmatchable"] == "not_in_bcfishobs"),
    table_read, format(snap$n, big.mark = ","), format(snap$newest))
block("Unmatchable units by reason", un |> filter(class == "unmatchable") |> count(reason, name = "units"))
wide <- function(d, by) {
  d |>
    count(across(all_of(by)), class) |>
    tidyr::pivot_wider(names_from = class, values_from = n, values_fill = 0) |>
    select(all_of(by), any_of(cls)) |>
    mutate(units = rowSums(across(any_of(cls))))
}
block("By year (the site's date)", wide(un |> mutate(year = format(date, "%Y")), "year"))
block("By species (a code, or the label where the codes table reads none)",
      arrange(wide(un, "species_code"), desc(units)))
by_method <- un |> tidyr::separate_rows(methods, sep = "; ") |> rename(method = methods)
block("By method: a unit counted under each of its methods, so the rows are not additive", wide(by_method, "method") |>
        arrange(desc(units)))
non_ef <- units |>
  mutate(species_code = coalesce(species_code, species)) |>
  semi_join(filter(un, class == "in_export"), by = c("site_key", "species_code")) |>
  filter(!coalesce(method, "") %in% "electrofishing")
say(paste("At in_export units, rows of another method than electrofishing (catch the electrofishing export lacks):",
          "%d rows, %s fish"),
    nrow(non_ef), format(sum(non_ef$n_caught, na.rm = TRUE), big.mark = ","))
block("The classes against 0250's FDIS judgement (in_fdis: the site is an FDIS survey, for its electrofishing rows)",
      wide(un, "in_fdis"))
say("In the export by 0250's judgement but matching no bcfishobs record: %d units",
    sum(un$in_fdis & un$class == "not_in_bcfishobs"))
# why (#384): whether the table holds any record of the unit's report on its day within the match distance, under
# another species (the site is there, not this species: absent from the layer or coded otherwise), or none at all (the
# report's records for that site and day are not in the table)
fd_un <- un |>
  filter(in_fdis, class == "not_in_bcfishobs") |>
  left_join(distinct(units, site_key, utm_zone, utm_easting, utm_northing), by = "site_key")
ob_day <- obs |> mutate(observation_date = as.Date(observation_date), report_id = as.character(report_id))
fd_un$other_species <- vapply(seq_len(nrow(fd_un)), function(i) {
  o <- ob_day[ob_day$report_id %in% fd_un$report_id[i] & ob_day$utm_zone %in% fd_un$utm_zone[i] &
                ob_day$observation_date %in% fd_un$date[i], ]
  d <- sqrt((o$utm_easting - fd_un$utm_easting[i])^2 + (o$utm_northing - fd_un$utm_northing[i])^2)
  sp <- sort(unique(o$species_code[!is.na(d) & d <= distance_m]), method = "radix")
  if (length(sp)) paste(sp, collapse = "; ") else NA_character_
}, character(1))
block("Those units by whether the table holds a record of their report there on their day under another species",
      fd_un |> mutate(reading = if_else(is.na(other_species), "no record of the report there that day",
                                        "records of other species there that day, none of this one")) |>
        count(reading, name = "units"))
block("Those with records of other species there: the unit's species against theirs, most frequent first",
      fd_un |>
        filter(!is.na(other_species)) |>
        count(species_code, records = other_species, sort = TRUE) |>
        head(25))

# ---- the sensitivity table ---------------------------------------------------------------
sens <- expand.grid(days = c(0, 1), distance_m = c(50, 100, 250), pool_char = c(FALSE, TRUE))
pool <- function(d, col) {
  d[[col]] <- ifelse(d[[col]] %in% char, "CHAR", d[[col]])
  d
}
counts <- lapply(seq_len(nrow(sens)), function(i) {
  u <- units
  o <- obs
  cd <- codes
  if (sens$pool_char[i]) {
    u <- pool(u, "species_code")
    o <- pool(o, "species_code")
    cd <- unique(c(cd, "CHAR"))
  }
  s <- knowledge:::.knw_workbook_class(u, o, export_coll, cd, sens$distance_m[i], sens$days[i])$summary
  setNames(s$units, s$class)
})
sens <- cbind(sens, do.call(rbind, counts))
block("Sensitivity: units by class under each tolerance (the default: 0 days, 100 m, exact species)", sens)

# ---- the table ------------------------------------------------------------------------------
probe <- units |>
  filter(method %in% "electrofishing") |>
  distinct(site_key) |>
  transmute(site_visit = site_key, species_code = "XX", n_caught = 1, watershed_group_code = NA, blue_line_key = NA,
            downstream_route_measure = NA, month = NA, year = NA, method = "electrofishing")
s2_files <- sort(list.files("data", "^fiss_step2_fishcoll_.*\\.csv$", recursive = TRUE, full.names = TRUE))
s2 <- bind_rows(lapply(s2_files, read_csv, show_col_types = FALSE, col_types = cols(.default = "c")))
eff <- knw_fiss_visits(probe, s2) |>
  transmute(site_key = site_visit, ef_seconds = fishing_time_s, ef_area_m2 = area_m2,
            ef_fished_length_m = fished_length_m)
# a unit's estimated totals (#391), on the unit key the matcher builds: the code, else the label
est <- units |>
  mutate(species_code = coalesce(species_code, species)) |>
  group_by(site_key, species_code) |>
  summarise(n_estimated = if (all(is.na(n_estimated))) NA_real_ else sum(n_estimated, na.rm = TRUE), .groups = "drop")
# a unit's fish seen and not caught (#403), on the same key: the largest over its methods, not their sum, since one fish
# can be recorded under two (51767:8's electrofishing row and its fish seen from above the water)
seen_u <- units |>
  mutate(species_code = coalesce(species_code, species)) |>
  group_by(site_key, species_code) |>
  summarise(n_seen = if (all(is.na(n_seen))) NA_real_ else max(n_seen, na.rm = TRUE), .groups = "drop")
out <- cl |>
  left_join(est, by = c("site_key", "species_code")) |>
  left_join(seen_u, by = c("site_key", "species_code")) |>
  relocate(n_estimated, n_seen, .after = n_caught) |>
  left_join(eff, by = "site_key") |>
  mutate(across(c(ef_seconds, ef_area_m2, ef_fished_length_m),
                ~ if_else(grepl("(^|; )electrofishing(;|$)", methods), .x, NA_real_)),
         distance_m = round(distance_m, 1))
stopifnot(nrow(out) == nrow(cl),
          "the class table's estimated totals differ from those of data/fiss_site_species.csv" =
            isTRUE(all.equal(sum(distinct(out, site_key, species_code, n_estimated)$n_estimated, na.rm = TRUE),
                             sum(units$n_estimated, na.rm = TRUE))),
          # every unit with fish seen is classed, and each carries the most its methods recorded, taken here on a path
          # of its own: the units' rows split by unit key
          "the class table's seen fish differ from those of data/fiss_site_species.csv" =
            isTRUE(all.equal(sum(distinct(out, site_key, species_code, n_seen)$n_seen, na.rm = TRUE),
                             sum(vapply(split(units$n_seen, paste(units$site_key,
                                                                  coalesce(units$species_code, units$species))),
                                        function(v) if (all(is.na(v))) 0 else max(v, na.rm = TRUE), numeric(1))))))
say("Units fished by electrofishing with an effort read (knw_fiss_visits()): %d of %d",
    n_distinct(paste(out$site_key, out$species_code)[!is.na(out$ef_seconds) | !is.na(out$ef_area_m2)]),
    n_distinct(paste(out$site_key, out$species_code)[grepl("(^|; )electrofishing(;|$)", out$methods)]))
write_csv(out, f_out, na = "")
say("Wrote %s: %d rows (one per unit and matched record), %d units.", f_out, nrow(out), nrow(un))

dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
writeLines(log_lines, path_log)
message("wrote ", path_log)
