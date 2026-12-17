# data-raw/window_low_flow.R
# ---------------------------------------------------------------------------
# Backlog move 26 (#310), #227: how low flow gets in each life-stage window of data/life_history_timing.csv, at
# gauges. Per window-year: the window mean, the 7-day minimum and the minimum. Per gauge and window: the normal
# (window-years starting in 1981-2010) and how far each year's window mean and 7-day minimum fall below it.
#
# WHY / DESIGN NOTES:
#   - GAUGES, NOT SEGMENTS. wet publishes per segment the mean of each day of the year over its period, so a 7-day
#     minimum on a segment is not a low flow any year had. Gauges have dated days (data-raw/segment_window_flow.R's
#     note).
#   - WHICH GAUGES. Every station HYDAT marks unregulated (wet::wet_station_select(min_years = 0): its default counts
#     only years with all twelve months, which drops seasonal gauges such as the Bulkley near Houston, 08EE003), inside
#     the lon/lat box wet pools for the group's departures (scripts/departure_sites.csv in wet's repository, read at
#     WET_SITES_SHA). BULK and MORR share HYDAT's sub-drainage 08E and UFRA and COTR share 08K, so a station-number
#     prefix would give two regions, each mixing coast and plateau; the boxes are wet's own, so the numbers here are
#     drawn from the gauges wet carries departures from. A station in two boxes is read under each group.
#   - APPROVED DAYS ONLY. wet::wet_station_daily(sources = "hydat"): a provisional record can come back as all zeros
#     (an open wet issue), and a zero would be the lowest week of any window it sits in.
#   - A WINDOW-YEAR is one wet::wet_window_stats() keeps: at least 80 % of its days present (min_frac), inside the
#     record. A window crossing 1 January takes the year it starts in. The normal is the window-years starting in
#     1981-2010, wet's normal period; a gauge and window with fewer than 10 normal window-years is left out of the
#     summary and listed. The per-year rows keep every window-year.
#   - THREE RATIOS, NAMED "OF NORMAL". The window mean as a percent of the normal window mean; the 7-day minimum as a
#     percent of the normal window mean (the ratio a segment's normal window mean could carry); the 7-day minimum as a
#     percent of the normal 7-day minimum (a dry year's low week against an ordinary year's). Each is summarised by
#     its median over the gauge's window-years and its 10th percentile, which needs 20 window-years (else NA). The
#     normals are means, as wet's are, and mean-based normals are pulled up by wet years, so the medians lead.
#   - PLACE. Each gauge carries its HYDAT sub-sub-drainage (first four characters), whether it lies in the group
#     (point in fwa_watershed_groups_poly, in BC Albers) and wet::wet_station_snap()'s lake-outlet flag, since a gauge
#     below a large lake has damped low flows; the flag is NA where wet refused the gauge's snap.
#   - BY SIZE. Low flow falls further on small streams, so the log also gives the medians by gross drainage area
#     (under 100 km2, 100 to 1,000, 1,000 and over), lake outlets left out. Small gauges' records mostly start in the
#     late 1990s, so their 10th percentile over every year weighs recent dry years more; the log also gives it over the
#     normal window-years alone, and the median first year.
#   - NO HOME PATH. HYDAT's release comes from tidyhydat::hy_version(); its path is never printed.
#
# INPUT:  data/life_history_timing.csv; HYDAT (HYDAT= a path, else tidyhydat's default); wet's site boxes over HTTPS
#         at WET_SITES_SHA; a database holding fwapg (PG* or PGSERVICE), for the groups and the gauge placement.
# OUTPUT: data/window_low_flow_gauge_years.csv (every window-year at every gauge), data/window_low_flow_gauges.csv
#         (the summary per gauge and window), data/window_low_flow_run.csv (the run record); the summary by group and
#         window, and every gauge and window left out, printed to the log.
# RUN:    Rscript data-raw/window_low_flow.R 2>&1 | tee scripts/logs/flow_window/<yyyymmdd>_window_low_flow.txt
#         (repo root)
# ---------------------------------------------------------------------------
pkgload::load_all(quiet = TRUE)
options(warn = 1, width = 250)

