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
