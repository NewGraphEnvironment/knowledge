# Merge review, round 2: origin/main merged into #232's branch (merge 921e3160)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: by heading. No R code changed on main's side; the merged R files are the branch's alone, so no R heading's tool or shape is new to the merge (0 headings read in full; all skipped as not used by main's side of the diff).
- code-check-shell.md: by heading; none of its headings' tools appear in main's side (0 read, all skipped).
- code-check-spatial.md: by heading; none apply (0 read, all skipped).
- code-check.md: the prose of every H3 under `## Mechanisms` (14), read for each rule's statement and remedy, with the evidence tables skimmed rather than read row by row; under "Rules that stand alone", "Documentation Staleness" in full.
- index, diff and changed files read from file.

## What was checked

1. Merged `CLAUDE.md`: main's one hunk (`An EcoCat report is several documents`, `0153` attaching the main PDF and the data files, every document with `--all-docs`) checked against `scripts/0153-reports-to-zotero.py` (`select_docs(docs, all_docs=False)`, the `--all-docs` flag): true. The branch's hunks (check register, `research/tuning/`, #54's record archived, the generated pages rerun after a promotion) are untouched by main and still match the merged tree (`inst/method/checks.csv`, `R/checks_register.R`, `research/tuning/{README.md,chinook_rearing.md,blocks/}`, `planning/archive/2026-10-issue-54-chinook-rearing-tuned/chinook_rearing_tuned.md` all tracked at HEAD).
2. Merged `research/README.md`: main's one hunk is the `stream_temperature.md` row (main's own change, unrelated to #232); the branch's rows (`chinook_rearing_tuned.md` pointer, `tuning/README.md`) and the reading-order paragraph sit intact and name files tracked at HEAD.
3. `planning/backlog.md` (main's side): every #232 / move 13 / move 20 / move 63 (#398) sentence read. Move 63 says #398 was split from move 13 and waits on its generator (`R/tuning_report.R`, `data-raw/tuning_reports.R`, `tests/testthat/test-tuning-report.R`, `research/tuning/`): all exist on the merged tree as described. The "not yet on `main`" clause at line 130 is inside a `Verified: 2026-12-07` provenance line and was true on that date. Move 42's mention of `research/chinook_rearing_tuned.md` is a merged move's record, and the path still exists (as the pointer).
4. Paths: the branch moved `research/fig/chinook_rearing_tuned_{curves,lfra,salr,twac}.png` and archived `research/chinook_rearing_tuned.md`'s text; no text main added references the moved figures, and the only live references (`scripts/0297`, `scripts/0298`) are the branch's own, with comments saying where the figures now are.
5. `scripts/README.md`, `scripts/0153`, `scripts/0156` (main's side) against the branch's `CLAUDE.md`: the branch's `CLAUDE.md` changes none of the `0153`/`0156` statements; `CLAUDE.md`'s `0156` lines (`twin_same` drops, local md5 mismatch after a write) are not contradicted by `0156`'s "not compacted" change.
6. The generated page's md5 pins (`research/tuning/chinook_rearing.md`, provenance table): none of the pinned files is among the files main changed, so the merge cannot stale the page (consistent with the passing suite).
7. `README.md`'s new ecosystem row: its repository is public and its site answers 200 (checked 2026-12-12), so the row is no private pointer.

## Clean

No issues found.
