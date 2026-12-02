# data-raw/sample_site_gradient_check.R
# ---------------------------------------------------------------------------
# How closely does the gradient every habitat rule reads follow the channel slope crews measured at stream inventory
# sample sites? Issue #317, the gradient track's (#70) third field check, after #121's FDIS electrofishing sites
# (data-raw/site_gradient_check.R) and #235's PSCIS crossings (data-raw/pscis_gradient_check.R). The published rules
# read each full-network segment through its minimal parent's gradient (link#444, since 2026-11-13); the full
# network's own segment and the whole Atlas line's gradient are read beside it. Nothing here changes the gradient a
# rule reads.
#
# WHAT IS MEASURED: the Province's Stream Inventory Sample Sites layer (WHSE_FISH.FISS_STREAM_SAMPLE_SITES_SP, Open
# Government Licence - British Columbia), one row per site survey from three source databases (FDIS, FHIIP, RAB).
# `GRADIENT` is the site card's "Gradient %": "The slope, or rate of vertical drop per unit of length, of the channel
# bed", measured "at a minimum of two sites along the sample site over as long a distance as possible" and recorded to
# the nearest 0.5 % (RISC 2008, Reconnaissance (1:20,000) Fish and Fish Habitat Inventory: Site Card Field Guide,
# pp. 13-14; `ministryofenvironment2008Reconnaissance1`). The layer carries no method code. The site's UTM is "at the
# downstream end of the site" (p. 8), and the site runs upstream from it for `SURVEYED_LENGTH` m, at least 100 m on a
# stream under 10 m wide (p. 8). So a site is compared with the segment its downstream end starts in: the one
# knw_link_place() gives (a segment starting from 1 m below to 5 m above the point, else the one containing it).
# Values below 0 or above 100 are dropped (FDIS's sentinel rule); 0 is kept as a zero pair.
# Beside them, the workbook slice (2001-2021, mostly 2006 on): the FISS submission workbooks' Step 4 "Average
# Gradient (%)" (0220's average_gradient_percent, in percent since #34), on the template's site card, from the five
# harvested groups.
#
# FDIS: the layer and the FDIS export are two cuts of the same database, and the export is electrofishing only, so a
# layer site that is an FDIS visit was compared by #121. A site is the same survey as an FDIS visit when it has the
# same date and lies within 100 m (the layer's survey ids do not join the export's keys); the main comparison is the
# sites that are not, and the matched ones show how closely the two cuts agree on one survey. A workbook site is
# matched to the layer and to FDIS the same way; the layer also holds workbook surveys with no date, so an undated
# layer site within 100 m carrying the workbook's gradient is the same record. Undated layer sites stay out of the
# main comparison, so the workbook slice is every workbook site, dated, and adds no site twice.
#
# PLACEMENT: FDIS's (#91), as scripts/0230-fdis-load.R runs it (fresh::frs_point_snap(), 500 m, edge type 6010 left
# out): the nearest stream, and each 20k stream the site's 1:50k NEW_WATERSHED_CODE names through
# fwa_streams_20k_50k as a per-point hint; knw_fdis_place() takes the nearest named stream within 500 m ("confirmed"),
# else the nearest within 200 m. The snap block is 0230's, copied here so the published loader stays as it is. A
# workbook site carries no 1:50k code, so it is placed on the nearest stream only. The layer's GIS UTM is used (every
# row has one; 20,841 also carry a field UTM).
#
# METHOD: on the full network (`fresh_default`), knw_link_place() gives the site's segment; its published gradient is
# its minimal parent's (knw_parent_read()); a direct placement on `fresh_default_minimal` and the Atlas line's
# gradient are set beside it. Agreement is knw_gradient_agree() (#121's statistics) with GRADIENT / 100, on the
# tuning's stream branch (knw_tune_run()'s `edge_stream`, no river, lake, wetland or manmade polygon), by stratum; a
# stratum under 30 pairs prints its count only (set before the run). Distance above a large river: knw_link_walks()
# from the site on `pick`, 1 and 3 m3/s. Coverage: the
# site's surveyed length over the length of the minimal parent segment whose gradient is published. Flips at each published gradient limit over the key's groups
# (data/thresholds_groups.csv), sites whose segment is accessible to the species.
#
# INPUT:  the catalogue layer, read with bcdata and held to the WFS's own count (or LAYER_RDS=<a saved read>);
#         data/<wsg>/fiss_sites_<wsg>_all.csv (0220); data/fdis/build/sites.rds (0230); a database holding
#         `fresh_default` (run 20261103_163715-269b585a), `fresh_default_minimal` (the run data/thresholds.csv names),
#         whse_basemapping, wet's `discharge` and the walk cache (PG* env vars or PGSERVICE); data/thresholds.csv,
#         data/thresholds_groups.csv, data/tune/<key>_tune.csv, data/tune/CH_rear_grades_record.csv
# OUTPUT: scripts/logs/habitat/<yyyymmdd>_sample_site_gradient_check.txt (aggregates only); the layer as read and the
#         per-site table to the ignored data/sample_site_gradient/. The walks add rows to the shared walk cache.
# RUN:    PGSERVICE=<entry> Rscript data-raw/sample_site_gradient_check.R   (repo root, on the database's host)
# ---------------------------------------------------------------------------
suppressMessages({ library(dplyr); library(readr); library(sf); library(purrr) })
pkgload::load_all(quiet = TRUE)
options(warn = 1)
sf::sf_use_s2(FALSE)

