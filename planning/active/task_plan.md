# Task: Backlog move 29: research files folded, the second PR (#343)

Batch 42, the second of the three PRs the move's plan decided on 2026-11-28 (the first folded four files). Members:
#263 (`research/bayesian_alignment.md`, 4,836 prose words), #266 (`research/fdis_export.md`, 5,287 words, 6 issue-headed
sections, verified 2026-09-26) and #267 (`research/habitat_thresholds_tuned.md`, 7,275 words, 8 issue-headed sections).
Each should read as one statement of what is now known and pass `soul`'s `research_check.sh` (3,000 words, fewer than 3
issue-headed sections, a verified date inside 60 days). The folded file keeps every heading another file pins, so the
citing files do not change. Backlog move 29 waits on move 31 (merged in PR #356) and move 18 (merged in PR #336); both
have merged. Moves 27 and 13 wait on this one.

**Touches:** `research/bayesian_alignment.md`, `research/fdis_export.md`, `research/habitat_thresholds_tuned.md`,
`data-raw/bayesian_alignment_check.R`, `research/minimal_network_tuning.md`, `research/README.md`.

## Decided at the gate

No plan gate was answered in a pane: the plan is drafted for the coordinator's plan gate (headed `GATE=coordinator`).

- **Order of the folds:** `research/fdis_export.md` (#266) folds now, ahead of the gradient track's #322, which then adds
  to the folded file. A fold after #322 would make this move wait on an issue that has not started. (Decided in the plan:
  mechanism, not stored data.)
- **One PR, three folds, one phase each:** the files share one quote check, one anchor refresh and one citation sweep.
  If a fold proves more than one PR's work, the plan carries the first and files the rest as an issue naming move 29.
- **Order of the phases:** the smallest fold first (`fdis_export.md`), the thresholds file second (it has the most
  citers), the alignment file last because its check script must be run after every other edit to `R/tune_*.R`-citing
  text and its anchors drift with any later change to `R/`.
- **Nothing is deleted that a citer reads:** a fold keeps each pinned heading (list below) or rewords its citers in the
  same PR.

Pinned headings, each kept as written:

| file | headings | pinned by |
|---|---|---|
| `fdis_export.md` | "Placement", "The site span" | `CLAUDE.md`, `scripts/0230-fdis-load.R`; `research/discharge_resolution.md` |
| `habitat_thresholds_tuned.md` | "Limits"; the 1.96-SE table; the section the method and the cross-species table sit in | `bull_trout_tuned.md`, `chinook_rearing_tuned.md`; `tests/testthat/test-tune_repick.R`; seven `*_tuned.md` files, `minimal_network_tuning.md` |
| `bayesian_alignment.md` | "The steps", "The settings", "Choices with no settings key" | `data-raw/bayesian_alignment_check.R` finds them by heading |

Review changes (Plan review, 2026-12-05): the two pinned fdis headings carry issue numbers (`Placement (#91)`, `The site
span ... (#23, ...)`), so the fold renames them to plain "Placement" and "The site span" (the citers name only those
words) and the check then counts no issue-headed section for them; the thresholds file keeps a "Method" section, which
`CLAUDE.md`, `habitat_weights.md`, `field_gradient.md` and seven `*_tuned.md` files cite; the check does not count table
lines, so each key's numbers stay as tables and cost no prose words. **Escape if a fold stays over 3,000 prose words after
that:** move a stream (the earlier runs' record, the quoted-source detail) into a new non-issue-headed file under
`research/` with a pointer and a README row, or carry the first piece here and file the rest as an issue naming move 29.
Pass condition: `research_check.sh` reads `OK` for all four files.

## Phase 1: `research/fdis_export.md` (#266)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 343 <branch> --batch 42` (T from `soul_published_tree`); anything but `FREE` goes under `## Open decisions` and nothing of this batch is built
- [ ] Read every section against the code and tables it cites (`scripts/0230`-`0240`, `data/fdis_*`, `R/fdis*.R`); list each quantified sentence (`every`, `each`, `all N`, counts) with a measured verdict before editing
- [ ] Fold the six issue-headed sections (`#35`, `#91`, `#23`, `#121`, `#21`, and the dated "What the evidence says so far") into topic sections: the answer first, then contents and join structure, units and codes, defects, repeated surveys, placement, the site span, measured against modelled gradient, the workbook supplement; rename the two pinned headings to plain "Placement" and "The site span" (the citers, `CLAUDE.md:398`, `scripts/0230-fdis-load.R:53` and `research/discharge_resolution.md:54`, name only those words) and keep their text; start the `**Verified:**` line with the new date, since the check reads the first ISO date after it
- [ ] Drop superseded narrative (what each issue did and in what order); keep each measured fact with its date and producer in the header, never a number without its producer
- [ ] Re-date the header (`**Verified:**`) to the day read, naming what was re-read; `research_check.sh` reads OK
- [ ] Check every path and `#N` the folded text cites resolves (`gh issue view`, `ls`)

## Phase 2: `research/habitat_thresholds_tuned.md` (#267)

- [ ] Before building: the member re-check as Phase 1, `--batch 42`
- [ ] Put the answer first: the published run's picks and grades (the 2026-11-13 run on link's minimal network), then the question, the evidence and the method; keep "Limits" and the 1.96-SE table
- [ ] Fold the two earlier runs' sections (2026-11-04 full network, #92's run) into a "How the picks moved across runs" section that carries each number a reader needs once, with the run named, and drop the repeated per-run tables; keep the sections every citer names, or reword the citers' sentences in the same PR
- [ ] Keep each key's numbers in the file (see Open decisions); the thresholds table `data/thresholds.csv` is the machine copy
- [ ] Keep a "Method" section and "Which gradient is scored" (cited in the file's own prose); reword or keep, in the same PR, `CLAUDE.md`'s "Method and tie-break" quotation, `habitat_weights.md:21`, `field_gradient.md:24`, the seven `*_tuned.md` sentences that say "the method and the cross-species table are `habitat_thresholds_tuned.md`" and `minimal_network_tuning.md`'s pointer to "first results section" (now the opening results section by name)
- [ ] `tests/testthat/test-tune_repick.R` only names the file in a test title and pins no heading; run it (`NOT_CRAN=true`) to check that the 1.96-SE table the file prints still matches the replay
- [ ] Re-date the header; `research_check.sh` reads OK

## Phase 3: `research/bayesian_alignment.md` (#263) and the check script

- [ ] Before building: the member re-check as Phase 1, `--batch 42`
- [ ] Fold to under 3,000 prose words: each question's answer first, quotes kept only where a passage decides a row; keep "The steps", "The settings" and "Choices with no settings key" verbatim in heading and table rows
- [ ] `data-raw/bayesian_alignment_check.R`: change `n_quotes` to the quotes the fold leaves, and bring its 15 `file:line` anchors in `R/tune_run.R` and `R/tune_score.R` current
- [ ] Run last, after every other edit to `R/`-citing text: `Rscript data-raw/bayesian_alignment_check.R` (needs `pdftotext`); `FAILED` must be gone; commit its one log under `scripts/logs/habitat/` (an untracked `20261205_` log of the failing run sits there: delete it first, so one day has one log); add no `##` heading inside the three pinned tables' sections
- [ ] Re-date the header (record that the code lines were re-read at this commit); `research_check.sh` reads OK
- [ ] The article `vignettes/tuning-bayesian-practice.Rmd` states these findings and has its own quote check: run `MD=vignettes/tuning-bayesian-practice.Rmd Rscript data-raw/bayesian_alignment_check.R` and confirm the article's five quotes still verify

## Phase 4: README, citers and the sweep

- [ ] `research/README.md`: each of the three rows says what its folded file now covers
- [ ] Citation sweep: `grep -rn` each folded file's name and each pinned heading across `CLAUDE.md`, `scripts/`, `R/`, `tests/`, `vignettes/`, `research/`, `NEWS.md`, `data-raw/`, `inst/`, `_pkgdown.yml`, `vignettes/` (`tuning-method.Rmd`, `tuning-bayesian-practice.Rmd` and its `.bib`); every citer still resolves
- [ ] `research_check.sh` over the three files and `research/minimal_network_tuning.md` (stays OK)
- [ ] Measurement: prose words and issue-headed sections before and after, for the archive README

## Validation

- [ ] Tests pass (`NOT_CRAN=true Rscript -e 'devtools::test()'`; `test-tune_repick.R` first)
- [ ] `/code-check branch` clean (the quantified sentences of each folded file listed with a measured verdict)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive`, then `/gh-pr-push`; the PR body carries `Closes #263`, `Closes #266`, `Closes #267` and says it carries move 29's second batch (#343 closes by hand once batches complete)

## Owed at the end (reported, done after merge)

- [ ] Mark the move's batch 42 done in `planning/backlog.md` and release the in-flight claim once the PR merges (`/gh-pr-merge` step 9c does the claim)

## Open decisions

1. **Does `research/habitat_thresholds_tuned.md` keep each key's numbers until #211's generated pages carry them?** Recommended: yes, keep them (the fold removes repetition across runs, never a key's current numbers), and let #211 delete them when its pages land. The alternative drops the per-key tables now and leaves a reader without them until move 13.
