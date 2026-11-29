# data-raw/pscis_gradient_check.R
# ---------------------------------------------------------------------------
# How closely does the gradient every habitat rule reads follow the stream slope crews measured at assessed road
# crossings? Issue #235, the gradient track's (#70) second field check after #121's FDIS sites
# (data-raw/site_gradient_check.R). The published rules read each full-network segment through its minimal parent's
# gradient (link#444, since 2026-11-13); the full network's own segment and the whole Atlas line's gradient are read
# beside it. Nothing here changes the gradient a rule reads.
#
# WHAT IS MEASURED: PSCIS's `stream_slope` is the closed-bottom-structure form's "Stream Slope (%)": "Measure the
# slope of a section of stream either upstream or downstream of the culvert using a clinometer. If the stream is at
# the confluence of a lake, wetland, or larger river, then measure the slope of an upstream section beyond the
# influence of the road right-of-way" (Ministry of Environment 2011, 4th ed., p. 12;
# `ministryofenvironment2011Fieldassessment`). The form records no side and no length, so both of link's segments at a
# crossing are compared; the PSCIS user guide (2017) does not define the field. A slope is a magnitude, so a negative
# value is an entry error and is dropped (`slope_keep`); a zero is kept (a clinometer reads 0 on flat water) and
# knw_gradient_agree() counts it as a zero pair, outside the log and ratio statistics.
#
# PLACEMENT: link places PSCIS on streams in each group's working schema and keeps no such table in its persist
# schemas (only `barriers_pscis_unified`: barriers, no `stream_crossing_id`), so this reproduces link 0.78.2's match
# (`.lnk_pipeline_pscis_build()`, the published build's link; installed 0.78.1 carries the same code) as the stand-in
# for link#529, which asks link to keep it: link::lnk_points_snap() with five candidates within 150 m, the name and
# width/order scores, the modelled-crossing distance, the two de-duplications on modelled crossings,
# fresh::frs_candidates_pick() with link's filter and order, the per-group 5 m cluster and position de-duplications,
# and the `pscis_modelledcrossings_streams_xref` overrides. Each group's build is independent, so it runs once
# province-wide with every per-group step partitioned by group. A crossing is "confirmed" when its PSCIS
# `stream_name` matches the picked line's `gnis_name` (link's name test) or it lies within 1 m of one of link's own
# PSCIS barrier rows on the same blue line; under 70 % confirmed, placement is the larger error and the write-up says
# so (set before the run).
#
# METHOD: on the full network (`fresh_default`), knw_link_place() gives the segment at or above the crossing; where a
# segment starts within 5 m above it (link cuts most crossings), the segment ending there is read too, so each
# crossing has a segment above (`up`) and below (`dn`); a crossing inside one segment has that segment on both sides.
# Each side's published gradient is its minimal parent's (knw_parent_read()); a direct placement on
# `fresh_default_minimal` is set beside it. Agreement is knw_gradient_agree() (#121's statistics) with the slope / 100
# against each, on the tuning's stream branch (knw_tune_run()'s `edge_stream`, no river, lake, wetland or manmade
# polygon; the fished-area filter is an FDIS site's and does not apply), by class. There is no second reading at a
# crossing, so no yardstick like #121's; as context, the slope is set against an FDIS site gradient on the same blue
# line within 200 m. Distance above a large river: knw_link_walks() from the crossing on `pick`, 1 and 3 m3/s.
# Flips at each published gradient limit over the key's groups (data/thresholds_groups.csv), crossings on the stream
# branch whose segment below is accessible to the species (above a barrier crossing access is 0).
#
# INPUT:  a database holding `fresh_default` (run 20261103_163715-269b585a), `fresh_default_minimal` (the run
#         data/thresholds.csv names), `whse_fish.pscis_assessment_svw`, `fresh.modelled_stream_crossings`, wet's
#         `discharge` and the walk cache (PG* env vars or PGSERVICE); EVIDENCE_DIR/visits_link.csv (default
#         data/fdis/derived) for the FDIS context, skipped when absent; data/thresholds.csv,
#         data/thresholds_groups.csv, data/tune/<key>_tune.csv, data/tune/CH_rear_grades_record.csv
# OUTPUT: scripts/logs/habitat/<yyyymmdd>_pscis_gradient_check.txt (aggregates only); the per-crossing table to the
#         ignored data/pscis_gradient/<yyyymmdd>_pscis_gradient.csv (PSCIS is an "Access Only" layer, inst/NOTICE.md).
#         The walks add rows to the shared walk cache (`knw.walk_cache`).
# RUN:    PGSERVICE=<entry> Rscript data-raw/pscis_gradient_check.R   (from the repo root, on the database's host)
# ---------------------------------------------------------------------------
suppressMessages({ library(dplyr); library(readr) })
pkgload::load_all(quiet = TRUE)
options(warn = 1)

schema_full <- "fresh_default"
schema_min <- "fresh_default_minimal"
run_full <- "20261103_163715-269b585a"                       # #145's full build, the parent table's
link_ok <- c("0.78.1", "0.78.2")                             # .lnk_pipeline_pscis_build() as the published build ran it
snap_tolerance <- 150                                        # link's (bcfishpass's) PSCIS snap
snap_num <- 5L
slope_keep <- function(x) !is.na(x) & x >= 0                 # a negative slope is an entry error; a zero is a reading
confirm_m <- 1                                               # within this of a link PSCIS barrier row: confirmed
confirm_min <- 0.70                                          # under this share confirmed, placement leads the write-up
snap_bands <- c(0, 10, 25, 50, 150)                          # 0230's snap bands
dist_breaks <- c(-Inf, 250, 1000, 2000, Inf)
fdis_window_m <- 200
q_walk <- c(1, 3)                                            # the published near-river exceptions' sizes
evidence_dir <- Sys.getenv("EVIDENCE_DIR", "data/fdis/derived")
ladder <- eval(formals(knw_tune_grid)$grid_grad)
edge_stream <- eval(formals(knw_tune_run)$edge_stream)
day <- format(Sys.time(), "%Y%m%d", tz = "UTC")
path_txt <- .knw_free_path(file.path("scripts/logs/habitat", paste0(day, "_pscis_gradient_check.txt")))
path_csv <- file.path("data/pscis_gradient", paste0(day, "_pscis_gradient.csv"))
log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }
block <- function(title, x) {
  log_lines <<- c(log_lines, "", paste("##", title), capture.output(print(as.data.frame(x), row.names = FALSE)))
}
pct <- function(a, b) sprintf("%d of %d (%.1f %%)", as.integer(a), as.integer(b), 100 * a / b)