layer <- "WHSE_FISH.FISS_STREAM_SAMPLE_SITES_SP"
schema_full <- "fresh_default"
schema_min <- "fresh_default_minimal"
run_full <- "20261103_163715-269b585a"                       # #145's full build, the parent table's
grad_keep <- function(x) !is.na(x) & x >= 0 & x <= 100        # FDIS's sentinel rule; a zero is a reading
same_m <- 100                                                # same survey: same date and within this
snap_search <- 500                                           # 0230's frs_point_snap() tolerance
snap_limit <- 200                                            # 0230's limit for a pick no 1:50k code confirms
snap_limit_code <- 500                                       # 0230's limit for a pick on a stream the code names
snap_edges_excluded <- 6010L                                 # 0230's
snap_bands <- c(0, 25, 50, 100, 200, 500)                    # 0230's bands
min_pairs <- 30                                              # a stratum under this prints its count only
len_breaks <- c(0, 50, 100, 200, Inf)
era_breaks <- c(-Inf, 1995, 2000, 2005, Inf)
dist_breaks <- c(-Inf, 250, 1000, 2000, Inf)
q_walk <- c(1, 3)                                            # the published near-river exceptions' sizes
ladder <- eval(formals(knw_tune_grid)$grid_grad)
edge_stream <- eval(formals(knw_tune_run)$edge_stream)
coverage_breaks <- c(0, 0.05, 0.1, 0.25, 0.5, 1, Inf)        # share of the published segment surveyed
parent_len_breaks <- c(0, 250, 500, 1000, 2000, 4000, Inf)   # the published segment's length, m
day <- format(Sys.time(), "%Y%m%d", tz = "UTC")
dir_out <- "data/sample_site_gradient"
path_txt <- .knw_free_path(file.path("scripts/logs/habitat", paste0(day, "_sample_site_gradient_check.txt")))
path_csv <- file.path(dir_out, paste0(day, "_sample_site_gradient.csv"))
log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }
block <- function(title, x) {
  log_lines <<- c(log_lines, "", paste("##", title), capture.output(print(as.data.frame(x), row.names = FALSE)))
}
pct <- function(a, b) sprintf("%d of %d (%.1f %%)", as.integer(a), as.integer(b), 100 * a / b)
num <- function(x) suppressWarnings(as.numeric(x))

