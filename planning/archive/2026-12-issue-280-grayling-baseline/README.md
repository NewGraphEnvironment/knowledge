## Outcome

#280 proposed a grayling `default` for link from #140's evidence and started the baselines register
(`inst/method/baselines.csv`) with its six rows: rearing streams to 5.49 % rather than 3.49 %, spawning streams from
3 m wide rather than 4 m, and the other four values kept, each with its sources, purpose and standing (owner's answers
at the plan gate, 2026-12-04: capture records may ground a value; the drafted values; the thresholds table's columns
left as they are, the standing moved to #139). `tests/testthat/test-baselines-register.R` holds each row with a link
version to link's `default` at that tag and each cited source to its table. Grayling rearing was retuned from the
proposed start (`scripts/0320` `START=register`, DEV only), with a control first, and repicked offline from both saved
tables (`data-raw/baseline_repick.R`): no score and no pick moved. The proposed start carries the gradient every
one-SE pick already had, so it cannot say whether the width floor or the near-river exception the best rules carry is
right; the write-up is `research/grayling_habitat.md` ("The baseline we propose") and the anchoring "after" is in
`research/baseline_anchoring.md`. The plan was corrected once: `grid_args` reached every key alike, so
`knw_tune_run()` gained per-key entries. Filed in link as NewGraphEnvironment/link#580.

## Measurement

- Control (`DEV=1 SPECIES=GR`, 0.4 min on 12 workers, no database): all 7,740 grayling rearing rules reproduce the
  published table's held-out deviance, distance to the best and SE with differences of 0, the same region and picks.
  The scorer commits since the published run changed nothing for this key.
- Proposed start: the same scores as the control on every rule; picks unchanged on the published (minimal-network)
  tables (`width>=1.5|g<=0.0549|none`, flow `width>=2|g<=0.0549|none`) and on #92's full-network table
  (`width>=2|g<=0.0549|none`, flow `mad>=0.021|g<=0.0549|none`). The proposed `default` comes into the one-SE region on
  the minimal network (9.3 behind, SE 10.9; link's current one is 14.4, SE 11.8) and stays outside on #92's (10.0, SE
  5.5; link's 19.3, SE 6.7). At 1.96 SE the minimal network's picks become the proposed starts themselves.
- Anchoring unchanged: each pick two parts (size and exception) from the best a pick may be on both readings.
- Code review: four rounds; rounds 2 and 3 found defects inside earlier fixes (a quoted path that broke `~`, a scoped
  sentence beside an unscoped one, a whole-block test skip), and the loop ended on an enumeration of every sentence and
  every NULL/skip path (`review-round3.md`, `review-round4.md`, `review-verdict.md`).

## Evidence

`scripts/logs/habitat/20261204_*`

## Owed

- link's decision on the proposed values (the link issue filed in Phase 3); once link adopts them, the rows' `link_version` moves from `proposed` to that version and the test holds them to it
- Mark #280's place in #139's member table done by hand once the PR merges

Closed by: the pull request for branch 280-grayling-propose-link-s-default-from-the
