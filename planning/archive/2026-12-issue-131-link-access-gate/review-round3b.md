# Review round 3b: the written claims, enumerated (#131)

Read at commit 02446b0a. Counts were recomputed from the tracked tables, the two logs and the published evidence tables (md5s equal to
`data/tune/WCT_rear_summary.csv`'s `evidence_md5`), with read-only queries on the build's schema for the barriers that have no watershed
codes. No `data-raw/` script and no test was run.

## Checklist read

- `code-check.md`: the prose of all 14 sections under `## Mechanisms`, table rows skipped, lines cut at 420 to 600 characters.
- `index`: the Python headings and the first 40 or so of the R file. The other files' headings were not read; the claims under review are prose
  and comments.

## Findings

- **[severity: bug]** `research/access_gate.md:75` — "Before the gate is used for every species these should read the water below." "These" now
  points at the wrong visits. The sentence before it, added in round 2's fixes, is about visits above a barrier with no watershed codes. Those are rightly left out
  and should not read the water below. The visits meant are the ones at a barrier's foot: 44 of bull trout's 49, 71 of chinook's 76, 68 of coho's 72, 46 of
  steelhead's 49 and all 11 of cutthroat's. Correction: "Before the gate is used for every species, the visits at a barrier's foot should read the
  water below", placed before "A few of the other species'". The paragraph was reworded in round 2, so the other way is to cut the "A few ..." sentence.
  - **Rule:** none
- **[severity: fragile]** `research/access_gate.md:10` and `NEWS.md:3` — "The tuning leaves out every electrofishing visit above a falls or a steep reach that
  would stop the species" and "Today it leaves out every electrofishing visit above a falls or a steep reach". Line 74 of the same page now says today's filter misses some: 5 bull trout and 5 chinook
  rearing visits, 4 coho and 3 steelhead count today and lie above such a barrier (recounted; cutthroat and grayling none). Correction: drop "every" in both:
  "leaves out electrofishing visits above a falls or a steep reach". `research/westslope_cutthroat_rearing_tuned.md:11` keeps its "every", which
  holds for cutthroat.
  - **Rule:** A guard's scope, escape hatches, and remedies
- **[severity: fragile]** `research/access_gate.md:179` — "the barriers with no watershed codes, which lie below a visit only on its own line". That is how they are looked
  up, not where they lie. 3,658 of the 3,659 lines that carry one have watershed codes on their segments, and with those codes 8 visits on
  tributaries lie above one on another line. Access is shut at all 8 for every species checked, and none is in the scored population, so no count moves.
  Correction: "which are counted, as `link` counts them, only on the visit's own line". This passage was reworded in rounds 1 and 2; cutting ", which
  lie below a visit only on its own line" is enough.
  - **Rule:** A proxy is not the property
- **[severity: fragile]** `research/westslope_cutthroat_rearing_tuned.md:12-13` — "The numbers below are the 2026-10-24 run's; the published run (2026-11-13) has ...". The first
  date is a run's and the second a promotion's: the published run is `20261103_0838`, promoted on 2026-11-13 (`data/tune/WCT_rear_summary.csv`,
  `research/habitat_thresholds_tuned.md:9`). No tuning run is dated 2026-11-13. Correction: "the published run (`20261103_0838`, promoted
  2026-11-13)". Reworded in round 2b; if it is to be cut instead, drop the date in brackets.
  - **Rule:** A proxy is not the property
- **[severity: fragile]** `data-raw/access_gate_tune.R:117-118` — "what a smoke pass and a score cache stand for, by everything the scoring reads: ... the evidence (which fixes
  link's thresholds)". The md5 leaves out things the scoring reads. The evidence fixes link's commit; which two threshold tables are read
  there is set by lines 94 and 95, outside the hash, so changing `default_tuned` to another bundle leaves `ran_on` as it was. The R and `mgcv` versions
  that fit the rules and the curve are not in it either (`wct_tune_run.csv` records them when the tables are written, not when the scores are made).
  Correction: cut "by everything the scoring reads" and write "the evidence (which fixes link's commit)", or hash `thr`, `thr_tuned` and the versions,
  which stales the four smoke files and caches. This comment was wrong in round 2b and rewritten since, so cutting the clause is the safer choice.
  - **Rule:** A guard's scope, escape hatches, and remedies ("A stamp's coverage is derived from what the code reads, never typed")
