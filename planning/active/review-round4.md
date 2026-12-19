# Code-check round 4: #458 (backlog sweep 2026-12-18)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under `## Mechanisms`, table rows and evidence blocks skipped; none of the
  other headings, since the diff holds no code.
- `code-check-shell.md`: 3 headings read ("A verification command can be shadowed by a shell function or alias",
  "A sed/awk range can run to EOF", "`grep -c` prints the count AND exits 1 when it is zero"), for the probes this round
  ran; the rest not read (the diff adds no shell).
- `code-check-r.md`: no headings read (the diff adds no R).
- `code-check-spatial.md`: no headings read (the diff adds no spatial code).

## Mechanical checks (2026-12-19, on HEAD 5ebf7072, `origin/main` a09e5268)

- `backlog_moves.sh list`: rc 0, no WARN; 15 open or waiting moves, moves 55 to 60 as written.
- `tick` on a copy under the scratchpad, once for each of the 15 moves not ticked: every one `TICKED`, rc 0, with the
  batches its row names. The tracked file was not written (`git status` clean).
- `lanes`: rc 0, no `UNKNOWN`. The pass's pairs match findings.md's Lanes block. Its 44/60 and 49/60 lines still carry
  the old "(a directory over research/tuning/README.md)" note, and the paragraph under the block explains that round 3
  widened the path. `CLASH 8 44: research/tuning` is the pair the owner is to be told of in the PR body.
- `next`: `/planning-init #312`. `free`: seven moves, among them #465, #449, #447 and #448. `prwaits`: none.
- `unplaced` over findings.md's `## Frozen set` (80 numbers, the same as the git dir's `backlog_frozen.txt`): prints
  only `#458`.
- Draft against file: every `+` line of the backlog diff is in findings.md's Draft with the placeholders swapped. The
  five lines that are not are the go additions the Draft's header names. Umbrella bodies: #465, #466 and #467 match
  task_plan.md's three drafted bodies exactly once whitespace is normalised.
- `data-raw/public_sweep.py tree`: exit 1, on six `project_repo` hits in `planning/active/progress.md`. The pattern
  matches the branch name (`backlog-sweep-2026`). `/planning-archive` moves the file under the exempt
  `planning/archive/`, as it did for the earlier sweeps' files. Nothing private: noted, not a finding.

## Round 3's fixes against their sources

