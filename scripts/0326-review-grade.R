# scripts/0326-review-grade.R
# ---------------------------------------------------------------------------
# Grade link's tuned build of the review map's watershed groups (#302, in #301), and hand link the grades with what each
# key's rule is and what link draws of it, at a private path link's habitat layers read.
#
# WHY / DESIGN NOTES:
#   - THE PUBLISHED CURVES, NOT A NEW TUNING. A key needs five groups with fish and without to be tuned, and the review
#     draws five, of which only bull trout is modelled in all. The curves were fitted on the slope of link's
#     minimal-network segments, and this build carries that slope: link stores each full segment's minimal parent's
#     gradient in the segment's own `gradient` (token grad-parent), so the segments are read as they stand.
#   - THE PUBLISHED SCALE. A grade is the rate over the 95th percentile of the rates in all a species' groups. A few
#     groups would set another, so each key is graded on the published run's own reference (data/tune/grade_reference.csv,
#     data-raw/grade_reference.R).
#   - EVERY SEGMENT IS KEPT, graded or not, with why a grade is missing (`no_grade`): withheld, not_accessible,
#     no_gradient or no_size, the first that holds. Rows are keyed as link's habitat export keys them, by position on the Freshwater Atlas
#     line, since link's segment ids change from build to build. A key whose grades are withheld (coho rearing: its
#     curve predicts no better than no rule) has its rows, all ungraded. So has westslope cutthroat rearing, whose rule
#     was tuned on six groups, too few to adopt.
#   - THE KEY TABLE says, for all seven species, the status (tuned, underpowered, no response, no stream rule) and what
#     link draws (published, part, default) with the difference in words. It is worked out from the thresholds the build
#     logged, never typed. link's review bundle (default_tuned_review) draws four tuned rules whole (the rearing of bull
#     trout, chinook, coho and steelhead) and one underpowered rule, westslope cutthroat rearing's, whole so that it can
#     be looked at; an underpowered key draws its published rule or `default`'s, and any other is refused. link's
#     `default` sizes these groups by channel width and the tuned build by flow, so a key on `default`'s thresholds does
#     not draw `default`'s own lines there, but for sockeye rearing, which both draw in lakes alone; the words say which.
#   - REFUSED before any grade: a schema that is not link's CONFIG, finished by one run at one clean commit for exactly
#     WSG; another flow load or walk than the published grades'; a curve file that is not the
#     one the run archived; a dirty tree;
#     a database that is not this machine's (REMOTE=TRUE overrides, as 0320).
#   - WHAT IS UPLOADED IS WHAT WAS CHECKED. PUBLISH=TRUE builds the set again and refuses unless every part has the sha256
#     of the set STAGE=published and STAGE=export of data-raw/review_grade_check.R passed, and those and STAGE=known
#     passed on this code (data/publish/review_grade_checks.csv, which that script writes).
#   - PRIVATE. habitat/ is not among the bucket's public prefixes, and a replaced copy there expires after 30 days. The
#     set is replaced whole; a part a later build no longer writes stays in the bucket, so a reader goes by
#     manifest.json. The columns are link's contract: knw_publish() refuses a change of columns over a published set, so
#     one is agreed with link and the old manifest removed first.
#
# INPUT:  the fwapg database holding link's build (PG* or PGSERVICE), LINK_REPO (../link) holding its commit; tracked:
#         data/thresholds.csv, data/tune/grade_reference.csv, data/tune/<key>_grades_record.csv,
#         data/archive_index.csv; ignored:
#         data/tune/<key>_curve.rds (KEYS=BT_rear,BT_spawn,CH_rear,GR_rear,ST_rear PULL=TRUE scripts/0336-archive.R)
# OUTPUT: data/publish/review_grade/ (ignored, emptied first): grades/species_code=<sp>/stage=<stage>/part.parquet,
#         keys.parquet, manifest.json, receipt.json (held to inst/receipt/review_grade.yaml);
#         data/publish/review_grade_{grades,keys}.csv (ignored), the tables the Parquet is written from;
#         LOG=<path> the run's log, written when it finishes; with PUBLISH=TRUE also
#         s3://fresh-bc/habitat/review_grade/ (private). data-raw/review_grade_check.R checks a run before its upload
#         and the upload after it, and its passes (data/publish/review_grade_checks.csv, ignored) are what PUBLISH reads
# RUN:    Rscript scripts/0326-review-grade.R                   (from the repo root, on the database's host)
#         PUBLISH=TRUE Rscript scripts/0326-review-grade.R      (uploads a set that passed its checks,
#                                                                 replacing the last build's)
#         SCHEMA= CONFIG= (default fresh_default_tuned_review, default_tuned_review), WSG=MORR,BULK,PINE,SETN,ELKR,
#         WORKERS=4
# ---------------------------------------------------------------------------
pkgload::load_all(quiet = TRUE, helpers = FALSE)
options(warn = 1)
t0 <- Sys.time()

