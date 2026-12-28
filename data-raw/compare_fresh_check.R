# data-raw/compare_fresh_check.R
# ---------------------------------------------------------------------------
# The comparison runs on current fresh (#355): fresh 0.54.0 and later require near_river_lfid wherever the
# predicates read a near-river table, and knw_compare_rules()'s bin worker keeps one such table across the groups
# of its bin. This runs chinook rearing, the key whose `default` resolves a near-river pair, through
# knw_compare_rules() on GROUPS in one bin (one worker), on the published run's tables and build, with the fresh
# installed here, and sets each group's `default` and tuned km beside the tracked data/compare/CH_rear_compare.csv
# rows (structure `door`), which the last comparison wrote on fresh 0.53.0. A difference is reported, not refused:
# fresh's own rule changes between the two versions can move `default`'s km (findings of #177's Phase 1).
# INPUT:  data/tune/CH_rear_{curve.rds,grades.csv} (the published run), data/fdis/derived/{visits_link,
#         visits_species}.csv (held to the curve's evidence_md5), data/compare/CH_rear_compare.csv, the link
#         repository at LINK_REPO (default ../link) at CONFIG_SHA (default: the tracked table's config_sha), fwapg
#         database (PG* env vars or PGSERVICE) holding SCHEMA (default fresh_default_minimal) built by the grade
#         record's run, bcfishobs, whse_basemapping, discharge
# WRITES: schemas knw_cmpfresh_ch_rear[_w1] (scratch; dropped)
# OUTPUT: scripts/logs/habitat/<date>_compare_fresh_check.txt
# RUN:    Rscript data-raw/compare_fresh_check.R   (from the repo root, on the database's host; GROUPS=VICT,LKEL)
# ---------------------------------------------------------------------------
suppressMessages({ library(readr); library(DBI); library(RPostgres) })
pkgload::load_all(quiet = TRUE)
options(warn = 1)
if (!nzchar(Sys.getenv("PGCONNECT_TIMEOUT"))) Sys.setenv(PGCONNECT_TIMEOUT = "30")

schema <- Sys.getenv("SCHEMA", "fresh_default_minimal")
groups <- strsplit(Sys.getenv("GROUPS", "VICT,LKEL"), ",")[[1]]
link_repo <- Sys.getenv("LINK_REPO", "../link")
stopifnot(grepl("^[a-z_0-9]+$", schema), all(grepl("^[A-Z]{4}$", groups)), length(groups) >= 2)
path_txt <- file.path("scripts/logs/habitat", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_compare_fresh_check.txt"))
log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }
pg <- function() DBI::dbConnect(RPostgres::Postgres(), bigint = "numeric")

key <- "CH_rear"
tracked <- read_csv(file.path("data/compare", paste0(key, "_compare.csv")), show_col_types = FALSE)
tracked <- tracked[tracked$structure == "door", , drop = FALSE]
missing <- setdiff(groups, tracked$watershed_group_code)
if (length(missing)) stop("no tracked row for ", paste(missing, collapse = ", "))
config_ref <- Sys.getenv("CONFIG_SHA", unique(tracked$config_sha))
stopifnot(length(config_ref) == 1)
config_sha <- system2("git", c("-C", link_repo, "rev-parse", "--verify", paste0(config_ref, "^{commit}")), stdout = TRUE)
stopifnot(grepl("^[0-9a-f]{40}$", config_sha))
link_dir <- file.path(tempdir(), paste0("link_default_", substr(config_sha, 1, 7)))
dir.create(file.path(link_dir, "overrides"), showWarnings = FALSE, recursive = TRUE)
for (p in c("parameters_habitat_thresholds.csv", "rules.yaml", "parameters_fresh.csv", "parameters_habitat_method.csv",
            "dimensions.csv", "overrides/user_habitat_classification.csv")) {
  out <- file.path(link_dir, p)
  st <- system2("git", c("-C", link_repo, "show", paste0(config_sha, ":inst/extdata/configs/default/", p)), stdout = out)
  if (!identical(st, 0L) || file.size(out) == 0) stop("could not read ", p, " at link ", config_sha)
}

curve <- readRDS(file.path("data/tune", paste0(key, "_curve.rds")))
rec <- read_csv(file.path("data/tune", paste0(key, "_grades_record.csv")), show_col_types = FALSE,
                col_types = cols(.default = "c"))
ev <- paste(unname(tools::md5sum(file.path("data/fdis/derived", c("visits_link.csv", "visits_species.csv", "walks.csv")))),
            collapse = ";")