wet_sites_sha <- Sys.getenv("WET_SITES_SHA", "3600344ae25ca1e7aa9bfd48b361de70d9ff4161")
if (!grepl("^[0-9a-f]{40}$", wet_sites_sha)) {
  stop("WET_SITES_SHA must be a full commit (40 hex), not a ref", call. = FALSE)
}
normal_years <- 1981:2010
min_normal <- 10L
min_p10 <- 20L
min_frac <- 0.8

dirty <- system2("git", c("status", "--porcelain", "--", "data-raw/window_low_flow.R", "R",
                          "data/life_history_timing.csv"), stdout = TRUE)
if (!is.null(attr(dirty, "status"))) stop("git status failed", call. = FALSE)
if (length(dirty)) {
  stop("commit first, so the run record's commit reproduces the run: ", paste(dirty, collapse = "; "), call. = FALSE)
}
commit <- system2("git", c("rev-parse", "HEAD"), stdout = TRUE)
cat("started:", format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC"), "\n")
cat("knowledge commit:", commit, "\n")

hydat <- Sys.getenv("HYDAT", tidyhydat::hy_default_db())
if (!file.exists(hydat)) stop("no HYDAT database at HYDAT= or tidyhydat's default", call. = FALSE)
hydat_release <- format(as.Date(tidyhydat::hy_version(hydat)$Date[1]), "%Y-%m-%d")
wet_version <- as.character(utils::packageVersion("wet"))
wet_commit <- utils::packageDescription("wet")$RemoteSha
if (is.null(wet_commit)) wet_commit <- ""
cat("wet:", wet_version, wet_commit, "\nwet site boxes: scripts/departure_sites.csv at", wet_sites_sha,
    "\nHYDAT release:", hydat_release, "\n\n")

# --- windows -------------------------------------------------------------------------------------------------------
timing <- knw_timing_read("data/life_history_timing.csv")
half <- is.na(timing$start) | is.na(timing$end)
if (any(half)) {
  cat("skipped (one end only):", paste(timing$wsg_code[half], timing$species_code[half], timing$life_stage[half],
                                       collapse = ", "), "\n")
}
timing <- timing[!half, , drop = FALSE]
groups <- sort(unique(timing$wsg_code))

# --- wet's boxes ---------------------------------------------------------------------------------------------------
sites_url <- paste0("https://raw.githubusercontent.com/NewGraphEnvironment/wet/", wet_sites_sha,
                    "/scripts/departure_sites.csv")
resp <- curl::curl_fetch_memory(sites_url)
if (resp$status_code != 200L) stop("wet's site table: HTTP ", resp$status_code, call. = FALSE)
sites <- utils::read.csv(text = rawToChar(resp$content), stringsAsFactors = FALSE)
boxes <- lapply(stats::setNames(groups, groups), function(g) {
  b <- sites[sites$wsg_code == g, , drop = FALSE]
  if (nrow(b) != 1L) stop(g, ": wet's site table holds ", nrow(b), " rows for the group, not one", call. = FALSE)
  b
})
cat("boxes (wet site, lon, lat):\n")
for (g in groups) {
  b <- boxes[[g]]
  cat(sprintf("  %s: %s, %.2f..%.2f, %.2f..%.2f\n", g, b$site_id, b$lon_min, b$lon_max, b$lat_min, b$lat_max))
}

# --- stations and their places -------------------------------------------------------------------------------------
st <- wet::wet_station_select(hydat = hydat, min_years = 0)
in_box <- function(s, b) s$lon >= b$lon_min & s$lon <= b$lon_max & s$lat >= b$lat_min & s$lat <= b$lat_max
st <- st[Reduce(`|`, lapply(boxes, function(b) in_box(st, b))), , drop = FALSE]
st <- st[!is.na(st$lon) & !is.na(st$lat), , drop = FALSE]
st <- st[order(st$station_number, method = "radix"), , drop = FALSE]
if (anyDuplicated(st$station_number)) stop("a station listed twice", call. = FALSE)
cat("\nunregulated HYDAT stations in any box:", nrow(st), "\n")

conn <- DBI::dbConnect(RPostgres::Postgres())
sql_wsg <- "
  SELECT p.station_number, g.watershed_group_code
  FROM unnest($1::text[], $2::float8[], $3::float8[]) AS p(station_number, lon, lat)
  LEFT JOIN whse_basemapping.fwa_watershed_groups_poly g
    ON ST_Intersects(g.geom, ST_Transform(ST_SetSRID(ST_MakePoint(p.lon, p.lat), 4326), 3005))
  ORDER BY p.station_number, g.watershed_group_code"
pg_array <- function(x) paste0("{", paste(x, collapse = ","), "}")
wsg <- DBI::dbGetQuery(conn, sql_wsg, params = list(pg_array(st$station_number), pg_array(format(st$lon, digits = 15)),
                                                    pg_array(format(st$lat, digits = 15))))
wsg_of <- tapply(wsg$watershed_group_code, wsg$station_number,
                 function(x) paste(sort(stats::na.omit(x)), collapse = ";"))
st$gauge_wsg <- unname(wsg_of[st$station_number])
snap_in <- st[!is.na(st$drainage_area_gross_km2), c("station_number", "lon", "lat", "drainage_area_gross_km2")]
snap <- wet::wet_station_snap(conn, snap_in)
DBI::dbDisconnect(conn)
st$snap_accepted <- snap$accepted[match(st$station_number, snap$station_number)]
st$lake <- snap$lake[match(st$station_number, snap$station_number)]
st$snap_accepted[is.na(st$snap_accepted)] <- FALSE
# wet sets the lake flag on the segment it snapped to even where it refused the snap (area off by more than its
# tolerance); a flag there is not the gauge's, so it is unknown (NA) and the gauge counts with the non-lake gauges
st$lake[!st$snap_accepted] <- NA
# the database is not named (no host in a public log); the placement it gave is, by md5, so a rerun on another
# database or FWA load that moves a gauge's group, snap or lake flag shows in the run record
cols_placed <- c("station_number", "gauge_wsg", "snap_accepted", "lake")
placed_tmp <- tempfile(fileext = ".txt")
writeLines(do.call(paste, c(unname(as.list(st[cols_placed])), sep = "|")), placed_tmp, useBytes = TRUE)
placement_md5 <- unname(tools::md5sum(placed_tmp))
unlink(placed_tmp)
cat("placement md5 (station, group, snapped, lake outlet):", placement_md5, "\n")
cat("placed: in a watershed group", sum(nzchar(st$gauge_wsg)), "of", nrow(st), "; snapped to a stream",
    sum(st$snap_accepted), "; lake outlets", sum(st$lake %in% TRUE), "\n")

# --- daily flow, window statistics per group -----------------------------------------------------------------------
daily <- wet::wet_station_daily(st$station_number, hydat = hydat, sources = "hydat")
if (any(daily$status != "approved")) stop("a day that is not approved came back from HYDAT", call. = FALSE)
cat("days of approved flow:", nrow(daily), "at", length(unique(daily$station_number)), "stations\n\n")

years <- list()
for (g in groups) {
  tg <- timing[timing$wsg_code == g, , drop = FALSE]
  win <- data.frame(window = paste(tg$species_code, tg$life_stage, tg$start, tg$end, sep = "|"),
                    start = tg$start, end = tg$end)
  if (anyDuplicated(win$window)) stop(g, ": two timing rows give one window", call. = FALSE)
  sg <- st$station_number[in_box(st, boxes[[g]])]
  ws <- wet::wet_window_stats(daily[daily$station_number %in% sg, , drop = FALSE], windows = win,
                              stats = c("mean", "min7", "min"), min_frac = min_frac)
  key <- paste(ws$station_number, ws$period, ws$year)
  m <- ws[ws$variable == "q_mean", , drop = FALSE]
  if (anyDuplicated(paste(m$station_number, m$period, m$year))) stop(g, ": a window-year twice", call. = FALSE)
  mk <- paste(m$station_number, m$period, m$year)
  val <- function(v) ws$value[ws$variable == v][match(mk, key[ws$variable == v])]
  parts <- do.call(rbind, strsplit(m$period, "|", fixed = TRUE))
  years[[g]] <- data.frame(watershed_group_code = g, station_number = m$station_number,
                           species_code = parts[, 1], life_stage = parts[, 2], start = parts[, 3], end = parts[, 4],
                           year = as.integer(m$year), n_days = m$n_days, frac_ice = m$frac_ice,
                           q_mean = m$value, q_min7 = val("q_min7"), q_min = val("q_min"))
  cat(sprintf("%s: %d stations in the box, %d with a window-year; %d windows; %d window-years\n", g, length(sg),
              length(unique(m$station_number)), nrow(win), nrow(m)))
}
yr <- do.call(rbind, years)
keys_w <- c("watershed_group_code", "station_number", "species_code", "life_stage", "start", "end")
yr <- yr[do.call(order, c(unname(as.list(yr[c(keys_w, "year")])), method = "radix")), , drop = FALSE]
rownames(yr) <- NULL

# --- the summary per gauge and window ------------------------------------------------------------------------------
pct <- function(x, n) 100 * x / n
q10 <- function(x) if (sum(!is.na(x)) >= min_p10) stats::quantile(x, 0.1, na.rm = TRUE, names = FALSE) else NA_real_
med <- function(x) if (any(!is.na(x))) stats::median(x, na.rm = TRUE) else NA_real_
sw <- split(yr, yr[keys_w], drop = TRUE, lex.order = TRUE)
summ <- do.call(rbind, lapply(sw, function(x) {
  nm <- x$year %in% normal_years
  n_normal <- sum(nm & !is.na(x$q_mean))
  n_normal_min7 <- sum(nm & !is.na(x$q_min7))
  normal_mean <- if (n_normal >= min_normal) mean(x$q_mean[nm], na.rm = TRUE) else NA_real_
  normal_min7 <- if (n_normal_min7 >= min_normal) mean(x$q_min7[nm], na.rm = TRUE) else NA_real_
  r1 <- pct(x$q_mean, normal_mean)
  r2 <- pct(x$q_min7, normal_mean)
  r3 <- pct(x$q_min7, normal_min7)
  data.frame(x[1, keys_w], n_years = sum(!is.na(x$q_mean)), n_normal = n_normal, n_normal_min7 = n_normal_min7,
             first_year = min(x$year), last_year = max(x$year),
             normal_mean = normal_mean, normal_min7 = normal_min7,
             mean_pct_of_normal_mean_median = med(r1), mean_pct_of_normal_mean_p10 = q10(r1),
             min7_pct_of_normal_mean_median = med(r2), min7_pct_of_normal_mean_p10 = q10(r2),
             min7_pct_of_normal_min7_median = med(r3), min7_pct_of_normal_min7_p10 = q10(r3),
             frac_ice_median = med(x$frac_ice))
}))
rownames(summ) <- NULL
drop <- summ$n_normal < min_normal
cat("\ngauge-windows:", nrow(summ), "; left out of the summary for fewer than", min_normal, "normal window-years:",
    sum(drop), "\n")
cat("one line per gauge: its window-years in all and starting in 1981-2010 (the most over the windows left out), and",
    "the windows left out\n")
dropped <- summ[drop, , drop = FALSE]
for (k in split(dropped, dropped[c("watershed_group_code", "station_number")], drop = TRUE, lex.order = TRUE)) {
  cat(sprintf("  %s %s: %d, %d: %s\n", k$watershed_group_code[1], k$station_number[1], max(k$n_years),
              max(k$n_normal), paste(k$species_code, k$life_stage, collapse = ", ")))
}
summ <- summ[!drop, , drop = FALSE]
meta <- st[match(summ$station_number, st$station_number),
           c("station_name", "lon", "lat", "drainage_area_gross_km2", "gauge_wsg", "snap_accepted", "lake")]
summ <- cbind(summ[keys_w], meta, summ[setdiff(names(summ), keys_w)])
summ$subsubdrainage <- substr(summ$station_number, 1, 4)
summ$in_group <- vapply(seq_len(nrow(summ)), function(i) {
  summ$watershed_group_code[i] %in% strsplit(summ$gauge_wsg[i], ";", fixed = TRUE)[[1]]
}, logical(1))
cols_place <- c("station_name", "subsubdrainage", "gauge_wsg", "in_group", "lake", "snap_accepted", "lon", "lat",
                "drainage_area_gross_km2")
summ <- summ[c(keys_w, cols_place, setdiff(names(summ), c(keys_w, cols_place)))]

# --- by group and window: the median over gauges ------------------------------------------------------------------
cols_ratio <- c("mean_pct_of_normal_mean_median", "mean_pct_of_normal_mean_p10", "min7_pct_of_normal_mean_median",
                "min7_pct_of_normal_mean_p10", "min7_pct_of_normal_min7_median", "min7_pct_of_normal_min7_p10",
                "frac_ice_median")
by_window <- function(x, label) {
  keys <- c("watershed_group_code", "species_code", "life_stage", "start", "end")
  out <- do.call(rbind, lapply(split(x, x[keys], drop = TRUE, lex.order = TRUE), function(s) {
    data.frame(s[1, keys], gauges = nrow(s),
               as.list(vapply(cols_ratio, function(k) round(med(s[[k]]), 2), numeric(1))),
               gauges_p10 = sum(!is.na(s$mean_pct_of_normal_mean_p10)))
  }))
  names(out) <- sub("_median$", "", sub("_pct_of_normal_", "/", names(out)))
  cat("\n", label, ": the median over gauges of each gauge's value (mean/mean = window mean as % of the normal ",
      "window mean; min7/mean = 7-day minimum as % of the normal window mean; min7/min7 = 7-day minimum as % of the ",
      "normal 7-day minimum; each the gauge's median over its window-years, or its 10th percentile (_p10), which ",
      "gauges_p10 gauges have)\n", sep = "")
  print(out[order(out$watershed_group_code, out$species_code, out$start, method = "radix"), ], row.names = FALSE)
}
by_window(summ, "every gauge in the group's box")
by_window(summ[summ$in_group, , drop = FALSE], "gauges in the group itself")
by_window(summ[!(summ$lake %in% TRUE), , drop = FALSE], "every gauge in the box but lake outlets")
by_window(summ[summ$lake %in% TRUE, , drop = FALSE], "lake outlets in the box")
# by basin size, lake outlets left out: gross drainage area under 100 km2, 100 to 1,000, over 1,000
nl <- summ[!(summ$lake %in% TRUE), , drop = FALSE]
nl$size_km2 <- as.character(cut(nl$drainage_area_gross_km2, c(0, 100, 1000, Inf), right = FALSE,
                                labels = c("<100", "100-1000", ">=1000")))
# a small gauge's record is mostly recent, so its 10th percentile over every year weighs recent dry years more than a
# long record's does; the same percentile over the normal window-years alone (each gauge has at least 10) is the check
yn <- yr[yr$year %in% normal_years & !is.na(yr$q_mean), , drop = FALSE]
yn$normal_mean <- nl$normal_mean[match(do.call(paste, yn[keys_w]), do.call(paste, nl[keys_w]))]
yn <- yn[!is.na(yn$normal_mean), , drop = FALSE]
p10n <- vapply(split(100 * yn$q_mean / yn$normal_mean, do.call(paste, yn[keys_w])),
               function(v) stats::quantile(v, 0.1, names = FALSE), numeric(1))
nl$p10_normal <- unname(p10n[do.call(paste, nl[keys_w])])
keys_s <- c("watershed_group_code", "species_code", "life_stage", "start", "end", "size_km2")
by_size <- do.call(rbind, lapply(split(nl, nl[keys_s], drop = TRUE, lex.order = TRUE), function(s) {
  data.frame(s[1, keys_s], gauges = nrow(s), gauges_p10 = sum(!is.na(s$mean_pct_of_normal_mean_p10)),
             `mean/mean_p10` = round(med(s$mean_pct_of_normal_mean_p10), 2),
             `min7/mean` = round(med(s$min7_pct_of_normal_mean_median), 2),
             `min7/min7_p10` = round(med(s$min7_pct_of_normal_min7_p10), 2),
             `mean/mean_p10_1981_2010` = round(med(s$p10_normal), 2), first_year = stats::median(s$first_year),
             check.names = FALSE)
}))
cat("\nevery gauge in the box but lake outlets, by gross drainage area (km2): the median over gauges, as above;",
    "mean/mean_p10_1981_2010 is each gauge's 10th percentile over its normal window-years alone (10 to 30 of them),",
    "and first_year the median first window-year\n")
print(by_size[order(by_size$watershed_group_code, by_size$species_code, by_size$start,
                    match(by_size$size_km2, c("<100", "100-1000", ">=1000")), method = "radix"), ], row.names = FALSE)
cat("\ngauges per group: in the box / in the group / lake outlets\n")
for (g in groups) {
  s <- unique(summ[summ$watershed_group_code == g, c("station_number", "in_group", "lake")])
  cat(sprintf("  %s: %d / %d / %d\n", g, nrow(s), sum(s$in_group), sum(s$lake %in% TRUE)))
}

# --- write ---------------------------------------------------------------------------------------------------------
yr_out <- yr
for (k in c("q_mean", "q_min7", "q_min")) yr_out[[k]] <- signif(yr_out[[k]], 6)
yr_out$frac_ice <- round(yr_out$frac_ice, 4)
summ_out <- summ
for (k in c("normal_mean", "normal_min7")) summ_out[[k]] <- signif(summ_out[[k]], 6)
for (k in grep("_pct_of_", names(summ_out), value = TRUE)) summ_out[[k]] <- round(summ_out[[k]], 2)
summ_out$frac_ice_median <- round(summ_out$frac_ice_median, 4)
utils::write.csv(yr_out, "data/window_low_flow_gauge_years.csv", row.names = FALSE, na = "")
utils::write.csv(summ_out, "data/window_low_flow_gauges.csv", row.names = FALSE, na = "")
utils::write.csv(data.frame(knowledge_commit = commit, wet_version = wet_version, wet_commit = wet_commit,
                            wet_sites_sha = wet_sites_sha, hydat_release = hydat_release,
                            groups = paste(groups, collapse = ";"),
                            windows = nrow(timing), stations = nrow(st), window_years = nrow(yr_out),
                            gauge_windows = nrow(summ_out), placement_md5 = placement_md5,
                            normal = paste(range(normal_years), collapse = "-"),
                            min_normal = min_normal, min_p10 = min_p10, min_frac = min_frac),
                 "data/window_low_flow_run.csv", row.names = FALSE, na = "")
cat("\nwrote data/window_low_flow_gauge_years.csv", nrow(yr_out), "rows; data/window_low_flow_gauges.csv",
    nrow(summ_out), "rows; data/window_low_flow_run.csv\nfinished:",
    format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC"), "\n")
