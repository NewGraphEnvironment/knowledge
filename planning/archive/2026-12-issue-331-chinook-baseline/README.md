## Outcome

Chinook's six rows join the baselines register (`inst/method/baselines.csv`). Rearing streams with a mean annual
discharge from 0.5 m³/s, Woll 2015's floor for stream-type juvenile chinook in the Mat-Su, are proposed to link in place
of 0.28 m³/s (Agrawal's ocean-type California model): NewGraphEnvironment/link#588. The other five values are kept with
their sources and standing (the spawning MAD, 0.46 m³/s, borrowed: no source gives it). The owner's gate answers
(#331's body, 2026-12-05) were 1(a) the draft as written, 2(a) chinook capture records named, not cited, 3(a) the
near-river exception's discharge out of scope, 4(a) no chinook use rate, nothing filed. Every literature row the
register cites or names (42) was read against its PDF by three reviewers; the errors of meaning they and the five
review rounds found were fixed in place: 44 rows of `data/literature_evidence.csv` and 12 of `data/ip_model_registry.csv`
(Woll 2015's chinook are stream-type and its mapping appendix is B; Porter et al. 2008's p. 67 trees were fitted on the
Interior Freshwater Ecoregion; bounds, regions, cited sources and notes). What was learned: every quote verified, and still 19 of
the 42 rows checked said more or less than their source somewhere (a field or the note), and in review each corrected fact had copies (other
research files, the other rows of the same source, NEWS, the link issue) that a fix to one copy left stale; the loop
ended only on an enumeration of every sentence the branch wrote. The write-up is `research/habitat_literature.md`,
"Chinook's baselines"; chinook rearing's after is in `research/baseline_anchoring.md`.

## Measurement

- The control DEV run on the published evidence reproduces `data/tune/CH_rear_tune.csv` exactly: 6,149 rules, every
  score difference 0, both picks the same.
- From the proposed start (DEV run and offline repick agree): the published pick stays `mad>=0.75|g<=0.09|Q3@D1000`,
  the best rule, because all 102 region rules are three parts from the width start and the tie goes to the best score.
  The flow start's pick moves from MAD 0.28 (25.7 behind, SE 27.4) to 0.5 (7.6 behind, SE 17.7) on the minimal network,
  and from 24.8 (SE 26.9) to 6.5 (SE 17.5) on #92's full network. Every start sits outside the region (`default`
  238.3 behind, SE 95.0; proposed flow start 213.4, SE 84.2): every region rule has a near-river exception and a
  gradient of 7 % or more, which the tuning's starts lack. The plan's offline forecast held on every number.
- Spawning against bcfishpass's known spawning reaches (116 common groups, stream lines): the 0.46 m³/s MAD at 4.49 %
  scores 0.761, level with link's width-based `default` (0.752); the best rule keeps 0.46 and lifts the gradient to
  30 % (0.775), level with `default` to 11 %. No spawning value changed.
- `0280` passes after every correction (1,304 rows; 117 registry quotes; model links intact).

## Evidence

`scripts/logs/habitat/20261205_{baseline_repick-CH_rear,tune_anchor_check-ch-,tune_table_compare-ch-,tune_run-ch-dev-,literature_verify}*`;
the row audits `audit331_{A,B,C}.md` and the review rounds `review-round*.md` in this directory.

## Owed

- link's decision on any proposed value (the link issue filed in Phase 4); once link adopts one, its row's
  `link_version` moves from `proposed` to that version and the test holds it there (NewGraphEnvironment/link#588)
- Mark #331's place in #139's member table done by hand once the PR merges

Closed by: the pull request for branch 331-chinook-baseline-gradient-width-and-disc
