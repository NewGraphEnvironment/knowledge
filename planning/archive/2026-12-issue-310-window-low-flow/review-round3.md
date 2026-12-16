# Code-check round 3: branch 310-backlog-move-26-low-flow-in-life-stage-w (#227, #310)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff; nothing applies).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (all 14; table rows and evidence blocks skipped), read
  closely for "A guard that fails toward pass" (its "Provenance, and repair" paragraph), "A proxy is not the property",
  "A guard's scope, escape hatches, and remedies" (its "Compression runs both ways" and termination paragraphs),
  "Written data outlives the fix" and "One fact derived twice". The 13 stand-alone, 6 Security and 5 Spreadsheet
  headings were not read (none names a tool or shape in the diff).
- `code-check-r.md`, by heading: "A URL handed to a reader goes through R's 60 s connection timeout", "A `data-raw/`
  script must load the source tree, not the installed package", "`nzchar(NA)` is TRUE…", "`paste()` with a
  zero-length argument returns length ONE…", "`sort()` and `order()` collate by `LC_COLLATE`…", "`match()` treats NA as
  a matchable VALUE…", "`unlist()` prefixes a `split()` group's name…", "Postgres row order is never fixed unless the
  query fixes it…", "`system2(stdout = TRUE)` warns on a non-zero exit…"; 127 of 136 not read.
- `code-check-spatial.md`, by heading: "A point on a polygon edge can test outside on arm64 and inside on amd64", "A
  relation between FWA watershed codes is not a place"; 99 of 101 not read.
- `code-check-shell.md`: no heading read in full (the only shell is two `git` calls through `system2()`, covered by
  the R rule); 77 not read.

## The mechanism behind rounds 1 and 2

Every earlier finding is one shape: **a short token is written as standing for a set or an object, checked on its
form or on the case in front of the author, and then carried unchanged while its referent moves.** The commit named
in the write-up stood for "the run" after the run moved (1); "the incubation windows" stood for the seven that cross
1 January (2); "+17 %" stood for every basin size (3); the commit stood for the database too (4); a 40-hex shape stood
for "a commit" (5); a lake flag stood for the gauge's lake status where it was the refused segment's (7). The places
the mechanism reaches, each checked against the current tree:

| token | stands for | holds? |
|---|---|---|
| `knowledge_commit` (run record, log, write-up header) | the script, `R/`, the timing table at the run | yes for cd140b5 (`git diff cd140b5 HEAD -- data-raw R data/life_history_timing.csv DESCRIPTION NAMESPACE` empty; cd140b5 is on the branch); **not** for the run records committed before the round-2 fold (finding 5) |
| `wet_commit` (`RemoteSha`) | the installed wet | yes: installed `RemoteType github`, `RemoteSha` 3600344…, version 0.13.1 |
| `wet_sites_sha` | the site boxes | yes: 40 hex, served at a fixed commit |
| `hydat_release` | the HYDAT bytes | accepted |
| `placement_md5` | the database's placement | accepted; built from `st` in radix order over characters and logicals, so locale-free |
| "a second run gave byte-identical tables" (write-up header) | the cd140b5 run | **no** (finding 2) |
| "the log's first / size / last table" (write-up) | a table in the log | first and size yes; **last no** (finding 1) |
| "46 to 84 %" in `modelled_discharge.md` | the median over each box's gauges | **qualifier dropped** (finding 3) |
| `gauge_wsg` in the NOTICE's HYDAT row | the file's Freshwater-Atlas-derived columns | **no** (finding 4) |
| re-pointed shas in `review-round1.md`, `review-round2.md` | commits on the branch | each sha resolves on the branch with the described subject (f1dd8256, 7dd5c5e1, 0cdd8d5, c3294897, 5221d6a, 15bc24dd, 451d6019); see finding 5 for the files at those commits |

## What the run record covers, against what the script reads

| input the script reads | where | in the run record as |
|---|---|---|
| the script, `R/` (through `load_all()`; `knw_timing_read()` and `.knw_read_csv()` read only `path`), `data/life_history_timing.csv` | 45, 77 | `knowledge_commit`, guarded clean (no file under those paths is ignored: `git ls-files --others --ignored --exclude-standard` is empty) |
| `DESCRIPTION`, `NAMESPACE`, `.Rprofile` | 45 | accepted / immaterial |
| wet's site boxes over HTTPS | 87-96 | `wet_sites_sha` |
| the installed wet: `wet_station_select()` (HYDAT `STATIONS` and `STN_REGULATION`), `wet_station_daily(sources = "hydat")` (HYDAT `DLY_FLOWS` only; no provisional, real-time or provincial read), `wet_window_stats()`, `wet_station_snap()` (fwapg) | 104-157 | `wet_version`, `wet_commit` |
| HYDAT | 67-68, 104, 146 | `hydat_release` (accepted) |
| tidyhydat | 67-68 | accepted |
| fwapg: watershed groups; inside the snap `fwa_indexpoint()`, the watershed LUT/poly/upstream-area tables, `fwa_lakes_poly`, `fwa_stream_networks_sp`, `fwa_upstream()` | 112-133 | `placement_md5` over the four columns every output takes from it (accepted) |
| constants | 52-55 | recorded |

No input beyond the accepted ones is uncovered.

## Findings

