# Findings — Decide the rule for adding a watershed group to link's coho range (#506)

## What `link` holds today (its `origin/main`, read 2026-12-23)

`default`'s presence table is bcfishpass's copy (`overrides/wsg_species_presence.csv`) plus `link`'s overlay
(`overrides/wsg_species_presence_overlay.csv`), with a tracker of reviewed cells
(`wsg_species_presence_review.csv`). Its `research/species_presence.md` states the rule: at least one record dated 1950
or later, releases and excluded records out. That rule keeps a mark and flags a cell; it did not decide the unmarked ones.
On 2026-11-01 Al decided those in batches: of 50 salmon and steelhead cells with one site, 17 with a record since 1990 were
added, 10 recent ones were not, as unusual that far inland, and 23 with nothing since 1990 stayed unmarked.

| group | coho mark | `link`'s counting records | tracker |
|---|---|---|---|
| BOWR | yes, bcfishpass's copy | 1 (2004) | no row: one record supports it |
| WILL | yes, bcfishpass's copy | 1 (1995) | no row: one record supports it |
| NAZR | no | 0: the check reads the Province's observations and `link`'s own table, not NuSEDS | no row |
| FRAN | no | 2 (2018, one event filed twice) | `keep` absent, 2026-11-01 |
| CHES | no | 1 (1994) | `keep` absent, 2026-11-01 |
| STUR | no | 1 (2004) | `keep` absent, 2026-11-01 |
| STUL | no | 1 (1976), above a mapped falls | `keep` absent, 2026-11-01 |

- The reason given for FRAN, CHES and STUR: "the species is unusual this far inland and one record could be a
  misidentification or a misplacement". Al had not then seen the submissions behind FRAN, read on 2026-12-22 (#289).
- The same review, all of it provisional, kept three marked cells that had no record and "no evidence of absence", and
  removed cells added as a test or resting only on stocked fish. That is a narrow precedent for option (a) of question 1.

## How the issue's options were re-cut

#506 brings FRAN in under both its options (a) and (b), and does not mention that Al kept it out on 2026-11-01. So FRAN is
its own question. The issue's (b), a survey adds and nothing removes, is question 1 (a), and its (a) is question 1 (b).
The test is also tighter than the issue's "one survey record": surveys in two or more years, or one survey confirmed by a
photo, a genetic or an eDNA sample. A bare "a survey adds a group" would bring FRAN in, since its record is a survey.
On the records in `research/coho_upper_fraser.md`, NAZR passes on 1999 and 2001, both weak: the 1999 count's reliability
is low, and no inspection record was found behind either. BLAR (1996, 1999), COTR (2001, 2014), LCHL (1984, 1996) and
NECR (1978, 2010) pass. FRAN, one event in 2018, does not.

## Size of each choice

km from the published minimal build (run `20261102_203300-60ab009d`), read only, 2026-12-23:

| group | coho rearing km | coho spawning km | chinook rearing km |
|---|---|---|---|
| BOWR | 1,365.9 | 936.3 | 1,211.1 |
| WILL | 1,640.6 | 1,035.7 | 1,428.6 |
| NAZR | not modelled | not modelled | 826.2 |
| FRAN | not modelled | not modelled | 2,668.0 |

## A range change can move the coho rearing pick

The published evidence's FDIS visits caught no coho in any of the four groups (BOWR 107 visits, WILL 333, NAZR 128, FRAN
963). In the scored population the counts are 53, 185, 51 and 628. The tuning's own population and fold functions, run on
flipped ranges (2026-12-23, nothing scored):

| range | visits | visits with coho | groups |
|---|---|---|---|
| as published | 6,184 | 1,211 | 92 |
| NAZR in | 6,235 | 1,211 | 93 |
| NAZR and FRAN in | 6,863 | 1,211 | 94 |
| NAZR and FRAN in, BOWR and WILL out | 6,625 | 1,211 | 92 |

Every option but the published one deals the groups into different folds, because a group with no catch is still dealt
one. So the pick can move even though no catch is added. How far was not measured; it is the pick report's job.

## What a change means in `link`

1. A changed cell is an overlay row with its reason. A cell that then disagrees with the presence check needs a tracker
   row: NAZR would read as marked with no record, and BOWR or WILL, if removed, as recorded but absent.
