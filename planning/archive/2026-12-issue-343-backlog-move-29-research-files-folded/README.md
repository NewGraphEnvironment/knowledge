## Outcome

Backlog move 29's second batch (batch 42): `research/fdis_export.md` (#266), `research/habitat_thresholds_tuned.md`
(#267) and `research/bayesian_alignment.md` (#263) each folded into one statement of what is now known, under the
research-file check's limits. The fdis file now opens with what the export is and adds, and keeps "Placement" and "The
site span" as plain headings for their citers. The thresholds file opens with the published run on link's minimal
network (every key's numbers kept as tables, the owner's D1), carries the published run's checks from
`data/compare/checks.csv` for the first time, and puts #92's and #145's runs into one "How the picks moved across runs"
table. The alignment file keeps its three pinned tables, with the 15 code anchors brought current, and drops six
quotes that decided no row; its check passes again (it had failed on `main` since PRs #325 and #341 moved the lines).
One stale claim was found while folding (fresh#266 called open; it closed 2026-10-28). The review taught the lesson of
the fold: shortening a sentence drops the qualifier that made its number true (the run, the population, the
denominator, the scope). Four `/code-check` rounds found 9, 9 (two inside round 1's fixes), 8 and 1, and the loop ended on
an enumeration of all 195 number-bearing sentences and built tables. One sentence, wrong twice (the ladder-top
reading), was cut rather than reworded a third time.

## Measurement

| file | prose words, before → after | issue-headed sections | verified |
|---|---|---|---|
| `research/fdis_export.md` | 5,287 → 2,977 | 6 → 0 | 2026-09-26 → 2026-12-05 |
| `research/habitat_thresholds_tuned.md` | 7,275 → 2,475 | 8 → 0 | 2026-11-13 → 2026-12-05 |
| `research/bayesian_alignment.md` | 4,836 → 2,888 | 0 → 0 | 2026-11-12 → 2026-12-05 |

The plan forecast cuts of 43 %, 59 % and 38 %; the folds cut 44 %, 66 % and 40 %. `research_check.sh` reads OK on all
three and on `research/minimal_network_tuning.md` (untouched). `fdis_export.md` has about 20 words of room, so its next
edit must take words out as it adds them. Tests: 505 blocks, 0 failed or errored, 4 skipped.

## Evidence

`scripts/logs/habitat/20261205_bayesian_alignment_check*` (PASS on the file, 17 quotes; on the article, 5 quotes).
The review rounds are `review-round*.md` in this directory, with the 195-entry enumeration in `review-round3.md`.

## Owed

- Mark the move's batch 42 done in `planning/backlog.md` and release the in-flight claim once the PR merges (`/gh-pr-merge` step 9c does the claim)

Closed by: the pull request for branch 343-backlog-move-29-research-files-folded-th
