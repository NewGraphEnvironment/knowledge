# Code-check round 2: branch 310-backlog-move-26-low-flow-in-life-stage-w (#227, #310)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff; nothing applies).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped); read closely
  for "A guard that fails toward pass" (its "Provenance, and repair" paragraph), "A proxy is not the property" (its
  `RemoteSha` sentence), "A guard's scope, escape hatches, and remedies" and "Written data outlives the fix". The
  stand-alone, Security and Spreadsheet headings were not read (27 + 6 + 5; none names a tool or shape in the diff).
- `code-check-r.md`, by heading: "`system2(stdout = TRUE)` warns on a non-zero exit…", "A URL handed to a reader goes
  through R's 60 s connection timeout", "Postgres row order is never fixed unless the query fixes it…", "`sort()` and
  `order()` collate by `LC_COLLATE`…", "A `data-raw/` script must load the source tree, not the installed package",
  "Rscript reads a script as it runs…", "`identical()` on two reader results tests the reader, not the file", "A
  raw-accept `gh::gh()` result is bytes…"; 128 of 136 headings not read.
- `code-check-spatial.md`, by heading: "A point on a polygon edge can test outside on arm64 and inside on amd64", "A
  relation between FWA watershed codes is not a place"; 99 of 101 not read.
- `code-check-shell.md`, by heading: "A verification command can be shadowed by a shell function or alias"; 76 of 77
  not read (the only shell is two `git` calls through `system2()`).

## What the run record covers, against what the script reads

`data/window_low_flow_run.csv` (computed at `data-raw/window_low_flow.R:283-290`) against every input the script reads:

| input the script reads | where | in the run record as |
|---|---|---|
| the script itself | — | `knowledge_commit` (guarded clean, line 57-62) |
| `R/` through `pkgload::load_all()` (`knw_timing_read()` reads nothing outside `R/`) | 45, 77 | `knowledge_commit` (guarded clean) |
| `DESCRIPTION`, `NAMESPACE`; the repo `.Rprofile` (sources `~/.Rprofile`) | 45 | not covered: accepted (DESCRIPTION/NAMESPACE); `.Rprofile` sets only the store option, immaterial |
| `data/life_history_timing.csv` | 77 | `knowledge_commit` (guarded clean); `windows`, `groups` |
| wet's site boxes over HTTPS | 87-96 | `wet_sites_sha`, refused unless 40 hex (fix holds: a ref is refused, a 40-hex that is not a commit 404s and stops) |
| the installed wet (`_select`, `_daily`, `_window_stats`, `_snap`) | 104-155 | `wet_version`, `wet_commit` (`RemoteSha`; a GitHub install records the commit, a local install has no `RemoteSha` and writes `""`, which says "none recorded" honestly) |
| HYDAT (stations, regulation flag, daily flows, symbols) | 67-69, 104, 143 | `hydat_release` (accepted: release date, not bytes) |
| tidyhydat (default path, `hy_version`) | 67-69 | not covered: accepted |
| fwapg: `fwa_watershed_groups_poly` (gauge_wsg, in_group) and, inside `wet_station_snap()`, `fwa_indexpoint()`, the watershed LUT/poly/upstream-area tables, `fwa_lakes_poly`, `fwa_stream_networks_sp`, `fwa_upstream()` (snap_accepted, lake) | 112-130 | `placement_md5` over station\|gauge_wsg\|snap_accepted\|lake, the four placement columns every output takes from the database (`in_group` derives from `gauge_wsg`); accepted that the database itself is not named |
| `wet_station_daily()`'s `to = Sys.Date()` | 143 | not needed: with `sources = "hydat"` it trims nothing (HYDAT holds no future day) |
| constants (normal years, minimums, `min_frac`) | 52-55 | recorded |

Apart from the accepted items, every input the outputs depend on is covered. The fix for round 1's finding 4 is
sound: the md5 is built from `st` in radix order, from `paste()` of characters and logicals (no locale), and changes
with any moved group, snap or lake flag. The log (line 15) and the run record carry the same md5, and the script at
5221d6a is byte-identical to HEAD's (`git diff 5221d6a HEAD -- data-raw R data/life_history_timing.csv` is empty).

The other round-1 fixes were re-executed: the ice share (seven windows cross 1 January, BULK BT and CH incubation,
MORR BT, CH, CO and SK incubation and MORR ST overwintering; `frac_ice` 0.27 to 0.33 in the log's box table; 0.53 and
0.57 in the in-group table) holds; wet's figures (−17 % March–May, +17 % July–August, +11 to +33 % by size class, the
balance within 7 % by season and +14 to +33 % under 100 km², NSE 0.63 and 0.23) match wet's `research/monthly_error.md`
and `research/station_flow_departure.md` on origin/main; the header's commit, wet version and commit, site-box pin and
HYDAT release match `data/window_low_flow_run.csv` and the log. Every other number re-checked against the log and the
CSVs holds (the 15 June–September windows: 24–34 against 62–76, 44–58 against 63–77; the chinook spawning size table;
the Bulkley case table; 08EE003's 18 normal window-years, which HYDAT confirms: about five days a year from 2000 to
2009 and records from September 2010; the lake-outlet 74/52 and 67/56; the in-group 62/61).

## Findings

- **[severity: security]** planning/active/findings.md:44 — The line names the machine the run's database is on and
  the name of a local connection-service entry used to reach it. This repo is public and `planning/` is committed;
  the repo's public discipline (and the brief: nothing public may carry host names) keeps machine names and local
  connection config out of tracked files. The repo `CLAUDE.md` lets `planning/` name hosts only as "what was removed",
  which this is not. Describe it generically (e.g. "a local fwapg database") and keep the machine detail in memory.
  It landed in commit 15bc24dd, which origin does not yet hold (origin's branch is at the baseline, 451d6019), so a
  later commit alone would leave it in the pushed branch history; the public sweep's `history` mode reads that.
  - **Rule:** none

- **[severity: fragile]** data-raw/window_low_flow.R:128-130, 239-242 — The lake-outlet flag is taken from
  `wet_station_snap()` whether or not the snap was accepted. wet computes `lake` for every picked candidate,
  accepted or not, and tests the lake's share against the snapped segment's upstream area, which for a rejected snap
  differs from the gauge's gross area by more than 10 % (often another stream). wet's own scripts read a snap only
  where `accepted` is TRUE. In the summary 2 of the 70 gauges have a rejected snap: 08KD001 (COTR box) is flagged a
  lake outlet and so moves into the lake table and out of the COTR non-lake and size tables, and 08EC014 (BULK and
  MORR boxes, under 100 km²) is flagged not a lake outlet and stays in the small-stream rows; neither flag means what
  `research/window_low_flow.md:116-117` defines ("a lake … that drains half or more of the gauge's area"). Set `lake`
  to NA where `snap_accepted` is FALSE (and decide where an unknown flag goes in the split), or say in the write-up that
  the flag rests on a rejected snap for those gauges. No figure the write-up quotes is shown to move, but the BULK and
  MORR small-stream rows include 08EC014 on that basis.
  - **Rule:** code-check.md "A proxy is not the property"

index, diff and changed files read from file


_Commit shas re-pointed after the fold this round asked for (15bc24dd is the folded commit, the old 4ee9ffe8)._
