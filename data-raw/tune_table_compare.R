# data-raw/tune_table_compare.R
# ---------------------------------------------------------------------------
# Do two tuning tables hold the same scores? #280's check that a DEV run reproduces a published table, and that a run
# from another start changes nothing but the departures and the picks. Joined on `rule`, the two must hold the same
# rules; each numeric column COLS names must agree within TOL (the tables round them to 6 decimals, scripts/0320), each
# logical column exactly, and PICKS names the pick columns that must name the same rule in both. The log line names
# every column it compared, so a reader sees what "the same" covered.
#
# INPUT:  A and B, two <key>_tune.csv; COLS (default dev_heldout,ddev_best,se_diff,in_region,converged); PICKS (default
#         recommended; blank for none); TOL (default 1e-6)
# OUTPUT: scripts/logs/habitat/<yyyymmdd>_tune_table_compare-<LABEL>.txt (a second run of the day numbered); stops,
#         after writing the log, when the tables differ
# RUN:    A=<table> B=<table> LABEL=<label> Rscript data-raw/tune_table_compare.R   (from the repo root)
# ---------------------------------------------------------------------------
suppressMessages({ library(dplyr); library(readr) })
pkgload::load_all(quiet = TRUE)

a_path <- Sys.getenv("A")
b_path <- Sys.getenv("B")
label <- Sys.getenv("LABEL")
if (!nzchar(a_path) || !nzchar(b_path) || !grepl("^[A-Za-z0-9_.-]+$", label)) {
  stop("give A=<table> B=<table> LABEL=<letters, digits, '_', '.', '-'>", call. = FALSE)
}
cols <- strsplit(Sys.getenv("COLS", "dev_heldout,ddev_best,se_diff,in_region,converged"), ",")[[1]]
picks <- strsplit(Sys.getenv("PICKS", "recommended"), ",")[[1]]
tol <- as.numeric(Sys.getenv("TOL", "1e-6"))
path_txt <- .knw_free_path(file.path("scripts/logs/habitat", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"),
                                                                    "_tune_table_compare-", label, ".txt")))
log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }

rd <- function(p) read_csv(p, show_col_types = FALSE, guess_max = 1e6, col_types = cols(rule = "c"))
a <- rd(a_path)
b <- rd(b_path)
say("Tune tables compared (#280): A %s (md5 %s, %d rules), B %s (md5 %s, %d rules).", .knw_path_rel(a_path),
    unname(tools::md5sum(a_path)), nrow(a), .knw_path_rel(b_path), unname(tools::md5sum(b_path)), nrow(b))
say("Columns compared: %s (numeric within %g, logical exactly); picks compared: %s.", paste(cols, collapse = ", "), tol,
    if (length(picks)) paste(picks, collapse = ", ") else "none")
miss <- setdiff(c("rule", cols, picks), intersect(names(a), names(b)))
if (length(miss)) stop("a column is missing from A or B: ", paste(miss, collapse = ", "), call. = FALSE)
problems <- character()
if (anyDuplicated(a$rule) || anyDuplicated(b$rule)) problems <- c(problems, "a rule appears twice in A or B")
only_a <- setdiff(a$rule, b$rule)
only_b <- setdiff(b$rule, a$rule)
if (length(only_a) || length(only_b)) {
  problems <- c(problems, sprintf("rules in A only: %d; in B only: %d (first: %s)", length(only_a), length(only_b),
                                  paste(head(c(only_a, only_b), 3), collapse = ", ")))
}
j <- inner_join(a, b, by = "rule", suffix = c(".a", ".b"))
for (cl in cols) {
  x <- j[[paste0(cl, ".a")]]
  y <- j[[paste0(cl, ".b")]]
  if (is.numeric(x) && is.numeric(y)) {
    d <- abs(x - y)
    n_bad <- sum(xor(is.na(x), is.na(y)) | (!is.na(d) & d > tol))
    say("  %s: largest difference %g over %d rules; %d past %g.", cl, suppressWarnings(max(d, na.rm = TRUE)), nrow(j),
        n_bad, tol)
  } else {
    n_bad <- sum(!((is.na(x) & is.na(y)) | (!is.na(x) & !is.na(y) & x == y)))
    say("  %s: %d of %d rules differ.", cl, n_bad, nrow(j))
  }
  if (n_bad) problems <- c(problems, sprintf("%s differs on %d rules", cl, n_bad))
  if (all(is.na(x)) && all(is.na(y))) problems <- c(problems, sprintf("%s is empty in both tables", cl))
}
for (p in picks) {
  ra <- a$rule[a[[p]] %in% TRUE]
  rb <- b$rule[b[[p]] %in% TRUE]
  say("  %s: A %s; B %s.", p, paste(ra, collapse = ";"), paste(rb, collapse = ";"))
  if (!identical(ra, rb)) problems <- c(problems, sprintf("%s differs", p))
  if (!length(ra) && !length(rb)) problems <- c(problems, sprintf("%s names no rule in either table", p))
}
say("Verdict: %s.", if (length(problems)) paste("DIFFERENT:", paste(problems, collapse = "; ")) else "the same")
writeLines(log_lines, path_txt)
message("Wrote ", path_txt)
if (length(problems)) stop("the tables differ (", path_txt, ")", call. = FALSE)
