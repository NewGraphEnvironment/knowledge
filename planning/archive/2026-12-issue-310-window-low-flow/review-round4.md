# Code-check round 4: branch 310-backlog-move-26-low-flow-in-life-stage-w (#227, #310)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff; nothing applies).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (all 14; tables and evidence blocks skipped), read
  closely for "A guard that fails toward pass" (its "Provenance, and repair" paragraph), "A proxy is not the property",
  "A guard's scope, escape hatches, and remedies" ("Compression runs both ways", the termination paragraphs) and
  "Verification that reads its own output". The stand-alone, Security and Spreadsheet headings were not read (the
  changes since d87a0c1c are prose and planning notes only; no code moved).
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read in full this round (no R, shell
  or spatial code changed since d87a0c1c; round 3 read the R and spatial headings the script's patterns name).

Index, `changed` and the checklist files read from file; diff read with git.

## The enumeration, row by row

Row 2 was reproduced: a detached worktree at HEAD (7d4cc815), `HYDAT=` the 2026-10-19 cache copy, wet 0.13.1 at
3600344, the same database. `data/window_low_flow_gauge_years.csv` and `data/window_low_flow_gauges.csv` `cmp`
identical to the committed files (md5 6e1b61d2, 7dff7f09); the log differs only in lines 1, 2 and 513 (start,
commit, finish); `data/window_low_flow_run.csv` differs only in `knowledge_commit`. Worktree removed.

| # | holds? | how checked |
|---|---|---|
| 1 | yes | `git merge-base --is-ancestor cd140b5c HEAD`; `git diff cd140b5c HEAD -- data-raw R data/life_history_timing.csv DESCRIPTION NAMESPACE` empty |
| 2 | yes for the two data tables and the log; see finding 2 for the run record | rerun above |
| 3 | yes | rerun above |
| 4, 5, 6 | yes | log lines 204 (every gauge in the box), 380 (size), 336 (lake outlets) |
| 7 | yes | box table: `mean/mean_p10` 45.68 (MORR SK spawning) to 83.74 (UFRA CH migration); `min7/min7_p10` 41.80 to 68.12 |
| 8 | yes | size table, 15 BULK/MORR windows inside 06-01..09-30: under 100 km² 23.91–33.75, ≥1000 62.21–75.74; 1981–2010 alone 44.22–57.70 against 63.36–77.30 |
| 9 | yes | wet origin/main 33f396e: `monthly_error.md` lines 9, 32, 36; `station_flow_departure.md` lines 85, 88; wet#118 is the donor-departure issue |
| 10 | yes | pointers in `CLAUDE.md`, `research/README.md`, `chinook_window_flow.md`, `flow_requirements.md` read against the write-up and the gauge-years columns (`q_min7`, `q_min`) |
| 11 | yes | `in_group` from `gauge_wsg` (script line 215), `snap_accepted`/`lake` from `wet_station_snap()` (127-133); OGL-BC section exists above (NOTICE line 6) |
| 12 | figures yes; its pointer no (finding 3) | gauges CSV: 70 stations, 8 lake TRUE, 2 NA (08EC014, 08KD001) |
| 13 | yes | every sha in `planning/active/*.md` resolves locally; off-branch: 1508b89, 19eac820, db002cb9, 4ee9ffe8, each cited as an orphan or the folded commit's old name; 33f396e, 5f7b921, 3600344 are wet's |

Places the mechanism reaches that the set leaves out: the NEWS bullet (written after the enumeration; finding 1) and
the NOTICE row's new last sentence (holds: every Atlas-derived column of the gauges table is named, and
`data/window_low_flow_gauge_years.csv` carries none). #448's body otherwise holds: evidence data row 121 is Gottesfeld &
Rabnett's 1 m³/s upper Bulkley migration row, and `data/flow_window/` is ignored (`.gitignore:37`).

NEWS bullet, figure by figure: 208 gauges (log line 14), 189 with approved daily flow (log line 18), the three
window-year statistics (gauge-years columns), the 1981–2010 normal, 46 to 84 % as the box median (row 7), #448 and
move 26 of #310: hold. Its heading follows the repo's `(development version)` pattern.

## Findings

- **[severity: fragile]** NEWS.md:3 — Two scope words its source does not support. "reads every window of
  `data/life_history_timing.csv`": the table holds 42 rows for the four groups and the script reads 41 (BULK coho
  migration has no end; log line 7; the write-up's own method says "every complete window", line 173). "each gauge's
  median and dry year (one in ten) against the 1981–2010 normal (`data/window_low_flow_gauges.csv`)": that table holds
  1,109 of 2,551 gauge-windows, at 70 of the 189 gauges with flow (a gauge-window with fewer than 10 normal
  window-years is left out), and the dry year only where a gauge has 20 window-years. A reader of the release note
  expects a row per gauge. Say "every complete window" and "the median and dry year of each gauge and window with 10
  normal window-years" (or "the summary per gauge and window").
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ("Compression runs both ways")

- **[severity: fragile]** research/window_low_flow.md:5-8 — The header lists three outputs (`gauge_years`, `gauges`,
  `run`) and the log, then says "a second run with the same script gave byte-identical tables and the same log bar its
  times and commit". Reproduced this round: the two data tables are byte-identical, but the run record is not (its
  `knowledge_commit` is the rerun's), and the exemption "bar its ... commit" is attached to the log only. As written
  it claims the run record reproduced byte for byte. Say "the two data tables" or put the run record under the same
  "bar the commit" exemption.
  - **Rule:** code-check.md "A guard that fails toward pass" ("Provenance, and repair")

- **[severity: fragile]** planning/active/review-enumeration.md:23 (row 12) — cites "log line 17" for the lake counts;
  line 17 is the "no flow found" warning, and the counts (182 snapped, 46 lake outlets) are line 16. The figures hold;
  the pointer into the log does not, in the file that records the loop's termination (the mechanism's own shape: a
  position standing for a line). Correct to line 16 before the archive.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Nothing else found: the write-up's case table (08EE013 31.56/33.25, 08EE003 27.46/26.42 with 18 normal window-years,
08ED002 80.35/79.80, 08EE004 81.70/82.24), the gauge counts per window in the box table (`gauges` 13 to 31,
`gauges_p10` 11 to 26, as line 58 says) and the seven winter windows' ice share 0.27 to 0.33 were rechecked against
the log and the CSV and hold.
