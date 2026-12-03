# Code-check round 5 (#276): closing enumeration

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (14 headings, from the extracted `mech.txt`), with
  "A guard that fails toward pass", "A proxy is not the property", "A guard's scope, escape hatches, and remedies"
  and "One fact derived twice" read closely; the other headings by index line. Not read: the rest of the file.
- `code-check-r.md`: by index line, the headings this diff's shapes reach ("Postgres row order...", "`match()`
  treats NA...", "`system2(stdout = TRUE)`...", "`$` on a list partial-matches...", "`ifelse()` with an all-NA
  test...", "`tolerance` in testthat is RELATIVE...", "`identical()` on two reader results...", "Rscript reads a
  script as it runs..."); every other heading not read.
- `code-check-shell.md`, `code-check-spatial.md`: index lines only; none of their tools are in the diff.

Index, diff and changed files read from file.

## How each set was built

- **A** from the branch's diff of each named file: every added sentence that states a number, a quantifier or a
  comparison, one row per sentence or table row. Checked against `data/tune/parameter_sets/*.csv`, the log, the
  code, bcfishpass at `7bafb952` (SQL, LICENSE, `parameters/` listing and READMEs fetched over HTTPS; the scratch SQL
  and `uhc.csv` are byte-identical to the pin), `data/tune/CH_rear_*.csv`, and a population rebuilt from the
  published evidence in a detached worktree (removed).
- **B** from `.set_rule_in()`'s body and the `spawn_sql` string, term by term, each counted in the SQL with case
  and whitespace dropped as the script does.
- **C** from every `read.csv`, `read_csv`, `readLines`, `md5sum`, `Sys.getenv`, `git` and `fetch()` call in the two
  scripts.
- **D** from every place in the two scripts and `R/tune_score.R` that computes best, region, SE, verdict, folds,
  groups, fwapg coverage or set membership.

## Findings

- **[severity: fragile]** `R/set_rule_in.R:42` (and its header, lines 1-10; `research/parameter_sets.md:83-89`) —
  the rendering omits the SQL's `wb.waterbody_type IS NULL` term (4 times at the pin, in every block: "streams and
  rivers only" means `waterbody_type = 'R' OR (waterbody_type IS NULL AND edge_type IN (...))`). `.tune_base()`
  keeps lines in wetlands under 1 ha and manmade waterbodies under 100 ha, so the population holds two visits (BABL,
  their own FWA line carries a waterbody key with none of `wb_river`, `wb_wetland`, `wb_lake`, `wb_any_lake`) that
  bcfishpass's SQL leaves out and `.set_rule_in()` puts in: gradient 0, `cw_deploy` 1.86 m, BABL a `cw` group for
  `example_fptwg` and `example_cwf`, so both are in under `set_fptwg`, `set_cwf_wet` and `set_cwf_fwapg`. Read on
  link's segment's waterbody key instead, 14 visits (7 on edge-1050 segments). None caught chinook, so the scores
  move by little, but the research file says each set is read "as bcfishpass's chinook SQL reads a stream segment"
  and its caveats list every other departure; this one is not listed, and it is not the river-polygon pass the
  brief accepts. State it as a caveat, or render the term (the evidence carries `waterbody_key`).
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: fragile]** `data-raw/parameter_sets_read.R:81-93` — the comment says the predicates this script and
  `.set_rule_in()` render "must still be the SQL's, each as often as at the pin", but three rendered terms are not
  in `needs`: `wsg.model = 'cw'` and `wsg.model = 'mad'` (4 each at the pin), which `.set_rule_in()` renders as
  `m %in% "cw"` / `m %in% "mad"` (lines 41) and `spawn_sql` as "in a cw group" / "in a mad group", and
  `t.species_code = 'CH'` (4), which `read_thr()` renders. A change to which method value selects the width branch
  or the MAD branch leaves every counted term's count as it was, so the check passes on it. The same shape as round
  4's finding (a comment claiming every rendered term), one term class over.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** `research/parameter_sets.md:28` ("as a candidate that could not be picked"), `:91` ("can
  never be picked") and `data-raw/parameter_sets_score.R:19` ("NEVER PICKED") — `.tune_pick()`
  (`R/tune_score.R:462-468`) orders the converged region by `departures`, NA last, so a set row is picked whenever
  the region holds no published rule (a set best by more than one SE over every published rule). The code makes a
  set picked last, not never. No written output depends on it (no set row is in any region on the main seed, seeds
  55 to 58 or any bootstrap resample, and the joint pick is not written); say "picked only when no published rule
  is in the region", or "sorted last by the pick".
  - **Rule:** writing.md "State each claim by the code's definition"
