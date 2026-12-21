# data-raw/tune_score_nested_check.R
# ---------------------------------------------------------------------------
# What nesting the tuning's nested check costs, and what it changes (#203). The check (`honest`, knw_tune_score()'s
# `extra`) picks fold k's rule from the other folds' held-out scores; before #203 those scores came from fits trained
# on fold k, and from #203 each fold's pick is made on the other four folds alone, each of their fits trained on three.
# This scores the seven fitted keys with the extras (bootstrap, nested check, four more fold seeds) and no grade, so it
# needs no database, and writes each key's scoring minutes, its nested-check rows and the fallback guard's verdict.
# Run once from a checkout of the code before #203 (the "before") and once on #203's branch (the "after"); the two
# logs are compared by hand in #177's findings.
# METHOD: knw_tune_run(extra = TRUE, smoke = FALSE) per key, as scripts/0320-tune-run.R calls it (link's `default` and
# `default_tuned` thresholds at the grade record's link commit, the spawner evidence from data/fdis/build/fish.rds),
# into a fresh cache directory, so every key is scored, never read back. A key that stops (from #203 the fallback guard
# stops a fold scored without its prior) is logged with its error and the run goes on.
# INPUT:  data/fdis/derived/{visits_link,visits_species,walks}.csv (held to each key's summary's evidence_md5),
#         data/fdis/build/fish.rds, data/fdis_species_codes.csv, data/tune/<key>_{summary,grades_record}.csv,
#         the link repository at LINK_REPO (default ../link)
# OUTPUT: scripts/logs/habitat/<date>_tune_score_nested_check-<LABEL>.txt and .csv (one row per key and fold)
# RUN:    LABEL=before|after WORKERS=12 Rscript data-raw/tune_score_nested_check.R   (from the repo root; KEYS= to
#         restrict)
# ---------------------------------------------------------------------------
suppressMessages({ library(readr); library(dplyr) })
pkgload::load_all(quiet = TRUE)
options(warn = 1)

label <- Sys.getenv("LABEL", "after")
workers <- as.integer(Sys.getenv("WORKERS", max(1L, min(12L, parallel::detectCores() - 2L))))
link_repo <- Sys.getenv("LINK_REPO", "../link")
keys <- strsplit(Sys.getenv("KEYS", "BT_rear,BT_spawn,CH_rear,CO_rear,GR_rear,ST_rear,WCT_rear"), ",")[[1]]
stopifnot(grepl("^[a-z0-9_]+$", label), workers > 0)
stamp <- format(Sys.time(), "%Y%m%d", tz = "UTC")
path_txt <- file.path("scripts/logs/habitat", sprintf("%s_tune_score_nested_check-%s.txt", stamp, label))
path_csv <- sub("\\.txt$", ".csv", path_txt)
log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }

git1 <- function(...) suppressWarnings(system2("git", c(...), stdout = TRUE, stderr = FALSE))
commit <- paste0(git1("rev-parse", "--short", "HEAD")[1],
                 if (length(git1("status", "--porcelain", "--untracked-files=no", "--", "R"))) "+dirty" else "")
ev <- vapply(c("visits_link", "visits_species", "walks"), function(f) {
  unname(tools::md5sum(file.path("data/fdis/derived", paste0(f, ".csv"))))
}, character(1))
ev <- paste(ev, collapse = ";")
recs <- lapply(keys, function(k) read_csv(file.path("data/tune", paste0(k, "_grades_record.csv")), show_col_types = FALSE,
                                          col_types = cols(.default = "c")))
link_sha <- unique(vapply(recs, `[[`, character(1), "link_sha"))
for (k in keys) {
  s <- read_csv(file.path("data/tune", paste0(k, "_summary.csv")), show_col_types = FALSE, col_types = cols(.default = "c"))
  if (!identical(s$evidence_md5, ev)) stop(k, ": data/fdis/derived is not the evidence its summary was scored on")
}
if (length(link_sha) != 1L) stop("the grade records name ", length(link_sha), " link commits")
say("Nested-check harness (#203), %s: knowledge %s, %d workers, evidence %s, link %s.", label, commit, workers, ev, link_sha)

vl <- read_csv("data/fdis/derived/visits_link.csv", show_col_types = FALSE, guess_max = 1e5,
               col_types = cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c", hydro_zone = "c"))
vs <- read_csv("data/fdis/derived/visits_species.csv", show_col_types = FALSE, guess_max = 1e5,
               col_types = cols(site_visit = "c"))
walks <- read_csv("data/fdis/derived/walks.csv", show_col_types = FALSE)
codes <- read_csv("data/fdis_species_codes.csv", col_types = cols(.default = "c"), na = "")
fish <- readRDS("data/fdis/build/fish.rds")
spawner <- knw_spawner_evidence(fish, vl |> inner_join(vs |> filter(species_code == "BT") |> select(site_visit, pooling),
                                                     by = "site_visit") |> select(site_visit, month, pooling), codes)
thr_of <- function(bundle) {
  f <- tempfile(fileext = ".csv")
  st <- system2("git", c("-C", link_repo, "show",
                         sprintf("%s:inst/extdata/configs/%s/parameters_habitat_thresholds.csv", link_sha, bundle)), stdout = f)
  if (!identical(st, 0L) || file.size(f) == 0) stop("could not read link's ", bundle, " thresholds at ", link_sha)
  read.csv(f, stringsAsFactors = FALSE)
}
thr <- thr_of("default")
thr_tuned <- thr_of("default_tuned")
species_all <- knw_species()
modelled <- species_all[vapply(species_all, function(sp) any(!is.na(vl[[paste0("access_", tolower(sp))]])), logical(1))]

rows <- list()
mins <- c()
for (k in keys) {
  sp <- sub("_.*", "", k)
  st <- sub(".*_", "", k)
  cache <- file.path(tempdir(), paste0("nested_", k))
  unlink(cache, recursive = TRUE)
  dir.create(cache)
  t0 <- Sys.time()
  r <- tryCatch(knw_tune_run(vl, vs, walks, thr, species = sp, stages = st, spawner = spawner, workers = workers,
                             cache_dir = cache, thresholds_extra = thr_tuned, smoke = FALSE, extra = TRUE,
                             evidence_id = ev, modelled = modelled)[[k]],
                error = function(e) structure(list(message = conditionMessage(e)), class = "nested_failed"))
  m <- as.numeric(difftime(Sys.time(), t0, units = "mins"))
  mins[[k]] <- m
  if (inherits(r, "nested_failed")) {
    say("%s: STOPPED after %.1f min: %s", k, m, r$message)
    next
  }
  h <- r$score$honest
  say("%s: %.1f min; nested check %s on %d folds: recommended %.2f, default %.2f, no rule %.2f; pick %s.", k, m,
      if (is.null(h)) "absent" else "scored", if (is.null(h)) 0L else nrow(h),
      sum(h$dev_rec), sum(h$dev_default), sum(h$dev_null), r$pick$rule)
  rows[[k]] <- h |> mutate(key = k, label = label, minutes = round(m, 2), .before = 1)
}
say("All keys: %.1f min.", sum(unlist(mins)))
out <- bind_rows(rows) |> mutate(across(where(is.double), ~ round(.x, 6)))
write_csv(out, path_csv, na = "")
writeLines(log_lines, path_txt)
message("wrote ", path_txt, " and ", path_csv)
