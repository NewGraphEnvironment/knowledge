# Code-check round 4 (#276)

## Checklist read

- code-check-python.md: in full (the diff has no Python, so nothing in it applies).
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped); read closely: "A guard that
  fails toward pass", "A fixture that cannot reach the failure mode", "A proxy is not the property", "Verification
  that reads its own output", "A guard's scope, escape hatches, and remedies".
- code-check-r.md, by heading (5 read): "`system2(stdout = TRUE)` warns on a non-zero exit…", "`match()` treats NA
  as a matchable VALUE…", "`ifelse()` with an all-NA test…", "`stats::aggregate()` has three separate silent
  behaviours…", "`[[` on a named ATOMIC vector with an absent key is an error…". The rest not read (about 155),
  none naming a tool or shape this round's checks touch.
- code-check-shell.md, by heading (1 read): "Git plumbing calls whose default answers a different question". The
  rest not read.
- code-check-spatial.md: none read; the diff uses no spatial tool.

## Round 3's fixes

- The `needs` count check (data-raw/parameter_sets_read.R:84-99) against the SQL at the pin, term by term with case
  and whitespace dropped: rear gradient 3, width cap 3, width floor OR 3, first-order exception 3, MAD floor AND 3,
  MAD cap 3, spawn gradient 2, spawn width-or-river 1, spawn MAD-or 1, order >= 8 1, method inner join 4. Every count
  matches the SQL (lines 25-43, 81-111, 134-161, 224-252). Holds. One gap remains, finding 3.
- research/parameter_sets.md:182-185: 1,465 visits, 54 with chinook, in the 16; per-group set minus no-rule
  −2.75 to +0.90 on wet's MAD and −2.24 to +0.61 on fwapg's ("within 3 units in each"); totals 391.1, 393.8 and
  397.0; credits 5.85 and 3.16 (5.9, 3.2). All hold against ch_rear_by_group.csv.
- research/parameter_sets.md:243-245: the same 5.9 and 3.2. Holds.
- The dropped "the one place the rendering departs" sentence (line 235): gone. Holds.

## Enumeration: every number, quantifier and comparison, with its verdict

Sources: ch_rear_{scores,by_group,agree,cw_mad,run}.csv, ch_sets.csv, ch_set_methods.csv, the log, the SQL,
uhc.csv and LICENSE at the pin, bcfishpass's `parameters/` listing and history at the pin (GitHub API), the
published evidence recut through `.tune_population()` (4,858 visits, in a detached worktree), and the code.

research/parameter_sets.md

