# What the evidence says about the near-a-river exception

**Verified:** 2026-12-20, on the published run (tuning run `20261103_0838`, evidence `c746c582…`) · **Issues:** #63 (this
measurement), #177 (move 8, which carried it) · **Produced by:** `data-raw/exception_evidence_check.R`, writing
`data/tune/exception/exception_evidence.csv` and its run table (`scripts/logs/habitat/*_exception_evidence_check.txt`)
· **Status:** measured; the tie-break is kept for now and put to the owner again with these numbers before the next
retune.

Only chinook rearing has clear support for the near-a-river exception from both readings. The scored rules favour it
there by more than two standard errors, and a curve that knows distance to a river predicts held-out groups much better
than one that does not. For coho the scored rules favour it but the curve does not. For steelhead both lean towards it
within one standard error. For bull trout rearing, bull trout spawning, grayling and westslope cutthroat there is no
case for it worth a departure from `default`. The published recommendations keep the exception for chinook, coho,
steelhead and bull trout spawning: chinook's and coho's regions hold no rule without it, and steelhead's and bull trout
spawning's each hold one, which departs from `default` as often as the recommended rule and scores worse.

## What the exception is, and how the pick treats it

A habitat definition can carry an allowance for small streams near a large river: a stream too small or too steep for
the rule still counts when a river of some size is within some distance downstream (`Q3@D1000` is a 3 m³/s river within
1 km). The tuning scores every rule on held-out watershed groups and keeps those within one standard error of the best,
the region. Inside the region it recommends the rule with the fewest departures from `link`’s `default`, and the
exception counts as one departure; between rules with as many departures, the better score wins. So unless `default`
itself carries the exception, the recommendation drops it wherever the region holds a rule without it that departs from
`default` less often, even when the best-scoring rule has it, and keeps it where every such rule departs more often or as
often and scores worse. That is the tie-break this file is about.

## The two readings

**The grid.** For each key, the best rule with no exception is set beside the best rule, in held-out deviance (lower is
better), with that difference's standard error (the scorer's `se_diff`, with the watershed group as the unit). A gap of
0 means the best rule has no exception; a gap well over its standard error means no rule without the exception comes
close.

**The curve.** The key's use curve, which the grade is drawn from, is fitted once with distance to a river (the tuning's
surface of size and distance together) and once with size alone, on the same visits and folds, and each scores its
held-out groups. The distance is to a river of the key's pick's exception size, or of 10 m³/s where the pick carries no
exception (the curve's default), as it does for bull trout rearing, grayling and westslope cutthroat. A positive gain
means knowing the distance predicts unseen groups better. It is one summed deviance per curve, with no standard error,
so a small gain says little. The refit with distance reproduces each summary's `dev_curve` to a relative 1.1 × 10⁻⁷ or
better, except westslope cutthroat's (8 × 10⁻⁶), whose one held-out visit at a
data set or era its training folds lack is now read at the zero contrast (#203).

| key | best rule | best with no exception | gap (SE) | no-exception rules in the region | recommended carries it | curve gain from distance |
|---|---|---|---|---|---|---|
| chinook rearing | `mad>=0.75\|g<=0.09\|Q3@D1000` | `mad>=0.1\|g<=0.07\|none` | 177.6 (78.9) | 0 of 102 | yes | +189.8 |
| coho rearing | `mad>=0.1\|g<=0.04\|Q3@D2000` | `mad>=0.03\|g<=0.04\|none` | 59.3 (26.8) | 0 of 13 | yes | −166.8 |
| steelhead rearing | `mad>=0.5\|g<=0.0549\|Q1@D250` | `mad>=0.15\|g<=0.0549\|none` | 24.5 (27.6) | 1 of 89 | yes | +31.7 |
| bull trout spawning | `width>=2\|g<=0.25\|Q1@D500` | `width>=2\|g<=0.13\|none` | 4.2 (4.1) | 1 of 97 | yes | −4.4 |
| grayling rearing | `width>=2\|g<=0.0549\|Q50@D500` | `width>=2\|g<=0.0549\|none` | 3.9 (5.3) | 14 of 843 | no | +1.1 |
| bull trout rearing | `mad>=0.1\|g<=0.2\|Q20@D100` | `mad>=0.1\|g<=0.2\|none` | 0.7 (9.9) | 30 of 241 | no | −156.7 |
| westslope cutthroat rearing | `mad>=0.03\|g<=0.25\|none` | the same rule | 0 | 3 of 104 | no | −71.4 |

## What sat on the other side of the tie-break

The tie-break dropped an exception the best rule carried for two keys only, bull trout rearing and grayling rearing,
and both gaps are well inside one standard error. Their curves do not test the exceptions dropped: both picks carry
none, so each curve reads distance to a 10 m³/s river, not to the 20 or 50 m³/s river of the exception the best rule
carried. Read that way, bull trout rearing's curve predicts held-out groups worse with distance than without, and
grayling's gains 1.1, which one summed deviance cannot tell from nothing. So on the published run neither reading argues
for the exceptions the tie-break dropped, though no curve was fitted to their own river sizes.

The other direction is the one to watch. Coho's recommendation carries the exception because its region holds no rule
without one, yet its curve predicts held-out groups better without distance, by 166.8. The step rule and the smooth
surface disagree there, and the next retune should read coho's exception against both before it is published again.

## What these numbers are, and are not

They are the published run's, on the minimal network and the evidence it was scored on (the run table in
`data/tune/exception/` names the run). A promotion does not rerun `data-raw/exception_evidence_check.R`, so after the next
one they describe the run before it until the script is rerun, which that promotion owes (#348, #349). The grid's gap is a difference of held-out deviances with a standard error; the
curve's gain is not, and a gain of a few units either way is no evidence. Neither reading is a test of the exception's
size or distance: the grid's pairs are its ladder's (`exc_q`, `exc_d`), and the curve reads distance to the river size
of each key's own pick, or to 10 m³/s where the pick has no exception. The tuning summary carries the grid's gap from the next run (`exception_gap`,
`exception_gap_se`); the thresholds table does not yet.
