# Findings — Backlog move 66 (#510)

## Issue context

**If we do it:** the evidence gate says when it reads an out-of-date PDF, verifies a range written from "zero", and runs
its PDF tests in CI, and the coho and chinook temperature rows that rest on reviews are read against the originals now
held, one of them as its abstract. **If we never do:** a quote can pass against a file since replaced, those rows stand
on restatements nobody checked, and `research/coho_spawning.md` keeps a review's return dates where the study gives
others.

Move 66 of `planning/backlog.md`, after move 55 (#465), whose pull request (PR #504, merged 2026-12-23) added the research-only mode #493 runs. Start
it with `/planning-init <this issue>`: one phase per batch, one pull request. When the plan finds that a batch, or one
of its members, is more than one pull request's work, it carries the first piece and files each other piece as its own
issue naming move 66, and places it nowhere in the backlog file.

## Batch 84: The evidence gate's number words, replaced PDFs and CI tests, with the rows one run checks

**Why here:** one full `0280` run, its logs committed, serves the gate's changes and every row read against its PDF.
Move 64 edits the public sweep: whichever merges second brings `main` in.

**Touches:** `scripts/0280-literature-verify.R`, `R/literature_verify.R`, `tests/testthat/test-literature_verify.R`,
`data/literature_evidence.csv`, `research/coho_spawning.md`, `research/thermal_requirements.md`,
`data-raw/public_sweep.py`, `scripts/README.md`, `.github/workflows/R-CMD-check.yaml`, and the instructions file's lines
on the public sweep.

**To decide at the plan gate:** nothing for the owner. The shared check workflow sends a package that needs a system
library to a workflow of its own, so the change for `pdftotext` is here. None of the 13 rows whose quote holds "zero"
has a 0 for its value, so the logs before and after #486's change are its proof.

| issue | title |
|---|---|
| #486 | 0280 reads no 'zero' among its number words |
| #498 | 0280 reads a replaced PDF's old copy without saying so, and its PDF tests skip in CI |
| #492 | Coho temperature rows relaying Brett 1952 and Konecki et al. 1995: read against the originals |
| #493 | coho_spawning.md: the Big Qualicum return timing against Fraser et al. 1983 |
| #487 | Public sweep's modes, window_low_flow.R in the run order, and the 9-of-13 count in two evidence notes |


## Exploration, 2026-12-23

- All 2,270 PDF attachments of the group library are in sync on this machine (`syncState` 2, hash present), so the
  out-of-date case can only be proved on a fixture or a patched copy of the script.
- `resolve()` in `0280` drops a file absent from disk before anything looks at its state, so an owed download reads
  `no_pdf_in_group`; `syncState` is already in the query (#471) and used for abstract rows only.
- 13 quotes hold "zero" (data rows 622, 849-856, 1007-1010); none has a 0 for its value.
- A full gate run took 80 s to about 2 min in the last two moves with the OCR cache in place. This worktree has no cache.
- Brett 1952 (59 pages) has a text layer. Its summary (journal pp. 305-306) gives ultimate upper lethal temperatures of
  25.1 °C (spring) and 25.0 °C (coho), and lower lethal temperatures at 23 °C acclimation of 7.4 °C and 6.4 °C; a table
  gives lower lethal limits by acclimation. A text search finds nothing on egg mortality, growth ceasing or spawning.
- Konecki et al. 1995 has no attachment; its abstract gives means of 28.21, 29.13 and 29.23 °C.
- Fraser et al. 1983 printed p. 61 is about PDF p. 81; its text layer is garbled ("Septanber", "Cttober").
- `knw_literature_read()` lets a `none` row stand beside a valued row for the same cell.
- The baselines register and the tuning pages' blocks cite none of the rows this move edits.
- An open pull request (#514) also edits `CLAUDE.md`, `NEWS.md` and `scripts/README.md`: whichever merges second brings
  `main` in.

## Errors Encountered

| Error | Resolution |
|-------|------------|

## Brett 1952 and Fraser et al. 1983, read on the page images (2026-12-23)
- Brett Tables XI and XII are printed p. 322 (PDF 58), not 323; the summary is pp. 305-306 (PDF 41-42), Table IV is PDF 52.
- Table XII, lower lethal temperature (degrees C) at acclimation 23/20/15/10/5: spring 7.4, 4.5, 2.5, 0.8, none; sockeye 6.7, 4.7,
  4.1, 3.1, 0.0; chum 7.3, 6.5, 4.7, 0.5, none; coho 6.4, 4.5, 3.5, 1.7, 0.2. Both the text layer and OCR garble the 1.7.
- Brett held all eggs at 8.8 C and tested young fish only: he reports no egg, spawning or growth-ceasing limit.
- No row's quote or note relays Brett or Konecki without naming them in `cited_source`. Reiser and Bjornn 1979 is not in the library.
- Fraser's run timing is printed p. 60 (PDF 80), not 61; Table 31 is printed p. 63 (PDF 83). Mean dates, 1 S.D.: start September
  16 +/- 10 days, half in October 28 +/- 9, end December 30 +/- 17; duration 106 +/- 21 days. Table 31's half-run dates run
  October 10 to November 14. The run is past the counting fence, hub 290.
- Not drafted as rows from Fraser p. 60: spawning places (section 1, Hunt's Creek, densest in section 4) and death about 33 days
  after leaving the sea. Name this in the report.
- The words of rows 194 and 1274 print with the hyphen at the line's end, on the pages the gate logged.

## Two older readers of `syncState` pass a file in conflict (2026-12-23, review round 1)
Zotero's state 5 is a file changed both here and on the server. The evidence gate now reads it as out of date. The store
build's check (`R/zot_check_files.R`) and `scripts/0270-habitat-collection-build.py`'s `file_state()` name only 1 and 4, so
a file in conflict still reads as current there. No PDF of the group library is at 5 today. Not changed here: name it in
the pull request.
