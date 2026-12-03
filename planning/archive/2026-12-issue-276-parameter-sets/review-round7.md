# Code-check round 7 (closing enumeration), #276

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms`, all fourteen: "A guard that fails toward pass", "A fixture
  that cannot reach the failure mode", "A proxy is not the property", "Verification that reads its own output", "A
  guard's scope, escape hatches, and remedies", "A fix lands in one of two callers that share a harness", "Restore the
  bug and prove the guard fires", "A shared working tree, and what generators leave in it", "A wrapper's exit is not
  the work", "Zero-length, empty, and unset are three different things", "The probe is broken before the world is",
  "Written data outlives the fix", "Serialization loses meaning silently", "One fact derived twice". I skipped their
  evidence tables and the 15 "Rules that stand alone" and Security/Spreadsheet sections, because nothing in the diff
  touches them.
- `code-check-r.md`: 5 headings read ("`stats::aggregate()` has three separate silent behaviours", "`system2(stdout =
  TRUE)` warns on a non-zero exit", "`$` on a list partial-matches", "`tolerance` in testthat is RELATIVE", "CSV
  whitespace"). The rest are not read because nothing in the diff uses them.
- `code-check-shell.md`, `code-check-spatial.md`: no heading read in full. The diff has no shell scripts and no spatial
  code; I checked their index lines only.
- Index, diff and changed files read from file.

## Method

I rebuilt each set from its population in the current tree (HEAD `7cbcbc44`) and checked each member against the
sources: the tracked tables in `data/tune/parameter_sets/`, the run log, the code, the published `data/tune/CH_rear_*`
tables, and bcfishpass at the pin. For bcfishpass, the SQL, `LICENSE` and the known-habitat CSV have git blob shas equal
to the pin's, and the `parameters/` listing and `example_ccira`'s files were fetched at the pin. Numbers were
recomputed from unrounded table values. Two things were recomputed in a detached worktree of HEAD, now removed: the
population cut, and the two line-keyed waterbody visits read by every set row through `.set_rule_in()`. The scoring
script was not run.

## Findings

- **[severity: fragile]** `research/parameter_sets.md:242-243`: the round-6 rewording "and the sets put them in
  where bcfishpass would not" is false for four of the seven set rows. The two visits on an Atlas line inside another
  waterbody are in BABL. Both read `cw_deploy` 1.86, `mad_pick` 0.045 and no `mad_m3s`.
  - `set_fptwg`, `set_cwf_wet` and `set_cwf_fwapg` put both in. BABL is a channel-width group in `example_cwf`.
  - `set_psf_fraser_wet`, `set_psf_fraser_fwapg`, `set_allmad_wet` and `set_allmad_fwapg` leave both out (MAD under
    0.28, or none).

  Round 6 changed "the sets read them as bcfishpass would not", which held for every row, into a claim that every set
  includes them. No tracked table records which set rows include them, so the sentence has no source on the page.
  Fix: return to the round-6 wording, or name the rows ("`example_fptwg` and `example_cwf` put both in, where
  bcfishpass would not; the MAD rows leave them out").
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a compression that gained a quantifier is
    unsupported until checked against each source)
- **[severity: fragile]** `research/parameter_sets.md:57-58`: "Each gives per-species thresholds and, per watershed
  group, whether habitat is drawn on channel width (`cw`) or mean annual discharge (`mad`)" is false for
  `example_ccira`. At the pin its thresholds file has one CH row with every value blank. Its method file lists groups
  with an empty `model`, so `ch_sets.csv` records `groups_listed` 0 and `ch_thresholds` FALSE. Its README says "access
  model only: no values for habitat method, empty thresholds table". The table two lines down says so (`none | none`),
  but the sentence quantifies over all six folders. Fix: "Each holds a thresholds file and a method file; five
  fill them for chinook", or similar.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a universal quantifier walked per member)
- **[severity: fragile]** `research/parameter_sets.md:51-53`: "bcfishpass then keeps rearing only on or near
  spawning streams" says more than the SQL does. The "REARING DOWNSTREAM OF SPAWNING" block (SQL lines 117-207) keeps
  any rearing cluster whose most downstream segment has modelled spawning anywhere upstream, with no distance limit.
  Only the upstream block caps the distance at 10 km. So a cluster far downstream of any spawning is kept, which is not
  "near". The caveat at lines 229-231 states the rule correctly ("downstream of it, or upstream within 10 km with no 5 %
  slope between"). Rounds 5 and 6 marked this sentence as holding. Fix: "only on spawning streams or in rearing
  connected to them".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression read against its source)

## A. Prose sentences stating a number, quantifier or comparison (77 members: 74 holds, 3 wrong)

| # | where | claim | verdict |
|---|---|---|---|
| 1 | research:3-4 | readings and verdict rule committed at `6464baa6` before any score | holds (`6464baa6` precedes `29093407`, the first scores; verdict block equals `6464baa6`'s but for a trailing blank) |
| 2 | research:4-5 | issues #276, #301, #139, #323 | holds (all open, titles on topic) |
| 3 | research:5-9 | pins, tables, log, run, three md5s | holds (run.csv, summary) |
| 4 | research:11-12 | every scored set trails; spawning is #323 | holds |
| 5 | research:16-17 | about as well as `default`, well short of tuned | holds |
| 6 | research:17-18 | 4,858 visits, 45 groups | holds (log) |
| 7 | research:18-19 | 210 to 262 behind; 2.4 to 2.9 SE | holds (210.457-262.476; ratios 2.443-2.923) |
| 8 | research:19-20 | outside region on main and all four seeds; none of 200 resamples | holds |
| 9 | research:22-23 | five sets with thresholds; four rules score; fifth lists one | holds |
| 10 | research:23-26 | all: ≤ 5 % (5.49 % newgraph), ≥ 1.5 m or > 0.28 | holds (ch_sets) |
| 11 | research:26 | differ in which groups use width/MAD; newgraph = `default` | holds |
| 12 | research:28-30 | 6,149 rules; control gave the run back exactly | holds (max diff 0) |
| 13 | research:31 | every set row trails | holds |
| 14 | research:31-32 | most within one SE of `default`; `example_cwf` and all-MAD wet ahead by just over one | holds (5 of 7 within; 27.78/27.01, 27.82/27.55) |
| 15 | research:32-33 | every MAD-reading set worse on fwapg | holds (cwf, psf, allmad) |
| 16 | research:34-35 | MAD better by 29.1 vs 25.1; fwapg 29 groups neither | holds |
| 17 | research:37-49 | summary table, 11 rows | holds (each at one decimal) |
| 18 | research:51-53 | "only on or near spawning streams" | **wrong** (finding 3) |
| 19 | research:57 | six example sets | holds (pin listing) |
| 20 | research:57-58 | "Each gives per-species thresholds and ... method" | **wrong** (finding 2) |
| 21 | research:59 | `parameters/` last changed `1fae4eae67`, 2026-07-07 | holds (commits API at the pin) |
| 22 | research:59-61 | five rules, four score | holds (R1-R5; rear_scored) |
| 23 | research:63-70 | sets table, six rows | holds (rear45_* and gradients) |
| 24 | research:72-73 | five share 1.5 m / 0.28 / 100 | holds |
| 25 | research:73 | newgraph's rule is `default` | holds (R3 = R3; check) |
| 26 | research:73-74 | no README names a source; cwf "where available" | holds (readme_discharge) |
| 27 | research:74-75 | SQL reads `fwa_stream_networks_discharge` | holds (lines 42, 80, 133, 223) |
| 28 | research:75-77 | fwapg none in 16; exactly cwf width and psf unlisted groups | holds (by_group: fwapg_mad == psf_listed == cwf mad) |
| 29 | research:83-84 | 4,858 visits, 45 groups, 234 chinook | holds |
| 30 | research:84-89 | reading terms; MAD twice; all-MAD 5 % in 45 | holds (code) |
| 31 | research:91-94 | passed over while a published rule is in region; seed 54; 55-58; control stop | holds (`.tune_pick` orders NA last) |
| 32 | research:96-133 | verdict rule | holds (as committed; code's `verdict()` implements it) |
| 33 | research:112 | published nested 1322.677 | holds (CH_rear_honest.csv) |
| 34 | research:137-139 | control: six decimals, pick, rec, region 102, folds, nested, four seeds, 0.095, 0.665 | holds (0.665 is the published share; the control's region share is unguarded but equal, since no set enters any resample's region) |
| 35 | research:139-141 | three rendering checks held | holds (log) |
| 36 | research:145-146 | all rows outside region main and 55-58, no resample; pick in region on four | holds |
| 37 | research:148-158 | set table, 9 rows | holds |
| 38 | research:160-162 | only cwf and all-MAD wet ahead > 1 SE; `default_tuned` 39.0 (29.0) | holds |
| 39 | research:166-168 | 1222.2, 1322.7, sets 1432.6-1484.6 above | holds |
| 40 | research:168 | behind nested on four of five folds | holds |
| 41 | research:168-170 | fold 4 sets 279.8-286.6, `default` 276.2, null 283.4 < 297.0 | holds |
| 42 | research:172-178 | fold table, 5 rows | holds (ranges recomputed) |
| 43 | research:182 | 29 of 45; 16 with 1,465 visits, 54 chinook | holds |
| 44 | research:183-184 | within 3 in each of 16; 391.1 / 393.8 vs 397.0 | holds (max 2.75, 2.24; sums 391.143, 393.834, 396.990) |
| 45 | research:184-186 | 1050.0, 1090.8, 820.4, 229.5, 78.4, 1081.1, 1112.3 | holds |
| 46 | research:193-196 | cw/MAD table | holds |
| 47 | research:198-200 | +28.3 (17/12), +0.8 (9/7); < 12; 22.7 | holds (28.283, 0.783; 11.93; 22.67) |
| 48 | research:204-205 | agree counts over 45 and by group | holds |
| 49 | research:207-210 | two-row example table | holds (cells sum to 4,858 / 234) |
| 50 | research:212-214 | sets put in many low-catch visits, leave out high-catch; 1.5 %, 8.4 %, 12.9 % | holds (all 7 rows: set-only 1.5-3.3 %, pick-only 8.4-15.5 %, overall 4.8 %) |
| 51 | research:218-219 | no spawner evidence; `no_response` | holds (CH_spawn_summary) |
| 52 | research:219-221 | link `193cb8aa` is the evidence's | holds (ledger run_link_sha) |
| 53 | research:221-223 | spawn: presence, 3/4/4.49 %, width > 4 or river, MAD > 0.46 or order ≥ 8 | holds (SQL; ch_sets) |
| 54 | research:223-225 | 1,893 reaches, 125 groups, 22 not spawning | holds (uhc.csv at the pin) |
| 55 | research:229-231 | caveat: rearing on spawning, downstream, upstream ≤ 10 km no 5 % | holds (SQL blocks 2-4) |
| 56 | research:232-234 | 2,318 of 4,858 (48 %) field widths | holds (47.7 %) |
| 57 | research:235-239 | 1,082 first-order, none with `cw_deploy`; 256 field; no parent order | holds (counts; visits_link has no parent order) |
| 58 | research:240 | link's segment gradient | holds |
| 59 | research:241-242 | bcfishpass only river polygon or no waterbody | holds (SQL 4 blocks) |
| 60 | research:242 | 2 visits on a line in another waterbody, none with chinook | holds (both U = 0; both among the 14 segment-keyed visits) |
| 61 | research:242-243 | "the sets put them in where bcfishpass would not" | **wrong** (finding 1) |
| 62 | research:244-246 | 1,539; 1,465 in the 16 (exactly); 74; wet at every visit; none > 100 | holds |
| 63 | research:247-249 | 391.1 / 393.8 / 397.0 | holds |
| 64 | research:250-251 | one run, a promotion stales it | holds |
| 65 | research:255-259 | read script spec | holds (code) |
| 66 | research:260 | `.set_rule_in()` tested | holds |
| 67 | research:261-267 | score script spec; run.csv records | holds (code; columns) |
| 68 | NEWS bullet 1 | five rules, four; control exactly; rule before scores; 210-262; every seed; about `default`; fwapg worse; unread | holds |
| 69 | NEWS bullet 2 | `group_dev` columns sum to `dev_heldout`; old cache reads back | holds (tests) |
| 70 | research/README row | five rules, four; 210-262; every seed and resample; fwapg worse; MAD better / neither | holds |
| 71 | CLAUDE.md lines | `0325`, `0330`, `knw_thresholds_table()` never read it; run table names the run | holds (non-recursive `list.files`) |
| 72 | scripts/README entry | order, control, verdict first, no database, EVIDENCE_DIR | holds |
| 73 | inst/NOTICE.md lines | copies; Apache 2.0 software, ODbL database, parameter files not named | holds (LICENSE at the pin) |
| 74 | read.R header (5-25) | one commit; last change; unlisted draws nothing; rule identity; discharge; spawn floors strict plus two; link at run_link_sha; no database | holds |
| 75 | read.R:81-83 | predicates rendered, counted per block | holds (0 count mismatches, re-run on the pinned SQL) |
| 76 | score.R header (5-39) | rule first; same population/settings (54, 5, fe, 2.5, 200, 200, 55-58); control tolerances; passed over; MAD twice; unpublished | holds (`knw_tune_run` formals; code) |
| 77 | set_rule_in.R header (1-15) | predicate terms; unlisted nothing; NULL fails, no NA; first-order needs width; segment only; population leaves out river/wetland/lake, keeps smaller | holds |

## B. Predicate terms rendered or written out, against `needs` and the SQL (20 members: 20 holds or accepted)

| # | term (SQL) | needs / found | rendered where | verdict |
|---|---|---|---|---|
| 1 | `s.gradient <= t.rear_gradient_max` | 3 / 3 | `.set_rule_in` | holds |
| 2 | `cw.channel_width <= t.rear_channel_width_max` | 3 / 3 | `.set_rule_in` | holds |
| 3 | `cw.channel_width >= t.rear_channel_width_min OR` | 3 / 3 | `.set_rule_in` | holds |
| 4 | `s.stream_order_parent >= 5 AND s.stream_order = 1` | 3 / 3 | `.set_rule_in` with order cols only | holds (not passed when scoring; caveat) |
| 5 | `mad.mad_m3s > t.rear_mad_min AND` | 3 / 3 | `.set_rule_in` | holds |
| 6 | `mad.mad_m3s <= t.rear_mad_max` | 3 / 3 | `.set_rule_in` | holds |
| 7 | `wsg.model = 'cw'` / `'mad'` | 4 / 4 each | `.set_rule_in`; spawn text | holds |
| 8 | `inner join ... parameters_habitat_method wsg` | 4 / 4 | unlisted draws nothing | holds |
| 9 | `t.species_code = 'CH'` | 4 / 4 | `read_thr()` | holds |
| 10 | `s.edge_type IN (1000,1100,2000,2300)` | 4 / 4 | `.set_rule_in` (unconditional); spawn text | holds (population has no river-polygon visits) |
| 11 | `wb.waterbody_type = 'R'` / `IS NULL` | 4 / 4 each | spawn text "streams and rivers only"; rearing not rendered | accepted (caveat) |
| 12 | `av.barriers_ch_cm_co_pk_sk_dnstr = array[]` | 4 / 4 | spawn text "accessible"; rearing: the population's access gate | holds (no prose says rearing renders it; block 1 has no access term) |
| 13 | `h.spawning IS TRUE or hk.spawning_ch = 1` (rearing block 1) | not counted | not rendered | accepted (documented) |
| 14 | connectivity CTEs (blocks 3, 4) | not counted | not rendered | accepted (documented) |
| 15 | `s.gradient <= t.spawn_gradient_max` | 2 / 2 | spawn text | holds |
| 16 | `cw.channel_width > t.spawn_channel_width_min OR r.waterbody_key IS NOT NULL` | 1 / 1 | spawn text | holds |
| 17 | `cw.channel_width <= t.spawn_channel_width_max` | 1 / 1 | spawn text (cw branch only) | holds |
| 18 | `mad.mad_m3s > t.spawn_mad_min OR` + `s.stream_order >= 8` | 1 / 1 each | spawn text | holds |
| 19 | `p.ch is true` | 1 / 1 | spawn text "in a group wsg_species_presence marks" | holds |
| 20 | `spawn_mad_max`, `rear_lake_ha_min` (in the CSVs, not in the SQL) | none | listed as columns, never claimed applied | holds |

## C. Inputs the two scripts read, and their guards (15 members: 15 holds or accepted)

| # | input | guard | verdict |
|---|---|---|---|
| 1 | bcfishpass thresholds and method CSVs | pinned sha; HTTP 200 | accepted (pinned) |
| 2 | READMEs | pinned; 404 allowed | accepted |
| 3 | the CH SQL | pinned; `needs` counts | holds |
| 4 | hardcoded six folders | pinned; six at the pin | accepted |
| 5 | `CH_rear_groups.csv` (read script) | 45 rows | holds |
| 6 | `CH_rear_summary.csv` → ledger → `run_link_sha` | unique sha | holds |
| 7 | link `configs/default` via `git show <sha>` | exit status and non-empty | holds |
| 8 | research verdict rule | clean tree; block equals first commit | holds |
| 9 | score script, `R/`, DESCRIPTION | clean tree | holds (accepted gaps) |
| 10 | `ch_sets.csv`, `ch_set_methods.csv` | clean tree; one bcfishpass sha; allmad = psf thresholds | holds |
| 11 | `CH_rear_{summary,tune,groups,honest}.csv` | clean tree; population vs groups; control guard; nested 1e-3 | holds |
| 12 | evidence `visits_link`, `visits_species`, `walks` | md5s = summary's `evidence_md5` | holds |
| 13 | `knw_tune_run()` formals (`edge_stream`, `area_range`) | `R/` clean | holds |
| 14 | `EVIDENCE_DIR` | md5 guard | holds |
| 15 | `WORKERS` | none needed (does not move results; control diff 0) | holds |

## D. Pairs of places that decide one thing (15 members: 15 holds)

| # | pair | verdict |
|---|---|---|
| 1 | SE: scorer's `.tune_region` vs `pair()` vs cw/MAD, and the verdict-rule text | holds (√n × SD in all) |
| 2 | verdict: `verdict()` vs the committed rule | holds |
| 3 | "best": main `ddev_best == 0` vs `seed_best()` | holds |
| 4 | fwapg-present groups vs psf listing vs cwf width groups | holds (equal at this run; the script notes, does not stop, if they part) |
| 5 | psf unlisted by `names()` vs `psf_mad` | holds (psf lists only mad) |
| 6 | `edge_stream` in `.set_rule_in` vs `knw_rule_in` | holds (same formals) |
| 7 | `rear_scored` (≥ 29) vs the prose "enough" | holds |
| 8 | newgraph vs `default`: rule id vs in-visit check | holds |
| 9 | spawn predicate: read script vs SQL vs research:220-223 | holds |
| 10 | waterbody: `.set_rule_in` header vs `.tune_base` flags vs research caveat | holds |
| 11 | control guard tolerance vs prose "exactly" / "six decimals" | holds (diff 0) |
| 12 | first order: no order passed vs `no_first_order_width` vs prose | holds |
| 13 | `needs` counts vs SQL | holds (re-counted) |
| 14 | waterbody visits' detections: run.csv (segment-keyed) vs prose (line-keyed) | holds (the 2 lie in the 14) |
| 15 | "passed over": `departures = NA` vs `.tune_pick` order vs prose | holds |
