# Code-check round 3 of #368

## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading's index line names a tool, shape or
  pattern this diff uses (it edits `planning/backlog.md` and PWF markdown only, no R, shell, Python or spatial code); 0
  headings read in each, all skipped.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms`, table rows skipped.

Index, diff and changed files read from file.

## The mechanism

Both earlier findings, and the one below, share one assumption: **a fact drafted against the report's snapshot
(`origin/main` 2dfe4d75, 2026-12-05) still holds when the draft is applied at the go.** Between the report and the go,
three PRs merged (#367 at 05:19Z, #363 at 05:35Z, #364 at 05:47Z, all 2026-12-06 UTC). The go re-listed the issue set
and re-checked each batch's Touches against the moved `main` (task_plan.md, "`main` moved since the park ... none
changes a batch's Touches"), but did not re-derive the other facts the drafts carried: the status of a move named in
a sentence (rounds 1 and 2), and the list of files citing a research file a new issue asks to fold (this round). Its
reach is every drafted sentence that states something about the repo or another issue that one of those three PRs
could change: move and issue status, and what the three PRs edited (`CLAUDE.md`, `NEWS.md`, `research/README.md`,
`research/baseline_anchoring.md`, `research/habitat_literature.md`, `inst/NOTICE.md`, `scripts/0280-literature-verify.R`,
`scripts/README.md`, among others).

## Findings

- **[fragile]** #369's body (filed by this pass, 2026-12-06T05:55Z), second paragraph — "every heading another file
  cites (`CLAUDE.md`, `NEWS.md`, `research/README.md`, `scripts/README.md` and the three `data-raw/parameter_sets_*.R`
  scripts name it)" omits `research/habitat_literature.md`, which on `origin/main` cites `research/parameter_sets.md`
  twice, once by heading: line 125, "`parameter_sets.md`, "Spawning"". That citation was added by PR #367 (#331, commit
  36bff9fd), which merged at 05:19Z, after the report's snapshot and before #369 was filed. The list is the fold's
  instructions: a fold that renames or merges the `## Spawning` heading (the body asks it to lead "with what is now
  known for rearing and spawning together" and drop "the sections stacked by the issue that added them", which is
  exactly the spawning sections) breaks the one heading citation the list does not name. The same list stands in
  `planning/active/task_plan.md`'s draft (the PWF record, not live). Fix: add `research/habitat_literature.md` (its
  "Spawning" citation) to #369's list.
  - **Rule:** `code-check.md`, "A guard's scope, escape hatches, and remedies" (a restatement's member list, swept
    against the source of truth) and "The probe is broken before the world is" ("Fetch the authoritative copy of
    anything a claim rests on": the list was read from a snapshot `main` had moved past).

No other sentence in the population is false today.

## Round 2's wording

`planning/backlog.md` batch 49 and #358's body say move 23 edited `scripts/0280-literature-verify.R` and the
instructions file, merged in PR #363, 2026-12-06. `gh pr view 363 --json files` lists `CLAUDE.md`,
`scripts/0280-literature-verify.R` and `scripts/README.md`; merged 2026-12-06T05:35:27Z (UTC, as stored artifacts are
dated). True.

## Verdict table

Population (a): every sentence this branch wrote or changed in `planning/backlog.md` and the three umbrella bodies.
Population (b): live sentences elsewhere in `planning/backlog.md` and open umbrella bodies stating a fact this pass
changed. States read 2026-12-06 with `gh` and `git fetch`.

| location | sentence (short) | verdict | evidence |
|---|---|---|---|
| backlog.md Verified 2026-12-05 | 87 open; read #355, #359, #365 | true | dated record; #368 pass |
| same | premise: `knw_compare_rules()` passes no `near_river_lfid`, no `fresh` floor, fresh 0.57.1 installed | true | `R/compare_rules.R` on origin/main has no `near_river_lfid`; DESCRIPTION `fresh,` unversioned; `packageVersion("fresh")` 0.57.1 |
| same | #369 for `research/parameter_sets.md`, 5,125 words, 2,750 before PR #362 | true (dated measurement) | #369 body matches |
| same | #355 batch 50, #359 batch 51, #365 and #361 on habitat-map | true | table, batch sections, track line; #361 labelled `track:habitat-map` |
| same | at the go 80 open, seven of 87 closed (moves 23, 29, #331), #275 a single | true | #263 #266 #267 #343 closed by PR #364, #304 #307 by PR #363, #331 by PR #367; 81 open now = 80 + #369 (filed 05:55Z) |
| backlog.md table row 8 | batches 13, 23, 46, 50; 7 issues | true | #63 #148 #72 #203 #348 #349 #355 all open |
| backlog.md table row 32 | batches 45, 51; 3 issues; waits 23, 29, 30 | true | #333 #346 #359 open; `lanes` CLASH 30 32 ordered |
| tracks, baselines | #331 done in PR #367 | true | PR #367 closes #331 |
| tracks, speed | #101 parked, after batch 50, both edit `R/compare_rules.R` | true | #101 body: "the cache is parked (Al, 2026-10-28)"; the comparison's regeneration of `default` is in `R/compare_rules.R` |
| tracks, habitat-map | #365 in flight, publishes v3 from the restored build, before the upload | true | #365 labelled `in-flight`, PR #366 open; batch 46's gate names the "goes up first" route |
| tracks, habitat-map | #361 ordered only against moves editing `inst/NOTICE.md` (25 and 26) | true | Touches: batches 35, 36 (move 25), 37 (move 26); no other open batch lists it |
| tracks, gradient | `fdis_export.md` in move 32; `CLAUDE.md` in moves 13, 25 to 28 and 32 | true as the Touches lines read | `lanes` CLAUDE.md clashes are exactly 13, 25, 26, 27, 28, 32; move 34's guarded-copy line edit is named in words, which batch 48 says the file's line-edit rule exempts |
| tracks, gradient | move 29 folded `fdis_export.md` first (#266, PR #364) | true | PR #364 files include `research/fdis_export.md`; closes #266 |
| batch 49 (move 34) | came after move 23, which edited 0280 and the instructions file, PR #363, 2026-12-06 | true | PR #363 files; merged 2026-12-06T05:35Z |
| batch 50 section | fresh 0.54.0+ require `near_river_lfid`; `frs_habitat_classify()` passes it; `R/known_spawning.R` passes it; compile is a closure | true | `R/known_spawning.R:112` passes it; `R/compare_rules.R:162-167` closure |
| batch 50 section | Touches `tests/testthat/test-compare_rules.R` (no "new") | true | file exists on origin/main |
| batch 50 section | fresh's open backlog move on connectivity and parameter reads; 0.57.1 installed, 0.60.1 released | true | fresh#355 "Backlog move 10: connectivity step, parameter reads..."; fresh release v0.60.1 latest |
| batch 51 section | 3,985 words; files naming it: README, baseline_anchoring, CLAUDE.md, data-raw/README, NOTICE, NEWS | true | `git grep -l grayling_habitat origin/main` gives exactly those six (PR #367 edited baseline_anchoring and kept the citation) |
| batch 51 section | move 30's folds edit `research/README.md`, so 32 waits on 30 | true | batch 43 Touches; table |
| singles, #275 | split from move 23, left for this pass; no open move builds its stores; gate settles collections, none yet named | true | #275 body's "Split from move 23" section: no collection named `Beaver` or `Floodplain` |
| Closed and transferred | #263 #266 #267 #343 by PR #364; #304 #307 by PR #363; #331 by PR #367 | true | `closingIssuesReferences` of each PR |
| #177 body, batch 50 | as batch 50 section; owner's word at #368's gate 2026-12-06 | true | #368 body "Answered at the plan gate, 2026-12-06" |
| #177 body, para 2 | waits on moves 12, 13, 19, 27 and 32 | true | table row 8 |
| #345 body, para 2 | waits on 29, 23, 30; 23 and 29 merged in #363, #364; run once move 30 merged | true | table; PRs merged |
| #345 body, batch 51 | file list, touches | true | as batch 51 |
| #358 body, para 2 | came after move 23, PR #363 2026-12-06; moves 11, 25, 28 wait on it; run now | true | table: 11 waits 10, 34; 25 and 28 list 34; 13, 26, 27 do not |
| #369 body (filed by this pass) | files citing `parameter_sets.md` headings | **false** | omits `research/habitat_literature.md:125` ("Spawning"), added by PR #367 before #369 was filed |
| backlog.md batch 45 (move 32) | waits on move 29 and move 23 | true (met conditions) | order sentence, not status |
| backlog.md batch 47 / #357 body | waits on move 23 | accepted | met wait condition (brief) |
| backlog.md batch 48 | quote checks of moves 29, 30 and 31 run on the copy on `main` when they run | true | 29 and 31 ran on the copy then on `main` |
| backlog.md batch 43, #344 body | after move 29 and move 31 | true (met conditions) | both merged |
| backlog.md singles #329, #131 line, settings single | after move 29 / moves 29 to 31 | true (orderings) | met or pending as ordered |
| other open umbrella bodies (#180, #232, #309, #310, #312, #313) | any sentence on moves 23 or 29, the closed issues, #355 #359 #361 #365 #369 | none present | grep of each body |
| `lanes` | every CLASH pair ordered | true | `backlog_moves.sh lanes` rc 0; each CLASH pair has one move waiting on the other |
