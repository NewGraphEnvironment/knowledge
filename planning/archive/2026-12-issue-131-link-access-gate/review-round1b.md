# Review round 1b: the written claims (#131)

Read at commit 20586001. Nothing was run but read-only arithmetic on the tracked tables and on the published evidence tables
(md5s equal to `data/tune/WCT_rear_summary.csv`'s `evidence_md5`). No database, no `data-raw/` script, no test suite.

## Checklist read

The checklist pack named in the brief was incomplete: its `index` is an empty file and `code-check.md` is not in it (it holds
`code-check-python.md` only). In its place I used the current `code-check.md` in the conventions repository: the opening
prose of most sections under `## Mechanisms` and a few in full, not every line and not the evidence tables. So rule names
below are from that file, and this round did not walk the whole checklist.

## Findings

- **[severity: bug]** `research/access_gate.md:173` — "(53 of 6,551 cutthroat records do not, 18 of 11,379 bull trout ones)". The
  committed log and run have **21** for bull trout (`20261229_access_gate_build.txt`, the "not_held" table). 18 is the figure of the
  superseded run at d36e5a9d (log as committed in 4e7a07e8); the rerun at 45a1449f moved it, with coho, grayling, pink,
  sockeye and steelhead, and `records_left_out` from 1,658 to 1,681. Correction: `18` to `21`. The records in the database
  moved between two runs 21 minutes apart, so the counts are a run's, not the build's.
  - **Rule:** One fact derived twice
- **[severity: bug]** `research/access_gate.md:94-97` (and `:29` "the 30 % limit above rests on 16 visits", `research/README.md:13` "a 30 % slope
  limit rests on 16 visits") — "**The 30 % limit is not supported.** It goes when 16 visits do". The limit does not go. With the
  16 visits left out, `mad>=0.03|g<=0.3|none` is still a close call, 0.58 standard errors behind the best
  (`gate_not_steepest/WCT_rear_region.csv`), and the page's own table prints "4 to 30 %" for that reading. Today's visits hold no
  above-barrier ground at all and still have 12 close calls at 30 %. What goes is one definition, 1.5 m with 30 % (1.69
  standard errors behind). Nor is its going shown to be the 16 visits' doing: with all 16 in, it is outside the close calls on
  2 of the gate's 4 other splits (`gate/WCT_rear_seeds.csv`, `main_rec_in_region` FALSE for 55 and 57), and it is outside in today's
  6 groups (1.14), which keep 14 of the 16. Correction: "The pick of 1.5 m and 30 % is not supported: it leaves the close calls
  when 16 visits are left out (which also redraws the splits), on two of four other splits, and in today's six groups. A 30 %
  limit with the flow floor stays a close call in all three gated readings." Lines 29 and README to match ("the pick of 1.5 m and
  30 % does not survive leaving 16 visits out").
  - **Rule:** The probe is broken before the world is ("Before attributing a difference")
- **[severity: bug]** `research/access_gate.md:176` — "Access agrees with the barriers left on all but 0.08 % of cutthroat's visits and at most
  0.07 % of any other species'". `disagree_share` leaves out the visits with no barrier below and no access (`shut_no_barrier`: 27 for
  cutthroat, 88 bull trout, 96 chinook), where access and the barriers left also disagree. Counting them, it is 0.38 % for
  cutthroat and 0.17 to 0.56 % for the others (chum highest, 70 of 12,566). Correction: "... on all but 0.08 % ... , leaving apart the
  visits at a barrier's foot (above); with them, 0.38 % for cutthroat and at most 0.56 % for any other species."
  - **Rule:** A guard's scope, escape hatches, and remedies
- **[severity: bug]** `research/access_gate.md:42` ("most of those records are these same visits") and `R/access_gate.R:4-5` ("Those records are
  mostly the same electrofishing visits a rule is scored on") — not measured for the records behind the lifts, and false of the
  cutthroat records as a whole: in the evidence's record match table 2,486 of 6,874 `WCT` records (36 %) carry an FDIS collection
  number, and 1,657 (24 %) match a visit. For steelhead it is 16 %, coho 52 %, chinook 52 %, bull trout 73 % by collection number and
  40 % by matched visit. What the planning probe measured is the reverse: 585 of the 589 above-barrier catches have a record. The gate's
  own result says the same: only 21 cutthroat visits rest on their own survey. Correction: "and nearly every one of these visits that
  caught fish is among those records"; in the roxygen, "Those records include the same electrofishing visits a rule is scored on".
  - **Rule:** A proxy is not the property
- **[severity: bug]** `NEWS.md:3` — "`knw_access_gate()` lets a visit in only where another survey's records would still open every barrier below
  it". It also lets in a visit whose lift rests on confirmed habitat with no record at all (174 of 223 salmon lifts, 93 of 143
  steelhead ones; 337 of the 501 steelhead visits let in sit above one), and every open visit with no barrier below. Correction: "lets a
  visit above such a barrier in only where the barrier would still be open without its own survey's records".
  - **Rule:** none
- **[severity: bug]** `NEWS.md:3` "`research/access_gate.md` has every species' counts" and `research/README.md:13` "what the gate lets in for every
  species" — the page's table has six species (seven keys). The build counts nine: chum, pink and sockeye are only in `totals.csv`.
  Correction: "has each tuned species' counts" in both, or name `totals.csv` for the rest.
  - **Rule:** none
- **[severity: bug]** `research/access_gate.md:119` — "'Toward' is toward moving off `link`'s `default`". Not for the second row: the register's
  `points` for `link_tuned_region` is "changing link's default_tuned rule", so "toward" there says to move off the flow version and
  "away" says it can stand, which is no evidence for keeping `default`. Correction: add "in the second row, off `link`'s flow version of it".
  - **Rule:** none
- **[severity: bug]** `data-raw/access_gate_build.R:34` — "lifts.csv  what the lifts above the visits let in rest on". The lifted barriers are below
  the visits, and the `lifts` and `lifts_all` columns count lifted barriers below **any** visit (`lift_kind` is made from all of
  `lifts$evidence`), not those below the visits let in; only the `visits_*` and `caught_*` columns are of the visits let in. The section
  comment at `:406` says the same thing. Correction: "what the lifts below any visit rest on, and the rearing visits let in above one of each kind".
  - **Rule:** One fact derived twice
- **[severity: fragile]** `CLAUDE.md:713-714` — the inserted sentence splits "never use it as ... evidence about where BT live" from "#28 used it as
  evidence once", so "it" now reads as `knw_access_gate()`: a gate no published run uses, yet "#28 used it as evidence once".
  Correction: move the inserted sentence after the #28 sentence, or write "#28 used code 2 as evidence once".
  - **Rule:** none
- **[severity: fragile]** `research/access_gate.md:68` — "It matters for the two species that live above barriers." Others were caught above a natural
  barrier too: on the tuning's own population before any lift, 110 coho visits (in 39 groups), 34 chinook, 22 steelhead and 15 grayling
  caught the species there, and the gate itself lets in 21 with coho, 10 with grayling and 5 with chinook. Correction: "It matters
  most for bull trout and cutthroat, whose catches rise by two thirds and by nearly double."
  - **Rule:** none
- **[severity: fragile]** `research/access_gate.md:185` — "A visit above a barrier no other survey has fished stays out". What decides is records of
  fish or confirmed habitat, not fishing: a barrier others fished and caught nothing above also keeps the visit out, and one that
  rests on confirmed habitat lets it in with no other survey. Correction: "A visit above a barrier with no other fish record or confirmed habitat
  above it stays out, with its fish."
  - **Rule:** A proxy is not the property
- **[severity: fragile]** `research/access_gate.md:184` — "a wrong record above a barrier lets its neighbours in". One record is enough only for cutthroat
  and bull trout; the other seven species' rule needs five (the build log's `observation_threshold`). Correction: add "for cutthroat and
  bull trout, whose lifts need one record".
  - **Rule:** none
