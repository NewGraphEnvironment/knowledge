# Plan review for #489, 2026-12-21

Blockers raised: 0
Owner forks: 0

A `Plan` agent read the plan against the three issues, their comments and the code. It also ran the restore, written
again in Python, over 189 of the cited PDFs: all 15,312 pages aligned. Each finding below was checked before it was
folded in or declined.

1. **Ordering: the thermal file's header was edited after the full run.** Folded: the edit comes first, since the
   research log records line numbers.
2. **Acceptance: the research log cannot equal `main`'s.** Confirmed (691 quotes in 18 files on `main`, 695 in 19 from
   the unmodified script; without the line column, none lost and 4 gained). Folded: 702 in 20 files expected.
3. **Acceptance: the stub runs were under-specified.** Folded: `REGISTRY=` and `QUOTED=` set, the row's status read
   rather than the exit code, and a control at `syncState` 2.
4. **Gap: what a mismatch does.** Folded: blank only a page that holds a split range, stop on a page-count mismatch.
5. **Gap: a soft hyphen the default text kept counted as a hyphen.** Reproduced on a string. Folded with a test.
6. **Gap: missing string tests.** Folded: no range, an empty page, several ranges, a chain.
7. **Gap: how entities are decoded.** Folded: base R, `&amp;` last.
8. **Gap: the notice's quotes paragraph omits `research/segment_low_flow.md`.** Confirmed. Folded.
9. **Gap: the attachment rule's blind spot.** Folded into the function's header.
10. **Scope: a unit before the hyphen ("49%-" / "58%") is not restored.** Confirmed on the cited PDF. Left out, as the
    reviewer advised, and now said in the plan and the header.
11. **Scope: two phases for one batch.** Declined as a merge; the plan now gives the reason for two.
12. **Assumption: the PDF test skips in CI.** Folded: the plan says so, and the failure message names poppler.

The review agreed that nothing here is the owner's to decide: row 937's correction is authorised by the move's body.

## Files the plan names

```
scripts/0280-literature-verify.R
R/literature_verify.R
R/zot_check_files.R
tests/testthat/test-literature_verify.R
data/literature_evidence.csv
research/thermal_requirements.md
research/README.md
research/zotero_database.md
research/segment_low_flow.md
inst/NOTICE.md
scripts/README.md
CLAUDE.md
NEWS.md
```
