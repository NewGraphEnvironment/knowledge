# Chinook habitat: bcfishpass's example parameter sets, scored by the tuning's tests

**Verified:** 2026-12-02, readings and verdict rule only; no set has been scored yet · **Issues:** #276, #301, #139 ·
**Produced by:** `data-raw/bcfishpass_sets_read.R` (tables `data/tune/bcfishpass_sets/ch_sets.csv` and
`ch_set_methods.csv`, bcfishpass at `7bafb952c2602efc51bf86b5176ee063e3f14054`) and, to come,
`data-raw/bcfishpass_sets_score.R`.

**Status:** open. The readings and the verdict rule below are set before any score is made; the scoring script
refuses to run unless they are committed and unchanged.

## The sets

bcfishpass ships six example parameter sets in its `parameters/` folder. Each gives per-species thresholds and, per
watershed group, whether habitat is drawn on channel width (`cw`) or mean annual discharge (`mad`). Read at
bcfishpass `7bafb952` (`parameters/` last changed at `1fae4eae67`, 2026-07-07), they reduce to four chinook rearing
rules on the 45 watershed groups chinook rearing is scored on (`ch_sets.csv`, `rear_rule_id`):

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

Each set's rearing rule is read at each visit of the published chinook rearing population (run `20261103_0838`:
4,858 visits in the 45 groups with both outcomes, 234 with chinook), as bcfishpass's chinook SQL reads a stream
segment: gradient at most the set's maximum, on link's segment gradient; in a channel-width group a width of at least
1.5 m (the tuned rules' width, `cw_deploy`); in a MAD group a MAD above 0.28 and at most 100 m³/s; nothing in a group
the set does not list. MAD is read twice, from wet (`mad_pick`, the tuned rules' flow) and from fwapg (`mad_m3s`, the
source the sets were drawn on). An all-MAD row (`allmad`, gradient 5 %, MAD in all 45 groups) is scored beside them
for the channel width against MAD comparison.

The sets are scored as the tuned rules were: each joins the published grid of 6,149 rules as a candidate that can
never be picked, and the grid is scored on the published five folds of groups (seed 54), each group scored only when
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
