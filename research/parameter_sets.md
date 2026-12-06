# Chinook habitat: bcfishpass's example parameter sets, scored by the tuning's tests and known spawning

**Verified:** rearing 2026-12-02, spawning 2026-12-05, against the tracked tables in `data/tune/parameter_sets/`; each
set of readings and its verdict rule was committed (rearing `6464baa6`, spawning `43cec8f2`) before any score was made ·
**Issues:** #276, #301, #139, #323, #361 · **Produced by:** `data-raw/parameter_sets_read.R` and
`data-raw/parameter_sets_score.R` (rearing, beside the published chinook rearing run `20261103_0838` on link's minimal network; log
`scripts/logs/habitat/20261202_parameter_sets_score.txt`); `data-raw/known_spawning_read.R` and
`data-raw/parameter_sets_spawn_score.R` (spawning, on link's minimal build `20261102_203300-60ab009d`; logs
`scripts/logs/habitat/20261205_*`). A chinook promotion stales the rearing tables; a new minimal build the spawning ones.

## Short answer

**For rearing, bcfishpass's scored example rules predict where chinook were caught about as well as link's `default` does and
well short of the tuned rule. For spawning, `default` draws the known spawning on stream lines far better than random, and some rules
of the spawning grid draw it better than `default` does.**

link's `default` draws rearing on streams no steeper than 5.49 % and at least 1.5 m wide, and spawning on streams no
steeper than 4.49 % and at least 4 m wide.
Rearing was judged by held-out deviance: how well a rule predicts whether chinook were caught at a visit, on groups the
fit never saw (lower is better). Spawning has no such response, so it was judged by score: the share of known spawning
a rule draws less the share of reachable stream it draws (0 is no better than random).

On 4,858 electrofishing visits in 45 watershed groups, each rearing set row is 210 to 262 units behind the best rule,
outside the one-SE region on all five fold seeds and inside it in none of 200 bootstrap
resamples; `example_cwf` and the all-MAD rule, both on wet's MAD, score better than `default` by just over one SE and the rest within one. Every set row reading mean annual discharge (MAD) scores worse on
fwapg's MAD, the source bcfishpass reads, than on wet's. On wet's MAD, MAD beats channel width over the 45 groups by the rule set beforehand (29.1, SE 25.1); on
fwapg's, in the 29 groups with a value, neither does.

| rule | held-out deviance | behind the best | its SE | verdict |
|---|---|---|---|---|
| tuned pick, `mad>=0.75\|g<=0.09\|Q3@D1000` | 1222.2 | 0 | | the published pick |
| nested selection (a rule chosen on four folds, scored on the fifth) | 1322.7 | | | |
| link's `default_tuned`, `mad>=0.28\|g<=0.0549\|none` | 1421.4 | 199.3 | 84.8 | |
| `example_cwf`, wet's MAD | 1432.7 | 210.5 | 86.2 | trails |
| all MAD, wet's MAD | 1432.6 | 210.5 | 85.6 | trails |
| `example_psf_fraser`, wet's MAD | 1441.1 | 218.9 | 85.0 | trails |
| link's `default` = `example_newgraph` | 1460.4 | 238.3 | 95.0 | |
| `example_fptwg` (channel width in all 45) | 1461.7 | 239.5 | 93.3 | trails |
| `example_cwf`, fwapg's MAD | 1470.9 | 248.8 | 90.4 | trails |
| `example_psf_fraser` or all MAD, fwapg's MAD | 1484.6 | 262.5 | 89.8 | trails |
| no rule | 1509.3 | | | |

In the 116 common groups, `default` draws 0.935 of the known spawning on 0.184 of the reachable stream lines (score
+0.752, SE 0.020). 17 of the grid's 168 rules score better than `default` on the spawning lines and 99 on the
FISS points (stream lines): rules for #139 to test, not one to adopt.

## The sets

