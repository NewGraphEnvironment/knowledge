# Chinook habitat: bcfishpass's example parameter sets, scored by the tuning's tests

**Verified:** rearing 2026-12-02, against the tracked tables in `data/tune/parameter_sets/` and the scripts below; the
readings and verdict rule were committed at `6464baa6` before any score was made. Spawning 2026-12-05, its readings
and verdict rule committed at `43cec8f2` before any score · **Issues:** #276, #301, #139, #323, #361 ·
**Produced by:** `data-raw/parameter_sets_read.R` (tables `data/tune/parameter_sets/ch_sets.csv` and
`ch_set_methods.csv`, bcfishpass at `7bafb952c2602efc51bf86b5176ee063e3f14054`) and
`data-raw/parameter_sets_score.R` (tables `data/tune/parameter_sets/ch_rear_{scores,by_group,agree,cw_mad,run}.csv`,
log `scripts/logs/habitat/20261202_parameter_sets_score.txt`), scored beside the published chinook rearing run
`20261103_0838` on its evidence (md5s `c746c582…`, `6a2e28f1…`, `2e0f0f41…`); for spawning,
`data-raw/known_spawning_read.R` (`ch_spawn_{known,presence}.csv`, log
`scripts/logs/habitat/20261205_known_spawning_read.txt`) and `data-raw/parameter_sets_spawn_score.R`
(`ch_spawn_{scores,by_group,nested,run}.csv`, log `scripts/logs/habitat/20261205_parameter_sets_spawn_score.txt`) on
link's minimal build `20261102_203300-60ab009d`. A chinook promotion stales the rearing tables; a new minimal build
the spawning ones.

