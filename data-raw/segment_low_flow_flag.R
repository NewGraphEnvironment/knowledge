# data-raw/segment_low_flow_flag.R
# ---------------------------------------------------------------------------
# #448 (the segment piece of #227): which stretch of the upper Bulkley mainstem the modelled flow puts under the
# 1 m3/s September flow that impairs coho and sockeye migration (evidence data rows 121, 865, 866; Gottesfeld &
# Rabnett 2007, pp. 6-7), in a normal, a typical and a one-in-ten dry year, and how often September runs under it at
# the gauge on the reach.
#
# WHY / DESIGN NOTES:
#   - ONE NEED, ONE REACH. The need is stated for the upper Bulkley River, so it is applied to the Bulkley mainstem
#     above the Morice (blue line 360873822 from the Morice's mouth to the top of its blue line), not to other streams
#     that carry the same flow. The source's figure is a September mean flow series at a gauge (its Figure 4), so the
#     km by class apply a gauge figure as local flow along the river.
#   - SEPTEMBER, NOT A TIMING WINDOW. Rows 865 and 866 are held to the average September flow, and no BULK timing row
#     is September, so the segment side reads wet's September monthly mean and the gauge side a 09-01 to 09-30 window.
#   - THE GAUGE LEADS. The first result is how often September's mean runs under 1 m3/s at the Bulkley near Houston
#     (08EE003), over its record, 1981-2010 and the 13 years the source counts (1986-1998, the last 13 points of its
#     Figure 4).
#   - A DRY YEAR FROM THE REACH'S GAUGE, NOT BY BASIN SIZE. Among the BULK box's gauges of 1,000 km2 and more (lake
#     outlets left out) a dry September runs from 25 to 77 % of normal, and at 08EE003 the size class's median dry
#     year is 60 % of normal where the gauge's own is 25 % (on wet's routed flow as published, the two class 43 km of
#     the reach differently). So the flag reads the dry year at 08EE003 and reports the by-size reading beside it, as
#     a measured check of that carrier.
#   - THE PUBLISHED GAUGE METHOD, PROVED. The stations are those data/window_low_flow_gauges.csv lists under BULK
#     (wet's box around the group), the constants come from data/window_low_flow_run.csv, the release must be its
#     HYDAT release, and one published window (chinook spawning) is recomputed and must equal the tracked rows before
#     anything is written. The placement (wet::wet_station_snap()) must give the tracked snap and lake flags.
#   - FOUR OUTCOMES. A segment and source is under 1 m3/s in a normal year (September flow under 1); under it in a
#     typical year (flow times the median year's ratio under 1; a mean-based normal sits above a typical year); under
#     it only in a one-in-ten dry year (flow times the 10th percentile's ratio under 1); or clear in all three. NA
#     where the flow, or a ratio the outcome needs, is missing.
#   - FOUR READINGS, NEVER FOLDED. Ratios from the reach's gauge or from the segment's size class (upstream area from
#     wet::wet_segment_traits(); lake outlets left out); and the flow as published or scaled by one factor per source
#     (the gauge's normal September mean over that source's September flow at the gauge's segment).
#   - NO FLOW PER SEGMENT IN A TRACKED FILE. The per-segment table is written to ignored data/flow_window/; the tracked
#     reach table holds km and segments by class, and the log prints km by class and one ratio of modelled to gauged
#     flow at the gauge's segment. Both rest on modelled flow on Atlas segments (inst/NOTICE.md, "Terms not yet
#     settled").
#   - NO HOME PATH. HYDAT's release comes from tidyhydat::hy_version(); its path is never printed, and LOG= writes the
#     log through R/run_ledger.R, which drops duckdb's tempdir notice (wet reads its parts through duckdb).
#
#   - SEGMENTS WET WILL MEND (#509). A segment on its own line whose lookup polygon is coded below it publishes the
#     area at that polygon's outlet, further down the river (wet's rule; NewGraphEnvironment/wet#373 and #374 mend the
#     area and the flow in later builds). The log counts the reach's, gives each one's published area beside the
#     main-flow tree's, and reclasses the size readings at the tree's area. No tracked table reads any of it.
#
# INPUT:  data/window_low_flow_gauges.csv and data/window_low_flow_run.csv (#227); HYDAT at the run record's release
#         (HYDAT= a path, else tidyhydat's default); wet 0.14.0 or later and its published segment flows and traits
#         over HTTPS; a database holding fwapg (PG* or PGSERVICE), for the reach, the gauge snap and the main-flow
#         tree's areas.
# OUTPUT: data/segment_low_flow_gauges.csv (September at every BULK gauge), data/segment_low_flow_reach.csv (km and
#         segments by class per source, reading and kind of water), data/segment_low_flow_run.csv (the run record);
#         ignored data/flow_window/segment_low_flow.parquet (every reach segment, source and reading); the rest to the
#         log.
# RUN:    LOG=scripts/logs/flow_window/<yyyymmdd>_segment_low_flow_flag.txt Rscript data-raw/segment_low_flow_flag.R
#         (repo root, with this script committed; HYDAT= names the release's copy)
# ---------------------------------------------------------------------------
ledger <- new.env()   # its own environment, so load_all() below finds nothing it masks
sys.source(file.path("R", "run_ledger.R"), envir = ledger)
ledger$.knw_log_relaunch()   # with LOG=, runs this script again and writes its output, sanitized, to LOG
rm(ledger)
pkgload::load_all(quiet = TRUE)
options(warn = 1, width = 250)

