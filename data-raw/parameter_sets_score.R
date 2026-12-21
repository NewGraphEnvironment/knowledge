# data-raw/parameter_sets_score.R
# ---------------------------------------------------------------------------
# #276 Phase 4: score bcfishpass's example parameter sets on chinook rearing with the tuning's own tests.
# research/parameter_sets.md ("The readings", "The verdict rule") sets the readings; this scores them.
#
# WHY / DESIGN NOTES:
#   - THE RULE COMES FIRST. The script refuses unless the research file, this script and R/ are committed and clean,
#     and unless the verdict rule reads as it did at the commit that first held it, which it logs.
#   - THE SAME POPULATION, FOLDS AND SETTINGS AS THE PUBLISHED RUN. The published evidence (refused unless its three
#     md5s are CH_rear_summary.csv's evidence_md5), cut as 0320 cuts it (.tune_base(), .tune_population(),
#     knw_tune_run()'s edge_stream and area_range), scored by knw_tune_score() called directly (never through a score
#     cache) at knw_tune_run()'s defaults: seed 54, five folds, fit "fe", prior_sd 2.5, d_floor 200, 200 bootstrap
#     resamples, seeds 55 to 58. The published rules go through knw_rule_in() on the walk index, src "pick".
#   - THE CONTROL IS THE PUBLISHED RUN. The published grid alone (the grid columns of data/tune/CH_rear_tune.csv) must
#     give back every rule's held-out deviance to 1e-6, the pick, recommended rule, region and counts, the folds,
#     and the summary's nested selection, seed agreement and bootstrap share to 1e-3, or the script stops. The
#     guard is on the control only: in the joint call a set may beat the published best, which moves the best and
#     the region, and that is a result.
#   - A SET JOINS THE GRID AS A CANDIDATE PASSED OVER: departures NA, so the pick sorts it after every published
#     rule in the region (it is picked only where no published rule is in the region); not the default, no
#     exception, a name no grid rule can take (set_<set>, with _wet or _fwapg where it reads MAD). Its in/out comes
#     from .set_rule_in(), the rendering of bcfishpass's CH rearing SQL. Its region on seeds 55 to 58 comes from one
#     extra = FALSE call per seed. The joint call's pick and recommended columns are not findings and are not written.
#   - MAD TWICE: wet's (mad_pick, the tuned rules' flow) and fwapg's (mad_m3s, the visit's own line's
#     fwa_stream_networks_discharge value, the table bcfishpass's SQL reads). Width is cw_deploy, the tuned rules'
#     width, never the visits' own field measurements.
#   - NOTHING IS GRADED, COMPARED OR PUBLISHED. Every output is under data/tune/parameter_sets/, which 0325, 0330 and
#     knw_thresholds_table() never read (they list data/tune/ at its top level).
#
# INPUT:  EVIDENCE_DIR (default data/fdis/derived; from a worktree, the main checkout's) {visits_link,visits_species,
#         walks}.csv; data/tune/CH_rear_{summary,tune,groups,honest}.csv; data/tune/parameter_sets/ch_sets.csv and
#         ch_set_methods.csv (data-raw/parameter_sets_read.R); research/parameter_sets.md committed.
#         No database.
# OUTPUT: data/tune/parameter_sets/ch_rear_scores.csv    each set row beside the pick, best, default and no rule
#         data/tune/parameter_sets/ch_rear_by_group.csv  each group's held-out deviance under each
#         data/tune/parameter_sets/ch_rear_agree.csv     visit cross-tabs of each set against the pick and default
#         data/tune/parameter_sets/ch_rear_cw_mad.csv    channel width against MAD over the groups, per MAD source
#         data/tune/parameter_sets/ch_rear_run.csv       the run's record
# RUN:    EVIDENCE_DIR=<dir> Rscript data-raw/parameter_sets_score.R \
#           > scripts/logs/habitat/<yyyymmdd>_parameter_sets_score.txt 2>&1     (repo root; WORKERS=8)
# ---------------------------------------------------------------------------
pkgload::load_all(quiet = TRUE)
options(warn = 1)

