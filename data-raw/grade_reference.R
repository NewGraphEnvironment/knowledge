# data-raw/grade_reference.R
# ---------------------------------------------------------------------------
# The published run's reference rates: for each graded key, the expected-use rate that reads as a grade of 1 (#302).
# scripts/0320 takes it as the 95th percentile of the rate over a species' accessible stream-branch segments in all its
# groups, and only prints it, to four decimals. A few groups graded on their own would take another scale, so the
# review grades (scripts/0326-review-grade.R) are read against these.
#
# HOW: every grade table holds `rate` and `grade = rate / reference` (capped at 1), each rounded to five figures. So
#   each row with a grade below 1 allows the reference a small interval, and one reference made the table only if every
#   row's interval shares some ground: over about a million rows that common interval is a few parts in 100 million
#   wide, and its middle is the reference written. (The median of rate / grade is not used: where many rows share one
#   low rate it is that row's rounding, and for bull trout spawning it fell just outside the common interval.
#   Recomputing a grade from the rounded rate misses the fifth figure on about half the rows, which says nothing.)
#   It is then held to its definition: the 95th percentile of the written rates over the accessible segments on the
#   record's reference edge types, within the rounding of a five-figure rate.
#
# INPUT:  data/tune/<key>_grades_record.csv (tracked) and the grade tables they describe, ignored:
#         PULL=TRUE GRADES=TRUE KEYS=BT_rear,BT_spawn,CH_rear,GR_rear,ST_rear Rscript scripts/0336-archive.R
# OUTPUT: data/tune/grade_reference.csv (tracked): one row per key whose grades are published, with its table's md5.
#         test-grade_reference.R holds each row to its record, so a promotion stales it: rerun this after one.
# RUN:    Rscript data-raw/grade_reference.R      (from the repo root; no database; one to two minutes, most of it reading 8 GB)
# ---------------------------------------------------------------------------
pkgload::load_all(quiet = TRUE)

tune_dir <- "data/tune"
out <- file.path(tune_dir, "grade_reference.csv")
rfiles <- sort(list.files(tune_dir, "_grades_record\\.csv$", full.names = TRUE), method = "radix")
if (!length(rfiles)) stop("no grade records in ", tune_dir)
conn <- DBI::dbConnect(duckdb::duckdb())
# half a unit in the fifth figure of x: what rounding to five figures can have moved it by. The 1e-9 keeps a power of
# ten in its own decade where log10() lands a hair under it
half <- function(x) sprintf("0.5 * pow(10, floor(log10(%s) + 1e-9) - 4)", x)

rows <- lapply(rfiles, function(rf) {
  rec <- knw_grade_record_read(rf)
  key <- paste(rec$species_code, rec$stage, sep = "_")
  if (identical(rec$grade_withheld, "TRUE")) {
    message(key, ": grades withheld, no reference")
    return(NULL)
  }
  g <- sub("_record\\.csv$", ".csv", rf)
  if (!file.exists(g)) stop(g, " is not here: restore it with PULL=TRUE GRADES=TRUE scripts/0336-archive.R")
  knw_grade_record_check(rec, g)
  edges <- as.integer(strsplit(rec$ref_edge, ";", fixed = TRUE)[[1]])
  r <- DBI::dbGetQuery(conn, sprintf("
    WITH t AS (SELECT CAST(rate AS DOUBLE) AS r, CAST(grade AS DOUBLE) AS g, CAST(accessible AS BOOLEAN) AS acc,
                      CAST(edge_type AS INTEGER) AS e
               FROM read_csv('%s', header = true, all_varchar = true, nullstr = ''))
    SELECT count(*) FILTER (WHERE g < 1 AND g > 0) AS n,
           count(*) FILTER (WHERE g IS NOT NULL) AS n_graded,
           max((r - %s) / (g + %s)) FILTER (WHERE g < 1 AND g > 0) AS lo,
           min((r + %s) / (g - %s)) FILTER (WHERE g < 1 AND g > 0) AS hi,
           quantile_cont(r, 0.95) FILTER (WHERE acc AND r IS NOT NULL AND e IN (%s)) AS q95
    FROM t", g, half("r"), half("g"), half("r"), half("g"), paste(edges, collapse = ", ")))
  if (r$n < 1000) stop(key, ": only ", r$n, " rows graded below 1 to read the reference from")
  if (!(r$lo <= r$hi)) {
    stop(sprintf("%s: no one reference made these grades: one row needs at least %.10g, another at most %.10g", key,
                 r$lo, r$hi))
  }
  r$reference <- (r$lo + r$hi) / 2
  # the percentile of rates rounded to five figures is the reference to within that rounding
  tol <- 0.5 * 10^(floor(log10(r$reference)) - 4)
  if (abs(r$q95 - r$reference) > tol * (1 + 1e-6)) {
    stop(sprintf("%s: the 95th percentile of the written rates, %.10g, is not the reference %.10g", key, r$q95,
                 r$reference))
  }
  message(sprintf("%s: reference %.10f (rows allow %.10f to %.10f; 95th percentile of the written rates %.8f; %d rows)",
                  key, r$reference, r$lo, r$hi, r$q95, as.integer(r$n)))
  data.frame(key = key, species_code = rec$species_code, stage = rec$stage, rule = rec$rule,
             reference = signif(r$reference, 12), reference_lo = signif(r$lo, 12), reference_hi = signif(r$hi, 12),
             quantile_written = signif(r$q95, 10), rows_read = r$n, rows_graded = r$n_graded, ref_edge = rec$ref_edge,
             tune_run = rec$tune_run, run_uid = rec$run_uid, evidence_md5 = rec$evidence_md5,
             grades_md5 = rec$grades_md5)
})
DBI::dbDisconnect(conn, shutdown = TRUE)
readr::write_csv(do.call(rbind, rows), out, na = "")
message("wrote ", out)