| line | claim | verdict |
|---|---|---|
| 3-4 | readings and verdict rule committed at `6464baa6` before any score | holds (ancestor of b942fe64; "The readings" section unchanged since) |
| 9 | evidence md5 prefixes | holds |
| 11 | every scored set trails | holds (7 of 7 `trails`) |
| 17 | 4,858 visits, 45 groups | holds |
| 18-19 | 210 to 262 behind; 2.4 to 2.9 SE | holds (210.46-262.48; 2.44-2.92) |
| 19-20 | outside the region on main folds and all four seeds; in none of 200 resamples | holds |
| 22-23 | five sets with thresholds, four rules score, the fifth lists one | holds (R1-R5; testing: 1 of 45) |
| 23-26 | all 5 % (5.49 % newgraph), >= 1.5 m or > 0.28 m³/s; newgraph's rule is `default` | holds |
| 28 | 6,149 rules | holds |
| 31-33 | every set row trails; most within one SE of `default`; cwf and all-MAD wet ahead by just over one SE; every MAD-reading set worse on fwapg | holds (1.03 and 1.01 SE; 5 of 7 within) |
| 34-35 | MAD better by 29.1 vs SE 25.1; neither on fwapg's 29 | holds |
| 37-49 | the table's eleven rows | holds (each to its rounding) |
| 57 | six example sets | holds (six `example_*` folders at the pin) |
| 59 | `parameters/` last changed at `1fae4eae67`, 2026-07-07 | holds |
| 59-61 | five rearing rules, four scorable | holds |
| 63-70 | set table: gradients, 16/29, 45, 29+16 unlisted, MAD in 1, none | holds |
| 72-73 | all five share 1.5 m, > 0.28, <= 100 | holds |
| 73-77 | no README names a source; cwf "where available"; SQL reads fwapg's table; 16 groups exactly cwf's cw and psf's unlisted | holds |
| 84 | 4,858 visits, 45 groups, 234 chinook | holds |
| 92-93 | seed 54, seeds 55-58 | holds |
| 100 | SE = SD of group differences × √45 | holds (reproduced from ch_rear_by_group.csv) |
| 112 | nested 1322.677 | holds |
| 137-139 | all 6,149 to six decimals; region 102; nested 1322.677; pick on all four seeds | holds |
| 139 | "a bootstrap share of 0.095" | wrong as read (finding 2) |
| 139-141 | three rendering checks | holds (log lines 9-12) |
| 145-146 | every set row outside on main and 55-58; none in a resample; pick in the region on all four | holds |
| 150-158 | set-row table, 63 cells | holds |
| 160-162 | only cwf and all-MAD wet beyond one SE; `default_tuned` ahead by 39.0 (SE 29.0) | holds |
| 166-170 | 1222.2, 1322.7, sets 1432.6-1484.6 above it; behind on four of five folds; fold 4 every set 279.8-286.6, `default` 276.2, no rule 283.4 below 297.0 | holds |
| 172-178 | fold table, 25 cells | holds |
| 182-187 | 29 of 45; 16 with 1,465/54; within 3; 391.1/393.8/397.0; 5.9/3.2; 1050.0, 1090.8, 820.4, 229.5, 78.4, 1081.1, 1112.3 | holds |
| 194-197 | cw/MAD table | holds |
| 199-201 | +28.3 (17/12) in cwf's MAD groups; +0.8 (9/7) in its width groups; wet max under 12 (11.93); fwapg one at 22.7 | holds |
| 210-215 | agreement table; 1.5 %, 8.4 %, 12.9 % | holds |
| 219-224 | `no_response`; link `193cb8aa`; spawn 3/4/4.49 %; > 4 m or river; > 0.46 or order >= 8 | holds |
| 225-226 | 1,893 spawning in 125 groups, 22 not | holds (uhc.csv, CH rows) |
| 230-232 | bcfishpass's three rearing steps; 10 km and 5 % | holds (SQL 66-362) |
| 233-235 | field measurements at 2,318 of 4,858 (48 %) | holds (`fwa_cw_source` FIELD_MEASURMENT) |
| 236-238 | first-order: "none of the population's 1,082 first-order visits has one" | wrong (finding 1) |
| 239 | gradient is link's segment gradient | holds |
| 240-242 | 1,539 = 1,465 + 74; wet at every visit; none over 100 | holds |
| 243-245 | constant rule close to no rule; 5.9 and 3.2 | holds |
| 251-255 | read script: both files and each folder's README; stops unless the SQL reads the predicates rendered here | partly wrong (finding 3) |
| 257-262 | score script: verdict-rule and md5 refusals, control, "the seven set rows (`set_<set>_<flow>`)" | the name pattern is wrong for one of seven (finding 5) |

NEWS.md bullets: five rules, four scorable (holds); control gives the run back exactly (holds, max difference 0);
210 to 262, outside on every fold seed (holds); about `default` (holds); every MAD-reading set worse on fwapg's
(holds); nothing published reads `data/tune/parameter_sets/` (holds: `0325`, `0330`, `knw_thresholds_table()`,
`0335` and `knw_tune_promote()` all list non-recursively); `group_dev` columns sum to `dev_heldout` (holds, test);
an older cache reads back (holds, test).

research/README.md row: five rules, four scorable, 210 to 262, outside on every seed and resample, worse on
fwapg's, MAD better on wet's and neither on fwapg's. All hold.

CLAUDE.md lines: one pinned commit; `0325`, `0330`, `knw_thresholds_table()` never read it; the run table names
the tuning run. All hold.