Five of bcfishpass's six example sets (`7bafb952`) give chinook thresholds and, per group, whether habitat is drawn
on channel width or MAD. They reduce to five chinook rearing rules (`ch_sets.csv`), four scorable on the 45 groups, all
at a width of at least 1.5 m or a MAD above 0.28 and at most 100 m³/s. bcfishpass's SQL reads fwapg's MAD, so the sets were drawn on it, which has no
value in 16 of the 45 groups: `example_cwf`'s width groups and `example_psf_fraser`'s unlisted ones.

| set | rearing gradient at most | method in the 45 groups | scored |
|---|---|---|---|
| `example_cwf` | 5 % | channel width in 16, MAD in 29 | yes |
| `example_fptwg` | 5 % | channel width in all 45 | yes |
| `example_newgraph` | 5.49 % | channel width in all 45 | is link's `default`, already scored |
| `example_psf_fraser` | 5 % | MAD in 29; 16 not listed, so no habitat | yes |
| `example_testing` | 5 % | MAD in 1 | no: one of the 45 groups |
| `example_ccira` | none | none | no: no chinook thresholds (access only) |

## The readings

### What is scored

Each rearing rule is read at each visit of the published population (4,858 visits, 234 with chinook), as bcfishpass's
chinook SQL reads a segment: link's segment gradient (bcfishpass reads its own segments'), the tuned rules' modelled width (`cw_deploy`), and MAD from wet
and from fwapg; an all-MAD row (gradient 5 %, MAD in all 45 groups) is scored beside the sets. Each row joins the published grid of 6,149 rules as a
candidate the pick passes over while any published rule is in the region, scored on the published five folds (seed 54).

### The verdict rule

A set's **score** is its held-out deviance on the 45 groups. The **best rule** is the lowest-scoring rule of the
grid the set joins; the **one-SE region** is every rule within one SE of the best, the SE being the scorer's (the
standard deviation of the 45 groups' differences from the best, times the square root of 45). Each set row, on each
MAD source, gets one of four verdicts against the tuned rules:

1. **Beats the tuned rules:** the set is the best rule on the main folds (seed 54) and on at least three of the four
   other seeds.
2. **Matches the tuned rules:** not (1), and the set is in the one-SE region on the main folds and on at least three
   of the four other seeds.
3. **Trails the tuned rules:** the set is outside the one-SE region on the main folds.
4. **Unsettled:** in the region on the main folds and on fewer than three of the four other seeds.

**Against the nested selection.** The best rule's score is the lowest of thousands of rules chosen on the same
groups, so it flatters the tuning. The nested selection picks a rule on four folds and scores it on the fifth
(published total 1322.677, `data/tune/CH_rear_honest.csv`). Each set's score is set beside it, fold by fold: a set
whose total is below it did better on these groups than choosing a rule from the data did. This is reported, not a
verdict.