- **[severity: bug]** research/window_low_flow.md:121 — "A segment below a lake should be read with the lake-outlet
  figures (the log's last table), not the box's." The lake-outlet table is the log's fourth (line 336 of
  `scripts/logs/flow_window/20261216_window_low_flow.txt`); after it come the size table (line 380) and the gauges-per-
  group list (line 506). A reader who follows the pointer lands on the size table, which leaves lake outlets out: the
  opposite population. Name it as the size table is named ("the log's lake-outlet table"). A positional token standing
  for a table, true of no state of the log since the size table was added before the write-up (0cdd8d5 precedes
  1b0ccddd).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/window_low_flow.md:6-7 — The header attaches "a second run gave byte-identical
  tables" to the run it names, knowledge cd140b5. Nothing records a second run at cd140b5: the log's run started
  2026-12-16T15:08:18Z (cd140b5's commit time) and finished 15:08:58Z, and d87a0c1c, which commits its output, was made
  at 15:09:25Z, 27 s later, against a 40 s run; `progress.md`'s round-2 entry names one rerun. The reproductions on
  record (Phase 1, and the unchanged tables at 4fd9ad75, 7dd5c5e1 and 0c7bf26b) were of earlier code, and this run
  changed `data/window_low_flow_gauges.csv` (56 lines: the lake flags), so they do not cover the table now published.
  Rerun once at HEAD and compare the three tables' md5s, or reword to say which run was reproduced. (Same mechanism as
  round 1's finding 1: a property of one run carried to the run that replaced it.)
  - **Rule:** code-check.md "A guard that fails toward pass" (its "Provenance, and repair" paragraph)

- **[severity: fragile]** research/modelled_discharge.md:68-70 — "`window_low_flow.md` (#227) reads every window of the
  timing table at every natural gauge …: in a dry year (one in ten) a window keeps 46 to 84 % of its normal mean, and
  its lowest week 42 to 68 % of the normal lowest week". In `window_low_flow.md:9-12` both ranges are "the median over
  the gauges in each group's box" (the log's first table); the pointer drops that, so the sentence reads as what a
  window keeps at a gauge, which the gauge table does not support (small streams' dry year is 24 to 34 % of normal in
  the 15 June–September windows, size table). Restore the qualifier. (Round 1's finding 3 in another file: a figure for
  one aggregate restated without its population.)
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ("Compression runs both ways")

- **[severity: fragile]** inst/NOTICE.md:55-56 — The HYDAT row says "The group each gauge lies in (`gauge_wsg`) is read
  from the Freshwater Atlas's watershed groups (above)". `data/window_low_flow_gauges.csv` carries three more columns
  derived from the Atlas: `in_group` (from `gauge_wsg`), and `snap_accepted` and `lake`, which `wet_station_snap()`
  computes from `fwa_indexpoint()`, the Atlas's watersheds and upstream areas, `fwa_lakes_poly` and
  `fwa_stream_networks_sp`. The OGL-BC section "(above)" lists its files one by one and does not list this one, so the
  lake-outlet and snap columns carry no attribution. Name the Atlas-derived columns (or the file) there.
  - **Rule:** none

- **[severity: fragile]** data/window_low_flow_run.csv (`knowledge_commit`), research/window_low_flow.md:6 — The
  record's commit is a token that a history rewrite orphans, and nothing checks it resolves. Round 2's fold already did
  so: the run records committed at 4fd9ad75, 7dd5c5e1 and 0c7bf26b name 19eac820, db002cb9 and 1508b89, none of them on
  the branch, and those states will be permanent public history once merged. (The re-pointed `review-round1.md`
  therefore says the log at that time named f1dd8256 while the file at 7dd5c5e1 names db002cb9; its footnote discloses
  the re-pointing.) The final record is sound (cd140b5 is HEAD's parent and `HEAD`'s script, `R/` and timing table
  match it), but any further fold or rebase before the push, such as folding a round-3 fix into an earlier commit,
  orphans cd140b5 too and leaves the record and the write-up header naming a commit GitHub does not hold. Make round 3's
  fixes as new commits only, and before `/gh-pr-push` confirm `git merge-base --is-ancestor $(knowledge_commit) HEAD`.
  - **Rule:** code-check.md "Written data outlives the fix"

Checked and holding (against the CSVs, the log and wet's `research/` on origin/main at 33f396e): the round-2 lake
sentence (182 snapped, 46 lake outlets, 26 unplaced = 208 − 182, 8 lake-outlet gauges among the summary's 70, the 2
NA-flag gauges 08EC014 and 08KD001); BULK chinook spawning 74.09 against 52.27 at 28 other gauges and 66.98 against
56.10; the log's diff at d87a0c1c touches only COTR rows, so no BULK or MORR figure moved; the 15 June–September
windows (24–34 against 62–76; 44–58 against 63–77) and "three-fifths or more of both" for large rivers in all 15;
seven windows cross 1 January; UFRA and COTR hold 1 and 3 small gauges; 11 / 26 / 2 / 2 windows; wet's −17 % / +17 %,
+11 to +33 % by size class, within 7 % by season and +14 to +33 % under 100 km², NSE 0.63 and 0.23, verified dates
2026-12-15 and 2026-11-27. In the script, the lake NA (line 133) sits after `snap_accepted`'s NA→FALSE, so it covers
the stations wet refused and those never sent (no gross area; none reach the summary); the size split drops no
summary gauge (no NA area).

index, diff and changed files read from file