rule_file <- "research/parameter_sets.md"
out_dir <- "data/tune/parameter_sets"
key <- "CH_rear"
ev_dir <- Sys.getenv("EVIDENCE_DIR", "data/fdis/derived")
workers <- as.integer(Sys.getenv("WORKERS", max(1L, min(8L, parallel::detectCores() - 2L))))
seeds_more <- 55:58
stamp <- function() format(Sys.time(), "%Y-%m-%dT%H:%M:%SZ", tz = "UTC")
mins <- function(t0) as.numeric(difftime(Sys.time(), t0, units = "mins"))

git <- function(...) {
  out <- suppressWarnings(system2("git", c(...), stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(c(...), collapse = " "), " failed", call. = FALSE)
  out
}
dirty <- git("status", "--porcelain", "--untracked-files=all", "--", rule_file, "data-raw/parameter_sets_score.R", "R",
             "DESCRIPTION",
             file.path(out_dir, "ch_sets.csv"), file.path(out_dir, "ch_set_methods.csv"),
             file.path("data/tune", paste0("CH_rear_", c("summary", "tune", "groups", "honest"), ".csv")))
if (length(dirty)) {
  stop("commit first, so the run record's HEAD reproduces the run: ", paste(dirty, collapse = "; "), call. = FALSE)
}
rule_block <- function(lines) {
  v <- grep("^### The verdict rule", lines)[1]
  if (is.na(v)) return(NULL)
  nxt <- which(seq_along(lines) > v & grepl("^#{2,3} ", lines))[1]
  b <- lines[v:(if (is.na(nxt)) length(lines) else nxt - 1L)]
  # the results are written after the rule, so the blank line before the next heading is not part of it
  b[seq_len(max(which(nzchar(trimws(b)))))]
}
# the oldest commit that holds the rule, followed across the file's rename, with the file's name there (git's
# --follow ignores --reverse, so the oldest is the last listed)
hist <- git("log", "--follow", "--format=commit:%H", "--name-only", shQuote("-S### The verdict rule"), "--",
            rule_file)
hist <- hist[nzchar(hist)]
at <- grep("^commit:", hist)
if (!length(at)) stop(rule_file, " sets no committed verdict rule", call. = FALSE)
rule_commit <- sub("^commit:", "", hist[max(at)])
rule_path <- hist[max(at) + 1L]
rule_then <- rule_block(git("show", paste0(rule_commit, ":", rule_path)))
if (is.null(rule_then) || !identical(rule_then, rule_block(readLines(rule_file)))) {
  stop("the verdict rule in ", rule_file, " is not as first committed at ", rule_commit, call. = FALSE)
}
head_sha <- git("rev-parse", "HEAD")
cat("verdict rule:", rule_file, "first committed at", rule_commit, "and unchanged since\nHEAD:        ", head_sha,
    "\nstarted:     ", stamp(), "\nworkers:     ", workers, "\n\n")

# ---- the published run and its evidence ----
summ <- utils::read.csv(file.path("data/tune", paste0(key, "_summary.csv")), stringsAsFactors = FALSE)
tab_pub <- utils::read.csv(file.path("data/tune", paste0(key, "_tune.csv")), stringsAsFactors = FALSE)
grp_pub <- utils::read.csv(file.path("data/tune", paste0(key, "_groups.csv")), stringsAsFactors = FALSE)
hon_pub <- utils::read.csv(file.path("data/tune", paste0(key, "_honest.csv")), stringsAsFactors = FALSE)
tables <- c("visits_link", "visits_species", "walks")
f_ev <- file.path(ev_dir, paste0(tables, ".csv"))
md5_ev <- paste(unname(tools::md5sum(f_ev)), collapse = ";")
if (!identical(md5_ev, summ$evidence_md5)) {
  stop(.knw_path_rel(ev_dir), " is not the published run's evidence (", md5_ev, " against ", summ$evidence_md5, ")",
       call. = FALSE)
}
cat("published run:", summ$tune_run, "recommended", summ$rule_recommended, "\nevidence:     ", .knw_path_rel(ev_dir),
    md5_ev, "\n")
vl <- readr::read_csv(f_ev[1], guess_max = 1e5, show_col_types = FALSE, progress = FALSE,
                      col_types = readr::cols(site_visit = "c", species_caught = "c", blocks_absence_of = "c",
                                              hydro_zone = "c"))
vs <- readr::read_csv(f_ev[2], show_col_types = FALSE, progress = FALSE, guess_max = 1e5,
                      col_types = readr::cols(site_visit = "c"))
walks <- readr::read_csv(f_ev[3], show_col_types = FALSE, progress = FALSE)

# ---- the population, cut as 0320 cuts it ----
fm <- formals(knw_tune_run)
edge_stream <- eval(fm$edge_stream)
area_range <- eval(fm$area_range)
pop <- .tune_population(.tune_base(as.data.frame(vl), edge_stream, area_range), as.data.frame(vs), "CH", "rear")
d_all <- pop$d
dm <- .tune_modelled(d_all, "U")
cat(sprintf("population: %d visits in %d groups; modelled %d visits, %d with chinook, %d groups\n", nrow(d_all),
            nlevels(d_all$wsg), nrow(dm), sum(dm$U), nlevels(dm$wsg)))
if (nrow(dm) != 4858L || sum(dm$U) != 234L || nlevels(dm$wsg) != 45L ||
      !setequal(levels(dm$wsg), grp_pub$watershed_group_code)) {
  stop("the population is not the published run's 4,858 visits, 234 with chinook, in its 45 groups", call. = FALSE)
}

# ---- the sets ----
sets <- utils::read.csv(file.path(out_dir, "ch_sets.csv"), stringsAsFactors = FALSE)
set_methods <- utils::read.csv(file.path(out_dir, "ch_set_methods.csv"), stringsAsFactors = FALSE)
bfp_sha <- unique(sets$sha[sets$set != "link_default"])
if (length(bfp_sha) != 1L) stop("ch_sets.csv names more than one bcfishpass commit", call. = FALSE)
cols_thr <- c("rear_gradient_max", "rear_channel_width_min", "rear_channel_width_max", "rear_mad_min", "rear_mad_max")
thr_of <- function(s) {
  sets[sets$set == s, cols_thr]
}
meth_of <- function(s) {
  m <- set_methods[set_methods$set == s, ]
  stats::setNames(m$model, m$watershed_group_code)
}
wsg45 <- levels(dm$wsg)
row_def <- data.frame(
  rule = c("set_fptwg", "set_cwf_wet", "set_cwf_fwapg", "set_psf_fraser_wet", "set_psf_fraser_fwapg",
           "set_allmad_wet", "set_allmad_fwapg"),
  set_name = c("example_fptwg", "example_cwf", "example_cwf", "example_psf_fraser", "example_psf_fraser", "allmad",
               "allmad"),
  set_mad = c("mad_pick", "mad_pick", "mad_m3s", "mad_pick", "mad_m3s", "mad_pick", "mad_m3s"),
  stringsAsFactors = FALSE
)
set_thr <- list(example_fptwg = thr_of("example_fptwg"), example_cwf = thr_of("example_cwf"),
                example_psf_fraser = thr_of("example_psf_fraser"), allmad = thr_of("example_cwf"))
set_meth <- list(example_fptwg = meth_of("example_fptwg"), example_cwf = meth_of("example_cwf"),
                 example_psf_fraser = meth_of("example_psf_fraser"),
                 allmad = stats::setNames(rep("mad", length(wsg45)), wsg45))
if (!identical(unlist(set_thr$allmad), unlist(set_thr$example_psf_fraser))) {
  stop("allmad takes example_cwf's thresholds, which should be example_psf_fraser's too", call. = FALSE)
}
if (any(grepl("^set_", tab_pub$rule))) stop("a published rule takes a set row's name", call. = FALSE)

# ---- the grids and the closure ----
cols_grid <- c("rule", "size_var", "size_min", "grad_max", "exc_q", "exc_d", "departures", "departures_flow",
               "is_default", "is_link_tuned")
grid_pub <- tab_pub[, cols_grid]
grid_pub$is_default <- as.logical(grid_pub$is_default)
grid_pub$is_link_tuned <- as.logical(grid_pub$is_link_tuned)
grid_pub$set_name <- NA_character_
grid_pub$set_mad <- NA_character_
grid_sets <- data.frame(rule = row_def$rule, size_var = "set", size_min = NA_real_,
                        grad_max = vapply(row_def$set_name, function(s) set_thr[[s]]$rear_gradient_max, numeric(1)),
                        exc_q = NA_real_, exc_d = NA_real_, departures = NA_integer_, departures_flow = NA_integer_,
                        is_default = FALSE, is_link_tuned = FALSE, set_name = row_def$set_name,
                        set_mad = row_def$set_mad, stringsAsFactors = FALSE)
rownames(grid_sets) <- NULL
grid_joint <- rbind(grid_pub, grid_sets)
wi <- knw_walk_index(walks)
cols_pub <- c(grad = "segment_gradient", width = "cw_deploy", mad = "mad_pick")
set_in <- function(dd, r) {
  .set_rule_in(dd, set_thr[[r$set_name]], set_meth[[r$set_name]],
               cols = c(grad = "segment_gradient", width = "cw_deploy", mad = r$set_mad, wsg = "wsg"),
               edge_stream = edge_stream)
}
rule_in <- function(dd, r) {
  if (!is.na(r$set_name)) return(set_in(dd, r))
  knw_rule_in(dd, r, walks = wi, cols = cols_pub, src = "pick", edge_stream = edge_stream)
}

# ---- hard checks on the rendering, and the counts the report quotes ----
ins_sets <- vapply(seq_len(nrow(grid_sets)), function(i) set_in(dm, grid_sets[i, , drop = FALSE]),
                   logical(nrow(dm)))
colnames(ins_sets) <- grid_sets$rule
in_default <- rule_in(dm, grid_pub[grid_pub$is_default, , drop = FALSE])
in_pick <- rule_in(dm, grid_pub[grid_pub$rule == summ$rule_recommended, , drop = FALSE])
in_newgraph <- .set_rule_in(dm, thr_of("example_newgraph"), meth_of("example_newgraph"),
                            cols = c(grad = "segment_gradient", width = "cw_deploy", mad = "mad_pick", wsg = "wsg"),
                            edge_stream = edge_stream)
g <- dm$segment_gradient
checks <- c(
  newgraph_is_default = identical(in_newgraph, in_default),
  fptwg_differs_only_0.05_to_0.0549 = all(in_default[ins_sets[, "set_fptwg"] != in_default] &
                                            g[ins_sets[, "set_fptwg"] != in_default] > 0.05 &
                                            g[ins_sets[, "set_fptwg"] != in_default] <= 0.0549),
  psf_fwapg_is_allmad_fwapg = identical(ins_sets[, "set_psf_fraser_fwapg"], ins_sets[, "set_allmad_fwapg"]),
  no_first_order_width = !any(dm$stream_order %in% 1L & !is.na(dm$cw_deploy))
)
print(checks)
if (!all(checks)) stop("a rendering check failed: ", paste(names(checks)[!checks], collapse = ", "), call. = FALSE)
has_fwapg <- tapply(!is.na(dm$mad_m3s), dm$wsg, any)
psf_mad <- names(set_meth$example_psf_fraser)[set_meth$example_psf_fraser == "mad"]
counts <- c(
  visits_mad_pick_over_100 = sum(dm$mad_pick > 100, na.rm = TRUE),
  visits_mad_m3s_over_100 = sum(dm$mad_m3s > 100, na.rm = TRUE),
  visits_no_mad_m3s = sum(is.na(dm$mad_m3s)),
  visits_no_mad_m3s_in_psf_mad_groups = sum(is.na(dm$mad_m3s) & dm$wsg %in% psf_mad),
  visits_no_mad_pick = sum(is.na(dm$mad_pick)),
  first_order_visits = sum(dm$stream_order %in% 1L),
  first_order_visits_no_width = sum(dm$stream_order %in% 1L & is.na(dm$cw_deploy)),
  visits_negative_gradient = sum(g < 0, na.rm = TRUE),
  groups_with_fwapg_mad = sum(has_fwapg),
  psf_unlisted_groups = sum(!wsg45 %in% names(set_meth$example_psf_fraser)),
  psf_unlisted_visits = sum(!dm$wsg %in% names(set_meth$example_psf_fraser)),
  psf_unlisted_detections = sum(dm$U[!dm$wsg %in% names(set_meth$example_psf_fraser)]),
  visits_field_width = sum(dm$fwa_cw_source %in% "FIELD_MEASURMENT"),
  first_order_visits_field_width = sum(dm$stream_order %in% 1L & dm$fwa_cw_source %in% "FIELD_MEASURMENT"),
  visits_on_waterbody_line = sum(!is.na(dm$waterbody_key)),
  visits_on_waterbody_segment = sum(!is.na(dm$segment_waterbody_key)),
  detections_on_waterbody_segment = sum(dm$U[!is.na(dm$segment_waterbody_key)])
)
print(counts)
if (!identical(sort(names(has_fwapg)[!has_fwapg]), sort(setdiff(wsg45, psf_mad)))) {
  cat("note: the groups with no fwapg MAD are not exactly example_psf_fraser's unlisted ones\n")
}
cat("\nvisits in / detections in:\n")
ins <- cbind(ins_sets, default = in_default, pick = in_pick)
print(data.frame(rule = colnames(ins), visits_in = colSums(ins), detections_in = colSums(ins * dm$U)),
      row.names = FALSE)

# ---- the control: the published grid alone gives the published run back ----
score <- function(grid, seed = 54L, extra = TRUE, seeds = seeds_more) {
  t0 <- Sys.time()
  s <- knw_tune_score(d_all, rule_in, grid, "U", seed = seed, folds = 5L, n_boot = 200L, seeds_more = seeds,
                      d_floor = 200, workers = workers, extra = extra, fit = "fe", prior_sd = 2.5)
  cat(sprintf("scored %d rules on seed %d in %.1f min\n", nrow(grid), seed, mins(t0)))
  s
}
cat("\n")
ctl <- score(grid_pub)
cr <- ctl$rules
fold_pub <- stats::setNames(grp_pub$fold, grp_pub$watershed_group_code)
diff_dev <- max(abs(round(cr$dev_heldout, 6) - tab_pub$dev_heldout))
guard <- c(
  folds = identical(as.integer(ctl$folds[names(fold_pub)]), as.integer(fold_pub)) &&
    setequal(names(ctl$folds), names(fold_pub)),
  population = ctl$population[["visits_modelled"]] == 4858 && ctl$population[["detections"]] == 234 &&
    ctl$population[["groups"]] == 45,
  rules = identical(cr$rule, tab_pub$rule),
  dev_heldout = diff_dev <= 1e-6,
  pick = identical(cr$pick, as.logical(tab_pub$pick)),
  recommended = identical(cr$recommended, as.logical(tab_pub$recommended)),
  in_region = identical(cr$in_region, as.logical(tab_pub$in_region)),
  n_in = identical(as.numeric(cr$n_in), as.numeric(tab_pub$n_in)),
  n_detect_in = identical(as.numeric(cr$n_detect_in), as.numeric(tab_pub$n_detect_in)),
  converged = identical(cr$converged, as.logical(tab_pub$converged))
)
ctl_summ <- c(honest = sum(ctl$honest$dev_rec), seeds = sum(ctl$seeds$recommended == summ$rule_recommended),
              boot = cr$boot_rec_share[cr$recommended])
pub_summ <- c(honest = summ$honest_dev_rec, seeds = summ$seeds_same_rec, boot = summ$boot_rec_share)
guard <- c(guard, summary = all(abs(ctl_summ - pub_summ) <= 1e-3))
cat(sprintf("control: largest held-out difference from the published table %.3g; nested %.4f, seeds %d, boot %.3f\n",
            diff_dev, ctl_summ[["honest"]], as.integer(ctl_summ[["seeds"]]), ctl_summ[["boot"]]))
print(guard)
if (!all(guard)) {
  # only the nested check's sum can differ because of #203; the other checks and the summary's seeds and bootstrap
  # share read the main scoring, which #203 left as it was
  only_nested <- identical(names(guard)[!guard], "summary") &&
    all(abs(ctl_summ[c("seeds", "boot")] - pub_summ[c("seeds", "boot")]) <= 1e-3)
  stop("the control does not give the published run back: ", paste(names(guard)[!guard], collapse = ", "),
       if (only_nested) " (from knowledge 0.18.0 the nested check is nested, #203, so a run published before it is given back only from a checkout of an earlier commit, until the next chinook promotion)" else "", call. = FALSE)
}

# ---- the joint call, and each extra seed ----
jt <- score(grid_joint, seeds = integer())
jr <- jt$rules
if (!identical(jt$folds, ctl$folds)) stop("the joint call scored other folds", call. = FALSE)
if (!isTRUE(all.equal(jt$group_dev[, grid_pub$rule], ctl$group_dev, tolerance = 1e-9))) {
  stop("the joint call scored the published rules differently", call. = FALSE)
}
seed_runs <- lapply(seeds_more, function(sd_) score(grid_joint, seed = sd_, extra = FALSE))
names(seed_runs) <- seeds_more

# ---- reading 1: each set row beside the pick, best, default and no rule ----
gd <- jt$group_dev
fold <- jt$folds[rownames(gd)]
rec_rule <- summ$rule_recommended
def_rule <- grid_pub$rule[grid_pub$is_default]
best_rule <- jr$rule[which.min(jr$dev_heldout)]
pair <- function(a, b, rows = rownames(gd)) {
  x <- gd[rows, a] - gd[rows, b]
  c(diff = sum(x), se = sqrt(length(x)) * stats::sd(x))
}
seed_region <- function(r) vapply(seed_runs, function(s) s$rules$in_region[s$rules$rule == r], logical(1))
# the best rule on a seed, read as on the main seed: no rule scores lower (a tie with a published rule counts)
seed_best <- function(r) vapply(seed_runs, function(s) s$rules$ddev_best[s$rules$rule == r] == 0, logical(1))
verdict <- function(r) {
  row <- jr[jr$rule == r, ]
  sr <- seed_region(r)
  sb <- seed_best(r)
  if (row$ddev_best == 0 && sum(sb) >= 3L) return("beats")
  if (!row$in_region) return("trails")
  if (sum(sr) >= 3L) return("matches")
  "unsettled"
}
show <- unique(c(grid_sets$rule, rec_rule, def_rule, best_rule, grid_pub$rule[grid_pub$is_link_tuned]))
score_row <- function(r) {
  row <- jr[jr$rule == r, ]
  v <- pair(r, def_rule)
  p <- pair(r, rec_rule)
  fs <- vapply(1:5, function(k) sum(gd[fold == k, r]), numeric(1))
  sr <- seed_region(r)
  data.frame(
    rule = r, kind = if (r %in% grid_sets$rule) "set" else if (r == rec_rule) "pick" else if (r == def_rule)
      "default" else if (r == best_rule) "best" else "link_tuned",
    set_name = if (r %in% grid_sets$rule) grid_sets$set_name[grid_sets$rule == r] else NA,
    mad_source = if (r %in% grid_sets$rule) grid_sets$set_mad[grid_sets$rule == r] else NA,
    visits_in = row$n_in, detections_in = row$n_detect_in, dev_heldout = row$dev_heldout,
    ddev_best = row$ddev_best, se_diff = row$se_diff, in_region = row$in_region,
    boot_region_share = row$boot_region_share,
    seeds_in_region = sum(sr), seeds_best = sum(seed_best(r)),
    seed55_in_region = sr[["55"]], seed56_in_region = sr[["56"]], seed57_in_region = sr[["57"]],
    seed58_in_region = sr[["58"]],
    diff_default = v[["diff"]], se_default = v[["se"]], diff_pick = p[["diff"]], se_pick = p[["se"]],
    dev_fold1 = fs[1], dev_fold2 = fs[2], dev_fold3 = fs[3], dev_fold4 = fs[4], dev_fold5 = fs[5],
    verdict = if (r %in% grid_sets$rule) verdict(r) else NA,
    stringsAsFactors = FALSE
  )
}
scores <- do.call(rbind, lapply(show, score_row))
null_fs <- vapply(1:5, function(k) sum(jt$group_null[fold == k]), numeric(1))
row_null <- data.frame(
  rule = "no rule", kind = "null", set_name = NA, mad_source = NA, visits_in = 0, detections_in = 0,
  dev_heldout = sum(jt$group_null), ddev_best = NA, se_diff = NA, in_region = NA, boot_region_share = NA,
  seeds_in_region = NA, seeds_best = NA, seed55_in_region = NA, seed56_in_region = NA, seed57_in_region = NA,
  seed58_in_region = NA, diff_default = NA, se_default = NA, diff_pick = NA, se_pick = NA, dev_fold1 = null_fs[1],
  dev_fold2 = null_fs[2], dev_fold3 = null_fs[3], dev_fold4 = null_fs[4], dev_fold5 = null_fs[5], verdict = NA
)
row_nested <- data.frame(
  rule = "nested selection", kind = "nested", set_name = NA, mad_source = NA, visits_in = NA, detections_in = NA,
  dev_heldout = sum(ctl$honest$dev_rec), ddev_best = NA, se_diff = NA, in_region = NA, boot_region_share = NA,
  seeds_in_region = NA, seeds_best = NA, seed55_in_region = NA, seed56_in_region = NA, seed57_in_region = NA,
  seed58_in_region = NA, diff_default = NA, se_default = NA, diff_pick = NA, se_pick = NA,
  dev_fold1 = ctl$honest$dev_rec[1], dev_fold2 = ctl$honest$dev_rec[2], dev_fold3 = ctl$honest$dev_rec[3],
  dev_fold4 = ctl$honest$dev_rec[4], dev_fold5 = ctl$honest$dev_rec[5], verdict = NA
)
scores <- rbind(scores, row_null, row_nested)
if (max(abs(ctl$honest$dev_rec - hon_pub$dev_rec)) > 1e-3) stop("the nested selection moved (from knowledge 0.18.0 the nested check is nested, #203, so a run published before it is given back only from a checkout of an earlier commit, until the next chinook promotion)", call. = FALSE)
num <- vapply(scores, is.double, logical(1))
scores[num] <- lapply(scores[num], round, 6)
cat(sprintf("\njoint call: best %s (%.3f), %d rules in the region; joint region holds the published pick: %s\n",
            best_rule, min(jr$dev_heldout), sum(jr$in_region), jr$in_region[jr$rule == rec_rule]))
print(scores[, c("rule", "kind", "visits_in", "detections_in", "dev_heldout", "ddev_best", "se_diff", "in_region",
                 "seeds_in_region", "diff_default", "se_default", "verdict")], row.names = FALSE)

# ---- reading 2: example_psf_fraser on its own 29 groups ----
psf_rows <- rownames(gd)[rownames(gd) %in% psf_mad]
psf_own <- do.call(rbind, lapply(c("set_psf_fraser_wet", "set_psf_fraser_fwapg"), function(r) {
  p <- pair(r, rec_rule, psf_rows)
  data.frame(rule = r, groups = length(psf_rows), dev_set = sum(gd[psf_rows, r]),
             dev_pick = sum(gd[psf_rows, rec_rule]),
             dev_default = sum(gd[psf_rows, def_rule]), dev_null = sum(jt$group_null[psf_rows]),
             diff_pick = p[["diff"]], se_pick = p[["se"]])
}))
cat("\nexample_psf_fraser on its own groups:\n")
print(psf_own, row.names = FALSE)

# ---- reading 3: channel width against MAD, group by group ----
cwf_m <- set_meth$example_cwf[rownames(gd)]
by_group <- data.frame(watershed_group_code = rownames(gd), fold = as.integer(fold),
                       visits = as.integer(table(dm$wsg)[rownames(gd)]),
                       detections = as.integer(tapply(dm$U, dm$wsg, sum)[rownames(gd)]),
                       fwapg_mad = unname(has_fwapg[rownames(gd)]), cwf_method = unname(cwf_m),
                       psf_listed = rownames(gd) %in% psf_mad, dev_null = unname(jt$group_null[rownames(gd)]),
                       stringsAsFactors = FALSE)
# a published rule's column is named by its role in scores ("pick", "default", "best", "link_tuned"), a set's by
# its row name
for (i in seq_len(nrow(scores))) {
  if (scores$kind[i] %in% c("null", "nested")) next
  nm <- if (scores$kind[i] == "set") scores$rule[i] else scores$kind[i]
  by_group[[paste0("dev_", nm)]] <- unname(gd[, scores$rule[i]])
}
by_group$cw_minus_mad_wet <- by_group$dev_set_fptwg - by_group$dev_set_allmad_wet
by_group$cw_minus_mad_fwapg <- ifelse(by_group$fwapg_mad, by_group$dev_set_fptwg - by_group$dev_set_allmad_fwapg, NA)
num <- vapply(by_group, is.double, logical(1))
by_group[num] <- lapply(by_group[num], round, 6)
cw_mad <- do.call(rbind, lapply(c("wet", "fwapg"), function(src) {
  x <- by_group[[paste0("cw_minus_mad_", src)]]
  x <- x[!is.na(x)]
  s <- sum(x)
  se <- sqrt(length(x)) * stats::sd(x)
  data.frame(mad_source = src, groups = length(x), cw_lower = sum(x < 0), mad_lower = sum(x > 0), equal = sum(x == 0),
             sum_diff = round(s, 6), se = round(se, 6),
             reading = if (s < -se) "channel width better" else if (s > se) "MAD better" else "neither")
}))
cat("\nchannel width (example_fptwg) against MAD (allmad), summed over groups (negative favours width):\n")
print(cw_mad, row.names = FALSE)

# ---- reading 4: where each set agrees and differs with the pick and with default ----
xt <- function(a, b, u, wsg) {
  cell <- ifelse(a & b, "both", ifelse(a, "set_only", ifelse(b, "rule_only", "neither")))
  agg <- stats::aggregate(data.frame(visits = 1L, detections = u), list(watershed_group_code = wsg, cell = cell), sum)
  all <- stats::aggregate(data.frame(visits = 1L, detections = u), list(cell = cell), sum)
  rbind(cbind(watershed_group_code = "all", all), agg)
}
agree <- do.call(rbind, lapply(grid_sets$rule, function(r) {
  rbind(cbind(set = r, against = "pick", xt(ins_sets[, r], in_pick, dm$U, as.character(dm$wsg))),
        cbind(set = r, against = "default", xt(ins_sets[, r], in_default, dm$U, as.character(dm$wsg))))
}))
agree <- agree[order(agree$set, agree$against, agree$watershed_group_code != "all", agree$watershed_group_code,
                     agree$cell), ]
cat("\nagreement over all 45 groups (visits / detections):\n")
print(agree[agree$watershed_group_code == "all", ], row.names = FALSE)

# ---- the record ----
run <- data.frame(
  species_code = "CH", stage = "rear", tune_run = summ$tune_run, rule_recommended = rec_rule, rule_default = def_rule,
  bcfishpass_sha = bfp_sha, knowledge_head = head_sha, verdict_rule_commit = rule_commit,
  evidence_dir = .knw_path_rel(ev_dir), evidence_md5 = md5_ev, visits_population = nrow(d_all),
  visits_modelled = nrow(dm), detections = sum(dm$U), groups = nlevels(dm$wsg), rules_published = nrow(grid_pub),
  set_rows = nrow(grid_sets), seed = 54L, folds = 5L, fit = "fe", prior_sd = 2.5, d_floor = 200, n_boot = 200L,
  seed_boot = 541L, seeds_more = paste(seeds_more, collapse = ";"), control_max_dev_diff = signif(diff_dev, 3),
  joint_best = best_rule, joint_region_n = sum(jr$in_region),
  t(counts), finished = stamp(), stringsAsFactors = FALSE
)
utils::write.csv(scores, file.path(out_dir, "ch_rear_scores.csv"), row.names = FALSE, na = "")
utils::write.csv(by_group, file.path(out_dir, "ch_rear_by_group.csv"), row.names = FALSE, na = "")
utils::write.csv(agree, file.path(out_dir, "ch_rear_agree.csv"), row.names = FALSE, na = "")
utils::write.csv(cbind(cw_mad), file.path(out_dir, "ch_rear_cw_mad.csv"), row.names = FALSE, na = "")
utils::write.csv(cbind(run, psf_own_wet_diff = round(psf_own$diff_pick[1], 6),
                       psf_own_wet_se = round(psf_own$se_pick[1], 6),
                       psf_own_fwapg_diff = round(psf_own$diff_pick[2], 6),
                       psf_own_fwapg_se = round(psf_own$se_pick[2], 6),
                       psf_own_dev_wet = round(psf_own$dev_set[1], 6), psf_own_dev_fwapg = round(psf_own$dev_set[2], 6),
                       psf_own_dev_pick = round(psf_own$dev_pick[1], 6),
                       psf_own_dev_default = round(psf_own$dev_default[1], 6),
                       psf_own_dev_null = round(psf_own$dev_null[1], 6)),
                 file.path(out_dir, "ch_rear_run.csv"), row.names = FALSE, na = "")
cat("\nwrote", file.path(out_dir, c("ch_rear_scores.csv", "ch_rear_by_group.csv", "ch_rear_agree.csv",
                                    "ch_rear_cw_mad.csv", "ch_rear_run.csv")), "\nfinished:", stamp(), "\n")
