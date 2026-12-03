# Code-check round 2 — branch review (#276)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); the other 25 H3s (stand-alone, Security, Spreadsheets and PDFs) not read.
- code-check-r.md: 2 headings read in full ("`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "`stats::aggregate()` has three separate silent behaviours, and each fails in a different direction"), the rest by their index lines; 135 not read.
- code-check-shell.md: 1 heading read ("Git plumbing calls whose default answers a different question"); 76 not read.
- code-check-spatial.md: 0 read (the diff has no spatial code); 101 not read.
- Index, diff and changed files read from file.

## What each token covers against what the guarded code reads

Measured at HEAD f61b87d1 without running the scoring script: every path in the clean-tree list is tracked (`git ls-files`), so none is a misspelled pathspec that `git status` would answer with nothing; the verdict-rule lookup still resolves to 6464baa6 under the file's earlier name; `status.showUntrackedFiles` is unset on this checkout.

| token | computed from | guarded code also reads | covered? |
|---|---|---|---|
| (a) `git status --porcelain` clean | research file, the script, `R/`, `DESCRIPTION`, `ch_sets.csv`, `ch_set_methods.csv`, and since f61b87d1 `data/tune/CH_rear_{summary,tune,groups,honest}.csv` | an untracked `R/*.R` (sourced by `load_all()`) | only while `status.showUntrackedFiles` is not `no` (finding 2) |
| | | a tracked path flagged assume-unchanged or skip-worktree | no (`git status` skips it); not set here |
| | | `NAMESPACE`, installed packages, R version | no; the control is the backstop (as round 1) |
| (b) verdict-rule block unchanged since its first commit | `### The verdict rule` to the next H2/H3, trailing blanks trimmed | `### What is scored` | no; accepted |
| | | the code applying it (`verdict()`, `seed_best()`, `pair()`) | via (a) only; `verdict()`'s two readings of "best" differ on a tie (finding 3) |
| (c) evidence md5s | `visits_link`, `visits_species`, `walks` against `CH_rear_summary.csv`'s `evidence_md5` | nothing else in `EVIDENCE_DIR` | yes; the reference side is now under (a) |
| control | rules, `dev_heldout` (6 dp), pick, recommended, region, `n_in`, `n_detect_in`, converged, folds, population, honest sum, seed count, boot share | the set rows' `mad_m3s` reading and `.set_rule_in()` | no published rule reads `mad_m3s`; the rendering checks and `test-set_rule_in.R` cover `.set_rule_in()`, and `mad_m3s`'s values are under (c) |

Round 1's fixes re-checked: the four `CH_rear_*` paths exist and are tracked; "five rearing rules, four of which ... to score" matches `ch_sets.csv` (R1 to R5 on the folders, R5 `example_testing` listing 1 group); "on fwapg's one group's reaches 22.7" holds, and exactly one fwapg group's difference passes 12 (the largest wet one is 11.93); the planning file no longer names a machine and no other branch file does.

## Findings

- **[severity: bug]** research/parameter_sets.md:224 — "1,893 chinook reaches marked spawning in 126 groups" attaches the group count of all chinook rows to the spawning rows. In bcfishpass's `data/user_habitat_classification.csv` at the pinned commit `7bafb952`, the 1,949 CH rows lie in 126 groups, but the 1,893 rows with `spawning = 1` lie in 125 (the 22 marked not spawning are `spawning = -1`, which holds). `planning/active/findings.md:64` records the counts correctly ("1,949 CH rows in 126 groups, 1,893 spawning"); the research file's compression moved the 126 onto the wrong population. Write "in 125 groups", or "1,949 chinook rows in 126 groups, 1,893 of them marked spawning".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** data-raw/parameter_sets_score.R:58 — the clean-tree check runs `git status --porcelain` without `--untracked-files=all`. Under a user config with `status.showUntrackedFiles=no` it prints no `??` line for a new untracked file in `R/`, which `pkgload::load_all()` sources, so the run passes the check while `knowledge_head` in `ch_rear_run.csv` does not reproduce it, the case the refusal message exists for. Pass `--untracked-files=all`.
  - **Rule:** code-check-shell.md "Git plumbing calls whose default answers a different question"

- **[severity: fragile]** data-raw/parameter_sets_score.R:288, 293 — `verdict()` reads "the set is the best rule" two ways. On seed 54 it is `ddev_best == 0`, which is true for every rule tied with the best (a set whose in/out pattern equals the best rule's). On seeds 55 to 58, `seed_best()` takes `which.min(dev_heldout)` over the rule rows, which returns the first tied row, and every published row precedes the set rows in `grid_joint`. A set that ties the best published rule therefore counts as best on the main folds and never on the other seeds, so it can never reach "beats" and reads "matches", by a definition the committed verdict rule does not state. No effect on this run (every set row is 210 or more behind the best, and the grid has no 5 % width rung that `set_fptwg` could duplicate), but the script is the committed implementation of the pre-registered rule and will be rerun after a promotion. Compare each seed's set total with that seed's minimum (`s$rules$ddev_best[s$rules$rule == r] == 0`), as the main seed does.
  - **Rule:** none

Everything else checked against the tables, the log and the code holds: every number in the Short answer, both tables of set rows, the fold table and its fold-4 sentence, the `example_psf_fraser` paragraph, the width-against-MAD table and its split by `example_cwf`'s method, the agreement table and its 1.5 %, 8.4 % and 12.9 %, the caveats' counts, the spawning thresholds against `ch_sets.csv`, six example folders and `parameters/` last changed at `1fae4eae67` on 2026-07-07 (GitHub's API at the pinned commit), NEWS, `research/README.md`, `scripts/README.md` and the `CLAUDE.md` entry.

index, diff and changed files read from file
