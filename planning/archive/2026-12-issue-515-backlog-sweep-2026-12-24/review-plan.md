# Plan review for #515, 2026-12-24

Blockers raised: 0
Owner forks: 0

A Plan agent read the plan, the script, #509 and #512 against the tree, GitHub and wet's release. Each finding was probed
before it was folded.

1. **Gap, folded.** Batch 91 said wet 0.14.0 exports all three internals; its `NAMESPACE` exports two, and
   `wet_catalog(tree = "catchment")` replaces the third. Reworded in the script and the plan.
2. **Acceptance, folded.** The script always writes its three tracked tables, so a run after wet republishes would move
   published figures. Batch 91 now leaves the tables alone in that case; moved figures are an issue of their own.
3. **Assumption, folded.** The rerun needs wet 0.14.0 from GitHub, the run record's HYDAT release and an fwapg database.
   The review found no copy of that release; there is one, outside tidyhydat's default folder, so `HYDAT=` names it.
4. **Gap, folded.** Touches left out the run's new log, which the research file cites by name.
5. **Gap, folded.** The high upstream area moves the balance's flow as well as the size classes.
6. **Ordering, folded.** Four places in the backlog file still call the `knowledge/fdis/v3` upload pending, all four
   rewritten by PR #514 (open, and conflicting with `main`). The plan names them, and the build reports them if that pull
   request is still open.
7. **Ordering, folded.** PR #514 and move 69 both edit `research/fdis_export.md`; batch 88 now says so.
8. **Ordering, folded.** The two issue-body drafts would trip step 6's count. They are drafted after it, and only the scan
   is rerun.
9. **Gap, folded.** One search sentence claimed two hits where the searches give one (the other is named in #509), and the
   research-only check needs `LOG=`.

Clean: the eight closures and the pull request that closed each; move 69's wait, met by the upload itself; the waits of
moves 11, 44 and 65; #509 as a move of its own; the placed count; the frozen set against today's open list.

## Files the plan names

planning/backlog.md
data-raw/segment_low_flow_flag.R
research/segment_low_flow.md
data/segment_low_flow_run.csv
data/segment_low_flow_reach.csv
data/segment_low_flow_gauges.csv
research/fdis_export.md
