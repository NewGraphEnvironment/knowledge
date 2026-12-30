# The review map's grades

**Verified:** 2026-12-29 · **Issues:** #302 (the first run), #301 (the review map) · **Produced by:**
`scripts/0326-review-grade.R`, checked by `data-raw/review_grade_check.R`, at knowledge `a6166ceb`; logs
`scripts/logs/habitat/20261229_review_grade*.txt` · **Status:** the third set, uploaded and read back. It adds the Elk
River to the set of 2026-12-28, whose every grade stands (see "What changed since the first set")

The review map will draw the tuned habitat definitions in five watershed groups, the Morice, Bulkley, Pine, Seton and
Elk River. The stream segments `link` built there carry grades from the published tuning, for five species and stages:
66,344 km in all, a stream counted once for each. They are at a private address, for `link`'s map layers to read. The grades
agree with the published ones: in no species, stage and group does the mean grade move by more than 0.016.

## What a grade is

A grade is how much use to expect of a segment in one standard electrofishing visit, from 0 to 1, given its size, its
slope and how near a larger river is. It comes from a curve fitted to electrofishing records from across the province. A
grade of 1 stands for the rate that 95 % of the accessible stream segments behind the published grades sit at or below.
It is expected use, not habitat quality, and it is not the rule: `link` draws a line where a segment passes the rule's
limits, and the grade says how strongly the records support use there.

Bull trout spawning's grade has another base. Its curve is fitted only on visits that caught bull trout and recorded the
maturity of at least one, and says how likely such a visit is to find signs of spawning. So its grades do not compare
with rearing's, in the tables below or on a map.

A few groups graded on their own would set their own top. So these are read on the published run's rates
(`data/tune/grade_reference.csv`), and a 0.5 here means what a 0.5 means in the published grades.

## What was graded

- **The segments** are `link`'s tuned build of the five groups: config `default_tuned_review`, run
  `20261229_065028-3e7a75b1`, `link` commit `ca2a9ba1`. It reads each segment's slope from a newer build of the simpler
  network the curves were fitted on. `link` made this config for the review map alone: its tuned build, with westslope
  cutthroat rearing drawn by the published rule.
- **The curves** are those of the published tuning run, `20261103_0838`. Nothing was tuned again: five groups are
  too few to tune on.