**Against link's `default`.** Each set's difference from `default` (`example_newgraph`'s rule) on the main folds, with
its SE over the 45 groups, is reported: a set is said to score better or worse than `default` only where the
difference is larger than one SE.

**`example_psf_fraser` on its own groups.** In its 16 unlisted groups a set draws no habitat, and a rule that is the
same for every visit of a group scores about what no rule scores there. Its score on its 29 groups, and its
difference there from the tuned pick with the SE over the 29, is reported beside the 45-group score. It is never
called a region, and the pick was chosen on those same groups.

**Channel width against MAD, group by group.** For each group, `example_fptwg` (channel width) against `allmad` (MAD)
on wet's MAD, and on fwapg's in the 29 groups where it has one, beside the method `example_cwf` gives the group.
Channel width is said to score better than MAD across the groups only if the summed difference is negative by more
than one SE over the groups (MAD better if positive by more than one SE); otherwise neither is. No verdict is given
for a single group.

**Every reading is reported whatever the verdicts:** each set's score, difference from the best and its SE, region
on each seed, bootstrap region share, per-fold sums, visits and detections inside the rule, and where it agrees and
differs with the tuned pick and with `default`, visit by visit.

## What came back

The grid alone gave the published run back. Each set row is outside the one-SE region, so each **trails**; a negative
difference against `default` favours the set.

| set row | visits in | chinook in | behind the best | SE | against `default` | SE |
|---|---|---|---|---|---|---|
| `example_fptwg` | 2,498 | 182 | 239.5 | 93.3 | +1.2 | 8.5 |
| `example_cwf`, wet | 1,325 | 127 | 210.5 | 86.2 | −27.8 | 27.0 |
| `example_cwf`, fwapg | 1,242 | 103 | 248.8 | 90.4 | +10.5 | 27.9 |
| `example_psf_fraser`, wet | 682 | 91 | 218.9 | 85.0 | −19.3 | 29.3 |
| `example_psf_fraser`, fwapg | 599 | 67 | 262.5 | 89.8 | +24.2 | 29.7 |
| all MAD, wet | 998 | 122 | 210.5 | 85.6 | −27.8 | 27.6 |
| all MAD, fwapg | 599 | 67 | 262.5 | 89.8 | +24.2 | 29.7 |
| link's `default` | 2,639 | 189 | 238.3 | 95.0 | | |
| tuned pick | 1,400 | 197 | 0 | | −238.3 | 95.0 |

Every set row's
total (1432.6 to 1484.6) is above the nested selection's 1322.7, and behind it on four of five folds.

| fold | nested selection | sets | `default` | no rule |
|---|---|---|---|---|
| 1 | 228.7 | 258.1 to 272.9 | 271.0 | 279.0 |
| 2 | 234.0 | 271.9 to 277.0 | 271.9 | 285.7 |
| 3 | 220.7 | 242.4 to 272.8 | 245.5 | 260.7 |
| 4 | 297.0 | 279.8 to 286.6 | 276.2 | 283.4 |
| 5 | 342.4 | 373.9 to 389.7 | 395.9 | 400.5 |

`example_psf_fraser` draws nothing in its 16 unlisted groups, scoring within 3 units of the no-rule score in each. On its own 29 groups
(the pick was chosen on those groups):

| on the 29 groups | held-out deviance | behind the pick | SE |
|---|---|---|---|
| `example_psf_fraser`, wet's MAD | 1050.0 | 229.5 | 78.4 |
| `example_psf_fraser`, fwapg's MAD | 1090.8 | 270.4 | 82.2 |
| tuned pick | 820.4 | | |
| link's `default` | 1081.1 | | |
| no rule | 1112.3 | | |

`example_fptwg` (width) against the all-MAD rule, both at 5 % (`ch_rear_cw_mad.csv`; positive favours MAD):

| MAD source | groups | MAD lower | width lower | summed difference | SE | reading |
|---|---|---|---|---|---|---|
| wet | 45 | 26 | 19 | +29.1 | 25.1 | MAD better |
| fwapg | 29 | 15 | 14 | −12.4 | 29.1 | neither |

On wet's MAD nearly all of the difference sits in the 29 groups `example_cwf` reads on MAD (+28.3); in its 16 width
groups the two are level (+0.8). `ch_rear_agree.csv` (set against pick), for two; each cell is visits, then chinook caught and their share:

| | both in | set only | tuned pick only | neither |
|---|---|---|---|---|
| `example_fptwg` | 936 (158; 16.9 %) | 1,562 (24; 1.5 %) | 464 (39; 8.4 %) | 1,896 (13; 0.7 %) |
| `example_cwf`, wet | 749 (113; 15.1 %) | 576 (14; 2.4 %) | 651 (84; 12.9 %) | 2,882 (23; 0.8 %) |

Both put in visits the pick leaves out where chinook were seldom caught, and leave out visits it puts in where they were caught more often.

## Spawning

The visits carry no chinook spawner evidence, so the tuning's tests cannot score spawning. #323 scores the sets'
spawning predicates (`ch_sets.csv`; `example_testing` and `example_ccira` are not scored) and link's `default` (link `193cb8aa`) against bcfishpass's known spawning reaches at
`7bafb952` (1,893 chinook reaches marked spawning in 125 groups, 22 marked not), by the readings and rule below.

### The spawning readings

**The response.** The known spawning reaches, read over HTTPS at bcfishpass `7bafb952` and laid on link's minimal
network (`fresh_default_minimal`, run `20261102_203300-60ab009d`) by `data-raw/known_spawning_read.R`
(`ch_spawn_known.csv`). A line source counts as length, with overlapping reaches merged so each metre counts once; a
point source (a FISS spawning point or an expert point, which bcfishpass made a 100 m stub) counts once, in the
segment holding its stub's midpoint. It says where chinook spawn and almost never where they do not, so no reading
here can say a rule draws habitat where chinook do not spawn; each says only whether a rule draws more of the known
spawning than the same length drawn at random would.

**The rules.** Each bcfishpass set that gives chinook spawning thresholds, rendered from its SQL at `7bafb952`
(`.set_rule_in(stage = "spawn")`): gradient at most the set's maximum; in a channel-width group a width over the
minimum (strictly), or a river polygon, and a width at most the maximum (so a river polygon with no width fails, as
in the SQL); in a MAD group fwapg's MAD over the minimum or a stream of order 8 or more; stream lines in no waterbody and river polygons only; only in groups the
set's method file lists and bcfishpass's species-presence table marks as holding chinook. link's `default`, its
predicate regenerated with fresh on link's `configs/default` at `193cb8aa` (never its stored flags, which overlay
this same file); link's method file reads channel width in every group. The 168 rules of the grid the tuning would
score for chinook spawning without an exception (`knw_tune_grid()` on link's `default` row: 9 MAD floors from 0.1 to
1 m³/s, among them `default`'s 0.46, and 5 width floors from 1 to 4 m, each crossed with 12 gradient maxima from 3 to
30 %, among them `default`'s 4.49 %), each applied in every group: on stream lines its size test (at least the floor,
on link's segment width or wet's MAD with the parent fallback) and its gradient (0 to the maximum, as fresh reads
it); on river polygons `default`'s river rule with the ladder's gradient (a river polygon with a width passes
whatever the size test). The exception rules are left out: the near-river exception was designed for rearing.
Every rule reads link's segment gradient and width; the sets read fwapg's MAD, the source their SQL joins. Every rule
is gated by link's chinook access (`accessible` and `access_ch > 0`), so a set's own access model is not what is
scored.

