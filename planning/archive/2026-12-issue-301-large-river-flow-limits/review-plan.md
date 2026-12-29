# Plan review of #301, large-river flow limits (2026-12-27)

Blockers raised: 0
Owner forks: 1

A read-only Plan agent reviewed the draft against the issue, the code and the evidence. Counts it gave were rerun in R from the
same two evidence files before folding.

1. **Gap, folded.** Steelhead can have no ratio: 0 of 177 above its limit, and only `LISR` caught steelhead at any size. Rerun: same.
2. **Gap, folded.** Group effects separate size from group weakly: of 172 chinook and 224 coho visits, 73 each are in groups with
   no 10–30 visit, and `LISR`'s 83 are one stream. Rerun: same. A within-group contrast across the limit is added, and floors of
   streams and groups.
3. **Assumption, folded.** 10–30 m³/s is usable (chinook 40 of 454, coho 137 of 440) but 97 % river polygon. Rerun: same. A
   river-polygon-only reading is added.
4. **Gap, folded.** Edge type 1450 stays out, stated with its reason.
5. **Gap, folded.** The worktree has no `data/fdis/`: the script reads `EVIDENCE_DIR`.
6. **Acceptance, folded.** `grayling_use.R` notes uncommitted changes and does not refuse them, and holds four files to an md5.
   Read in the script: confirmed.
7. **Scope, folded.** The workbook table covers UPCE, PINE, LNTH, COTR and UNTH only. Rerun: confirmed; the box is dropped.
8. **Gap, folded.** The tuning's grid has no upper size term, and its visits above the limits are regulated. Rerun: confirmed.
9. **Ordering, folded.** The plan now says the tiles are not held and may be made twice, and the open decision says so too.
10. **Gap, folded into the open decision (the owner fork).** It left out steelhead's zero and where the visits are. Reworded.
11. **Scope, folded.** The specification is its own commit, and counts and model are separate phases.
12. **Acceptance, folded.** Visits with no fished area are counted in the funnel (24, 46 and 40 above the limits). Rerun: same.

Not checked by the review: the Province's observation counts on the two main stems (read from the database in planning), and the
report's Table 1 against its PDF.

## Files the plan names

```
data-raw/grayling_use.R
data-raw/grayling_classes.R
data-raw/README.md
data-raw/public_sweep.py
R/tune_run.R
R/tune_grid.R
scripts/0291-bt-use-curve.R
data/literature_evidence.csv
data/thresholds.csv
data/fiss_site_species.csv
research/chinook_stream_size.md
research/README.md
inst/NOTICE.md
planning/backlog.md
CLAUDE.md
NEWS.md
```
