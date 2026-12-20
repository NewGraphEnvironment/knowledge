# data-raw/exception_evidence_check.R
# ---------------------------------------------------------------------------
# The near-a-river exception's evidence, per fitted key, on the published run (#63). Two readings:
#   - THE GRID: how far the best rule with no exception sits behind the best rule, in held-out deviance, with that
#     rule's standard error of its difference from the grid's best (.knw_exception_gap() on <key>_tune.csv), and
#     whether the recommended rule carries the exception. This is the tie-break's ground: the pick is the region's rule
#     with the fewest departures from `default`, and the exception counts as one.
#   - THE CURVE: the key's curve refitted on the published evidence with distance to a river (the tuning's surface)
#     and without it (size alone, knw_tune_curve(dist = FALSE)), on the main fold seed's folds; the held-out deviance
#     each scores. One summed deviance each, with no standard error.
# CONTROL, before anything is written: the refit with distance must equal the summary's `dev_curve` to a relative
# 1e-6 for every key whose curve reads no held-out visit at a level its training folds lack (the curve reads such a
# visit at the zero contrast from #203, where the published run read it at the training mode); for a key that has such
# visits the difference is reported beside their count. A key that fails stops the script.
# INPUT:  data/fdis/derived/{visits_link,visits_species,walks}.csv (held to each summary's evidence_md5),
#         data/fdis/build/fish.rds and data/fdis_species_codes.csv (bull trout spawning's spawner evidence),
#         data/tune/<key>_{summary,tune,groups}.csv for every fitted key
# OUTPUT: data/tune/exception/exception_evidence.csv   one row per key: the grid's gap and SE, the rules either side,
#                                                       whether the recommended rule carries the exception, the two
#                                                       curves' held-out deviance and the curve's unseen-level visits
#         data/tune/exception/exception_evidence_run.csv   the knowledge commit, the evidence md5s, mgcv's version
#         scripts/logs/habitat/<date>_exception_evidence_check.txt
# RUN:    Rscript data-raw/exception_evidence_check.R   (from the repo root; no database; about a minute a key)
# ---------------------------------------------------------------------------
suppressMessages({ library(readr); library(dplyr) })
pkgload::load_all(quiet = TRUE)
options(warn = 1)

dir_out <- "data/tune/exception"
path_txt <- file.path("scripts/logs/habitat", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_exception_evidence_check.txt"))
log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }

git1 <- function(...) suppressWarnings(system2("git", c(...), stdout = TRUE, stderr = FALSE))
commit <- paste0(git1("rev-parse", "--short", "HEAD")[1],
                 if (length(git1("status", "--porcelain", "--untracked-files=no", "--", "R", "data-raw"))) "+dirty" else "")
ev <- vapply(c("visits_link", "visits_species", "walks"), function(f) {
  unname(tools::md5sum(file.path("data/fdis/derived", paste0(f, ".csv"))))
}, character(1))
ev <- paste(ev, collapse = ";")

summs <- lapply(list.files("data/tune", "_summary\\.csv$", full.names = TRUE), function(f) {
  read_csv(f, show_col_types = FALSE, col_types = cols(.default = "c"))
})
summs <- bind_rows(summs) |> filter(status %in% c("fitted", "underpowered"))
keys <- paste(summs$species_code, summs$stage, sep = "_")
if (!all(summs$evidence_md5 == ev)) stop("data/fdis/derived is not the evidence every fitted key was scored on")
say("Exception evidence (#63) on the published run (tuning run %s), knowledge %s, mgcv %s; evidence %s.",
    paste(unique(summs$tune_run), collapse = ", "), commit, as.character(utils::packageVersion("mgcv")), ev)