**Status:** done. For rearing every scored set trails the tuned rules by the rule set beforehand. For spawning, scored
against bcfishpass's known spawning reaches, link's `default` draws known spawning on stream lines far better than
random; there `example_fptwg` and `example_cwf` score worse than it, and some rules of the spawning grid score better
(#139 decides any change).

## Short answer

**bcfishpass's example chinook rearing rules predict where chinook were caught about as well as link's `default`
does, and well short of the tuned rule.** Scored by the tuned rules' own tests, on the same 4,858 electrofishing
visits in the same 45 watershed groups, each scored set row is 210 to 262 units of held-out deviance behind the best rule (2.4
to 2.9 times its SE). Each is outside the one-SE region on the main folds and on all four other fold seeds, and
inside it in none of 200 bootstrap resamples.

- **What the sets do.** Five sets give chinook rearing thresholds, and four of their rules cover enough of the 45
  groups to score (the fifth lists one). All
  draw rearing habitat where a stream is no steeper than 5 % (5.49 % in `example_newgraph`) and either at least
  1.5 m wide or carrying more than 0.28 m³/s of mean annual discharge (MAD). They differ in which groups use width
  and which use MAD. `example_newgraph`'s rule is link's `default`.
- **How they were judged.** A rule is scored on how well it predicts, on groups the fit never saw, whether chinook
  were caught at a visit (held-out deviance; lower is better). Seven set rows were scored (`ch_rear_scores.csv`); each joined the published grid of 6,149 rules
  as a candidate the pick passes over, after the published grid alone had given the published run back
  exactly.
- **What came back.** Every set row, on either MAD source, **trails** the tuned rules. Against `default` most are
  within one SE; `example_cwf` and an all-MAD rule, both on wet's MAD, are ahead of it by just over one SE.
  Every set row that reads MAD scores worse on fwapg's MAD, the source bcfishpass reads, than on wet's.
- **Channel width against MAD.** On wet's MAD, MAD scores better than channel width over the 45 groups by the rule
  set beforehand (by 29.1 against an SE of 25.1); on fwapg's, in the 29 groups where it has a value, neither does.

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

**What this is not.** It scores each set row's segment predicate alone, as the tuned rules are scored. bcfishpass then
keeps rearing only on spawning streams or where it connects to spawning (the caveats give the rule), and link's
third stage, which the tuning leaves out, drops rearing with no spawning within 10 km; so this is not a score of
bcfishpass's full chinook model on its own network.

## The sets

bcfishpass ships six example parameter sets in its `parameters/` folder. A set gives per-species thresholds and, per
watershed group, whether habitat is drawn on channel width (`cw`) or mean annual discharge (`mad`); `example_ccira`
gives neither (it models access only). Read at
bcfishpass `7bafb952` (`parameters/` last changed at `1fae4eae67`, 2026-07-07), they reduce to five chinook rearing
rules (`ch_sets.csv`, `rear_rule_id`), four of which cover enough of the 45 watershed groups chinook rearing is
scored on to score:

| set | rearing gradient at most | method in the 45 groups | scored |
|---|---|---|---|
| `example_cwf` | 5 % | channel width in 16, MAD in 29 | yes |
| `example_fptwg` | 5 % | channel width in all 45 | yes |
| `example_newgraph` | 5.49 % | channel width in all 45 | is link's `default`, already scored |
| `example_psf_fraser` | 5 % | MAD in 29; 16 not listed, so no habitat | yes |
| `example_testing` | 5 % | MAD in 1 | no: one of the 45 groups |
| `example_ccira` | none | none | no: no chinook thresholds (access only) |

All five sets with chinook thresholds share the rearing size limits: a channel width of at least 1.5 m, or a MAD
above 0.28 and at most 100 m³/s. `example_newgraph`'s rule is link's `default` (`width>=1.5|g<=0.0549|none`). No
set's README names a discharge source; `example_cwf`'s says discharge is used "where available". bcfishpass's chinook
SQL reads fwapg's modelled discharge (`fwa_stream_networks_discharge`), so the sets were drawn on fwapg's MAD, which
has no value in 16 of the 45 groups: exactly `example_cwf`'s channel-width groups and `example_psf_fraser`'s
unlisted ones.

## The readings

### What is scored

Each scored set's rearing rule is read at each visit of the published chinook rearing population (run `20261103_0838`:
4,858 visits in the 45 groups with both outcomes, 234 with chinook), as bcfishpass's chinook SQL reads a stream
segment: gradient at most the set's maximum, on link's segment gradient; in a channel-width group a width of at least
1.5 m (the tuned rules' width, `cw_deploy`); in a MAD group a MAD above 0.28 and at most 100 m³/s; nothing in a group
the set does not list. MAD is read twice, from wet (`mad_pick`, the tuned rules' flow) and from fwapg (`mad_m3s`, the
source the sets were drawn on). An all-MAD row (`allmad`, gradient 5 %, MAD in all 45 groups) is scored beside them
for the channel width against MAD comparison.

The scored sets are scored as the tuned rules were: each set row joins the published grid of 6,149 rules as a candidate the pick
passes over while any published rule is in the region, and the grid is scored on the published five folds of groups (seed 54), each group scored only when
held out, with the bootstrap, the nested selection and four more fold seeds (55 to 58). A lower held-out deviance is
better. Before the sets are scored, the published grid alone must give the published run back, or the scoring stops.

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

The control gave the published run back: all 6,149 rules' held-out deviances to the published table's six decimals,
the same pick, recommended rule, region (102 rules) and folds, the nested selection 1322.677, the pick on all four
other seeds, and the pick recommended in 0.095 of 200 bootstrap resamples (in the one-SE region in 0.665). The rendering checks held: `example_newgraph` puts the same visits in as
`default`, `example_fptwg` differs from it only at gradients between 5 and 5.49 %, and `example_psf_fraser` on
fwapg's MAD is the all-MAD rule on fwapg's MAD.

### Each set against the tuned rules

Every set row is outside the one-SE region on the main folds and on seeds 55 to 58, and in no bootstrap resample's
region: by the verdict rule, each **trails**. The tuned pick is in the region on all four other seeds.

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

A negative difference against `default` favours the set. Only `example_cwf` and the all-MAD rule, both on wet's MAD, are
ahead of `default` by more than one SE, and by little more. link's `default_tuned` rule, `mad>=0.28|g<=0.0549|none`,
is ahead of it by 39.0 (SE 29.0).

### Against the nested selection

The best rule is the lowest of thousands of rules scored on the same groups, so its 1222.2 flatters the tuning. The
nested selection, which chooses on four folds and scores the fifth, totals 1322.7, and every set row's total (1432.6 to
1484.6) is above it. Fold by fold the set rows are behind it on four of the five folds. On fold 4 every set row (279.8 to
286.6), `default` (276.2) and no rule (283.4) score lower than the nested selection's 297.0: the rule chosen on the
other folds did worse there than no rule did.

