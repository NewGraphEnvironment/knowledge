# data-raw/access_gate_tune.R
# ---------------------------------------------------------------------------
# #131: westslope cutthroat rearing tuned on the visits link's access lets in, beside today's population.
# research/access_gate.md says how the readings are read; it was committed before this ran.
#
# WHY / DESIGN NOTES:
#   - FOUR READINGS, ONE TUNING EACH, AS THE PUBLISHED RULE WAS TUNED: knw_tune_run() at its defaults, on the published
#     evidence, with link's thresholds at that build's commit. They differ in the visits, and so in the groups
#     that hold both outcomes and the splits they are scored on:
#       drop               today's: no natural barrier downstream before link's lifts
#       gate               knw_access_gate(): a visit above a lifted barrier counts where another survey's records lift it
#       gate_same_groups   the gate, in the watershed groups scored today, which tells more visits from more groups
#       gate_not_steepest  the gate, without above-barrier visits on ground steeper than 20 %
#   - THE CONTROL IS THE PUBLISHED RUN. `drop` must give back data/tune/WCT_rear_tune.csv rule by rule, and the nested
#     check as it was rescored when its method changed (scripts/logs/habitat/20261220_tune_score_nested_check-after.txt).
#   - THE CHECKS ARE THE REGISTER'S (inst/method/checks.csv), evaluated on each reading's own tables. The two that read
#     the comparison on link's segments are not run: nothing here is graded or compared.
#   - NOTHING IS PUBLISHED. Every output is under data/tune/access_gate/, which 0325, 0330 and knw_thresholds_table()
#     never read (they list data/tune/ at its top level).
#
# INPUT:  EVIDENCE_DIR/{visits_link,visits_species,walks}.csv, the published evidence, and the ledger its
#         summary names; inst/method/{checks,settings}.csv; data/tune/access_gate/{wct_gate,
#         totals,build_run}.csv (data-raw/access_gate_build.R); data/tune/WCT_rear_{summary,tune,groups}.csv; the link repository at
#         LINK_REPO. No database.
# OUTPUT: data/tune/access_gate/wct_readings.csv      one row per reading
#         data/tune/access_gate/wct_rules.csv         where `default`, the published pick and each reading's pick sit in
#                                                     every reading
#         data/tune/access_gate/wct_checks.csv        the register's checks per reading, with the way each points
#         data/tune/access_gate/wct_tune_run.csv      the run's record
#         data/tune/access_gate/<reading>/WCT_rear_{region,seeds,honest,groups,smoke}.csv
#         data/tune/access_gate/<reading>/WCT_rear_scored.csv  the code, inputs and commit its cache was scored on
#         data/tune/access_gate/<reading>/WCT_rear_score.rds   the score cache (ignored)
# RUN:    EVIDENCE_DIR=<derived> STAGE=smoke Rscript data-raw/access_gate_tune.R          every reading's smoke gates
#         EVIDENCE_DIR=<derived> STAGE=score READING=<reading> WORKERS=3 Rscript data-raw/access_gate_tune.R
#                                                     one reading's score cache; the four can run side by side
#         EVIDENCE_DIR=<derived> STAGE=tables LOG=scripts/logs/habitat/<yyyymmdd>_access_gate_tune.txt \
#           Rscript data-raw/access_gate_tune.R       reads the four caches back and writes the tables
# ---------------------------------------------------------------------------
suppressPackageStartupMessages({ library(dplyr); library(readr) })
pkgload::load_all(quiet = TRUE)
options(warn = 1)

