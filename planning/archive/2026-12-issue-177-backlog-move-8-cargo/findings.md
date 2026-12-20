# Findings — Backlog move 8: Rides the next retune and promotion (#177)

## Issue context

**If we do it:** the next promotion carries the register row #112 owed, a measured verdict on the near-a-river exception for every species, and a tested path for rainbow trout's return. **If we never do:** the register misstates the comparison's default, the coho and rainbow tie-break stays unstated, and the first `not_modelled` key to return is also its path's first run.

Open: the owner's word for the next full retune came at the gate of the 2026-12-04 backlog pass (#354, answered 2026-12-05), and the move runs after moves 13 and 27. It waits on moves 12, 13, 19, 27, 38 and 43 (`planning/backlog.md`; move 38, #394, added by the 2026-12-06 pass, #392; move 43, #405, added by the 2026-12-07 pass, #404, because #403's rule for fish seen and not caught changes `data/fiss_evidence.csv`, which the evidence rebuild reads); move 32 merged in PR #389 (2026-12-06). Batch 46's #348 waits on a link bundle that reads wet's discharge with the main-stem fill on the minimal network (#348's comment of 2026-12-11, taken in by the 2026-12-12 pass, #408), #349 on link's re-model of its full build, and the promotion waits on Al's word after the candidates. #115 (the register's `structures` row) moved to move 12 (#231) on 2026-11-18, which rebuilds the method bundle without a promotion. The promotion of 2026-11-13 (PR #215, #120's minimal-network run) carried none of this batch, so it rides the one after. The walk changes in the speed and provenance tracks (#85, #162) regrade every key too, so the gate decides whether they ride the same retune.