**Two branches, read apart.** Stream lines in no waterbody (edges 1000, 1100, 2000 and 2300) and river-polygon
segments (waterbody type R, connectors left out) are read separately, each against its own denominator: two thirds of
the known spawning length lies on river polygons, where the rules apply their river test rather than their size test,
and pooling the two would let the river polygons decide. Known spawning on inaccessible segments, connectors (1400, 1410, 1450), lakes,
wetlands, other segments and on no segment is out of both, and reported.

**The groups.** The common-group reading takes the spawning groups (any known spawning reach) where every rule it
scores can draw: listed by each scored set's method file and marked as holding chinook by bcfishpass's presence
table and by link's. A set is scored on the common groups when it can draw in at least two thirds of the 125
spawning groups (84); that reads `example_cwf`, `example_fptwg` and `example_newgraph`. A set below the floor but
drawing in at least 20 is read on its own groups beside link's `default` and the ladder on those same groups:
`example_psf_fraser`. `example_testing` (7 groups) is listed, not scored: too few groups to bootstrap over.

**For each rule and branch, group by group and summed over the groups:**

- **capture**: the share of the known spawning (accessible, in the branch) the rule draws, as length of lines and, a
  second reading, as a count of FISS points;
- **footprint**: the share of the accessible length in the branch the rule draws, in the same groups;
- **score**: capture minus footprint (summed over groups, each share is the groups' total over the groups' total).
  0 is no better than drawing the same length at random; higher is better;
