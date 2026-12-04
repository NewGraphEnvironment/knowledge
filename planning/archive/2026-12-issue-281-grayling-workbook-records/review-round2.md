# Code-check round 2: branch 281-grayling-read-the-fiss-workbook-records (base origin/main 15a08d58, HEAD 3940f97b)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, read by heading (8): "A `data-raw/` script must load the source tree, not the installed package"; "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "Inside a dplyr verb, a column named like a local variable wins"; "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it"; "`summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column"; "A database driver's value is not a base R type — and it fails twice"; "`source()`ing a config into the render environment leaks it into the next render"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other". The other 128 headings were not read beyond their index lines (no tool or shape of theirs in this diff).
- code-check-shell.md: no heading read in full; the diff's only shell use is `git status` through `system2()`, whose quoting trap is in the R heading above. All headings unread beyond the index.
- code-check-spatial.md: no heading read in full; the index lines of "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is not edge type 1000 alone" and "A relation between FWA watershed codes is not a place" were checked against the own-line query and the barrier test. The rest unread.
- code-check.md: the prose of all 14 H3s under `## Mechanisms`, table rows skipped; "Rules that stand alone", Security and Spreadsheets unread beyond the index.

## Tokens: what each is computed from, against what the guarded code reads

| token | computed from | guarded code reads | inputs it does not cover |
|---|---|---|---|
| evidence md5 (`md5_here` vs `data/thresholds.csv$evidence_md5`, grayling_workbook_use.R:57-62) | md5 of `visits_link.csv`, `visits_species.csv`, `walks.csv` in `data/fdis/derived` | `vl`, `vs`, and `.tune_base()`/`.tune_population()` on them (`walks.csv` hashed, never read) | none of what it guards |
| build run (`knw_build_record()$run_uid` vs `thresholds.csv$link_run_uid`, :149-153) | `<SCHEMA>` log rows of the run | `<SCHEMA>` segments (`knw_link_place`), `<SCHEMA>.barriers` (`knw_link_barrier_dnstr`) | the `whse_basemapping` tables and `fwa_downstream()` (accepted, as in 0310/0320) |
| flow load (`knw_discharge_load()` vs the ledger's `wet_loaded_build`, :154-158) | the comment on `discharge.fwa_v1_segment_monthly` | `knw_link_flow()` | the reference side comes from `knw_run_ledger("data/tune")`: `data/tune/*_summary.csv` and the ledger in `scripts/logs/habitat/` they name, neither in the commit stamp nor cross-checked with `thresholds.csv` (both move only by promotion; not a finding) |
| commit stamp (`dirty`, :70-73) | `git status` on the script, `grayling_classes.R`, `R/`, `thresholds.csv`, `fiss_evidence.csv`, its reconcile, `gr_use.csv`, `data/*/fiss_step2_fishcoll_*.csv` | everything the script reads from the repo | **a deleted tracked Step 2 CSV** (Finding 1); Step 2 CSVs at other depths or ignored, which `list.files(recursive = TRUE)` at :79 reads; `data/tune/` summaries and the ledger (row above) |
| `fiss_evidence.csv` md5 (logged, 8 chars, :76) | the file | `ev` | logged only, not a guard; matches the committed file (7314fb64) |

## Findings

- **[severity: fragile]** data-raw/grayling_workbook_use.R:70-72 — the round-1 fix's pathspec `data/*/fiss_step2_fishcoll_*.csv` is passed through `system2()` unquoted, so the shell expands it to the Step 2 files present on disk before git sees it, and git never applies its own pathspec. A modified or new file is still caught, but a tracked Step 2 CSV deleted from the tree drops out of the expansion and the stamp reads clean. Measured in a scratch worktree at HEAD with `data/pine/fiss_step2_fishcoll_pine.csv` removed: the script's exact call returned `character(0)`; the same call with the pattern passed through `shQuote()` returned ` D data/pine/fiss_step2_fishcoll_pine.csv`. The script would then run on four groups' Step 2 forms (`list.files()` at :79 no longer finds PINE's), so PINE's electrofishing effort, `scores` and `ef_effort` change, and the log is stamped as the clean commit. Quote the pattern (`shQuote()`) so git's pathspec, which also sees deletions, does the matching.
  - **Rule:** code-check-r.md "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"

- **[severity: fragile]** NEWS.md:3 and research/grayling_habitat.md:236 — "300 of the 315 sites in grayling's range lie in double-line rivers" gives 315 as the sites in grayling's range. 315 is the funnel's count after "on a link segment" (log lines 58-59). All 386 placed sites are in grayling's range: the by-group block puts them in UPCE, LPCE, PINE, LHAF, UHAF and MURR (308 + 36 + 23 + 9 + 9 + 1 = 386), and all six groups are in range (each holds a population site). The 71 sites left out for having no link segment lie mostly on edge types 1350 and 1450 (45 + 19), river-polygon lines, so the share in double-line rivers is understated as well as mislabelled. Say "300 of the 315 on a link segment (all in grayling's range)" or count every placed site.
  - **Rule:** none

Checked and holding:
- Round-1 fix 1: both callers stamp `grayling_classes.R`; `gr_use.csv` and the Step 2 files are in the workbook script's stamp; a modified Step 2 file is caught (measured).
- Fix 2: the log's line 1 reads `knowledge d6af68f` with no uncommitted changes; 3940f97b changed only that line, so the script that wrote it is HEAD's.
- Fix 3: `focal` and `staged` exclude only presence species; `knw_size_class()` still refuses a group with measured fish and no breaks. `!x %in% y` parses as `!(x %in% y)`. The `min_len_s3` comment holds: `knw_size_class()` classes exactly the fish with a length above 0 or stops.
- Fixes 4-6: the prose names `RS` and `TN` as codes, says 4 of 5 with the fished area, and calls the 1,544 measured.
- Every other number in the NEWS bullet and the new research section against the log and `data/gr_use_workbook.csv`: 388 sites, 1,100 fish, 23 reports (also re-read from `data/fiss_evidence.csv`: 388 GR rows, 388 sites, `n_caught` 1,100, none NA, all `unmeasured`); UPCE 308; boat 236; 5 scoring sites, 4 with an area; the funnel table; 71 unsegmented = 7 + 45 + 19; 300 river-polygon sites = the MAD block's sum; 245 = 90 + 155; 51 = 30 + 2 + 19; eight under 3.49 %; one under 0.021 m³/s; one site at an FDIS visit in `gr_use.csv`'s population; reconcile buckets sum to the same 175,414 before and after.
- `data/fiss_evidence.csv`'s other readers (0240's comments, 0293's `species_group == "char"` filter, 0310 through `knw_fiss_visits()`) take a `GR` group without change.
- No placement join duplicates a site (funnel row 2 is 388 − 2 unplaced); the own-line `ORDER BY` ends on `linear_feature_id`; no dplyr verb reads a local name a column shadows; the sourced helper's names collide with nothing in either caller.
- No host, private repository or credential path in the diff; the log's flow line names the public manifest, as other committed logs do.

index, diff and changed files read from file