| fold | nested selection | sets | `default` | no rule |
|---|---|---|---|---|
| 1 | 228.7 | 258.1 to 272.9 | 271.0 | 279.0 |
| 2 | 234.0 | 271.9 to 277.0 | 271.9 | 285.7 |
| 3 | 220.7 | 242.4 to 272.8 | 245.5 | 260.7 |
| 4 | 297.0 | 279.8 to 286.6 | 276.2 | 283.4 |
| 5 | 342.4 | 373.9 to 389.7 | 395.9 | 400.5 |

### `example_psf_fraser` on its own groups

The set lists 29 of the 45 groups. In the other 16 (1,465 visits, 54 with chinook) it draws nothing, and a rule
that is the same for every visit of a group scores close to what no rule scores there (within 3 units in each of
the 16): there it totals 391.1 on wet's MAD and 393.8 on fwapg's against no rule's 397.0. On its own 29 groups it scores 1050.0 on wet's MAD and 1090.8 on fwapg's, against 820.4 for the
tuned pick (229.5 behind, SE 78.4, on wet's), 1081.1 for `default` and 1112.3 for no rule. The pick was chosen on
these same groups.

### Channel width against MAD, group by group

`example_fptwg` (channel width in every group) against the all-MAD rule, both at 5 %, group by group
(`ch_rear_by_group.csv`, `ch_rear_cw_mad.csv`; a positive difference favours MAD):

| MAD source | groups | MAD lower | width lower | summed difference | SE | reading |
|---|---|---|---|---|---|---|
| wet | 45 | 26 | 19 | +29.1 | 25.1 | MAD better |
| fwapg | 29 | 15 | 14 | −12.4 | 29.1 | neither |

On wet's MAD nearly all of the difference sits in the 29 groups `example_cwf` reads on MAD (summed +28.3; MAD
lower in 17, width in 12). In the 16 groups it reads on width the two are level (summed +0.8; MAD lower in 9, width
in 7). On wet's MAD no single group's difference passes 12 units; on fwapg's one group's reaches 22.7.

### Where the sets and the tuned rule agree and differ

`ch_rear_agree.csv` counts, for each set row, the visits both rules put in, each alone, and neither, with the
visits that caught chinook, over the 45 groups and group by group. Two examples:

| | both in | set only | tuned pick only | neither |
|---|---|---|---|---|
| `example_fptwg` | 936 (158 chinook) | 1,562 (24) | 464 (39) | 1,896 (13) |
| `example_cwf`, wet | 749 (113) | 576 (14) | 651 (84) | 2,882 (23) |

These two put in many visits where chinook were seldom caught (1.5 % of `example_fptwg`'s visits the pick leaves
out) and leave out visits the pick puts in where they often were (8.4 % for `example_fptwg`, 12.9 % for
`example_cwf`).

## Spawning

