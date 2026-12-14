# Plan review of #416 (backlog sweep 2026-12-14), 2026-12-14

Blockers raised: 0
Owner forks: 0

A Plan agent read `task_plan.md`, `findings.md` (with the draft patch), `planning/backlog.md` and the bodies of #411 to
#414, #417, #398, #395, #382 and #416. Each finding was probed before it was folded or declined.

## Gaps

1. **Batch 68 lacks `data-raw/README.md`** (its lines 3 and 13 name `vignette_chinook.R`), which batch 57 (move 38)
   touches: a 38–49 clash `lanes` could not see. Probed: both lines present, batch 57's Touches name the file.
   **Folded:** added to batch 68's Touches; move 49 waits on 38; `lanes` now prints 38–49.
2. **Batch 65 and `research/habitat_thresholds_tuned.md`'s references** (`data-raw/vignette_chinook.R`,
   `tests/testthat/test-tune_repick.R`, move 8's files; `research/minimal_network_tuning.md`). **Folded:** batch 65
   now says a pointer stays at each old path whatever the gate chooses, so those files do not change in this move, and
   names `research/minimal_network_tuning.md` among the citing files.
3. **#398's body not edited for its new wait.** Probed: #398 lists its blockers as tasks. **Folded:** the report shows
   the line added to #398, and likewise to #310 (move 26's new wait) and #414.
4. **Batch 58's rename applied in two places only.** Probed: the last pass renamed #395 when #397 joined. **Folded:**
   the `### 58.` heading renamed in the draft; #395's title, batch heading, If-we-do-it line, members row and batch
   sentence shown verbatim in the report.
5. **No merge of `origin/main` before the patch.** **Folded:** Phase 1 opens with it.
6. **progress.md names a `### Resume` block that does not exist.** **Declined:** step 10 of the park appends that block
   to `progress.md` before the baseline commit.

## Ordering

1. **Move 26 should wait on move 47.** Probed: #227's body flags segments against `research/flow_requirements.md`.
   **Folded:** move 26's `waits on` gains 47, batch 37 says why, and the report names the changed row.
2. **Move 49 inherits move 8's outside waits.** **Folded:** one sentence in batch 68 and the report.
3. **Move 8's promotion regenerates the new pages.** Probed: `0335` reruns `research/tuning/`. (Wrong: `0335`'s header
   leaves the rerun to `data-raw/tuning_reports.R` after it; corrected in the build's code-check round 4.) **Folded:** one sentence
   in batch 65; no row changes.

## Acceptance (facts)

1. **52 hits are in 17 files, not 18.** Probed: 17 distinct files. (The hits are 51, not 52: corrected in the
   build's code-check round 1.) **Folded** in the Verified block, batch 67 and
   findings.
2. **The project-repo hits are file names and URL slugs in the `pdf` and `url` columns**, not report titles.
   **Folded.**
3. **#412 is named in the file already** (as filed by the last pass). **Folded:** "did not place".
4. Smaller: `research/habitat_weights.md` is not a bull trout file; some package hits are error messages; the per-key
   link is in `research/tuning/README.md`; "six" files beside "five". **All folded.**

## Scope

Public wording in `findings.md` named two host tokens and a private repository by name. **Folded:** both reworded.

## Assumption

A removal from a data table under batch 67 would edit files moves 25, 38 and 43 touch. **Folded:** one clause; ordered
at its gate.

## Files the plan names

planning/backlog.md