- Batch 74's Pess et al. 2002 clause: holds. #444's body says none of the three works was searched for. The #309
  archive's findings.md lines 116 to 119 list Pess et al. 2002 as never searched and named in no gaps section. Its
  review-round2.md lines 55 to 60 identify the paper as most likely the Snohomish spawner-abundance paper, bearing on
  `coho_spawning.md`'s topic. A grep of `research/` finds no Pess 2002. `research/coho_rearing.md` lines 246 to 249
  list Brett 1952 and Konecki et al. 1995 as not held. `research/coho_spawning.md` line 236 ("None of the works the coho
  files list as not held bears on spawning") is the line the move would revise, so its place on Touches holds.
- Batch 75: holds. All three generated pages pin `R/tuning_report.R`'s md5
  (`bull_trout_rearing.md`:151, `bull_trout_spawning.md`:148, `chinook_rearing.md`:170). The README carries no pin,
  and `.knw_report_readme()` in the same file writes it. `test-tuning-report.R` holds the pages and the README to a
  fresh run byte for byte. On PR #457's head, `data-raw/vignette_method.R` lines 566 to 568 take `outcomes` from
  `.knw_report_outcomes()`, and `checks_away` is built as names at line 840. Touches, why-here and Order row 75 agree,
  in the file, in findings.md, in task_plan.md and in #466's body.

## Enumeration

Every sentence and table cell this pass added to `planning/backlog.md` that states a fact about another artifact.

| claim location | claim | artifact read | verdict |
|---|---|---|---|
| Verified | 80 open issues | findings.md frozen set (80), `backlog_frozen.txt` (same) | holds |
| Verified | eight issues read, #1 left at move 27's gate per PR #457 | PR #457's backlog diff (carry line, move 27 row), its body ("Relates to #1") | holds |
| Verified | their comments: none | `gh api` comments = 0 for all eight | holds |
| Verified | premises against 786f5290 | `git merge-base` history (the branch point) | holds |
| Verified | row 1027's note: CV about 36 % | `data/literature_evidence.csv` data row 1027 at 786f5290 and HEAD | holds |
| Verified | rows 664, 665 record no coho degree-days | data rows 664, 665 (`none`, `to_hatch`, `to_emergence`) | holds |
| Verified | none of the 34 WCT rearing rows is gradient, width or discharge | csv: 25 temperature, 5 velocity, 3 degree_days, 1 instream_flow | holds |
| Verified | `0150` sets no `UV_CONSTRAINT` | grep of `scripts/0150-store.R`: no match | holds |
| Verified | `0220` stamps on all of `R/` | `stamp_paths`, `0220` line 101 | holds |
| Verified | stamp moved since #449 to the merge into #365's branch, which touches no parser file | `git log -1 786f5290 -- <stamp paths>` = c1701755; its diff against main (2nd parent) touches no parser file | holds |
| Verified | `0280` checks research files alone only beside stub tables | `0280` header lines 7 to 9; CLAUDE.md line 598 | holds |
| Verified | PR #457 adds `tuning-outcomes.Rmd`, edits `vignette_bib.R`, leaves the Bayesian bib at 0.78.2 | PR #457 file list; its head's bib, `version = {0.78.2}` | holds |
| Verified | cred's open issue on the reader's version, searched `markitdown` | search: cred#82, open | holds |
| Verified | wet's open donor-departure issue and open move on the departure scripts | search: wet#118 and wet#341, open | holds |
| Verified | research-file check flagged six files | `research_check.sh` on a detached 786f5290 (`RESEARCH_NOW=2026-12-18`): six FLAG | holds |
| Verified | five carried: #432/#433 (move 51), #431 (move 52), #427 (tuning-pages track), #329 | issue titles; backlog rows 70, 71 and the tracks line | holds |
| Verified | #467: `flow_requirements.md` at 3,026 words, over since PR #450 | `research_check.sh` at 12b491a8^1 (2,986, OK) and 12b491a8 (3,026, FLAG) | holds |
| Verified | moves 55 to 60; 59 and 60 wait on 27 | `list` | holds |
| Verified | batch 46's Touches names the files a promotion rewrites | `0335` lines 164 to 165; each rebuild script's outputs | holds |
| Verified | #449 ranked first, a recurrence | task_plan.md "Ranked top three" | holds (a ranking, not the file's order) |
| Verified | no closures | the pass closed nothing (#431 closed by PR #460) | holds |
| Verified | at the go 83 open | 80 − #431 + #459, #462, #463, #464 | holds |
| Verified | #431 closed, done in PR #460 (move 52) | `gh` #431 CLOSED; move 52 row | holds |
| Verified | #459, #462, #463, #464 filed since the report | `gh api`: issues (not PRs), created 2026-12-18/19, outside the frozen set | holds |
| Moves 55 to 60 | umbrella, batches, issue counts, lanes, waits | `list`, `tick` on a copy, umbrella bodies | holds |
| Order 74 | one `0280` run; move 60 appends a row, neither waits | #455 body; batch 75 Touches | holds |
| Order 75 | gate, and one rerun, rebuild and regeneration | #454, #455; `0335`; `R/tuning_report.R` pins | holds |
| Order 76 | gate: #449's options 1 and 2; five GeoPackages rewritten | #449 body; five tracked `fiss_sites_*.gpkg` | holds |
| Order 76 | recurred: stamp moved with a commit touching no parser file | as Verified above | holds |
| Order 77 | gate and why-here | #447 body | holds |
| Order 78 | gate: flag, or ask wet; gauge table from move 26; wet's monthly error | #448 body; move 26 row (PR #450) | holds |
| Order 79 | plan drafted and reviewed at move 27; menu restructured | #1 body, "Plan carried from move 27"; PR #457 | holds |
| Batch 46 Touches | the promotion's files in place of `inst/vignette-data/` | `0335` rebuild list; outputs of `vignette_chinook.R`, `vignette_context.R`, `readme_figure.R`, `vignette_method.R`, `vignette_bib.R`; `research/tuning/` rerun by hand (`0335` lines 32 to 34) | holds |
| Batch 74 | #442 filed 2026-12-15 by #412's review | #442 created_at, body | holds |
| Batch 74 | note says about 36 %, page prints 3 to 6 % across a line break; research file needs no edit | #442 body | holds |
| Batch 74 | #444 filed 2026-12-15 from move 25 | #444 created_at, body ("Follow-ups from move 25 (#309)") | holds |
| Batch 74 | Brett 1952 and Konecki 1995 listed not held in `coho_rearing.md` | `research/coho_rearing.md` 246 to 249 | holds |
| Batch 74 | Pess 2002 never searched, in no gaps section, likely the Snohomish paper bearing on spawning (round 3) | #309 archive findings.md 116 to 119, review-round2.md 55 to 60; grep of `research/` | holds |
| Batch 74 | Sandercock's relayed total; original Fraser et al. 1983; relayed-value rule | #444 body | holds |
| Batch 74 | eight CO `degree_days` rows: four none, four qualitative | csv rows 664 to 667 (`none`), 1122, 1127, 1128, 1134 (`qual`) | holds |
| Batch 74 | `0280` counts degree-day totals by species and stage | `0280` lines 99 to 108, 727 | holds |
| Batch 74 | research-only mode in place of the stub-table recipe | #444 body; CLAUDE.md line 598 | holds |
| Batch 74 | row 1036's item asks for no change unless room is found | #444 body (left out for the word limit; cited elsewhere) | holds |
| Batch 74 | `coho_incubation.md`'s "data rows 664 and 665 record none" | `research/coho_incubation.md` 229 | holds |
| Batch 74 | `thermal_requirements.md`'s "No source read gives degree-days to emergence for ... CO" | `research/thermal_requirements.md` 70 on main, 80 on PR #461's head (sentence kept) | holds |
| Batch 74 | move 51 re-verifies `thermal_requirements.md` | PR #461 (move 51, open) edits it | holds |
| Batch 74 | move 60 appends #455's WCT row | batch 75; #455 body | holds |
| Batch 74 | store update is where #447's omission bites | #447 body | holds |
| Batch 74 Touches | eight paths, `coho_spawning.md` among them (round 3) | `coho_spawning.md` 236; #465 body | holds |
| Batch 75 | #454, #455 filed 2026-12-17 from move 27; PR adds the outcomes article, edits the bib script | created_at; PR #457 file list | holds |
| Batch 75 | `vignette_bib.R` sets versions from the chinook ledger (0.78.1) | `vignette_bib.R` 127 to 131; `tuning-method.bib` 0.78.1 | holds |
| Batch 75 | the Bayesian bib has cited 0.78.2 since #204 | bib line 15; `git log`: one commit, 96d744f2f (#204) | holds |
| Batch 75 | `outcomes` carries the names of checks pointing away, not values | #455 body; PR #457 `R/tuning_report.R` 840 | holds |
| Batch 75 | on move 27's branch the bundle takes them from the report helper (round 3) | PR #457 `vignette_method.R` 566 to 568 | holds |
| Batch 75 | each key's generated page pins the helper's md5 (round 3) | three pages, pin rows | holds |
| Batch 75 | the helper writes the README's table (round 3) | `.knw_report_readme()`, `R/tuning_report.R` 788 | holds |
| Batch 75 | an edit regenerates every page under `research/tuning/` (round 3) | `test-tuning-report.R` lines 4, 388 | holds |
| Batch 75 | WCT row read by #331's rule | #455 body | holds |
| Batch 75 | a promotion reruns the bib script | `0335` 164 to 165 | holds |
| Batch 75 | gate: 0.78.1 or 0.78.2, which its full-network discussion names | #454 body | holds |
| Batch 75 Touches | eleven paths, `research/tuning/` (round 3) | lanes; #466 body | holds (`tuning-outcomes.*` only on PR #457, accepted) |
| Batch 76 | #449 filed 2026-12-16 from move 43 | created_at; body (#405's branch; move 43 = #405) | holds |
| Batch 76 | stamp paths: script, all of `R/`, codes table, seen list, fetch files | `0220` 101 to 102; #449 body | holds |
| Batch 76 | a rerun differs by one field, rows unchanged | #449 body | holds |
| Batch 76 | options 1 and 2 as described | #449 body | holds |
| Batch 76 | option 2 edits `fdis_export.md`, which move 52 folds | #449 option 2; move 52 row (done) | holds |
| Batch 76 | the five groups' GeoPackages; rerun `0220` and `0225` | 5 tracked `fiss_sites_*.gpkg`; #449 option 2 | holds |
| Batch 77 | #447 filed 2026-12-16 from move 50; since #430 every build and update needs `UV_CONSTRAINT` | #447 created_at, body | holds |
| Batch 77 | gate: set it in `0150` and drop it when cred's issue is done, or wait on cred | #447 body | holds |
| Batch 77 | move 53 "whose plan is parked" | move 53's branch on origin; #452's body | **wrong** (finding 1) |
| Batch 77 | shares `0150` with move 53 | lanes `CLASH 53 57` | holds |
| Batch 77 Touches | `research/pdf_reader.md` | #447 body; the file exists | holds |
| Batch 78 | #448 filed 2026-12-16 by move 26, the segment piece of #227 | created_at, body | holds |
| Batch 78 | 24 to 34 % under 100 km², 62 to 76 % at 1,000 km² and more | #448 body | holds |
| Batch 78 | flag route: a need in `flow_requirements.md`, window flows rerun first (output ignored) | #448 body | holds |
| Batch 78 | wet's donor method: a window mean's departure carried well, a 7-day minimum poorly | #448 body; wet#118 open | holds |
| Batch 78 | routed PCIC a median 17 % high in July and August | #448 body | holds |
| Batch 79 | #1 filed 2026-09-03; split from move 7; left out of move 17; batch 38 of move 27 until its gate on 2026-12-17 | #1 created_at, body "History"; PR #457 carry line | holds |
| Batch 79 | body carries the plan: bundle with md5s, reader's order, worked case, limits from code, references, `_pkgdown.yml` entry | #1 body, "Plan carried from move 27" | holds |
| Batch 79 | shares `_pkgdown.yml`, the navbar test and the bib script with move 27 | #1 body; lanes `CLASH 27 59` | holds |
| Batch 79 | shares `inst/NOTICE.md` with move 54 and the bib script with move 60 | lanes `CLASH 54 59`, `CLASH 59 60` | holds |
| Closed and transferred | #431: move 52's umbrella and its one member, done in PR #460 | move 52 row (1 issue); `gh` #431 CLOSED | holds |

**Count:** 82 claims; 81 hold and 1 is wrong.

Copies of the facts each round changed: the round 1 to 3 facts (the evidence-table clash with move 60, Brett and
Konecki not held, the Pess 2002 clause, `research/tuning/` on batches 46 and 75, `coho_spawning.md` on batch 74, "one
regeneration of the tuning pages", the pin and README sentence) read the same in the file and in findings.md (Premises
lines 31 to 51, Lanes note lines 83 to 91, Draft). They read the same in task_plan.md (batch 74 and 75 summaries lines
63 to 75, lanes lines 111 to 119, the umbrella drafts) and in #465's and #466's bodies (whitespace-normalised equal to
the drafts). No two copies disagree. The one wrong fact below has a second copy in findings.md's Draft (line 324).

## Findings

- **[severity: fragile]** planning/backlog.md:1719 (batch 77 prose), and its copy in planning/active/findings.md:324
  (the Draft). "It shares `scripts/0150-store.R` with move 53, whose plan is parked." This was no longer true when the
  text was written at the go (2026-12-19). Move 53's branch `452-backlog-move-53-a-build-checks-an-upload` on origin
  holds its Phase 1, commit 1b87fc58 (2026-12-18). Phase 1 wires a missing-file check into `0150`'s build and update
  (`ALLOW_MISSING_FILES`, `ZOTERO_DIR`), and the branch's commits go on into Phase 2 (#437). #452's body also carries
  "Answered at the plan gate, 2026-12-18". The sentence's conclusion holds: the moves share the file, and whichever
  merges second brings `main` in. But a move-57 session reads "parked" as a plan that has not started, and
  task_plan.md:20 decided not to reopen move 53's plan for #447 on that premise. #447's fix lands on top of an `0150`
  build and update path that move 53 has already changed. findings.md:23 and task_plan.md:20 date their "parked" to
  2026-12-18 and are records, so only the present-tense copies are wrong. A fix, in both copies: "with move 53, whose
  branch already edits the build and update path (a check for files not on disk)".
  - **Rule:** code-check.md "The probe is broken before the world is"

Not findings, for the record:
- Batch 70's prose and Order row 70 ("No open move edits either file") are pre-existing text. Batch 74 now edits
  `research/thermal_requirements.md`, but move 51 is already built (PR #461, open), and batch 74 names the shared file
  and which move brings `main` in. Out of scope.
- The public sweep's six `project_repo` hits are the branch name in `planning/active/progress.md`, and
  `/planning-archive` clears them (see Mechanical checks).

index, diff and changed files read from file