The visits carry no chinook spawner evidence, so `CH_spawn` is `no_response` in the published run and the tests the
tuned rules face cannot score the spawning sets. `ch_sets.csv` lists each set's spawning thresholds (`example_ccira` has none) beside link's
`default` (read at link `193cb8aa`, the commit the published evidence was built on) with the predicate bcfishpass's
SQL applies, in the groups its species-presence table marks as holding chinook: gradient at most 3 % (`example_cwf`, `example_psf_fraser`), 4 % (`example_fptwg`, `example_testing`) or
4.49 % (`example_newgraph`, and link's `default`); in a channel-width group a width over 4 m or a river polygon; in a
MAD group a MAD over 0.46 m³/s or a stream of order 8 or more. #323 scores them against bcfishpass's known spawning
reaches instead (`data/user_habitat_classification.csv` at bcfishpass `7bafb952`: 1,893 chinook reaches marked
spawning in 125 groups, 22 marked not spawning), by the readings and rule below, set before any score was made.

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

### What came back for spawning

**link's `default` spawning rule draws almost all the known chinook spawning lines on stream lines while drawing
under a fifth of the stream length chinook can reach.** In the 116 common groups (defined under "The spawning readings"), `default` (a stream at least 4 m wide and no steeper than 4.49 %) draws 1,432 of the 1,531 km
of known spawning on accessible stream lines (0.935) on 23,644 of their 128,778 km (0.184), a score of +0.752 (SE
0.020): far better than drawing the same length at random. On stream lines `example_fptwg` and `example_cwf` score
worse than `default`, and some rules of the spawning grid score better: 17 of the 168 on the spawning lines and 99 on
the FISS spawning points.

What the score means: the score is the share of the known spawning a rule draws less the share of the reachable
stream length it draws. A rule that drew stream length at random would draw known spawning in proportion and score
about 0, and the closer a rule comes to drawing only the segments that hold known spawning, the higher it scores. Because the response says where
chinook spawn and almost never where they do not, a rule's score cannot say it draws habitat where chinook never
spawn, only whether its length holds more known spawning than random length does.

**Stream lines in no waterbody, the 116 common groups** (`ch_spawn_scores.csv`; a negative difference is worse than
`default`):

| rule | known spawning drawn (lines) | reachable length drawn | score | SE | against `default` | SE | FISS points drawn | against `default` | SE |
|---|---|---|---|---|---|---|---|---|---|
| link's `default` | 0.935 | 0.184 | +0.752 | 0.020 | | | 0.770 | | |
| `example_newgraph` | 0.935 | 0.183 | +0.752 | 0.020 | +0.0005 | 0.0002 | 0.770 | +0.0007 | 0.0001 |
| `example_fptwg` (4 %) | 0.920 | 0.173 | +0.747 | 0.021 | −0.005 | 0.005 | 0.732 | −0.027 | 0.014 |
| `example_cwf` (3 %, MAD in 55 groups) | 0.824 | 0.112 | +0.711 | 0.027 | −0.041 | 0.017 | 0.634 | −0.065 | 0.025 |
| `mad>=0.46\|g<=0.0449` (ladder) | 0.892 | 0.131 | +0.761 | 0.021 | +0.009 | 0.012 | | | |
| `mad>=0.46\|g<=0.3` (ladder) | 0.938 | 0.163 | +0.775 | 0.017 | +0.023 | 0.018 | 0.909 | +0.160 | 0.029 |

- **The sets.** `example_newgraph` is `default` but for the stream segments exactly 4 m wide (87 km in these groups),
  which bcfishpass's strict width test leaves out; they hold 0.27 km of known spawning and no FISS point, so it is ahead of `default` by
  a sliver the rule still calls better. `example_fptwg` (4 %) is worse than `default`: its stricter gradient gives up
  more known spawning than length. The 1,270 km `example_newgraph` draws beyond it (gradients between 4 and 4.49 %)
  hold known spawning at 1.56 times the rate of reachable stream length as a whole (SE 0.47; `ch_spawn_nested.csv`).
  `example_cwf` is worse still; it differs from `default` in two ways at once, a 3 % gradient everywhere and fwapg's
  MAD in place of width in 55 of the groups, and this scoring does not part the two.
- **The ladder** against `default`, by the rule set beforehand (common groups; each row counts the 168 rules):

  | branch, reading | better | of them MAD, width | level | worse |
  |---|---|---|---|---|
  | stream lines, spawning lines | 17 | 17, 0 | 62 | 89 |
  | stream lines, FISS points | 99 | 83, 16 | 21 | 48 |
  | river polygons, spawning lines | 28 | 18, 10 | 14 | 126 |
  | river polygons, FISS points | 0 | | 168 | 0 |

  On stream lines `mad>=0.46` at gradients of 20 % or more draws 0.909 of the FISS points against `default`'s 0.770,
  on less length. Raising `mad>=0.46`'s gradient limit from
  4.49 to 30 % adds 0.032 of the reachable length and 0.045 of the known spawning, so known spawning lies on segments
  steeper than 4.49 %. The frontier of capture against length (65 rules on the lines, `frontier` in the table) holds
  no single best rule: the best of 168 rules scored on the same groups
  flatters itself, so these differences point #139 at rules to test, not at a rule to adopt.
- **River polygons.** Every rule draws 0.90 to 0.97 of the reachable river-polygon length and 0.98 to 0.999 of the
  4,352 km of known spawning there, so each scores only +0.03 to +0.08: on river polygons the rules hardly
  discriminate. On river polygons `example_cwf` is ahead of `default` on the spawning lines (+0.036, SE 0.009) and level
  with it on the FISS points. The ladder's rules read river polygons by gradient alone, so they make 12 distinct readings there.
- **`example_psf_fraser` on its own 53 groups** (MAD on fwapg's flows, 3 %): on stream lines it draws 0.848 of the
  known spawning lines on 0.075 of the length (+0.773, SE 0.029), against `default`'s 0.959 on 0.149 (+0.810): worse
  than `default` by 0.037 (SE 0.019). On river polygons it is ahead of `default` on the spawning lines (+0.026, SE
  0.012).
- **The reaches marked not spawning.** Of their 29.5 km on accessible stream lines, `default` draws 3.4 km and
  `example_cwf` 1.0 km; all 21.3 km on river polygons are drawn by every rule.

**Caveats for spawning.**

- **The segment predicate alone is scored.** Both bcfishpass and link overlay this same known-habitat file on their
  modelled spawning, so their published spawning flags would score the response against itself; the overlay is left
  out of every rule here.
- **A presence-mostly response.** 22 reaches are marked not spawning; nothing marks where people looked and found
  none, so known spawning gathers where surveys and planning teams worked.
- **Two thirds of the known length is on river polygons** (4,401 of 6,508 km after merging), where the rules hardly
  differ; the stream-line reading carries the comparison.
- **Provenance by source.** The FISS points are bcfishobs observations of spawning made 100 m stubs; PSF's lines
  come from FISS, reports, maps and expert workshops by its own account. Neither was drawn on a habitat model, but the
  PSF lines' own record for chinook was not read.
- **link's access gates every rule**, so a set is scored on link's reachable network, not its own access model.
- **Whole segments.** A rule draws or leaves out a whole segment of the minimal network (the median accessible stream
  segment in the 125 groups read is 278 m), so a known reach that covers part of a segment counts only where the rule
  draws that segment.
- **Width-based rules read link's segment width**, which fwapg models only on streams of order 2 or more, so a width
  rule draws a first-order stream only where a width was measured.

## Caveats

- **The segment predicate only.** bcfishpass keeps rearing only on spawning streams and in clusters connected to
  spawning (downstream of it, or upstream within 10 km with no 5 % slope between); the tuned rules are scored
  without link's third stage, which drops rearing with no spawning within 10 km, and so are the set rows.
- **Width is `cw_deploy`.** bcfishpass reads fwapg's channel width table, which holds field measurements at 2,318
  of the 4,858 visits (48 %): scoring a width rule against the visits' own measured widths would credit it with what
  was measured at the visit, so the set rows read the tuned rules' modelled width.
- **The first-order exception is not read here.** bcfishpass passes a first-order stream off a parent of order 5
  or more whatever its width, but only where a width exists. The set rows read `cw_deploy`, which has no value at any of
  the population's 1,082 first-order visits (fwapg models no width on first-order streams; 256 of those visits carry
  a field-measured width in fwapg's table, which the set rows do not read), and the evidence carries no parent stream
  order, so the scoring does not pass the exception to `.set_rule_in()` at all.
- **Gradient is link's segment gradient**, as the tuned rules read it; bcfishpass reads its own segments'.
- **The waterbody filter is the population's.** bcfishpass draws rearing only on a river polygon or a line in no
  waterbody, and the set rows do not test it: 2 of the 4,858 visits sit on an Atlas line inside another waterbody, none
  with chinook.
- **Two MAD sources.** fwapg has no MAD at 1,539 of the 4,858 visits: 1,465 in the 16 groups where it has none
  (exactly `example_psf_fraser`'s unlisted groups and `example_cwf`'s width groups) and 74 in the other 29; wet has
  one at every visit. No visit carries more than 100 m³/s on either.
- **A rule constant within a group scores close to what no rule does there**, so a set that leaves a group out is
  charged or credited little for it: over its 16 unlisted groups `example_psf_fraser` totals 391.1 on wet's MAD and
  393.8 on fwapg's, against no rule's 397.0.
- **One published run.** The comparison holds for run `20261103_0838` on the minimal network; a later chinook
  promotion stales it.

## Specification

- `data-raw/parameter_sets_read.R` reads bcfishpass's `parameters/` (both files of each example folder, and its README
  where it has one) and the chinook SQL over HTTPS at `7bafb952`, stops unless the SQL still reads the predicates rendered
  here, and writes `ch_sets.csv` (one row per folder and link's `default`: rearing and spawning thresholds, method
  counts, the 45 groups' methods, the distinct rule ids, why a folder is not scored, the README's words on discharge
  and the SQL's discharge table with its lines) and `ch_set_methods.csv` (folder, group, method).
- `.set_rule_in()` (`R/set_rule_in.R`, tested in `tests/testthat/test-set_rule_in.R`) is a set's rearing predicate.
- `data-raw/parameter_sets_score.R` refuses unless this file's verdict rule is as committed at `6464baa6` and the
  evidence's md5s are the published run's; cuts the population as `0320` does; scores the published grid alone and
  stops unless it gives the published run back; scores the grid with the seven set rows (`set_<set>`, with `_wet` or `_fwapg` where it reads MAD,
  passed over by the pick) with the bootstrap and nested selection, and again on seeds 55 to 58; and writes the readings from
  `knw_tune_score()`'s `group_dev` and `group_null`. `ch_rear_run.csv` records the bcfishpass and knowledge
  commits, the run, the evidence, the population, the settings and the counts the caveats quote (visits with a
  field-measured width, first-order visits, MAD over 100 m³/s and missing on each source, waterbody visits).
- `data-raw/known_spawning_read.R` re-reads bcfishpass's known-habitat file and species-presence table over HTTPS at
  `7bafb952` (and link's copies, recording them identical or not), stops unless the chinook rows are as planned
  (`.ks_uhc_read()`), lays the reaches on link's minimal network by branch and access (`R/known_spawning.R`), and
  writes `ch_spawn_known.csv` (km and counts by group, source, branch and access, never the reaches) and
  `ch_spawn_presence.csv`.
- `.set_rule_in(stage = "spawn")` is a set's spawning predicate; `.ks_default_spawn_sql()` compiles link's `default`
  with fresh, held to a pinned md5.
- `data-raw/parameter_sets_spawn_score.R` refuses unless the spawning readings and verdict rule are as first committed
  and its inputs are committed, the schema is the minimal build's run and the connection is on the database's host;
  scores the sets, `default` and the ladder with the group bootstrap; and writes `ch_spawn_scores.csv` (every rule,
  group set, branch and reading), `ch_spawn_by_group.csv` (rows with anything drawn, and each group's totals under
  rule `total`), `ch_spawn_nested.csv` and `ch_spawn_run.csv` (versions, the predicate's md5, the build, the flow
  load, the groups, the rendering differences by reason, and counts of segments, length and known spawning by
  branch).
