# Merge review, round 1: origin/main into #232's branch

Reviewed `git diff HEAD^1 HEAD` (main's side as merged, archive excluded) against the branch side
(`git diff 873291cb ddbf6ec7`), at merge commit `921e3160`.

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms`, all fourteen (table rows and evidence blocks
  skipped); with particular weight on "A fix lands in one of two callers that share a harness" (its merge
  paragraph: grep main's added lines for the branch invariant's old form). No `## Rules that stand alone` heading
  names a tool or shape this merge uses.
- `code-check-r.md`: no heading read. Main's only R change is a comment in `scripts/0156-rag-dedup.R`, and no
  index line names a tool or shape that comment edit uses; the remaining headings (all of them) not read.
- `code-check-shell.md`: no heading read; the merge adds no shell. All headings not read.
- `code-check-spatial.md`: no heading read; the merge adds no spatial code. All headings not read.

## What was checked

- **Files main changed that the branch reads.** Main changed `CLAUDE.md`, `README.md`,
  `data-raw/zotero_upload_check.py`, `planning/backlog.md`, `research/README.md`, `research/stream_temperature.md`,
  `scripts/0153-reports-to-zotero.py`, `scripts/0156-rag-dedup.R` and `scripts/README.md`. None of them is named in
  `R/tuning_report.R`, `R/checks_register.R`, `data-raw/tuning_reports.R`, `tests/testthat/test-tuning-report.R`,
  `tests/testthat/test-checks-register.R`, `inst/method/checks.csv`, `research/tuning/blocks/` or the generated
  pages; the provenance table of `research/tuning/chinook_rearing.md` pins 23 sources, none of them a file main
  changed, so no md5 pin moved.
- **The branch's invariants in main's added lines.** Grepped main's added lines for `chinook_rearing_tuned`,
  `research/fig` and `tuning/`: the only hits are `planning/backlog.md`'s move 63 (#398) text, which names move 13's
  generator and `research/tuning/` "on its branch until it merges" and agrees with the branch's `CLAUDE.md` sentence
  that a page names its figures in #398. Nothing main added points at the deleted `research/fig/chinook_rearing_tuned_*.png`
  or treats `research/chinook_rearing_tuned.md` as the full record.
- **`CLAUDE.md`.** Main's hunk (the EcoCat section: `0153` files the main PDF and data files, every document with
  `--all-docs`) and the branch's hunks (the check register, `research/tuning/`, the archived #54 record, the
  stability-checks register sentence, the promotion rerun of the generated pages) touch different subjects; no
  sentence on one side contradicts the other. Main's new `0153` wording matches `scripts/README.md` and `0153`'s
  own docstring.
- **`research/README.md`.** Main changed only the `stream_temperature.md` row; the branch changed the
  `chinook_rearing_tuned.md` row, added the `tuning/README.md` row and the reading-order paragraph. The merged table
  has no duplicated first-column entry (`awk` over the table's file column, `uniq -d` empty) and no row lost from
  either side.
- **Main's Python, run on the merged tree.** `python3 data-raw/zotero_upload_check.py` (offline, on its fake of the
  group library): `32 of 32 passed`, rc 0, working tree unchanged after the run.
- No doc in the tree states the check's case count or its last case letter, so case (af)'s addition stales nothing.

## Clean

No issues found.

index, diff and changed files read from file
