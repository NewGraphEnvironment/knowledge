## Outcome

bcfishpass's example parameter sets were read at one pinned commit (`7bafb952`) and reduced to five chinook rearing
rules on the 45 groups chinook rearing is scored on, four of which cover enough of them to score
(`example_newgraph`'s is link's `default`). Seven set rows (`example_fptwg`, `example_cwf` and `example_psf_fraser`,
the latter two and an all-MAD rule on wet's and fwapg's MAD) were scored beside the published grid by the tuned
rules' own tests, after a control that gave the published run `20261103_0838` back exactly, under a verdict rule
committed before any score. Every set row trails the tuned rule: 210 to 262 units of held-out deviance behind the
best, outside the one-SE region on all five fold seeds and in every bootstrap resample, at about link's `default`;
each that reads MAD scores worse on fwapg's MAD than on wet's. Channel width against MAD group by group favours MAD
on wet's flows and neither on fwapg's. Spawning could not be scored (no chinook spawner evidence) and went to #323,
at Al's choice, against bcfishpass's known spawning reaches. `knw_tune_score()` now returns each group's held-out
deviance. Write-up: `research/parameter_sets.md`. The scripts were first named for bcfishpass and renamed for what
they do at Al's word mid-run.

## Measurement

- Control: all 6,149 published rules' held-out deviance to the published table's six decimals (largest difference
  0), the same pick, region (102 rules) and folds, nested selection 1322.677, 4 of 4 seeds, bootstrap share 0.095.
- Set rows: 1432.6 to 1484.6 held-out deviance against the pick's 1222.2, `default`'s 1460.4 and no rule's 1509.3;
  SEs 85 to 93; `example_cwf` and the all-MAD rule on wet's MAD ahead of `default` by just over one SE (−27.8, SE
  27.0 and 27.6).
- Channel width minus MAD over groups: +29.1 (SE 25.1) on wet's MAD, 45 groups; −12.4 (SE 29.1) on fwapg's, 29.
- Runs: control 9.8 to 10.2 min, joint and each seed 2.3 to 2.8 min, on 8 workers; a full run 23 min.
- The first run was stopped after its control passed (the rename); the two later runs agreed byte for byte on
  every score table, the second recording the counts the caveats quote.
- Review: ten `/code-check` rounds. Rounds 1 to 3 found guard gaps and wrong numbers; from round 4 each round found
  a defect inside an earlier fix, nearly all prose quantifiers ("each set" sweeping in an unscored set, a breakdown
  that did not add up), until an enumeration of every claim-bearing sentence (96) came back with one wrong member,
  cut. None changed a score, a verdict or the conclusion.

## Evidence

`scripts/logs/habitat/20261202_parameter_sets_score.txt`, `data/tune/parameter_sets/`, and this directory's
`review-round*.md`.

## Owed

- #301's member row for #276 and #139's body each get one line naming the result and the research file

Closed by: the pull request for branch 276-score-the-example-parameter-sets-in-bcfi
