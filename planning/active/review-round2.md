## Checklist read
- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped, lines over 700 characters cut there), plus "Documentation Staleness", "Secrets in Committed Files", ""Public bucket" ≠ listable: GetObject vs ListBucket". The other headings outside Mechanisms were not read (about 20).
- code-check-shell.md: "`aws s3 cp` cannot tell a missing key from a missing bucket"; 76 of 77 not read (the diff holds no script).
- code-check-spatial.md: "FWA `upstream_route_measure` misses the next segment's start"; 102 of 103 not read (the diff holds no spatial code).
- code-check-r.md: 0 read, 138 not read (the diff changes no R).
- index, diff and changed files read from file (the index's headings, not every line).

## Findings
- **[severity: bug]** l332.md (link#332's body, posted), `keys.parquet` table, `status` row, and the same words in i302.md (#302's body, posted) — "`no response`: no records that show the species using it at that stage (all six are spawning, which electrofishing does not sample)". **This is wording round 1 changed**, and the new words are false in both halves.
  - Records do exist. In the main checkout's FDIS fish table (`data/fdis/build/fish.rds`), fish coded spawning or spent (`SP`, `ST`) number 61 westslope cutthroat on 12 visits, 7 grayling on 4 visits and 1 coho on 1 visit. Bull trout has 62 on 34 visits. A further 1,862 cutthroat and 95 grayling are coded mature (`M`).
  - What sets the status is that the tuning reads spawner evidence for bull trout only: `knw_spawner_evidence()` refuses any other species, `scripts/0320-tune-run.R` calls it for BT, and `.tune_population()` (`R/tune_run.R`) returns no response when the species has none in that table. `vignettes/tuning-outcomes.Rmd` says it that way.
  - "Which electrofishing does not sample" also contradicts the word `tuned` in the same cell: bull trout spawning is tuned, on 513 electrofishing visits, and graded.
  - Why it matters: link will show this word on the map, and a reviewer would read that no spawning record exists for cutthroat or grayling. True wording: "not scored: the tuning reads evidence of spawning for bull trout only (all six are spawning)".
  - #301's body has the older sentence this came from ("Electrofishing does not sample spawning, so spawning is tuned for bull trout only"). It is unchanged on this branch.
  - **Rule:** none
- **[severity: fragile]** research/review_grades.md:26-27 ("It reads each segment's slope from the simpler network the curves were fitted on") and :112-113 ("For the grades, that and the new cuts together move no group's mean by more than 0.016"; **the second sentence is one round 1 reworded**) — the slopes come from another build of the simpler network, not the one the curves were fitted on, so a third thing also moves the grades.
  - The curves and published grades are on `fresh_default_minimal`, run `20261102_203300-60ab009d` (tokens `cut-min acc-v5`). This build's parents are `fresh_default_minimal_mad`, run `20261225_192738-1dab3620` (`cut-min-2 acc-v11`; link's `tuned_parent_540/builds.csv`).
  - The two are cut differently: BULK has 36,272 segments in the published one (`20261226_review_grade_check.txt`) and 36,371 in the new one (`tuned_parent_540/streams_parent/build.tsv`); PINE has 40,875 and 40,917. A segment's slope is taken over its own length, so slopes can differ where the cuts do. How much was not measured.
  - The 0.016 bound itself holds, because the comparison includes every cause. Only the list of causes is short, and "the simpler network" stands for two builds in the same bullet (the published grades' and, for link's km, the new one).
  - Say "from a newer build of the simpler network the curves were fitted on", and "that, the new cuts and the newer build's slopes together".
  - **Rule:** none

## Round 1's fixes, checked
- research/review_grades.md, near-river bullet: "The published grades measured it from the simpler network's segments" is what the code does (`knw_grade_species()` walks each segment's downstream end). "A single segment can move more, which was not measured" is right: the check logs only means. The cause list is the second finding.
- research/review_grades.md, the four rearing keys: holds in all 11 key and group rows. Coho is correctly left out.
- planning/active/task_plan.md, the same near-river sentence: holds.
- l332.md, `species_code`/`stage` row and the join sentence: hold against `R/lnk_scenario_export.R` at `ec033c70` (no such columns; `rearing` and `spawning` flags; species in the path) and against `STAGE=export`, which joins one key at a time.
- l332.md, the desktop GeoPackage question: carried over.
- l332.md, the near-river limit's last sentence: holds. i302.md's `species_code`/`stage` row: holds.

## Checked and holding
- All 30 rows of the two figure tables in research/review_grades.md equal their log lines, every cell (by script). The graded km sum to 58,815 from rounded rows, against 58,816 in the log.
- 902,391 rows is the sum of the six files. 14 keys, eight without grade rows and 9 files read back agree with the logs and code.
- The rule table and the `default` paragraph agree with the run log's key lines. The four near-river km agree with link's README, which calls them an upper bound.
- The reference rate, the withheld reason, the five-group floor, the one segment of another size (0 with a flow of their own), the 30-day copy and the manifest statements agree with the code. That the size differed because of a tie is the earlier archive's finding; this run's log shows only that the segment has no flow of its own.
- The NEWS bullet, README row, CLAUDE.md sentence and backlog line agree with the logs and the write-up. link#540 closed and link#680 merged on 2026-12-26, as #301's row says.
- Private text: searched the diff's added lines for home paths, network addresses and ports, database variables, machine labels, credentials and key forms, and email addresses, and the three issue texts for home paths, machine labels and private repository names; read both logs whole. No client, credential, host or path found.