if (!identical(ev, curve$evidence_md5)) stop("data/fdis/derived is not the evidence the curve was fitted on")
gfile <- file.path("data/tune", paste0(key, "_grades.csv"))
if (!identical(unname(tools::md5sum(gfile)), rec$grades_md5)) stop(gfile, " is not the table its record describes")
grades <- read_csv(gfile, show_col_types = FALSE,
                   col_select = c("id_segment", "watershed_group_code", "size", "dist_m", "grade", "grade_class",
                                  "target_in_group"),
                   col_types = cols(id_segment = "d", watershed_group_code = "c", size = "d", dist_m = "d",
                                    grade = "d", grade_class = "c", target_in_group = "l"))
grades <- grades[grades$watershed_group_code %in% groups, , drop = FALSE]
vl <- read_csv("data/fdis/derived/visits_link.csv", show_col_types = FALSE, guess_max = 1e5,
               col_types = cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c", hydro_zone = "c"))
vs <- read_csv("data/fdis/derived/visits_species.csv", show_col_types = FALSE, guess_max = 1e5,
               col_types = cols(site_visit = "c"))

conn <- pg()
b <- knw_build_record(conn, schema, run_uid = rec$run_uid)
dbDisconnect(conn)
say("Compare on current fresh (#355), %s on %s in one bin; %s", key, paste(groups, collapse = ", "), b$line)
say("fresh %s here; the tracked rows were written on fresh 0.53.0 (scripts/logs/habitat/20261103_compare-20261103_0838.txt).",
    as.character(packageVersion("fresh")))
say("link configs/default at %s; pick %s.", config_sha, curve$pick$rule)

t0 <- Sys.time()
cmp <- knw_compare_rules(pg, schema, "CH", "rear", curve$pick, groups, link_dir, grades, visits = vl,
                         visit_species = vs, scratch = "knw_cmpfresh_ch_rear", structures = "reported",
                         config_sha = config_sha, workers = 1L, gradient = .knw_grade_grads[[curve$curve$cols[["grad"]]]])
say("knw_compare_rules(): %.1f min, one worker.", as.numeric(difftime(Sys.time(), t0, units = "mins")))
for (l in grep("walk|near", cmp$log, value = TRUE, ignore.case = TRUE)) say("  %s", l)
# what the connectivity pass took out of each rule's rearing, so the run shows the call did something on these groups (#531)
for (k in c("default", "door")) {
  seg <- cmp$segments
  off <- seg[[paste0("rearing_pre_", k)]] %in% TRUE & !(seg[[paste0("rearing_", k)]] %in% TRUE)
  km_off <- vapply(groups, function(w) sum(seg$length_metre[off & seg$watershed_group_code == w]) / 1000, numeric(1))
  say("connectivity pass, %s: drops %.4f km (%s).", k, sum(km_off),
      paste(sprintf("%s %.4f", groups, km_off), collapse = ", "))
}
# the group rows only: the comparison's ALL row sums the groups it ran, the tracked one every group
now <- cmp$compare[cmp$compare$structure == "door" & cmp$compare$watershed_group_code %in% groups, , drop = FALSE]
if (!setequal(now$watershed_group_code, groups)) stop("the comparison returned no row for some of ", paste(groups, collapse = ", "))
x <- merge(now[, c("watershed_group_code", "default_km", "tuned_km")],
           tracked[, c("watershed_group_code", "default_km", "tuned_km")], by = "watershed_group_code",
           suffixes = c("_now", "_tracked"))
for (i in seq_len(nrow(x))) {
  say("%s: default %.4f km now, %.4f tracked (%+.4f); tuned %.4f now, %.4f tracked (%+.4f).", x$watershed_group_code[i],
      x$default_km_now[i], x$default_km_tracked[i], x$default_km_now[i] - x$default_km_tracked[i],
      x$tuned_km_now[i], x$tuned_km_tracked[i], x$tuned_km_now[i] - x$tuned_km_tracked[i])
}
same <- isTRUE(all.equal(x$default_km_now, x$default_km_tracked, tolerance = 1e-9)) &&
  isTRUE(all.equal(x$tuned_km_now, x$tuned_km_tracked, tolerance = 1e-9))
say("Verdict: %s.", if (same) "every group's default and tuned km equal the tracked rows (relative 1e-9)"
    else "the km differ from the tracked rows; see the lines above")
writeLines(log_lines, path_txt)
message("wrote ", path_txt)