vl <- read_csv("data/fdis/derived/visits_link.csv", show_col_types = FALSE, guess_max = 1e5,
               col_types = cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c", hydro_zone = "c"))
vs <- read_csv("data/fdis/derived/visits_species.csv", show_col_types = FALSE, guess_max = 1e5,
               col_types = cols(site_visit = "c"))
walks <- read_csv("data/fdis/derived/walks.csv", show_col_types = FALSE)
codes <- read_csv("data/fdis_species_codes.csv", col_types = cols(.default = "c"), na = "")
spawner <- knw_spawner_evidence(readRDS("data/fdis/build/fish.rds"),
                                vl |> inner_join(vs |> filter(species_code == "BT") |> select(site_visit, pooling),
                                                 by = "site_visit") |> select(site_visit, month, pooling), codes)
fm <- formals(knw_tune_run)
edge_stream <- eval(fm$edge_stream)
base <- .tune_base(vl, edge_stream, eval(fm$area_range))
wi <- knw_walk_index(walks)
cols_run <- eval(fm$cols)

rows <- list()
for (i in seq_along(keys)) {
  k <- keys[i]
  sm <- summs[i, ]
  tune <- read_csv(file.path("data/tune", paste0(k, "_tune.csv")), show_col_types = FALSE)
  grp <- read_csv(file.path("data/tune", paste0(k, "_groups.csv")), show_col_types = FALSE,
                  col_types = cols(watershed_group_code = "c", fold = "i"))
  folds <- stats::setNames(grp$fold, grp$watershed_group_code)
  gap <- .knw_exception_gap(tune)
  rec <- tune[tune$recommended %in% TRUE, , drop = FALSE]
  best <- tune[which.min(tune$dev_heldout), , drop = FALSE]
  pop <- .tune_population(base, vs, sm$species_code, sm$stage, spawner)
  if (!identical(nrow(pop$d), as.integer(sm$visits_in))) stop(k, ": the rebuilt population is not the summary's")
  pick <- rec[, c("size_var", "size_min", "grad_max", "exc_q", "exc_d")]
  fit <- function(dist) {
    knw_tune_curve(pop$d, pick, wi, folds, resp = pop$resp, cols = cols_run, src = eval(fm$src),
                   edge_stream = edge_stream, prior_sd = eval(fm$prior_sd), dist = dist)
  }
  with_d <- fit(TRUE)
  without <- fit(FALSE)
  pub <- as.numeric(sm$dev_curve)
  rel <- abs(with_d$heldout - pub) / pub
  say("%s: grid gap %.1f (SE %.1f), best %s, best with no exception %s, recommended %s%s; curve with distance %.2f (the summary's %.2f, relative %.1e, %d held-out visits at an unseen level), size alone %.2f, so distance %s %.1f.",
      k, gap$exception_gap, gap$exception_gap_se, best$rule, gap$rule_no_exception, rec$rule,
      if (is.na(rec$exc_q)) "" else " (with the exception)", with_d$heldout, pub, rel, with_d$unseen_level_visits,
      without$heldout, if (without$heldout >= with_d$heldout) "gains" else "loses",
      abs(without$heldout - with_d$heldout))
  if (with_d$unseen_level_visits == 0L && rel > 1e-6) {
    writeLines(log_lines, path_txt)
    stop(k, ": the refit with distance (", with_d$heldout, ") does not reproduce the summary's dev_curve (", pub,
         "): the control failed, nothing written", call. = FALSE)
  }
  rows[[k]] <- tibble(species_code = sm$species_code, stage = sm$stage, rule_best = best$rule,
                      rule_no_exception = gap$rule_no_exception, exception_gap = gap$exception_gap,
                      exception_gap_se = gap$exception_gap_se, rule_recommended = rec$rule,
                      recommended_exception = !is.na(rec$exc_q),
                      region_no_exception = sum(tune$in_region & is.na(tune$exc_q)), region_n = sum(tune$in_region),
                      dev_curve_published = pub, dev_curve_dist = with_d$heldout, dev_curve_no_dist = without$heldout,
                      curve_dist_gain = without$heldout - with_d$heldout,
                      curve_unseen_level_visits = with_d$unseen_level_visits)
}
out <- bind_rows(rows) |> mutate(across(where(is.double), ~ round(.x, 6)))
dir.create(dir_out, showWarnings = FALSE, recursive = TRUE)
write_csv(out, file.path(dir_out, "exception_evidence.csv"), na = "")
write_csv(tibble(knowledge_commit = commit, tune_run = paste(unique(summs$tune_run), collapse = ";"), evidence_md5 = ev,
                 mgcv = as.character(utils::packageVersion("mgcv")), fold_seed = eval(fm$seed)),
          file.path(dir_out, "exception_evidence_run.csv"), na = "")
writeLines(log_lines, path_txt)
message("wrote ", file.path(dir_out, "exception_evidence.csv"), " and ", path_txt)
