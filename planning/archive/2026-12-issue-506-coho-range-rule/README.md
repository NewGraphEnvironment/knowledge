## Outcome

`link`'s `default` now has a stated rule for which upper Fraser watershed groups it models coho in, decided by the owner on
2026-12-24: a group comes in on surveys in two or more years, or on one survey confirmed by a photo, a genetic or an eDNA
sample, and a group already in stays. One cell changes. The Nazko (NAZR) comes in, proposed as
NewGraphEnvironment/link#669 and not made here. BOWR and WILL stay in; FRAN, CHES, STUR, STUL and EUCL stay out. The rule,
the table of the groups and what would change each answer are in `research/coho_upper_fraser.md`.

The review took six rounds and found the same mistake in several forms: a record's summary field read as the field event
it stands for. A report's date was read as a survey year, and a presence mark was quoted without the spawner count of 0
beside it. A river's name was read as a place on it. The Nazko's 0 went back to the owner, who kept the group in knowing
of it.

## Measurement

- Of the 3,059 NuSEDS records with a spawner count of 0, 2,972 are marked none observed and 84 present. The Nazko's 1999
  record is one of the 84. The rule reads the presence mark, and the file says so.
- 370 of the Nazko River's 371 named stream lines lie in NAZR, so its two counts are placed there.
- Placing the West Road and Nechako counts in every group they could lie in gives 45 combinations. Five change an answer,
  always bringing EUCL in, when both West Road counts are put there. The file and link#669 now say that EUCL stays out on
  a reading.

## Evidence

`scripts/logs/coho/20261222_coho_upper_fraser*`, the records read before this issue. The review rounds are
`review-round*.md` here, with `review-verdict.md`.

## Owed

- The coho rearing pick report, on #520, once `link`'s change is released and an evidence build
  reads it. It goes to the owner before any retune.

Closed by: the pull request for branch 506-decide-the-rule-for-adding-a-watershed-g
