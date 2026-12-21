# data-raw/vignette_planning.R
# ---------------------------------------------------------------------------
# The counts the planning-method article (#1) quotes: what became of every row transcribed from the past reports'
# priority tables, how each placed point was placed, and how far a matched crossing sits from the position its report
# printed. Counts only: the report text's terms are open (#361, inst/NOTICE.md), so nothing here names a crossing, a
# stream or a position, the worked case included.
#
# WHY / DESIGN NOTES:
#   - THE CODE'S OWN DEFINITIONS. parse_utm(), rank_priority() and is_crossing_domain() are taken from
#     scripts/0162-priority-spatialize.R's text, and the "habitat-inventory" skip from 0161's recon_row(), so a count
#     here is what that code does, not a copy of it.
#   - TWO SOURCES, NO DATABASE. data/priority_farmed_all.csv (0161) and data/rag_priorities.gpkg (0162, both layers).
#     The placed layer carries no row number, so a row's fate is counted from the table and a point's route from the
#     layer; where the two must meet (a printed zone the code ignores), a row is joined to the layer by its report and
#     printed position. data/corpus_tags.csv is not read: 0154 rewrites it after every store update.
#   - A ROW'S GROUP is its matched crossing's, else the group its report was read under (0161's watershed_group_code).
#   - THE MATCH CHECK compares a matched crossing with the position its row printed, where 0162 reads that position.
#     A position printed northing first (its first number over 1,000,000) is left out and counted, since 0162 reads it
#     as an easting.
#   - A PRINTED POSITION is a row whose position field holds a number of four or more digits (a UTM easting or
#     northing; a position in degrees and minutes has none, and is counted apart).
#
# INPUT:  data/priority_farmed_all.csv, data/rag_priorities.gpkg, scripts/0162-priority-spatialize.R
# OUTPUT: inst/vignette-data/planning_method.rds
# RUN:    Rscript data-raw/vignette_planning.R   (from the repo root)
# ---------------------------------------------------------------------------
suppressMessages({library(dplyr); library(stringr)})   # 0162's functions call stringr unqualified
options(warn = 1)
sf::sf_use_s2(FALSE)

f_rows <- "data/priority_farmed_all.csv"
f_gpkg <- "data/rag_priorities.gpkg"
f_code <- "scripts/0162-priority-spatialize.R"
f_out <- "inst/vignette-data/planning_method.rds"
worked_report <- "50797"   # the report the article's worked case follows, cited as hooft2015Fishpassage
near_km <- 1               # a matched crossing this close to its row's printed position agrees with it

