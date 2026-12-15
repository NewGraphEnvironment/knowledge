# Review round 4 (#394): enumeration of provenance and claims

## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: by heading, 5 read in full (`system2(stdout = TRUE)` warns on a non-zero exit; Inside a dplyr verb,
  a column named like a local variable wins; `summarise()` and `mutate()` evaluate in order; `match()` treats NA as a
  matchable VALUE; A `data-raw/` script must load the source tree), the rest not read (the diff uses no other tool or
  shape that they name).
- `code-check-shell.md`: by heading, 1 read in full (Git plumbing calls whose default answers a different question),
  the rest not read.
- `code-check-spatial.md`: by heading, none read beyond the index (the diff's spatial use is `sf::st_read()` and
  `st_as_binary()` for a content compare, which the index lines cover; no write).
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, table rows and evidence blocks skipped.

Index, diff and changed files read from file.

## Enumeration

Candidate set by construction: (A) a grep of the diff's R and script files for `rev-parse`, `git_out`, `system2("git"`,
`md5`, `Sys.time`, `Sys.Date`, `current_database`, `knowledge_commit`, `TABLE`, `log_name`, `path_log`, `f_out`, `BASE`,
`base` (plus 0225's `knowledge_commit` in the regenerated `nfc*.gpkg`); (B) `git diff --name-only d18f13c3...HEAD --
scripts/logs` (6 logs); (C) every number, count, log path, file name or commit in the branch's added or changed lines of
the six named documents.

| # | place | claim | source | verdict |
|---|---|---|---|---|
| A1 | fiss_effort_area_check.R `base` default | 770dfe41 is "origin/main when move 38 branched" | `git merge-base --is-ancestor 770dfe41 d18f13c3`; `git diff 770dfe41 d18f13c3` over data, R/fiss_*, 0220/0225/0250, the two data-raw scripts: empty | holds |
| A2 | check `log_name` | UTC date, `-baseline` per stage | code | holds |
| A3 | check `path_log` | `.knw_free_path()` never overwrites | code | holds |
| A4 | check header time | UTC | code | holds |
| A5 | check header `rev-parse HEAD` | through `git_out()`, stops on failure | code | holds |
| A6 | check header dirty flag | R, data, the script, untracked all | what it reads: R/ (load_all), data/ tables, git objects at BASE; DESCRIPTION/NAMESPACE outside, unchanged on the branch | holds in effect |
| A7 | check `at_base()` | `git show` status tested | code | holds |
| A8 | check `same_bytes()` | md5 of the file against BASE's bytes | code | holds |
| A9 | check section 3 | BASE's `knw_fiss_visits()` is BASE's reading | evaluated over today's namespace; its only callee `knw_fiss_method()` (R/fiss_method.R) unchanged since BASE | holds |
| A10 | class script `TABLE` -> `f_out`, `log_tag` | default writes the default file; `bcfishobs_<yyyymmdd>.observations` its own; anything else refused | anchored regex, `stop()` | holds |
| A11 | class `log_name` | UTC date | code | holds |
| A12 | class dirty flag | "the code and tracked tables it reads" | reads also the tracked ledger `scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv`, outside the pathspec; only a gate on `sites.rds`, whose md5 the log prints | holds in effect |
| A13 | class header `rev-parse`, time | through `git_out()`, UTC | code | holds |
| A14 | class inputs line | md5 of `fiss_site_species.csv`, `sites.rds` | `md5 data/fiss_site_species.csv` = fd7fe50a, as every class log prints | holds |
| A15 | class `current_database()` | database named in the log | code; `fwapg` is the code's own record | holds |
| A16 | class key diff (non-default TABLE) | added and dropped by `observation_key` | SQL in code; fresh log line 4 | holds |
| A17 | 0250 reconcile `step2_estimates_withheld` | forms' count = kept count | log section 4 "passes" | holds |
| A18 | `data/nfc.gpkg`, `nfc_coverage.gpkg` `knowledge_commit` | the last commit touching 0225 or its inputs | all 665 rows 36bcde7d, the commit of the site tables 0225 read | holds |
| B1 | `20261206_fiss_effort_area-baseline.txt` | knowledge 46f15dd7 | the check script is absent at 46f15dd7 | accepted (findings.md explains) |
| B2 | `20261206_workbook_bcfishobs_class-2.txt` | knowledge 0adb0f64, no dirty mark | 0250's rerun outputs were uncommitted then (committed f5d91b9d); the script then had no dirty flag; its numbers equal the 20261214 log's | accepted (a record of its run) |
| B3 | `20261214_fiss_effort_area.txt` | knowledge e04555bd, clean | `git diff e04555bd HEAD -- data R` empty; script changes since are stamp and log-name only | holds |
| B4 | `20261214_workbook_bcfishobs_class.txt` | knowledge e04555bd, clean | as B3; script changes since are stamp, log name and the fresh-only key diff | holds |
| B5 | `20261214_workbook_bcfishobs_class-bcfishobs_20261208.txt` | knowledge daf1cee2, clean | daf1cee2..HEAD: the log and the stamp widening; output table unchanged since cbd54992 | holds |
| B6 | `habitat/20261207_grayling_workbook.txt` | 0adb0f6 with `fiss_evidence_reconcile.csv` uncommitted | its script's own pathspec; R changes since 0adb0f64 are docs and formatting | holds (record of its run) |
| C1 | CLAUDE.md | fresh load's file `fiss_bcfishobs_class_<yyyymmdd>.csv`, #384 | class script; gh #384 | holds |
| C2 | NEWS | one pass reader: seconds and area summed, length the longest, ambiguous pass none | `.knw_fiss_pass_effort()` | holds |
| C3 | NEWS | 17042:72 reads 327 s, not 1,962 | check log section 2 | holds |
| C4 | NEWS | 144 totals, 24,109 fish | check log section 4 (24,109.42) | holds |
| C5 | NEWS | both tables keep them as `n_estimated` | check log section 4 | holds |
| C6 | NEWS | three Lamprey units counted twice merge | check log section 1 (6 rows into 3, all L) | holds |
| C7 | NEWS | 13 rows stop scoring, 6 leave the area range | check log section 3 | holds |
| C8 | NEWS | `fiss_evidence.csv`, `gr_use_workbook.csv` do not move | check log section 1 | holds |
| C9 | NEWS | fresh load's classes are the snapshot's for every unit | the two tracked tables: 0 of 26,260 units differ | holds |
| C10 | NEWS | 11.6 % | both 20261214 class logs | holds |
| C11 | NEWS | #403 is site 51767:8 | `gh issue view 403` | holds |
| C12 | NEWS | Trout Perch, Peamouth, Lamprey read as codes | `to_code()`; TP, PCC, L in the class log | holds |
| C13 | fdis_export header | dates 2026-12-07, 2026-12-13; issues | findings.md (load on 2026-12-13); logs | holds |
| C14 | fdis_export producers | `20261206_*`, `20261214_*` | `ls scripts/logs/fdis` | holds |
| C15 | fdis_export | 203 electrofishing sites left without by an ambiguous pass | check log section 2 | holds |
| C16 | fdis_export | 34 sites, 144 totals, 24,109 fish | check log section 4 | holds |
| C17 | fdis_export:322 | "the labels left unread are codes the codes table lacks (WSC, PMC, YSU and a few more)" | check log section 4: also "Unidentified Species" (58) and "unidentified species" (1), which are not codes | above source |
| C18 | fdis_export | snapshot 375,959, newest 2026-10-10 | class log | holds |
| C19 | fdis_export table | 12,428/130,259; 10,234/160,868; 2,969/25,735; 629/3,280 | 20261214 class log | holds |
| C20 | fdis_export:333 | estimated fish at units of the first class but one | tracked table: 143 units in_export, 1 not_in_bcfishobs | holds |
| C21 | fdis_export | 9.5 to 15 % (11.6 % here) | class log sensitivity table (2,438 and 3,772 of 25,631) | holds |
| C22 | fdis_export, NOTICE | the 2026-12-08 file, which had replaced the 2026-12-01 one | findings.md Phase 2 (Last-Modified, md5) | holds |
| C23 | fdis_export | 375,963 records, newest 2026-10-10 | fresh log | holds |
| C24 | fdis_export | every unit takes the same class on both | the two tables | holds |
| C25 | fdis_export | 1,799 new, 1,795 gone by key | fresh log line 4 | holds |
| C26 | fdis_export:339-340 | "227 matched records carry a new key, and 48 rows match another record of the same unit" | no log holds either number; the two tracked tables give 196 rows (171 records) with a new key, every one on the same point, and 0 rows matching another record | above source |
| C27 | fdis_export | 957 units: 658 and 299 | both 20261214 class logs | holds |
| C28 | grayling header, Produced by | 2026-12-07, log `20261207_grayling_workbook.txt` | the log exists | holds |
| C29 | grayling | 20 of 25 backpack sites carry an effort, 15 the fished area | grayling log (score 20 of 25; sites_ef_effort 15) | holds |
| C30 | data-raw/README | TABLE names the output, never the default file | class script | holds |
| C31 | data-raw/README | stops unless every unit, fish and estimated total held | `stopifnot()` | holds |
| C32 | data-raw/README | check stages: two reconcile rows, 327 s, 144 totals kept | check script; check log | holds |
| C33 | inst/NOTICE | `fiss_bcfishobs_class_20261208.csv` holds key, point id, source, from the 2026-12-08 file | table columns; findings.md | holds |

Size: 57 rows (A 18, B 6, C 33); 2 above their source.

## Findings

- **[severity: fragile]** research/fdis_export.md:339-340 — "227 matched records carry a new key, and 48 rows match
  another record of the same unit" has no producer: neither number is in any committed log (the fresh log has only the
  1,799/1,795 key diff), and `planning/active/findings.md:129-130`, the only other place they appear, cites the two
  20261214 class logs, which do not hold them. The committed tables give other numbers. Joining
  `data/fiss_bcfishobs_class.csv` to `data/fiss_bcfishobs_class_20261208.csv` on site_key × species_code ×
  observation_key, 196 rows on each side are unmatched, 171 distinct records. All 196 pair on the same
  `fish_observation_point_id`, and no unit's set of matched points differs (0 of 26,260), so 0 rows match another
  record. The sentence is public research about a published table, and a reader re-deriving it from the tables gets
  171 or 196 and 0. Remedy: either log the comparison (the class script could print it for a non-snapshot TABLE beside
  the key diff, reading the default table's CSV) and quote the log, or drop the parenthesis. "move no unit's class" is
  already backed by the tables.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (a justification never measured, or measured
    and recorded nowhere); writing.md, "State each claim by the code's definition".
- **[severity: fragile]** research/fdis_export.md:322 — "the labels left unread are codes the codes table lacks (WSC,
  PMC, YSU and a few more)" is a claim about the whole set that fails for one of its members. The check log's list of
  every unread label (`20261214_fiss_effort_area.txt`, section 4) includes "Unidentified Species" (58 rows) and
  "unidentified species" (1), which are not codes. They are the second-largest unread label, and the class table
  counts 46 + 1 unmatchable units under them. Remedy: "mostly codes the codes table lacks (WSC, PMC, YSU and a few
  more), and Unidentified Species".
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (a restatement naming its population by a
    universal quantifier).

No code defect found: every provenance write in (A) holds, and every log in (B) holds or is one of the accepted cases.
