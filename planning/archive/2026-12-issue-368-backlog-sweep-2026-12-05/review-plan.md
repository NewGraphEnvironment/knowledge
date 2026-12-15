# Plan review of #368 (backlog sweep 2026-12-05), 2026-12-05

Blockers raised: 0
Owner forks: 2

One Plan review, run before the baseline; each finding probed, then folded or written under `## Open decisions`.

- **A1 (Acceptance), folded.** The lanes acceptance ("no pair unordered") could never pass: `lanes` on `main` already
  prints `CLASH 23 29` and `CLASH 23 30` (`research/README.md`), which the owner set beside each other on 2026-12-04.
  Probed: both lines print. The acceptance now asks only that no new pair is left unordered.
- **A2 (Acceptance), folded.** The predicate compile is a closure inside `knw_compare_rules()` (`R/compare_rules.R:164`,
  used at `:243`), so a test cannot reach it, and link's configs are reachable only where `LINK_REPO` is set. Batch 50
  now moves the compile into a helper and the test builds its own near-river parameter list.
- **G1 (Gap), confirmed, no change.** Batch 50's Touches are complete: the one call is `R/compare_rules.R:165`; the
  scripts reach it through `knw_compare_rules()`; `scripts/0298` passes no near-river table; `NEWS.md` is the merge's.
- **G2 (Gap), folded.** #361's line named only move 25; move 26 also edits `inst/NOTICE.md` (`lanes`: `CLASH 25 26`).
  Now "moves 25 and 26", and a removal of a listed file is noted as #361's own stored-data decision, a batch at the
  next pass (not this sweep's fork).
- **G3 (Gap), folded.** #361 carries no label: Phase 3 labels it `track:habitat-map`.
- **S1 (Assumption), folded, and an owner fork.** "Oracle" overstated: the stop is in the compile, so a unit test checks
  the fix. Reworded in the section and the Order row. Whether #355 stays in move 8 or becomes a single started now is
  open decision 1.
- **S2 (Assumption), folded.** #101 (speed track, parked) would also edit `R/compare_rules.R`: its track line now says it
  comes after batch 50.
- **O1 (Ordering), an owner fork.** Move 32's new wait on move 30 is sound but not forced (a README row reword): open
  decision 2, recommended to keep the wait as drafted, as move 29 waits on move 31 for the same file.
- **O2 (Ordering), folded.** `/code-check` now runs before step 8's commit.
- **SC1 (Scope), noted.** The fold rides move 32's session, on the machine holding the workbooks: said in the report.
- **SC2 (Scope), folded.** #365's track line names it as the route batch 46's gate calls "goes up first".
- **Checked and correct:** the unplaced set, the 87 count and its split, the eleven flagged research files and
  `research/parameter_sets.md`'s 5,125 against 2,750 words, no closure warranted (#72, #219, #63, #351 still have open
  asks), and no other repository's issue, host or private name in the notes.

## Files the plan names

planning/backlog.md
planning/active/findings.md
R/compare_rules.R
R/known_spawning.R
tests/testthat/test-compare_rules.R
DESCRIPTION
research/grayling_habitat.md
research/README.md
research/parameter_sets.md
inst/NOTICE.md