- **ratio**: capture over footprint, reported beside the score and never used to rank.

**The headline is the line reading on all sources** (merged), because neither the FISS points nor the PSF lines were
drawn on a habitat model's output (read before this rule was set: the FISS points are bcfishobs observations of
spawning made 100 m stubs, bcfishpass#380; PSF's technical report names FISS, reports, maps and expert workshops for
its spawning locations, and no habitat model). The FISS points alone are the second reading; the PSF expert and PSE points (32 together) are reported, not scored.

### The spawning verdict rule

Each comparison below is made per branch and per reading, on the common groups (and, for `example_psf_fraser`, on its
own groups), from a bootstrap over the groups: 2,000 resamples of the groups with replacement, seed 323, every rule's
summed score recomputed in each. A difference's SE is the standard deviation of its 2,000 bootstrap values.

1. **Against random.** A rule is said to draw known spawning **better than random** where its score is above 0 by more
   than one SE, **worse than random** where below 0 by more than one SE, and **no better than random** otherwise.
2. **Against link's `default`.** A rule's paired difference in score from `default`: it is said to score **better** or
   **worse** than `default` only where the difference passes one SE; otherwise **level with** it.
3. **A looser rule against a stricter rule inside it** (each pair of scored sets and `default` where one draws every
   segment the other does, on the branch): the known spawning per km in the km the looser rule adds, over the known spawning per km of the branch
   (the background rate). Above 1 by more than one SE, the added km hold more known spawning than random km do;
   below 1 by more than one SE, less; otherwise neither. Reported, not a verdict on either rule.
4. **The ladder.** Its 168 rules are reported as a frontier of capture against footprint: the rules no other rule
   matches or beats on both. **No ladder rule is called the best**: the best of 168 rules scored on the same groups
   flatters itself, and the response cannot hold a rule out on groups it never saw as the tuning does.
5. **The reaches marked not spawning** (22): the length each rule draws of them, reported, not scored.

