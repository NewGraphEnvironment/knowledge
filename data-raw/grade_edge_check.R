# data-raw/grade_edge_check.R
# ---------------------------------------------------------------------------
# The readers hold a grade to its curve's edge types (#72). scripts/0330-compare.R and scripts/0325-publish.R gated a
# grade table on the literal `ref_population = "stream_branch"`, and data-raw/vignette_chinook.R on its record's,
# which names the population and not the edge types the reference rate was taken over. Each now calls
# .knw_grade_edge_ok() on the table's first row (0330, 0325) or its record (0325 ONLY=thresholds holds the records
# to each other alone; data-raw/vignette_chinook.R) with the key's curve record. This applies the checker as each
# calls it to the published keys, which must all pass, and to copies whose `ref_edge` is altered while
# `ref_population` keeps its literal, which must each refuse (the old gate passed every one).
# INPUT:  data/tune/<key>_{grades.csv,grades_record.csv,curve.rds} for every key with a grade record
# OUTPUT: scripts/logs/habitat/<date>_grade_edge_check.txt
# RUN:    Rscript data-raw/grade_edge_check.R   (from the repo root; no database)
# ---------------------------------------------------------------------------
suppressMessages(library(readr))
pkgload::load_all(quiet = TRUE)

path_txt <- file.path("scripts/logs/habitat", paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_grade_edge_check.txt"))
log_lines <- character()
say <- function(...) { log_lines <<- c(log_lines, sprintf(...)); message(sprintf(...)) }
old_gate <- function(h) "ref_population" %in% names(h) && identical(h$ref_population, "stream_branch")

rfiles <- list.files("data/tune", "_grades_record\\.csv$", full.names = TRUE)
keys <- sub("_grades_record\\.csv$", "", basename(rfiles))
say("Grade edge-type check (#72): %d keys with a grade record: %s.", length(keys), paste(keys, collapse = ", "))
bad <- character()
for (k in keys) {
  rec <- knw_grade_record_read(file.path("data/tune", paste0(k, "_grades_record.csv")))
  cv <- readRDS(file.path("data/tune", paste0(k, "_curve.rds")))
  g <- file.path("data/tune", paste0(k, "_grades.csv"))
  head1 <- if (file.exists(g)) read_csv(g, n_max = 1, show_col_types = FALSE, col_types = cols(.default = "c")) else NULL
  forms <- list(record = rec)
  if (!is.null(head1)) forms$head <- head1
  for (form in names(forms)) {
    h <- forms[[form]]
    altered <- h
    altered$ref_edge <- paste(c(head(cv$curve$edge_stream, -1L), 1050L), collapse = ";")
    ok <- .knw_grade_edge_ok(h, cv)
    refused <- !.knw_grade_edge_ok(altered, cv)
    say("%s %s: ref_edge %s, curve %s: %s; altered to %s with ref_population %s: %s (the literal gate %s).", k, form,
        h$ref_edge, paste(cv$curve$edge_stream, collapse = ";"), if (ok) "passes" else "REFUSED",
        altered$ref_edge, altered$ref_population, if (refused) "refused" else "PASSES",
        if (old_gate(altered)) "passed it" else "refused it too")
    if (!ok || !refused) bad <- c(bad, paste(k, form))
  }
}
say("Verdict: %s.", if (length(bad)) paste("FAILED for", paste(bad, collapse = ", "))
    else "every published grade passes and every altered copy is refused")
writeLines(log_lines, path_txt)
message("wrote ", path_txt)
if (length(bad)) quit(status = 1)