need_m3s <- 1
# the commit of wet's research/monthly_error.md whose figures the log quotes beside the model's error at the gauge
wet_monthly_error_sha <- "593877b3ff07a8a005dd39aaf842461529ded52e"
gauge_id <- "08EE003"
bulkley_blk <- 360873822
morice_blk <- 360885316
source_years <- 1986:1998
source_count <- 7L
source_count_11 <- 9L
reach_km_range <- c(105, 130)
edge_kind <- c(`1000` = "river", `1250` = "river", `1200` = "lake", `1050` = "wetland")
cls_levels <- c("under_normal", "under_typical", "under_dry_only", "clear")

dirty <- system2("git", c("status", "--porcelain", "--", "data-raw/segment_low_flow_flag.R", "R",
                          "data/window_low_flow_gauges.csv", "data/window_low_flow_run.csv"), stdout = TRUE)
if (!is.null(attr(dirty, "status"))) stop("git status failed", call. = FALSE)
if (length(dirty)) {
  stop("commit first, so the run record's commit reproduces the run: ", paste(dirty, collapse = "; "), call. = FALSE)
}
commit <- system2("git", c("rev-parse", "HEAD"), stdout = TRUE)
cat("started:", format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC"), "\n")
cat("knowledge commit:", commit, "\n")

run227 <- utils::read.csv("data/window_low_flow_run.csv", stringsAsFactors = FALSE, colClasses = "character")
if (nrow(run227) != 1L) stop("data/window_low_flow_run.csv must hold one row", call. = FALSE)
normal_years <- seq(as.integer(sub("-.*", "", run227$normal)), as.integer(sub(".*-", "", run227$normal)))
min_normal <- as.integer(run227$min_normal)
min_p10 <- as.integer(run227$min_p10)
min_frac <- as.numeric(run227$min_frac)

hydat <- Sys.getenv("HYDAT", tidyhydat::hy_default_db())
if (!file.exists(hydat)) stop("no HYDAT database at HYDAT= or tidyhydat's default", call. = FALSE)
hydat_release <- format(as.Date(tidyhydat::hy_version(hydat)$Date[1]), "%Y-%m-%d")
if (hydat_release != run227$hydat_release) {
  stop("HYDAT release ", hydat_release, " is not the ", run227$hydat_release,
       " release data/window_low_flow_gauges.csv was written from; fetch it and name it with HYDAT=", call. = FALSE)
}
wet_version <- as.character(utils::packageVersion("wet"))
if (utils::packageVersion("wet") < "0.14.0") {
  stop("this script needs wet 0.14.0 or later, which exports the catalogue functions it calls; installed: ",
       wet_version, call. = FALSE)
}
wet_commit <- utils::packageDescription("wet")$RemoteSha
if (is.null(wet_commit) || !grepl("^[0-9a-f]{40}$", wet_commit)) {
  stop("the installed wet names no commit (install it from GitHub with pak), so the run record could not name its code",
       call. = FALSE)
}
# what the run reads from wet's published products, each named by its manifest and a digest of the parts read, and
# held to the manifest's md5s before the reads and unchanged after them: the monthly flows (wet::wet_segment_monthly()
# picks parts by drainage, so every historical part of the dataset) and the catchment tree's BULK traits, whose
# upstream areas set every segment's size class (the tree wet_segment_traits() reads by default)
catalog <- wet::wet_catalog()
traits_catalog <- wet::wet_catalog(tree = "catchment")
read_parts <- function(cat_monthly, cat_traits) {
  list(monthly = cat_monthly[cat_monthly$dataset == "discharge/fwa/v1/segment_monthly" &
                               cat_monthly$scenario == "historical", , drop = FALSE],
       traits = cat_traits[cat_traits$dataset == "catchment/fwa/v1/segment_traits" &
                             cat_traits$scenario == "historical" & cat_traits$code %in% "BULK", , drop = FALSE])
}
parts <- read_parts(catalog, traits_catalog)
if (nrow(parts$monthly) == 0L || nrow(parts$traits) != 1L) stop("the catalogues do not list the parts read",
                                                                call. = FALSE)
for (k in names(parts)) {
  v <- wet::wet_catalog_verify(parts[[k]])
  if (!all(v$ok)) stop(k, ": a part does not match its manifest: ", paste(v$key[!v$ok], v$reason[!v$ok],
                                                                          collapse = "; "), call. = FALSE)
}
digest <- vapply(parts, wet::wet_catalog_digest, character(1))
wet_built <- attr(catalog, "built")
traits_built <- attr(traits_catalog, "built")
cat("wet:", wet_version, wet_commit, "\n  monthly flows:", attr(catalog, "manifest"), "built", wet_built, ";",
    nrow(parts$monthly), "parts, digest", digest[["monthly"]], "\n  catchment tree:", attr(traits_catalog, "manifest"),
    "built", traits_built, "; BULK part, digest", digest[["traits"]], "; every part read matches its manifest",
    "\nHYDAT release:", hydat_release,
    "\nconstants from data/window_low_flow_run.csv: normal", run227$normal, "; min_normal", min_normal, "; min_p10",
    min_p10, "; min_frac", min_frac, "\n\n")

# --- the reach -----------------------------------------------------------------------------------------------------
conn <- DBI::dbConnect(RPostgres::Postgres())
sql_reach <- "
  WITH mo AS (
    SELECT DISTINCT wscode_ltree FROM whse_basemapping.fwa_stream_networks_sp WHERE blue_line_key = $2)
  SELECT s.linear_feature_id, s.edge_type, s.watershed_group_code, s.downstream_route_measure, s.length_metre
  FROM whse_basemapping.fwa_stream_networks_sp s, mo
  WHERE s.blue_line_key = $1 AND s.localcode_ltree >= mo.wscode_ltree
  ORDER BY s.downstream_route_measure, s.linear_feature_id"
n_mo <- DBI::dbGetQuery(conn, "SELECT count(DISTINCT wscode_ltree) n FROM whse_basemapping.fwa_stream_networks_sp
                               WHERE blue_line_key = $1", params = list(morice_blk))$n
if (n_mo != 1L) stop("the Morice's blue line carries ", n_mo, " watershed codes, not one", call. = FALSE)
reach <- DBI::dbGetQuery(conn, sql_reach, params = list(bulkley_blk, morice_blk))
reach$linear_feature_id <- as.integer(reach$linear_feature_id)
reach$edge_type <- as.integer(reach$edge_type)
bad_edge <- setdiff(unique(reach$edge_type), as.integer(names(edge_kind)))
if (length(bad_edge)) stop("the reach holds edge types this script does not class: ", paste(bad_edge, collapse = ", "),
                           call. = FALSE)
reach$kind <- unname(edge_kind[as.character(reach$edge_type)])
if (!all(reach$watershed_group_code == "BULK")) stop("a reach segment lies outside BULK", call. = FALSE)
if (anyDuplicated(reach$linear_feature_id)) stop("a reach segment listed twice", call. = FALSE)
sql_mouth <- "
  WITH b AS (SELECT geom FROM whse_basemapping.fwa_stream_networks_sp WHERE linear_feature_id = $1),
       mo AS (SELECT geom FROM whse_basemapping.fwa_stream_networks_sp WHERE blue_line_key = $2
              ORDER BY downstream_route_measure, linear_feature_id LIMIT 1)
  SELECT ST_Distance(ST_StartPoint(ST_GeometryN(b.geom, 1)), ST_StartPoint(ST_GeometryN(mo.geom, 1))) d FROM b, mo"
mouth_d <- DBI::dbGetQuery(conn, sql_mouth, params = list(reach$linear_feature_id[1], morice_blk))$d
if (!isTRUE(mouth_d <= 1)) stop("the reach's lowest segment starts ", round(mouth_d, 1), " m from the Morice's mouth",
                                call. = FALSE)
gap <- reach$downstream_route_measure[-1] - (reach$downstream_route_measure[-nrow(reach)] +
                                               reach$length_metre[-nrow(reach)])
if (any(abs(gap) > 0.001)) stop("the reach is not contiguous by route measure (largest gap ",
                                signif(max(abs(gap)), 3), " m)", call. = FALSE)
reach_km <- sum(reach$length_metre) / 1000
if (reach_km < reach_km_range[1] || reach_km > reach_km_range[2]) {
  stop("the reach is ", round(reach_km, 1), " km, outside ", reach_km_range[1], " to ", reach_km_range[2],
       call. = FALSE)
}
reach$km_from <- (reach$downstream_route_measure - reach$downstream_route_measure[1]) / 1000
reach$km <- reach$length_metre / 1000
cat(sprintf("reach: blue line %d above the Morice (blue line %d): %d segments, %.3f km, lowest segment %.2f m from the
  Morice's mouth\n", bulkley_blk, morice_blk, nrow(reach), reach_km, mouth_d))
for (k in c("river", "lake", "wetland")) {
  cat(sprintf("  %s: %d segments, %.3f km\n", k, sum(reach$kind == k), sum(reach$km[reach$kind == k])))
}

# the reach's segments whose area wet reads further down the river, with the main-flow tree's own area: wet's rule
# (scripts/segment_lut_area.R at wet v0.14.1), on its polygon's own line with that polygon's local code below the
# segment's
sql_below <- "
  SELECT s.linear_feature_id, t.upstream_area_ha / 100 AS area_tree_km2
  FROM whse_basemapping.fwa_stream_networks_sp s
  JOIN whse_basemapping.fwa_streams_watersheds_lut l ON l.linear_feature_id = s.linear_feature_id
  JOIN whse_basemapping.fwa_watersheds_poly w ON w.watershed_feature_id = l.watershed_feature_id
  JOIN fwapg.mainflow_tree_area t ON t.linear_feature_id = s.linear_feature_id
  WHERE s.blue_line_key = $1 AND s.blue_line_key = s.watershed_key AND s.wscode_ltree = w.wscode_ltree
    AND w.localcode_ltree < s.localcode_ltree"
below <- DBI::dbGetQuery(conn, sql_below, params = list(bulkley_blk))
below <- below[below$linear_feature_id %in% reach$linear_feature_id, , drop = FALSE]
if (anyDuplicated(below$linear_feature_id)) stop("a segment has two lookup polygons or tree areas", call. = FALSE)
if (anyNA(below$area_tree_km2)) stop("a segment on the main-flow tree has no area there", call. = FALSE)

# --- the gauges and their snap -------------------------------------------------------------------------------------
g227 <- utils::read.csv("data/window_low_flow_gauges.csv", stringsAsFactors = FALSE,
                        colClasses = c(station_number = "character"))
g227 <- g227[g227$watershed_group_code == "BULK", , drop = FALSE]
st <- unique(g227[c("station_number", "station_name", "lon", "lat", "drainage_area_gross_km2", "snap_accepted",
                    "lake")])
st <- st[order(st$station_number, method = "radix"), , drop = FALSE]
if (anyDuplicated(st$station_number)) stop("a BULK gauge carries two descriptions in the tracked table", call. = FALSE)
if (!gauge_id %in% st$station_number) stop(gauge_id, " is not listed under BULK", call. = FALSE)
snap <- wet::wet_station_snap(conn, st[c("station_number", "lon", "lat", "drainage_area_gross_km2")])
DBI::dbDisconnect(conn)
snap <- snap[match(st$station_number, snap$station_number), , drop = FALSE]
snap_lake <- snap$lake
snap_lake[!snap$accepted] <- NA
snap_same <- identical(as.logical(snap$accepted), as.logical(st$snap_accepted)) &&
  identical(as.logical(snap_lake), as.logical(st$lake))
if (!snap_same) {
  stop("the snap does not give the tracked table's snap and lake flags", call. = FALSE)
}
st$on_reach <- snap$accepted & snap$linear_feature_id %in% reach$linear_feature_id
gauge_seg <- snap$linear_feature_id[st$station_number == gauge_id]
if (!isTRUE(st$on_reach[st$station_number == gauge_id])) {
  stop(gauge_id, "'s snap is not accepted on a reach segment", call. = FALSE)
}
gauge_area <- st$drainage_area_gross_km2[st$station_number == gauge_id]
traits <- wet::wet_segment_traits(reach$linear_feature_id, groups = "BULK", catalog = traits_catalog)
if (!identical(as.integer(traits$linear_feature_id), reach$linear_feature_id)) {
  stop("wet's traits are not in the reach's order", call. = FALSE)
}
reach$area_km2 <- 10^traits$log_area
reach$trait_status <- traits$trait_status
# both areas wet's, from the Atlas (HYDAT's gross area is another measure: 2,319 km2 against the Atlas's 2,315 at the
# reach's foot)
gauge_seg_area <- reach$area_km2[match(gauge_seg, reach$linear_feature_id)]
if (!isTRUE(reach$area_km2[1] >= gauge_seg_area)) {
  stop("the reach's lowest segment drains ", signif(reach$area_km2[1], 4), " km2, under the ",
       signif(gauge_seg_area, 4), " km2 of ", gauge_id, "'s segment", call. = FALSE)
}
cat(sprintf("\ngauges under BULK in data/window_low_flow_gauges.csv: %d; snapped as tracked; on the reach: %s\n",
            nrow(st), paste(st$station_number[st$on_reach], collapse = ", ")))
cat(sprintf(paste("%s snaps %.1f km above the Morice, to a segment draining %.0f km2 (HYDAT's gross area %.0f km2);",
                  "the reach's lowest segment drains %.0f km2\n"), gauge_id,
            reach$km_from[match(gauge_seg, reach$linear_feature_id)], gauge_seg_area, gauge_area, reach$area_km2[1]))

# --- approved days and the window summary --------------------------------------------------------------------------
daily <- wet::wet_station_daily(st$station_number, hydat = hydat, sources = "hydat")
if (any(daily$status != "approved")) stop("a day that is not approved came back from HYDAT", call. = FALSE)
cat("days of approved flow:", nrow(daily), "at", length(unique(daily$station_number)), "stations\n")

window_years <- function(start, end) {
  win <- data.frame(window = paste(start, end, sep = "|"), start = start, end = end)
  ws <- wet::wet_window_stats(daily, windows = win, stats = "mean", min_frac = min_frac)
  ws <- ws[ws$variable == "q_mean", , drop = FALSE]
  out <- data.frame(station_number = ws$station_number, year = as.integer(ws$year), q_mean = ws$value)
  out[order(out$station_number, out$year, method = "radix"), , drop = FALSE]
}
pct <- function(x, n) 100 * x / n
q10 <- function(x) if (sum(!is.na(x)) >= min_p10) stats::quantile(x, 0.1, na.rm = TRUE, names = FALSE) else NA_real_
med <- function(x) if (any(!is.na(x))) stats::median(x, na.rm = TRUE) else NA_real_
# as data-raw/window_low_flow.R summarises the window mean, with the 10th percentile over the normal window-years
# alone beside it
summarise_window <- function(yr) {
  do.call(rbind, lapply(split(yr, yr$station_number), function(x) {
    nm <- x$year %in% normal_years
    n_normal <- sum(nm & !is.na(x$q_mean))
    normal_mean <- if (n_normal >= min_normal) mean(x$q_mean[nm], na.rm = TRUE) else NA_real_
    r1 <- pct(x$q_mean, normal_mean)
    p10_normal <- NA_real_
    if (n_normal >= min_normal) p10_normal <- stats::quantile(r1[nm], 0.1, na.rm = TRUE, names = FALSE)
    data.frame(station_number = x$station_number[1], n_years = sum(!is.na(x$q_mean)), n_normal = n_normal,
               first_year = min(x$year), last_year = max(x$year), normal_mean = normal_mean,
               mean_pct_of_normal_mean_median = med(r1), mean_pct_of_normal_mean_p10 = q10(r1),
               mean_pct_of_normal_mean_p10_1981_2010 = p10_normal)
  }))
}

# --- known answer: chinook spawning at BULK's gauges must equal the tracked rows ----------------------------------
ka <- summarise_window(window_years("08-01", "09-15"))
tr <- g227[g227$species_code == "CH" & g227$life_stage == "spawning", , drop = FALSE]
tr <- tr[match(ka$station_number, tr$station_number), , drop = FALSE]
if (anyNA(tr$station_number) || nrow(ka) != nrow(st)) stop("the known answer's gauges are not the tracked ones",
                                                           call. = FALSE)
same <- function(a, b) identical(is.na(a), is.na(b)) && all(a[!is.na(a)] == b[!is.na(b)])
checks <- c(n_years = same(ka$n_years, tr$n_years), last_year = same(ka$last_year, tr$last_year),
            n_normal = same(ka$n_normal, tr$n_normal),
            normal_mean = same(signif(ka$normal_mean, 6), tr$normal_mean),
            median = same(round(ka$mean_pct_of_normal_mean_median, 2), tr$mean_pct_of_normal_mean_median),
            p10 = same(round(ka$mean_pct_of_normal_mean_p10, 2), tr$mean_pct_of_normal_mean_p10))
if (!all(checks)) {
  stop("chinook spawning does not reproduce data/window_low_flow_gauges.csv: ",
       paste(names(checks)[!checks], collapse = ", "), call. = FALSE)
}
cat(sprintf("known answer: chinook spawning (08-01 to 09-15) at %d gauges equals the tracked rows (%d with %s)\n",
            nrow(ka), sum(is.na(ka$mean_pct_of_normal_mean_p10)), "no dry year"))

# --- September at every gauge --------------------------------------------------------------------------------------
sep_yr <- window_years("09-01", "09-30")
sep <- summarise_window(sep_yr)
sep <- merge(st[c("station_number", "station_name", "drainage_area_gross_km2", "lake", "snap_accepted", "on_reach")],
             sep, by = "station_number", all.x = TRUE, sort = FALSE)
sep <- sep[order(sep$station_number, method = "radix"), , drop = FALSE]
rownames(sep) <- NULL
few <- is.na(sep$n_normal) | sep$n_normal < min_normal
cols_fig <- c("normal_mean", "mean_pct_of_normal_mean_median", "mean_pct_of_normal_mean_p10",
              "mean_pct_of_normal_mean_p10_1981_2010")
sep[few, cols_fig] <- NA
cat(sprintf("\nSeptember (09-01 to 09-30): %d gauges, %d with %d or more normal Septembers, %d of them with %s\n",
            nrow(sep), sum(!few), min_normal, sum(!is.na(sep$mean_pct_of_normal_mean_p10)), "a dry year"))
gs <- sep[sep$station_number == gauge_id, , drop = FALSE]
if (is.na(gs$normal_mean) || is.na(gs$mean_pct_of_normal_mean_p10)) {
  stop(gauge_id, " has no September normal or dry year", call. = FALSE)
}
cat(sprintf("%s: %d Septembers (%d to %d), %d of them normal; normal September mean %.3f m3/s; median year %.1f %%,
  dry year %.1f %% of it (over the normal Septembers alone %.1f %%)\n", gauge_id, gs$n_years, gs$first_year,
            gs$last_year, gs$n_normal, gs$normal_mean, gs$mean_pct_of_normal_mean_median,
            gs$mean_pct_of_normal_mean_p10, gs$mean_pct_of_normal_mean_p10_1981_2010))

# --- the need at the gauge -----------------------------------------------------------------------------------------
gy <- sep_yr[sep_yr$station_number == gauge_id & !is.na(sep_yr$q_mean), , drop = FALSE]
span <- function(label, yrs) {
  x <- gy[gy$year %in% yrs, , drop = FALSE]
  cat(sprintf("  %s: %d Septembers kept of %d years; under %g m3/s in %d; at or under 1.1 m3/s in %d\n", label,
              nrow(x), length(yrs), need_m3s, sum(x$q_mean < need_m3s), sum(x$q_mean <= 1.1)))
}
cat("\nSeptember's mean flow at", gauge_id, "against the need\n")
span(sprintf("whole record (%d to %d)", min(gy$year), max(gy$year)), min(gy$year):max(gy$year))
span(paste(range(normal_years), collapse = " to "), normal_years)
span(sprintf("the source's 13 years (%d to %d; it counts %d under 1 and %d at or under 1.1)", min(source_years),
             max(source_years), source_count, source_count_11), source_years)
fig <- gy[gy$year %in% 1980:1998, , drop = FALSE]
cat("  1980 to 1998, the span of the source's Figure 4 (year: m3/s):",
    paste(sprintf("%d: %.2f", fig$year, fig$q_mean), collapse = "; "), "\n")
fb <- wet::wet_window_stats(daily[daily$station_number == gauge_id, , drop = FALSE],
                            windows = data.frame(window = "sep", start = "09-01", end = "09-30"),
                            stats = "frac_below", threshold = need_m3s, min_frac = min_frac)
fb <- fb$value[fb$variable == "q_frac_below"]
cat(sprintf("  share of September days under %g m3/s: median year %.2f, 90th percentile %.2f (%d Septembers)\n",
            need_m3s, stats::median(fb), stats::quantile(fb, 0.9, names = FALSE), length(fb)))

# --- by basin size: the tracked chinook spawning medians, then September ------------------------------------------
size_class <- function(a) {
  as.character(cut(a, c(0, 100, 1000, Inf), right = FALSE, labels = c("<100", "100-1000", ">=1000")))
}
spread <- function(x, keys) {
  x <- x[!(x$lake %in% TRUE), , drop = FALSE]
  x$size_km2 <- size_class(x$drainage_area_gross_km2)
  do.call(rbind, lapply(split(x, x[c(keys, "size_km2")], drop = TRUE, lex.order = TRUE), function(s) {
    v <- s$mean_pct_of_normal_mean_p10
    q <- if (any(!is.na(v))) stats::quantile(v, c(0, 0.25, 0.5, 0.75, 1), na.rm = TRUE, names = FALSE) else rep(NA, 5)
    data.frame(s[1, c(keys, "size_km2")], gauges = nrow(s), gauges_p10 = sum(!is.na(v)),
               lowest = round(q[1], 2), q1 = round(q[2], 2), median = round(q[3], 2), q3 = round(q[4], 2),
               highest = round(q[5], 2))
  }))
}
g227_all <- utils::read.csv("data/window_low_flow_gauges.csv", stringsAsFactors = FALSE,
                            colClasses = c(station_number = "character"))
keys_w <- c("watershed_group_code", "species_code", "life_stage", "start", "end")
sp227 <- spread(g227_all, keys_w)
sp227 <- sp227[order(sp227$watershed_group_code, sp227$species_code, sp227$start,
                     match(sp227$size_km2, c("<100", "100-1000", ">=1000")), method = "radix"), , drop = FALSE]
chs <- sp227[sp227$species_code == "CH" & sp227$life_stage == "spawning" &
               sp227$watershed_group_code %in% c("BULK", "MORR"), , drop = FALSE]
if (!identical(round(chs$median), c(26, 61, 71, 34, 56, 62))) {
  stop("the chinook spawning medians by size are not the six research/window_low_flow.md prints", call. = FALSE)
}
cat("\nevery gauge in a group's box but lake outlets, by gross drainage area (km2): each gauge's dry year (10th",
    "percentile of its window means, % of its normal window mean), its spread over the class's gauges with one",
    "(gauges_p10); from data/window_low_flow_gauges.csv; the chinook spawning medians are the six",
    "research/window_low_flow.md prints\n")
print(sp227, row.names = FALSE)
sp_sep <- spread(cbind(watershed_group_code = "BULK", sep), "watershed_group_code")
sp_sep <- sp_sep[order(match(sp_sep$size_km2, c("<100", "100-1000", ">=1000"))), , drop = FALSE]
cat("\nSeptember in BULK's box, the same\n")
print(sp_sep, row.names = FALSE)
sepn <- sep[!(sep$lake %in% TRUE), , drop = FALSE]
sepn$size_km2 <- size_class(sepn$drainage_area_gross_km2)
size_ratio <- do.call(rbind, lapply(split(sepn, sepn$size_km2), function(s) {
  data.frame(size_km2 = s$size_km2[1], r_med = med(s$mean_pct_of_normal_mean_median) / 100,
             r_dry = med(s$mean_pct_of_normal_mean_p10) / 100)
}))
size_ratio <- size_ratio[order(match(size_ratio$size_km2, c("<100", "100-1000", ">=1000"))), , drop = FALSE]
cat("September ratios by size class (median over the class's gauges of each gauge's median year and dry year, as",
    "fractions of normal):\n")
print(size_ratio, row.names = FALSE)

# --- the segment side: September on every reach segment -----------------------------------------------------------
sm <- wet::wet_segment_monthly(NULL, reach$linear_feature_id, groups = "BULK", catalog = catalog)
sm <- sm[sm$month == 9L, , drop = FALSE]
# after the reads: the parts still match the manifest read first (a republish overwrites them in place, under the
# same keys), and the manifests list the same parts
for (k in names(parts)) {
  v <- wet::wet_catalog_verify(parts[[k]])
  if (!all(v$ok)) stop(k, ": a part changed while this run read it; run it again", call. = FALSE)
}
after <- read_parts(wet::wet_catalog(attr(catalog, "manifest")), wet::wet_catalog(attr(traits_catalog, "manifest")))
if (!identical(vapply(after, wet::wet_catalog_digest, character(1)), digest)) {
  stop("wet republished a product while this run read it; run it again", call. = FALSE)
}
sources <- c("pcic_routed", "wet_balance")
if (nrow(sm) != nrow(reach) * length(sources) || !setequal(unique(sm$source), sources)) {
  stop("September rows are not the reach's segments times two sources", call. = FALSE)
}
seg <- do.call(rbind, lapply(sources, function(s) {
  x <- sm[sm$source == s, , drop = FALSE]
  x <- x[match(reach$linear_feature_id, x$linear_feature_id), , drop = FALSE]
  data.frame(reach[c("linear_feature_id", "edge_type", "kind", "km_from", "km", "area_km2", "trait_status")],
             source = s, q_sep = x$q_m3s)
}))
cat(sprintf("\nSeptember on the reach: %s\n", paste(vapply(sources, function(s) {
  sprintf("%s %d of %d segments with flow", s, sum(!is.na(seg$q_sep[seg$source == s])), nrow(reach))
}, character(1)), collapse = "; ")))
odd <- reach$linear_feature_id[reach$trait_status != "own" | is.na(reach$trait_status)]
odd_status <- paste(unique(reach$trait_status[reach$linear_feature_id %in% odd]), collapse = ", ")
cat("segments whose trait_status is not own (their size class reads wet's area as given):",
    if (length(odd)) paste0(length(odd), " (", odd_status, ")") else "none", "\n")

# --- model against the gauge ---------------------------------------------------------------------------------------
at_gauge <- vapply(sources, function(s) seg$q_sep[seg$source == s & seg$linear_feature_id == gauge_seg], numeric(1))
factor_s <- gs$normal_mean / at_gauge
cat(sprintf("\nmodel against the gauge at %s's segment: September flow over the gauge's normal September mean, %s\n",
            gauge_id, paste(sprintf("%s %.2f", sources, at_gauge / gs$normal_mean), collapse = "; ")))
cat(sprintf("  the gauge's normal is over its %d normal Septembers; the model's over 1981-2010\n", gs$n_normal))
cat("  beside wet's research/monthly_error.md at", wet_monthly_error_sha,
    "(province-wide, at wet's calibration gauges): routed PCIC +17 % in July-August, high there in every size class",
    "(+11 to +33 %); the balance +14 to +33 % by season under 100 km2; it gives no September mean error\n")

# --- the flag ------------------------------------------------------------------------------------------------------
# a ratio is a fraction of normal; outcomes in order, each read only when the one before it is not met
flow_class <- function(q, r_med, r_dry) {
  out <- rep(NA_character_, length(q))
  out[!is.na(q) & q < need_m3s] <- cls_levels[1]
  m <- q * r_med
  i <- !is.na(q) & q >= need_m3s & !is.na(m)
  out[i & m < need_m3s] <- cls_levels[2]
  d <- q * r_dry
  j <- i & m >= need_m3s & !is.na(d)
  out[j & d < need_m3s] <- cls_levels[3]
  out[j & d >= need_m3s] <- cls_levels[4]
  out
}
# one row per outcome (1-4); a flow of exactly 1 is not under the need (5); a typical product of exactly 1 is not
# under it (6) nor a dry one (7); a flow under 1 needs no ratio (8); an NA flow (9), and an NA ratio the outcome
# needs (10, 11), give NA
test <- data.frame(q =     c(0.5, 1.2, 2,   3,   1,   2,    4,    0.5, NA,  1.5, 1.5),
                   r_med = c(0.5, 0.5, 0.6, 0.6, 0.6, 0.5,  0.5,  NA,  0.5, NA,  0.8),
                   r_dry = c(0.2, 0.2, 0.3, 0.4, 0.3, 0.25, 0.25, NA,  0.2, 0.2, NA),
                   want = c("under_normal", "under_typical", "under_dry_only", "clear", "under_typical",
                            "under_dry_only", "clear", "under_normal", NA, NA, NA))
got <- flow_class(test$q, test$r_med, test$r_dry)
if (!identical(got, test$want)) stop("the class function fails its made-up frame", call. = FALSE)
cat("\nthe class function passes its made-up frame (one row per outcome, a flow of 1, products of 1, NA flow, NA",
    "ratios)\n")

r_gauge <- c(r_med = gs$mean_pct_of_normal_mean_median / 100, r_dry = gs$mean_pct_of_normal_mean_p10 / 100)
seg$size_km2 <- size_class(seg$area_km2)
seg$r_med_size <- size_ratio$r_med[match(seg$size_km2, size_ratio$size_km2)]
seg$r_dry_size <- size_ratio$r_dry[match(seg$size_km2, size_ratio$size_km2)]
seg$q_sep_scaled <- seg$q_sep * unname(factor_s[seg$source])
seg$class_gauge_published <- flow_class(seg$q_sep, r_gauge[["r_med"]], r_gauge[["r_dry"]])
seg$class_size_published <- flow_class(seg$q_sep, seg$r_med_size, seg$r_dry_size)
seg$class_gauge_scaled <- flow_class(seg$q_sep_scaled, r_gauge[["r_med"]], r_gauge[["r_dry"]])
seg$class_size_scaled <- flow_class(seg$q_sep_scaled, seg$r_med_size, seg$r_dry_size)
readings <- c(gauge_published = "class_gauge_published", size_published = "class_size_published",
              gauge_scaled = "class_gauge_scaled", size_scaled = "class_size_scaled")

# --- tables --------------------------------------------------------------------------------------------------------
changes <- function(cl) {
  cl[is.na(cl)] <- "not_classed"
  sum(cl[-1] != cl[-length(cl)])
}
reach_rows <- list()
for (s in sources) for (rd in names(readings)) for (k in c("all", "river", "lake", "wetland")) {
  x <- seg[seg$source == s, , drop = FALSE]
  cl <- x[[readings[[rd]]]]
  keep <- if (k == "all") rep(TRUE, nrow(x)) else x$kind == k
  row <- data.frame(source = s, reading = rd, kind = k, segments = sum(keep), km = round(sum(x$km[keep]), 3))
  for (c0 in cls_levels) {
    row[[paste0("km_", c0)]] <- round(sum(x$km[keep & cl %in% c0]), 3)
    row[[paste0("segments_", c0)]] <- sum(keep & cl %in% c0)
  }
  row$km_not_classed <- round(sum(x$km[keep & is.na(cl)]), 3)
  row$segments_not_classed <- sum(keep & is.na(cl))
  row$class_changes_upstream <- if (k == "all") changes(cl) else NA_integer_
  if (abs(sum(x$km[keep]) - sum(x$km[keep & !is.na(cl)]) - sum(x$km[keep & is.na(cl)])) > 1e-9) {
    stop("km do not sum", call. = FALSE)
  }
  reach_rows[[length(reach_rows) + 1L]] <- row
}
reach_tab <- do.call(rbind, reach_rows)
km_cols <- c(paste0("km_", cls_levels), "km_not_classed")
all_rows <- reach_tab[reach_tab$kind == "all", , drop = FALSE]
if (any(abs(rowSums(all_rows[km_cols]) - reach_km) > 0.01)) {
  stop("a source and reading's km do not sum to the reach's length", call. = FALSE)
}
cat("\nkm by class over the whole reach, per source and reading (gauge = ratios from", gauge_id, "; size = from the",
    "segment's size class; published = wet's flow; scaled = times the gauge's normal over the source at its segment)\n")
print(all_rows[c("source", "reading", km_cols, "class_changes_upstream")], row.names = FALSE)

cat("\nkm in each class per 10 km above the Morice's mouth (n = under_normal, t = under_typical, d = under_dry_only,",
    "c = clear, - = not classed)\n")
edges <- seq(0, ceiling(reach_km / 10) * 10, by = 10)
overlap <- function(a, b, lo, hi) pmax(0, pmin(b, hi) - pmax(a, lo))
for (s in sources) {
  x <- seg[seg$source == s, , drop = FALSE]
  cat(" ", s, "\n")
  for (b in seq_len(length(edges) - 1L)) {
    ov <- overlap(x$km_from, x$km_from + x$km, edges[b], edges[b + 1L])
    cells <- vapply(names(readings), function(rd) {
      cl <- x[[readings[[rd]]]]
      v <- c(vapply(cls_levels, function(c0) sum(ov[cl %in% c0]), numeric(1)), sum(ov[is.na(cl)]))
      paste(sprintf("%s%.1f", c("n", "t", "d", "c", "-"), v), collapse = " ")
    }, character(1))
    cat(sprintf("    %3d-%3d km | %s\n", edges[b], edges[b + 1L], paste(sprintf("%s: %s", names(readings), cells),
                                                                        collapse = " | ")))
  }
}
cat("\nkm that change class between the gauge and size-class ratios (a class against not classed counts)\n")
for (s in sources) for (f in c("published", "scaled")) {
  x <- seg[seg$source == s, , drop = FALSE]
  a <- x[[paste0("class_gauge_", f)]]
  b <- x[[paste0("class_size_", f)]]
  a[is.na(a)] <- "-"
  b[is.na(b)] <- "-"
  cat(sprintf("  %s, %s flow: %.3f km\n", s, f, sum(x$km[a != b])))
}

# --- the segments wet's later builds will change -------------------------------------------------------------------
i <- which(reach$linear_feature_id %in% below$linear_feature_id)
area_tree <- reach$area_km2
area_tree[i] <- below$area_tree_km2[match(reach$linear_feature_id[i], below$linear_feature_id)]
size_tree <- size_class(area_tree)
size_published <- size_class(reach$area_km2)
cat(sprintf(paste("\nreach segments on their own line whose lookup polygon is coded below them, so wet reads their",
                  "area further down the river: %d, %.3f km; in another size class at the main-flow tree's area: %d\n"),
            length(i), sum(reach$km[i]), sum(size_published[i] != size_tree[i], na.rm = TRUE)))
print(data.frame(linear_feature_id = reach$linear_feature_id[i], km_above_morice = round(reach$km_from[i], 1),
                 km = round(reach$km[i], 3), area_published_km2 = round(reach$area_km2[i], 1),
                 area_tree_km2 = round(area_tree[i], 1), size_published = size_published[i],
                 size_tree = size_tree[i]), row.names = FALSE)
cat("km that change class when the size class takes the tree's area (the gauge readings read no size class)\n")
for (s in sources) for (f in c("published", "scaled")) {
  x <- seg[seg$source == s, , drop = FALSE]
  k <- match(x$linear_feature_id, reach$linear_feature_id)
  a <- x[[paste0("class_size_", f)]]
  b <- flow_class(x[[if (f == "published") "q_sep" else "q_sep_scaled"]],
                  size_ratio$r_med[match(size_tree[k], size_ratio$size_km2)],
                  size_ratio$r_dry[match(size_tree[k], size_ratio$size_km2)])
  a[is.na(a)] <- "-"
  b[is.na(b)] <- "-"
  cat(sprintf("  %s, %s flow: %.3f km\n", s, f, sum(x$km[a != b])))
}

# --- write ---------------------------------------------------------------------------------------------------------
gauge_out <- sep
gauge_out$normal_mean <- signif(gauge_out$normal_mean, 6)
for (k in grep("_pct_of_", names(gauge_out), value = TRUE)) gauge_out[[k]] <- round(gauge_out[[k]], 2)
utils::write.csv(gauge_out, "data/segment_low_flow_gauges.csv", row.names = FALSE, na = "")
utils::write.csv(reach_tab, "data/segment_low_flow_reach.csv", row.names = FALSE, na = "")
utils::write.csv(data.frame(knowledge_commit = commit, wet_version = wet_version, wet_commit = wet_commit,
                            wet_catalog = attr(catalog, "manifest"), wet_catalog_built = wet_built,
                            wet_monthly_parts_digest = digest[["monthly"]],
                            wet_traits_catalog = attr(traits_catalog, "manifest"),
                            wet_traits_catalog_built = traits_built, wet_traits_part_digest = digest[["traits"]],
                            hydat_release = hydat_release, need_m3s = need_m3s,
                            window = "09-01..09-30", gauge = gauge_id, reach_blue_line_key = bulkley_blk,
                            above_blue_line_key = morice_blk, reach_segments = nrow(reach),
                            reach_km = round(reach_km, 3), normal = run227$normal, min_normal = min_normal,
                            min_p10 = min_p10, min_frac = min_frac),
                 "data/segment_low_flow_run.csv", row.names = FALSE, na = "")
fs::dir_create("data/flow_window")
arrow::write_parquet(seg, "data/flow_window/segment_low_flow.parquet")
cat("\nwrote data/segment_low_flow_gauges.csv", nrow(gauge_out), "rows; data/segment_low_flow_reach.csv",
    nrow(reach_tab), "rows; data/segment_low_flow_run.csv; data/flow_window/segment_low_flow.parquet", nrow(seg),
    "rows\nfinished:", format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC"), "\n")
