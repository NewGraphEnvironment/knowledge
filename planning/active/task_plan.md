# Task: Score the example parameter sets in bcfishpass's parameters/ folder with our tests, on chinook spawning and rearing (#276)

**If we do it:** before the tuned chinook habitat is published, we know how it compares with the published parameter
sets others run, scored by the same tests on the same fish records. **If we never do:** the tuned model is published
beside alternatives nobody has scored, and a reader can't tell whether ours does better, worse or the same.

bcfishpass ships example parameter sets in `parameters/`: per-species thresholds (`parameters_habitat_thresholds.csv`)
and, per watershed group, whether habitat is modelled on channel width or mean annual discharge
(`parameters_habitat_method.csv`). Most sets share their CH thresholds and differ mainly in which groups use channel
width and which use MAD. Our tuning scores rules against where sampling did and did not catch the species; these sets
have not been scored that way.

## Decided at the gate

No plan gate in this pane: the session was dispatched for the coordinator's plan gate, so these are the planning
session's decisions (2026-12-02), each mechanism, revised by the Plan review (`planning/active/review-plan.md`).

- **What the sets reduce to** (read 2026-12-02 at bcfishpass `main`, parameters last changed at `1fae4eae67`,
  2026-07-07): six example folders. `example_ccira` has no CH thresholds (access only): dropped, with why. The other
  five share rearing size floors (width ≥ 1.5 m, or MAD > 0.28 and ≤ 100 m³/s) and spawning size floors (width > 4 m,
  or MAD > 0.46 m³/s: strict, as the SQL reads; the issue body's "≥" is wrong for spawning), and differ in gradient
  (rearing 0.05 in four, 0.0549 in `example_newgraph`; spawning 0.03, 0.04 or 0.0449) and in the method per group.
  Against the 45 groups chinook rearing is scored on: `example_newgraph` (cw in all 45; its rearing rule is link's
  `default`, `width>=1.5|g<=0.0549|none`), `example_fptwg` (cw in all 45, gradient 0.05), `example_cwf` (cw in 16, MAD
  in 29, gradient 0.05), `example_psf_fraser` (MAD in 29, absent from 16), `example_testing` (1 of the 45: recorded,
  not scored).
- **Spawning cannot be scored by the tests the tuned rules face.** The evidence carries spawner evidence for char
  only, so `CH_spawn` is `no_response` in the published run (`data/tune/CH_spawn_summary.csv`). The spawning sets are
  read, reduced and listed beside link's `default`, unscored, with the SQL's extra pass rules (river polygons pass in
  cw groups, stream order ≥ 8 passes in MAD groups). Anything more is the follow-up issue the last decision below files.
- **The test is the tuned rules' own:** the rule's segment predicate read at each visit of the published chinook
  rearing population (`.tune_base()`, `.tune_population()`, `0320`'s `edge_stream` and `area_range`), scored by
  `knw_tune_score()` called directly (never through a score cache) on the published fold seed, folds, fit, prior,
  `d_floor`, `n_boot` and extra seeds (55 to 58), on the published evidence (md5s as `CH_rear_summary.csv`'s
  `evidence_md5`). "The same groups and the held-out groups" is read as the 45 groups with both outcomes, each scored
  only when held out; the 66 single-outcome groups inform no contrast and are counted. Like the tuned rules, the sets
  are scored without link's third stage and without bcfishpass's rearing-on-spawning-streams and connectivity steps: a
  difference the report names. The report holds to the published run `20261103_0838` and says so; a later chinook
  promotion stales it.
- **Each set's rule, rendered from bcfishpass's own SQL** (`model/02_habitat_linear/sql/load_habitat_linear_ch.sql`
  at the pinned commit): gradient ≤ max on link's `segment_gradient`; in a `cw` group, a width present and ≤ max and
  (≥ min, or a first-order stream whose parent is order 5 or more); in a `mad` group, MAD > min and ≤ max; a group the
  set does not list is out, as the SQL's inner join on the method table draws nothing there; an NA fails its test, and
  the closure returns no NA (`knw_tune_score()` stops on one). The set closure lives in `R/` as an internal function
  with tests.
- **The first-order exception is inert here, so no database stage.** It fires only where a width exists, and
  `cw_deploy` is NA on all 1,082 first-order visits of the population (fwapg models no order-1 width): the report says
  so with the count, and the closure keeps the condition only as a width-present test.
- **Width is `cw_deploy`, the tuned rules' width, not bcfishpass's own table.** fwapg's table holds FDIS field
  measurements at 2,318 of the 4,858 visits (48 %), and CLAUDE.md forbids scoring a width rule against the visits'
  own measured widths; the report names this as the one place the rendering departs from bcfishpass.
- **MAD is read twice:** wet's (`mad_pick`, the tuned rules' flow and the issue's ask) and fwapg's (`mad_m3s`, the
  visit's own line's `fwa_stream_networks_discharge` value, which is the segment's: bcfishpass joins by the same
  `linear_feature_id`), because no set names its discharge source but bcfishpass's SQL reads fwapg's table. fwapg has
  no MAD in 16 of the 45 groups (exactly `cwf`'s cw groups and `psf_fraser`'s unlisted ones), so on fwapg's MAD
  channel width against MAD can be read only in the 29.
- **Two scoring calls.** First the control: the published grid alone (its 6,149 rules from `CH_rear_tune.csv`'s grid
  columns), `extra = TRUE`, guarded as `data-raw/chinook_window_tune.R` guards its control: folds equal
  `CH_rear_groups.csv`; population 4,858 / 234 / 45; every rule's `round(dev_heldout, 6)` within 1e-6; `pick`,
  `recommended`, `in_region`, `n_in`, `n_detect_in`, `converged` identical; `honest_dev_rec`, `seeds_same_rec` and
  `boot_rec_share` within 1e-3 of the summary; the largest difference logged. Then the published grid plus the set
  rows, the sets' readings taken from this call. The guard is never on the second call: if a set beats the published
  best there, the best and region move, which is the result the report needs, not a failure.
- **Set rows join the grid as candidates that can never be picked:** `departures` NA (sorted last by `.tune_pick()`),
  `is_default` FALSE, `exc_q`, `exc_d`, `departures_flow` NA, names that cannot collide with a grid rule string
  (`bfp_<set>_<flow>`). The joint call's `pick` and `recommended` columns are not written as findings. Each set's
  region membership on seeds 55 to 58 comes from one `extra = FALSE` call per seed.
- **The fair comparator is the nested selection,** not the pick: the pick's held-out total is the minimum over 5,239
  patterns chosen on the same deviances, while the sets are fixed in advance. Each set's total and per-fold sums sit
  beside `CH_rear_honest.csv` (nested selection 1322.677, `default` 1460.446, no rule 1509.258).
- **What counts as a set beating, matching or trailing the tuned rule is written into the research file and committed
  before any score,** as `data-raw/chinook_window_tune.R` does.
- **Per-group held-out deviance comes from the scorer itself:** `knw_tune_score()` returns `group_dev` (rows the
  modelled groups in `names(folds)` order, columns the grid's rules named by `rule`, main seed only) and `group_null`
  (the no-rule deviance per group), tested against `dev_heldout` and `se_diff`. It serves readings the totals cannot:
  a set on its own groups only (`example_psf_fraser`'s 29: its groups' share of the 45-group held-out score on the
  published folds, with a paired SE against the pick, never called a region, noting the pick was chosen on those same
  groups), channel width against MAD group by group (the issue's step 3), and the per-fold sums.
- **A rule constant within a group scores about the no-rule deviance there** (each held-out group refits its own
  intercept), so `psf_fraser` is not charged for the 54 detections in its 16 unlisted groups' 1,465 visits, and "no
  habitat" scores as "all habitat" would. The report says so.
- **The bcfishpass commit is pinned by full sha** in the script, and every file is read at it.
- **Outputs are tracked under `data/tune/bcfishpass_sets/`,** a subdirectory, as `data/tune/flow_window/` is: `0325`,
  `0330` and `knw_thresholds_table()` list `data/tune/` without recursing, so nothing published reads them, and no
  promotion is involved. No home path reaches a tracked file or log: the evidence directory is recorded by its md5s
  and a relative label (`.knw_path_rel()`).
- **The report is a research file,** `research/bcfishpass_parameter_sets.md`, written as a plain-language walk with
  the specification below it. The articles are not changed here.
- **Chinook spawning: option (b), Al at this session's resume (2026-12-02).** The spawning sets are listed unscored
  beside link's `default` with why, and a follow-up issue is filed in Phase 5 to score them against another spawning
  response. Al pointed to bcfishpass's known-habitat file, `data/user_habitat_classification.csv`: at the pinned sha
  it holds 1,949 CH rows in 126 groups, 1,893 marked spawning (999 from FISS spawning points, 839 from the Pacific
  Salmon Foundation), 22 marked not spawning and 24 marked rearing, so as a spawning response it is nearly
  presence-only, and the follow-up must define a test that can use it.

## Phase 1: Read and reduce the sets

- [x] `data-raw/bcfishpass_sets_read.R`: read every example folder's two files and README at the pinned bcfishpass sha
      (full sha in the script, files fetched over HTTPS at that sha); write `data/tune/bcfishpass_sets/ch_sets.csv`
      (one row per folder: CH rearing and spawning thresholds, method counts, groups listed, groups of the 45 covered,
      the distinct-rule id it shares, why a folder is not scored) and `ch_set_methods.csv` (folder × group × method,
      for the groups listed)
- [x] Record the designed discharge source: none of the READMEs names one; bcfishpass's CH SQL at the pinned sha joins
      `whse_basemapping.fwa_stream_networks_discharge` (fwapg). A column in `ch_sets.csv` with its source line
- [x] List the spawning thresholds, strict floors and extra pass rules as the SQL states them, beside link's `default`
      CH spawning row read at the published run's link sha (`193cb8aa…`, as `0320` reads it, or the tracked summary),
      unscored, in `ch_sets.csv`
- [x] Read bcfishpass's `LICENSE` (Apache 2.0 software section, ODbL database section): add the derived files to
      `inst/NOTICE.md` under "Terms not yet settled", and to #76's body

## Phase 2: Per-group held-out deviance, and the set closure

- [ ] Tests first (`tests/testthat/test-tune_score.R`): `group_dev` has one row per modelled group in `names(folds)`
      order and one column per grid rule named by `rule`; its column sums equal `dev_heldout`; rules with one in/out
      pattern share values; `se_diff` is reproduced from it; `group_null` sums to the no-rule total
- [ ] `knw_tune_score()` returns `group_dev` and `group_null`; roxygen `@return`; `devtools::document()`; NEWS bullet;
      `knw_tune_run()`'s score cache still reads back a cache without them
- [ ] Tests first (`tests/testthat/test-bfp_rule_in.R`): the internal set closure (`R/bfp_rule_in.R`) at its bounds
      (> against ≥ for MAD and width), NA width or MAD, a group the method file does not list, the ≤ 100 MAD cap, the
      first-order exception needing a width, no NA returned; then the function

## Phase 3: Pre-register the readings

- [ ] In `research/bcfishpass_parameter_sets.md`, before any score: what counts as a set beating, matching or trailing
      the tuned rule (against the best's SE and region on the main seed and seeds 55 to 58, and against the nested
      selection's 1322.677), and which readings are reported; commit it

## Phase 4: Score the sets on chinook rearing

- [ ] `data-raw/bcfishpass_sets_score.R`: `EVIDENCE_DIR` (default `data/fdis/derived`; from a worktree, the main
      checkout's), refused unless its three md5s are `CH_rear_summary.csv`'s `evidence_md5`; the population cut as
      `0320` cuts it; the closure: published rules through `knw_rule_in()` with `knw_walk_index(walks)`, `src = "pick"`,
      `cols = c(grad = "segment_gradient", width = "cw_deploy", mad = "mad_pick")` and `edge_stream`, set rows through
      the set closure
- [ ] Set rows: `fptwg` (all cw, 0.05), `psf_fraser` (its 29 MAD groups, 0.05; wet and fwapg), `cwf` (its methods,
      0.05; wet and fwapg), and `allmad` (MAD in all 45, 0.05; wet and fwapg) for the per-group method comparison
- [ ] Hard checks, printed and stopping on failure: `newgraph`'s in/out identical to `default`'s on every visit;
      `fptwg` differs from `default` only where 0.05 < gradient ≤ 0.0549; `psf` on fwapg identical to `allmad` on
      fwapg; each set's visits in and detections in logged (the review measured `default` 2,639/189, `fptwg`
      2,498/182, `cwf` wet 1,325/127, fwapg 1,242/103, `psf` wet 682/91, fwapg 599/67)
- [ ] The control call and its guard (Decided at the gate), then the joint call, then seeds 55 to 58 with
      `extra = FALSE`; counts logged: visits with MAD over 100 on each source (none in the population), visits with no
      fwapg MAD (1,539; 74 in `psf_fraser`'s MAD groups), first-order visits with no width (1,082)
- [ ] Readings: (1) every set's `dev_heldout`, `ddev_best`, `se_diff`, `in_region`, `boot_region_share` and region on
      seeds 55 to 58, beside the pick, `default` and the nested selection, with per-fold sums beside
      `CH_rear_honest.csv`; (2) `psf_fraser` on its own 29 groups, with a paired SE against the pick; (3) per group,
      all-cw (`fptwg`) against all-MAD (`allmad`, wet; fwapg in the 29) beside the method `cwf` gives the group;
      (4) where they agree and differ: a visit-level cross-tab of each set against the pick and against `default`
      (both in, set only, rule only, neither, with detections), overall and by group
- [ ] Write `ch_rear_scores.csv`, `ch_rear_by_group.csv`, `ch_rear_agree.csv` and `ch_rear_run.csv` (bcfishpass sha,
      knowledge commit, `tune_run` 20261103_0838, evidence md5s and relative label, population counts, settings) to
      `data/tune/bcfishpass_sets/`, and the log to `scripts/logs/habitat/<date>_bcfishpass_sets_score.txt`

## Phase 5: Report

- [ ] `research/bcfishpass_parameter_sets.md` completed under its pre-registered readings: what the sets are and what
      each assumes, what was asked, how it was judged (a held-out score on groups the fit did not see; the region; why
      the nested selection is the fair comparator), the table of each set beside the tuned pick, `default` and the
      nested selection, where they agree and differ, channel width against MAD by group, spawning unscored and why,
      the caveats (no connectivity stage, `cw_deploy` widths, the inert first-order exception, link's segment
      gradient, the MAD source, constant-group scoring), then the specification; every number from the tables, with
      the run it came from
- [ ] `research/README.md` row; `CLAUDE.md` layout line for `data/tune/bcfishpass_sets/` (and that no publisher reads
      it); `scripts/README.md` if the data-raw scripts are listed there
- [ ] #276's body links the research file and states the result in two sentences
- [ ] File the spawning follow-up issue (decision (b)): score the CH spawning sets, link's `default` and a tuned
      spawning rule against bcfishpass's `user_habitat_classification.csv` (and NuSEDS or the Province's spawning
      observations if they serve), its first step defining a test for a presence-mostly response; linked from #276's
      body and the research file

## Owed at the end (reported, done after merge)

- [ ] #301's member row for #276 and #139's body each get one line naming the result and the research file

## Validation

- [ ] Tests pass (`devtools::test()`, `NOT_CRAN=true`)
- [ ] `lintr::lint_package()` adds no lint (compared per file, linter and line against `origin/main`)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: `group_dev` and the set closure by their tests; the scoring by the control call's guard,
which gives the published run back before anything is written; the rendering of each set by the hard checks (the
`newgraph` identity, the `fptwg` difference, the fwapg `psf` identity, the logged counts); the report's numbers by
reading them back from the written tables.

## Not here

- Changing link's `default` or any tuned rule: this is a comparison for the review (#301) and the baseline review
  (#139).
- The chinook article: the comparison stays in `research/` unless a later issue moves it into the article.
- Scoring bcfishpass's full model (its connectivity and rearing-on-spawning steps) on link's network.
