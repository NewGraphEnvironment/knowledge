# Code-check round 6 (#276): closing enumeration

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check.md`: under `## Mechanisms`, the prose of "A guard that fails toward pass" (opening), "A proxy is not
  the property", "A guard's scope, escape hatches, and remedies" (opening) and "One fact derived twice", from the
  extracted `mech.txt`; the other ten H3s by heading and index line only. Not read: the rest of the file.
- `code-check-r.md`: by index line only, the headings this diff's shapes reach (Postgres row order, `match()` and NA,
  `system2(stdout = TRUE)`, `$` partial matching, `ifelse()` with all-NA, testthat `tolerance`, `identical()` on
  readers, Rscript reading a running script); every other heading not read.
- `code-check-shell.md`, `code-check-spatial.md`: index lines only; none of their tools are in the diff.

Index, diff and changed files read from file.

## How each set was built

- **A** from every added sentence of the named files (research file whole; NEWS, README row, CLAUDE.md, scripts
  README, NOTICE, the two script headers, `R/set_rule_in.R`'s header, `knw_tune_score()`'s new roxygen) that states a
  number, quantifier or comparison. Checked against `data/tune/parameter_sets/*.csv` at HEAD (only
  `ch_rear_run.csv` differs from 12478e42), the log, the code, the pinned SQL (refetched over HTTPS at `7bafb952`:
  byte-identical to the scratch copy), the scratch `uhc.csv`, bcfishpass's `data/wsg_species_presence.csv` at the pin,
  the GitHub commits API for `parameters/`, a population rebuilt from the published evidence in a detached worktree
  (removed), and fwapg's `fwa_waterbodies` for the waterbody types of 13 keys.
- **B** from `.set_rule_in()`'s body, `read_thr()`, and the `spawn_sql` string, term by term, plus every WHERE/JOIN
  term of the SQL's spawning and rearing blocks; each `needs` entry recounted in Python with case and whitespace
  dropped (19 of 19 at their expected counts).
- **C** from every `read.csv`, `read_csv`, `readLines`, `md5sum`, `Sys.getenv`, `git`, `system2` and `fetch()` call in
  the two scripts, and every evidence column the counts read.
- **D** from every place in the two scripts, `R/set_rule_in.R`, `R/tune_score.R` and the prose that decides best,
  region, SE, verdict, folds, groups, fwapg coverage, set membership, pick, or a count the prose quotes.

## Findings

