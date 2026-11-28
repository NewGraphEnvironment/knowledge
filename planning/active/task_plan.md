# Task: Backlog move 20: research files folded into topic statements (#272)

Backlog move 20 (batch 29): each research file the research-file check flags reads as one statement of what is
known, under the check's limits (at most 3,000 prose words, fewer than 3 issue-headed sections, a `**Verified:**`
date within 60 days), with every citation of the file checked and, where a file holds quotes, the quote checks
rerun. Members: #261, #263, #264, #265, #266, #267, #268, #269. When the plan finds a batch or a member is more
than one PR's work, this branch carries the first piece and each other piece stays its own issue for the next
sweep to place.

## Decided at the gate

No plan gate in this pane: the plan was drafted by the dispatched session and is parked for the coordinator's plan
gate. Mechanism decisions, made in the plan:

- **Size.** Eight folds (nine counting `research/grayling_life_history.md`, which #140 added and which has no issue
  yet) are three PRs, split by what a fold must keep intact:
  - **This PR (#272):** #261, #265, #268, #269. Each file sits at 3,200 to 3,900 prose words, so a fold is a trim
    to the limit, and none holds quotes or a script-checked pin.
  - **Next:** #263, #266, #267. The largest unquoted files (4,400 to 7,300 words); #267's headline table is pinned
    by `tests/testthat/test-tune_repick.R`, #263's settings are read by `data-raw/bayesian_alignment_check.R`, and
    #266 has the most citers (scripts, receipts, `inst/method/settings.csv`).
  - **Last:** #264 and a new issue for `research/grayling_life_history.md`. Both are quoted literature reviews
    (8,700 and 12,700 words) whose quotes `scripts/0280-literature-verify.R` checks through `QUOTED`: the quotes stay
    verbatim and the prose shortens around them.
  The two later PRs stay members of move 20 (their issues and the new one stay in the umbrella's table), so the
  next sweep places them in moves of their own.
- **#261's anchor: move it, do not retire the guard.** `rule_block()` in `data-raw/chinook_window_tune.R` finds the
  verdict rule by the `## Phase 2:` heading. The folded file has no phase headings, so the guard reads the rule
  from its own heading, `### The verdict rule` (kept verbatim, same text as first committed at `267fcd06`), to the
  next heading of level 2 or 3. The readings that the old block also held are tracked tables in
  `data/tune/flow_window/`; the guard's comment says so and no longer claims to hold them.
- **A fold keeps what others cite.** Each file's citers (CLAUDE.md, the other research files, scripts, tests,
  `inst/`, NEWS) are listed in `findings.md` and checked after the fold for the heading or figure each one names.
- **Folding deletes what a later finding superseded**, with "until #N, X" only where a reader needs it; git and the
  planning archive keep the order the work was done in. A file's header keeps its `Issues` and `Produced by`
  lines and gets a `**Verified:**` date from the day the fold is checked against its sources.

## Phase 1: the pattern, and #261 (`research/chinook_window_flow.md`)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 272 <branch> --batch 29` (T from `soul_published_tree`); on any line but `FREE`, build nothing and write the line under `## Open decisions`
- [ ] Record each file's citers in `findings.md` (done at the baseline; re-run `grep` before each fold)
- [ ] Fold the file: the answer (window flow does not beat MAD for chinook rearing), the readings, the stop rule, the
  checks, the caveats; Phase 1 and Phase 2 stop being sections; `Window flow on every segment (#42)` keeps its figures
  as a topic section without an issue in its heading
- [ ] Move `rule_block()`'s anchor as under "Decided at the gate"; prove it: extract the block from the file at
  `267fcd06` and from the folded file and compare (the guard's `git`/`readLines` lines run without the database)
- [ ] Update every citer: `CLAUDE.md`, `research/README.md`, `research/chinook_stream_size.md`, `R/link_flow.R`,
  `scripts/README.md`, `data-raw/chinook_window_flow.R`, `NEWS.md` wording where it names a heading
- [ ] `research_check.sh research/chinook_window_flow.md` reads OK

## Phase 2: #265 (`research/database_builds.md`)

- [ ] Re-run the citer grep, then fold to one statement: what a retune reads, where it can run, the round-trip cost,
  the structures a comparison runs, what a second database needs; "Verified" carries the fold's date
- [ ] Update citers (`CLAUDE.md`, `research/README.md`, `NEWS.md` if it names a section)
- [ ] `research_check.sh` reads OK

## Phase 3: #268 (`research/minimal_network_tuning.md`)

- [ ] Re-run the citer grep (`research/baseline_anchoring.md`, `research/habitat_thresholds_tuned.md`,
  `vignettes/tuning-stream-splits.Rmd`, `data-raw/README.md`, `CLAUDE.md`), then fold: the answer, the setups, the
  checks with their direction, what four groups cannot show
- [ ] Every figure the vignette or CLAUDE.md quotes from the file still matches it
- [ ] `research_check.sh` reads OK

## Phase 4: #269 (`research/rainbow_rearing_tuned.md`)

- [ ] Fold to the retired statement (link does not model rainbow trout on the published builds) with the tuning's
  last results kept as one short table; `research/habitat_thresholds_tuned.md` cites it, so every heading or
  figure it names there is kept or the citer updated in the same PR
- [ ] `research_check.sh` reads OK

## Phase 5: close out

- [ ] `research/README.md` rows say what each folded file now covers
- [ ] File the new issue for `research/grayling_life_history.md` (quoted fold, `QUOTED`), and update #272's body to name the three-PR split under `## Plan` / `## Decisions`
- [ ] `research_check.sh` over the four files reads OK for each; `bash $T/skills/_shared/research_check.sh --added origin/main` prints nothing for them
- [ ] `/code-check branch`, then `/planning-archive`, then `/gh-pr-push` (`Closes #261`, `#265`, `#268`, `#269` outside any code span; `#272` stays open for the later PRs)

## Validation

- [ ] Tests pass (`tests/testthat/test-data-dir.R`, `test-settings-register.R`, `test-vignette-data.R` read the research files' neighbours; run the whole suite once)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion
- A fold is proved by: the check's three limits for the file, every citer's named heading found, every figure the citers quote found in the folded text, `rule_block()` returning the same lines at the rule's first commit and now.
