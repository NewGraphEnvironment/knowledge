# data-raw/review_grade_check.R
# ---------------------------------------------------------------------------
# The checks the review grades pass before and after their upload (#302; scripts/0326-review-grade.R). Each stops with
# an error when it fails, so nothing after it runs.
#
# STAGE=known      The code on known answers, before a run: grades of the published minimal build in one group per key,
#                  on the published reference, beside the published grade table's own rows. Every segment is there; the
#                  walked distance differs (by more than 5 mm, or in what the walk found) on at most 0.5 % of them
#                  (#162: two databases' walks differ on about 0.1 %); its size differs on at most 0.1 %, and only
#                  where it has no flow of its own and takes its parent line's (the published grades were made before
#                  #161 settled a tie between two parents, knowledge 0.4.32); and where neither differs, the rate is
#                  the published one to its five figures and the grade to one unit in its fifth (the reference is
#                  known to a few parts in 100 million, which can turn a rounding).
# STAGE=published  A run's grades beside the published ones by position on the stream, over stretches accessible in
#                  both builds. Their segments are cut differently and walked from other points, so grades are not
#                  equal; for each key and group the length-weighted mean grade must move by at most 0.1 and the graded
#                  km by at most 10 %. A group with no accessible segment in either passes, and the log names it; one
#                  accessible in one and not in the other fails.
# STAGE=export     A run's rows beside link's published habitat export of the same config: one row each way on the exact
#                  position, for every key with rows, with the same accessible flag.
# STAGE=readback   After the upload: every file the manifest lists has its sha256 in the bucket, and a request with no
#                  credentials is refused.
#
# INPUT:  known: the database holding SCHEMA (fresh_default_minimal, the published run's build), and with `published`
#         the published curves and grade tables (GRADES=TRUE PULL=TRUE scripts/0336-archive.R); published, export and
#         readback: data/publish/review_grade/ from 0326; export and readback: AWS credentials for the bucket
# OUTPUT: data/publish/review_grade_checks.csv (ignored): one row per pass of known, published and export, which 0326
#         reads before an upload; messages; LOG=<path> appends them to a file, pass or fail
# RUN:    STAGE=<stage> Rscript data-raw/review_grade_check.R     (from the repo root)
# ---------------------------------------------------------------------------
pkgload::load_all(quiet = TRUE, helpers = FALSE)
# the code this check is, taken now and asked again before a pass is written
code <- .knw_review_code()
stage <- match.arg(Sys.getenv("STAGE"), c("known", "published", "export", "readback"))
path_log <- Sys.getenv("LOG")
tune_dir <- "data/tune"
dir_set <- "data/publish/review_grade"
say <- function(...) {
  l <- sprintf(...)
  message(l)
  if (nzchar(path_log)) cat(l, "\n", sep = "", file = path_log, append = TRUE)
}
fail <- function(...) {
  say(...)
  stop("STAGE=", stage, " failed", call. = FALSE)
}
ref <- utils::read.csv(file.path(tune_dir, "grade_reference.csv"), colClasses = "character")
duck <- DBI::dbConnect(duckdb::duckdb())
sql <- function(...) DBI::dbGetQuery(duck, sprintf(...))