git <- function(...) {
  out <- suppressWarnings(system2("git", c(...), stdout = TRUE, stderr = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(c(...), collapse = " "), " failed: ", out[1])
  out
}
dirty <- git("status", "--porcelain", "--", "data-raw/vignette_planning.R", f_rows, f_gpkg, f_code)
if (length(dirty)) stop("commit these first, so the bundle's commit is the code and data it ran: ",
                        paste(dirty, collapse = "; "))

# ---- 0162's own functions, from its text ----
code_env <- new.env()
code_env$num <- function(x) suppressWarnings(as.numeric(x))
want <- c("parse_utm", "rank_priority", "is_crossing_domain", "%||%")
for (e in as.list(parse(f_code))) {
  if (is.call(e) && identical(e[[1]], as.name("<-")) && as.character(e[[2]]) %in% want) eval(e, code_env)
}
if (!all(want %in% ls(code_env, all.names = TRUE))) stop("not found in ", f_code, ": ",
                                                         paste(setdiff(want, ls(code_env)), collapse = ", "))
parse_utm <- code_env$parse_utm
rank_priority <- code_env$rank_priority
is_crossing_domain <- code_env$is_crossing_domain

# ---- the rows ----
d <- utils::read.csv(f_rows, colClasses = "character", na.strings = "NA")
d[is.na(d)] <- ""
d$tried <- !grepl("habitat-inventory", d$table_source, ignore.case = TRUE)   # 0161's recon_row() skip
d$matched <- d$reconcile_method != "unmatched"
d$crossing_table <- is_crossing_domain(d$table_source)
d$rank <- rank_priority(d$priority)
d$candidate <- !is.na(d$rank) & d$rank <= 2 & d$crossing_table
if (any(d$matched & !d$tried)) stop("a habitat-inventory row is matched: 0161's skip has moved")

readings <- distinct(d, report_id, code)
reread <- count(readings, report_id) |> filter(n > 1)

outcome <- case_when(d$matched ~ d$reconcile_method, !d$tried ~ "not-tried",
                     d$crossing_table ~ "unmatched-crossing-table", TRUE ~ "unmatched-other-table")
outcomes <- tibble(outcome = outcome) |> count(outcome, name = "rows") |>
  mutate(rows = as.integer(rows))

# ---- printed positions, read as 0162 reads them ----
u <- t(vapply(d$coords, parse_utm, numeric(3), USE.NAMES = FALSE))
read <- !is.na(u[, 1]) & !is.na(u[, 2])
utm_shaped <- grepl("[0-9]{4,}", d$coords)
if (any(read & !utm_shaped)) stop("a position was read from a field with no four-digit number")
zone_printed <- grepl("UTM\\s*[0-9]{1,2}\\.", d$coords) |
  !is.na(stringr::str_match(d$coords, "\\b(\\d{5,7})\\s+(\\d{6,7})\\b(?:\\s*(\\d{1,2}))?")[, 4])
other_zone <- read & !zone_printed &
  grepl("zone\\s*(9|11)\\b|\\bz\\s*(9|11)\\b|\\b(9|11)\\s*u\\b", d$coords, ignore.case = TRUE)
degrees <- !utm_shaped & grepl("°|\\bdeg|\\blat", d$coords, ignore.case = TRUE)
if (any(u[read, 3] != 10 & !zone_printed[read])) stop("a position with no printed zone was read as other than zone 10")

# ---- the placed layers ----
sites <- sf::st_read(f_gpkg, "rag_sites_all", quiet = TRUE)
stand <- sf::st_read(f_gpkg, "rag_priorities", quiet = TRUE)
routes <- c("pscis", "report-utm", "stream-snap", "stream-snap-parent")
if (!all(c(sites$coord_source, stand$coord_source) %in% routes)) stop("a placement route the article does not name")
xy_key <- function(g) { xy <- sf::st_coordinates(g); paste(xy[, 1], xy[, 2]) }
placed <- tibble(route = routes) |>
  mutate(sites = vapply(route, function(r) sum(sites$coord_source == r), integer(1), USE.NAMES = FALSE),
         standouts = vapply(route, function(r) sum(stand$coord_source == r), integer(1), USE.NAMES = FALSE),
         standout_crossings = vapply(route, function(r) {
           id <- stand$pscis_stream_crossing_id[stand$coord_source == r]
           as.integer(n_distinct(id[!is.na(id) & id != ""]))
         }, integer(1), USE.NAMES = FALSE),
         standout_points = vapply(route, function(r) as.integer(n_distinct(xy_key(stand[stand$coord_source == r, ]))),
                                  integer(1), USE.NAMES = FALSE))
# a placed row matched to a crossing is placed on it, and only such a row is
if (placed$sites[placed$route == "pscis"] != sum(d$matched)) stop("matched rows and crossing-placed points differ")
other_zone_key <- paste(d$report_id, d$coords)[other_zone & !d$matched]

# a crossing flagged by more than one report
multi <- sf::st_drop_geometry(stand) |> filter(coord_source == "pscis") |>
  distinct(pscis_stream_crossing_id, report_id) |> count(pscis_stream_crossing_id) |> filter(n > 1)

# ---- the match check ----
cmp <- d$matched & read
north_first <- cmp & u[, 1] > 1e6
ok <- which(cmp & !north_first)
crossing <- sf::st_as_sf(data.frame(lon = as.numeric(d$pscis_lon[ok]), lat = as.numeric(d$pscis_lat[ok])),
                         coords = c("lon", "lat"), crs = 4326)
if (any(u[ok, 3] != 10)) stop("the check assumes every read position is zone 10")
cxy <- sf::st_coordinates(sf::st_transform(crossing, 32610))
km <- sqrt((cxy[, 1] - u[ok, 1])^2 + (cxy[, 2] - u[ok, 2])^2) / 1000
far <- km > near_km
far_rows <- ok[far]
st_far <- far_rows[d$candidate[far_rows]]
check <- list(
  matched_read = sum(cmp), northing_first = sum(north_first), compared = length(ok),
  near = sum(!far), near_100m = sum(km <= 0.1), far = sum(far), far_20km = sum(km > 20),
  far_by_method = tibble(method = d$reconcile_method[far_rows]) |> count(method, name = "rows") |>
    mutate(rows = as.integer(rows)),
  far_reports = n_distinct(d$report_id[far_rows]),
  compared_by_method = tibble(method = d$reconcile_method[ok]) |> count(method, name = "rows") |>
    mutate(rows = as.integer(rows)),
  standouts_compared = sum(d$candidate[ok]), standouts_not_compared = sum(d$candidate & d$matched) - sum(d$candidate[ok]),
  standouts_far = length(st_far), standouts_far_reports = n_distinct(d$report_id[st_far]),
  standouts_far_km = as.integer(round(range(km[far][d$candidate[far_rows]]))),
  worked_not_compared = sum(d$candidate & d$matched & d$report_id == worked_report & !(seq_len(nrow(d)) %in% ok))
)
if (sum(km > 0.1 & km <= 20) != 0) warning("some matched crossings lie between 0.1 and 20 km from their printed position")

# ---- groups ----
groups <- tibble(watershed_group_code = sort(unique(d$watershed_group_code))) |>
  mutate(rows = vapply(watershed_group_code, function(g) sum(d$watershed_group_code == g), integer(1), USE.NAMES = FALSE),
         standouts = vapply(watershed_group_code, function(g) sum(stand$watershed_group_code == g), integer(1), USE.NAMES = FALSE),
         habitat_inventory = vapply(watershed_group_code, function(g) sum(d$watershed_group_code == g & !d$tried), integer(1),
                                    USE.NAMES = FALSE))

# ---- the worked case ----
w <- d[d$report_id == worked_report & d$candidate, ]
worked <- list(
  key = "hooft2015Fishpassage", read_under = unique(d$code[d$report_id == worked_report]),
  rows = nrow(w), all_high = all(w$rank == 1), all_matched_by_own_number = all(w$reconcile_method == "external-ref"),
  by_group = count(w, watershed_group_code, name = "rows") |> mutate(rows = as.integer(rows)),
  standouts = sum(stand$report_id == worked_report)
)
if (length(worked$read_under) != 1) stop("the worked case's report was read under more than one group")

res <- list(
  reports = list(reports = n_distinct(d$report_id), readings = nrow(readings), reread = nrow(reread), reread_max = max(reread$n),
                 reread_rows = sum(d$report_id %in% reread$report_id), rows = nrow(d),
                 groups = n_distinct(d$watershed_group_code),
                 standout_reports = n_distinct(stand$report_id)),
  outcomes = outcomes,
  moved = sum(d$matched & d$watershed_group_code != d$code),
  positions = list(printed = sum(utm_shaped), read = sum(read), not_read = sum(utm_shaped & !read),
                   read_zone_printed = sum(read & zone_printed), read_zone_assumed = sum(read & !zone_printed),
                   read_other_zone = sum(other_zone),
                   read_other_zone_placed = sum(paste(sites$report_id, sites$coords) %in% other_zone_key),
                   read_other_zone_standouts = sum(paste(stand$report_id, stand$coords) %in% other_zone_key),
                   degrees = sum(degrees),
                   read_unmatched = sum(read & !d$matched)),
  placed = placed,
  unplaced = nrow(d) - nrow(sites),
  standouts = list(rows = nrow(stand), candidates = sum(d$candidate),
                   candidates_not_placed = sum(d$candidate) - nrow(stand),
                   points = as.integer(n_distinct(xy_key(stand))),
                   by_priority = tibble(priority = c("high", "moderate"),
                                        rows = c(sum(stand$priority_rank == 1), sum(stand$priority_rank == 2))),
                   multi_report_crossings = nrow(multi)),
  check = check,
  groups = groups,
  worked = worked,
  meta = list(written = format(Sys.Date()), commit = git("rev-parse", "--short", "HEAD"),
              md5 = vapply(c(f_rows, f_gpkg), function(f) unname(tools::md5sum(f)), character(1)),
              code_md5 = unname(tools::md5sum(f_code)), near_km = near_km)
)
if (sum(res$placed$sites) + res$unplaced != res$reports$rows) stop("placed and unplaced do not add to the rows")
saveRDS(res, f_out, compress = "xz")
str(res[setdiff(names(res), "meta")], give.attr = FALSE, vec.len = 10)
message("Wrote ", f_out)