scripts/README.md entry: no database (holds for the score script, which reads no database; the read script needs
network and a link checkout, not a database); `EVIDENCE_DIR` must hold the published evidence (holds); nothing
graded, compared or published (holds).

inst/NOTICE.md: Apache 2.0 for software, ODbL for the database, silent on the parameter files. Holds.

## Findings

- **[severity: bug]** research/parameter_sets.md:236-238 — "none of the population's 1,082 first-order visits has
  one (fwapg models no width on first-order streams)". The width the sentence means is the one bcfishpass's SQL reads
  (the bullet above names fwapg's channel width table), and in that table 256 of the 1,082 first-order visits carry
  a width, every one a field measurement (`fwa_channel_width` non-NA, `fwa_cw_source` FIELD_MEASURMENT, on the
  published evidence cut to the 4,858). The sentence holds only for `cw_deploy`, which is NA at exactly the 1,082
  (the log's `no_first_order_width` and the run table's `first_order_visits_no_width` count `cw_deploy`). The
  exception also never fires here for a second reason the sentence does not give: the score script's `set_in()`
  passes no `order` or `order_parent`, so `.set_rule_in()` never reads it (R/set_rule_in.R:34). Under bcfishpass's
  own reading the exception can fire at those 256 where the parent is order 5 or more. Say "none has a modelled
  width (`cw_deploy`); 256 have a field-measured width in fwapg's table, where bcfishpass's exception could fire,
  and the rendering here does not read it", or narrow it to `cw_deploy`.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** research/parameter_sets.md:139 — "the pick on all four other seeds and a bootstrap share of
  0.095". 0.095 is `boot_rec_share` (the share of resamples recommending the exact pick: the summary's
  `boot_rec_share`, the control's `cr$boot_rec_share[cr$recommended]`), not the region share. The same file uses
  "bootstrap" for the region share everywhere else (line 20, "inside it in none of 200 bootstrap resamples"; line
  145; ch_rear_scores.csv's `boot_region_share`), and the pick's region share is 0.665. Read beside those, the
  sentence says the tuned pick is in its own one-SE region in under a tenth of resamples. CLAUDE.md's "Reading the
  tuning's stability checks: say what each one counts" names this exact pair. Write "a bootstrap share of 0.095
  recommending the pick itself".
  - **Rule:** none

- **[severity: fragile]** data-raw/parameter_sets_read.R:81-90, and research/parameter_sets.md:252 ("stops unless
  the SQL still reads the predicates rendered here") — round 3's fix made the comment say "the predicates this script
  and .set_rule_in() render must still be the SQL's", and the rearing terms are now all there, but the spawning
  predicate this script renders into `ch_sets.csv`'s `spawn_rule_sql` (lines 167-169) has three terms `needs` does
  not hold: "channel width <= spawn_channel_width_max" (SQL line 27, `cw.channel_width <= t.spawn_channel_width_max`),
  "accessible" (line 28/36, `av.barriers_ch_cm_co_pk_sk_dnstr = array[]::text[]`) and "streams and rivers only"
  (lines 52-54). Nothing is wrong at the pin; the guard and the sentence claim more than they check the day the pin
  moves. Add the width cap (count 1) at least, or narrow the comment and the sentence to the terms listed.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** data-raw/parameter_sets_read.R:23 — INPUT names `parameters/README.md`, which the script
  never fetches: `fetch()` is called for each folder's two CSVs and README (lines 102, 113-114) and the SQL (line
  76) only. The research file's Specification (line 251) has it right ("the README of each example folder").
  - **Rule:** none

- **[severity: fragile]** research/parameter_sets.md:259-260 and data-raw/parameter_sets_score.R:20 — "the seven set
  rows (`set_<set>_<flow>`)": one of the seven, `set_fptwg`, carries no flow suffix (it reads no MAD). Trivial,
  but a reader matching names on the pattern misses it. "(`set_<set>[_<flow>]`)" or "(`set_fptwg` and
  `set_<set>_<flow>`)".
  - **Rule:** none

index, diff and changed files read from file
