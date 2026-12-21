# data-raw/vignette_planning.R
# ---------------------------------------------------------------------------
# The counts the planning-method article (#1) quotes: what became of every row transcribed from the past reports'
# priority tables, how each placed point was placed, and how far a matched crossing sits from the position its report
# printed. Counts only: the report text's terms are open (#361, inst/NOTICE.md), so nothing here names a crossing, a
# stream or a position, the worked case included.
#
# WHY / DESIGN NOTES:
#   - THE CODE'S OWN DEFINITIONS. parse_utm(), rank_priority() and is_crossing_domain() are taken from
#     scripts/0162-priority-spatialize.R's text, and the pattern of the skip in 0161's recon_row() from that script's
#     parse tree, so a count here is what that code does, not a copy of it. meta$md5 holds both scripts, this one and
#     the two sources, and tests/testthat/test-vignette-planning.R holds each to its file.
#   - THE LAYER IS HELD TO THIS COPY OF 0162'S FUNCTIONS: each point placed by its printed position sits where
#     parse_utm() puts it, no point on a stream holds a position it reads, and ranks and the priority layer are
#     rank_priority()'s and is_crossing_domain()'s; the script stops otherwise, since an edit to 0162 must be rerun first.
#   - TWO SOURCES, NO DATABASE. data/priority_farmed_all.csv (0161) and data/rag_priorities.gpkg (0162, both layers).
#     The placed layer carries no row number, so a row's fate is counted from the table and a point's route from the
#     layer; where the two must meet (a printed zone the code ignores), a row is joined to the layer by its report and
#     printed position. data/corpus_tags.csv is not read: 0154 rewrites it after every store update.
#   - A ROW'S GROUP is its matched crossing's, else the group its report was read under (0161's watershed_group_code).
#   - THE MATCH CHECK compares a matched crossing with the position its row printed, where 0162 reads that position.
#     A position printed northing first (its first number over 1,000,000) is left out and counted, since 0162 reads it
#     as an easting.
#   - A PRINTED POSITION is a row whose position field holds a number of four or more digits, the shape of a UTM
#     easting or northing. Not every such field holds a UTM position: some hold a packed latitude and longitude, and a
#     few another number (a watershed code, a road km). A position written in degrees and minutes with no such number
#     is counted apart.
#   - THE ZONE A FIELD STATES, where 0162 reads its position but no zone: every number of one or two digits that opens
#     the field or follows "zone", "Z" or "UTM", not followed by another digit or a point ("10 ...", "09U ...",
#     "UTM10", "Zone 9N"). The script stops unless each such field states exactly one zone, so a spelling this misses
#     stops the run instead of reading as no zone (round 2 of #1's review found a second spelling the first net missed).
#
# INPUT:  data/priority_farmed_all.csv, data/rag_priorities.gpkg, scripts/0161-priority-farm-reconcile.R,
#         scripts/0162-priority-spatialize.R
# OUTPUT: inst/vignette-data/planning_method.rds
# RUN:    Rscript data-raw/vignette_planning.R   (from the repo root)
# ---------------------------------------------------------------------------
suppressMessages({library(dplyr); library(stringr)})   # 0162's functions call stringr unqualified
options(warn = 1)
sf::sf_use_s2(FALSE)

f_rows <- "data/priority_farmed_all.csv"
f_gpkg <- "data/rag_priorities.gpkg"
f_code <- "scripts/0162-priority-spatialize.R"
f_recon <- "scripts/0161-priority-farm-reconcile.R"
f_self <- "data-raw/vignette_planning.R"
f_out <- "inst/vignette-data/planning_method.rds"
worked_report <- "50797"   # the report the article's worked case follows, cited as hooft2015Fishpassage
near_km <- 1               # a matched crossing this close to its row's printed position agrees with it

