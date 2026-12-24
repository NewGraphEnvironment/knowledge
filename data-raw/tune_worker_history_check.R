# data-raw/tune_worker_history_check.R
# ---------------------------------------------------------------------------
# Did past parallel tuning runs score with the code of the checkout they were started from (#496)? Until #496 the
# scorer's socket workers took two helper functions from the installed package, and no log says which version that was.
# What the workers computed can be shown instead, from tracked tables alone:
#   (a) RUNS. A tuning run's smoke run scores a few rules per key in the main process, which always ran the checkout's
#       code (<key>_smoke.csv), before the workers score the whole grid, those rules in it (<key>_tune.csv). At every
#       commit that changed a smoke table under data/tune/ or data/tune/grad_fwa/, the held-out deviance of each rule in
#       both is compared. A commit that compares no rule stops the check.
#   (b) #203'S NESTED CHECK, before and after (2026-12-20, no smoke run). The before rows against the published nested
#       check (<key>_honest.csv): rules and the three deviances per fold; the after rows' `default` and no-rule deviance
#       per fold, which nesting does not change, against the same.
#   (c) #91'S SNAP LIMIT (2026-10-27, no smoke run). The chosen cell (200 m, 500 m), for both keys, against the
#       Atlas-gradient tables committed that day, which (a) covers: the pick and every rule in the region.
# The other parallel runs, and why each stands or does not matter, are listed in #496's archive (planning/archive/).
#
# INPUT:  git history of data/tune/{,grad_fwa/}<key>_{smoke,tune}.csv and data/tune/<key>_honest.csv (a full clone; (b)
#         and (c) read the commit their run was measured beside, so a later promotion does not move them);
#         scripts/logs/habitat/20261220_tune_score_nested_check-{before,after}.csv;
#         scripts/logs/fdis/20261027_snap_limit_sensitivity.csv
# OUTPUT: scripts/logs/habitat/<yyyymmdd>_tune_worker_history_check.txt (a second run of the day numbered); stops, after
#         writing the log, on any difference past 1e-6
# RUN:    Rscript data-raw/tune_worker_history_check.R   (from the repo root; seconds, no database)
# ---------------------------------------------------------------------------
suppressMessages(library(readr))
pkgload::load_all(quiet = TRUE)

tol <- 1e-6
honest_commit <- "4dee2e2af"   # the published run (20261103_0838), whose nested check #203 ran beside
snap_commit <- "b573db4ba"   # the Atlas-gradient tables of 2026-10-27, on the evidence the chosen limits built
path_txt <- .knw_free_path(file.path("scripts/logs/habitat", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"),
                                                                    "_tune_worker_history_check.txt")))
log_lines <- character()
say <- function(...) {
  log_lines <<- c(log_lines, sprintf(...))
  message(sprintf(...))
}
bad <- character()
hold <- function(ok, what) if (!isTRUE(ok)) bad <<- c(bad, what)

git <- function(...) {
  out <- suppressWarnings(system2("git", c(...), stdout = TRUE))
  if (!is.null(attr(out, "status"))) stop("git ", paste(c(...), collapse = " "), " failed", call. = FALSE)
  out
}
if (identical(git("rev-parse", "--is-shallow-repository"), "true")) {
  stop("a shallow clone lacks the history", call. = FALSE)
}
read_at <- function(commit, path) {
  read_csv(I(paste(git("show", paste0(commit, ":", path)), collapse = "\n")), show_col_types = FALSE, guess_max = 1e5)
}

say("Past parallel tuning runs, main process against workers (#496). Held-out deviances agree within %g.", tol)