- **[severity: fragile]** `data-raw/access_gate_build.R:30-32` and `data-raw/access_gate_tune.R:21-23` — both `INPUT` lists are still short of a file the script cannot run without:
  the evidence ledger the summary names (`evidence_ledger`, read at lines 87 and 85), which gives link's commit in both and `fish.rds`'s md5 in the first.
  `access_gate_tune.R` also reads `inst/method/checks.csv` (line 248), named in its notes at line 16 and not in the list. Correction: add "and its ledger" after "the published evidence"
  in both, and `inst/method/checks.csv` to the second. Both lists were corrected in round 2b; the alternative is to cut them to "the published evidence and what the
  script reads below".
  - **Rule:** Documentation Staleness
- **[severity: fragile]** `R/link_lifts.R:18-19` — "A point with no codes cannot be placed against a barrier and comes back with `coded` `FALSE`." Since round 2 the same function
  places a barrier with no codes by its line and measure, and `fwa_downstream()`'s first test would place such a point the same way. It is
  not looked up, rather than impossible to place. No visit of the published evidence lacks codes (0 of 45,529), so nothing moves. Correction: "A point with no codes is
  not looked up and comes back with `coded` `FALSE`."
  - **Rule:** Zero-length, empty, and unset are three different things

## Checked and right, where a reader might doubt it

- "At most 5 a species": bull trout 5, chinook 5, sockeye 5, coho 4, chum 4, pink 4, steelhead 3, grayling 0, cutthroat 0. Every other
  left-out rearing visit has a barrier between its own measure and the place its access is read, so the paragraph's two causes cover all of them.
- "On every visit of all nine species": the three disagreement columns of `checks.csv` are 0 on all nine rows. The rows count the visits where the build gives that species an
  access value (8,962 for cutthroat, 38,021 for bull trout, of 45,529), and none of those lacks codes.
- `build_run.csv` names ba65162c and `wct_tune_run.csv` 42f0477c, the commits their logs open with. The four `WCT_rear_scored.csv` name d9ebfede, their `ran_on`
  equals each reading's smoke file, and their `score_md5` equals the cache on disk.
- 585 of 589, recounted from the record match table; 20 removed with 18 caught; 11 left out with 1 caught; 16 steep visits with 13 caught; the day
  rule's `keep` equals the survey rule's on all 8,962 rows.
- Seven definitions are close calls in all four readings; the flow floor with 30 % is one in all three gated readings.

Two that round 2b left open are settled as right:

- `CLAUDE.md`, "an exact join finds 1 cutthroat lift in 50": 97 of 5,275 lifted positions, 1 in 54, counting barriers that block cutthroat.
- `data-raw/access_gate_build.R:217`, "7 million barriers": about 7.7 million.

Outside the set: `research/westslope_cutthroat_rearing_tuned.md:7` still says the thresholds row holds "this rule since the run of 2026-10-25"; the row now holds the 25 % limit.

## How much was listed and judged

Each member is in one set only: a changed sentence that also belongs to the second is counted in the first. A sentence whose clauses fail apart is
listed by clause. The third set is every digit string on the page outside issue numbers, file names and run ids, dates included; the wrong
sentences above on that page carry no wrong number.

| set | members | right | wrong | not settled |
|---|---:|---:|---:|---:|
| 1. sentences and comments added or changed since c6ad7c8b^ | 23 | 17 | 6 | 0 |
| 2. facts on lookups, a barrier's foot, access, `checks.csv`, stops, stamps, rounding, inputs and outputs | 58 | 55 | 3 | 0 |
| 3. numbers in `research/access_gate.md` | 267 | 267 | 0 | 0 |

The nine wrong members make seven findings: the two `INPUT` lists are one, and the two sentences with "every" are one.
