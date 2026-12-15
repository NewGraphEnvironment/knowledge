# Findings — Backlog move 43: workbook outputs after move 38: site GeoPackages that reproduce, fish seen and not caught (#405)

## Issue context

**If we do it:** a rerun of `0220` on unchanged workbooks leaves the five site GeoPackages byte-identical, and fish that
were only seen stop counting as fish caught. **If we never do:** every rerun rewrites all five GeoPackages, so each diff
has to be checked by content, and rows like site 51767:8's, 7 rainbow trout "not captured or measured", stay counted as
caught, in the evidence the tuning reads among other tables.

A backlog move: `planning/backlog.md` orders it (move 43), after move 38, which reruns the same chain over the same files.
Start it with `/planning-init <this issue>`, one phase per batch, one pull request. When the plan finds that a batch, or
one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue
naming move 43, and places it nowhere in the backlog file.

## Batch 62: workbook outputs after move 38

Why here: a rerun of move 38's chain after move 38's own: `0220`, a commit, `0225`, a commit, `0250`, the class script
on a database with bcfishobs and the grayling script on the published build's database. #402 pins `OGR_CURRENT_DATE`
around `0220`'s writes, as `0225` does. Seen fish reach the catch three ways: a Step 2 total whose comment says some
were only seen (19 rows at 10 sites in three groups say fish were observed and not caught, five of them "No Fish Caught"
rows, and more are worded otherwise), Step 3 fish recorded by an observation method, and rows whose method is an
observation (21 in `data/fiss_evidence.csv`). So the evidence moves, and move 8's evidence rebuild carries it. `research/fdis_export.md` also gains lines from move 38,
the gradient track's #322 and the single #277, so this move runs after move 38 and one after the other with #322 and #277.

Touches: `scripts/0220-fiss-xls-parse-nfc.R`, `scripts/0250-fiss-evidence.R`, `R/fiss_nfc.R`, `man/knw_fiss_nfc.Rd`,
`tests/testthat/test-fiss_nfc.R`, `data/fiss_site_species.csv`, `data/fiss_evidence.csv`,
`data/fiss_evidence_reconcile.csv`, `data/fiss_stage_vs_class.csv`, `data/fiss_bcfishobs_class.csv`, `data/nfc.gpkg`,
`data/nfc_coverage.gpkg`, `data/gr_use_workbook.csv`, `research/grayling_habitat.md`, `research/fdis_export.md`, and
each group's site GeoPackage and workbook site tables.