- **[severity: fragile]** `research/parameter_sets.md:263-264` — "`ch_rear_run.csv` records ... the settings and the
  counts quoted above", but two run-population counts quoted above are in no tracked table and no tracked code
  produces them: 2,318 field-measured widths of the 4,858 visits (line 233) and 256 first-order visits with a
  field-measured width (line 239). Both recount true here (`fwa_cw_source` FIELD_MEASURMENT 2,318 of 4,858; 256 of
  the 1,082 first-order, every one FIELD_MEASURMENT), but only review rounds 1 and 4 counted them, so a rerun after
  a promotion leaves them unchecked and the sentence wrong about what the run table holds. Add both to `counts` in
  the score script, or narrow the sentence.
  - **Rule:** none (planning.md, "The header is the provenance, in prose": never a number without its producer)

## A. Prose that states a number, a quantifier or a comparison (102 rows)

| # | where | claim | verdict |
|---|---|---|---|
| 1 | research:3-4 | readings and verdict rule committed at `6464baa6` before any score | holds (`6464baa6` precedes `b942fe64`; the readings section is unchanged since, by diff) |
| 2 | research:6 | bcfishpass at `7bafb952...` | holds (ch_sets `sha`) |
| 3 | research:9 | run `20261103_0838`, md5s `c746c582`, `6a2e28f1`, `2e0f0f41` | holds (run.csv) |
| 4 | research:11 | every scored set trails by the rule set beforehand | holds (7 of 7 `trails`) |
| 5 | research:16-17 | sets predict about as well as `default`, well short of the tuned rule | holds (diff_default −27.8 to +24.2; ddev_best ≥ 210) |
| 6 | research:17-18 | same 4,858 visits in the same 45 groups | holds |
| 7 | research:18-19 | each 210 to 262 behind the best, 2.4 to 2.9 times its SE | holds (210.46 to 262.48; 2.44 to 2.92) |
| 8 | research:19-20 | outside the region on main and all four seeds; in none of 200 resamples | holds |
| 9 | research:22-23 | five sets give CH rearing thresholds; four rules cover enough; the fifth lists one | holds |
| 10 | research:24-25 | all ≤ 5 % (5.49 % newgraph), ≥ 1.5 m or > 0.28 m³/s | holds |
| 11 | research:26 | `example_newgraph`'s rule is `default` | holds (check `newgraph_is_default` TRUE) |
| 12 | research:28-30 | joined the 6,149-rule grid as a candidate that could not be picked | **wrong** (finding 3); 6,149 holds |
| 13 | research:30 | the grid alone gave the published run back exactly | holds (max diff 0 at 6 decimals) |
| 14 | research:31 | every set row on either MAD source trails | holds |
| 15 | research:32 | most within one SE of `default`; cwf and all-MAD on wet ahead by just over one SE | holds (5 of 7 within; 27.78/27.01, 27.82/27.55) |
| 16 | research:33 | every set reading MAD scores worse on fwapg's than wet's | holds (cwf, psf, allmad: 3 of 3) |
| 17 | research:34-35 | wet: MAD better, 29.1 against SE 25.1; fwapg: neither in 29 groups | holds |
| 18-28 | research:39-49 | the 11 table rows (scores, behind, SE, verdicts) | hold (each against ch_rear_scores.csv) |
| 29 | research:51-53 | segment predicate alone; bcfishpass keeps rearing only on/near spawning | holds (SQL blocks 2-4) |
| 30 | research:57 | bcfishpass ships six example sets | holds (`parameters/` at the pin: six `example_*` dirs) |
| 31 | research:59 | `parameters/` last changed at `1fae4eae67`, 2026-07-07 | holds (commits API at the pin) |
| 32 | research:59-61 | five rearing rules, four scorable | holds (R1-R5) |
| 33-38 | research:65-70 | set table rows (gradients, method counts, scored) | hold (ch_sets.csv) |
| 39 | research:72-73 | all five share ≥ 1.5 m, > 0.28 and ≤ 100 m³/s | holds |
| 40 | research:73 | newgraph = `width>=1.5|g<=0.0549|none` | holds |
| 41 | research:73-74 | no README names a discharge source; cwf's says "where available" | holds (four READMEs read at the pin; two folders have none) |
| 42 | research:74-75 | the CH SQL reads `fwa_stream_networks_discharge` | holds (SQL lines 42, 80, 133, 223) |
| 43 | research:75-77 | fwapg has no value in 16 of 45 groups, exactly cwf's width groups and psf's unlisted | holds (by_group; and no visit of any kind in those 16 groups carries one, 5,654 visits read) |
| 44 | research:83-84 | 4,858 visits, 45 groups, 234 with chinook | holds |
| 45 | research:84-89 | read "as bcfishpass's chinook SQL reads a stream segment" with the listed readings | **wrong** at 2 visits (finding 1) |
| 46 | research:87-88 | wet `mad_pick`, fwapg `mad_m3s` the sets' source | holds (`0230` joins `fwa_stream_networks_discharge` on the visit's line) |
| 47 | research:88-89 | allmad at 5 %, MAD in all 45 | holds |
| 48 | research:91-92 | candidate that can never be picked | **wrong** (finding 3) |
| 49 | research:92-94 | published five folds, seed 54, held out only, bootstrap, nested, seeds 55-58 | holds |
| 50 | research:94 | the control stops the scoring | holds (`guard`) |
| 51 | research:98-101 | best, region, SE (sd × √45) | holds; code's region also requires convergence (D3) |
| 52-55 | research:103-108 | verdicts 1-4 | hold (`verdict()`) |
| 56 | research:110-114 | nested total 1322.677 | holds (CH_rear_honest.csv sum 1322.67669) |
| 57 | research:116-118 | against `default` with its SE, "better" only past one SE | holds |
| 58 | research:120-123 | psf's 16 unlisted groups score about no rule; 29-group reading | holds |
| 59 | research:125-129 | width against MAD, one-SE test | holds (`cw_mad`) |
| 60 | research:131-133 | every reading reported, "visit by visit" | holds (the comparison is per visit; reported as counts) |
| 61 | research:137-139 | control: 6,149 to six decimals, pick, region (102), folds, nested 1322.677, pick on 4 seeds, 0.095, 0.665 | holds (published in_region 102; boot 0.095 and 0.665 match CH_rear_tune.csv) |
| 62 | research:139-141 | three rendering checks held | holds (log) |
| 63 | research:145-146 | every set out on main and seeds 55-58 and every resample; pick in on all four | holds |
| 64-72 | research:150-158 | the 9 table rows | hold |
| 73 | research:160-161 | only cwf and all-MAD on wet ahead by more than one SE, by little | holds |
| 74 | research:161-162 | `default_tuned` ahead by 39.0 (SE 29.0) | holds |
| 75 | research:166-168 | best 1222.2; nested 1322.7; sets 1432.6 to 1484.6, all above | holds |
| 76 | research:168 | sets behind the nested selection on four of five folds | holds (folds 1, 2, 3, 5) |
| 77 | research:169-170 | fold 4: sets 279.8-286.6, default 276.2, null 283.4 below 297.0 | holds |
| 78-82 | research:174-178 | fold table | hold (recomputed from by_group) |
| 83 | research:182 | 16 groups, 1,465 visits, 54 with chinook | holds |
| 84 | research:183-184 | within 3 units in each of the 16 | holds (max 2.75 wet, 2.24 fwapg) |
| 85 | research:184-185 | 391.1, 393.8, 397.0; credits 5.9 and 3.2 | holds |
| 86 | research:185-187 | 1050.0, 1090.8, 820.4, 229.5, 78.4, 1081.1, 1112.3 | holds (run.csv) |
| 87-88 | research:196-197 | cw_mad rows | hold |
| 89 | research:199-201 | +28.3 (17/12) in cwf's MAD groups, +0.8 (9/7) in its width groups | holds |
| 90 | research:201 | wet: no group passes 12; fwapg: one reaches 22.7 | holds (11.93; 22.67) |
| 91-92 | research:210-211 | agreement rows | hold (log) |
| 93 | research:213-215 | 1.5 %, 8.4 %, 12.9 %; "the sets" put in many low-catch visits | holds (every set row: set-only rate 1.5 to 3.3 %, pick-only 8.4 to 15.5 %) |
| 94 | research:221-224 | link `193cb8aa`; spawn gradients 3/4/4.49 %; > 4 m or river; > 0.46 or order ≥ 8 | holds |
| 95 | research:225-226 | 1,893 spawning reaches in 125 groups, 22 not, at `7bafb952` | holds (uhc.csv = pin blob `f0152411`) |
| 96 | research:230-232 | bcfishpass: on spawning, downstream, or upstream within 10 km with no 5 % slope | holds (SQL lines 86, 181-207, 309-348) |
| 97 | research:233-235 | 2,318 of 4,858 (48 %) field-measured | holds (recounted) |
| 98 | research:236-240 | exception needs a width; 1,082 first-order, none with `cw_deploy`; 256 field-measured; no parent order in the evidence | holds (recounted; no parent-order column) |
| 99 | research:242-244 | 1,539 no fwapg MAD: 1,465 + 74; wet at every visit; none > 100 | holds |
| 100 | research:261 | seven set rows | holds |
| 101 | research:263-264 | run.csv records "the counts quoted above" | **wrong** (finding 4) |
| 102 | NEWS, README row, CLAUDE.md, scripts/README, NOTICE, both script headers, `set_rule_in.R` header: five rules/four scorable; 210 to 262; every fold seed; fwapg worse; no database; never read by 0325/0330/`knw_thresholds_table()` (non-recursive `list.files`); defaults seed 54, 5 folds, fe, 2.5, 200, 200, 55-58 (`knw_tune_run` formals); control tolerances (guard); `group_dev` columns sum to `dev_heldout` (`.tune_sel` `colSums`); old cache reads back (test); Apache 2.0 / ODbL and silence on parameter files (LICENSE); `parameters/` last change and pin = `main` today; spawning floors strict and two extra passes; NULL fails; unlisted draws nothing | hold, except `parameter_sets_score.R:19` "NEVER PICKED" (finding 3) and `set_rule_in.R` header's SQL fidelity (finding 1) |

