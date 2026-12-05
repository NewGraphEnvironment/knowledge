# Plan review — Backlog sweep 2026-12-04 (#354)

Blockers raised: 2
Owner forks: 1

A Plan agent reviewed `task_plan.md`, `backlog_draft.md` and `findings.md` against the ten issues, #333, #345, #177,
#318, #304, #307, the skill's steps 3 to 7 and the code (2026-12-04, synchronous, before the baseline). It counted six
findings as owner forks (F2, F7, F8, F9, F14, F16). Five of them are decided below as mechanism or premise, so the plan
puts only one to the owner: F14, together with F13. Each finding was probed before it was folded in or declined.

## Findings and verdicts

- **F1 (Blocker): the plan never edited #177's and #345's bodies, which `members_check.sh` reads.** Confirmed: #177
  has no batch 46, and #345 lacks #346 and still waits on its fix. **Folded:** the report shows both edits, and Phase 3
  makes them and checks them with `members_check.sh --list`.
- **F2 (Blocker): the plan's premise for #339 was false.** Confirmed from `data/archive_index.csv`. The 2026-11-29
  batch `20261129T005822Z-df34a038` holds `fdis_sites.csv` at `081ef5be…`, and the seven earlier batches hold
  `2de46c60…`. **Folded:** the Verified line and the closures section are corrected, and #339 stays on the
  habitat-map track as a restore check, since one ask is still open. That is not an owner fork: the open ask keeps the
  issue placed.
- **F3 (Gap): batch 45's Touches lacked the files holding #346's old counts.** Confirmed: `research/grayling_habitat.md`
  cites #346, `data/gr_use_workbook.csv` exists, and so does `man/knw_fiss_visits.Rd`. **Folded:** batch 45 gains all
  four plus `data-raw/grayling_workbook_use.R`. The research issue's home is now after move 32.
- **F4 (Gap): batch 46 lacked `R/link_flow.R`, its test and `data/archive_index.csv`.** **Folded:** all three added.
  `#339` only reads the archive now, so no order is needed between them.
- **F5 (Gap): batch 47 lacked the members tables a kept key changes.** **Folded:** `data/habitat_modelling_members.csv`
  and `data/flow_members.csv` added. No new clash.
- **F6 (Gap): batch 49 hid a clash with move 23 on `scripts/0150-store.R`.** **Folded:** the path is added, and move
  34 waits on move 23. Ranks and umbrella text are updated.
- **F7 (Assumption): by the skill's rule, batch 47 belongs in move 28.** **Declined, with the reason stated:** move 28
  waits on ten moves. The plan now says that plainly and offers no different grouping. The owner can regroup at the go.
- **F8 (Ordering): #346 could be a free small move.** **Declined:** no evidence build carries the fix until move 8, so
  shipping the code sooner moves no number sooner. Stated in "Decided at the gate".
- **F9 (Ordering): #318 now waits on move 23 for no reason.** **Noted in batch 47:** it waits with the sitting.
- **F10 (Assumption): #348's premise was unchecked.** Confirmed: `0310` already reads wet's
  `discharge.fwa_v1_segment_monthly`, and `q-fwapg` is link's build token. **Folded:** `scripts/0310-evidence-build.R`
  is dropped from batch 46's Touches, the wait 8→32 is kept by hand as an order, and batch 46 says what the rebuild is.
- **F11 (Ordering): move 28 waits on move 33 against the default rule.** **Folded:** the justification is written
  (move 28's ten-move chain).
- **F12 (Assumption): move 34's rank was circular.** **Folded:** the rank rests on #334 alone.
- **F13 (Assumption): the open decision over-read the owner's ask.** **Folded:** the question is reworded neutrally
  ("You asked link's plan gate to file #348 and #349. Is that also your word...").
- **F14 (Ordering, owner fork): option (a) understated its cost.** **Folded:** the decision has three options. The
  option that puts 13 and 27 after 8 names the moves it also holds (25, 26 and 28). The open options name link's
  re-model in move 8's state.
- **F15 (Assumption): the instructions-file rule was extended without saying so.** **Folded:** batch 48 and "Decided at
  the gate" state it as an extension.
- **F16 (stored data): #337's cred floor.** **Decided as mechanism:** `0150`'s 0.13.0, stated in batch 48.
- **F17 (Acceptance): 88/88 counts the exempt #354.** **Folded:** the placed count defines it.
- **F18 (Gap): the research issue misdated when the file passed the limit, and missed `NEWS.md`.** Confirmed by the
  review's counts (2,421, then 3,305 after #280, then 3,985 after #281). **Folded:** both are fixed.
- **F19 (Acceptance): the umbrella bodies and the draft disagreed.** **Folded:** #318's catalogue captures are in batch
  47's section and Order row, and the move-34 body says the 11 filename-named documents join nothing.

The review also found that `origin/main` had moved to 3f725956, which makes the same baselines-track edit. The branch
was fast-forwarded to it before the baseline and the draft rebuilt on its file. After the folds, lanes print seven new
`CLASH` lines (8-13, 8-27, 11-34, 23-34, 25-34, 28-33, 28-34), each settled in the report, and `unplaced` names only
#354.

## Files the plan names

planning/backlog.md
planning/active/backlog_draft.md
planning/active/findings.md
R/fiss_visits.R
R/link_flow.R
scripts/0280-literature-verify.R
scripts/0153-reports-to-zotero.py
scripts/0150-store.R
scripts/0154-corpus-tag.R
data/archive_index.csv
data/zotero_key_map.csv
research/grayling_habitat.md
research/access_gradients.md
