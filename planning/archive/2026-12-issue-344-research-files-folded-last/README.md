## Outcome

`research/bull_trout_life_history.md` (8,745 prose words) and `research/grayling_life_history.md` (12,690) are split by
topic into four bull trout files (`bull_trout_forms.md`, `bull_trout_migration.md`, `bull_trout_redds.md`,
`bull_trout_juveniles.md`) and six grayling files (`grayling_forms.md`, `grayling_movements.md`,
`grayling_spawning.md`, `grayling_spawning_sites.md`, `grayling_fry.md`, `grayling_summer.md`), each under the
research-file check's 3,000 words and with its own `Verified` date. The issues asked for one file each with the prose
shortened, but the research-file check counts a quote's whole `> "…" (key, p. N)` line, and the quotes alone are 4,754
and 6,969 words, so one file each could not meet the limit. The owner chose to split with every quote kept whole
(2026-12-06); the number of files and the split map were the plan's to decide. Bull trout in four and not three, and
grayling in six and not four, because a three-way and a four-way split each left one file hundreds of words over; the
grayling spawning section is cut where its sites and homing begin. No passage was trimmed or dropped. The citers
(`research/README.md`, `research/habitat_literature.md`, `research/bt_spawning.md`, `research/grayling_habitat.md`,
`inst/NOTICE.md`) and `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R` follow, and `bull_trout_redds.md` carries the
sentence naming `research/habitat_literature.md`'s bull trout heading. The assembly was by script from the originals'
section line ranges, which is how the review's three rounds found their defects: a bullet cut off by an extraction
that ended early, a missing heading, and bullets moved to the file of their topic with their supporting quotes left in
a sibling. The fix was a pointer to the file holding the passages, or a cut where nothing supports it ("early July").

## Measurement

Quote lines: 170 (bull trout) and 245 (grayling), byte-identical multisets to the originals' in the new files, none
added, lost or altered (checked by script at every round). Words by `research_check.sh`: 1,795 to 2,919 per file, every
file `OK`, `sections=0`; before, 8,745 and 12,690, both `FLAG words`. `0280` over the ten files: all 415 bull trout and
grayling passages verified as they were in the 2026-12-05 log (386 text, 29 OCR), exit 0 on the whole gate.
`/code-check branch`: three rounds; round 2 found a defect inside round 1's fix, so a scripted enumeration (40 In-brief
and gap bullets, 126 cross-reference lines) ended it, and it found one more instance, fixed.

## Evidence

`scripts/logs/habitat/20261206_literature_verify*.csv` (the run's committed logs); `review-round1.md` to
`review-round3.md` and `review-verdict.md` in this directory.

## Owed

- [ ] Mark move 30 done in `planning/backlog.md` by hand once the PR merges, with its link

Closed by: the pull request for branch 344-backlog-move-30-research-files-folded-th