publish <- .knw_env_flag("PUBLISH")
config <- Sys.getenv("CONFIG", "default_tuned_review")
schema <- Sys.getenv("SCHEMA", "fresh_default_tuned_review")
wsg <- strsplit(Sys.getenv("WSG", "MORR,BULK,PINE,SETN,ELKR"), ",", fixed = TRUE)[[1]]
workers <- as.integer(Sys.getenv("WORKERS", "4"))
link_repo <- Sys.getenv("LINK_REPO", "../link")
path_log <- Sys.getenv("LOG")
tune_dir <- "data/tune"
dir_out <- "data/publish/review_grade"
id <- "habitat/review_grade"
stopifnot(length(wsg) > 0, all(grepl("^[A-Z]{4}$", wsg)), !anyDuplicated(wsg), !is.na(workers), workers >= 1)

log_lines <- character()
say <- function(...) {
  l <- sprintf(...)
  message(l)
  log_lines <<- c(log_lines, l)
}

# the code this run is, taken now: refused where the tree holds changes no commit has
code <- .knw_review_code()
knowledge_git <- .knw_git_state()
.knw_receipt_crate_check()

# ---- the published run: records, references and curves, each held to the others ------------------------------------
rfiles <- sort(list.files(tune_dir, "_grades_record\\.csv$", full.names = TRUE), method = "radix")
recs <- lapply(rfiles, knw_grade_record_read)
names(recs) <- vapply(recs, function(r) paste(r$species_code, r$stage, sep = "_"), character(1))
one <- function(field) {
  v <- unique(vapply(recs, function(r) as.character(r[[field]]), character(1)))
  if (length(v) != 1L) stop("the grade records name ", length(v), " values of ", field, ", not one run's")
  v
}
tune_run <- one("tune_run")
load_graded <- one("discharge_load")
walk_graded <- one("walk_md5")
evidence_md5 <- one("evidence_md5")
withheld <- vapply(recs, function(r) identical(r$grade_withheld, "TRUE"), logical(1))
f_ref <- file.path(tune_dir, "grade_reference.csv")
ref <- utils::read.csv(f_ref, colClasses = "character")
graded <- names(recs)[!withheld]
if (!setequal(ref$key, graded) || anyDuplicated(ref$key) ||
      !identical(ref$grades_md5, unname(vapply(recs[ref$key], function(r) r$grades_md5, character(1))))) {
  stop(f_ref, " is not the published run's: rerun data-raw/grade_reference.R")
}
reference <- stats::setNames(as.numeric(ref$reference), ref$key)
thr <- utils::read.csv("data/thresholds.csv", colClasses = "character", na.strings = "")
for (k in names(recs)) {
  if (!identical(unique(thr$rule[thr$rule_id == paste0(k, "_v1")]), recs[[k]]$rule)) {
    stop(k, ": data/thresholds.csv and the grade record name different rules")
  }
}
index <- knw_archive_index_read("data/archive_index.csv")
curves <- lapply(stats::setNames(graded, graded), function(k) {
  .knw_review_curve(file.path(tune_dir, paste0(k, "_curve.rds")), recs[[k]], index)
})

# ---- link's build ---------------------------------------------------------------------------------------------------
pg <- function() DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")
conn <- pg()
latency <- knw_db_latency_check(conn, remote = .knw_env_flag("REMOTE"))
record <- knw_build_record(conn, schema)
q <- function(sql) DBI::dbGetQuery(conn, sprintf(sql, schema))
cols_run <- paste("watershed_group_code, run_uid, config_name, config_hash, link_sha, link_dirty,",
                  "fresh_sha, fresh_dirty, date_end IS NOT NULL AS finished")
recompute <- q(paste("SELECT", cols_run, ", species::text AS species FROM %s.log_recompute ORDER BY 1"))
build <- list(recompute = recompute[setdiff(names(recompute), "species")],
              log = q(paste("SELECT", cols_run, "FROM %s.log ORDER BY 1")),
              streams = q("SELECT DISTINCT watershed_group_code FROM %s.streams")[[1]], record = record)