# ---- what ran ------------------------------------------------------------------------------------------------------
git_out <- function(args) {
  out <- suppressWarnings(system2("git", args, stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(args, collapse = " "), " failed", call. = FALSE)
  out
}
head_sha <- substr(git_out(c("rev-parse", "HEAD")), 1, 7)
dirty <- git_out(c("status", "--porcelain", "--", "data-raw/sample_site_gradient_check.R", "R",
                   "data/thresholds.csv", "data/thresholds_groups.csv", "data/tune"))
if (length(dirty)) head_sha <- paste0(head_sha, " with uncommitted changes to ", paste(trimws(dirty), collapse = ", "))
say("Stream inventory sample-site gradient against link's gradient, knowledge#317, knowledge %s; link %s, fresh %s.",
    head_sha, utils::packageVersion("link"), utils::packageVersion("fresh"))

# ---- the layer -----------------------------------------------------------------------------------------------------
wfs_hits <- function(cql = NULL) {
  u <- paste0("https://openmaps.gov.bc.ca/geo/pub/wfs?service=WFS&version=2.0.0&request=GetFeature&typeNames=", layer,
              "&resultType=hits", if (is.null(cql)) "" else paste0("&CQL_FILTER=", curl::curl_escape(cql)))
  r <- curl::curl_fetch_memory(u)
  m <- regmatches(rawToChar(r$content), regexpr("numberMatched=\"[0-9]+\"", rawToChar(r$content)))
  if (r$status_code != 200 || !length(m)) stop("the WFS gave no count for ", layer, " (HTTP ", r$status_code, ")",
                                               call. = FALSE)
  as.integer(gsub("[^0-9]", "", m))
}
layer_rds <- Sys.getenv("LAYER_RDS", "")
if (nzchar(layer_rds)) {
  ly <- readRDS(layer_rds)
  say("Layer: %s as saved in %s: %d rows of %s with a gradient (the WFS's own counts), read %s.", layer, layer_rds,
      nrow(ly), format(attr(ly, "rows_all")), attr(ly, "read_at"))
} else {
  n_all <- wfs_hits()
  n_grad <- wfs_hits("GRADIENT IS NOT NULL")
  ly <- bcdata::bcdc_query_geodata(layer) |>
    bcdata::filter(!is.na(GRADIENT)) |>
    bcdata::collect() |>
    sf::st_drop_geometry() |>
    tibble::as_tibble()
  # the BC WFS caps an un-paged read at 10,000 and still answers 200: hold the read to the server's own count
  if (nrow(ly) != n_grad) stop("read ", nrow(ly), " rows with a gradient; the WFS counts ", n_grad, call. = FALSE)
  attr(ly, "read_at") <- format(Sys.time(), "%Y-%m-%d %H:%M UTC", tz = "UTC")
  attr(ly, "rows_all") <- n_all
  dir.create(dir_out, showWarnings = FALSE, recursive = TRUE)
  layer_rds <- file.path(dir_out, paste0(day, "_layer.rds"))
  saveRDS(ly, layer_rds)
  say("Layer: %s read %s, %d rows of %d with a gradient (the WFS's own counts); saved to %s.", layer,
      attr(ly, "read_at"), nrow(ly), n_all, layer_rds)
}
# bcdata types an all-missing column as character, so every number is coerced here
ly <- ly |>
  transmute(site_visit = paste0("L", STREAM_SAMPLE_SITE_ID),
            source_db = sub(":.*", "", DATA_SOURCE),
            gradient_pct = num(GRADIENT), surveyed_length_m = num(SURVEYED_LENGTH),
            utm_zone = num(GIS_UTM_ZONE), utm_easting = num(GIS_UTM_EASTING), utm_northing = num(GIS_UTM_NORTHING),
            date = as.Date(substr(as.character(SURVEY_DATE), 1, 10)),
            watershed_code_50k = gsub("-", "", NEW_WATERSHED_CODE),
            # the inventory project (SOURCE_REF) clusters sites by crew and method; RAB rows carry none
            report = ifelse(is.na(SOURCE_REF), NA_character_,
                            paste(source_db, sub("^Project ID/Name: ([0-9]+)/.*", "\\1", SOURCE_REF))),
            gazetted_name = GAZETTED_NAME)
# a survey year before 1950 or after the read is a keying error, read as undated
yr <- as.integer(format(ly$date, "%Y"))
n_junk_date <- sum(!is.na(yr) & (yr < 1950 | yr > as.integer(format(Sys.Date(), "%Y"))))
ly$date[!is.na(yr) & (yr < 1950 | yr > as.integer(format(Sys.Date(), "%Y")))] <- NA
stopifnot("a site survey id is repeated" = !anyDuplicated(ly$site_visit))
ly_md5 <- unname(tools::md5sum(layer_rds))
say(paste("Layer rows: %d; source databases %s; dated %d (newest %s; %d dates before 1950 or after the read set to",
          "undated); with a project %d (%d projects); surveyed length on %d; md5 of the saved read %s."), nrow(ly),
    paste(sprintf("%s %d", names(table(ly$source_db)), table(ly$source_db)), collapse = ", "),
    sum(!is.na(ly$date)), max(ly$date, na.rm = TRUE), n_junk_date, sum(!is.na(ly$report)),
    n_distinct(na.omit(ly$report)),
    sum(!is.na(ly$surveyed_length_m)), substr(ly_md5, 1, 12))

# ---- the workbook sites --------------------------------------------------------------------------------------------
wb_files <- Sys.glob("data/*/fiss_sites_*_all.csv")
stopifnot("no fiss_sites_<wsg>_all.csv; run 0220 first" = length(wb_files) > 0)
parse_date <- function(x) {                                  # 0250's: an Excel day serial or a dmy/ymd text
  serial <- num(x)
  out <- as.Date(serial, origin = "1899-12-30")
  txt <- is.na(serial) & !is.na(x)
  out[txt] <- as.Date(lubridate::parse_date_time(x[txt], c("dmy", "ymd"), quiet = TRUE))
  out
}
wb <- map_dfr(wb_files, \(f) read_csv(f, col_types = cols(.default = "c"), show_col_types = FALSE)) |>
  distinct(site_key, .keep_all = TRUE) |>              # a report parsed in several groups gives the same site
  transmute(site_visit = paste0("W", site_key), gradient_pct = num(average_gradient_percent),
            utm_zone = num(utm_zone), utm_easting = num(utm_easting), utm_northing = num(utm_northing),
            date = parse_date(survey_date), report = paste("workbook", report_id), gazetted_name) |>
  filter(!is.na(gradient_pct))
say("Workbook sites with an average gradient: %d, from %s (dated %d, %s to %s).", nrow(wb),
    paste(toupper(basename(dirname(wb_files))), collapse = ", "), sum(!is.na(wb$date)), min(wb$date, na.rm = TRUE),
    max(wb$date, na.rm = TRUE))

# ---- the funnel ----------------------------------------------------------------------------------------------------
placeable <- function(z) z$utm_zone %in% 8:11 & !is.na(z$utm_easting) & !is.na(z$utm_northing)
say(paste("Funnel (layer): %d rows; %d below 0 and %d above 100 dropped; %d zero kept; %d kept; %d of them with a",
          "placeable UTM."), nrow(ly), sum(ly$gradient_pct < 0), sum(ly$gradient_pct > 100), sum(ly$gradient_pct == 0),
    sum(grad_keep(ly$gradient_pct)), sum(grad_keep(ly$gradient_pct) & placeable(ly)))
say("Funnel (workbooks): %d kept of %d; %d with a placeable UTM.", sum(grad_keep(wb$gradient_pct)), nrow(wb),
    sum(grad_keep(wb$gradient_pct) & placeable(wb)))
stopifnot("the layer's funnel does not partition its rows" =
            sum(ly$gradient_pct < 0) + sum(ly$gradient_pct > 100) + sum(grad_keep(ly$gradient_pct)) == nrow(ly))
ly <- filter(ly, grad_keep(gradient_pct), placeable(ly))
wb <- filter(wb, grad_keep(gradient_pct), placeable(wb))

to_pts <- function(z) {
  z |>
    group_split(utm_zone) |>
    map(\(d) st_transform(st_as_sf(d, coords = c("utm_easting", "utm_northing"), crs = 32600 + d$utm_zone[1],
                                   remove = FALSE), 3005)) |>
    list_rbind() |>
    st_as_sf()
}
p_ly <- to_pts(ly)
p_wb <- to_pts(wb)

# same survey: the nearest point of another source within same_m with the same date
nearest_same <- function(a, b, within = same_m) {
  hit <- st_is_within_distance(a, b, within)
  vapply(seq_along(hit), function(k) {
    j <- hit[[k]]
    dt <- a$date[k]
    if (is.na(dt) || !length(j)) return(NA_integer_)
    j <- j[!is.na(b$date[j]) & b$date[j] == dt]
    if (!length(j)) return(NA_integer_)
    j[which.min(as.numeric(st_distance(a[k, ], b[j, ])))]
  }, integer(1))
}
fd <- readRDS("data/fdis/build/sites.rds") |>
  filter(utm_zone %in% 8:11, !is.na(utm_easting), !is.na(utm_northing)) |>
  transmute(fdis_visit = site_visit, utm_zone, utm_easting, utm_northing, date = as.Date(date),
            fdis_gradient_pct = gradient_pct)
p_fd <- to_pts(fd)
i <- nearest_same(p_ly, p_fd)
p_ly$fdis_visit <- p_fd$fdis_visit[i]
p_ly$fdis_gradient_pct <- p_fd$fdis_gradient_pct[i]
p_ly$in_fdis <- !is.na(i)
# an undated site cannot be tested against FDIS, so it leaves the main comparison; a site within same_m of an FDIS
# visit on another date is the same place, not the same survey
p_ly$dated <- !is.na(p_ly$date)
p_ly$fdis_place_only <- !p_ly$in_fdis & lengths(st_is_within_distance(p_ly, p_fd, same_m)) > 0
# the 100 m test misses a survey whose two records' coordinates lie further apart (the layer's GIS and field UTMs
# differ by up to hundreds of metres), so some sites with an FDIS visit on the same date within near_m are the same
# survey, and others the same crew's other sites that day. How often the nearest such visit carries the same gradient
# (within 0.5 points, the card's precision) is logged beside the rate for the 100 m matches (the same survey) and for
# a same-date visit 1 to 3 km away (another survey); main is read without them as well
near_m <- 1000
i_near <- nearest_same(p_ly, p_fd, near_m)
p_ly$fdis_same_date_near <- !p_ly$in_fdis & !is.na(i_near)
p_ly$fdis_near_twin <- p_ly$fdis_same_date_near &
  (abs(p_fd$fdis_gradient_pct[i_near] - p_ly$gradient_pct) <= 0.5) %in% TRUE
same_grad <- function(k, j) {
  ok <- !is.na(j) & !is.na(p_fd$fdis_gradient_pct[j]) & k
  c(n = sum(ok), same = sum(abs(p_fd$fdis_gradient_pct[j[ok]] - p_ly$gradient_pct[ok]) <= 0.5))
}
i_far <- nearest_same(p_ly, p_fd, 3 * near_m)
rate_match <- same_grad(p_ly$in_fdis, match(p_ly$fdis_visit, p_fd$fdis_visit))
rate_near <- same_grad(p_ly$fdis_same_date_near, i_near)
rate_far <- same_grad(p_ly$dated & !p_ly$in_fdis & !p_ly$fdis_same_date_near, i_far)
i <- nearest_same(p_wb, p_ly)
# the layer also holds workbook surveys without their date: an undated layer site within same_m with the workbook's
# gradient (within 0.5 points, the card's precision) is the same record
und <- st_is_within_distance(p_wb, p_ly, same_m)
i_und <- vapply(seq_along(und), function(k) {
  j <- und[[k]]
  j <- j[is.na(p_ly$date[j]) & abs(p_ly$gradient_pct[j] - p_wb$gradient_pct[k]) <= 0.5]
  if (!length(j)) return(NA_integer_)
  j[which.min(as.numeric(st_distance(p_wb[k, ], p_ly[j, ])))]
}, integer(1))
p_wb$layer_undated <- is.na(i) & !is.na(i_und)
i[is.na(i)] <- i_und[is.na(i)]
p_wb$layer_site <- p_ly$site_visit[i]
p_wb$layer_gradient_pct <- p_ly$gradient_pct[i]
i <- nearest_same(p_wb, p_fd)
p_wb$in_fdis <- !is.na(i)
p_wb$fdis_gradient_pct <- p_fd$fdis_gradient_pct[i]
# the same place on another date: the nearest point within same_m, both dated and on different dates, that carries a
# gradient. Readings at one place on another date say how far a field reading repeats; those within a week are often
# one crew on consecutive days, so the pairs are split by how far apart they were surveyed
nearest_other <- function(a, b, value) {
  hit <- st_is_within_distance(a, b, same_m)
  vapply(seq_along(hit), function(k) {
    j <- hit[[k]]
    if (is.na(a$date[k])) return(NA_integer_)
    j <- j[!is.na(value[j]) & !is.na(b$date[j]) & b$date[j] != a$date[k]]
    if (!length(j)) return(NA_integer_)
    j[which.min(as.numeric(st_distance(a[k, ], b[j, ])))]
  }, integer(1))
}
years_apart <- function(d1, d2) round(stats::median(abs(as.numeric(d1 - d2)) / 365.25, na.rm = TRUE), 1)
i <- nearest_other(p_ly, p_fd, p_fd$fdis_gradient_pct)
i[p_ly$in_fdis] <- NA_integer_
rep_ly <- tibble::tibble(meas = p_ly$gradient_pct / 100, other = p_fd$fdis_gradient_pct[i] / 100,
                         d1 = p_ly$date, d2 = p_fd$date[i])[!is.na(i), ]
gap_class <- function(d1, d2) {
  cut(abs(as.numeric(d1 - d2)), c(0, 7, 365.25, Inf), labels = c("within a week", "a week to a year", "over a year"))
}
i <- nearest_other(p_wb, p_ly, p_ly$gradient_pct)
rep_wb <- tibble::tibble(meas = p_wb$gradient_pct / 100, other = p_ly$gradient_pct[i] / 100, d1 = p_wb$date,
                         d2 = p_ly$date[i])[!is.na(i), ]
say(paste("Same survey (same date, within %g m) as an FDIS visit (data/fdis/build/sites.rds, md5 %s): %s of the",
          "layer's kept sites; %d of those carry an FDIS gradient."), same_m,
    substr(unname(tools::md5sum("data/fdis/build/sites.rds")), 1, 8), pct(sum(p_ly$in_fdis), nrow(p_ly)),
    sum(!is.na(p_ly$fdis_gradient_pct)))
say(paste("Of the layer's kept sites not matched: %d undated (never matchable, left out of the main comparison);",
          "%d dated within %g m of an FDIS visit on another date (the same place, kept)."),
    sum(!p_ly$dated), sum(p_ly$dated & p_ly$fdis_place_only), same_m)
say(paste("Of the layer's dated sites not matched: %d have an FDIS visit on the same date %g m to %g m away (some the",
          "same survey under coordinates further apart, some another site that day), %d of them with the nearest such",
          "visit's gradient within 0.5 points. The same gradient within 0.5 points: %d of %d (%.0f %%) at the 100 m",
          "matches (the same survey), %d of %d (%.0f %%) at the nearest same-date visit %g m to %g m away, %d of %d",
          "(%.0f %%) where it lies %g m to %g m away (another survey)."),
    sum(p_ly$fdis_same_date_near), same_m, near_m, sum(p_ly$fdis_near_twin),
    rate_match[["same"]], rate_match[["n"]], 100 * rate_match[["same"]] / rate_match[["n"]],
    rate_near[["same"]], rate_near[["n"]], 100 * rate_near[["same"]] / rate_near[["n"]], same_m, near_m,
    rate_far[["same"]], rate_far[["n"]], 100 * rate_far[["same"]] / rate_far[["n"]], near_m, 3 * near_m)
say(paste("Workbook sites the layer holds: %s (%d as an undated layer site within %g m carrying the workbook's",
          "gradient; %d within %g m of any layer site); that FDIS holds: %d (%d with an FDIS gradient); not in the",
          "layer: %d."),
    pct(sum(!is.na(p_wb$layer_site)), nrow(p_wb)), sum(p_wb$layer_undated), same_m,
    sum(lengths(st_is_within_distance(p_wb, p_ly, same_m)) > 0), same_m, sum(p_wb$in_fdis),
    sum(!is.na(p_wb$fdis_gradient_pct)), sum(is.na(p_wb$layer_site)))
block(paste("the layer against FDIS at the same surveys (GRADIENT against FDIS's gradient_pct, both / 100; one pair",
            "per FDIS visit): shared records, not a second reading"),
      bind_rows(layer_vs_fdis = with(distinct(st_drop_geometry(p_ly)[p_ly$in_fdis, ], fdis_visit, .keep_all = TRUE),
                                     knw_gradient_agree(gradient_pct / 100, fdis_gradient_pct / 100)),
                workbook_vs_layer = knw_gradient_agree(p_wb$gradient_pct / 100, p_wb$layer_gradient_pct / 100),
                .id = "pair"))
block(paste("the same place on another date (within %g m), every kept site (not only the stream branch): how far a",
            "field reading repeats; the layer's sites against the nearest FDIS visit with a gradient on another date,",
            "the workbook sites against the nearest layer site") |> sprintf(same_m),
      bind_rows(layer_vs_fdis_other_date = mutate(knw_gradient_agree(rep_ly$meas, rep_ly$other),
                                                  years_apart_p50 = years_apart(rep_ly$d1, rep_ly$d2)),
                workbook_vs_layer_other_date = mutate(knw_gradient_agree(rep_wb$meas, rep_wb$other),
                                                      years_apart_p50 = years_apart(rep_wb$d1, rep_wb$d2)),
                .id = "pair"))
block("the layer's sites against FDIS on another date, by how far apart they were surveyed",
      bind_rows(lapply(split(rep_ly, gap_class(rep_ly$d1, rep_ly$d2)), function(x) {
        if (nrow(x) < 30) return(tibble::tibble(pairs = nrow(x)))
        mutate(knw_gradient_agree(x$meas, x$other), years_apart_p50 = years_apart(x$d1, x$d2))
      }), .id = "apart"))

# ---- placement: FDIS's (#91), as 0230 runs it ------------------------------------------------------------------------
conn <- DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
on.exit(DBI::dbDisconnect(conn), add = TRUE)
q <- function(sql, ...) tibble::as_tibble(DBI::dbGetQuery(conn, sql, ...))
say("%s", knw_db_latency_check(conn)$line)
thr <- read_csv("data/thresholds.csv", show_col_types = FALSE, col_types = cols(.default = "c"))
run_min <- unique(na.omit(thr$link_run_uid))
stopifnot(length(run_min) == 1L)
rec_min <- knw_build_record(conn, schema_min, run_uid = run_min)
rec_full <- knw_build_record(conn, schema_full, run_uid = run_full)
say("minimal %s", rec_min$line)
say("full %s", rec_full$line)
grade_load <- unique(read_csv("data/tune/CH_rear_grades_record.csv", show_col_types = FALSE)$discharge_load)
if (!identical(grade_load, rec_full$discharge_load)) {
  stop("the database's flow load is not the one the published grades read: ", rec_full$discharge_load, call. = FALSE)
}
say("The flow load is the one the published grades name (data/tune/CH_rear_grades_record.csv).")

pts <- bind_rows(select(p_ly, site_visit), select(p_wb, site_visit)) |> st_as_sf()
stopifnot(!anyDuplicated(pts$site_visit))
# a 50k code is a 3-digit basin then seven 6-digit levels; a code with every level zero names only a mainstem (0230)
ws50 <- ly |>
  filter(!is.na(watershed_code_50k), nchar(watershed_code_50k) == 45,
         substr(watershed_code_50k, 4, 45) != strrep("0", 42)) |>
  distinct(site_visit, watershed_code_50k)
xref <- q("SELECT DISTINCT watershed_code_50k, blue_line_key_20k FROM whse_basemapping.fwa_streams_20k_50k
           WHERE watershed_code_50k IS NOT NULL")
hint <- ws50 |>
  inner_join(xref, by = "watershed_code_50k", relationship = "many-to-many") |>
  distinct(site_visit, hint_blue_line_key = blue_line_key_20k) |>
  filter(site_visit %in% pts$site_visit)
snap <- function(p, ...) {
  fresh::frs_point_snap(conn, p, tolerance = snap_search, ...) |>
    st_drop_geometry() |>
    mutate(across(where(~ inherits(.x, "integer64")), as.numeric)) |>
    select(any_of(c("site_visit", "hid")), blue_line_key, downstream_route_measure, linear_feature_id,
           distance_to_stream)
}
message("Snapping ", nrow(pts), " sites (", nrow(hint), " hinted rows from the 1:50k codes)")
nearest <- pts |>
  st_drop_geometry() |>
  left_join(snap(pts, col_id = "site_visit", exclude_edge_types = snap_edges_excluded), by = "site_visit")
hp <- pts |> inner_join(hint, by = "site_visit") |> mutate(hid = paste(site_visit, hint_blue_line_key, sep = "|"))
hinted <- hint |>
  mutate(hid = paste(site_visit, hint_blue_line_key, sep = "|")) |>
  left_join(snap(hp |> select(hid, hint_blue_line_key), col_id = "hid", col_blk = "hint_blue_line_key",
                 exclude_edge_types = snap_edges_excluded), by = "hid") |>
  select(-hid)
# knw_fdis_place() flags a pick beyond its limit (flag_far_snap) rather than dropping it; here it is not placed
pick_all <- knw_fdis_place(nearest, hinted, limit_near = snap_limit, limit_code = snap_limit_code)
# and, as knw_fdis_quality() drops it, a pick whose 1:50k code was checked and named no stream within reach
pick <- filter(pick_all, !flag_not_placed, !flag_far_snap, !(flag_ws50_mismatch %in% TRUE))
lfid <- unique(pick$linear_feature_id)
attrs <- q("SELECT linear_feature_id, gradient AS fwa_gradient, stream_order, watershed_group_code, gnis_name
            FROM whse_basemapping.fwa_stream_networks_sp WHERE linear_feature_id = ANY($1::bigint[])",
           params = list(paste0("{", paste(format(lfid, scientific = FALSE, trim = TRUE), collapse = ","), "}")))
stopifnot(!anyDuplicated(attrs$linear_feature_id), all(lfid %in% attrs$linear_feature_id))
pick <- left_join(pick, attrs, by = "linear_feature_id") |>
  mutate(snap_band = cut(distance_to_stream, snap_bands, include.lowest = TRUE, dig.lab = 4))
say(paste("Placement drops, as knw_fdis_quality(): no stream within %g m %d; beyond its limit %d; 1:50k code checked",
          "and no named stream within reach %d."), snap_search, sum(pick_all$flag_not_placed),
    sum(pick_all$flag_far_snap), sum(!pick_all$flag_far_snap & pick_all$flag_ws50_mismatch %in% TRUE))
say(paste("Placed: %s of the layer's kept sites (%d confirmed by their 1:50k code) and %s of the workbook sites;",
          "limits %g m unconfirmed, %g m confirmed."),
    pct(sum(startsWith(pick$site_visit, "L")), nrow(p_ly)),
    sum(startsWith(pick$site_visit, "L") & pick$snap_confirmed),
    pct(sum(startsWith(pick$site_visit, "W")), nrow(p_wb)), snap_limit, snap_limit_code)

# ---- the segment each site starts in -------------------------------------------------------------------------------
groups_built <- q(sprintf("SELECT DISTINCT watershed_group_code FROM %s.log_recompute",
                          schema_full))$watershed_group_code
v <- pick |>
  filter(watershed_group_code %in% groups_built) |>
  transmute(site_visit, watershed_group_code, blue_line_key, downstream_route_measure)
lp <- knw_link_place(conn, v, schema_full)
say("Placed sites in groups link did not build: %d.", sum(!pick$watershed_group_code %in% groups_built))
say("On %s (%d groups built): %d of %d placed sites on a segment; overlap check %d points, largest %.4f m.",
    schema_full, length(groups_built), nrow(lp$placed), nrow(v), lp$overlap$n, lp$overlap$max_overlap)
acc_cols <- paste0("access_", tolower(lp$species_access))
x <- lp$placed |>
  transmute(site_visit, id_segment, offset_m = segment_start_offset_m, seg_gradient = segment_gradient,
            seg_length_m = segment_length_m, seg_top_m = segment_upstream_m, seg_edge = segment_edge_type,
            seg_wbkey = segment_waterbody_key, across(all_of(acc_cols)),
            starts_segment = offset_m >= -1 & offset_m <= 5)
keys <- inner_join(x, select(v, site_visit, watershed_group_code), by = "site_visit") |>
  distinct(watershed_group_code, id_segment)
par <- knw_parent_read(conn, schema_full, schema_min, keys = as.data.frame(keys))
pp <- attr(par, "provenance")
say("Parent table: %s rows, full run %s, minimal run %s (link %s).", pp$rows, pp$run_uid_full, pp$run_uid_minimal,
    substr(pp$link_sha_minimal, 1, 7))
if (!identical(pp$run_uid_minimal, run_min)) stop("the parent table names minimal run ", pp$run_uid_minimal,
                                                  ", not the published ", run_min, call. = FALSE)
par <- tibble::as_tibble(par) |>
  transmute(watershed_group_code = wsg, id_segment, parent = gradient_minimal, parent_length_m = length_minimal)
x <- x |>
  inner_join(select(v, site_visit, watershed_group_code), by = "site_visit") |>
  left_join(par, by = c("watershed_group_code", "id_segment"))
mn <- knw_link_place(conn, v, schema_min)$placed |> transmute(site_visit, min_gradient = segment_gradient)
x <- left_join(x, mn, by = "site_visit")
say("A direct placement on %s: %d sites; its gradient differs from the parent read at %d.", schema_min, nrow(mn),
    sum(abs(x$min_gradient - x$parent) > 1e-9, na.rm = TRUE))

# the stream branch: the tuning's edge types and no river, lake, wetland or manmade polygon
wbk <- unique(na.omit(x$seg_wbkey))
poly_tbl <- c(river = "fwa_rivers_poly", lake = "fwa_lakes_poly", wetland = "fwa_wetlands_poly",
              manmade = "fwa_manmade_waterbodies_poly")
poly <- tibble::tibble(waterbody_key = numeric(), kind = character())
if (length(wbk)) {
  sql_poly <- paste(sprintf("SELECT waterbody_key, '%s' AS kind FROM whse_basemapping.%s", names(poly_tbl), poly_tbl),
                    collapse = " UNION ALL ")
  poly <- q(paste0("SELECT waterbody_key, kind FROM (", sql_poly, ") p WHERE waterbody_key = ANY($1::bigint[])"),
            params = list(paste0("{", paste(format(wbk, scientific = FALSE, trim = TRUE), collapse = ","), "}"))) |>
    distinct(waterbody_key, .keep_all = TRUE)
}
attr_ly <- st_drop_geometry(p_ly) |>
  transmute(site_visit, source = "layer", source_db, gradient_pct, surveyed_length_m, date, dated, in_fdis,
            fdis_place_only, fdis_same_date_near, fdis_near_twin, fdis_gradient_pct, in_layer = TRUE, report,
            gazetted_name)
attr_wb <- st_drop_geometry(p_wb) |>
  transmute(site_visit, source = "workbook", source_db = "workbook", gradient_pct, surveyed_length_m = NA_real_,
            date, dated = !is.na(date), in_fdis, fdis_place_only = NA, fdis_same_date_near = NA, fdis_near_twin = NA,
            fdis_gradient_pct,
            in_layer = !is.na(layer_site), report, gazetted_name)
attr_pts <- bind_rows(attr_ly, attr_wb)
d <- x |>
  mutate(poly = poly$kind[match(seg_wbkey, poly$waterbody_key)],
         stream_branch = seg_edge %in% edge_stream & is.na(poly)) |>
  inner_join(select(pick, site_visit, blue_line_key, downstream_route_measure, distance_to_stream, snap_confirmed,
                    snap_band, fwa_gradient, stream_order, gnis_name), by = "site_visit") |>
  inner_join(attr_pts, by = "site_visit") |>
  mutate(meas = gradient_pct / 100,
         length_class = cut(surveyed_length_m, len_breaks, right = FALSE, dig.lab = 5),
         # the site runs upstream from its point (its downstream end); seg_top_m is the segment's upstream measure
         past_segment_top = !is.na(surveyed_length_m) & surveyed_length_m > seg_top_m - downstream_route_measure,
         era = cut(as.integer(format(date, "%Y")), era_breaks, right = FALSE, dig.lab = 4),
         # how much of the stretch the published gradient averages over (the minimal parent) the crew surveyed
         # a surveyed length of 0 or below is no length (217 zeros and one negative on the 2026-12-02 read)
         coverage = ifelse(surveyed_length_m > 0, surveyed_length_m / parent_length_m, NA_real_),
         coverage_class = cut(coverage, coverage_breaks),
         parent_length_class = cut(parent_length_m, parent_len_breaks, dig.lab = 5),
         # #235's name test, the one check independent of the code: a name that names a stream, against the line's
         name_test = !is.na(gazetted_name) & !grepl("TRIB|UNNAMED", toupper(gazetted_name)) & !is.na(gnis_name),
         name_match = name_test & toupper(trimws(gazetted_name)) == toupper(gnis_name))
say("On the stream branch (edge types %s, no river, lake, wetland or manmade polygon): %d of %d sites on a segment.",
    paste(edge_stream, collapse = ","), sum(d$stream_branch), nrow(d))

# ---- distance above a large river ----------------------------------------------------------------------------------
starts <- distinct(filter(d, stream_branch), blue_line_key, downstream_route_measure)
connector <- function() DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
wl <- knw_link_walks(connector, as.data.frame(starts), q_grid = q_walk, sources = "pick", workers = 4L,
                     cache = "knw.walk_cache")
cs <- attr(wl, "cache")
say(paste("Walks from %d site positions on `pick`, %s m3/s: %s start-and-source pairs read from the walk cache,",
          "%s walked and added to it."),
    nrow(starts), paste(q_walk, collapse = " and "), if (is.null(cs)) "?" else cs[["hit"]],
    if (is.null(cs)) "?" else cs[["miss"]])
for (qq in q_walk) {
  w <- wl |>
    filter(qmin == qq) |>
    transmute(blue_line_key, downstream_route_measure, dist = ifelse(status == "found", dist_m, NA_real_))
  nm <- paste0("dist_q", qq)
  d <- d |> left_join(rename(w, !!nm := dist), by = c("blue_line_key", "downstream_route_measure"))
  d[[paste0("dclass_q", qq)]] <- ifelse(is.na(d[[nm]]), "none found",
                                        as.character(cut(d[[nm]], dist_breaks, dig.lab = 5)))
}

# ---- agreement -----------------------------------------------------------------------------------------------------
against <- c(published = "parent", full_segment = "seg_gradient", minimal_direct = "min_gradient",
             atlas_line = "fwa_gradient")
brief <- against[c("published", "atlas_line")]
agree_floor <- function(m, g, projects) {
  a <- knw_gradient_agree(m, g)
  if (a$pairs < min_pairs) a[, setdiff(names(a), "pairs")] <- NA
  tibble::add_column(a, projects = projects, .after = "pairs")
}
all_ways <- function(z, grp = NULL, cols = against) {
  f <- function(dd) {
    bind_rows(lapply(cols, function(cc) {
      ok <- !is.na(dd$meas) & !is.na(dd[[cc]])
      agree_floor(dd$meas, dd[[cc]], n_distinct(na.omit(dd$report[ok])))
    }), .id = "against")
  }
  if (is.null(grp)) return(f(z))
  z |> group_by(across(all_of(grp))) |> group_modify(~ f(.x)) |> ungroup()
}
sb <- filter(d, stream_branch)
main <- filter(sb, source == "layer", !in_fdis, dated)
say("")
say(paste("Populations on the stream branch: the layer's sites not FDIS visits %d (the main comparison); the layer's",
          "FDIS visits %d; workbook sites %d (the workbook slice), %d of them held in the layer. `projects` in",
          "each table counts the inventory projects (a workbook's report) among its pairs; the layer's RAB sites",
          "carry none."),
    nrow(main),
    sum(sb$source == "layer" & sb$in_fdis), sum(sb$source == "workbook"),
    sum(sb$source == "workbook" & sb$in_layer))
block("main: the layer's sites that are not FDIS visits, against each gradient", all_ways(main))
block("every layer site on the stream branch", all_ways(filter(sb, source == "layer")))
block("the layer's FDIS visits (#121's population, read from the layer and placed here)",
      all_ways(filter(sb, source == "layer", in_fdis)))
block("the workbook slice: every workbook site on the stream branch", all_ways(filter(sb, source == "workbook")))
block("the workbook slice, by whether the layer holds the site (with no date or the same date)",
      all_ways(filter(sb, source == "workbook"), "in_layer", brief))
block("main, by the published gradient's step on the tuning's ladder",
      all_ways(mutate(main, published_class = cut(parent, c(-Inf, 0, ladder, Inf), dig.lab = 4)), "published_class",
               brief))
block("main, by the measured gradient's step on the tuning's ladder",
      all_ways(mutate(main, measured = cut(meas, c(-Inf, 0, ladder, Inf), dig.lab = 4)), "measured", brief))
block("main, by stream order (the picked Atlas line's)", all_ways(main, "stream_order", brief))
block("main, by surveyed length (m)", all_ways(main, "length_class", brief))
qs <- function(x) paste(round(stats::quantile(x, c(0.1, 0.25, 0.5, 0.75, 0.9), na.rm = TRUE), 2), collapse = " / ")
say("")
say(paste("Lengths on main (10th / 25th / median / 75th / 90th percentile): surveyed %s m (%d with none, %d at 0 or",
          "below, both left out); full segment %s m;"),
    qs(main$surveyed_length_m[main$surveyed_length_m > 0]), sum(is.na(main$surveyed_length_m)),
    sum(main$surveyed_length_m <= 0, na.rm = TRUE), qs(main$seg_length_m))
say("published (minimal parent) segment %s m; share of the published segment surveyed, each site's own, %s (%d sites).",
    qs(main$parent_length_m), qs(main$coverage), sum(!is.na(main$coverage)))
block("main, by the share of the published (minimal parent) segment the crew surveyed",
      all_ways(filter(main, !is.na(coverage_class)), "coverage_class", brief))
block("main, by the published (minimal parent) segment's length (m)",
      all_ways(main, "parent_length_class", brief))
block("main, by whether the surveyed length runs past the top of the site's segment",
      all_ways(main, "past_segment_top", brief))
for (qq in q_walk) {
  block(sprintf("main, by distance above a river of %g m3/s (m)", qq), all_ways(main, paste0("dclass_q", qq), brief))
}
block("main, by whether the site starts a segment (link cuts at records)", all_ways(main, "starts_segment", brief))
block("main, by whether the placement is confirmed by the 1:50k code", all_ways(main, "snap_confirmed", brief))
block("main, sites whose name names a stream: by whether it matches the picked line's (#235's name test)",
      all_ways(filter(main, name_test), "name_match", brief))
block("the workbook slice, sites whose name names a stream: by name match",
      all_ways(filter(sb, source == "workbook", name_test), "name_match", brief))
block("main, by whether an FDIS visit on another date lies within 100 m", all_ways(main, "fdis_place_only", brief))
block("main, by whether an FDIS visit on the same date lies 100 m to 1 km away (a survey the 100 m test may miss)",
      all_ways(main, "fdis_same_date_near", brief))
block("main without the sites that have an FDIS visit on the same date within 1 km",
      all_ways(filter(main, !fdis_same_date_near)))
block("main, by snap band (m)", all_ways(main, "snap_band", brief))
block("main, by source database", all_ways(main, "source_db", brief))
block("main, by survey era", all_ways(main, "era", brief))
nz <- filter(main, meas > 0)
say("")
say("Main sites with a gradient above 0: %d of %d.", nrow(nz), nrow(main))
block("main, gradient above 0: against each gradient", all_ways(nz))
block("main, gradient above 0: by stream order", all_ways(nz, "stream_order", brief))
block("main, gradient above 0: by surveyed length (m)", all_ways(nz, "length_class", brief))
block("main, gradient above 0: by whether the placement is confirmed", all_ways(nz, "snap_confirmed", brief))

# ---- flips at each published gradient limit -----------------------------------------------------------------------
grp <- read_csv("data/thresholds_groups.csv", show_col_types = FALSE)
lim <- thr |>
  filter(component == "gradient", !is.na(value)) |>
  transmute(rule_id, species_code, stage, key = paste(species_code, stage, sep = "_"), limit = as.numeric(value),
            status)
flip_tbl <- function(pop) {
  bind_rows(lapply(seq_len(nrow(lim)), function(i) {
    g <- grp$watershed_group_code[grp$rule_id == lim$rule_id[i]]
    ac <- paste0("access_", tolower(lim$species_code[i]))
    if (!ac %in% names(pop)) stop("no ", ac, " on ", schema_full, call. = FALSE)
    dd <- pop[pop$watershed_group_code %in% g & !is.na(pop[[ac]]) & pop[[ac]] > 0, , drop = FALSE]
    tune <- read_csv(file.path("data/tune", paste0(lim$key[i], "_tune.csv")), show_col_types = FALSE)
    lad <- sort(unique(tune$grad_max))
    bind_rows(lapply(c("parent", "fwa_gradient"), function(a) {
      fl <- knw_gradient_flips(dd, lim$limit[i], a, lad)
      if (fl$visits < min_pairs) fl$flips_pct <- NA
      if (fl$band_visits < min_pairs) fl$band_flips_pct <- NA
      if (fl$meas_band_visits < min_pairs) fl$meas_band_flips_pct <- NA
      fl
    })) |>
      mutate(key = lim$key[i], status = lim$status[i], limit = lim$limit[i], groups = length(g), .before = 1)
  }))
}
block(paste("flips at each published limit: main sites in the key's groups whose segment is accessible to the species",
            "(parent: the published gradient; fwa_gradient: the Atlas line, the sensitivity; band: the modelled",
            "gradient within one step of the key's ladder, meas_band the same window on the measured gradient)"),
      flip_tbl(main))
block("the same, every layer site on the stream branch", flip_tbl(filter(sb, source == "layer")))

# ---- write -------------------------------------------------------------------------------------------------------
dir.create(dir_out, showWarnings = FALSE, recursive = TRUE)
write_csv(d, path_csv, na = "")
say("")
say("Per-site table: %s (ignored).", path_csv)
writeLines(log_lines, path_txt)
message("Written ", path_txt)