### Batch 13. Promotion cargo
- **Why here:** each changes the tracked tables or the method bundle, which only a promotion may.
- **Touches:** `inst/method/settings.csv`, `scripts/0325-publish.R` / `knw_thresholds_table()` (an `exception_evidence` column), `scripts/0330-compare.R`, `scripts/0322-tune-grad-extend.R`, `data-raw/vignette_chinook.R` (#72's readers), the generated pages' blocks (`research/tuning/blocks/*.yml`; the hand-written `research/*_tuned.md` that remain until #413's members land), `tests/testthat/test-tune_promote.R`.
- **Decided at the gate:** #63's tie-break (keep the exception as a departure, or recommend it where the curve test supports it); #148's second half waits on link un-pausing rainbow trout.

| issue | title |
|---|---|
| #63 | Distance to a river: measure its evidence per species and decide the tie-break on it |
| #148 | Bring rainbow trout rearing back when link models it |
| #72 | Grade tables should record how they were made (reopened 2026-11-09: `0330`, `0325`, `0322` and `data-raw/vignette_chinook.R` still gate on the `ref_population` literal) |

### Batch 23. Tuning-code fixes (added 2026-11-18)
- **Why here:** the curve change regrades every key, which only a promotion publishes; none of the three moves a published pick.
- **Touches:** `R/tune_curve.R`, `R/tune_score.R`, `vignettes/tuning-method.Rmd`, `inst/method/pipeline.csv`.
- **Decide at the gate:** nest `honest` (about five times the scoring cost, measured on one key first) or rename and redescribe it.

| issue | title |
|---|---|
| #203 | Tuning: the curve takes the reference for an unseen level, a guard on the prior's fallback, and a nested check that is nested |

### Batch 46. Retunes on wet's discharge and link's full network (added 2026-12-04)

**Why here:** each is a full regrade and a promotion, which batches 13 and 23 ride: one regrade and one promotion carry all three. #348 retunes the keys whose rule reads discharge on a link run on wet's discharge, on the minimal network; #349 tunes every key on link's full build once link has re-modelled it. Both were filed at the owner's ask at the plan gate of link's move that reads this repo's thresholds (2026-12-04). The owner's ask to file them was also the word for this retune (#354's gate, 2026-12-05). Move 32 merged in PR #389 (2026-12-06, knowledge 0.11.0): `knw_fiss_visits()` now reads the workbook effort fixed by #346, and the published evidence predates it, so the evidence rebuild on the fixed effort read rides this batch's retune; no earlier build carries it. It waits on move 13. Open work elsewhere on its subject: link's own retune of the GR, RB and KO MAD minima on wet's discharge and its province-wide parent-gradient build; and wet's open work: an issue asking for mean annual discharge on link's minimal network, so that thresholds are tuned on the discharge link classifies on (it takes this repo's tuning to read fwapg's discharge, which the evidence build does not), and its republish of its balance, in flight, which changes the segment flows the evidence build reads.

- [ ] The evidence build (`0310`) for this retune reads the fixed workbook effort (#346, merged in PR #389), so the workbook tables move with it.
- [ ] It also waits on and carries move 38's (#394) workbook area fix (#386): `0310` reads `knw_fiss_visits()` on `data/fiss_evidence.csv`, so a site's area over its passes changes the evidence recipe.
- [ ] It also waits on and carries move 43's (#405) rule for fish seen and not caught (#403): it changes `data/fiss_evidence.csv`, which the evidence rebuild reads.
- [ ] If move 44 (#398, figures on the generated research pages) merges first, the promotion redraws those figures with the pages: they read the curve tables it rescores, and their figure-age test fails until redrawn.

**Touches:** `R/link_flow.R`, `tests/testthat/test-link_flow.R`, `scripts/0320-tune-run.R`, `data/archive_index.csv`, `data/thresholds.csv`, `data/thresholds_groups.csv`, `data/tune/`, `data/compare/`, `inst/vignette-data/`, `inst/method/settings.csv`.

**Gate:** which method table #348's retune reads, `default`'s or `default_tuned`'s (added by the 2026-12-12 pass, #408); one candidate run or two, and whether #349's run also reads wet's discharge; whether the published table moves to the full network; whether #219's `knowledge/fdis/v3` upload waits for this batch's evidence rebuild, one of #219's two routes, or goes up first from the published build (every published threshold row names `knowledge/fdis/v3` as its evidence).

| issue | title |
|---|---|
| #348 | Retune the published flow thresholds on wet's discharge, on the minimal network |
| #349 | Tune the published rules on link's full network |

### Batch 50. The comparison on current fresh (added 2026-12-05)

- **Why here:** `knw_compare_rules()` passes no `near_river_lfid` to `fresh::frs_habitat_predicates()`, which fresh 0.54.0 and later require with a near-river table, so `0330` stops for chinook before it compares anything. The move's candidate comparison is the first run that needs it; a unit test checks the fix.
- **Touches:** `R/compare_rules.R`, `tests/testthat/test-compare_rules.R`, `DESCRIPTION` (the `fresh` floor).
- **Decided at the gate:** pass `near_river_lfid` as `frs_habitat_classify()` does; move the predicate compile (a closure today) into a helper in `R/compare_rules.R`, and a test compiles it for a near-river parameter list it builds itself, so it runs without link's configs or the database. fresh's open backlog move on its connectivity step and parameter reads edits `R/frs_habitat_predicates.R`, so the fix is read against fresh as it stands when the move runs. Placed here at the owner's word (#368's gate, 2026-12-06).

| issue | title |
|---|---|
| #355 | knw_compare_rules() stops on fresh 0.54.0 or later: it passes no near_river_lfid |

---

Backlog: `planning/backlog.md`, move 8. Plan it with `/planning-init <this issue>`: one phase per batch, one PR. If the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue, its body naming this move as where it was split from, and leaves it out of `planning/backlog.md`: the next `/backlog-sweep` reads an issue the file does not name as unplaced, and folds it into a move other than the one it was split from (a sweep run before that move merges would otherwise put it back in, and the merge would tick it undone). Split rather than take it all in one PR.







## Read at the plan, 2026-12-19 (against `origin/main` ea29d632)

### What the retunes wait on (read from the peer repositories' issues and releases)

- link's minimal-network bundle on wet's filled discharge merged on 2026-12-15: `default_minimal_mad`, a child of
  `default_minimal` with `default_mad`'s method table (every group on `mad`), `discharge_source: wet`,
  `discharge_fill: true`, schema `fresh_default_minimal_mad`, tokens `cut-min-2 acc-v10 grad-seg q-wet-fill`. The owner
  chose the method table at that move's plan gate (2026-12-14). Its provincial run is listed as owed, on the operator's
  word, alongside link's other province-wide runs.
- link's backlog move for province-wide builds at the new tokens is open and marked waiting; its body says a run of
  2026-12-16 stopped 13 groups at a statement bound and that the `default` runs cannot finish before a further move
  lands.
- wet's blended balance build closed on 2026-12-16 with the build live (uploaded 2026-12-15).
- link's `default` modelled-species table at v0.112.3 reads RB and KO as modelled.
- An open link issue says `default_tuned`'s description calls the published values tuned on fwapg's discharge, where
  the evidence reads wet's table. It supports #348's reading (`q-fwapg` is the token of link's own build).
- Releases: link v0.112.3, fresh v0.61.2, wet v0.13.5. Installed here: link 0.78.1, fresh 0.57.1, wet 0.13.1.

### Code anchors

- `R/compare_rules.R:162-168`: `pred_of` calls `fresh::frs_habitat_predicates(..., near_river_table = )` with no
  `near_river_lfid`. Installed fresh stops on that. `fresh::frs_habitat_classify()` passes `tgt$lfid`, read from the
  tables; `fresh::frs_near_river()` decides the key from the tables it is given. The scratch `streams` copy carries
  `linear_feature_id` (`:304`, `:617`). `R/known_spawning.R:112` already passes `near_river_lfid = TRUE`.
- The `ref_population` literal: `scripts/0330-compare.R:307`, `scripts/0325-publish.R:113`,
  `scripts/0322-tune-grad-extend.R:266` (gate) and `:284` (write), `data-raw/vignette_chinook.R:104`,
  `scripts/0320-tune-run.R:723` (write). `0320:653-715` already takes `ref_edge` from the curve and compares it.
  `R/grade_record.R:3` lists the record's columns, `ref_population` among them; `R/tuning_report.R:767` prints it.
- `R/tune_curve.R:135-141`: an unseen held-out level takes the training mode.
- `R/tune_score.R:184-191`: `out$honest` picks fold k's rule from `sw$Sw` rows of the other folds, which came from
  fits trained on folds that include k. `:273`: the dense refit when `.tune_glm_fe()` reports `fallback` (`:391-399`).
  The full run already rescores every pattern on four more fold seeds (`seeds_more`, `:192`), so the cost of nesting
  against today's full scoring is to be measured, not taken from #203's estimate.
- `research/bayesian_alignment.md:302-307`, `:320` state the three behaviours; `data-raw/bayesian_alignment_check.R:66-73`
  holds each row to a line of code, so the code change and the rows move together.
- `honest` is a stored name in many places: `data/tune/<key>_honest.csv`, the summary's `honest_dev_*` columns,
  `inst/method/checks.csv` (the `nested` check), `inst/method/pipeline.csv` step 8, three articles and bull trout
  spawning's page block. Nesting keeps every name; rewording touches the registers and so stales `method.rds`.
- `scripts/0325-publish.R:9-10`: "A change of columns or meaning is a new version"; `:24`: `knw_publish()` refuses a
  version whose tables, schemas or contents differ.
- `tests/testthat/test-tune_promote.R:285` covers a key leaving a fit (`too_few_groups`); `:382` writes a
  `not_modelled` summary for KO inside another test. No test returns a key from `not_modelled`.

### The exception probe

Produced by an ad hoc read of `data/tune/<key>_tune.csv` (columns `exc_q`, `dev_heldout`, `se_diff`, `in_region`,
`recommended`) and each `<key>_summary.csv`, 2026-12-19; the table is in `task_plan.md`. Phase 2's
`data-raw/exception_evidence_check.R` is its committed form and must reproduce it.

## Errors Encountered

| Error | Resolution |
|-------|------------|

## The Plan review, 2026-12-19

`planning/active/review-plan.md` holds each finding with its verdict. What it added to the facts above:

- The last comparison ran on fresh 0.53.0 (`scripts/logs/habitat/20261103_compare-20261103_0838.txt`), so the read of
  fresh for #355 starts there, not at the installed 0.57.1.
- `scripts/0322-tune-grad-extend.R` is #67's record and is not rerun; its grade files carry no `ref_edge`.
- `scripts/0325-publish.R` loads no curve; under `ONLY=thresholds` its heads are the records themselves.
- `knw_thresholds_table()` writes one column list for every run, so a new column cannot wait for a promotion.
- A full run fits each rule pattern 25 times today (five fold seeds by five folds); nesting adds 20, about 1.8 times.
- `DEV=1 0320` scores the main seed with no bootstrap, nested check or extra seeds.
- The score cache is validated on `spec` alone (`R/tune_run.R:233-258`).
- `data-raw/bayesian_alignment_check.R` holds every row of the choices table to its file and line.

## Phase 1, 2026-12-20: fresh 0.53.0 to 0.61.2 against `R/compare_rules.R`

Read with `git diff v0.53.0 v0.61.2` in fresh's checkout, call by call:

- `frs_habitat_predicates()`: 0.54.0 requires `near_river_lfid` with `near_river_table` (no default; `FALSE` is
  0.53.0's key). The one change needed; the helper passes `TRUE`, and fresh 0.61.2 then matches
  `n.linear_feature_id = s.linear_feature_id` beside `(id_segment, watershed_group_code)`. Since 0.61.0 an L rule's
  `lake_rear` reads reservoirs too (fresh#250), which can move `default`'s lake km.
- `frs_near_river()`: gains `wsg_code` (default `NULL`, the per-ground delete); since 0.54.0 the delete is scoped to
  the ground `table` holds and the call's own pairs, in one transaction, and the table carries `linear_feature_id`
  where `table` does. 0.60.0's unique key is `(linear_feature_id, id_segment, measure, threshold, distance_max)`, so
  the worker's one table across a bin's groups cannot collide (a feature lies in one group). 0.56.0 refuses a streams
  table with a NULL group; the scratch copy is one group's rows.
- `frs_habitat_overlay()`: `range_mode` defaults to `"contain"`, the old join; a bridged join adds the parent key only
  where `to` and `bridge` both carry it (the habitat table does not), so the key is the old one.
- `.frs_run_connectivity()` now calls `frs_habitat_connect()` with the same arguments; with no `known` table it sends
  the old SQL (fresh 0.59.0 NEWS). 0.57.0's "no 200 ha floor on waterbody-connected spawning when the rule declares
  none" applies to link's rules as passed, and can move `default`'s km.
- `frs_params()`, `.frs_near_river_specs()`, `frs_edge_types()`: signatures and outputs unchanged for these calls.
  The bundled-default changes (0.59.0's `parameters_fresh.csv`, 0.61.0's rules YAML) do not reach this file, which
  passes link's own files.

## Errors Encountered (Phase 1)

| Error | Resolution |
|-------|------------|
| `test-vignette-data.R:131` fails: `fdis_sites.csv` 2de46c60, pinned 081ef5be | m4's main checkout holds the pre-#231 copy; remove it from the worktree (no step here reads it) |
| `compare_fresh_check.R` first run compared the `ALL` row too | compare the named groups' rows only |

## Phase 3, 2026-12-20: the exception's evidence on the published run (#63)

`data-raw/exception_evidence_check.R` (trial at the branch's code before review; rerun at the final code). The control
holds on all seven keys: the refit with distance reproduces each summary's `dev_curve` to a relative 2e-8 or better,
WCT 8.2e-6 with its one held-out visit at an unseen level (now read at the zero contrast). The grid's gaps reproduce
the plan's table. The curve test (held-out deviance, size alone minus size and distance; positive favours distance):
CH +189.8, ST +31.7, GR +1.1, BT spawn −4.4, WCT −71.4, BT rear −156.7, CO −166.8. CO's step rule favours the
exception (gap 59.3, SE 26.8; none in the region without it) while its curve predicts held-out groups better without
distance: the one disagreement. Decision 2 option (b) would change grayling's published row only (BT rearing's curve
loses with distance), on a gain of 1.1. Round 1 of the branch review (2026-12-20): for the keys whose pick has no
exception (BT rear, GR, WCT) the curve reads distance to a 10 m³/s river (`q_default`), so those gains do not test
the Q20 or Q50 exception the tie-break dropped; the research file says so.

Steelhead's and bull trout spawning's regions each hold one rule without the exception; it ties the recommended rule
on departures (2) and scores worse, so the tie goes to the rule with the exception.

The curve tests use `tests/testthat/test-tune_curve.R`'s own `sim()`, given `b_dist` and a centring `dist_ref`
(defaults leave its draws unchanged), not `helper-tune_sim.R`'s `sim_build()`, whose use does not follow distance.

## Phase 2, 2026-12-20: what the tests met

- `.tune_glm_fe()` drops a column only where the projection leaves it exactly zero: a per-group constant that is not a
  power of two survives as rounding noise, gets a coefficient and never triggers `fallback`. So the fallback for
  `log_area` is all but unreachable on real areas; the test forces it with powers of two. The guard stays, for the
  case it names.
- The nested check's test cannot use the curve-style "rule leads only through fold k" construction (no simulated
  pattern discriminated); it holds instead that fold 1's pick is unchanged when fold 1's responses are shuffled within
  its groups, while the other folds' main scores move, and that each inner scoring sees only the other folds' groups.

## Phase 2, 2026-12-20: the nested check before and after (#203)

`data-raw/tune_score_nested_check.R`, 12 workers, both runs on a machine another session loaded (load 40 to 59 on 16
cores), so the minutes carry that noise; the structural count is 25 fits per rule pattern before and 45 after (1.8x).

| key | minutes before | after | recommended before | after | `default` | no rule |
|---|---|---|---|---|---|---|
| BT rear | 11.7 | 21.7 | 6174.93 | 6178.97 | 6296.59 | 6421.21 |
| BT spawn | 0.6 | 1.1 | 420.15 | 428.83 | 428.49 | 424.58 |
| CH rear | 4.9 | 9.6 | 1322.68 | 1329.22 | 1460.45 | 1509.26 |
| CO rear | 4.1 | 7.9 | 4218.72 | 4203.96 | 4318.62 | 4418.29 |
| GR rear | 1.4 | 2.5 | 915.12 | 918.64 | 897.86 | 906.44 |
| ST rear | 2.4 | 3.9 | 447.82 | 460.40 | 397.50 | 439.25 |
| WCT rear | 1.5 | 2.4 | 1451.98 | 1419.30 | 1428.76 | 1431.25 |
| all keys | 26.5 | 49.2 | | | | |

1.86x the before-minutes, under the plan's 3x: the nesting lands. The fallback guard stayed silent on every seed and
inner fit of the seven keys. The before-run reproduces every published `<key>_honest.csv` total. 19 of the 35 fold
picks changed. Against `default`, the check now points away from the pick for GR, ST and BT spawning (BT spawning
flipped, by 0.34) and toward it for WCT (flipped, by 9.46); BT rear, CH and CO point toward it as before. No published
pick moves; these columns change at the next promotion.

## Phase 4, 2026-12-20: the cargo moves no published pick

`DEV=1 0320` on the published evidence from the `ea29d632` worktree and from the branch
(`scripts/logs/habitat/20261220_dev_cargo_check.txt`). Control: the before-run's `pick_report.csv` reads `same_pick`
for all seven fitted keys. The branch's run picks the same rule for every key. The grade gate does not move: the
curve's held-out deviance is identical for six keys and westslope cutthroat's falls by 0.013 (its one held-out visit at
an unseen level, read at the zero contrast); every `grade_withheld` holds (CO and WCT withheld). The summary's
`exception_gap` columns reproduce `research/exception_evidence.md`'s table. Written into #348's and #349's bodies.

Issue bodies edited 2026-12-20: #72 (what landed, `0322` left), #63 (measured table, tasks 2 to 4 ticked, 1 and 5 to
the retune), #148 (task 1 ticked, task 2 rewritten for link modelling RB and KO again), #177 ("Left unplaced at the
gate"), #348 and #349 (rewritten, with the shared owed list, the gate's decisions, the open questions and the grade
gate's reading). Batch 46's member check (`--skip 348,349`) printed nothing, rc 0.

## Code-check rounds, 2026-12-20

- Round 1: six prose findings (the tie-break's statement, the control's precision, the curve's river size for a pick
  with no exception, the nested check still called not nested, "remeasured at each promotion", the spec list). Fixed
  in 4ef183ce; the grayling +1.1 copies in #63's, #348's and #349's bodies corrected the same day.
- Round 2: four findings, two inside round 1's fixes (the tie-break statement left out `d_floor`; bull trout
  spawning lumped with the keys with no case), plus the methodology article and the research README still calling the
  #203 fixes owed, and "about a hundredth" with no unit. The tie-break statement, found short twice, is cut to
  `.tune_pick()`'s own steps rather than reworded a third time.
- Round 3: six findings (no code defect). Five are the one mechanism the reviewer named, a sentence written from
  belief rather than from the code or the table, or a changed fact edited in only some of its copies: the roxygen and
  0320's header list of the cache spec, CLAUDE.md's readers paragraph, "A third" that became the fourth, and an
  `unseen_reference` row that called the minimal network's run uncounted. The sixth: `data-raw/parameter_sets_score.R`
  and `data-raw/chinook_window_tune.R` hold a rescore to the published nested check, which the new code no longer
  gives back; both now say why when they refuse, and NEWS says they refuse until the next chinook promotion.
- Round 4 (an enumeration of 46 items): three findings, two inside round 3's fixes. The refusal note in the two
  rescoring scripts blamed #203 for any failed check, where only the nested sum can move; it now prints only when that
  is the one difference (checked on three made-up failures). The `cache_dir` roxygen also lacked `evidence`; and
  `scripts/README.md` said every key is held to its `dev_curve`, where a key with an unseen-level visit is reported.
- Round 5: clean, closing on an enumeration of 52 items (round 4's 46, re-verified where da406c74 touched their
  source, and six new members). Verdict written: ended by enumeration, 5 rounds, inside a fix yes, reviewed da406c74.