b <- .knw_review_build_check(build, wsg = wsg, config = config, discharge_load = load_graded, walk_md5 = walk_graded)
logged <- function(tb) {
  DBI::dbGetQuery(conn, sprintf("SELECT * FROM %s.%s WHERE config_hash = $1", schema, tb),
                  params = list(b$config_hash))
}
drawn <- list(thresholds = logged("log_parameters_habitat_thresholds"), dimensions = logged("log_dimensions"))
DBI::dbDisconnect(conn)
say("review grades: %s, groups %s; %s", id, paste(wsg, collapse = ", "), record$line)
say("  link %s at %s; %s; knowledge %s", config, substr(b$link_sha, 1, 8), latency$line, substr(knowledge_git$commit, 1, 7))
say("  curves of tuning run %s, graded on its reference rates: %s", tune_run,
    paste(sprintf("%s %.6f", ref$key, reference), collapse = ", "))

# how each group is sized, and link's `default`, as they were at the build's commit
method_of <- function(cfg) {
  m <- .knw_link_bundle_file(link_repo, b$link_sha, cfg, "parameters_habitat_method.csv")
  if (!all(wsg %in% m$watershed_group_code)) stop("link's ", cfg, " does not say how it sizes every group")
  stats::setNames(m$model[match(wsg, m$watershed_group_code)], wsg)
}
drawn$method <- method_of(config)
of_default <- function(f) .knw_link_bundle_file(link_repo, b$link_sha, "default", f)
default <- list(thresholds = of_default("parameters_habitat_thresholds.csv"), dimensions = of_default("dimensions.csv"),
                method = method_of("default"))
# the groups the build models each species in
sp_of <- lapply(strsplit(gsub("[{}]", "", recompute$species), ",", fixed = TRUE), trimws)
groups <- lapply(split(rep(recompute$watershed_group_code, lengths(sp_of)), unlist(sp_of)), sort)
keys <- .knw_review_keys(thr, withheld, reference, drawn, default, groups)
keys$tune_run <- tune_run
keys$link_config <- config
keys$link_run_uid <- b$run_uid

# ---- the grades -------------------------------------------------------------------------------------------------------
rows <- list()
scored <- keys[keys$grades != "none" & !is.na(keys$groups), ]
for (i in seq_len(nrow(scored))) {
  sp <- scored$species_code[i]
  st <- scored$stage[i]
  k <- paste(sp, st, sep = "_")
  g_wsg <- strsplit(scored$groups[i], ";", fixed = TRUE)[[1]]
  edges <- as.integer(strsplit(recs[[k]]$ref_edge, ";", fixed = TRUE)[[1]])
  if (scored$grades[i] == "withheld") {
    conn <- pg()
    x <- knw_link_segments(conn, schema, sp, g_wsg)
    DBI::dbDisconnect(conn)
  } else {
    g <- knw_grade_species(pg, schema, sp, g_wsg, curves[[k]]$curve, curves[[k]]$pick, stage = st, workers = workers,
                           reference = reference[[k]])
    x <- g$grades
    say("%s: %s; %.1f min", k, paste(names(g$counts), g$counts, sep = "=", collapse = ", "), g$walk_minutes)
  }
  rows[[k]] <- .knw_review_rows(x, sp, st, edge_stream = edges, withheld = scored$grades[i] == "withheld")
  # what the reviewer will see, by group: the km with a grade and without, and the mean grade on the lines link draws
  # beside the accessible ones it does not
  r <- rows[[k]]
  on <- x[[if (st == "rear") "rearing" else "spawning"]] %in% TRUE
  km <- r$length_metre / 1000
  mean_g <- function(i) if (any(i)) sprintf("%.2f", stats::weighted.mean(r$grade[i], km[i])) else "-"
  for (w in g_wsg) {
    j <- r$watershed_group_code == w
    why <- tapply(km[j], ifelse(is.na(r$no_grade[j]), "graded", r$no_grade[j]), sum)
    say("  %s %s: km %s; link draws %.0f km, %.0f of it graded; mean grade drawn %s, accessible and not drawn %s",
        k, w, paste(sprintf("%s %.0f", names(why), why), collapse = ", "), sum(km[j & on]),
        sum(km[j & on & !is.na(r$grade)]), mean_g(j & on & !is.na(r$grade)), mean_g(j & !on & !is.na(r$grade)))
  }
}
rows <- do.call(rbind, unname(rows))
for (i in seq_len(nrow(keys))) {
  say("  %s: %s, draws %s%s", keys$rule_id[i], keys$status[i], keys$drawn[i],
      if (is.na(keys$difference[i])) "" else paste0(" (", keys$difference[i], ")"))
}