## B. Rendered predicate terms (21)

| # | term (rendered in) | in `needs`, count at pin | verdict |
|---|---|---|---|
| 1 | gradient ≤ rear max (`.set_rule_in`) | yes, 3 | holds |
| 2 | width ≤ rear max | yes, 3 | holds |
| 3 | width ≥ rear min OR | yes, 3 | holds |
| 4 | parent order ≥ 5 AND order = 1 | yes, 3 | holds (not passed by the scoring; documented) |
| 5 | MAD > rear min | yes, 3 | holds |
| 6 | MAD ≤ rear max | yes, 3 | holds |
| 7 | method `cw` selects the width branch | no (`wsg.model = 'cw'`, 4) | **wrong** (finding 2) |
| 8 | method `mad` selects the MAD branch | no (`wsg.model = 'mad'`, 4) | **wrong** (finding 2) |
| 9 | an unlisted group draws nothing | yes (inner join, 4) | holds |
| 10 | edge type in (1000, 1100, 2000, 2300) | yes, 4 | holds (score passes `knw_tune_run`'s `edge_stream`, the same set) |
| 11 | waterbody type NULL with those edge types | no (4) and not rendered | **wrong** (finding 1) |
| 12 | the CH threshold row (`read_thr`) | no (`t.species_code = 'CH'`, 4) | **wrong** (finding 2) |
| 13 | spawn gradient ≤ max (`spawn_sql`) | yes, 2 | holds |
| 14 | accessible | yes (barriers, 4) | holds |
| 15 | width > spawn min OR river polygon | yes, 1 | holds |
| 16 | width ≤ spawn max | yes, 1 | holds |
| 17 | MAD > spawn min OR | yes, 1 | holds |
| 18 | order ≥ 8 | yes, 1 | holds |
| 19 | streams and rivers only | yes (edge types 4, `'R'` 4) | holds |
| 20 | "in a cw group" / "in a mad group" (`spawn_sql`) | no (as 7, 8) | **wrong** (finding 2) |
| 21 | NULL fails (all) | n/a | holds (`!is.na()` on each) |

Every `needs` entry counts as the script expects at the pin (recounted in Python, 15 of 15).

## C. Inputs and their guards (25)

| # | input | guard | verdict |
|---|---|---|---|
| 1 | `research/parameter_sets.md` | clean tree; verdict-rule block vs first commit | holds; rest of file accepted |
| 2 | `data-raw/parameter_sets_score.R` | clean tree | holds |
| 3 | `R/` | clean tree | holds |
| 4 | `DESCRIPTION` | clean tree | holds |
| 5 | `ch_sets.csv` | clean tree; one bcfishpass sha | holds |
| 6 | `ch_set_methods.csv` | clean tree | holds |
| 7-10 | `CH_rear_{summary,tune,groups,honest}.csv` | clean tree; control | holds |
| 11-13 | evidence `visits_link`, `visits_species`, `walks` | md5s = summary's `evidence_md5` | holds |
| 14 | `EVIDENCE_DIR` | md5s | holds |
| 15 | `WORKERS` | control reproduces the published run | holds |
| 16 | NAMESPACE, flags, installed packages, `.Rprofile` | none | accepted |
| 17 | git history (rule commit) | `git` failure stops | holds |
| 18 | bcfishpass CSVs over HTTPS | pinned sha, HTTP 200 | accepted |
| 19 | the CH SQL | pinned sha; `needs` | holds, with finding 2 |
| 20 | READMEs | pinned sha; quoted only | accepted |
| 21 | `CH_rear_groups.csv` (read) | 45 groups | holds |
| 22 | `CH_rear_summary.csv` (read) | names the ledger | holds |
| 23 | the evidence ledger | tracked; one `run_link_sha` | holds |
| 24 | link at `run_link_sha` | `git show` status and non-empty | holds |
| 25 | `LINK_REPO` | as 24 | holds |

## D. One decision made in two places (20)

| # | decision | places | verdict |
|---|---|---|---|
| 1 | best, main seed | `best_rule` (`which.min` over rows) / `.tune_sel` best (over patterns) | holds (same minimum; ties all `ddev_best == 0`) |
| 2 | best on a seed | `seed_best()` / main `ddev_best == 0` | holds |
| 3 | region | research "within one SE" / `region & conv` | holds on this run (no published rule unconverged; every set row out by SE alone, ratio ≥ 2.44) |
| 4 | region on seeds | `seed_region()` / main `in_region` | holds |
| 5 | SE | `pair()` / `.tune_sel` / `cw_mad` | holds (√n × sd each) |
| 6 | verdict | research 1-4 / `verdict()` | holds |
| 7 | folds | control / `CH_rear_groups.csv` | holds |
| 8 | folds | joint / control | holds (`identical`) |
| 9 | per-fold sums | `fold <- jt$folds[rownames(gd)]` / `group_dev` rows | holds |
| 10 | the 45 groups | population check / `ctl$population` / `grp_pub` | holds |
| 11 | groups with an fwapg MAD | `has_fwapg` / `cw_mad`'s NA drop / research 29 | holds |
| 12 | psf's groups | `psf_mad` / unlisted counts / `psf_listed` | holds (psf lists no `cw` group) |
| 13 | set membership | read's `rear_scored` (newgraph TRUE) / score's `row_def` (newgraph via `default`) | holds (`newgraph_is_default` check) |
| 14 | method per group | read's `method45` / score's `meth_of()` | holds (same file) |
| 15 | allmad thresholds | cwf's / psf's | holds (checked identical) |
| 16 | `default` | grid `is_default` / `rule_default` in run.csv | holds |
| 17 | pick | `summ$rule_recommended` / joint best | holds (same rule) |
| 18 | nested selection | `ctl$honest` / `CH_rear_honest.csv` | holds (1e-3 stop) |
| 19 | stream edge types | `.set_rule_in` default / `knw_tune_run` formals / SQL | holds |
| 20 | "never picked" | header and research / `.tune_pick()` | **wrong** (finding 3) |