- **[severity: fragile]** `research/access_gate.md:140-143` — "a planning probe that had already shown two things". It had shown more, and what it showed
  bears on rules 3 to 5: `findings.md` has the groups with both outcomes going from 6 to 13, and the issue it was planned from has the
  published groups' catch by slope. Correction: "at least three things", adding "and that the groups with both outcomes go from 6 to 13". The
  text is word for word as committed before the tables (720f1774), so mark the addition as later.
  - **Rule:** none
- **[severity: fragile]** `data-raw/access_gate_tune.R:7-8` — "They differ in the visits alone". The splits differ too: `gate` has 13 groups on its own
  folds and `gate_not_steepest` redraws them for 12 (CLRH, ELKR, KOTL, REVL and SLOC change fold), as `research/access_gate.md:187`
  says. Correction: "They differ in the visits, and so in the groups and their splits".
  - **Rule:** none
- **[severity: fragile]** `R/access_gate.R:12-14` — "A record carries the FDIS collection it came from (`fshclctn_id`)". Only a record that came from FDIS
  does; 64 % of the cutthroat records carry none, and those can be a visit's own only by date and distance. Correction: "A record from FDIS carries
  its collection".
  - **Rule:** none

## Checked and right, where a reader might doubt it

- Every count and percentage in the page's four tables and in the "What the gate lets in" table, against `totals.csv`, `wct_readings.csv`,
  `slope.csv` and `wct_checks.csv`; each "standard errors behind" from `ddev_best / se_diff` (gate 0.54, 1.09; six groups 0.72, 1.14; not
  steepest 0.62, 1.28; today 1.41); seven definitions close in all four, at 4, 13 and 25 %.