Decided at the gate: (to be set at this move's plan gate) whether a seen fish is a presence (`n_caught` blank) or leaves
the catch tables; whether observation methods and Step 3 seen fish are in scope; how such rows are found and whether a
total holds the seen fish; whether a site where fish were only seen enters `data/nfc.gpkg`; which date `0220` pins.

| issue | title |
|---|---|
| #402 | 0220: pin OGR_CURRENT_DATE so reruns leave the site GeoPackages byte-identical |
| #403 | 0250: workbook site 51767:8 counts 7 fish observed, not captured, as caught |




## Members (read 2026-12-15)

- #402: `0220` writes each group's GeoPackage with `st_write(delete_dsn = TRUE)` at `scripts/0220-fiss-xls-parse-nfc.R:362`
  and no `OGR_CURRENT_DATE`; `0225` pins it to its stamp commit's date (`scripts/0225-fiss-nfc-rollup.R:59-70,172-173`).
- #403: site 51767:8, one Step 2 electrofishing row, 7 RB, "Observed 7 rainbow trout ... Not captured or measured";
  `0250` counts it in `n_caught` (`0250:282-292`), `knw_fiss_nfc()` in `total_fish` (`R/fiss_nfc.R:88`).

## Exploration (2026-12-15, on origin/main fd3ece4f)

- Methods over the five groups' forms (`knw_fiss_method()`): Step 2 holds 29 swimming/snorkeling, 33 visual
  observation above water, 16 `VO`; Step 3 holds 316, 9 and 8. `SN` is 1,733 Step 2 rows and 9,651 Step 3 fish;
  seining is also written out (331 rows), so whether `SN` is a seine or a snorkel is unread (`research/fdis_export.md`
  names neither code).
- A word search (`observ|seen|sighted|spotted|not captur|not caught|could not|escaped|unable to catch|visual`) over
  every Step 2 comment matches 69 rows at 51 sites in all five groups. They fall into kinds: a whole total seen
  (51767:8, 54161:14, 58778:3 RB and unidentified, 56979:3 and :4, 52804:166); a total partly seen (58778:3 GR, "1 fish
  observed, 1 caught" under 2; 54161:120); seen fish beside a total that excludes them (49110:3, "only measured one
  (other three were visual observation)" under 1; 52789:1, "Observed 2 more RB" under 3); a comment naming other
  species seen (52772:38's rows); no-fish rows naming fish seen (52772:39, :44, :90, 17119:8, 42618:5's dead RB); and
  false hits ("Only targeted BT, RB, GR; other species were not captured", "no fish caught/observed"). A rule on the
  words cannot tell these apart.
- `knw_fiss_visits()` (`R/fiss_visits.R:52-95`) carries `n_caught` per row; `0310:423-447` writes every row as
  `workbook_species.csv`, so a kept row is a species recorded at the site for the tuning's workbook population.
- Move 38's archive README records the chain's timings on this machine: `0220` five groups about 1 min, `0250` 11 s.

## Plan review (2026-12-15), corrections to the exploration above

- The word search above, run case-insensitive over every group, matches 74 rows (72 distinct) at 51 sites; the 69 was a
  distinct count over another key. Over the groups `0250` reads, Step 2 observation methods are 29, 25 and 15, and `SN`
  1,731.
- `SN` is a seine net by the review's read of reports 19729, 48991 and 17043 (net type "sinking"/"floating", net length
  15-75 m, set "bottom"; 1,590 of the 1,733 `SN` rows). A probe here of 19729's converted workbook found no cell equal
  to "SN", so Phase 1 confirms it before #403 is built.
- 52772:38's "CCG observed" comments name Slimy Sculpin (`CCG` in `data/fdis_species_codes.csv`), the row's own
  species, not another one (checked).
- 52772:39, :44 and :90 are `nfc_conflict` sites that caught fish (`any_caught` TRUE), not no-fish sites; of the sites
  the first draft named, only 17119:8 and 42618:5 are in `data/nfc.gpkg` (checked in `fiss_sites_upce_all.csv`).
- 51767:8 holds two units: the electrofishing row (7 seen) and 7 Step 3 fish under "visual observation above water",
  very likely the same fish. 49110:3's "other three were visual observation" are its WSU `VO` row of 3.
- Under 2(a), all 21 observation-method rows leave `data/fiss_evidence.csv`, among them 11 classed adult and subadult
  BT rows from report 48876 and GR units 48876:41 and :45; up to 30 sites record only observation methods in Step 2
  (25 with effort). These are the review's counts, not re-run here.

## Resume, 2026-12-15 (m4)

- `origin/main` still at fd3ece4f: no plan file moved since the park. Owner answered 1a, 2a, 3a, 4a in the issue body.
- `members_check.sh --batch 62`: `FREE #402`, `FREE #403`.
- `SN` confirmed a seine net: report 19729's converted workbook `19729_9__…xlsx`, Step 2 sheet, 73 `SN` rows; row 646
  (reference 113, site 70) reads net type "sinking", net length 60, set "bottom". (The park's probe looked for a cell
  equal to "SN" in another column.)
- Inputs: the five `fiss_xls` symlinked from the main checkout (exclude line present, line 7); `sites.rds`, `fish.rds`
  and the three derived CSVs copied, md5s 39f751b1, 8cf27351, c746c582, 6a2e28f1, 2e0f0f41. `PGSERVICE=fresh_local`:
  `bcfishobs.observations` 375,959, `bcfishobs_20261208.observations` 375,963, `fresh_default_minimal` run
  `20261102_203300-60ab009d`.
- #402: `0220` run twice on PINE after its stamp commit (eca35aef, stamp date 2026-12-15T13:41:08.000Z) wrote the same
  GeoPackage both times (md5 9e5154d5); the dirty check refused an edited `R/fiss_method.R` and an untracked
  `data/fiss_seen_rows.csv`.
- Baseline (log `scripts/logs/fdis/20261215_fiss_seen-baseline.txt`): `0220` (five groups, 66 s), `0225` and `0250` on
  the code at fd3ece4f reproduce every tracked CSV byte for byte (the reconcile's `clip_polygon_source` reads `fwapg`
  on both sides), `data/nfc.gpkg` and `data/nfc_coverage.gpkg` byte for byte, and the five group GeoPackages by
  content. `0225` refuses the rerun's GeoPackages as uncommitted changes, so they were set aside, `0225` ran on the
  committed ones (equal by content), and the rerun's were put back for the check.

## The seen list (2026-12-15)

- The plan's word list missed seen fish: 58468:1 and :3 ("Fish were only sited as it was a scare pass and no fish were
  actually caught", totals 3 and 5) and report 52772's fish-salvage wording ("scared off 3 MW and 1 LSU", "1 CC
  missed"). Found by a probe for other wordings (`scare|flee|missed|lost|unable|too deep|...`); widened to add
  `sited|scare|missed`. Over the owner groups: 108 form rows, 104 distinct, at 64 sites in all five groups; 6 of them
  are observation-method rows (read by method, not listed), so `data/fiss_seen_rows.csv` has 98 lines (the 18417 false
  hits match two identical form rows each, `n_rows` 2). Log: `scripts/logs/fdis/20261215_fiss_seen_candidates.csv`.
- The park's "74 rows (72 distinct)" was over every group, not the owner groups; on the plan's words alone the owner
  groups give 72 rows (68 distinct).
- Observation methods as `knw_fiss_method()` reads them: `swimming/snorkeling`, `visual observation above water`, `VO`;
  owner-group Step 2 rows 29, 25, 15 (69). `dead capture` (54 rows) is fish caught dead, not seen.
- The owner settled four kinds of reading during the phase (plan, "Answered by the owner during Phase 1"). Over the
  owner groups the list gives 48 fish of totals seen on 17 rows and 69 fish beyond their rows (40 MW, 15 CCG, ...);
  the observation-method rows hold 695 fish (one with no total).
- A comment can name several species beyond its row (52772:3, "scared off 3 MW and 1 LSU"), so `n_seen_beyond` and
  `seen_species` take parallel `;` lists. LSU is kept as written though 52772:7's row is a Largescale Sucker (CSU).
- The reader's tests each fail with their rule mutated in a scratch copy (11 mutants: no-match, `n_rows`, observation
  by method, a listed observation row, squish, NA set, a duplicate line, within-total, parallel lists, reading only the
  forms' reports, totals as numbers).
- `knw_fiss_nfc(seen =)`: a seen-only site is `nfc` whatever its effort (`nfc_source` "seen"); "submitted" comes first
  where a no-fish row also names seen fish (17119:8, 42618:5), "seen" before "derived". The `!all_seen` term in
  `caught` matters only for an observation row with no total (the subtraction zeroes the others); its test is that
  case. Six mutants each fail a test. Two edges found while testing the key: `ifelse()` returns a logical on zero rows,
  and `format()` gives a vector common significant digits, so totals are formatted one by one.
- `0250` trial on the unchanged forms (outputs reverted): evidence 1,736 → 1,715 rows (the 21 observation-method
  rows), grayling 388 → 386 sites and 1,100 → 897 fish (48876:45's 200, :41's 2, 58778:3's 1); `seen` bucket 333 Step 3
  fish; `step2_seen_withheld` "743 in totals, 69 beyond" on both sides (84 rows all seen, 2 partly);
  `data/fiss_site_species.csv` 26,709 units, 105 with `n_seen` (820 fish), 88 of them with `n_caught` blank.

## The rerun (2026-12-15, m4; log `scripts/logs/fdis/20261215_fiss_seen.txt`)

- `0220` (five groups, 66 s, stamp 51279d27 at 2026-12-15T14:30:55Z) → `0225` → `0250` → the class script (both
  tables, about 1 min each) → `data-raw/grayling_workbook_use.R`. Every table held to its expected moves; the Step 2
  and Step 3 forms, the parse logs and `data/fiss_fdis_overlap.csv` byte-identical.
- Sites seen-only (`nfc_source` "seen"): COTR 9, LNTH 4, PINE 2, UNTH 2, UPCE 19 over all parsed sites;
  `data/nfc.gpkg` 660 → 678 sites, 18 entering (12 "seen", 6 "submitted": a no-fish row beside fish now read as seen,
  so no longer a conflict), every one with `fish_seen`; 21 sites carry `fish_seen` TRUE.
- `data/fiss_site_species.csv` 26,700 → 26,709 units (9 new, fish seen beyond a row where no unit recorded them),
  `n_caught` moved at 81; the class tables likewise (+9 rows, `n_caught` 86).
- `data/fiss_evidence.csv` 1,736 → 1,715 rows, all 21 gone observation-method rows (BT 16, DV 2, GR 2 at 48876 ...);
  one row moved (58778:3 GR, n_caught 2 → 1).
- `knw_fiss_visits()` on the evidence: 1,553 → 1,533 rows; the 20 that leave are none of them scoring; 58778:3's
  grayling is the one change in `n_caught`; scoring rows 274 → 274.
- 51767:8 never reached the evidence: rainbow trout have no species group there. Its two units in
  `data/fiss_site_species.csv` now read `n_caught` blank and `n_seen` 7 each, and its site is `nfc` "seen". The check
  first asserted it left the evidence, a wrong premise from the issue's wording; corrected.

## Code-check round 1 (2026-12-15)

- Fixed: an observation row recording no fish (52452:4; 29177:47, a "No Fish Caught" or NFC row with total 0) was read
  as seen; now only a row recording a fish is (82 Step 2 rows all seen, not 84; `fish_seen` at 20 sites in
  `data/nfc.gpkg`, not 21). `0220`'s stamp and dirty check cover all of `R/` (an untracked `R/` file changed its output
  unseen). The roll-up's `sort()` is radix, so `species_list`, `species_caught` and `methods_used` no longer depend on
  the collation (39 UPCE `species_list` cells reorder). `0250` refuses a list line of a report no group parsed; a
  blank `n_seen_in_total` refuses.
- Accepted: 42639:283's "Unidentified Species" row recorded by visual observation with no total keeps a unit with
  `n_caught` and `n_seen` blank; its method marks it seen (research text says so).
- Rerun on the fixed code: the class tables and `data/gr_use_workbook.csv` unchanged; evidence unchanged.

## Code-check rounds 2 and 3 (2026-12-15)

- Round 2 clean. Round 3 named round 1's mechanism (one rule written out by hand in two places with nothing holding
  them equal), checked every such pair in the diff against the tables (none disagrees), and found two prose claims the
  tables do not support: a seen-only site reads `nfc_source` "seen" only where no no-fish entry was also made (8 of the
  20 `fish_seen` sites in `data/nfc.gpkg` read "submitted"), and the list is 98 of the 104 rows the search finds, 52
  of them reading no fish seen. Reworded everywhere the claims were copied (NEWS, research, CLAUDE.md,
  scripts/README.md, the roxygen and the 0220 and 0225 headers).

## Code-check round 4 and the enumeration (2026-12-15)

- Round 4 found three claims short of their source, one inside round 3's fix: "(52 of them name no fish seen)" (10 of
  the 52 comments do name fish, counted on another row or with no number); cut, not reworded a third time.
  `scripts/README.md` still called the list every row the search finds (fixed: bar the observation rows), and
  `CLAUDE.md` said all three routes are read from the list (fixed: observation rows and fish are read by their method).
- Enumeration that ends the loop: every line the branch adds outside `data/`, `scripts/logs/`, `planning/` and `man/`
  that names the seen list, the word search, `nfc_source` or `fish_seen` (105 lines, by
  `git diff fd3ece4f | grep '^+' | grep -iE 'fiss_seen_rows|seen list|the list|nfc_source|fish_seen|word search|"seen"|seen-only|only fish were seen|only seen'`).
  Each prose and comment line was read against the code (`knw_fiss_nfc()`'s `case_when` puts "submitted" first;
  `.knw_fiss_seen()` refuses a list line on an observation row; the list is 98 of the 104 candidates); each code and
  test line is held by its test. None states more than its source.