2. The Nazko counts are in NuSEDS, which the check does not read. `link` can mark the cell in the overlay only, or also
   enter the counts in its own observations table (`observations_link.csv`). The second makes them an observation the
   model reads for breaks and access, and needs a stream and measure the counts do not give.
3. A species cell is in the access token's spec, so the change moves `link`'s output token and reads earlier builds as
   another bundle.
4. FRAN's one event is filed under two collection ids, so it counts as two records, which meets `link`'s two-record bar
   for lifting a barrier. No natural barrier lies below it today (`link`'s own measure), so nothing lifts now.

## Re-read at the resume (2026-12-24)

- `link`'s `main` is 0.115.1 (94bc8293). Of the seven groups only BOWR and WILL are marked for coho; none has a `co` overlay
  row; the `CO` tracker rows are CHES, FRAN, STUL and STUR, all `keep`. BLAR's coho mark is an overlay row (its #402).
- #505 has not moved: no 2026 result.
- The West Road River's mainstem lies in BLAR to 151 km and in EUCL above it (fwapg named streams). NuSEDS gives the
  river only, so its 1996 and 1999 counts are read as BLAR's, and EUCL, with no record placed in it, stays out.
- The rule as answered names an eDNA sample as what confirms a survey. It does not say whether a detection is enough in a
  group with no survey (CHES and STUR could hold a 2026 site), so the file sends that case back to the owner.

## DFO's 0 beside "present" (round 3, 2026-12-24)

The Nazko's 1999 coho record is marked present with a spawner count of 0. Counted in the published NuSEDS table: 84 of
173,748 records marked present carry a 0; of the interior Fraser coho records of 1999 (areas 29E to 29K), 12 marked present
carry one, and all 6 marked none observed have a blank. That year's contrast does not hold in general: of
the 3,059 records with a 0, 2,972 are marked none observed. DFO classes the Nazko's entry as presence-absence, which is
why the mark decides.
The owner's question had not said it, so it was asked again.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| Read `CO_rear_groups.csv` (63 groups with both outcomes) as the whole scoring population, so a range change looked harmless | Ran the population and fold functions on flipped ranges: every group is dealt a fold |

## Issue context

**If we do it:** a watershed group enters or leaves `link`'s coho range by a stated rule, and the upper Fraser groups are settled on the records already judged. **If we never do:** `link` keeps modelling coho in the Bowron and Willow on a doubtful entry and a compilation, and leaves out the Nazko and Francois Lake groups, where surveys recorded coho.

Split from #289 in move 54 (#453). It is move 71 of `planning/backlog.md` and its own umbrella: start it with `/planning-init <this issue>`.

## Where it stands (2026-12-22)

`research/coho_upper_fraser.md` judges each record from its own source:

| group | in `link`'s range | what it rests on |
|---|---|---|
| BOWR | yes | one doubtful 2004 entry |
| WILL | yes | one 1995 compilation |
| NAZR | no | DFO's Nazko River records: present in 1999, 6 spawners in 2001; no inspection record found |
| FRAN | no | coho fry trapped at one site in 2018, named in the field, no photo or genetic sample |
| CHES, STUR | no | one compilation each |
| STUL | no | the 1976 Ocock Lake record, whose own report lists no coho |

Our 2025 eDNA adds nothing either way: three of its samples lie in the Willow group, all three untested, and none lies in the others; all 14 above the Nechako confluence are untested. No 2026 site lies in BOWR, NAZR, FRAN or STUL (#505); nothing is recorded there for WILL, CHES or STUR, so a 2026 result could bear on those.

## Plan

- [ ] Put the options to the owner. (a) A group needs one survey record: NAZR and FRAN come in, BOWR and WILL go out. (b) A survey adds a group and nothing removes one: NAZR and FRAN come in, BOWR and WILL stay. (c) No change until a new survey or a tested eDNA sample.
- [ ] Say whether the Willow is decided now or after the 2026 eDNA results (#505).
- [ ] Say whether the rule holds for coho in the upper Fraser only, or for every species and group.
- [ ] Propose the change to `link`'s `default` presence table that follows, in `link`.

## To file when reached

- After a range change: the coho rearing tuning reads `in_range` from `link`, so `DEV=1 0320` and its pick report go to the owner before any retune.

Relates to #289

