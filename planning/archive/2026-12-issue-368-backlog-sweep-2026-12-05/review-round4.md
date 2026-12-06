# Code-check round 4 of #368

## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: no heading's index line names a tool, shape or pattern this diff uses (the diff is markdown and
  GitHub issue bodies, no R); 0 headings read, all not read.
- `code-check-shell.md`: read "`gh` CLI", "A list read page by page repeats an item when the list grows between
  pages" and "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`"; the rest not read.
- `code-check-spatial.md`: no heading applies; 0 read.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (fourteen), table rows skipped.
- index, diff and changed files read from file.

Measured 2026-12-06 06:00–06:15 UTC against `origin/main` 366c9b8d (the branch's merge base with main; HEAD's
non-planning tree equals it) and GitHub at that time. Research-file counts from the skills repository's `research_check.sh` run in a
detached worktree of 366c9b8d (removed after).

## Findings

- **[severity: bug]** `planning/backlog.md` (Moves row 32, `| ... | I | 23, 29, 30 | opus |`; batch 51 section, "so move
  32 now waits on move 30 as well") and #345's body ("on move 30 (#344) ... Run `/planning-init <this issue>` once move
  30 has merged") — false today. Move 32 is already in flight: #345 was labelled `in-flight` at 2026-12-06T05:53:52Z
  with the comment "in-flight: branch `345-backlog-move-32-the-workbook-second-sour`" (worktree `knowledge-345` at
  366c9b8d, still in plan mode, no baseline), two minutes **before** this pass edited #345's body to add batch 51 and
  the move-30 wait (userContentEdits 05:55:57Z). Move 30 (#344) went in flight at 05:53:14Z (branch
  `344-backlog-move-30-...`, baseline 8995c589), so the two run side by side, not one after the other. Moves 33
  (05:54:28Z) and 34 (05:55:05Z, #358 edited 06:02:26Z) were claimed in the same minute; #358's edit only restates
  that move 23 merged, so it is harmless. The session for move 32 was started from main's table (waits 23, 29, both
  merged), which had no batch 51, so its plan need not carry #359; when its PR merges, `backlog_moves.sh tick` ticks
  every batch of the move, batch 51 included, leaving #359 open under a ticked batch while the file says it was done.
  This is the rounds' mechanism a fourth time: the in-flight state of the moves was drafted against the report's
  snapshot and not re-measured at the go (the Verified paragraph's "at the go" clause re-listed closures only). The
  file's own precedent for this case is line 64 ("move 23, taken in flight from `main`'s table before the go, runs
  beside moves 29 to 31"). Either record move 32 as taken in flight before the go, running beside move 30, with
  batch 51 sent to move 32's session (or moved elsewhere), or confirm the session has not baselined and point it at
  the new body; and correct #345's "Run ... once move 30 has merged".
  - **Rule:** `code-check.md`, "The probe is broken before the world is"

## Claim by evidence

Every sentence the branch added or changed in `planning/backlog.md` (`git diff 366c9b8d...HEAD`) and the added text
in #177, #345, #358 and #369.

| # | Claim | Evidence (2026-12-06) | Verdict |
|---|---|---|---|
| 1 | Verified: 87 open issues at the report | 81 open now = 80 + #369; 7 closed since (below); 81 − 1 + 7 = 87 | true (dated) |
| 2 | File named every open issue but #355, #359, #365, #368 at 2dfe4d75 | dated record; today `unplaced` prints #369 and #368 only | true |
| 3 | `knw_compare_rules()` passes `near_river_table` with no `near_river_lfid` | `R/compare_rules.R:164-168`; only `R/known_spawning.R:112` passes it | true |
| 4 | `DESCRIPTION` sets no `fresh` floor; fresh 0.57.1 installed | `DESCRIPTION:55` `fresh,`; `packageVersion("fresh")` 0.57.1 | true |
| 5 | `research/grayling_habitat.md` still holds the workbook-effort sentences #346 rewrites | lines 234, 273, 367 at 366c9b8d | true |
| 6 | Research check flagged eleven files; one new issue (#369); ten carried | at 2dfe4d75: 11 FLAG (bayesian_alignment, bull_trout_life_history, bull_trout_tuned, chinook_rearing_tuned, fdis_export, field_gradient, grayling_habitat, grayling_life_history, grayling_rearing_tuned, habitat_thresholds_tuned, parameter_sets) | true (dated). Observation, not a finding: at 366c9b8d three are folded (PR #364) and, read on 2026-12-06 UTC, `stream_temperature.md` (verified 2026-10-06) now FLAGs `age` at 61 days with no issue; the next pass meets it |
| 7 | #369 at 5,125 words; 2,750 before PR #362 | `research_check.sh`: 5125 at HEAD; 2750 at #362's first parent and at fabedf5e | true |
| 8 | #355 joins move 8 as batch 50; #359 joins move 32 as batch 51 | batch table rows 50, 51; #177, #345 bodies | true as written; see Finding for move 32 |
| 9 | #365 and #361 named on the habitat-map track; #361 in deleted #76's place | #365 and #361 carry `track:habitat-map`; #76 does not resolve | true |
| 10 | At the go (re-listed 2026-12-06, 80 open), seven closed: moves 23, 29 and #331 | #263, #266, #267, #343 closed by PR #364; #304, #307 by PR #363; #331 by PR #367 | true |
| 11 | #275 left by move 23's gate, became a single | #275 open; body's "Split from move 23 (2026-12-04)" | true |
| 12 | Move 8: batches 13, 23, 46, 50, 7 issues | 3+1+2+1; #63, #148, #72, #203, #348, #349, #355 all open | true |
| 13 | Move 32: batches 45, 51, 3 issues | #346, #333, #359 open | true |
| 14 | Move 32 waits on 23, 29, 30 / "move 32 now waits on move 30 as well" | #345 and #344 both in flight since 05:53Z | **false** (Finding) |
| 15 | Batch 51 brings `research/README.md` into the move, which move 30's folds edit | `lanes`: `CLASH 30 32: research/README.md` | true |
| 16 | Baselines: #331 done in PR #367, chinook's baselines into `inst/method/baselines.csv` | PR #367 closes #331, edits `inst/method/baselines.csv` | true |
| 17 | Speed: #101, when un-parked, after batch 50, both edit `R/compare_rules.R` | #101 "the cache is parked (Al, 2026-10-28)"; caches `0330`'s regenerated flags, i.e. `knw_compare_rules()` | true |
| 18 | Habitat-map: #365 in flight, makes `0299` publish v3 from the restored build; the route batch 46's gate names as going up first | #365 `in-flight`, PR #366 open; batch 46 gate: "or goes up first from the published build" | true |
| 19 | #361 ordered against moves 25 and 26 only (`inst/NOTICE.md`) | Touches parse: `inst/NOTICE.md` in open moves 25, 26 only | true |
| 20 | Gradient: `research/fdis_export.md` in move 32; `CLAUDE.md` in moves 13, 25 to 28, 32 | Touches parse over unticked moves: fdis_export [32]; CLAUDE.md [13, 25, 26, 27, 28, 32] | true |
| 21 | Move 29 folded `research/fdis_export.md` first (#266, PR #364) | PR #364 closes #266, edits `research/fdis_export.md` | true |
| 22 | Batch 49 / #358: move 23 edited `scripts/0280-literature-verify.R` and the instructions file, merged in PR #363, 2026-12-06 | PR #363 files include both and `CLAUDE.md`; merged 2026-12-06T05:35:27Z | true |
| 23 | Batch 50: fresh 0.54.0 and later require `near_river_lfid` with a near-river table; `0330` stops for chinook | fresh NEWS under 0.54.0; `R/frs_habitat_predicates.R:174` refuses; #355 reproduces | true |
| 24 | Batch 50: the compile is a closure inside `knw_compare_rules()`; test file `tests/testthat/test-compare_rules.R` | `pred_of` at line 164 inside the function; file exists | true |
| 25 | Batch 50: fresh's open move on its connectivity step and parameter reads edits `R/frs_habitat_predicates.R`; 0.60.1 released | fresh backlog move 10 (#355 there, open), batch 11 Touches include it; release v0.60.1 2026-12-04 | true |
| 26 | Batch 51: 3,985 prose words against 3,000 | `research_check.sh` words=3985, `WORDS_MAX=3000` | true |
| 27 | Batch 51: six files name `research/grayling_habitat.md` | `git grep` (planning and logs excluded): CLAUDE.md, NEWS.md, data-raw/README.md, inst/NOTICE.md, research/README.md, research/baseline_anchoring.md | true |
| 28 | Batch 51 / #359 since PR #341 (#280) and PR #347 (#281) | both PRs merged 2026-12-04, close #280 and #281 | true |
| 29 | Single #275: no collection named for either store | #275 body measured 2026-12-04; no `data/*beaver*`/`*floodplain*` members files | true |
| 30 | Closed section: #263, #266, #267, #343 in PR #364; #304, #307 in PR #363; #331 in PR #367 | `closingIssuesReferences` of each PR | true |
| 31 | #177 batch 50 text | as 3, 23, 24, 25 | true |
| 32 | #345: moves 23 and 29 merged in PRs #363, #364; move 18 (#270) edited `CLAUDE.md`, `_pkgdown.yml`, `NAMESPACE`, PR #336 | PR #336 closes #245, #270 and edits all three | true |
| 33 | #345: "Run `/planning-init` once move 30 has merged" | move 32 claimed 05:53:53Z | **false** (Finding) |
| 34 | #358: move 23 merged in PR #363 (2026-12-06); moves 11, 25, 28 wait on it | table waits: 11 [10, 34], 25 [..., 34], 28 [..., 34] | true |
| 35 | #369 (round 3's fix): files citing `research/parameter_sets.md` are CLAUDE.md, NEWS.md, research/README.md, scripts/README.md, three `data-raw/parameter_sets_*.R`, and `research/habitat_literature.md`'s "Spawning" | `git grep 'parameter_sets\.md'` outside planning: exactly those (plus a log under `scripts/logs/`); `## Spawning` is a heading of the file | true |
| 36 | #369: #276's rearing scores left it at 2,750; #323's sections (PR #362) took it past | as 7 | true |