**Every reading is reported whatever the verdicts:** for each rule, branch and reading, capture, footprint, score,
ratio and its SE, over the groups summed and group by group (`ch_spawn_by_group.csv`), and the differences from
`default` with their SEs (`ch_spawn_scores.csv`). The rendering check runs first: where `example_newgraph` and link's
`default` disagree on a segment, the disagreement must be one of the differences by design (a width of exactly 4 m,
which bcfishpass's strict test fails and fresh's passes; a negative gradient, which fresh floors at 0; a segment on a
waterbody with no Atlas waterbody row, read by bcfishpass as no waterbody; a group bcfishpass's presence table or
method file leaves out and link's includes, or the reverse), each counted in `ch_spawn_run.csv`, or the scoring
stops.

### Spawning results

On stream lines in no waterbody, the 116 common groups (`ch_spawn_scores.csv`; a negative difference is worse than
`default`):

| rule | known spawning drawn (lines) | reachable length drawn | score | SE | against `default` | SE | FISS points drawn | against `default` | SE |
|---|---|---|---|---|---|---|---|---|---|
| link's `default` | 0.935 | 0.184 | +0.752 | 0.020 | | | 0.770 | | |
| `example_newgraph` | 0.935 | 0.183 | +0.752 | 0.020 | +0.0005 | 0.0002 | 0.770 | +0.0007 | 0.0001 |
| `example_fptwg` (4 %) | 0.920 | 0.173 | +0.747 | 0.021 | −0.005 | 0.005 | 0.732 | −0.027 | 0.014 |
| `example_cwf` (3 %, MAD in 55 groups) | 0.824 | 0.112 | +0.711 | 0.027 | −0.041 | 0.017 | 0.634 | −0.065 | 0.025 |
| `mad>=0.46\|g<=0.0449` (ladder) | 0.892 | 0.131 | +0.761 | 0.021 | +0.009 | 0.012 | | | |
| `mad>=0.46\|g<=0.3` (ladder) | 0.938 | 0.163 | +0.775 | 0.017 | +0.023 | 0.018 | 0.909 | +0.160 | 0.029 |

`example_newgraph` differs from `default` only on 87 km of streams exactly 4 m wide, with 0.27 km of known spawning.
`example_fptwg` gives up more known spawning than length; the 1,270 km between 4 and 4.49 % hold known spawning at 1.56
times the rate of reachable stream as a whole (SE 0.47). `example_cwf` also reads fwapg's MAD in 55 groups, which
this scoring does not part from its 3 % limit.

The ladder against `default` in the 116 common groups (each row counts the 168 rules):

| branch, reading | better | of them MAD, width | level | worse |
|---|---|---|---|---|
| stream lines, spawning lines | 17 | 17, 0 | 62 | 89 |
| stream lines, FISS points | 99 | 83, 16 | 21 | 48 |
| river polygons, spawning lines | 28 | 18, 10 | 14 | 126 |
| river polygons, FISS points | 0 | | 168 | 0 |

Raising `mad>=0.46`'s gradient limit from 4.49 to 30 % adds 0.032 of the reachable length and 0.045 of the known
spawning, so on stream lines known spawning lies on segments steeper than 4.49 %.

On river polygons every rule draws 0.90 to 0.97 of the reachable length and 0.98 to 0.999 of the 4,352 km of accessible known spawning in the 116 common groups, so
each scores +0.03 to +0.08, and the ladder's rules make 12 distinct readings there. Beyond the table above, against `default` on the spawning lines
(on river polygons' FISS points every set is level with it):

| set, groups | branch | score | SE | against `default` | SE | reading |
|---|---|---|---|---|---|---|
| `example_cwf`, 116 common | river polygons | +0.083 | 0.011 | +0.036 | 0.009 | better |
| `example_fptwg`, 116 common | river polygons | +0.051 | 0.008 | +0.0046 | 0.0008 | better |
| `example_psf_fraser`, its own 53 | river polygons | +0.055 | 0.014 | +0.026 | 0.012 | better |
| `example_psf_fraser`, its own 53 | stream lines | +0.773 | 0.029 | −0.037 | 0.019 | worse |

## Caveats

- **The segment predicate alone is scored,** as the tuned rules are: not bcfishpass's rule that keeps rearing on
  spawning streams or where it connects to spawning, nor link's third stage, which drops rearing with no spawning
  within 10 km, so this is not a score of bcfishpass's full model. For spawning the known-habitat overlay is left out, which would score the response against itself.
- **Rearing inputs differ from bcfishpass's.** Width is the modelled `cw_deploy`: fwapg's table holds field
  measurements at 48 % of visits, which would credit a rule with what the visit measured. `cw_deploy` has no value at the 1,082
  first-order visits, so the first-order exception is not read, and the waterbody filter is not tested (2 visits, none with chinook). fwapg has no MAD at 1,539 visits, wet at none.
- **A presence-mostly response.** Known spawning gathers where surveys worked, and nothing marks where
  people looked and found none. The PSF lines' own chinook record was not read, so their not being drawn on a habitat model rests on PSF's report. Two thirds of the known length (4,401 of 6,508 km, all 125 groups) is on river polygons, where the
  rules hardly differ. A rule draws whole segments (median accessible stream segment 278 m in the 125 groups read), and width rules draw a first-order stream only where a width was measured.

## Specification

What each script writes into `data/tune/parameter_sets/`:

| script | writes |
|---|---|
| `data-raw/parameter_sets_read.R` | `ch_sets.csv`, `ch_set_methods.csv` |
| `data-raw/parameter_sets_score.R` | `ch_rear_{scores,by_group,agree,cw_mad,run}.csv` |
| `data-raw/known_spawning_read.R` | `ch_spawn_known.csv`, `ch_spawn_presence.csv` |
| `data-raw/parameter_sets_spawn_score.R` | `ch_spawn_{scores,by_group,nested,run}.csv` |
