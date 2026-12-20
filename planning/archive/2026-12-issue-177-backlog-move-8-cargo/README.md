# Backlog move 8: the cargo the next retune and promotion carry (#177)

## Outcome

Move 8 was planned as the next retune and promotion with its cargo. The plan found that neither retune could start:
#348 needs link's provincial run of its minimal-network bundle on wet's filled discharge, and #349 needs link's
province-wide builds at its current tokens. Neither existed on 2026-12-19. At the gate the owner took option (a):
build the cargo's code now and leave the retunes. So this move landed four batches' code, each proved on the published
run without moving a published table:

- #355: the comparison runs on fresh 0.54.0 and later again (`near_river_lfid`).
- #203: the curve reads an unseen held-out level at the reference; the prior's fallback stops a run; the nested check
  is nested and recorded in the score cache.
- #72: the readers hold a grade table's `ref_edge` to its curve's `edge_stream`.
- #63: the exception's evidence is measured (`research/exception_evidence.md`, `data/tune/exception/`).
- #148: a key's return from `not_modelled` through promotion is tested.

#348, #349 and the remainders of #63 and #148 were left unplaced at the gate. Their bodies carry the list of what the
first promotion after this owes.

Learned:

- The cargo's code was quick to prove. Its prose was not: five review rounds found 19 findings, all in prose or messages and
  none in the R code. The mechanism was a sentence written from belief rather than from the code path or table it
  describes, and a changed fact edited in only some of its copies.
- The tie-break statement was found short twice. It was then cut to `.tune_pick()`'s own steps.
- A change to what the scorer writes breaks every script whose control holds a rescore to the published output. Here
  that is `data-raw/parameter_sets_score.R` and `data-raw/chinook_window_tune.R`. Both now refuse, and say why only
  where the nested sum is the cause.

## Measurement

The nested check costs 1.86 times the scoring minutes. The seven fitted keys took 49.2 min against 26.5 before, on 12
workers, on a machine shared with another session's workers (load 37 to 59 on 16 cores), so the minutes are noisy.
The fits per rule pattern go from 25 to 45 (1.8×). That is under the plan's 3× limit, so the nesting landed.

The before-run reproduced every published nested-check total (control). Afterwards:

- The check points away from the pick for grayling, steelhead and bull trout spawning, and toward it for westslope
  cutthroat.
- 19 of 35 fold picks changed.
- The fallback stop stayed silent.

`DEV=1 0320` before and after picks the same rule for every key, with the control reproducing every published pick.
No grade gate moves. Westslope cutthroat's curve deviance falls by 0.013, its one unseen-level visit read at the zero
contrast.

The exception's evidence on the published run (gap in held-out deviance, with SE, and the curve gain from distance):

| Key | Gap (SE) | Curve gain |
|---|---|---|
| CH | 177.6 (78.9) | +189.8 |
| CO | 59.3 (26.8) | −166.8 |
| ST | 24.5 (27.6) | +31.7 |
| BT spawn | 4.2 (4.1) | −4.4 |
| GR | 3.9 (5.3) | +1.1 |
| BT rear | 0.7 (9.9) | −156.7 |
| WCT | 0 | −71.4 |

Only chinook has support from both readings. Decision 2 stays (a), provisionally, and goes to the owner again with
these numbers. The live comparison on fresh 0.61.2 reproduced the tracked `default` and tuned km for chinook rearing
in VICT and LKEL. Written into `research/exception_evidence.md` and `research/bayesian_alignment.md`.

## Evidence

`scripts/logs/habitat/20261220_*` holds the compare-fresh, grade-edge, exception-evidence, nested-check
(before/after), DEV cargo and Bayesian-alignment logs. `data/tune/exception/` holds the exception table.

## Owed

- The retunes themselves (#348, #349) and the promotion: the next backlog pass places them; they start on the
  owner's word once link's builds exist.
- Decision 2 put to the owner again with the curve test's numbers, before the retune.
- fresh installed on the other machine that runs this repo's database steps, before a comparison runs there.

Closed by: the pull request for branch 177-backlog-move-8-rides-the-next-retune-and
