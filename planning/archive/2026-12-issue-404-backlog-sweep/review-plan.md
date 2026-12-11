# Plan review of #404's sweep plan (2026-12-07)

Blockers raised: 1
Owner forks: 2

A `Plan` agent read the plan, the draft, the issues and the branches of moves 13, 35 and 38, read-only, at 05:45 UTC.
I re-ran each finding marked "reproduced" before folding it. Every premise the plan states reproduced except the ones
corrected below.

## Findings and verdicts

- **F1, Blocker (acceptance).** The move 43 umbrella's "if we never do" line said all 19 comment rows keep seen fish
  counted as caught. Five of the 19 are "No Fish Caught" rows that count nothing, and 52772:38's total is another
  species. Reproduced (species column of the 19 rows). Folded: the line now names 51767:8, and batch 62 says five of
  the 19 count nothing.
- **F2, Gap.** Seen fish also reach the catch through Step 3 fish recorded by an observation method (51767:8's second
  row) and through observation-method rows, 21 of them in `data/fiss_evidence.csv`. Reproduced (method counts: 13
  snorkel, 6 visual observation above water, 2 `VO`). Folded into batch 62, the premise, the umbrella, decision 1, and a
  gate item on scope.
- **F3, Gap.** Batch 62's run chain omitted the class and grayling scripts and its Touches missed `man/knw_fiss_nfc.Rd`,
  `data/fiss_evidence_reconcile.csv`, `data/fiss_stage_vs_class.csv` and `research/grayling_habitat.md`. Reproduced
  (`0250` writes both CSVs, lines 421 and 494; the `.Rd` exists). Folded with the database needs.
- **F4, Gap.** Batch 58 needs `data/peace_members.csv`, which move 35 writes with each document's attachment.
  Reproduced on move 35's branch. Folded into the draft and #395's body edit.
- **F5, Gap.** Batch 63 missed `scripts/0335-promote.R`, the exported function's package files, and listed move 13's
  branch-only paths unmarked. Folded.
- **F6, Scope.** #398 could be a batch of move 27, which edits the same article and already waits on move 13. Not
  decided here: open decision 3, option (c), with why a move of its own is recommended.
- **F7, Assumption/Scope.** #402's gate is not empty (which date `0220` pins), and its ordering after move 38 sat
  awkwardly with the ranking. Gate item folded; the ranking reason rewritten; the placement is open decision 4.
- **F8, Gap.** The #277 single and the gradient-track sentence still ordered only with move 38, and #177, #313 and #374's
  bodies list waits the new edges change. Folded: two prose lines in the draft, a Phase 2 task for the three bodies.
- **F9, Gap.** Move 38's parked plan files site 51767:8's issue in its build, and #403 is that issue. Reproduced (its
  plan, line 147). Acted on now: a line naming #403 added to #394's body, so the build does not file it twice.
- **F10, Assumption.** That a seen-only site joins `data/nfc.gpkg` is a choice, not a fact. Folded as a gate item.
- **F11, Ordering (low).** Moves 8 and 44 have no edge between them; move 8's promotion must redraw the figures if
  move 44 lands first. Folded as a sentence in batch 63 and the plan.
- **F12, Acceptance.** The placed count's breakdown was wrong (13 singles, not 16; 40 batched, 22 on tracks).
  Reproduced. Folded. The grounds for #402 and #403 now cite the split rule first, and #399's departure from "joins
  the open move whose files it touches" is stated. The #395 member row goes directly under #318's.
- **F13, Gap.** The plan files were untracked and had no resume block. That was the state before step 10, which commits,
  pushes and writes the block.
- **Hygiene.** No private names, hosts or other repos' issue numbers in the new text. Older lines the draft keeps carry
  other repos' issue numbers, which predate this pass and are left as they are.

## Files the plan names

planning/backlog.md
planning/active/task_plan.md
planning/active/findings.md
planning/active/progress.md
scripts/0153-reports-to-zotero.py
data-raw/zotero_upload_check.py
scripts/0220-fiss-xls-parse-nfc.R
scripts/0225-fiss-nfc-rollup.R
scripts/0250-fiss-evidence.R
R/fiss_nfc.R
data/upce/fiss_step2_fishcoll_upce.csv
data/pine/fiss_step2_fishcoll_pine.csv
data/fiss_site_species.csv
data/fiss_evidence.csv
vignettes/tuning-chinook-rearing.Rmd
R/tuning_report.R
data-raw/tuning_reports.R
data/peace_members.csv
