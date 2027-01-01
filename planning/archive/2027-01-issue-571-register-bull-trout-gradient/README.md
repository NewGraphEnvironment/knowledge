## Outcome

The baselines register now holds bull trout rearing's gradient at 13.49 %, what link's `default` has held since link
0.128.0, in place of the proposed 15 %, which was not adopted. The register gains a fourth standing, `judgement`, for a
value resting on professional judgement. No literature source gives the figure, and review found that link had first
read it off fish records (the 95th percentile of pooled bull trout and Dolly Varden record gradients), so the register,
the research notes and the generated page say both, and that the start is not independent of the records the tuning
scores. The wording was first taken from the issue; checking it against link's own record of the value is what found
the gap. A sweep for the proposal's figures also misses a sentence that states only the old default, which is how one in
`research/field_gradient.md` got through to review.

The outcomes article's paragraph on later changes to link's `default` names link 0.107.0's alone. Nothing in it is
false, and it was left as it is.

## Measurement

Distances are held-out score behind the best rule, lower is better, on bull trout rearing, from
`data-raw/baseline_repick.R` with the register's new start:

| tuning tables | pick from link's old 10.49 % | pick from 13.49 % |
|---|---|---|
| published network | MAD ≥ 0.35 m³/s, 10.49 %: 65.3 (SE 73.7) | MAD ≥ 0.35 m³/s, 13.49 %: 56.5 (SE 75.5) |
| #92's | MAD ≥ 0.1 m³/s, 30 %: 0.6 (SE 9.9) | MAD ≥ 0.35 m³/s, 13.49 %: 69.3 (SE 73.7) |

No published rule moved: the pick is made again at the next full retune (#491).

## Evidence

`scripts/logs/habitat/20270101_baseline_repick-BT_rear*`

Closed by: the pull request for branch 571-baselines-register-bull-trout-rearing-gr
