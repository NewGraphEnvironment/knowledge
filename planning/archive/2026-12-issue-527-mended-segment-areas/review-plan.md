# Plan review for #527, 2026-12-26 UTC (Plan agent, before the baseline)

Blockers raised: 1
Owner forks: 0

Each claim below was probed before folding.

1. **Blocker: wrong wet file cited for "every other segment is unchanged".** `segment_traits_768876badf.txt` checks the
   new tree against the area rule restated, not against the build before. The comparison is wet v0.15.0's
   `data/checks/segment_area_compare.txt` (before md5 `e03da9dd…`, after `9e1dbd86…`): 0 rows differ in any column but
   `log_area` and `area_source`, and 0 rows' `log_area` differs where `area_source` is not `mainflow_tree`. Its two
   whole-tree md5s are those `segment_lut_area.txt` gives at v0.14.1 and v0.15.0, built at the two times this repo's runs
   read; they are not the run record's part digest. "The earlier parts are not kept" was wrong too: wet's
   `research/catchment_traits_segments.md` keeps them until the flow tables take the same rule.
   **Verdict: confirmed by reading the files. Folded** (Decided at the gate, Phase 3).
2. **Gap: the log block did not name the join key.** Columns named, `linear_feature_id` first; `area_source` added to the
   parquet's column list; the comments that go with the removed code go too. **Folded** (Phase 1).
3. **Ordering: a failed or proof run can leave a log that blocks the real one.** `.knw_log_relaunch()` writes the log
   when the run fails and refuses an existing file. **Confirmed in `R/run_ledger.R`. Folded** (Phase 2).
4. **Acceptance: this run cannot show "0 km change outcome"**, since the code that computed it goes. It is cited to the
   2026-12-25 log with the unchanged reach table. **Folded** (Phase 2, Phase 3).
5. **Acceptance: Phase 2 needs exact checks.** The script overwrites the tables in place, so `git diff --exit-code`, not
   `cmp`; expected commit and build times; the run record's five moving columns; a diff of the two logs; the 24 areas
   against the old log's tree areas. **Folded** (Phase 2).
6. **Gap: two wet links in the research file are pinned at v0.14.1**, and the header must name the 2026-12-25 log, the
   only source of the earlier areas. **Confirmed (two links). Folded** (Phase 3).

Reported as holding: the replaced blocks' variables are used nowhere else; the guard suits the two segments with no
area; no other wet 0.15.0 change breaks a call; the byte-identity expectations; no other stale sentence outside what the
plan lists; no test or sweep pattern refuses the change.

## Files the plan names

```
data-raw/segment_low_flow_flag.R
R/run_ledger.R
research/segment_low_flow.md
research/README.md
research/window_low_flow.md
research/flow_requirements.md
scripts/README.md
inst/NOTICE.md
data/segment_low_flow_run.csv
data/segment_low_flow_reach.csv
data/segment_low_flow_gauges.csv
data/window_low_flow_gauges.csv
data/window_low_flow_run.csv
scripts/logs/flow_window/20261225_segment_low_flow_flag.txt
scripts/0280-literature-verify.R
data-raw/public_sweep.py
```