- **[severity: fragile]** `research/parameter_sets.md:242-245` — the new waterbody caveat's parenthetical "(14 on
  link's segment's waterbody key)" counts as "such a line" (a line inside a small wetland or a manmade waterbody)
  visits that are not, and "the sets read them as bcfishpass would not" is false for some of them. The 14 are
  `visits_on_waterbody_segment`, any non-NA `segment_waterbody_key`. Looked up in fwapg's `fwa_waterbodies`, the 13
  distinct keys are 9 W, 3 L and 1 R: by visit, 10 wetland, 3 lake (segment edge 1200) and 1 river polygon (KITR,
  segment edge 1250). At least 3 of the wetland keys are 1 ha or more (other visits' own lines on them carry
  `wb_wetland` TRUE), so they are not "small". The river-polygon visit passes bcfishpass's waterbody filter
  (`waterbody_type = 'R'`), so it is not one "bcfishpass would not" read. Also, 12 of the 14 sit on an FWA line of
  their own with no waterbody key, so the 14 do not describe what bcfishpass's filter sees at the visit. The run
  table's count has no type column, so nothing tracked supports the typed reading. A smaller point in the same
  sentence: "already leaves out river, wetland and lake visits" is not what the code defines. `.tune_base()` drops
  `wb_lake`, which `knw_link_width()` sets only for lakes and manmade waterbodies of 100 ha or more, so a line in a
  lake under 100 ha is kept. This run has none (both line-keyed visits are on one W waterbody under 1 ha, so "2 ...
  such a line", "none with chinook" and the 2's reading hold). Fix: drop the parenthetical, or give the 14 with their
  types and say which bcfishpass keeps.
  - **Rule:** writing.md "State each claim by the code's definition"; code-check.md "A proxy is not the property"
- **[severity: fragile]** `data-raw/parameter_sets_read.R:171-174` (the `spawn_rule_sql` column of
  `data/tune/parameter_sets/ch_sets.csv`), and `research/parameter_sets.md:220-224` ("with the predicate bcfishpass's
  SQL applies") — the written-out spawning predicate leaves out a term of the SQL's spawning block:
  `inner join bcfishpass.wsg_species_presence p ... where p.ch is true` (SQL lines 46 and 49). It names access,
  method branches, size limits and "streams and rivers only", so it reads as complete. Every one of the 45 rearing
  groups is CH-present at the pin. But groups each set lists without chinook draw no bcfishpass spawning, and the
  written predicate would draw it there: `example_cwf` 19 of 145, `example_fptwg` 32 of 158, `example_newgraph` 62 of
  188, `example_psf_fraser` 11 of 68 and `example_testing` 2 of 9. That matters to #323, which the research file says
  scores these predicates against known spawning reaches in 125 groups. No current output is scored on it. `needs`
  does not count the term either, which is consistent with its comment (rendered terms only), so the gap is in the
  rendering. Fix: add "in a group where bcfishpass has chinook present" to `spawn_sql` and the research sentence,
  and `p.ch is true` = 1 to `needs`.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: fragile]** `research/parameter_sets.md:185` ("credits it 5.9") and `:250` ("gains 5.9 (wet's MAD)") —
  `ch_rear_by_group.csv` over the 16 unlisted groups gives no rule 396.989974 against `set_psf_fraser_wet`'s
  391.143314, a difference of 5.8467: 5.8 at the one decimal written. 5.9 is the difference of the two rounded totals
  (397.0 − 391.1). The fwapg figure, 3.2 (3.1562), holds.
  - **Rule:** writing.md "Check that each guard covers the set its sentence names" (at the precision written)

## A. Prose that states a number, a quantifier or a comparison (110 rows)

Rows 1-102 follow round 5's numbering, re-verified at HEAD (every table round 5 read is byte-identical, so each is
re-read against the same bytes; numbers spot-recomputed here are marked "recomputed").

