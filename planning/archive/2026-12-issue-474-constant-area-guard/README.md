## Outcome

The tuning's scorer now finds a log fished area that takes one value within every watershed group by its size once the
group means are taken out, against its size before (a relative tolerance of 1e-11), where it used to look for exactly
zero. Rounding mostly leaves a little noise instead of zero, so such a column was kept with an arbitrary coefficient and
#203's check, which stops a fold the prior cannot cover, said nothing. A second gap turned up in planning: when every
column projected to zero none was marked dropped, so the check was silent there too. Both are fixed and tested. No
published score or pick moves. The durable statement is in `research/bayesian_alignment.md` ("Is the prior a prior?"
and the `fallback_no_prior` row).

What was learned: a QR judges a column against its norm on entry, so a column projected beforehand has to be judged
against its norm before the projection. And the four review rounds found nothing in the code; every finding was a sentence
that stated a measurement more widely than it was made, several inside the round before's fix. Cutting those figures ended
it, where rewording them had not.

## Measurement

- **Published scores reproduced:** 50,439 rules in seven keys, largest difference 0 in every compared column, the same
  pick and recommended rule from both starts. It shows nothing is dropped wrongly; that the check fires is shown by the
  tests alone, since no published fold holds such a column (1 of the coho key's 63 modelled groups has one fished area,
  and none in the other six keys).
- **The guard's tests:** undoing the three parts of the change fails 15, 4 and 6 expectations.
- **Rounding noise over a fit's own steps:** up to 4.8e-14 of the column's norm at 4,000 visits and 5.1e-12 at 400,000, in two
  groups. A first probe drew the weights at random and gave at most 3e-14 at 400,000, which would have invited a tighter
  tolerance; round 1 caught it.
- **Cost:** +3.1 % at 6,000 visits and -1.9 % at 15,000, inside the noise.
- **Wrong turns:** the issue's "dyadic" (3, 5 and 0.75 are dyadic and were kept), and its "tiny coefficient" (it is
  arbitrary).

## Evidence

`scripts/logs/habitat/20261222_tune_table_compare-474-*`, `scripts/logs/habitat/20261222_tune_run-*-dev-474.txt`,
`scripts/logs/habitat/20261222_tune_worker_proof-474.txt`, `scripts/logs/habitat/20261222_bayesian_alignment_check*`

Closed by: the pull request for branch 474-tuning-the-fixed-effects-fit-keeps-a-col