# the published grade table of a key, held to its record, as a DuckDB view of the groups asked for
published <- function(k, wsg, view = "pub") {
  f <- file.path(tune_dir, paste0(k, "_grades.csv"))
  if (!file.exists(f)) stop(f, " is not here: GRADES=TRUE PULL=TRUE scripts/0336-archive.R")
  rec <- knw_grade_record_read(file.path(tune_dir, paste0(k, "_grades_record.csv")))
  knw_grade_record_check(rec, f)
  DBI::dbExecute(duck, sprintf("
    CREATE OR REPLACE TABLE %s AS
    SELECT CAST(blue_line_key AS BIGINT) AS blk, CAST(downstream_route_measure AS DOUBLE) AS d,
           CAST(upstream_route_measure AS DOUBLE) AS u, watershed_group_code AS wsg,
           CAST(accessible AS BOOLEAN) AS acc, CAST(size AS DOUBLE) AS size, CAST(dist_m AS DOUBLE) AS dist, dist_status,
           CAST(rate AS DOUBLE) AS rate, CAST(grade AS DOUBLE) AS grade
    FROM read_csv('%s', header = true, all_varchar = true, nullstr = '')
    WHERE watershed_group_code IN (%s)", view, f, paste0("'", wsg, "'", collapse = ", ")))
  rec
}

if (stage == "known") {
  schema <- Sys.getenv("SCHEMA", "fresh_default_minimal")
  group_of <- c(BT_rear = "BULK", BT_spawn = "BULK", CH_rear = "BULK", GR_rear = "PINE", ST_rear = "BULK")
  pg <- function() DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
  conn <- pg()
  invisible(knw_db_latency_check(conn, remote = .knw_env_flag("REMOTE")))
  run_uid <- unique(ref$run_uid)
  say("known answers: %s", knw_build_record(conn, schema, run_uid = run_uid)$line)
  DBI::dbDisconnect(conn)
  if (!setequal(names(group_of), ref$key)) stop("name a group for every graded key: ", paste(ref$key, collapse = ", "))
  index <- knw_archive_index_read("data/archive_index.csv")
  for (k in names(group_of)) {
    rec <- published(k, group_of[[k]])
    cv <- .knw_review_curve(file.path(tune_dir, paste0(k, "_curve.rds")), rec, index)
    g <- knw_grade_species(pg, schema, rec$species_code, group_of[[k]], cv$curve, cv$pick, stage = rec$stage,
                           reference = as.numeric(ref$reference[ref$key == k]))$grades
    p <- DBI::dbReadTable(duck, "pub")
    # the published CSV holds a measure to 15 figures
    i <- match(sprintf("%.0f %.6f", g$blue_line_key, g$downstream_route_measure), sprintf("%.0f %.6f", p$blk, p$d))
    if (nrow(g) != nrow(p) || anyNA(i) || anyDuplicated(i)) {
      fail("%s %s: %d segments here, %d published, %d with no partner", k, group_of[[k]], nrow(g), nrow(p), sum(is.na(i)))
    }
    p <- p[i, ]
    same_na <- function(a, b, ok) (is.na(a) & is.na(b)) | (!is.na(a) & !is.na(b) & ok)
    near <- g$dist_status == p$dist_status & same_na(g$dist_m, p$dist, abs(g$dist_m - p$dist) <= 0.005)
    size_ok <- same_na(g$size, p$size, abs(g$size - p$size) <= 1e-9 * p$size)
    moved <- unique(g$linear_feature_id[!size_ok])
    own <- 0
    if (length(moved)) {
      conn <- pg()
      own <- DBI::dbGetQuery(conn, "SELECT count(*)::int AS n FROM discharge.fwa_v1_segment_monthly
                                    WHERE linear_feature_id = ANY($1::bigint[]) AND scenario = 'historical'
                                      AND month = 0 AND pick AND q_m3s IS NOT NULL",
                             params = list(paste0("{", paste(sprintf("%.0f", moved), collapse = ","), "}")))$n
      DBI::dbDisconnect(conn)
    }
    same <- near & size_ok
    unit <- 10^(floor(log10(p$grade) + 1e-9) - 4)
    ok_rate <- same_na(g$rate, p$rate, abs(signif(g$rate, 5) - p$rate) <= 1e-9 * p$rate)
    ok_grade <- same_na(g$grade, p$grade, abs(signif(g$grade, 5) - p$grade) <= 1.001 * unit)
    far <- mean(!near)
    say(paste("  %s %s: %d segments, %d graded; distance differs on %d (%.3f %%), size on %d, %d of them with a flow",
              "of their own; where neither does, %d rates and %d grades differ"), k, group_of[[k]], nrow(g),
        sum(!is.na(g$grade)), sum(!near), 100 * far, sum(!size_ok), own, sum(same & !ok_rate), sum(same & !ok_grade))
    if (!any(!is.na(g$grade))) fail("%s: nothing graded, so nothing was checked", k)
    if (far > 0.005 || mean(!size_ok) > 0.001 || own > 0 || any(same & !(ok_rate & ok_grade))) fail("%s: not the published grades", k)
  }
}

if (stage != "known") {
  man <- jsonlite::read_json(file.path(dir_set, "manifest.json"))
  sha <- .knw_review_parts(man)
  parts <- names(sha)
  say("%s: set of link run %s, knowledge %s", stage, man$provenance$link_run_uid,
      substr(man$provenance$published_from_commit, 1, 7))
  here <- vapply(file.path(dir_set, parts), .knw_sha256, "")
  if (!identical(unname(here), unname(sha))) fail("the set on disk is not the one its manifest lists")
  DBI::dbExecute(duck, sprintf("CREATE TABLE new AS SELECT species_code || '_' || stage AS key, * FROM
                                read_parquet('%s/grades/*/*/part.parquet', hive_partitioning = false)", dir_set))
}

if (stage == "published") {
  bad <- 0L
  none <- character()
  for (k in ref$key) {
    wsg <- sql("SELECT DISTINCT watershed_group_code AS w FROM new WHERE key = '%s' ORDER BY 1", k)$w
    if (!length(wsg)) fail("%s: a graded key with no rows", k)
    invisible(published(k, wsg))
    r <- sql("
      WITH n AS (SELECT * FROM new WHERE key = '%s'),
           o AS (SELECT n.watershed_group_code AS wsg, least(n.upstream_route_measure, p.u) -
                        greatest(n.downstream_route_measure, p.d) AS m, n.grade AS gn, p.grade AS gp
                 FROM n JOIN pub p ON p.blk = n.blue_line_key AND p.d < n.upstream_route_measure
                                   AND p.u > n.downstream_route_measure
                 WHERE n.accessible AND p.acc),
           s AS (SELECT wsg, sum(m) / 1000 AS km, sum(m) FILTER (WHERE gn IS NOT NULL) / 1000 AS km_new,
                        sum(m) FILTER (WHERE gp IS NOT NULL) / 1000 AS km_pub,
                        sum(m * gn) FILTER (WHERE gn IS NOT NULL AND gp IS NOT NULL) /
                          sum(m) FILTER (WHERE gn IS NOT NULL AND gp IS NOT NULL) AS mean_new,
                        sum(m * gp) FILTER (WHERE gn IS NOT NULL AND gp IS NOT NULL) /
                          sum(m) FILTER (WHERE gn IS NOT NULL AND gp IS NOT NULL) AS mean_pub,
                        sum(m * abs(gn - gp)) FILTER (WHERE gn IS NOT NULL AND gp IS NOT NULL) /
                          sum(m) FILTER (WHERE gn IS NOT NULL AND gp IS NOT NULL) AS mean_abs
                 FROM o GROUP BY 1),
           cn AS (SELECT watershed_group_code AS wsg, count(*) AS n_new, count(*) FILTER (WHERE accessible) AS acc_new
                  FROM n GROUP BY 1),
           cp AS (SELECT wsg, count(*) AS n_pub, count(*) FILTER (WHERE acc) AS acc_pub FROM pub GROUP BY 1)
      SELECT cn.wsg, n_new, acc_new, coalesce(n_pub, 0) AS n_pub, coalesce(acc_pub, 0) AS acc_pub, km, km_new, km_pub,
             mean_new, mean_pub, mean_abs
      FROM cn LEFT JOIN cp USING (wsg) LEFT JOIN s USING (wsg) ORDER BY 1", k)
    if (!setequal(r$wsg, wsg)) fail("%s: %d groups compared, not %d", k, nrow(r), length(wsg))
    why <- .knw_review_moved(r)
    for (i in seq_len(nrow(r))) {
      x <- r[i, ]
      if (why[i] %in% "none accessible") {
        say("  %s %s: none of %.0f segments here, nor of %.0f published, is accessible: nothing to compare", k, x$wsg,
            x$n_new, x$n_pub)
        none <- c(none, paste(k, x$wsg))
        next
      }
      say("  %s %s: %.0f km accessible in both; graded %.0f km here, %.0f published; mean grade %.3f here, %.3f published; mean difference either way %.3f%s",
          k, x$wsg, x$km, x$km_new, x$km_pub, x$mean_new, x$mean_pub, x$mean_abs,
          if (is.na(why[i])) "" else paste0("  <- ", why[i]))
      bad <- bad + !is.na(why[i])
    }
  }
  if (bad) fail("%d key and group pairs failed (limits: 0.1 in the mean grade, 10 %% in graded km)", bad)
  if (length(none)) say("  passed with nothing to compare: %s", paste(none, collapse = ", "))
}

if (stage == "export") {
  root <- "s3://fresh-bc/habitat/fwa/v1/segment/"
  tmp <- tempfile("export")
  cfg <- man$provenance$link_config
  for (k in sql("SELECT DISTINCT key FROM new ORDER BY 1")$key) {
    sp <- sub("_.*", "", k)
    rel <- sprintf("config=%s/species=%s", cfg, sp)
    if (!dir.exists(file.path(tmp, rel))) {
      .knw_aws(c("s3", "cp", paste0(root, rel, "/"), file.path(tmp, rel), "--recursive", "--only-show-errors"))
    }
    r <- sql("
      WITH n AS (SELECT * FROM new WHERE key = '%s'),
           e AS (SELECT * FROM read_parquet('%s/*.parquet', hive_partitioning = false)
                 WHERE watershed_group_code IN (SELECT DISTINCT watershed_group_code FROM n)),
           j AS (SELECT n.blue_line_key AS nk, e.blue_line_key AS ek, n.accessible AS na, e.accessible AS ea
                 FROM n FULL JOIN e USING (blue_line_key, downstream_route_measure, upstream_route_measure,
                                           watershed_group_code))
      SELECT (SELECT count(*) FROM n) AS n_new, (SELECT count(*) FROM e) AS n_export, count(*) AS joined,
             count(*) FILTER (WHERE nk IS NULL) AS only_export, count(*) FILTER (WHERE ek IS NULL) AS only_new,
             count(*) FILTER (WHERE na IS DISTINCT FROM ea) AS access_differs FROM j", k, file.path(tmp, rel))
    say("  %s: %d rows here, %d in link's export, %d joined; %d only in the export, %d only here; accessible differs on %d",
        k, r$n_new, r$n_export, r$joined, r$only_export, r$only_new, r$access_differs)
    if (r$n_new == 0 || r$n_new != r$n_export || r$joined != r$n_new || r$only_export || r$only_new || r$access_differs) {
      fail("%s: the grades do not join link's export one to one", k)
    }
  }
}

if (stage == "readback") {
  tmp <- tempfile("readback")
  root <- "s3://fresh-bc/habitat/review_grade/"
  got <- vapply(c(parts, "manifest.json", "receipt.json"), function(p) {
    f <- file.path(tmp, p)
    dir.create(dirname(f), recursive = TRUE, showWarnings = FALSE)
    .knw_aws(c("s3", "cp", paste0(root, p), f, "--only-show-errors"))
    .knw_sha256(f)
  }, "")
  want <- c(sha, .knw_sha256(file.path(dir_set, "manifest.json")), .knw_sha256(file.path(dir_set, "receipt.json")))
  if (!identical(unname(got), unname(want))) fail("the bucket's copy differs in %s", paste(names(got)[got != want], collapse = ", "))
  # both public addresses of a file this prefix's reader needs credentials for: S3's own, and the one readers are given
  urls <- c("https://fresh-bc.s3.us-west-2.amazonaws.com/habitat/review_grade/manifest.json",
            "https://fresh-bc.data.a11s.one/habitat/review_grade/manifest.json")
  codes <- vapply(urls, function(u) curl::curl_fetch_memory(u)$status_code, integer(1))
  say("  %d files read back with their sha256; requests with no credentials answer %s", length(got),
      paste(codes, collapse = " and "))
  if (any(codes != 403L)) fail("the manifest is not refused to a request with no credentials")
}
DBI::dbDisconnect(duck, shutdown = TRUE)
# the pass an upload asks for (0326): of this code, and of this set for the checks of a set
if (stage %in% c("known", "published", "export")) {
  .knw_review_code_held(code)
  .knw_review_pass("data/publish/review_grade_checks.csv", stage, code,
                   if (stage == "known") NA_character_ else .knw_review_set(man))
}
say("STAGE=%s passed", stage)