git <- function(...) {
  out <- suppressWarnings(system2("git", c(...), stdout = TRUE, stderr = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(c(...), collapse = " "), " failed: ", out[1])
  out
}
dirty <- git("status", "--porcelain", "--", f_self, f_rows, f_gpkg, f_code, f_recon)
if (length(dirty)) stop("commit these first, so the bundle's commit is the code and data it ran: ",
                        paste(dirty, collapse = "; "))
# the layer was written from this table: 0162 rewrites the GeoPackage on every run, so a table committed after the
# layer's last commit (rows added, removed or changed) has not been through 0162, and every count of rows off the
# layer would count what 0162 never saw
last_commit <- function(f) git("log", "-1", "--format=%H", "--", f)
if (system2("git", c("merge-base", "--is-ancestor", last_commit(f_rows), last_commit(f_gpkg))) != 0) {
  stop(f_rows, " was committed after ", f_gpkg, ": rerun 0162 on it, commit its layer, then this script")
}

# ---- 0162's own functions, from its text ----
code_env <- new.env()
want <- c("num", "parse_utm", "rank_priority", "is_crossing_domain", "%||%")
for (e in as.list(parse(f_code))) {
  if (is.call(e) && identical(e[[1]], as.name("<-")) && as.character(e[[2]]) %in% want) eval(e, code_env)
}
if (!all(want %in% ls(code_env, all.names = TRUE))) stop("not found in ", f_code, ": ",
                                                         paste(setdiff(want, ls(code_env)), collapse = ", "))
# 0161's skip: the pattern of the one grepl() call in recon_row(), read from its parse tree
calls_in <- function(e) {
  if (!is.call(e)) return(list())
  c(list(e), unlist(lapply(as.list(e)[-1], calls_in), recursive = FALSE))
}
recon <- Filter(function(e) is.call(e) && identical(e[[1]], as.name("<-")) && identical(e[[2]], as.name("recon_row")),
                as.list(parse(f_recon)))
if (length(recon) != 1) stop("expected one recon_row() in ", f_recon)
greps <- Filter(function(e) identical(e[[1]], as.name("grepl")), calls_in(recon[[1]][[3]]))
if (length(greps) != 1 || !is.character(greps[[1]][[2]])) stop("expected one grepl() with a literal pattern in recon_row()")
skip_pattern <- greps[[1]][[2]]
skip_ignore_case <- isTRUE(eval(greps[[1]]$ignore.case))
parse_utm <- code_env$parse_utm
rank_priority <- code_env$rank_priority
is_crossing_domain <- code_env$is_crossing_domain

# ---- the rows ----
d <- utils::read.csv(f_rows, colClasses = "character", na.strings = "NA")
d[is.na(d)] <- ""
d$tried <- !grepl(skip_pattern, d$table_source, ignore.case = skip_ignore_case)   # 0161's recon_row() skip
d$matched <- d$reconcile_method != "unmatched"
d$crossing_table <- is_crossing_domain(d$table_source)
d$rank <- rank_priority(d$priority)
d$candidate <- !is.na(d$rank) & d$rank <= 2 & d$crossing_table
if (any(d$matched & !d$tried)) stop("a skipped row is matched: 0161's skip and its output disagree")

identical_rank <- function(a, b) (is.na(a) & is.na(b)) | (!is.na(a) & !is.na(b) & a == b)
pri_text <- str_trim(str_to_lower(d$priority))   # as rank_priority() normalizes it
# the level every crossing-table priority wording records, each read by hand on 2026-12-21 against its rows (code-check
# rounds 9 and 10 of #1): 1 high, 2 moderate, NA neither. A wording not listed ("h", "mod", "high-but-low") is counted
# as unread, so a new one stops the article until it is read and added here
recorded_level <- setNames(c(1L, 1L, 2L, rep(NA_integer_, 7)),
                           c("high", "high-known-fish", "moderate", "", "low", "no-fix", "none", "not-assessed",
                             "removed-from-analysis", "removed from priority restoration analysis"))
wording_read <- pri_text %in% names(recorded_level)
lead_level <- unname(recorded_level[pri_text])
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
# whether 0162 read a zone from the field: parse_utm() itself, with the zone it assumes when it reads none (the 10 in
# its one ifelse(is.na(z), 10, z)) replaced by NA, found in its parse tree
n_swapped <- 0L
swap <- function(e) {
  if (!is.call(e)) return(e)
  if (identical(e[[1]], as.name("ifelse")) && length(e) == 4 && identical(e[[3]], 10)) {
    n_swapped <<- n_swapped + 1L
    e[[3]] <- NA_real_
    return(e)
  }
  as.call(lapply(as.list(e), swap))
}
parse_utm_zone <- parse_utm
body(parse_utm_zone) <- swap(body(parse_utm))
if (n_swapped != 1) stop("expected one assumed zone in parse_utm(), found ", n_swapped)
zone_read <- vapply(d$coords, function(x) parse_utm_zone(x)[3], numeric(1), USE.NAMES = FALSE)
zone_printed <- read & !is.na(zone_read)
# the zone each read field with no zone 0162 reads states, by construction over that population (header)
no_zone <- which(read & !zone_printed)
stated <- lapply(regmatches(d$coords[no_zone],
                            gregexpr("(?i)(?:^\\s*~?|zone\\s*|\\bz\\s*|utm\\s*)0?[0-9]{1,2}(?![0-9.])",
                                     d$coords[no_zone], perl = TRUE)),
                 function(m) unique(as.integer(sub("^.*?([0-9]{1,2})$", "\\1", m, perl = TRUE))))
if (any(lengths(stated) != 1)) {
  stop(sum(lengths(stated) == 0), " read fields state no zone and ", sum(lengths(stated) > 1),
       " state several: read them and extend the zone construction")
}
stated <- unlist(stated)
if (!all(stated %in% c(9L, 10L, 11L))) stop("a read field states a zone outside 9 to 11")
other_zone <- seq_len(nrow(d)) %in% no_zone[stated != 10L]
degrees <- !utm_shaped & grepl("°|\\bdeg|\\blat", d$coords, ignore.case = TRUE)
if (any(u[read, 3] != 10)) stop("a position was read as other than zone 10: the article says every one is")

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
# the layer must be what this copy of 0162's functions writes, or the counts describe code that did not write it
# (an edit to 0162 committed and only this script rerun): every point placed by its printed position is a read,
# unmatched row at the position parse_utm() gives it; every point on a crossing is a matched row; no point placed on a
# stream holds a position parse_utm() reads; so a read, unmatched row is on the layer only by its printed position;
# and each point's rank and the priority layer's membership are rank_priority()'s and is_crossing_domain()'s
lay <- sf::st_drop_geometry(sites)
# every point is a row of this table: keyed on the columns the two share, the layer holds no row the table lacks and
# none more often than the table holds it, so a table count less a layer count counts the table's rows off the map
shared <- intersect(names(d), names(lay))
lay_txt <- lay[shared]
lay_txt[] <- lapply(lay_txt, function(v) { v <- as.character(v); v[is.na(v)] <- ""; v })
n_tab <- table(do.call(paste, c(d[shared], sep = "\r")))
n_lay <- table(do.call(paste, c(lay_txt, sep = "\r")))
if (length(shared) < 10 || !all(names(n_lay) %in% names(n_tab)) || any(n_lay > n_tab[names(n_lay)])) {
  stop("a point on the layer is not a row of ", f_rows, ": rerun 0162 on this table before this script")
}
u_lay <- t(vapply(lay$coords, parse_utm, numeric(3), USE.NAMES = FALSE))
on_utm <- lay$coord_source == "report-utm"
if (any(is.na(u_lay[on_utm, 1])) || any(lay$reconcile_method[on_utm] != "unmatched")) {
  stop("a point placed by its printed position is not a read, unmatched row: rerun 0162 before this script")
}
if (any(lay$reconcile_method[lay$coord_source == "pscis"] == "unmatched")) {
  stop("a point placed on a crossing is an unmatched row: rerun 0162 before this script")
}
if (any(!is.na(u_lay[grepl("^stream-snap", lay$coord_source), 1]))) {
  stop("a point placed on a stream holds a position parse_utm() reads: rerun 0162 before this script")
}
xy_utm <- sf::st_coordinates(sites[on_utm, ])
xy_new <- do.call(rbind, lapply(which(on_utm), function(i) {
  sf::st_coordinates(sf::st_transform(sf::st_sfc(sf::st_point(u_lay[i, 1:2]), crs = 32600 + u_lay[i, 3]), 4326))
}))
if (max(abs(xy_utm - xy_new)) > 1e-7) stop("a point placed by its printed position is not where parse_utm() puts it")
rank_now <- rank_priority(lay$priority)
if (!identical(as.integer(lay$priority_rank), rank_now)) stop("the layer's ranks are not rank_priority()'s")
in_priority <- !is.na(rank_now) & rank_now <= 2 & is_crossing_domain(lay$table_source)
if (sum(in_priority) != nrow(stand) || !identical(sort(stand$coords[stand$coord_source == "report-utm"]),
                                                  sort(lay$coords[in_priority & on_utm]))) {
  stop("the priority layer is not the rows rank_priority() and is_crossing_domain() choose")
}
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
  rows = nrow(w), coords_printed = sum(nzchar(trimws(w$coords))), all_high = all(w$rank == 1), all_matched_by_own_number = all(w$reconcile_method == "external-ref"),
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
                   read_zone_unread_10 = sum(stated == 10L), read_zone_unread_11 = sum(stated == 11L),
                   read_other_zone = sum(other_zone),
                   read_other_zone_placed = sum(paste(sites$report_id, sites$coords) %in% other_zone_key),
                   read_other_zone_matched = sum(other_zone & d$matched),
                   read_other_zone_candidates = sum(other_zone & d$candidate),
                   degrees = sum(degrees),
                   read_unmatched = sum(read & !d$matched)),
  placed = placed,
  unplaced = nrow(d) - nrow(sites),
  standouts = list(rows = nrow(stand), candidates = sum(d$candidate),
                   other_table_ranked = sum(!is.na(d$rank) & d$rank <= 2 & !d$crossing_table),
                   # crossing-table rows whose wording is not yet read, and read rows where rank_priority()'s high
                   # or moderate is not the level the wording records, either way: the article calls a priority a row
                   # "recorded as high or moderate", so any such row makes that false
                   crossing_wording_unread = sum(d$crossing_table & !wording_read),
                   crossing_rank_not_recorded = sum(d$crossing_table & wording_read &
                                                      (d$rank %in% 1:2 | !is.na(lead_level)) &
                                                      !identical_rank(d$rank, lead_level)),
                   candidates_not_placed = sum(d$candidate) - nrow(stand),
                   points = as.integer(n_distinct(xy_key(stand))),
                   by_priority = tibble(priority = c("high", "moderate"),
                                        rows = c(sum(stand$priority_rank == 1), sum(stand$priority_rank == 2))),
                   multi_report_crossings = nrow(multi)),
  check = check,
  groups = groups,
  worked = worked,
  meta = list(written = format(Sys.Date()), commit = git("rev-parse", "--short", "HEAD"),
              md5 = vapply(c(f_rows, f_gpkg, f_code, f_recon, f_self), function(f) unname(tools::md5sum(f)), character(1)),
              skip_pattern = skip_pattern, near_km = near_km)
)
if (sum(res$placed$sites) + res$unplaced != res$reports$rows) stop("placed and unplaced do not add to the rows")
saveRDS(res, f_out, compress = "xz")
str(res[setdiff(names(res), "meta")], give.attr = FALSE, vec.len = 10)
message("Wrote ", f_out)