- 589 visits above a natural barrier caught cutthroat (recomputed from the evidence with the tuning's filters: 3,758 above, 589 caught).
- The 16 visits: 13 with fish, 10 in KOTL (7 with fish), 3 in KETL, 2 in DUNC, 1 in ELKR. `wct_tune_run.csv`'s `steepest_left_out` of 19 counts
  visits in range before the stream and area filters, so it does not contradict 16.
- "all 34" and "109 of 111" (`checks.csv`); 20 removed and 18 with fish; the day rule's extra two and one; 14 visits above stocked-only lifts.
- Literature rows 1188, 1305 and 1306; no row coded `WCT` is about living above a natural barrier.
- The reading rules were committed before the scores, and rules 1 to 6 are unchanged since.
- `barrier_override_evidence` from link 0.84.0 and `lift_rule` from 0.93.0 (link's NEWS); the access view's join is `< 1` m at the build's commit.

Not settled from tracked files: "an exact join finds 1 cutthroat lift in 50" (`CLAUDE.md`) rests on the planning probe's 100 of 5,316
in `findings.md`; I did not query the database.

## How much was checked

Sentences are counted by closing punctuation, so approximate; numbers are the digit strings in the text, issue numbers left out.

| text | sentences (about) | numbers | findings |
|---|---:|---:|---:|
| `research/access_gate.md` | 130 | 263 | 9 |
| `NEWS.md`, development version | 7 | 4 | 2 |
| `research/README.md`, the row | 3 | 6 | 2 (shared) |
| `research/westslope_cutthroat_rearing_tuned.md`, the paragraph | 4 | 4 | 0 |
| `CLAUDE.md`, two passages | 13 | 9 | 1 |
| `R/access_gate.R`, roxygen | 23 | 31 | 2 (one shared) |
| `R/link_lifts.R`, roxygen | 22 | 14 | 0 |
| `data-raw/access_gate_build.R`, header | 42 | 9 | 1 |
| `data-raw/access_gate_tune.R`, header | 26 | 5 | 1 |
