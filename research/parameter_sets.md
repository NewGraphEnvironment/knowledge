# Chinook habitat: bcfishpass's example parameter sets, scored by the tuning's tests

**Verified:** 2026-12-02, against the tracked tables in `data/tune/parameter_sets/` and the scripts below; the
readings and verdict rule were committed at `6464baa6` before any score was made · **Issues:** #276, #301, #139,
#323 · **Produced by:** `data-raw/parameter_sets_read.R` (tables `data/tune/parameter_sets/ch_sets.csv` and
`ch_set_methods.csv`, bcfishpass at `7bafb952c2602efc51bf86b5176ee063e3f14054`) and
`data-raw/parameter_sets_score.R` (tables `data/tune/parameter_sets/ch_rear_{scores,by_group,agree,cw_mad,run}.csv`,
log `scripts/logs/habitat/20261202_parameter_sets_score.txt`), scored beside the published chinook rearing run
`20261103_0838` on its evidence (md5s `c746c582…`, `6a2e28f1…`, `2e0f0f41…`). A chinook promotion stales it.

**Status:** done for rearing. Every scored set trails the tuned rules by the rule set beforehand. Spawning cannot be
scored by these tests and is #323.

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
  were caught at a visit (held-out deviance; lower is better). Seven set rows were scored (three sets, two of them on both MAD sources, and an all-MAD rule); each joined the published grid of 6,149 rules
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
reaches (`data/user_habitat_classification.csv`: 1,893 chinook reaches marked spawning in 125 groups at bcfishpass
`7bafb952`, 22 marked not spawning), once a test that a response with so few absences can support is set.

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