| # | where | claim | verdict |
|---|---|---|---|
| 1 | research:3-4 | readings and verdict rule committed at `6464baa6` before any score | holds (log: rule unchanged since) |
| 2 | research:6 | bcfishpass at `7bafb952…` | holds (ch_sets `sha`) |
| 3 | research:9 | run `20261103_0838`, md5s | holds (run.csv) |
| 4 | research:11 | every scored set trails | holds (7 of 7 `trails`, recomputed) |
| 5 | research:16-17 | about as well as `default`, well short of tuned | holds (diff_default −27.8 to +24.2) |
| 6 | research:17-18 | 4,858 visits, 45 groups | holds |
| 7 | research:18-19 | 210 to 262 behind; 2.4 to 2.9 SE | holds (210.457 to 262.475; ratios 2.44 to 2.92, recomputed) |
| 8 | research:19-20 | out on main and four seeds; 0 of 200 resamples | holds (seeds_in_region 0, boot 0) |
| 9 | research:22-23 | five sets, four scorable, fifth lists one | holds (ch_sets) |
| 10 | research:24-25 | ≤ 5 % (5.49 %), ≥ 1.5 m or > 0.28 | holds |
| 11 | research:26 | newgraph = `default` | holds (`newgraph_is_default`) |
| 12 | research:28-30 | joins 6,149 as "a candidate the pick passes over" | holds (no set row in any region, so the pick passed over each) |
| 13 | research:30 | control gave the run back exactly | holds (diff 0) |
| 14 | research:31 | every set row trails | holds |
| 15 | research:32 | most within one SE of default; cwf and allmad wet just over | holds (27.78/27.01, 27.82/27.55; others within) |
| 16 | research:33 | every MAD set worse on fwapg | holds (3 of 3) |
| 17 | research:34-35 | wet MAD better 29.1 vs 25.1; fwapg neither in 29 | holds (cw_mad) |
| 18-28 | research:39-49 | the 11 table rows | hold (recomputed to one decimal each) |
| 29 | research:51-53 | segment predicate only; bcfishpass keeps rearing on/near spawning | holds (SQL blocks 2-4) |
| 30 | research:57 | six example sets | holds |
| 31 | research:59 | `parameters/` last changed `1fae4eae67`, 2026-07-07 | holds (commits API at the pin, rechecked) |
| 32 | research:59-61 | five rearing rules, four scorable | holds (R1-R5) |
| 33-38 | research:65-70 | set table rows | hold (ch_sets) |
| 39 | research:72-73 | five share ≥ 1.5 m, > 0.28, ≤ 100 | holds |
| 40 | research:73 | newgraph = `width>=1.5\|g<=0.0549\|none` | holds |
| 41 | research:73-74 | READMEs; cwf "where available" | holds (round 5's read at the pin) |
| 42 | research:74-75 | SQL reads `fwa_stream_networks_discharge` | holds (4 joins) |
| 43 | research:75-77 | no fwapg MAD in 16 of 45 = cwf width groups = psf unlisted | holds (set equality recomputed from by_group) |
| 44 | research:83-84 | 4,858 / 45 / 234 | holds |
| 45 | research:84-89 | read as the SQL reads a segment, listed readings | holds (the waterbody departure is now a caveat, row 104) |
| 46 | research:87-88 | wet `mad_pick`, fwapg `mad_m3s` | holds |
| 47 | research:88-89 | allmad 5 %, MAD in 45 | holds |
| 48 | research:91-92 | "passes over while any published rule is in the region" | holds (`.tune_pick()` orders `region & conv` by departures, NA last; `in_region` is the same conjunction) |
| 49 | research:92-94 | five folds seed 54, bootstrap, nested, 55-58 | holds |
| 50 | research:94 | control stops the scoring | holds |
| 51 | research:98-101 | best, region, SE = sd × √45 | holds (`.tune_sel`) |
| 52-55 | research:103-108 | verdicts 1-4 | hold (`verdict()`) |
| 56 | research:110-114 | nested 1322.677 | holds |
| 57 | research:116-118 | vs default, one SE | holds |
| 58 | research:120-123 | psf 16 unlisted, 29-group reading | holds |
| 59 | research:125-129 | width vs MAD one-SE test | holds (`cw_mad`) |
| 60 | research:131-133 | every reading reported | holds |
| 61 | research:137-139 | control: six decimals, region 102, nested, 4 seeds, 0.095, 0.665 | holds |
| 62 | research:139-141 | three rendering checks | holds (log) |
| 63 | research:145-146 | out on main, 55-58, every resample; pick in on four | holds |
| 64-72 | research:150-158 | 9 table rows | hold (recomputed) |
| 73 | research:160-161 | only cwf and allmad wet ahead by > one SE | holds |
| 74 | research:161-162 | `default_tuned` 39.0 (29.0) | holds (39.016, 29.031) |
| 75 | research:166-168 | 1222.2; 1322.7; 1432.6 to 1484.6 | holds |
| 76 | research:168 | behind nested on four of five folds | holds (fold 4 the exception) |
| 77 | research:169-170 | fold 4 values | holds |
| 78-82 | research:174-178 | fold table | hold (recomputed) |
| 83 | research:182 | 16 groups, 1,465 visits, 54 chinook | holds |
| 84 | research:183-184 | within 3 units in each of the 16 | holds (2.75, 2.24) |
| 85 | research:184-185 | 391.1, 393.8, 397.0; credits 5.9 and 3.2 | **wrong** at 5.9 (finding 3); the rest holds |
| 86 | research:185-187 | 1050.0, 1090.8, 820.4, 229.5, 78.4, 1081.1, 1112.3 | holds (run.csv) |
| 87-88 | research:196-197 | cw_mad rows | hold |
| 89 | research:199-201 | +28.3 (17/12), +0.8 (9/7) | holds (28.28, 0.78, recomputed) |
| 90 | research:201 | wet < 12; fwapg 22.7 | holds (11.93; 22.67) |
| 91-92 | research:210-211 | agreement rows | hold (ch_rear_agree.csv) |
| 93 | research:213-215 | 1.5 %, 8.4 %, 12.9 % | holds (24/1562, 39/464, 84/651) |
| 94 | research:221-224 | link `193cb8aa`; 3/4/4.49 %; > 4 m or river; > 0.46 or order ≥ 8 | numbers hold; "the predicate bcfishpass's SQL applies" **wrong** (finding 2) |
| 95 | research:225-226 | 1,893 reaches, 125 groups, 22 not | holds (uhc.csv CH: 1,893 `1`, 22 `-1`) |
| 96 | research:230-232 | on spawning, downstream, upstream 10 km no 5 % | holds |
| 97 | research:233-235 | 2,318 of 4,858 (48 %) | holds (run.csv `visits_field_width`; 47.7 %) |
| 98 | research:236-240 | exception needs width; 1,082 first-order none with `cw_deploy`; 256 field | holds (run.csv) |
| 99 | research:246-248 | 1,539 = 1,465 + 74; wet everywhere; none > 100 | holds (run.csv) |
| 100 | research:265 | seven set rows | holds |
| 101 | research:267-269 | run.csv records the counts the caveats quote (listed) | holds (each listed count is a run.csv column) |
| 102 | NEWS, README row, CLAUDE.md, scripts/README, NOTICE, read-script header | as round 5 row 102 | hold (re-read; unchanged since round 5) |
| 103 | research:242-243 | bcfishpass draws rearing only on a river polygon or a line in no waterbody | holds (SQL, 4 blocks) |
| 104 | research:243-244 | population leaves out river, wetland and lake visits, keeps small wetland or manmade lines | **wrong** by definition: lakes under 100 ha are kept (finding 1, secondary; none in this run) |
| 105 | research:244 | 2 of 4,858 on such a line; none with chinook | holds (both on one W key under 1 ha; U 0) |
| 106 | research:244-245 | "(14 on link's segment's waterbody key)" ... "as bcfishpass would not" | **wrong** (finding 1) |
| 107 | research:250-251 | psf gains 5.9 (wet) and 3.2 (fwapg) | **wrong** at 5.9 (finding 3) |
| 108 | score header:19-23 | passed over; picked only where no published rule is in the region; one extra = FALSE per seed; pick/recommended not written | holds (`.tune_pick`; written tables carry no pick column) |
| 109 | `set_rule_in.R`:1-12 | segment predicate; unlisted draws nothing; NULL fails; waterbody filter not here, population leaves out river/wetland/lake and keeps "a smaller waterbody's line" | holds ("smaller" covers the size thresholds) |
| 110 | `R/tune_score.R` roxygen | `group_dev` rows in `names(folds)` order, columns sum to `dev_heldout`, SE = √groups × sd; `group_null` same order | holds (`fold = fold_of[rownames(Sw)]`; `tot = colSums`) |

## B. Rendered or written-out predicate terms (23)

| # | term (rendered in) | in `needs`, count at pin | verdict |
|---|---|---|---|
| 1 | gradient ≤ rear max (`.set_rule_in`) | yes, 3 | holds |
| 2 | width ≤ rear max | yes, 3 | holds |
| 3 | width ≥ rear min OR | yes, 3 | holds |
| 4 | parent order ≥ 5 AND order = 1 | yes, 3 | holds (not passed by the scoring; documented) |
| 5 | MAD > rear min AND | yes, 3 | holds |
| 6 | MAD ≤ rear max | yes, 3 | holds |
| 7 | method `cw` selects the width branch | yes, 4 | holds |
| 8 | method `mad` selects the MAD branch | yes, 4 | holds |
| 9 | an unlisted group draws nothing | yes (inner join, 4) | holds |
| 10 | edge type in (1000, 1100, 2000, 2300) | yes, 4 | holds |
| 11 | waterbody type NULL with those edge types | yes, 4; not rendered by `.set_rule_in` | accepted (documented caveat) |
| 12 | the CH threshold row (`read_thr`) | yes, 4 | holds |
| 13 | spawn gradient ≤ max (`spawn_sql`) | yes, 2 | holds |
| 14 | accessible | yes, 4 | holds |
| 15 | width > spawn min OR river polygon | yes, 1 | holds |
| 16 | width ≤ spawn max | yes, 1 | holds |
| 17 | MAD > spawn min OR | yes, 1 | holds |
| 18 | order ≥ 8 | yes, 1 | holds |
| 19 | streams and rivers only | yes (edge 4, `'R'` 4, NULL 4) | holds |
| 20 | "in a cw group" / "in a mad group" (`spawn_sql`) | yes, 4 each | holds |
| 21 | chinook present in the group (`p.ch is true`, spawning block) | no (1); not written out | **wrong** (finding 2) |
| 22 | NULL fails (all) | n/a | holds (`!is.na()` on each) |
| 23 | the comment above `needs` claims only what it checks | rendered terms 1-20 all counted | holds |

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
| 11-13 | evidence `visits_link`, `visits_species`, `walks` (incl. `fwa_cw_source`, `waterbody_key`, `segment_waterbody_key`, `stream_order` read for counts) | md5s = summary's `evidence_md5` | holds |
| 14 | `EVIDENCE_DIR` | md5s | holds |
| 15 | `WORKERS` | control reproduces the run | holds |
| 16 | NAMESPACE, flags, installed packages, `.Rprofile` | none | accepted |
| 17 | git history (rule commit) | `git` failure stops | holds |
| 18 | bcfishpass CSVs over HTTPS | pinned sha, HTTP 200 | accepted |
| 19 | the CH SQL | pinned sha; `needs` (19 of 19 recounted) | holds |
| 20 | READMEs | pinned sha; quoted only | accepted |
| 21 | `CH_rear_groups.csv` (read) | 45 groups | holds |
| 22 | `CH_rear_summary.csv` (read) | names the ledger | holds |
| 23 | the evidence ledger | one `run_link_sha` | holds |
| 24 | link at `run_link_sha` | `git show` status and non-empty | holds |
| 25 | `LINK_REPO` | as 24 | holds |

## D. One decision made in two places (25)

| # | decision | places | verdict |
|---|---|---|---|
| 1 | best, main seed | `best_rule` / `.tune_sel` best | holds |
| 2 | best on a seed | `seed_best()` / `ddev_best == 0` | holds |
| 3 | region | research "within one SE" / `region & conv` | holds on this run |
| 4 | region on seeds | `seed_region()` / `in_region` | holds |
| 5 | SE | `pair()` / `.tune_sel` / `cw_mad` | holds |
| 6 | verdict | research 1-4 / `verdict()` | holds |
| 7 | folds | control / `CH_rear_groups.csv` | holds |
| 8 | folds | joint / control | holds |
| 9 | per-fold sums | `jt$folds[rownames(gd)]` / `group_dev` rows | holds |
| 10 | the 45 groups | population check / `ctl$population` / `grp_pub` | holds |
| 11 | groups with an fwapg MAD | `has_fwapg` / `cw_mad` NA drop / research 29 | holds |
| 12 | psf's groups | `psf_mad` / unlisted counts / `psf_listed` | holds |
| 13 | set membership | read's `rear_scored` / score's `row_def` | holds |
| 14 | method per group | read's `method45` / score's `meth_of()` | holds |
| 15 | allmad thresholds | cwf's / psf's | holds |
| 16 | `default` | `is_default` / `rule_default` | holds |
| 17 | pick | `summ$rule_recommended` / joint best | holds |
| 18 | nested selection | `ctl$honest` / `CH_rear_honest.csv` | holds |
| 19 | stream edge types | `.set_rule_in` default / `knw_tune_run` formals / SQL | holds |
| 20 | "passed over" | score header / research 29, 91-92, 266 / `.tune_pick()` | holds |
| 21 | waterbody visits | run.csv `visits_on_waterbody_segment` (any key) / research's typed "such a line" | **wrong** (finding 1) |
| 22 | psf credit | research 5.9 / by_group sums (5.85) | **wrong** (finding 3) |
| 23 | first-order visits | counts' `stream_order` / `no_first_order_width` check's `stream_order` | holds (same column; equals `fwa_stream_order` at all 4,858) |
| 24 | `group_dev` row order | roxygen `names(folds)` / `fold_of[rownames(Sw)]` | holds |
| 25 | bootstrap seed | run.csv `seed_boot = 541L` literal / `knw_tune_score()` default 541L | holds |
