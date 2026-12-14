# Code check, round 3 (branch 394-backlog-move-38-workbook-catch-and-effor)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check.md: every H3 under `## Mechanisms` read in prose (14), table rows and evidence blocks skipped. Rules that
  stand alone, Security, Spreadsheets: none read in full.
- code-check-r.md, read by heading (6): "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
  `tryCatch(error =)` around it never fires"; "`paste()` with a zero-length argument returns length ONE, not zero";
  "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "`tempfile()` lives in the session
  tempdir, so a path printed in an error names a file R is about to delete"; "A `data-raw/` script must load the source
  tree, not the installed package"; "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no`
  are". About 125 not read.
- code-check-shell.md, read by heading (1): "Git plumbing calls whose default answers a different question". About 105
  not read.
- code-check-spatial.md, read by heading (1): "`sf::st_as_binary()` returns a LIST of raw vectors, so `is.raw()` on it
  is FALSE" (the check script's `gpkg_tab()`). About 120 not read.

Probes (read-only in the repository; one R probe in the session scratchpad, outside any git repo): every branch log's
stamp against `git cat-file`/`git diff` of the stamped commit; the input md5s the logs print against each commit's
blob; `data/nfc.gpkg` and `data/nfc_coverage.gpkg` `knowledge_commit` and `polygon_source` against
`git --glob-pathspecs log -1` over 0225's inputs; the two class tables compared unit by unit; every number in NEWS,
research/fdis_export.md, research/grayling_habitat.md and data-raw/README.md against the log that prints it.

## Mechanism

Every stamp in this branch's logs is `git rev-parse HEAD` beside a hand-listed pathspec, standing in for "the code and
inputs this run read". HEAD names what is committed, not what the process loaded or opened, and the pathspec decides
which differences between the two the stamp admits. Round 1's (b) was the pathspec being empty (a dirty tree stamped
clean); round 2's was its untracked axis (`--untracked-files=no`). Both are one shape: the set a stamp covers is
enumerated by hand, per script, instead of being derived from what the run read, so each fix widens one axis and
leaves the next one open (the script itself untracked, the data inputs, git failing, the clock the file is named by).
The four scripts that stamp hand-roll it four ways: 0225 refuses a dirty tree and stamps the last commit over its
inputs; the grayling script covers code and inputs and reports what is dirty; the class and check scripts cover code
only, and of those the check script stops when git fails while the class script reads a failure as clean.

## Enumeration

Code that writes provenance:

| place | claims | verdict |
|---|---|---|
| fiss_effort_area_check.R:101-111 header (HEAD, dirty over `R` and itself, via `git_out`, taken at start) | the code that ran | matches (20261214 log: e04555bd, R unchanged since; the tables it reads were committed at e04555bd, md5s equal HEAD's) |
| fiss_effort_area_check.R:45 log name from `Sys.Date()` | the run's date | local date, not UTC: the baseline run at 2026-12-07 05:05 UTC is named 20261206 (finding 4) |
| workbook_bcfishobs_class.R:96-100 dirty flag and `rev-parse` | the code that ran | matches for both 20261214 logs; reads clean when git fails, and the header line vanishes (finding 2) |
| workbook_bcfishobs_class.R inputs line (md5 of fiss_site_species.csv, sites.rds) | the inputs read | fd7fe50a = the committed file at f5d91b9d and HEAD (the -2 run read it before its commit; the md5 says so) |
| workbook_bcfishobs_class.R `current_database()`, table, count, newest date | the table read | matches (`fwapg`, the code's own record) |
| workbook_bcfishobs_class.R output named from TABLE | which load | matches; the date in `bcfishobs_20261208` is the operator's name for the load, its file recorded in findings.md (Last-Modified, md5) |
| workbook_bcfishobs_class.R log name from `Sys.Date()` | the run's date | local date (finding 4); the 20261214 runs fell on the same UTC day |
| grayling_workbook_use.R head_sha + dirty (code and inputs) | the code and inputs | matches: 20261207 log says "0adb0f6 with uncommitted changes to M data/fiss_evidence_reconcile.csv"; that file was committed unchanged at f5d91b9d (5f040606), and 0250 was not rerun after |
| 0225 `knowledge_commit` in nfc.gpkg, nfc_coverage.gpkg | last commit over 0225 and its inputs | matches: 36bcde7d in both, the last commit touching `data/*/fiss_sites_*` etc. |
| 0225 `polygon_source` | the database | `fwapg` (current_database), matches |
| 0220 `clip_polygon_source` | the clip's database | `fwapg`, matches |
| 0220 `enumerate_db_source` actual | the enumeration's source | carried from the stored enumeration, not this run; unchanged word from BASE |

Tracked logs:

| log | stamp | verdict |
|---|---|---|
| 20261206_fiss_effort_area-baseline.txt | 46f15dd7 | does not match: the check script is absent from 46f15dd7, added with the log in 854c6483 (finding 1) |
| 20261206_workbook_bcfishobs_class-2.txt | 0adb0f64 | matches: R/ and the script equal 873b1ba5's |
| 20261207_grayling_workbook.txt | 0adb0f6 + dirty list | matches (above) |
| 20261214_fiss_effort_area.txt | e04555bd | matches |
| 20261214_workbook_bcfishobs_class.txt, -bcfishobs_20261208.txt | e04555bd | match; each says "Wrote ... 28896 rows", and the tree is clean, so the rewrite equals the committed CSVs (f5d91b9d, cbd54992); no output md5 in the log to prove it |

Tracked files citing a log, count or commit:

| place | verdict |
|---|---|
| NEWS.md: 327 not 1,962; 144 totals, 24,109 fish; three Lamprey units; 13 rows stop scoring, 6 leave the area range; fiss_evidence.csv and gr_use_workbook.csv unmoved; 11.6 % | all match 20261214_fiss_effort_area.txt and the class logs |
| research/fdis_export.md:14 producer glob `scripts/logs/fdis/20261206_*` for `fiss_effort_area_check.R` | does not match: the rerun's log is 20261214 (finding 3) |
| research/fdis_export.md: 203 sites, 34 sites, 144 totals, 24,109 fish | match 20261214_fiss_effort_area.txt |
| research/fdis_export.md class table (12,428/130,259 ... 629/3,280), 9.5 to 15 %, 11.6 % | match the -2 log and both 20261214 class logs |
| research/fdis_export.md: every unit the same class on both loads | matches (the two tracked tables: 26,260 units, 0 differ) |
| research/fdis_export.md: 227 records with a new key, 48 rows matching another record | match the tracked tables (227 rows whose `observation_key` differs, 48 whose point id differs) |
| research/fdis_export.md: 1,799 new, 1,795 gone by key | no producer: no log or tracked file prints it (finding 3) |
| research/fdis_export.md: 957 / 658 / 299 | match the 20261214 class logs it cites |
| research/grayling_habitat.md: log 20261207_grayling_workbook.txt; 20 of 25 backpack sites, 15 with area | match that log |
| data-raw/README.md, inst/NOTICE.md, CLAUDE.md | match the code and files |
| planning/active/findings.md:87-89 | names the 20261214 log for 2026-12-07's numbers and says so; matches |

## Findings

- **[severity: fragile]** scripts/logs/fdis/20261206_fiss_effort_area-baseline.txt:1 — the log stamps
  `knowledge 46f15dd7`, but `data-raw/fiss_effort_area_check.R` does not exist at 46f15dd7 (`git cat-file -e` fails);
  it was untracked when the baseline ran and was committed with the log in 854c6483. This is round 2's axis (an
  untracked file the run executes reads as clean) in the one branch log round 1's rerun did not replace, and the
  script then had no dirty flag at all. The log's text matches 854c6483's script and its R/ (before the fixes) is
  46f15dd7's, so nothing it reports is wrong; only the stamp misnames the code. findings.md:89 and the research header
  cite it. A rerun needs 0220 and 0250 on the old code, so a line in findings.md (and the archive README) naming
  854c6483 as the script that wrote it would close it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"; code-check.md "Written data outlives the fix"

- **[severity: fragile]** data-raw/workbook_bcfishobs_class.R:96-100 — the dirty flag reads `length()` of a
  `system2()` whose status is never read, so when git fails (no repository, `git` not on PATH) the flag is FALSE and
  the log claims a clean tree; and `rev-parse` then returns `character(0)`, so `sprintf()` returns `character(0)` and
  the log's whole header line (time, commit) is dropped with no error. Probed outside a repository: status 128,
  `length(d)` 0, `sprintf(...)` `character(0)`. The sibling check script routes both calls through `git_out()`, which
  stops; the class script does not.
  - **Rule:** code-check.md "A guard that fails toward pass"; code-check-r.md "`system2(stdout = TRUE)` warns on a
    non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; code-check.md "A fix lands in
    one of two callers that share a harness"

- **[severity: fragile]** research/fdis_export.md:14 and :339 — the header's producer for `fiss_effort_area_check.R` is
  `scripts/logs/fdis/20261206_*`, written when the rerun's log was 20261206_fiss_effort_area.txt; 6a5c9b13 renamed it
  and e04555bd/6844b657 replaced it with 20261214_fiss_effort_area.txt, so the glob now reaches only the baseline log,
  and the body's 203, 34, 144 and 24,109 have their producer outside it. Separately, "1,799 records are new and 1,795
  gone by key" (:339, from findings.md:126) is printed by no log and derivable from no tracked file: a database
  comparison with no producer.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** data-raw/fiss_effort_area_check.R:45 and data-raw/workbook_bcfishobs_class.R:66 — both name
  their log from `Sys.Date()`, the machine's local date, while the line inside stamps UTC, so a run after 16:00
  Vancouver time is filed under the previous UTC day: the baseline run at 2026-12-07 05:05 UTC is
  `20261206_fiss_effort_area-baseline.txt`, while the grayling script, which names by UTC, filed the same session's log
  as 20261207. A date glob (as research/fdis_export.md:14 uses) then splits one session's logs across two dates.
  `format(Sys.time(), "%Y%m%d", tz = "UTC")`, as the grayling script does, keeps name and stamp on one clock.
  - **Rule:** none (the agent rules' "Stored artifacts stay in UTC: ... logs, filenames")

index, diff and changed files read from file
