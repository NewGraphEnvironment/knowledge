# data-raw/fiss_seen_candidates.R
# ---------------------------------------------------------------------------
# The Step 2 rows whose comment may say fish were seen and not caught (#403), for a reader to settle one by one into
# data/fiss_seen_rows.csv.
#
# WHY: a rule on the comment's words miscounts (58778:3's grayling row, "1 fish observed, 1 caught" under a total of 2;
# "other species were not captured" and "no fish caught/observed" match any such rule), so the rows are read and the
# readings listed. This script only finds the rows to read: a wide case-insensitive word search over every Step 2
# comment of each report's owner group (0250's: the first group, alphabetically, that parsed it), keyed as the list
# keys a row. Rows whose method is an observation are found by their method, not listed, and are marked here.
#
# INPUT:  data/<wsg>/fiss_step2_fishcoll_<wsg>.csv and fiss_step3_fish_<wsg>.csv (0220), every group.
# OUTPUT: scripts/logs/fdis/<yyyymmdd>_fiss_seen_candidates[-<n>].csv, one row per distinct form row matched, with
#         `n_rows` (identical form rows the key matches) and `observation_method`.
# RUN:    Rscript data-raw/fiss_seen_candidates.R   (repo root, after 0220)
# ---------------------------------------------------------------------------
suppressMessages({
  library(dplyr)
  library(readr)
})
pkgload::load_all(quiet = TRUE)

words <- "observ|seen|sighted|sited|spotted|not captur|not caught|could not|escaped|unable to catch|visual|scare|missed"
wsgs <- sort(basename(dirname(Sys.glob("data/*/fiss_step2_fishcoll_*.csv"))))
rd <- function(f, w) {
  read_csv(f, col_types = cols(.default = "c"), na = character(), show_col_types = FALSE) |> mutate(wsg = w)
}
s2 <- bind_rows(lapply(wsgs, \(w) rd(sprintf("data/%s/fiss_step2_fishcoll_%s.csv", w, w), w)))
s3 <- bind_rows(lapply(wsgs, \(w) rd(sprintf("data/%s/fiss_step3_fish_%s.csv", w, w), w)))
owner <- bind_rows(distinct(s2, report_id, wsg), distinct(s3, report_id, wsg)) |>
  distinct() |>
  arrange(report_id, wsg) |>
  group_by(report_id) |>
  summarise(owner = first(wsg), .groups = "drop")
s2 <- s2 |> inner_join(owner, by = "report_id") |> filter(wsg == owner) |> select(-owner)

# the list's key, as .knw_fiss_seen() reads it
k <- .knw_fiss_seen_key(s2)
hit <- grepl(words, s2$comments, ignore.case = TRUE)
cand <- k[hit, ] |>
  count(across(everything()), name = "n_rows") |>
  mutate(observation_method = .knw_fiss_observation(knw_fiss_method(sampling_method))) |>
  arrange(report_id, site_key, species)
out <- .knw_free_path(file.path("scripts/logs/fdis",
                                paste0(format(Sys.time(), "%Y%m%d", tz = "UTC"), "_fiss_seen_candidates.csv")))
write_csv(cand, out, na = "")
message(sprintf("%d form rows (%d distinct) at %d sites in %d groups match; written to %s", sum(hit), nrow(cand),
                n_distinct(cand$site_key), n_distinct(s2$wsg[hit]), out))