# ---- the set ---------------------------------------------------------------------------------------------------------
dir.create("data/publish", showWarnings = FALSE, recursive = TRUE)
f_grades <- "data/publish/review_grade_grades.csv"
f_keys <- "data/publish/review_grade_keys.csv"
.knw_review_write(rows, f_grades)
utils::write.csv(keys, f_keys, row.names = FALSE, na = "")
unlink(dir_out, recursive = TRUE)
tables <- data.frame(
  table = c("grades", "keys"), source = c(f_grades, f_keys), script = "scripts/0326-review-grade.R",
  description = c(
    paste("One row per segment of link's build x species x stage whose rule was scored on fish records, in the groups",
          "the build models the species in: the segment's position on its Freshwater Atlas line (blue_line_key,",
          "downstream_route_measure, upstream_route_measure, as link's habitat export keys it), and its grade, the",
          "expected use per standard electrofishing visit relative to the published run's reference rate, 0 to 1; not",
          "habitat quality. no_grade says why a grade is missing: withheld, not_accessible, no_gradient or no_size.",
          "stream_branch is FALSE on lines through lakes, wetlands and double-line rivers, where the grade extrapolates",
          "the curve past the visits it was fitted on."),
    paste("One row per species x stage of the review map: status (tuned, underpowered, no response, no stream rule),",
          "the published rule, drawn (published, part or default: how much of it link draws), the drawn rule, the",
          "difference in words, whether the key has grades (graded, withheld, none), the reference rate a grade of 1",
          "stands for, and the groups the build models the species in.")),
  stringsAsFactors = FALSE)
has <- !is.na(rows$grade)
recipe <- list(code = .knw_receipt_code(knowledge_git),
               config = list(files = .knw_receipt_config_files("settings"), settings = list(tune_run = tune_run)),
               inputs = list(link_build = list(version_id = b$run_uid), flow = list(version_id = record$discharge_load),
                             evidence = list(version_id = evidence_md5),
                             reference = list(version_id = unname(tools::md5sum(f_ref)))))
prov <- list(published_from_commit = knowledge_git$commit,
             repository = "https://github.com/NewGraphEnvironment/knowledge",
             tune_run = tune_run, evidence_md5 = evidence_md5, link_config = config, link_config_hash = b$config_hash,
             link_run_uid = b$run_uid, link_sha = b$link_sha, fresh_sha = b$fresh_sha, link_tokens = paste(record$tokens, collapse = " "),
             discharge_load = record$discharge_load, walk = "bank", walk_md5 = record$walk_md5, groups = as.list(wsg))
.knw_review_code_held(code)
m <- knw_publish(tables, dir_out, id = id,
                 note = paste("Private working set for the review map (knowledge#301), replaced by each build: read the",
                              "files this manifest lists, since a part an earlier build wrote can remain beside them."),
                 provenance = prov, s3 = if (publish) "s3://fresh-bc/" else NULL, republish = TRUE, hive = "grades",
                 types = .knw_review_types(),
                 receipt = list(output = "review_grade", recipe = recipe,
                                summary = list(rows = nrow(rows), graded_rows = sum(has),
                                               km_graded = sum(rows$length_metre[has]) / 1000,
                                               grade_sum = sum(rows$grade[has]))),
                 # the files just written are the ones that were checked, or nothing is sent
                 gate = function(m) .knw_review_passed("data/publish/review_grade_checks.csv", code, .knw_review_set(m)))
say("%d segment rows, %d graded (%.0f km), %d keys -> %s%s; %.1f min", nrow(rows), sum(has),
    sum(rows$length_metre[has]) / 1000, nrow(keys), dir_out,
    if (publish) paste0(" and s3://fresh-bc/", id, "/") else " (PUBLISH is not TRUE: nothing uploaded)",
    as.numeric(difftime(Sys.time(), t0, units = "mins")))
if (nzchar(path_log)) {
  dir.create(dirname(path_log), recursive = TRUE, showWarnings = FALSE)
  writeLines(log_lines, path_log)
}