key <- "WCT_rear"
out_dir <- "data/tune/access_gate"
ev_dir <- Sys.getenv("EVIDENCE_DIR", "data/fdis/derived")
link_repo <- Sys.getenv("LINK_REPO", "../link")
stage_run <- Sys.getenv("STAGE", "tables")
if (!stage_run %in% c("smoke", "score", "tables")) stop("STAGE must be smoke, score or tables", call. = FALSE)
workers <- as.integer(Sys.getenv("WORKERS", "3"))
log_file <- Sys.getenv("LOG")
steep <- 0.20
nested_published <- c(dev_rec = 1419.30, dev_default = 1428.76, dev_null = 1431.25)   # the 2026-12-20 rescore's log
lines_log <- character()
say <- function(...) {
  x <- gsub(path.expand("~"), "~", sprintf(...), fixed = TRUE)
  lines_log <<- c(lines_log, x)
  cat(x, sep = "\n")
}
say_table <- function(x) say("%s", utils::capture.output(print(as.data.frame(x), row.names = FALSE, width = 200)))
git <- function(...) {
  out <- suppressWarnings(system2("git", c(...), stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(c(...), collapse = " "), " failed", call. = FALSE)
  out
}
f_gate <- file.path(out_dir, "wct_gate.csv")
f_build <- file.path(out_dir, "build_run.csv")
dirty <- git("status", "--porcelain", "--", "R", "data-raw/access_gate_tune.R", "research/access_gate.md", f_gate, f_build,
             file.path(out_dir, "totals.csv"), "inst/method", paste0("data/tune/WCT_rear_", c("summary", "tune", "groups"), ".csv"))
if (length(dirty)) stop("commit first, so the record names the code: ", paste(dirty, collapse = "; "), call. = FALSE)

# ---- the published run, its evidence and link's thresholds at its build -----------
summ <- read_csv("data/tune/WCT_rear_summary.csv", show_col_types = FALSE)
tab_pub <- utils::read.csv("data/tune/WCT_rear_tune.csv", stringsAsFactors = FALSE)
f_ev <- file.path(ev_dir, paste0(c("visits_link", "visits_species", "walks"), ".csv"))
md5_ev <- paste(unname(tools::md5sum(f_ev)), collapse = ";")
if (!identical(md5_ev, summ$evidence_md5)) stop(ev_dir, " is not the published evidence", call. = FALSE)
built <- read_csv(f_build, show_col_types = FALSE)
md5_gate <- unname(tools::md5sum(f_gate))
if (!identical(built$evidence_md5, md5_ev) || !identical(built$wct_gate_md5, md5_gate)) {
  stop(f_gate, " was not built from this evidence: run data-raw/access_gate_build.R", call. = FALSE)
}
head0 <- git("rev-parse", "HEAD")   # the clean commit this run is made at
vl <- read_csv(f_ev[1], guess_max = 1e5, show_col_types = FALSE, progress = FALSE,
               col_types = cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c", hydro_zone = "c"))
vs <- read_csv(f_ev[2], show_col_types = FALSE, progress = FALSE, guess_max = 1e5, col_types = cols(site_visit = "c"))
walks <- read_csv(f_ev[3], show_col_types = FALSE, progress = FALSE)
led <- read_csv(summ$evidence_ledger, show_col_types = FALSE, col_types = cols(.default = "c"))
sha <- led$note[led$step == "run_link_sha"]
thr_of <- function(bundle) {
  f <- tempfile(fileext = ".csv")
  st <- system2("git", c("-C", link_repo, "show",
                         sprintf("%s:inst/extdata/configs/%s/parameters_habitat_thresholds.csv", sha, bundle)), stdout = f)
  if (!identical(st, 0L) || file.size(f) == 0) stop("no ", bundle, " thresholds at ", sha, call. = FALSE)
  utils::read.csv(f, stringsAsFactors = FALSE)
}
thr <- thr_of("default")
thr_tuned <- thr_of("default_tuned")

# ---- the readings -----------------------------------------------------------------
gate <- read_csv(f_gate, show_col_types = FALSE, col_types = cols(site_visit = "c"))
groups_today <- read_csv("data/tune/WCT_rear_groups.csv", show_col_types = FALSE)$watershed_group_code
steepest <- gate$n_lifted > 0 & gate$site_visit %in% vl$site_visit[vl$segment_gradient > steep]
readings <- list(
  drop = list(visits = vl, gate = NULL),
  gate = list(visits = vl, gate = gate),
  gate_same_groups = list(visits = vl[vl$watershed_group_code %in% groups_today, , drop = FALSE], gate = gate),
  gate_not_steepest = list(visits = vl, gate = mutate(gate, keep = keep & !steepest))
)
one <- Sys.getenv("READING")
if (stage_run == "score" && !one %in% names(readings)) stop("STAGE=score takes READING, one of ", paste(names(readings), collapse = ", "), call. = FALSE)
tune <- function(rd, ...) {
  x <- readings[[rd]]
  d <- file.path(out_dir, rd)
  dir.create(d, showWarnings = FALSE, recursive = TRUE)
  knw_tune_run(x$visits, vs, walks, thr, species = "WCT", stages = "rear", workers = workers, thresholds_extra = thr_tuned,
               evidence_id = md5_ev, previous = stats::setNames(summ$rule_recommended, key), cache_dir = d, gate = x$gate,
               ...)[[key]]
}
# what a smoke pass and a score cache stand for: the package's code (every file under R/, comments apart), the call above,
# the evidence, link's two threshold tables, the versions of R and mgcv, and the reading's visits and gate
code_r <- unlist(lapply(sort(list.files("R", "[.]R$", full.names = TRUE), method = "radix"),
                        function(f) unlist(lapply(as.list(parse(f, keep.source = FALSE)), deparse))))
ran_on <- vapply(names(readings), function(rd) {
  x <- readings[[rd]]
  f <- tempfile()
  on.exit(unlink(f))
  writeLines(enc2utf8(c(code_r, deparse(tune, control = "keepInteger"), summ$rule_recommended, md5_ev, R.version.string,
                        as.character(packageVersion("mgcv")), do.call(paste, thr), do.call(paste, thr_tuned), "visits",
                        x$visits$site_visit, "gate", if (!is.null(x$gate)) paste(x$gate$site_visit, x$gate$keep))), f, useBytes = TRUE)
  unname(tools::md5sum(f))
}, "")
w <- function(x, f) write_csv(x, file.path(out_dir, f), na = "")
scored_file <- function(rd) file.path(rd, paste0(key, "_scored.csv"))
smoke_file <- function(rd) file.path(rd, paste0(key, "_smoke.csv"))

if (stage_run == "smoke") {
  ok <- vapply(names(readings), function(rd) {
    s <- tune(rd, smoke_only = TRUE)$smoke
    w(bind_cols(reading = rd, ran_on = ran_on[[rd]], bind_rows(mutate(as_tibble(s$checks), table = "checks"),
                                        mutate(as_tibble(s$rules), table = "rules"))), smoke_file(rd))
    s$pass
  }, NA)
  print(ok)
  if (!all(ok)) stop("the smoke run failed on ", paste(names(ok)[!ok], collapse = ", "), call. = FALSE)
  quit(save = "no")
}
# no reading is scored until every reading's gates have passed (#84)
for (rd in names(readings)) {
  f <- file.path(out_dir, smoke_file(rd))
  s <- if (file.exists(f)) read_csv(f, show_col_types = FALSE) else NULL
  if (is.null(s) || !identical(unique(s$ran_on), ran_on[[rd]]) || !all(s$pass[s$table == "checks"])) {
    stop(rd, " has no passed smoke run on this code, evidence and gate: STAGE=smoke first", call. = FALSE)
  }
}
if (stage_run == "score") {
  t0 <- Sys.time()
  # a cache is another code's unless its record says otherwise, so the scores are always made afresh here
  unlink(file.path(out_dir, c(scored_file(one), file.path(one, paste0(key, "_score.rds")))))
  r <- tune(one, smoke = FALSE)
  w(tibble(reading = one, ran_on = ran_on[[one]], head = head0,
           score_md5 = unname(tools::md5sum(file.path(out_dir, one, paste0(key, "_score.rds"))))), scored_file(one))
  cat(sprintf("%s: %s, picked %s, %.1f min on %d workers\n", one, r$status, r[["pick"]]$rule,
              as.numeric(difftime(Sys.time(), t0, units = "mins")), workers))
  quit(save = "no")
}

# ---- every reading, read back from its cache ---------------------------------------
say("Westslope cutthroat rearing behind link's access (#131), knowledge %s, %s.", substr(git("rev-parse", "HEAD"), 1, 8),
    format(Sys.time(), "%Y-%m-%dT%H:%MZ", tz = "UTC"))
say("Evidence %s; link's thresholds at %s.", md5_ev, substr(sha, 1, 8))
runs <- lapply(stats::setNames(names(readings), names(readings)), function(rd) {
  f <- file.path(out_dir, rd, paste0(key, "_score.rds"))
  if (!file.exists(f)) stop(rd, " is not scored: STAGE=score READING=", rd, call. = FALSE)
  before <- unname(tools::md5sum(f))
  s <- file.path(out_dir, scored_file(rd))
  s <- if (file.exists(s)) read_csv(s, show_col_types = FALSE) else NULL
  if (is.null(s) || !identical(s$ran_on, ran_on[[rd]]) || !identical(s$score_md5, before)) {
    stop(rd, "'s cache was not scored on this code, evidence and gate: STAGE=score READING=", rd, call. = FALSE)
  }
  r <- tune(rd, smoke = FALSE)
  if (!identical(unname(tools::md5sum(f)), before)) stop(rd, "'s cache was another setting's, and was rescored", call. = FALSE)
  if (is.null(r[["curve"]])) stop(rd, ": no curve (", r$curve_error, ")", call. = FALSE)
  r
})

# ---- the control is the published run -----------------------------------------------
ctl <- runs$drop$score$rules
same <- c(rules = identical(ctl$rule, tab_pub$rule),
          deviance = max(abs(round(ctl$dev_heldout, 6) - tab_pub$dev_heldout)) <= 1e-6,
          recommended = identical(ctl$rule[ctl$recommended], tab_pub$rule[tab_pub$recommended]),
          region = identical(ctl$in_region, as.logical(tab_pub$in_region)),
          nested = all(abs(colSums(runs$drop$score$honest[, names(nested_published)]) - nested_published) <= 0.006),
          seeds = sum(runs$drop$score$seeds$recommended == runs$drop$pick$rule) == summ$seeds_same_rec,
          bootstrap = abs(ctl$boot_rec_share[ctl$recommended] - summ$boot_rec_share) <= 1e-4)
if (!all(same)) stop("`drop` does not give the published run back: ", paste(names(same)[!same], collapse = ", "), call. = FALSE)
say("`drop` gives the published run back: %d rules' held-out deviance to 1e-6, the pick, the region, seeds, bootstrap share and the rescored nested check.", nrow(ctl))
tot <- read_csv(file.path(out_dir, "totals.csv"), show_col_types = FALSE) |> filter(species_code == "WCT", stage == "rear")
for (p in list(c("drop", "drop"), c("gate", "trip"))) {
  a <- runs[[p[1]]]$population
  b <- tot[tot$gate == p[2], ]
  if (a[["visits_in"]] != b$visits || a[["detections"]] != b$caught || a[["groups_both"]] != b$groups_both) {
    stop(p[1], " did not score the visits totals.csv counts", call. = FALSE)
  }
}

# ---- one row per reading, in the summary's own names --------------------------------
row_of <- function(rd) {
  r <- runs[[rd]]
  rules <- r$score$rules
  rec <- rules[rules$recommended, ]
  best <- rules[which.min(rules$dev_heldout), ]
  dflt <- rules[rules$is_default, ]
  ltn <- rules[rules$is_link_tuned %in% TRUE, ]
  grad_of <- function(x) rules$grad_max[match(x, rules$rule)]
  h <- r$score$honest
  tibble(
    reading = rd, species_code = "WCT", stage = "rear", status = r$status, visits_in = r$population[["visits_in"]],
    detections = r$population[["detections"]], groups = r$population[["groups"]],
    groups_both = r$population[["groups_both"]], visits_scored = rec$n_visits, detections_scored = rec$n_detect,
    rule_recommended = rec$rule, rule_best = best$rule, region_n = sum(rules$in_region), rules_scored = nrow(rules),
    region_grad_min = min(rules$grad_max[rules$in_region]), region_grad_max = max(rules$grad_max[rules$in_region]),
    recommended_ddev = rec$ddev_best, recommended_se = rec$se_diff,
    default_ddev = dflt$ddev_best, default_se = dflt$se_diff, default_in_region = dflt$in_region,
    link_tuned_ddev = ltn$ddev_best, link_tuned_se = ltn$se_diff, link_tuned_in_region = ltn$in_region,
    dev_recommended = rec$dev_heldout, dev_default = dflt$dev_heldout, dev_best = best$dev_heldout,
    dev_null = best$dev_heldout - best$ddev_null, dev_curve = r$curve$heldout, null_heldout_curve = r$null_heldout_curve,
    grade_withheld = r$grade_withheld, honest_dev_rec = sum(h$dev_rec), honest_dev_default = sum(h$dev_default),
    honest_dev_null = sum(h$dev_null), honest_same_rule = sum(h$rule == rec$rule),
    honest_same_grad = sum(grad_of(h$rule) == rec$grad_max), honest_folds = nrow(h),
    seeds_same_rec = sum(r$score$seeds$recommended == rec$rule),
    seeds_same_grad = sum(grad_of(r$score$seeds$recommended) == rec$grad_max),
    seeds_rec_in_region = sum(r$score$seeds$main_rec_in_region), seeds_default_in_region = sum(r$score$seeds$default_in_region),
    seeds_n = nrow(r$score$seeds), boot_rec_share = rec$boot_rec_share,
    # a redraw with no close call a pick may be has no gradient, and is not the same one
    boot_grad_share = mean(r$score$boot_recs$grad_max %in% rec$grad_max)
  )
}
tab <- bind_rows(lapply(names(readings), row_of))
num <- function(x, k = 4) mutate(x, across(where(is.double), ~ round(.x, k)))

# where `default`, the published pick and every reading's pick sit in each reading
named <- unique(c(ctl$rule[ctl$is_default], summ$rule_recommended, tab$rule_recommended))
rules_tab <- bind_rows(lapply(names(readings), function(rd) {
  rules <- runs[[rd]]$score$rules
  as_tibble(rules[match(named, rules$rule), ]) |>
    transmute(reading = rd, rule, is_default, recommended, in_region, ddev_best, se_diff, ddev_null, n_in, n_detect_in,
              raw_rate_in, raw_rate_out)
}))

# ---- each reading's tables, and the register's checks on them ------------------------
reg <- .knw_checks_read()
reg <- reg[!grepl("data/compare/", reg$tables, fixed = TRUE), ]
checks <- bind_rows(lapply(names(readings), function(rd) {
  r <- runs[[rd]]
  rules <- as_tibble(r$score$rules)
  keep <- rules$in_region | rules$is_default | rules$recommended | rules$pick | rules$is_link_tuned %in% TRUE | rules$rule %in% named
  w(num(bind_cols(reading = rd, arrange(rules[keep, ], ddev_best)), 6), file.path(rd, paste0(key, "_region.csv")))
  w(bind_cols(reading = rd, as_tibble(r$score$seeds)), file.path(rd, paste0(key, "_seeds.csv")))
  w(num(bind_cols(reading = rd, as_tibble(r$score$honest)), 6), file.path(rd, paste0(key, "_honest.csv")))
  w(tibble(reading = rd, watershed_group_code = names(r$score$folds), fold = as.integer(r$score$folds)),
    file.path(rd, paste0(key, "_groups.csv")))
  # the register reads a key's tables under data/tune of a root: this reading's, laid out as a run's
  root <- tempfile("root")
  dir.create(file.path(root, "data/tune"), recursive = TRUE)
  write_csv(tab[tab$reading == rd, ], file.path(root, "data/tune", paste0(key, "_summary.csv")), na = "")
  for (t in c("honest", "smoke")) {
    file.copy(file.path(out_dir, rd, paste0(key, "_", t, ".csv")), file.path(root, "data/tune", paste0(key, "_", t, ".csv")))
  }
  e <- .knw_checks_eval(key, root, reg = reg)
  cell <- function(x) vapply(x, function(v) paste(paste0(if (is.null(names(v))) "" else paste0(names(v), "="), signif(as.numeric(v), 6)), collapse = "; "), "")
  tibble(reading = rd, check = e$check, counts = reg$counts[match(e$check, reg$check)], value = cell(e$value),
         limit = cell(e$limit), points = ifelse(e$reported, "reported", ifelse(e$direction %in% TRUE, "toward", ifelse(is.na(e$direction), "not run", "away"))))
}))

say("Each reading:")
say_table(num(select(tab, reading, status, visits_in, detections, groups_both, rule_recommended, rule_best, region_n, region_grad_min, region_grad_max), 4))
say_table(num(select(tab, reading, dev_recommended, dev_default, dev_null, dev_curve, null_heldout_curve, grade_withheld, honest_dev_rec, honest_dev_default, honest_dev_null), 2))
say_table(num(select(tab, reading, honest_same_rule, honest_same_grad, seeds_same_rec, seeds_same_grad, seeds_n, boot_rec_share, boot_grad_share), 3))
say("Where the named definitions sit in each reading:")
say_table(num(select(rules_tab, reading, rule, recommended, in_region, ddev_best, se_diff, n_in, n_detect_in, raw_rate_in, raw_rate_out), 3))
say("The register's checks:")
say_table(select(checks, reading, check, value, limit, points))

w(num(tab, 6), "wct_readings.csv")
w(num(rules_tab, 6), "wct_rules.csv")
w(checks, "wct_checks.csv")
fm <- formals(knw_tune_run)
w(tibble(head = head0, evidence_md5 = md5_ev, run_uid = summ$run_uid, tune_run_published = summ$tune_run,
         link_sha = sha, gate_md5 = unname(tools::md5sum(f_gate)),
         gate_id = paste(names(readings), vapply(names(readings), function(rd) runs[[rd]]$score$spec$gate, ""), sep = "=", collapse = ";"),
         steepest_left_out = sum(steepest & gate$keep), seed = eval(fm$seed), folds = eval(fm$folds), n_boot = eval(fm$n_boot),
         seeds_more = paste(eval(fm$seeds_more), collapse = ";"), d_floor = eval(fm$d_floor), prior_sd = eval(fm$prior_sd),
         mgcv_version = as.character(utils::packageVersion("mgcv")), r_version = as.character(getRversion())), "wct_tune_run.csv")
if (nzchar(log_file)) writeLines(lines_log, log_file)
