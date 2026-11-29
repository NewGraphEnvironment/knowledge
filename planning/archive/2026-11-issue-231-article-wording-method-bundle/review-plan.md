# Plan review for #231 (backlog move 12), 2026-11-28

Blockers raised: 3
Owner forks: 3

A Plan agent reviewed the draft against #231, #201, #202, #115, their comments, move 6's archive and the code. Each
finding was probed before it was folded or declined.

## Findings and verdicts

1. **Blocker.** The re-archive needs every key's grade table matching its record (`R/archive.R:212-214`), and the
   draft restored without them. Confirmed. Folded: Phase 1 restores with `PULL=TRUE GRADES=TRUE`; Phase 7 recompresses
   each grade table and compares it with the index's `object_md5` before the put, as move 6 did.
2. **Blocker.** A full `0240` reads `catch.rds` (`scripts/0240-fdis-evidence.R:83`), which a restore lacks. Confirmed.
   Folded: `PLACE=FALSE 0230` after the restore.
3. **Blocker.** Backticks would not render as code in the `detail()` HTML list (`esc()`, `tuning-method.Rmd:83`,
   `:184-193`) nor in the diagram nodes (`label="..."`, `vignette_method.R:426-430`). Confirmed. Folded: one marker
   (backticks) in the CSVs, rendered three ways (markdown, `<code>` after `esc()`, HTML-like Graphviz labels).
4. **Gap.** The `structures` row lacked label, source and unit; `tested` arguable. Folded: the full row; `tested = no`
   decided in the plan, with the reason.
5. **Gap.** The owed restore refuses a present `fdis_sites.csv` with other bytes (`R/archive.R:612`). Folded: move it
   aside first.
6. **Gap.** `data-raw/segment_flow_resolution_check.R:175` also computes the span; `starts_with("flag_")` (`0240:189`)
   would misplace the flag. Confirmed. Folded into Phase 4.
7. **Ordering.** The labels were edited before the vocabulary was settled. Folded: the words are settled in Phase 2,
   the CSVs edited in Phase 3.
8. **Ordering.** `test-vignette-data.R:113-123` fails in CI between the CSV edits and the rebuild. Folded: push them
   together.
9. **Ordering.** The archive was written before code review. Folded: archive last, after `/code-check` (Phase 7).
10. **Assumption.** Byte-identical tracked tables and the snap examples depend on the FWA lookups of the database
    reached. Folded: the Phase 4 byte check (scoped to `data/`) and the Phase 6 diff gate it; where they differ, run on
    the database's host.
11. **Assumption, checked, holds.** A restore takes the newest batch (`R/archive.R:365`); `0290`, `0294`, `fdis.yaml`,
    `test-archive.R`, the chinook bundle and the Bayesian-practice guard are unmoved by the new columns. No change.
12. **Acceptance.** The settings and untested counts each rise by one (`tuning-method.Rmd:477-480`); `does` is not
    printed. Folded: Phase 6 lists the expected number moves; `does` is reworded anyway (the file is md5-pinned).
13. **Scope.** Recounting `flow_parent_edges` needs the minimal build's database and its note is not printed: decided,
    date it. The Bayesian-practice renames kept as a defensible addition. `0299`'s v3 description and CLAUDE.md's line on a
    full `0240` folded into Phase 4.

Owner forks (written under `## Open decisions` in `task_plan.md`): rebuild now or with move 8; the `tuned_as` note
wording; a new evidence id in the private bucket.

## Files the plan names

```
data-raw/vignette_method.R
vignettes/tuning-method.Rmd
vignettes/tuning-chinook-rearing.Rmd
vignettes/tuning-stream-splits.Rmd
vignettes/tuning-bayesian-practice.Rmd
inst/method/pipeline.csv
inst/method/settings.csv
inst/vignette-data/method.rds
scripts/0240-fdis-evidence.R
scripts/0230-fdis-load.R
scripts/0299-fdis-publish.R
scripts/0330-compare.R
scripts/0336-archive.R
R/archive.R
R/fdis_span.R
data-raw/fdis_downstream_end_check.R
data-raw/segment_flow_resolution_check.R
research/fdis_export.md
data/archive_index.csv
tests/testthat/test-vignette-data.R
tests/testthat/test-settings-register.R
CLAUDE.md
NEWS.md
```
