## Outcome

`research/flow_requirements.md` was re-verified against the evidence table, the group's `Fisheries/flow` collection, the
`flow` store's manifest entry and the latest `0280` log, and given a `**Verified:**` date of 2026-12-15 with read dates
for each live-source claim. The recount by the gate's own rule held the 60-cell grid (39 valued, 21 `none`-only) and
moved three grayling cells (spawning depth, spawning velocity, rearing velocity) through the 38 rows added after row
1070. A diff of rows 1–1070 against the 2026-10-09 table found row 698 (chinook spawning depth, Bjornn & Reiser) had
lost its value, so the chinook spawning-depth cell is 14 rows, not 15. The Province's 2022 policy rows (1146–1149) are
risk classes on long-term mean monthly discharge, not a second floor and not an independent source for Ptolemy's 20 %.
The collection holds 43 items (the header said 40), and 29 of the 38 new rows come from items outside it, so the header
now says which sources are from where. `research/README.md`'s row says what the file covers today. The plan's measurements
are in `findings.md`; `/code-check branch` ran five rounds (`review-round1.md` to `review-round5.md`).

## Measurement

Every figure in the file was recomputed from today's table, not from the earlier file: 429 flow-variable rows (7 + 384 +
38), 40 of the 391 rows from before row 1071 edited in place since 2026-10-09 (33 quote or quote-source re-reads, 7
respelled keys) with only row 698 losing a value, and the file at 2,986 words against the 3,000 limit. The `/code-check`
rounds each recounted these and found them right; what they found, five rounds running, was the same mistake in the
prose: a clause labelled more widely or differently than its source (a README row naming a species that gained no rows,
a range called rearing that held an overwintering row, "adults" for fish under 300 mm, the policy's "summer and winter
rearing" written as "rearing and overwintering", a source list missing four earlier rows, a month's mean flow for
long-term mean monthly discharge). Round 4 found one inside round 3's fix (an aside that clashed with the next bullet),
round 5 one inside round 4's, so the loop ended on an enumeration of all 324 sentences, list items and table cells of
the file, 118 of them written or changed by the diff.

## Evidence

`scripts/logs/habitat/20261214_literature_verify.csv` (the gate log the file reads: 1,304 rows, 0 failures).

## Owed

- Move 47's row in `planning/backlog.md` is ticked by the next `/backlog-sweep` once the PR merges; move 26's
  wait on this file is read by that pass, not edited here
- Data row 1027's note says a coefficient of variation of about 36 %; the page prints 3–6 % (a line break inside the
  range). Filed as knowledge#442, which also owes a run of `0280`'s evidence gate. This branch edits no data file.
- `research/grayling_rearing_tuned.md` (move 46's file, not edited here) says the literature in the repo "says nothing
  about stream size or slope", while the table now holds 28 grayling gradient, 27 channel-width and 15 discharge rows.

Closed by: the pull request for branch 412-research-flow-requirements-md-re-verify
