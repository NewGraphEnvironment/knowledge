# knowledge#405: workbook outputs after move 38 (seen fish, reproducible GeoPackages)

## Outcome

Fish a Fish Data Submission workbook records as seen and not caught are no longer counted as caught (#403), and
`0220`'s group GeoPackages now reproduce byte for byte (#402). A form records seen fish three ways: a Step 2 total a
comment says was seen, rows and Step 3 fish recorded by an observation method, and fish a comment names beyond its row.
The comments are read row by row into the tracked list `data/fiss_seen_rows.csv` (found by
`data-raw/fiss_seen_candidates.R`, read by hand, four readings settled by the owner mid-build), never by a rule on
their words; observation rows and fish are read by their method. `knw_fiss_nfc()` takes the list as `seen`, a site
whose only fish were seen becomes no-fish with `fish_seen` TRUE, and `0250` keeps seen fish out of the evidence and as
`n_seen` in the site × species and class tables. `0220` took `0225`'s stamp: it refuses uncommitted changes to the code
and tracked files it reads and pins each GeoPackage's date to the last commit touching them. What was learned: the
issue's premise that 51767:8's seen rainbow trout were in the evidence the tuning reads was wrong (RB is not an
evidence species; only its units and its site's `nfc` moved); the plan's word list missed "scare", "missed" and
"sited", which carried real seen fish, so a word search needs a probe for other wordings before its list is settled;
and the branch review's rounds 3 and 4 found one rule written out by hand in two places with nothing holding the copies
equal (the seen and caught tests, the stamp's scope against `load_all()`, sort collation, the report filter, blank
handling), and prose restating the list's scope in several files.

## Measurement

- Baseline (`fd3ece4f` code, rerun on the same workbooks): every CSV byte for byte (bar `clip_polygon_source`, the same on
  both sides), `nfc.gpkg` and `nfc_coverage.gpkg` byte for byte, the five group GeoPackages by content.
- The seen list: the word search finds 104 Step 2 form rows at 64 sites; 6 are observation-method rows, read by their
  method; the list holds the other 98 (17 with fish of the total seen, 29 with fish beyond, 52 counting none).
- `data/fiss_evidence.csv` 1,736 → 1,715 rows (the 21 observation rows; BT 16, DV 2, GR 2, none scored by the
  tuning); `knw_fiss_visits()` 1,553 → 1,533 rows, the scoring set stays at 274. 58778:3's grayling 2 → 1 caught;
  grayling records 388 → 386 sites, 1,100 → 897 fish.
- `data/nfc.gpkg` 660 → 678 sites, none lost; the 18 new are 12 "seen" and 6 "submitted", and `fish_seen` is TRUE at
  20 sites, 8 of them "submitted" (so readers filter on `fish_seen`, not `nfc_source`).
- `step2_seen_withheld`: 743 fish in totals and 69 beyond, 82 rows all seen and 2 partly; 333 Step 3 fish by an
  observation method. Units 26,700 → 26,709. The unmatched share of the bcfishobs class table 11.6 %.
- #402: `0220` (five groups) and `0225` rerun twice after the last commit to their stamp paths gave every GeoPackage the
  same md5, with `git status` clean; the dirty check refused an edited `R/` file and an untracked seen list.
- Timings: `0220` over five groups 66 s, `0250` about 11 s, each class table about 1 min, `devtools::test()`
  about 4 min (3,150 pass), each review round 6 to 8 min.
- Review: four rounds; round 1 six findings (five fixed, one accepted: 42639:283's blank observation unit); round 2
  clean; round 3 two prose findings; round 4 three, one inside round 3's fix, so the loop ended on an enumeration of
  the 105 added lines naming the list, the search, `nfc_source` or `fish_seen` (`review-verdict.md`).

Written up in `research/fdis_export.md` (fish seen and not caught; the class table) and
`research/grayling_habitat.md` (the workbook records without seen fish).

## Evidence

`scripts/logs/fdis/20261215_*` and `scripts/logs/habitat/20261215_grayling_workbook*`

Closed by: the pull request for branch 405-backlog-move-43-workbook-outputs-after-m