- **The flows** are the load the published grades were made on (wet's build of 2026-10-24).

Five of the six tuned species and stages have grades. Coho rearing has a tuned rule and no grade: its curve predicts
groups it has not seen no better than no rule does, so its grades are withheld, here as in the published run. So are
westslope cutthroat rearing's, for the same reason. (Its rule also rests on six groups, too few to call it tuned.) Every
segment is in the set, graded or not, with the reason: withheld, not accessible to the species, no slope (none here), or
no channel size. The two rules tuned on channel width (bull trout spawning, grayling rearing) have the most without a
size, because many small streams have no width.

| species and stage | group | graded km | no channel size | not accessible | km link draws | of it graded | mean grade, drawn | mean grade, accessible and not drawn |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| bull trout rearing | Bulkley | 7,656 | 5 | 6,981 | 1,452 | 1,451 | 0.61 | 0.19 |
| bull trout rearing | Morice | 4,815 | 11 | 4,207 | 1,284 | 1,279 | 0.52 | 0.20 |
| bull trout rearing | Pine | 5,529 | 9 | 9,277 | 1,047 | 1,047 | 0.59 | 0.20 |
| bull trout rearing | Seton | 3,072 | 1 | 22,947 | 1,365 | 1,365 | 0.56 | 0.30 |
| bull trout rearing | Elk River | 4,308 | 13 | 8,166 | 1,189 | 1,189 | 0.72 | 0.26 |
| bull trout spawning | Bulkley | 4,798 | 2,863 | 6,981 | 1,940 | 1,797 | 0.57 | 0.66 |
| bull trout spawning | Morice | 2,777 | 2,050 | 4,207 | 1,050 | 964 | 0.57 | 0.61 |
| bull trout spawning | Pine | 3,409 | 2,129 | 9,277 | 1,652 | 1,531 | 0.61 | 0.68 |
| bull trout spawning | Seton | 2,232 | 841 | 22,947 | 926 | 876 | 0.58 | 0.67 |
| bull trout spawning | Elk River | 3,221 | 1,100 | 8,166 | 1,695 | 1,595 | 0.57 | 0.72 |
| chinook rearing | Bulkley | 5,160 | 4 | 9,478 | 1,397 | 1,395 | 0.54 | 0.03 |
| chinook rearing | Morice | 3,326 | 11 | 5,696 | 1,328 | 1,322 | 0.64 | 0.05 |
| chinook rearing | Seton | 1,504 | 1 | 24,515 | 994 | 994 | 0.75 | 0.13 |
| grayling rearing | Pine | 1,852 | 804 | 12,159 | 1,039 | 1,016 | 0.58 | 0.36 |
| steelhead rearing | Bulkley | 6,549 | 5 | 8,089 | 1,516 | 1,514 | 0.58 | 0.03 |
| steelhead rearing | Morice | 4,069 | 11 | 4,953 | 1,339 | 1,333 | 0.65 | 0.04 |
| steelhead rearing | Seton | 2,067 | 1 | 23,952 | 1,153 | 1,152 | 0.75 | 0.12 |

Km from the run's log. A species is graded only in the groups `link` models it in. Grayling is modelled in the Elk River
group too, where `link` reads all 12,487 km as above a natural barrier to them: none is accessible, graded or drawn.

For the four rearing keys with grades, the lines `link` draws carry higher grades than the accessible streams it leaves
out. Bull trout spawning is the other way round (see the limits).

## Do they agree with the published grades?

The published grades sit on the simpler network, whose segments are cut elsewhere. Over the stretches accessible in
both:

| species and stage | group | graded km, here | graded km, published | mean grade, here | mean grade, published |
|---|---|---:|---:|---:|---:|
| bull trout rearing | Bulkley | 7,656 | 7,656 | 0.271 | 0.271 |
| bull trout rearing | Morice | 4,815 | 4,815 | 0.286 | 0.288 |
| bull trout rearing | Pine | 5,529 | 5,529 | 0.274 | 0.276 |
| bull trout rearing | Seton | 3,071 | 3,071 | 0.414 | 0.415 |
| bull trout rearing | Elk River | 4,308 | 4,308 | 0.390 | 0.391 |
| bull trout spawning | Bulkley | 4,798 | 4,798 | 0.629 | 0.624 |
| bull trout spawning | Morice | 2,777 | 2,777 | 0.594 | 0.591 |
| bull trout spawning | Pine | 3,409 | 3,409 | 0.649 | 0.646 |
| bull trout spawning | Seton | 2,232 | 2,232 | 0.636 | 0.634 |
| bull trout spawning | Elk River | 3,221 | 3,221 | 0.645 | 0.639 |
| chinook rearing | Bulkley | 5,160 | 5,160 | 0.170 | 0.182 |
| chinook rearing | Morice | 3,326 | 3,326 | 0.281 | 0.288 |
| chinook rearing | Seton | 1,494 | 1,494 | 0.538 | 0.541 |
| grayling rearing | Pine | 1,829 | 1,829 | 0.478 | 0.477 |
| steelhead rearing | Bulkley | 6,549 | 6,549 | 0.154 | 0.170 |
| steelhead rearing | Morice | 4,064 | 4,064 | 0.237 | 0.245 |
| steelhead rearing | Seton | 2,066 | 2,066 | 0.475 | 0.482 |

For grayling in the Elk River group there was nothing to compare: the published network has no accessible stretch there
either.

The code was also held to known answers. Run on the published network itself, in the Bulkley (the Pine for grayling), it
gave back the published rate and grade on every segment of the same size, which is all of them but one. That one has no
flow of its own and took one of two tied parent lines', a tie settled another way since the published grades were made
(#161). And every row joins to one row of `link`'s published export of the same build, with none left over.

## What `link` draws of each rule

The map draws `link`'s rule, which is the published one in full for the rearing of bull trout, chinook, coho,
steelhead and westslope cutthroat. The set's key table says so for each species and stage, worked out from the limits
the build logged.

| species and stage | drawn | how it differs from the published rule |
|---|---|---|
| bull trout rearing | the published rule | |
| bull trout spawning | part of it | sizes streams by flow (at least 0.041 m³/s), not by width (at least 2 m); stops at a slope of 5.49 %, not 25 % |
| chinook rearing | the published rule | |
| coho rearing | the published rule | |
| steelhead rearing | the published rule | |
| westslope cutthroat rearing (too few groups) | the published rule | |
| grayling rearing | `link`'s `default` limits | sizes streams by flow (at least 0.021 m³/s), not by width (at least 1.5 m) |

The other seven species and stages have no tuned rule and draw `link`'s `default` limits: the spawning of chinook, coho,
grayling, sockeye, steelhead and westslope cutthroat, and sockeye rearing. In these groups the tuned build sizes streams by
flow and `default` by width, so the lines are not quite `default`'s own, but for sockeye rearing, in lakes alone.

**Westslope cutthroat is in the Elk River group alone, and its rule is drawn to be looked at, not adopted.** It draws
2,515 km of rearing there, where `link`'s `default` draws 2,049. `link`'s other configs keep `default`'s limits for the
species.

## What changed since the first set

**The third set (2026-12-29) adds the Elk River,** and with it lines for westslope cutthroat (NewGraphEnvironment/link#700).
All 902,391 rows of the four earlier groups are the ones of the second set; the new group adds 153,608.

**The second (2026-12-28) drew three species further.** `link` stopped chinook, coho and steelhead rearing at an upper
flow of 100, 40 and 60 m³/s. No fish record set those limits and the published rules have none, so `link` opened them
(NewGraphEnvironment/link#690) and built the four groups again. Its segments, slopes and access came out the same, so
all 902,391 rows of grades are the ones of the first set. The lines drawn are longer, on four large rivers:

| species | km drawn, first set | km drawn since | where the added km lie |
|---|---:|---:|---|
| chinook rearing | 3,465 | 3,720 | Bulkley 165, Fraser 65, Bridge 25 |
| coho rearing | 4,370 | 4,735 | Bulkley 165, Morice 92, Fraser 65, Bridge 42 |
| steelhead rearing | 3,646 | 4,008 | Bulkley 165, Morice 92, Fraser 65, Bridge 40 |

The Fraser and the Bridge are in the Seton group. The lines and the grades both read a river's modelled natural flow, and
most of the Bridge's km here lie below Terzaghi Dam, where the flow the fish meet is not the natural one.

## Limits

- **Rearing drawn on a large river is the whole channel line.** Electrofishing samples a river's margins, so what the
  chinook records there say is about the margins ([`chinook_stream_size.md`](chinook_stream_size.md)). What the records
  on large rivers say for chinook, coho, steelhead, westslope cutthroat and bull trout is in
  [`large_rivers.md`](large_rivers.md) (#549, #564).
- **Bull trout spawning's grades run higher off the drawn lines than on them,** in all five groups. `link` stops at a
  slope of 5.49 %, and the curve still expects use above it. The grades and the lines answer from different rules there.
- **How near a larger river is was measured from this build's own segments,** for the lines and the grades alike. The
  published grades measured it from the simpler network's segments. For the grades, that, the new cuts and the newer
  build's slopes together move no group's mean by more than 0.016 (above); a single segment can move more, which was not
  measured. For the lines, `link` measured how much more the simpler network's distances could let in, as an upper
  bound: 175 km of steelhead rearing, 106 km of chinook rearing, 91 km of bull trout spawning and 36 km of coho rearing
  over the first four groups, the Elk River not measured (`link`, `data-raw/logs/tuned_parent_540/README.md`).
- **On lines through lakes, wetlands and rivers mapped by both banks a grade reaches past the visits the curve was
  fitted on.** The set marks them (`stream_branch` false).

## How to read the set

`s3://fresh-bc/habitat/review_grade/`, private. Read `manifest.json` first and then the files it lists: each build
replaces the set, and a file an earlier build wrote can remain beside them. `grades/` has one file per species and
stage, for the six tuned and westslope cutthroat rearing, one row per segment, keyed by `blue_line_key` and its two measures
as `link`'s habitat export is. `keys.parquet` has 14 rows, one per species and stage, and is the only place the other
seven have a status. The columns are listed in #302 and declared in `R/review_grade.R`; `link` reads them, so they
change with `link`.

The next build is graded the same way: `scripts/README.md`, 0326, gives the order. Where
`link` rebuilt the groups in the same schema, its logs hold two runs, which 0326 refuses: `link`'s
`data-raw/logs/rearing_limits_690/grade_views.sql` makes a schema of views over one of them for `SCHEMA`. A replaced copy is kept for 30 days.
