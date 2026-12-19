# Code-check round 3: branch diff (#458 backlog pass)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14), `|` rows and evidence blocks skipped. No heading under "Rules that stand alone", Security or "Spreadsheets and PDFs" names a tool or shape this diff uses, so none was read beyond the index.
- code-check-r.md: no heading read (0 apply); the diff adds no R code.
- code-check-shell.md: no heading read (0 apply); the diff adds no shell code. The resume block in `progress.md` is a pasted command list, judged against the repo's public discipline.
- code-check-spatial.md: no heading read (0 apply); nothing spatial in the diff.

Checks run, read-only (every `tick` on a copy in the scratchpad; `git status` clean after):

- `backlog_moves.sh list`: no WARN. `tick` on a copy for each of the 15 open moves: each a clean `TICKED`, batches 55→74, 56→76, 57→77, 58→78, 59→79, 60→75. `next` names #312.
- `lanes` on the branch against `lanes` on `origin/main`'s file (`BACKLOG_ROOT` set): no UNKNOWN. Every pair main printed is still printed (no clash lost by batch 46's narrowing); the new CLASH pairs are the 13 findings.md lists plus 8/44, each recorded in task_plan.md's "Lanes the pass makes".
- `unplaced` over findings.md's `## Frozen set` (80): only #458 (exempt). Open today and unplaced: #459, #462, #463, #464 (named as left for the next pass) and #467 (filed by this pass for the next one); #460 and #461 are pull requests.
- findings.md's Draft against `planning/backlog.md`, paragraph by paragraph (stand-ins mapped to #465 and #466): every passage present verbatim bar the Verified block's go clause and #467's number, which the Draft's preamble names. task_plan.md's three issue drafts are byte-identical to the bodies of #465, #466 and #467.
- Facts re-read on `origin/main` (a09e5268): data rows 1027, 664 to 667, 1036, 1122, 1127, 1128, 1134 (file line N + 1); 34 WCT rearing rows (25 temperature, 5 velocity, 3 degree_days, 1 instream_flow); `research/coho_rearing.md` lines 246 to 249; `research/coho_incubation.md` line 229; `research/thermal_requirements.md` line 70; `0150` names no `UV_CONSTRAINT`; `0220`'s `stamp_paths` holds `"R"` and `git log -1 origin/main -- R` is c1701755; `0335` lines 164 to 165 and each rebuild's outputs; `vignette_bib.R`'s four bibliographies on main and five on PR #457's head; the three other bibliographies at `link` 0.78.1 and the Bayesian-practice one at 0.78.2 since its first commit (#204); `research_check.sh` on a detached `origin/main` (five flags today, `research/fdis_export.md` cleared by PR #460; the block's six is dated 2026-12-18); #442, #444, #447, #448, #449, #454, #455 and #1 bodies and dates; PR #457's backlog diff and file list; `research/window_low_flow.md` lines 14 and 140. `git merge-tree` of this branch with `origin/main` and with PR #457's head: clean.
- `uv run --script data-raw/public_sweep.py tree`: only `project_repo` hits on `progress.md`, the branch's own name (false positives). A grep of every added line for hosts, home paths, ports, logins and private repos: none.

## Mechanism

Every finding of rounds 1 and 2, and both below, is a fact about another artifact written from a restatement of it (an issue's wording, the writer's picture of a move, an earlier draft, a review's first-round fix) rather than read from the artifact's final state, then copied into several places that agree only because they were copied. Places it reaches, each checked against the artifact itself:

- Batch 74's works (`planning/backlog.md` 1643-1645, findings.md 246-247, task_plan.md 66): Brett 1952 and Konecki et al. 1995 "not held" holds; **Pess et al. 2002 "move 25's review found bears on no topic" is false (finding 1)**.
- Batch 74's degree-day and research-file sentences, Order row 74, #465: hold.
- Batch 75's Touches (`planning/backlog.md` 1687-1690, findings.md 290-293, task_plan.md 211-214, #466's body) and findings.md 86-89's reason for not narrowing: **`research/tuning/README.md` alone is wrong; an edit to `R/tuning_report.R` rewrites every generated page (finding 2)**.
- Batch 75's `link` versions, the outcomes helper's lines, PR #457's files: hold.
- Batch 46's narrowed Touches and the Verified clause on it: hold for every file `0335` reruns, plus `research/tuning/`. A promotion after move 59 merges also reruns `vignette_bib.R` over `vignettes/planning-method.bib`. That gives no concurrent edit, since move 8's branch sees that line only after move 59 is on `main`, so it is not a finding.
- Batches 76, 77, 78 and 79, Order rows 76 to 79, the Verified block, the `## Closed and transferred` line, the Moves rows' lanes, waits and models: hold.
- Copies across findings.md's Draft, task_plan.md, progress.md and the three issue bodies: agree with the file and with one another (finding 1 sits in two copies, finding 2 in five).

## Findings

- **[severity: bug]** planning/backlog.md:1644 (batch 74 prose), with the same words at planning/active/findings.md:247 (the Draft). The batch says Pess et al. 2002 is a work "which no coho file names and move 25's review found bears on no topic". Move 25's review found the opposite. Its round 1 fix wrote "Pess et al. 2002 bears on none". Its round 2 (`planning/archive/2026-12-issue-309-coho-life-history/review-round2.md`, the finding on findings.md:116-117) withdrew that: a work never searched for has not been read, "so nothing supports saying it bears on no topic". That round also judged the paper most likely the Snohomish coho spawner-abundance and land-use paper, bearing on `coho_spawning.md`'s topic. The triage settled on "named in no gaps section" only. A move-55 session reading the batch is told a prior review cleared the work as irrelevant. It may then drop it from the search, or file it without placing it in `research/coho_spawning.md`'s gaps. That file today says "None of the works the coho files list as not held bears on spawning", and batch 74's Touches does not name it. The rest of the clause ("which no coho file names") holds. Umbrella #465 and task_plan.md:66 do not carry the false half.
  - **Rule:** none

- **[severity: fragile]** planning/backlog.md:1690 (batch 75 Touches: `research/tuning/README.md`), with the same line in #466's body, task_plan.md:214 and findings.md:293. findings.md:86-89 gives the reason: moves 44 and 49 "edit across" `research/tuning/` and move 60 does not. Move 60 edits `R/tuning_report.R`, and every generated page pins that file's md5 in its provenance table (`research/tuning/chinook_rearing.md` line 170 on `origin/main`; the bull trout pages likewise). `test-tuning-report.R` holds each page byte for byte to a fresh run. So the edit rewrites all three pages, not only the README, and its plan must run `data-raw/tuning_reports.R`. PR #457 is the measured case: its edit of `R/tuning_report.R` changed the pin row of `bull_trout_rearing.md`, `bull_trout_spawning.md` and `chinook_rearing.md`. `lanes` prints the same pairs today, because moves 8, 44 and 49 name the directory. The record is still wrong in five copies: the move-60 session reads a one-file Touches, and Order row 75's "one bibliography rerun and one method-bundle rebuild" leaves out the page regeneration. Any later move that names a single page (the tuning-pages track's next key, for one) would read FREE against move 60.
  - **Rule:** none

index, diff and changed files read from file