# ---- (a) runs ----
say("(a) Each run's smoke rules, scored in the main process, against the workers' table:")
for (dir in c("data/tune", "data/tune/grad_fwa")) {
  commits <- rev(git("log", "--format=%h", "--", sprintf("':(glob)%s/*_smoke.csv'", dir)))
  if (!length(commits)) stop("no commit touches a smoke table under ", dir, call. = FALSE)
  for (commit in commits) {
    files <- git("ls-tree", "--name-only", commit, paste0(dir, "/"))
    keys <- sub("_smoke\\.csv$", "", basename(grep("_smoke\\.csv$", files, value = TRUE)))
    keys <- keys[file.path(dir, paste0(keys, "_tune.csv")) %in% files]
    d <- unlist(lapply(keys, function(k) {
      s <- read_at(commit, file.path(dir, paste0(k, "_smoke.csv")))
      t <- read_at(commit, file.path(dir, paste0(k, "_tune.csv")))
      s <- s[!is.na(s$rule) & !is.na(s$dev_heldout) & s$rule %in% t$rule, ]
      if (!nrow(s)) stop(commit, " ", k, ": no smoke rule is in the grid", call. = FALSE)
      abs(s$dev_heldout - t$dev_heldout[match(s$rule, t$rule)])
    }))
    if (!length(d)) stop(commit, ": no rule to compare under ", dir, call. = FALSE)
    say("  %s %s (%s): %d keys, %d rules, largest difference %.2g", dir, commit,
        substr(git("log", "-1", "--format=%cI", commit), 1, 10), length(keys), length(d), max(d))
    hold(max(d) <= tol, paste(dir, commit))
  }
}

# ---- (b) #203's nested check ----
say("(b) #203's nested check, against the published one of %s:", honest_commit)
nested <- lapply(c(before = "before", after = "after"), function(l) {
  read_csv(sprintf("scripts/logs/habitat/20261220_tune_score_nested_check-%s.csv", l), show_col_types = FALSE)
})
if (!setequal(nested$before$key, nested$after$key)) stop("the two nested-check logs hold different keys", call. = FALSE)
for (k in unique(nested$before$key)) {
  h <- read_at(honest_commit, sprintf("data/tune/%s_honest.csv", k))
  x <- lapply(nested, function(n) n[n$key == k, ][match(h$fold, n$fold[n$key == k]), ])
  gap <- function(a, col) max(abs(a[[col]] - h[[col]]))
  same_rule <- identical(x$before$rule, h$rule)
  d_before <- max(gap(x$before, "dev_rec"), gap(x$before, "dev_default"), gap(x$before, "dev_null"))
  d_after <- max(gap(x$after, "dev_default"), gap(x$after, "dev_null"))
  say("  %s: %d folds; before: same rules %s, largest difference %.2g; after, default and no rule: %.2g", k, nrow(h),
      same_rule, d_before, d_after)
  hold(same_rule && d_before <= tol && d_after <= tol, paste("nested check", k))
}

# ---- (c) #91's snap limit ----
say("(c) #91's chosen snap limit (200 m, 500 m), against the Atlas-gradient tables of %s:", snap_commit)
snap <- read_csv("scripts/logs/fdis/20261027_snap_limit_sensitivity.csv", show_col_types = FALSE)
snap <- snap[snap$limit_near == 200 & snap$limit_code == 500, ]
if (!setequal(snap$key, c("CH_rear", "BT_rear"))) {
  stop("the snap-limit log lacks a key at 200 m and 500 m", call. = FALSE)
}
for (i in seq_len(nrow(snap))) {
  t <- read_at(snap_commit, sprintf("data/tune/grad_fwa/%s_tune.csv", snap$key[i]))
  region <- strsplit(snap$region[i], " ; ", fixed = TRUE)[[1]]
  same_pick <- identical(snap$pick[i], t$rule[t$pick])
  same_region <- length(region) == snap$region_n[i] && setequal(region, t$rule[t$in_region])
  say("  %s: same pick %s; same region of %d rules %s", snap$key[i], same_pick, length(region), same_region)
  hold(same_pick && same_region, paste("snap limit", snap$key[i]))
}

say("Verdict: %s", if (length(bad)) {
  paste("DIFFERS at", paste(bad, collapse = "; "))
} else {
  "the workers scored as the checkouts did."
})
writeLines(log_lines, path_txt)
message("wrote ", path_txt)
if (length(bad)) stop("past workers differ from the checkout's code: ", paste(bad, collapse = "; "), call. = FALSE)