# ---- what ran ------------------------------------------------------------------------------------------------------
git_out <- function(args) {
  out <- suppressWarnings(system2("git", args, stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(args, collapse = " "), " failed", call. = FALSE)
  out
}
head_sha <- substr(git_out(c("rev-parse", "HEAD")), 1, 7)
dirty <- git_out(c("status", "--porcelain", "--", "data-raw/pscis_gradient_check.R", "R",
                   "data/thresholds.csv", "data/thresholds_groups.csv", "data/tune"))
if (length(dirty)) head_sha <- paste0(head_sha, " with uncommitted changes to ", paste(trimws(dirty), collapse = ", "))
v_link <- as.character(utils::packageVersion("link"))
v_fresh <- as.character(utils::packageVersion("fresh"))
if (!v_link %in% link_ok) {
  stop("link ", v_link, " is installed; this reproduces the PSCIS match of link ", paste(link_ok, collapse = "/"),
       " (the published build's), which link 0.92.0 changed (link#478)", call. = FALSE)
}
say("PSCIS stream slope against link's gradient, knowledge#235, knowledge %s; link %s, fresh %s.", head_sha, v_link,
    v_fresh)

conn <- DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
on.exit(DBI::dbDisconnect(conn), add = TRUE)
q <- function(sql, ...) tibble::as_tibble(DBI::dbGetQuery(conn, sql, ...))
ex <- function(sql) invisible(DBI::dbExecute(conn, sql))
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

prov <- q("SELECT count(*)::int AS rows, count(stream_slope)::int AS with_slope, max(assessment_date)::text AS newest,
                  md5(string_agg(stream_crossing_id::text || ':' || coalesce(stream_slope::text, ''), ','
                                 ORDER BY stream_crossing_id)) AS md5
           FROM whse_fish.pscis_assessment_svw")
n_mod <- q("SELECT count(*)::int AS n FROM fresh.modelled_stream_crossings")$n
say(paste("PSCIS assessments (whse_fish.pscis_assessment_svw): %d rows, %d with a stream slope, newest assessment %s,",
          "md5 of (id, slope) %s. Modelled crossings: %d."), prov$rows, prov$with_slope, prov$newest,
    substr(prov$md5, 1, 12), n_mod)

# ---- placement: link 0.78.2's PSCIS match, the stand-in for link#529 -----------------------------------------------
xref_csv <- system.file("extdata/configs/default/overrides/pscis_modelledcrossings_streams_xref.csv", package = "link")
xref <- read_csv(xref_csv, show_col_types = FALSE,
                 col_types = cols(stream_crossing_id = "i", modelled_crossing_id = "i", linear_feature_id = "d",
                                  watershed_group_code = "c", .default = "c"))
say("link's xref overrides: %d rows (md5 %s).", nrow(xref), substr(unname(tools::md5sum(xref_csv)), 1, 12))
cols_xref <- c("stream_crossing_id", "modelled_crossing_id", "linear_feature_id")
DBI::dbWriteTable(conn, "knw_pscis_xref", as.data.frame(xref[, cols_xref]), temporary = TRUE, overwrite = TRUE)
# Step 1: every candidate stream within the tolerance
link::lnk_points_snap(conn, table_in = "whse_fish.pscis_assessment_svw", table_out = "pg_temp.knw_pscis_cand",
                      snap_tolerance = snap_tolerance, num_features = snap_num)
# Step 2: link's enrich and scores, verbatim (bcfishpass's 02_pscis_streams_150m.sql)
ex("DROP TABLE IF EXISTS pg_temp.knw_pscis_s150")
ex("
CREATE TABLE pg_temp.knw_pscis_s150 AS
SELECT c.stream_crossing_id, c.linear_feature_id, c.snapped_blue_line_key AS blue_line_key, c.downstream_route_measure,
  c.distance_to_stream, c.geom_snapped, a.stream_name, a.downstream_channel_width,
  a.current_crossing_type_code AS crossing_type_code, a.assessment_date, str.gnis_name, str.stream_order,
  str.waterbody_key, str.watershed_group_code, m.modelled_crossing_id,
  COALESCE(ST_Distance(c.geom_snapped, m.geom), 0) AS modelled_xing_dist,
  ABS(c.downstream_route_measure - m.downstream_route_measure) AS modelled_xing_dist_instream,
  CASE
    WHEN replace(UPPER(a.stream_name), ' CR.', ' CREEK') = UPPER(str.gnis_name) THEN 100
    WHEN UPPER(a.stream_name) LIKE '%TRIB%' AND UPPER(a.stream_name) LIKE '%' || UPPER(str.gnis_name) || '%'
      AND UPPER(a.stream_name) != UPPER(str.gnis_name) AND c.distance_to_stream > 15 THEN -100
    ELSE 0
  END AS name_score,
  CASE
    WHEN c.distance_to_stream > 25 AND str.stream_order = 1 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width >= 5 AND a.downstream_channel_width < 10 THEN -25
    WHEN c.distance_to_stream > 25 AND str.stream_order = 1 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width >= 10 THEN -100
    WHEN c.distance_to_stream > 25 AND str.stream_order = 2 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width > 7 AND a.downstream_channel_width < 15 THEN -25
    WHEN c.distance_to_stream > 25 AND str.stream_order = 2 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width >= 15 THEN -100
    WHEN c.distance_to_stream > 25 AND str.stream_order = 3 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width >= 20 THEN -25
    WHEN c.distance_to_stream > 25 AND str.stream_order = 4 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width < 1 THEN -100
    WHEN str.stream_order = 4 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width >= 1 AND a.downstream_channel_width < 2 THEN -25
    WHEN c.distance_to_stream > 25 AND str.stream_order = 5 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width < 2 THEN -100
    WHEN c.distance_to_stream > 25 AND str.stream_order = 5 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width >= 2 AND a.downstream_channel_width < 5 THEN -25
    WHEN c.distance_to_stream > 25 AND str.stream_order >= 6 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width < 2 THEN -100
    WHEN c.distance_to_stream > 25 AND str.stream_order >= 6 AND a.downstream_channel_width != 0
      AND a.downstream_channel_width < 10 THEN -25
    WHEN c.distance_to_stream > 25 AND r.waterbody_key IS NOT NULL
      AND a.downstream_channel_width != 0 AND a.downstream_channel_width < 4 THEN -100
    ELSE 0
  END AS width_order_score,
  NULL::boolean AS multiple_match_ind
FROM pg_temp.knw_pscis_cand c
JOIN whse_fish.pscis_assessment_svw a ON c.stream_crossing_id = a.stream_crossing_id
JOIN whse_basemapping.fwa_stream_networks_sp str ON c.linear_feature_id = str.linear_feature_id
LEFT JOIN whse_basemapping.fwa_rivers_poly r ON str.waterbody_key = r.waterbody_key
LEFT JOIN fresh.modelled_stream_crossings m
  ON c.snapped_blue_line_key = m.blue_line_key AND ABS(c.downstream_route_measure - m.downstream_route_measure) < 100")
# Step 3: one PSCIS per modelled crossing, with link's close-enough reset
ex("
WITH dups AS (
  SELECT modelled_crossing_id FROM pg_temp.knw_pscis_s150 WHERE modelled_crossing_id IS NOT NULL
  GROUP BY modelled_crossing_id HAVING count(*) > 1),
to_retain AS (
  SELECT DISTINCT ON (modelled_crossing_id) stream_crossing_id, modelled_crossing_id FROM pg_temp.knw_pscis_s150
  WHERE modelled_crossing_id IN (SELECT modelled_crossing_id FROM dups)
  ORDER BY modelled_crossing_id, modelled_xing_dist ASC, stream_crossing_id ASC),
to_update AS (
  SELECT p.stream_crossing_id, p.modelled_crossing_id FROM pg_temp.knw_pscis_s150 p
  JOIN dups USING (modelled_crossing_id)
  LEFT JOIN to_retain r USING (stream_crossing_id, modelled_crossing_id)
  WHERE r.stream_crossing_id IS NULL)
UPDATE pg_temp.knw_pscis_s150
SET modelled_crossing_id = NULL, modelled_xing_dist_instream = NULL, multiple_match_ind = TRUE
WHERE stream_crossing_id IN (SELECT stream_crossing_id FROM to_update)")
ex("UPDATE pg_temp.knw_pscis_s150 SET multiple_match_ind = NULL
    WHERE multiple_match_ind IS TRUE AND distance_to_stream < 50")
# Step 3b: one modelled crossing per PSCIS per stream (link#367)
ex("
WITH nearest AS (
  SELECT DISTINCT ON (stream_crossing_id, blue_line_key) stream_crossing_id, blue_line_key, linear_feature_id,
         modelled_crossing_id
  FROM pg_temp.knw_pscis_s150 WHERE modelled_crossing_id IS NOT NULL
  ORDER BY stream_crossing_id, blue_line_key, modelled_xing_dist_instream ASC, modelled_crossing_id ASC,
           linear_feature_id ASC)
UPDATE pg_temp.knw_pscis_s150 a
SET modelled_crossing_id = NULL, modelled_xing_dist_instream = NULL
FROM nearest n
WHERE a.stream_crossing_id = n.stream_crossing_id AND a.blue_line_key = n.blue_line_key
  AND a.modelled_crossing_id IS NOT NULL
  AND (a.linear_feature_id, a.modelled_crossing_id) IS DISTINCT FROM (n.linear_feature_id, n.modelled_crossing_id)")
# Step 4: the per-PSCIS pick, with link 0.78.2's filter and order (.lnk_pscis_pick_order)
pick_filter <- "name_score != -100 AND width_order_score != -100 AND multiple_match_ind IS NULL"
pick_order <- c("name_score DESC",
                paste("CASE WHEN modelled_xing_dist_instream IS NOT NULL",
                      "THEN distance_to_stream - (distance_to_stream * 0.1) ELSE distance_to_stream END ASC"),
                "linear_feature_id ASC", "modelled_xing_dist ASC", "modelled_crossing_id ASC NULLS LAST")
fresh::frs_candidates_pick(conn, table_in = "pg_temp.knw_pscis_s150", table_to = "pg_temp.knw_pscis_picked",
                           col_key = "stream_crossing_id",
                           exp_filter = pick_filter,
                           order_by = pick_order)
groups_built <- q(sprintf("SELECT DISTINCT watershed_group_code FROM %s.log_recompute",
                          schema_full))$watershed_group_code
DBI::dbWriteTable(conn, "knw_pscis_groups", data.frame(watershed_group_code = groups_built), temporary = TRUE,
                  overwrite = TRUE)
# Step 4b-4d: each group's own table (the stream's group), its 5 m clusters and one crossing per position
ex("DROP TABLE IF EXISTS pg_temp.knw_pscis")
ex("CREATE TABLE pg_temp.knw_pscis AS
    SELECT p.*, 'snap'::text AS placed_by FROM pg_temp.knw_pscis_picked p
    JOIN pg_temp.knw_pscis_groups g USING (watershed_group_code)")
ex("
WITH clusters AS (
  SELECT stream_crossing_id, watershed_group_code,
         ST_ClusterDBSCAN(geom_snapped, 5, 1) OVER (PARTITION BY watershed_group_code) AS cid
  FROM pg_temp.knw_pscis),
de_duped AS (
  SELECT DISTINCT ON (c.watershed_group_code, cid) c.stream_crossing_id
  FROM clusters c JOIN pg_temp.knw_pscis p ON c.stream_crossing_id = p.stream_crossing_id
  ORDER BY c.watershed_group_code, cid, p.distance_to_stream ASC, p.assessment_date DESC NULLS LAST,
           p.modelled_crossing_id ASC NULLS LAST, p.stream_crossing_id ASC)
DELETE FROM pg_temp.knw_pscis WHERE stream_crossing_id NOT IN (SELECT stream_crossing_id FROM de_duped)")
dedup_position <- "
WITH winners AS (
  SELECT DISTINCT ON (watershed_group_code, blue_line_key, downstream_route_measure) stream_crossing_id,
         watershed_group_code
  FROM pg_temp.knw_pscis
  ORDER BY watershed_group_code, blue_line_key, downstream_route_measure, distance_to_stream ASC,
           stream_crossing_id ASC)
DELETE FROM pg_temp.knw_pscis p
WHERE NOT EXISTS (SELECT 1 FROM winners w WHERE w.stream_crossing_id = p.stream_crossing_id
                    AND w.watershed_group_code = p.watershed_group_code)"
ex(dedup_position)
# Step 5: the xref overrides replace the snap for every crossing they name
ex("DELETE FROM pg_temp.knw_pscis WHERE stream_crossing_id IN (SELECT stream_crossing_id FROM pg_temp.knw_pscis_xref)")
ex("
INSERT INTO pg_temp.knw_pscis (stream_crossing_id, modelled_crossing_id, linear_feature_id, blue_line_key,
  downstream_route_measure, watershed_group_code, distance_to_stream, geom_snapped, stream_name,
  downstream_channel_width, crossing_type_code, assessment_date, gnis_name, stream_order, placed_by)
SELECT DISTINCT ON (u.watershed_group_code, u.stream_crossing_id) u.stream_crossing_id, u.modelled_crossing_id,
  u.linear_feature_id, u.blue_line_key, u.downstream_route_measure, u.watershed_group_code, u.distance_to_stream,
  u.geom_snapped, a.stream_name, a.downstream_channel_width, a.current_crossing_type_code, a.assessment_date,
  u.gnis_name, u.stream_order, 'xref'
FROM (
  SELECT 1 AS branch_rank, x.stream_crossing_id, x.modelled_crossing_id, m.linear_feature_id, m.blue_line_key,
    CEIL(GREATEST(s.downstream_route_measure, FLOOR(LEAST(s.upstream_route_measure,
      (ST_LineLocatePoint(s.geom, ST_ClosestPoint(s.geom, ST_GeometryN(p.geom, 1))) * s.length_metre)
        + s.downstream_route_measure)))) AS downstream_route_measure,
    m.watershed_group_code, ST_Distance(p.geom, ST_ClosestPoint(s.geom, ST_GeometryN(p.geom, 1))) AS distance_to_stream,
    ST_ClosestPoint(s.geom, ST_GeometryN(p.geom, 1)) AS geom_snapped, s.gnis_name, s.stream_order
  FROM pg_temp.knw_pscis_xref x
  JOIN fresh.modelled_stream_crossings m ON x.modelled_crossing_id = m.modelled_crossing_id
  JOIN whse_basemapping.fwa_stream_networks_sp s ON m.linear_feature_id = s.linear_feature_id
  JOIN whse_fish.pscis_assessment_svw p ON x.stream_crossing_id = p.stream_crossing_id
  WHERE x.modelled_crossing_id IS NOT NULL
  UNION ALL
  SELECT 2, x.stream_crossing_id, x.modelled_crossing_id, x.linear_feature_id, s.blue_line_key,
    CEIL(GREATEST(s.downstream_route_measure, FLOOR(LEAST(s.upstream_route_measure,
      (ST_LineLocatePoint(s.geom, ST_ClosestPoint(s.geom, ST_GeometryN(p.geom, 1))) * s.length_metre)
        + s.downstream_route_measure)))),
    s.watershed_group_code, ST_Distance(p.geom, ST_ClosestPoint(s.geom, ST_GeometryN(p.geom, 1))),
    ST_ClosestPoint(s.geom, ST_GeometryN(p.geom, 1)), s.gnis_name, s.stream_order
  FROM pg_temp.knw_pscis_xref x
  JOIN whse_basemapping.fwa_stream_networks_sp s ON x.linear_feature_id = s.linear_feature_id
  JOIN whse_fish.pscis_assessment_svw p ON x.stream_crossing_id = p.stream_crossing_id
  WHERE x.linear_feature_id IS NOT NULL
) u
JOIN pg_temp.knw_pscis_groups g USING (watershed_group_code)
JOIN whse_fish.pscis_assessment_svw a ON a.stream_crossing_id = u.stream_crossing_id
ORDER BY u.watershed_group_code, u.stream_crossing_id, u.branch_rank")
ex(dedup_position)

# ---- placement measures ------------------------------------------------------------------------------------------
pl <- q(sprintf("
SELECT p.stream_crossing_id, p.watershed_group_code, p.linear_feature_id, p.blue_line_key,
       p.downstream_route_measure::double precision AS downstream_route_measure, p.distance_to_stream, p.placed_by,
       p.name_score, p.width_order_score, p.modelled_xing_dist_instream, p.stream_order, p.crossing_type_code,
       p.stream_name, f.gnis_name,
       replace(UPPER(p.stream_name), ' CR.', ' CREEK') = UPPER(p.gnis_name) AS name_match,
       a.stream_slope, a.current_barrier_result_code AS barrier_result,
       f.gradient AS fwa_gradient, f.downstream_route_measure AS fwa_line_start_m,
       EXISTS (SELECT 1 FROM %1$s.barriers_pscis_unified b WHERE b.blue_line_key = p.blue_line_key
                 AND b.watershed_group_code = p.watershed_group_code
                 AND abs(b.downstream_route_measure - p.downstream_route_measure) <= %2$s) AS at_link_barrier
FROM pg_temp.knw_pscis p
JOIN whse_fish.pscis_assessment_svw a ON a.stream_crossing_id = p.stream_crossing_id
JOIN whse_basemapping.fwa_stream_networks_sp f ON f.linear_feature_id = p.linear_feature_id
ORDER BY p.stream_crossing_id, p.watershed_group_code", schema_full, confirm_m))
pl <- pl |>
  mutate(name_match = name_match %in% TRUE,
         confirmed = name_match | at_link_barrier,
         snap_band = cut(distance_to_stream, snap_bands, include.lowest = TRUE, dig.lab = 4))
twice <- pl$stream_crossing_id[duplicated(pl$stream_crossing_id)]
say("")
say(paste("Placed: %d crossings in the %d groups link built (%d placed in two groups by the xref, each kept once,",
          "in the first group by code); by the snap %d, by the xref %d."),
    n_distinct(pl$stream_crossing_id), length(groups_built), length(unique(twice)), sum(pl$placed_by == "snap"),
    sum(pl$placed_by == "xref"))
pl <- pl |>
  arrange(stream_crossing_id, placed_by != "xref", watershed_group_code) |>
  distinct(stream_crossing_id, .keep_all = TRUE)
# link's own placement, where it is persisted: its PSCIS barrier rows (barriers only, no crossing id)
nb <- q(sprintf("SELECT count(*)::int AS n FROM %s.barriers_pscis_unified", schema_full))$n
cols_pos <- c("blue_line_key", "watershed_group_code", "downstream_route_measure")
DBI::dbWriteTable(conn, "knw_pscis_pl", as.data.frame(pl[, cols_pos]), temporary = TRUE, overwrite = TRUE)
nb_hit <- q(sprintf("SELECT count(*)::int AS n FROM %s.barriers_pscis_unified b WHERE EXISTS (
                       SELECT 1 FROM pg_temp.knw_pscis_pl p WHERE p.blue_line_key = b.blue_line_key
                         AND p.watershed_group_code = b.watershed_group_code
                         AND abs(p.downstream_route_measure - b.downstream_route_measure) <= %s)",
                    schema_full, confirm_m))$n
say(paste("link's own PSCIS barrier rows (%s.barriers_pscis_unified): %d, of which %s have a crossing placed here",
          "within %g m on the same blue line."), schema_full, nb, pct(nb_hit, nb), confirm_m)
bar <- pl$barrier_result %in% c("BARRIER", "POTENTIAL")
say(paste("Placed crossings (with or without a slope) PSCIS calls a barrier or potential barrier: %d; at one of",
          "link's barrier rows: %s."), sum(bar), pct(sum(pl$at_link_barrier[bar]), sum(bar)))
# the leftover working tables of an unrecorded run: another reading of link's pick
wk <- q("SELECT table_schema FROM information_schema.columns
         WHERE table_schema LIKE 'working\\_%' AND table_name = 'pscis'
           AND column_name IN ('stream_crossing_id', 'blue_line_key', 'downstream_route_measure')
         GROUP BY table_schema HAVING count(*) = 3 ORDER BY table_schema")$table_schema
if (length(wk)) {
  wkp <- q(paste(sprintf("SELECT stream_crossing_id, blue_line_key AS wk_blk,
                                 downstream_route_measure::double precision AS wk_m FROM %s.pscis", wk),
                 collapse = " UNION ALL ")) |>
    distinct(stream_crossing_id, .keep_all = TRUE)
  cmp <- inner_join(pl, wkp, by = "stream_crossing_id")
  say(paste("Leftover working_<wsg>.pscis tables (an unrecorded run): %d tables, %d crossings; of the %d placed here",
            "too, same blue line %s, and of those within 1 m %s."), length(wk), nrow(wkp), nrow(cmp),
      pct(sum(cmp$wk_blk == cmp$blue_line_key), nrow(cmp)),
      pct(sum(cmp$wk_blk == cmp$blue_line_key & abs(cmp$wk_m - cmp$downstream_route_measure) <= 1),
          sum(cmp$wk_blk == cmp$blue_line_key)))
}

# ---- the funnel: every assessment before any filter -------------------------------------------------------------
pl_slope <- filter(pl, slope_keep(stream_slope))
say("")
fun <- q("SELECT sum((stream_slope < 0)::int)::int AS neg, sum((stream_slope = 0)::int)::int AS zero,
                  sum((stream_slope >= 0)::int)::int AS kept FROM whse_fish.pscis_assessment_svw")
stopifnot(fun$kept + fun$neg == prov$with_slope)
say(paste("Funnel: %d assessments; %d with a stream slope; %d of those negative (dropped), %d zero (kept), %d kept;",
          "placed %d of the %d kept (%d negative and %d zero among all placed crossings)."), prov$rows,
    prov$with_slope, fun$neg, fun$zero, fun$kept, nrow(pl_slope), fun$kept, sum(pl$stream_slope < 0, na.rm = TRUE),
    sum(pl$stream_slope == 0, na.rm = TRUE))
block("placement by snap band (crossings with a kept slope)",
      pl_slope |>
        group_by(snap_band) |>
        summarise(crossings = n(), name_match_pct = round(100 * mean(name_match), 1),
                  at_link_barrier_pct = round(100 * mean(at_link_barrier), 1),
                  confirmed_pct = round(100 * mean(confirmed), 1),
                  width_order_minus25 = sum(width_order_score %in% -25),
                  modelled_xing_within_100m_pct = round(100 * mean(!is.na(modelled_xing_dist_instream)), 1),
                  modelled_xing_instream_p50_m = round(median(modelled_xing_dist_instream, na.rm = TRUE), 1),
                  by_xref = sum(placed_by == "xref"), .groups = "drop"))
conf_share <- mean(pl_slope$confirmed)
say("Confirmed (name match, or within %g m of a link PSCIS barrier row): %s; the bar set before the run is %.0f %%%s.",
    confirm_m, pct(sum(pl_slope$confirmed), nrow(pl_slope)), 100 * confirm_min,
    if (conf_share < confirm_min) ": UNDER it, so placement is the larger error" else ": over it")
# the barrier test is agreement with link's own placement (the same match), not with the ground; the name test is
# the independent one, where it can be applied: a PSCIS name that names a stream and a picked line with a name
nm_ok <- !is.na(pl_slope$stream_name) & !grepl("TRIB|UNNAMED", toupper(pl_slope$stream_name)) &
  !is.na(pl_slope$gnis_name)
say(paste("Of those, link's barrier rows agree with this placement by construction (the same match). The name test",
          "where it applies (a PSCIS name that is not blank, a tributary or unnamed, and a named picked line): %d",
          "crossings, names matching %s."), sum(nm_ok), pct(sum(pl_slope$name_match[nm_ok]), sum(nm_ok)))

# ---- the segments on each side ------------------------------------------------------------------------------------
v <- transmute(pl_slope, site_visit = as.character(stream_crossing_id), watershed_group_code, blue_line_key,
               downstream_route_measure)
up <- knw_link_place(conn, v, schema_full)
say("")
say("On %s: %d of %d placed on a segment; overlap check %d points, largest %.4f m.", schema_full, nrow(up$placed),
    nrow(v), up$overlap$n, up$overlap$max_overlap)
acc_cols <- paste0("access_", tolower(up$species_access))
up_t <- up$placed |>
  transmute(site_visit, up_id = id_segment, offset_m = segment_start_offset_m, d0 = segment_downstream_m,
            up_gradient = segment_gradient, up_length_m = segment_length_m, up_edge = segment_edge_type,
            up_order = segment_stream_order, up_wbkey = segment_waterbody_key,
            across(all_of(acc_cols), ~ .x, .names = "up_{.col}"))
# where a segment starts at or just above the crossing (link's window, -1 to 5 m), the segment ending there is the
# one below; a crossing inside a segment has it on both sides
up_t <- up_t |> mutate(break_class = case_when(abs(offset_m) <= 1 ~ "at a break",
                                               offset_m > 1 & offset_m <= 5 ~ "just below a break (1-5 m)",
                                               TRUE ~ "inside a segment"))
k <- inner_join(v, up_t, by = "site_visit") |>
  filter(break_class != "inside a segment") |>
  transmute(site_visit, watershed_group_code, blue_line_key, d0)
DBI::dbWriteTable(conn, "knw_pscis_d0", as.data.frame(k), temporary = TRUE, overwrite = TRUE)
dn_t <- q(sprintf("
SELECT DISTINCT ON (t.site_visit) t.site_visit, s.id_segment AS dn_id, s.gradient AS dn_gradient,
       s.length_metre AS dn_length_m, s.edge_type AS dn_edge, s.waterbody_key AS dn_wbkey, %2$s
FROM pg_temp.knw_pscis_d0 t
JOIN %1$s.streams s ON s.watershed_group_code = t.watershed_group_code AND s.blue_line_key = t.blue_line_key
 AND abs(s.upstream_route_measure - t.d0) <= 0.01
LEFT JOIN %1$s.streams_access a ON a.id_segment = s.id_segment AND a.watershed_group_code = s.watershed_group_code
ORDER BY t.site_visit, s.downstream_route_measure DESC, s.id_segment", schema_full,
                  paste0("a.", acc_cols, " AS dn_", acc_cols, collapse = ", ")))
# whether a break is an Atlas line's own start (any line on the blue line starting within 1 m), or a cut of link's
atlas_start <- q("SELECT t.site_visit, EXISTS (SELECT 1 FROM whse_basemapping.fwa_stream_networks_sp f
                    WHERE f.blue_line_key = t.blue_line_key AND abs(f.downstream_route_measure - t.d0) <= 1)
                    AS atlas_start
                  FROM pg_temp.knw_pscis_d0 t")
x <- left_join(up_t, dn_t, by = "site_visit") |> left_join(atlas_start, by = "site_visit")
inside <- x$break_class == "inside a segment"
x$dn_id[inside] <- x$up_id[inside]
for (cc in c("gradient", "length_m", "edge", "wbkey", acc_cols)) {
  x[[paste0("dn_", cc)]][inside] <- x[[paste0("up_", cc)]][inside]
}
say(paste("Break class: %s. A segment below found for %s of those at or below a break (none: the line's mouth, %d",
          "with d0 < 1 m)."),
    paste(sprintf("%s %d", names(table(x$break_class)), table(x$break_class)), collapse = ", "),
    pct(sum(!inside & !is.na(x$dn_id)), sum(!inside)), sum(!inside & is.na(x$dn_id) & x$d0 < 1))

# the published reading: each side's minimal parent's gradient
keys <- bind_rows(transmute(x, site_visit, id_segment = up_id), transmute(x, site_visit, id_segment = dn_id)) |>
  filter(!is.na(id_segment)) |>
  left_join(transmute(pl_slope, site_visit = as.character(stream_crossing_id), watershed_group_code),
            by = "site_visit") |>
  distinct(watershed_group_code, id_segment)
par <- knw_parent_read(conn, schema_full, schema_min, keys = as.data.frame(keys))
pp <- attr(par, "provenance")
say("Parent table: %s rows, full run %s, minimal run %s (link %s).", pp$rows, pp$run_uid_full, pp$run_uid_minimal,
    substr(pp$link_sha_minimal, 1, 7))
if (!identical(pp$run_uid_minimal, run_min)) stop("the parent table names minimal run ", pp$run_uid_minimal,
                                                  ", not the published ", run_min, call. = FALSE)
par <- tibble::as_tibble(par) |> transmute(watershed_group_code = wsg, id_segment, gradient_minimal, straddle_m)
x <- x |>
  left_join(transmute(pl_slope, site_visit = as.character(stream_crossing_id), watershed_group_code),
            by = "site_visit") |>
  left_join(rename(par, up_id = id_segment, up_parent = gradient_minimal, up_straddle_m = straddle_m),
            by = c("watershed_group_code", "up_id")) |>
  left_join(rename(par, dn_id = id_segment, dn_parent = gradient_minimal, dn_straddle_m = straddle_m),
            by = c("watershed_group_code", "dn_id"))
mn <- knw_link_place(conn, v, schema_min)$placed |> transmute(site_visit, min_gradient = segment_gradient)
x <- left_join(x, mn, by = "site_visit")
say(paste("A direct placement on %s: %d crossings; its gradient differs from the parent read above the crossing at",
          "%d (a full segment straddling two minimal ones, or the window taking another segment)."), schema_min,
    nrow(mn), sum(abs(x$min_gradient - x$up_parent) > 1e-9, na.rm = TRUE))

# the stream branch: the tuning's edge types and no river, lake, wetland or manmade polygon (either side)
wbk <- unique(na.omit(c(x$up_wbkey, x$dn_wbkey)))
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
x <- x |>
  mutate(up_poly = poly$kind[match(up_wbkey, poly$waterbody_key)],
         dn_poly = poly$kind[match(dn_wbkey, poly$waterbody_key)],
         stream_branch = up_edge %in% edge_stream & dn_edge %in% edge_stream & is.na(up_poly) & is.na(dn_poly))

d <- pl_slope |>
  mutate(site_visit = as.character(stream_crossing_id)) |>
  inner_join(x, by = c("site_visit", "watershed_group_code"))
d <- d |> mutate(meas = stream_slope / 100,
                 link_cut = break_class != "inside a segment" & !(atlas_start %in% TRUE))
sb <- filter(d, stream_branch)
say("On the stream branch (edge types %s on both sides, no river, lake, wetland or manmade polygon): %d of %d.",
    paste(edge_stream, collapse = ","), nrow(sb), nrow(d))
say(paste("At or just below a break: %s of the stream branch; of those, the break is not an Atlas line's own start",
          "(no Atlas line on the blue line starts within 1 m: link's cut) at %s. An upper bound on agreement with",
          "link's cuts: link cuts only the crossings its break",
          "order and filters keep."),
    pct(sum(sb$break_class != "inside a segment"), nrow(sb)),
    pct(sum(sb$link_cut), sum(sb$break_class != "inside a segment")))

# ---- distance above a large river --------------------------------------------------------------------------------
starts <- distinct(d, blue_line_key, downstream_route_measure)
connector <- function() DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
wl <- knw_link_walks(connector, as.data.frame(starts), q_grid = q_walk, sources = "pick", workers = 4L,
                     cache = "knw.walk_cache")
cs <- attr(wl, "cache")
say("")
say(paste("Walks from %d crossing positions on `pick`, %s m3/s: %s start-and-source pairs read from the walk cache,",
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
sb <- filter(d, stream_branch)

# ---- agreement ----------------------------------------------------------------------------------------------------
agree <- knw_gradient_agree
against <- c(parent_up = "up_parent", parent_dn = "dn_parent", full_up = "up_gradient", full_dn = "dn_gradient",
             minimal_direct = "min_gradient", atlas_line = "fwa_gradient")
all_ways <- function(z, grp = NULL, cols = against) {
  f <- function(dd) bind_rows(lapply(cols, function(cc) agree(dd$meas, dd[[cc]])), .id = "against")
  if (is.null(grp)) return(f(z))
  z |> group_by(across(all_of(grp))) |> group_modify(~ f(.x)) |> ungroup()
}
brief <- against[c("parent_up", "parent_dn", "atlas_line")]
block("stream slope against each gradient, every placed crossing with a kept slope", all_ways(d))
block("the same, on the stream branch", all_ways(sb))
block("stream branch, by the parent gradient's step on the tuning's ladder (above the crossing)",
      all_ways(mutate(sb, parent_up_class = cut(up_parent, c(-Inf, 0, ladder, Inf), dig.lab = 4)), "parent_up_class",
               brief))
block("stream branch, by the measured slope's step on the tuning's ladder",
      all_ways(mutate(sb, measured = cut(meas, c(-Inf, 0, ladder, Inf), dig.lab = 4)), "measured", brief))
block("stream branch, by stream order (the picked Atlas line's)", all_ways(sb, "stream_order", brief))
for (qq in q_walk) {
  block(sprintf("stream branch, by distance above a river of %g m3/s (m)", qq),
        all_ways(sb, paste0("dclass_q", qq), brief))
}
block("stream branch, by crossing type", all_ways(sb, "crossing_type_code", brief))
block("stream branch, by break class", all_ways(sb, "break_class", brief))
block("stream branch, by snap band", all_ways(sb, "snap_band", brief))
block(sprintf("stream branch, confirmed crossings snapped within %g m", snap_bands[3]),
      all_ways(filter(sb, confirmed, distance_to_stream <= snap_bands[3])))
block("stream branch, by whether the crossing is confirmed", all_ways(sb, "confirmed", brief))
say("Zero slopes on the stream branch: %d of %d confirmed crossings, %d of %d unconfirmed; by crossing type %s.",
    sum(sb$meas == 0 & sb$confirmed), sum(sb$confirmed), sum(sb$meas == 0 & !sb$confirmed), sum(!sb$confirmed),
    paste(sprintf("%s %d of %d", names(table(sb$crossing_type_code)),
                  tapply(sb$meas == 0, sb$crossing_type_code, sum), table(sb$crossing_type_code)), collapse = ", "))

# the zeros are not spread evenly (they gather at bridges and unconfirmed crossings, and rise with stream order), so
# every stratum is read again on the crossings with a slope above 0: a stratum's agreement then is not its share of
# zeros
nz <- filter(sb, meas > 0)
say("")
say("Crossings on the stream branch with a slope above 0: %d of %d.", nrow(nz), nrow(sb))
block("slope above 0: against each gradient", all_ways(nz))
block("slope above 0: by whether the crossing is confirmed", all_ways(nz, "confirmed", brief))
block("slope above 0: by snap band", all_ways(nz, "snap_band", brief))
block("slope above 0: by stream order", all_ways(nz, "stream_order", brief))
block(sprintf("slope above 0: by distance above a river of %g m3/s (m)", q_walk[1]),
      all_ways(nz, paste0("dclass_q", q_walk[1]), brief))
block("slope above 0: by crossing type", all_ways(nz, "crossing_type_code", brief))
block(sprintf("slope above 0: confirmed crossings snapped within %g m", snap_bands[3]),
      all_ways(filter(nz, confirmed, distance_to_stream <= snap_bands[3])))
block("zero share on the stream branch by stream order and by crossing type",
      bind_rows(lapply(list(paste("order", sb$stream_order), paste("type", sb$crossing_type_code)), function(k) {
        sb |>
          group_by(stratum = k) |>
          summarise(crossings = n(), zero_pct = round(100 * mean(meas == 0), 1), .groups = "drop")
      })))

# context: FDIS site gradients on the same blue line within fdis_window_m (no second reading at a crossing)
f_vl <- file.path(evidence_dir, "visits_link.csv")
if (file.exists(f_vl)) {
  vl <- read_csv(f_vl, show_col_types = FALSE, guess_max = 1e5,
                 col_types = cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c", hydro_zone = "c"))
  fd <- vl |>
    filter(!is.na(gradient_pct)) |>
    transmute(blue_line_key, fdis_m = downstream_route_measure, fdis = gradient_pct / 100)
  nn <- inner_join(select(sb, stream_crossing_id, blue_line_key, downstream_route_measure, meas, up_parent),
                   fd, by = "blue_line_key", relationship = "many-to-many") |>
    filter(abs(fdis_m - downstream_route_measure) <= fdis_window_m) |>
    group_by(stream_crossing_id) |>
    slice_min(abs(fdis_m - downstream_route_measure), n = 1, with_ties = FALSE) |>
    ungroup()
  say("")
  say(paste("FDIS context (%s, md5 %s): %d stream-branch crossings with an FDIS site gradient within %g m on the same",
            "blue line."),
      sub(path.expand("~"), "~", evidence_dir, fixed = TRUE), substr(unname(tools::md5sum(f_vl)), 1, 8), nrow(nn),
      fdis_window_m)
  block("context: PSCIS slope against the nearest FDIS site gradient (ratio PSCIS/FDIS), and each against the parent",
        bind_rows(pscis_vs_fdis = agree(nn$meas, nn$fdis), pscis_vs_parent = agree(nn$meas, nn$up_parent),
                  fdis_vs_parent = agree(nn$fdis, nn$up_parent), .id = "pair"))
  n2 <- filter(nn, meas > 0)
  block(sprintf("the same, the %d of them with a PSCIS slope above 0", nrow(n2)),
        bind_rows(pscis_vs_fdis = agree(n2$meas, n2$fdis), pscis_vs_parent = agree(n2$meas, n2$up_parent),
                  fdis_vs_parent = agree(n2$fdis, n2$up_parent), .id = "pair"))
} else {
  say("No %s: the FDIS context is skipped.", f_vl)
}

# ---- flips at each published gradient limit -----------------------------------------------------------------------
grp <- read_csv("data/thresholds_groups.csv", show_col_types = FALSE)
lim <- thr |>
  filter(component == "gradient", !is.na(value)) |>
  transmute(rule_id, species_code, stage, key = paste(species_code, stage, sep = "_"), limit = as.numeric(value),
            status)
flip_tbl <- function(pop) {
  bind_rows(lapply(seq_len(nrow(lim)), function(i) {
    g <- grp$watershed_group_code[grp$rule_id == lim$rule_id[i]]
    ac <- paste0("dn_access_", tolower(lim$species_code[i]))
    if (!ac %in% names(pop)) stop("no ", ac, " on ", schema_full, call. = FALSE)
    dd <- pop[pop$watershed_group_code %in% g & !is.na(pop[[ac]]) & pop[[ac]] > 0, , drop = FALSE]
    tune <- read_csv(file.path("data/tune", paste0(lim$key[i], "_tune.csv")), show_col_types = FALSE)
    lad <- sort(unique(tune$grad_max))
    bind_rows(lapply(c("dn_parent", "up_parent", "fwa_gradient"),
                     function(a) knw_gradient_flips(dd, lim$limit[i], a, lad))) |>
      mutate(key = lim$key[i], status = lim$status[i], limit = lim$limit[i], groups = length(g), .before = 1)
  }))
}
flips <- flip_tbl(sb)
block(paste("flips at each published limit: stream-branch crossings in the key's groups whose segment below is",
            "accessible to the species (dn_parent: the parent gradient below the crossing; up_parent: above it;",
            "fwa_gradient: the Atlas line, the sensitivity; band: the modelled gradient within one step of the key's",
            "ladder, meas_band the same window on the slope). The slope is taken on either side of the road, on a",
            "stretch the form does not size; the crew is sent beyond the right-of-way only at a lake, wetland or",
            "river confluence, so the road fill can sit in either reading."),
      flips)
block("the same, on crossings with a slope above 0", flip_tbl(nz))

# ---- write -------------------------------------------------------------------------------------------------------
dir.create(dirname(path_csv), showWarnings = FALSE, recursive = TRUE)
write_csv(select(d, -any_of(c("site_visit"))), path_csv, na = "")
say("")
say("Per-crossing table: %s (ignored: PSCIS is an Access Only layer).", path_csv)
writeLines(log_lines, path_txt)
message("Written ", path_txt)
