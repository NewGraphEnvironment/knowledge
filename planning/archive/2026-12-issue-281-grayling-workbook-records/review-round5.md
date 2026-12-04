# Code-check round 5 (terminal enumeration), branch 281-grayling-read-the-fiss-workbook-records (base 15a08d58, head ad7ca619)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check-r.md, by heading: "`system2(stdout = TRUE)` warns on a non-zero exit…", "Inside a dplyr verb, a column
  named like a local variable wins", "Postgres row order is never fixed…", "A `data-raw/` script must load the source
  tree…", "`match()` treats NA as a matchable VALUE…", "Cross-function consistency for label/string normalization"
  (6 read; the other ~150 not read: no tool, shape or pattern of theirs in the diff).
- code-check-shell.md, by heading: "git pathspec excludes: use the long form", "Git plumbing calls whose default answers
  a different question" (2 read; the rest not read).
- code-check-spatial.md, by heading: "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is
  not edge type 1000 alone", "A relation between FWA watershed codes is not a place" (3 read; the rest not read).
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped).

## How the enumeration was taken

Every added line of `git diff 15a08d58...HEAD -- research/ NEWS.md scripts/README.md inst/NOTICE.md
scripts/0250-fiss-evidence.R data-raw/`, sentence by sentence, plus repo-wide copies of facts the branch changed
(`git grep` for "no FISS workbook", "BT, CH and DV", "presence species", "gr_use_workbook", "0310's size",
"electrofishing effort", "no absences", "presences with", and for every value the branch moved in
`data/fiss_evidence_reconcile.csv`: "0.925", "16 sites", "evidence_sites_unplaced", "not_focal"). Probes ran in a
detached worktree of HEAD (removed) on tracked `data/` only; no database was reached. Only the log, research, 0250's
header, scripts/README and planning changed since 2e1f3c8, the commit the log is stamped with
(`git diff --stat 2e1f3c85 HEAD`), and `data/fiss_evidence.csv` is still md5 7314fb64, as the log names.

Measurements used below (M):
- M1 `fiss_evidence.csv` against 15a08d58: 0 lines removed, every added line `,GR,GR,`; 388 GR rows = 388 sites,
  `n_caught` 1,100, 23 reports; `gr_use.csv`, `inst/method/baselines.csv`, `data/fdis_species_codes.csv` unchanged.
- M2 Raw records: 1,113 `site_key`s carry a grayling Step 2 row (count > 0 or blank) or Step 3 fish; all 388 kept are
  among them. Of the 725 not kept, 715 carry Step 3 grayling (1,552 rows: 1,489 `EF`, 57 `electrofishing`, 2 boat,
  4 `RS`); the reconcile drops 1,544 as in FDIS. The other 10 carry only Step 2 `EF` counts.
- M3 `knw_fiss_visits()` on the tracked evidence and forms: 5 GR rows score: 17042:72 (714 m²), 17042:77 (61 m²),
  17042:79 (270 m²), 41539:1 (480 m²), 19729:70 (no area). 19729:70's own line has channel width source
  `FWA_RIVERS_POLY` and width 26.97 m (fiss_evidence.csv), a river-polygon line whose width class (15-30 m) holds no
  population site (gr_use_workbook.csv), so none of the 5 is among the 10; the other four drop at the stream-branch
  step (funnel `sites_ef_effort` 4 → 0).
- M4 Of the 261 electrofished kept sites (236 boat, 25 `electrofishing`), 257 have Step 2 seconds, a fished length and
  a width.
- M5 `R/link_width.R:91`: `cw_deploy` is the Atlas table's width wherever its source is not a field measurement.
- M6 `fdis_size_breaks.csv` holds groups `CH` and `char` only; codes table row 60 `GR,Arctic Grayling,fish,,,`.
- M7 `data/fiss_evidence_reconcile.csv` at 15a08d58 → HEAD: `site_gradient_vs_fwa_median_ratio` 0.925 over 16 sites →
  1.008 over 17; `evidence_sites_unplaced` 16 → 18; buckets `not_focal` 72,610 → 71,996, `presence_only` 614 new;
  `presence_species_in_fdis` 1,544 new; `fiss_fdis_overlap.csv` unchanged.

## Enumeration (84 rows)

(gwu = `data-raw/grayling_workbook_use.R`; research = `research/grayling_habitat.md`; line numbers at HEAD.)

| # | sentence or list | location | verdict | evidence |
|---|---|---|---|---|
| 1 | "Grayling from the Fish Data Submission workbooks (#281)." | NEWS.md:3 | no claim | heading |
| 2 | 0250 keeps grayling as a presence species, counts, no size class (none defined) | NEWS.md:3 | HOLDS | M1, M6 |
| 3 | fiss_evidence gains 388 grayling sites and 1,100 fish caught | NEWS.md:3 | HOLDS | M1 |
| 4 | the 1,544 measured electrofished grayling already in FDIS are dropped, as for every species | NEWS.md:3 | HOLDS | reconcile `presence_species_in_fdis` 1544 (1542 + 2 boat); 0250:243 drop rule species-blind |
| 5 | every other row is unchanged | NEWS.md:3 | HOLDS | M1 |
| 6 | 300 of the 315 sites on a link segment lie in double-line rivers, 245 on ≥ 5 m³/s | NEWS.md:3 | HOLDS | log river-polygon table sums 300; 90 + 155 |
| 7 | 10 reach the small and mid-sized streams gr_use.csv describes, none with an effort the tuning reads (only `EF`, #346) | NEWS.md:3 | HOLDS | funnel 10; M3; fiss_visits.R:49 |
| 8 | They sit where FDIS's grayling were caught; change nothing in the proposed baseline (#280) | NEWS.md:3 | HOLDS | every class with a workbook site has `fdis_gr_caught` > 0; M1 |
| 9 | 0250 keeps only sites where a kept species was caught: presences without the visits that missed grayling; own table, no model; research reads them | NEWS.md:3 | HOLDS | 0250:287-289; M2; gwu 249-270; research:246-248 |
| 10 | NOTICE: `data/gr_use_workbook.csv` under EcoCat fish data submissions | inst/NOTICE.md:102 | HOLDS | built from fiss_evidence.csv |
| 11 | Verified header: 2026-12-04 for the workbook records; Issues #140, #280, #139, #281 with roles | research:3-5 | HOLDS | log dated 20261204 |
| 12 | Produced by adds gwu (gr_use_workbook.csv, log 20261204_grayling_workbook.txt) | research:8-9 | HOLDS | gwu writes both |
| 13 | "…and most of the grayling sites the … workbooks add to FDIS are in large rivers that link's stream rules leave to its river branch" | research:40-42 | HOLDS | ≥ 300 of 388 on river-polygon lines |
| 14 | "The tables above count the Province's electrofishing export (FDIS)." | research:226 | HOLDS | gr_use.csv from FDIS evidence |
| 15 | workbooks cover later years and every method; some from the Upper Peace, where grayling are best studied | research:226-228 | no claim | judgement; 0250 header "every method" |
| 16 | "Until #281 the workbooks' grayling were not kept." | research:228 | HOLDS | M1 (origin 0 GR rows) |
| 17 | "`0250` keeps 388 of the workbook sites that record grayling, 1,100 fish, in 23 reports, nearly all in the Upper Peace (308 sites), the Lower Peace, the Pine and the Halfway." (round 4 F4 fix) | research:230-231 | HOLDS | M1, M2 (388 of 1,113); log by-group: 308 + 36 + 23 + 9 + 9 = 385 of 388 |
| 18 | "Most of the workbooks' other grayling records are surveys FDIS already holds: 1,544 measured electrofished grayling were dropped as already in FDIS and are not counted again." (round 4 F4 fix) | research:231-232 | HOLDS | M2: 715 of 725 other sites carry Step 3 grayling, 1,544 of their 1,552 fish dropped as in FDIS |
| 19 | "The rest were caught mostly by boat electrofishing (236 sites), angling and methods the workbooks record only by code (`RS`, `TN`)." | research:232-233 | HOLDS | log by-method: 236 + 33 + 61 + 23 of 388 |
| 20 | "Most electrofished sites record their seconds and fished length and width, but the tuning's reader takes effort only from rows coded `EF` (#346), so only 5 sites carry an effort it reads and 4 the fished area it needs" | research:233-235 | HOLDS | M4; fiss_visits.R:49, 83; M3 (5 score, 4 in 10-10,000 m²) |
| 21 | "300 of the 315 sites on a segment (all in grayling's range) lie in double-line rivers, 245 … 5 m³/s or more: the Peace and its large tributaries" | research:237-238 | HOLDS | funnel 315/315; log 300, 245 (river names: FWA, accepted round 4) |
| 22 | "Most of the 71 sites with no segment lie on river side channels and connectors too." | research:238-239 | HOLDS | log: 45 (1350) + 19 (1450) of 71 |
| 23 | "Only 10 sites reach the small and mid-sized streams the tables above describe" | research:239-240 | HOLDS | funnel 10 |
| 24 | "they fall in the classes where FDIS's grayling were caught" | research:240-241 | HOLDS | gr_use_workbook.csv: every class with `workbook_sites` > 0 has `fdis_gr_caught` > 0 |
| 25 | "(eight at or under 3.49 % gradient" (round 4 F5 fix) | research:241 | HOLDS | 2 + 1 + 4 + 0 + 1 in classes through "2.49-3.49 %", upper-inclusive (`cut_hi`) |
| 26 | "all but one at or over 0.021 m³/s)" | research:241 | HOLDS | mad "< 0.021" 1 of 10 |
| 27 | "and none carries an effort the tuning reads" (round 4 F1 fix: "none with an electrofishing effort" removed) | research:241 | HOLDS | M3; no other copy of the removed phrase (`git grep`) |
| 28 | "They change nothing in the tables above or in the proposed baseline (#280)." | research:242-243 | HOLDS | M1 |
| 29 | "where grayling are most studied, they were caught in large rivers" | research:243-244 | HOLDS | ≥ 300 of 388 on river polygons |
| 30 | "`0250` keeps a workbook site only where a species it keeps was caught, … presences without the workbook visits that missed grayling, which the forms do hold." | research:246-247 | HOLDS | 0250:287-289; round 4 M6 (1,567 boat sites with no grayling row) |
| 31 | "They cannot set a catch rate, … own table, `data/gr_use_workbook.csv`, beside `data/gr_use.csv`'s visits, raw counts and no model." | research:247-248 | HOLDS | gwu 249-270 |
| 32 | 0250 keeps grayling as presence: counts, no size class, no length classes (`species_group` `GR`) | research:252-253 | HOLDS | M1, M6 |
| 33 | dedupe drops a site's electrofished fish where it is an FDIS survey (same date, zone, 50 m, a same-species same-length fish), as for every species | research:253-255 | HOLDS | 0250 header 18-22 and its `pairs`/`drop_fdis` code |
| 34 | gwu counts what is left by method and group, places each at the snapped blue line and measure, edge type, flow, width from its own Atlas line as an FDIS visit's are | research:255-257 | HOLDS | gwu 107-114, 175-198; 0310:330 |
| 35 | follows this file's population: range, stream-branch edge, not river polygon/wetland/lake, no natural barrier | research:258-259 | HOLDS | gwu `k` (206-208); tune_run.R:110 |
| 36 | funnel table 388/1,100; 386/1,098; 315/986; 315/986; 13/104; 13/104; 10/28 | research:261-269 | HOLDS | log funnel (two "not in" rows merged, both 13/104) |
| 37 | "The 71 sites with no link segment lie on side channels and connectors (edge types 1350, 1450 and 1100) where the published minimal network holds no segment at the site's measure." | research:271-272 | HOLDS | log 7 + 45 + 19 = 71; `knw_link_place()` on fresh_default_minimal |
| 38 | "Boat electrofishing never scores in the tuning, which takes a workbook's effort only from rows coded `EF`." | research:272-273 | HOLDS | fiss_visits.R:79-83, :49 |
| 39 | "One of the 10 stream sites lies within 50 m of an FDIS visit on the same stream in the same month, a visit already counted above." | research:273-274 | HOLDS | log line "…: 1; those FDIS visits: 1, 1 in gr_use.csv's population" |
| 40 | "51 river-polygon sites read under 0.2 m³/s" (a connector carries its tributary's flow) | research:274-276 | HOLDS | log 30 + 2 + 19 |
| 41 | "the log gives the river-polygon sites by MAD class only to show where they sit" | research:276 | no claim | |
| 42 | "The FISS workbook records (#281) add 10 grayling sites on those streams, none with an effort the tuning reads." (round 4 F2 fix: "presences with no absences" removed) | research:366-367 | HOLDS | funnel 10; M3; no longer contradicts research:246-247 |
| 43 | scripts/README: GR kept with counts, no size class; rows `unmeasured`, carry `n_caught` and Step 3 lengths, `species_group` `GR`, which the codes table does not give it | scripts/README.md:530-532 | HOLDS | M1, M6 |
| 44 | "…a tracked source of the methodology bundle, and a group there would send grayling through `0240`'s size classing, which has no grayling breaks" (round 4 F3 fix) | scripts/README.md:532-533 | HOLDS | vignette_method.R pins `f_codes`; 0240 sends every non-NA group to `knw_size_class()`, which stops on a measured fish in no class; M6. No other copy of "0310's size" outside planning (`git grep`); task_plan.md:21 corrected |
| 45 | electrofished fish at FDIS-survey sites drop as every species' do; `presence_species_in_fdis` counts them by method | scripts/README.md:533-535 | HOLDS | 0250:417-418, 454-455; reconcile note |
| 46 | 0250 header: GR kept with its counts and no size class | 0250:35 | HOLDS | M1 |
| 47 | 0250 header: codes table gives GR no group and stays so; bundle source; a group would send GR through 0240's size classing, no GR breaks (round 4 F3 fix) | 0250:36-38 | HOLDS | as row 44 |
| 48 | 0250 header: names GR itself (`presence_species`), code as group here and nowhere in the codes table, `unmeasured` rows with n_caught; Step 3 lengths set min/max | 0250:38-41 | HOLDS | 0250:68, 124-129, 273-276; M1 |
| 49 | 0250 header: electrofished fish at FDIS-survey sites drop as every species' do (`presence_species_in_fdis`) | 0250:41-42 | HOLDS | as row 45 |
| 50 | `presence_species <- "GR"   # kept with counts and no size class (#281): see the header` | 0250:68 | HOLDS | |
| 51 | "a presence species is its own group; the codes table gives it none (#281)" | 0250:127 | HOLDS | M6 |
| 52 | "classed once, on the focal rows only: a presence species is never classed, and every other group goes to knw_size_class(), which refuses a group it has no breaks for" | 0250:179-180 | HOLDS | 0250:182-183 |
| 53 | "every fish with a length, so a presence species keeps its Step 3 lengths; for a classed group a fish has a class exactly when its length is above 0" | 0250:275-276 | HOLDS | `knw_size_class()`: measured = length > 0, stops unless one class |
| 54 | "a presence species has no length class to compare a label with" | 0250:362 | HOLDS | |
| 55 | "a presence species' electrofished fish the FDIS dedupe dropped, by method (#281)" | 0250:417 | HOLDS | `in_fdis` |
| 56 | final `message()` (rows, sites, fish caught for the presence species) | 0250:463-468 | no claim | computed |
| 57 | grayling_classes.R: classes of grayling's capture tables (#140), sourced by grayling_use.R and gwu so both class alike | grayling_classes.R:3-4 | HOLDS | only those two `source()` it |
| 58 | gradient upper-inclusive on `segment_gradient` (link's `<=`); width on `cw_deploy`, MAD on `mad_pick` lower-inclusive (link's `>=`); no width its own class | grayling_classes.R:4-6 | HOLDS | `cut_hi`/`cut_lo`; "no width" |
| 59 | `vars[[v]]$f(d)` gives each row its class; `ref` is grayling_use.R's reference class | grayling_classes.R:6-7 | HOLDS | moved verbatim |
| 60 | `# [lower, upper)` / `# (lower, upper]` | grayling_classes.R:13-14 | HOLDS | `right = FALSE` / `TRUE` |
| 61 | grayling_use.R `dirty` list adds grayling_classes.R | grayling_use.R:82-83 | HOLDS | its new `source()` |
| 62 | `source(...)   # grad_lab, width_lab, mad_lab and vars, shared with grayling_workbook_use.R (#281)` | grayling_use.R:118 | HOLDS | |
| 63 | gwu header: what the workbooks add; 0250 keeps GR as presence; counted beside grayling_use.R's FDIS visits (#140) | gwu:3-5 | HOLDS | |
| 64 | COUNTS: GR rows into site × species × method by knw_fiss_visits() with the forms, exactly as 0310; sites, fish, reports, groups; by method; how many score | gwu:7-9 | HOLDS | 0310:422-427 same bind and call |
| 65 | knw_fiss_visits() takes effort only from `EF` rows and scores only "electrofishing", so boat never scores; counted on its own | gwu:9-10 | HOLDS | fiss_visits.R:49, 79-83 |
| 66 | dropped fish are the reconcile's `presence_species_in_fdis` row | gwu:11 | HOLDS | gwu 115-118 |
| 67 | FDIS visits that caught grayling in the same groups (visits_species joined to visits_link for the group) | gwu:11-13 | HOLDS | gwu 126-138 |
| 68 | raw Step 2 rows under each label, reconciling the issue's 804 `GR` UPCE rows with every label 0250 reads | gwu:13-14 | HOLDS | log UPCE GR 804; row 80 |
| 69 | CLASSES: placed on published segments, classed beside gr_use, raw counts, no model; 0250 keeps a site only where a kept species was caught, so presences without their absences; gr_use.csv left as published | gwu:16-19 | HOLDS | "their absences" = the visits that missed grayling, not in the evidence (M2, round 4 M6); M1 |
| 70 | knw_link_place() at 0250's blue line and measure; edge type, flow, width and waterbody tests from the own line, as an FDIS visit's; barrier from knw_link_barrier_dnstr() on that line's codes, as in 0310 | gwu:19-22 | HOLDS | gwu 175-202 |
| 71 | population follows grayling_use.R's, each step logged (list) | gwu:22-25 | HOLDS | `k` and funnel in one order |
| 72 | "Not blocked" is an absence rule and never applies to a presence | gwu:25 | HOLDS | gate decision 2 (a) |
| 73 | fished-area range (10-10,000 m²) applies to the "with electrofishing effort" column only, the only sites knw_fiss_visits() reads an area for (`EF` only, #346) | gwu:25-27 | HOLDS | tune_run.R:110; gwu 171; fiss_visits.R:49, 81 |
| 74 | classes from grayling_classes.R; a site within 50 m on the same blue line of an FDIS visit, same year and month, marked as likely that survey | gwu:28-30 | HOLDS | gwu 233-245 |
| 75 | INPUT/OUTPUT/RUN header (hand-written list) | gwu:32-40 | HOLDS | every file read is listed (ledger via "its evidence ledger names", grayling_classes.R in CLASSES); writes the two outputs |
| 76 | `dirty` pathspecs (hand-written list) and comment (untracked count, each pathspec quoted, deleted form shows) | gwu:70-75 | HOLDS | every tracked file the script opens is listed or md5-held (data/tune ledger accepted round 4); `shQuote()` before `system2()` |
| 77 | "as scripts/0310 binds them …, with the group read from the path for the label count only" | gwu:83-84 | HOLDS | 0310:426; `wsg_parsed` dropped before knw_fiss_visits |
| 78 | "0250 reads a label as grayling by its code or its name, case and spacing ignored (its to_code())" | gwu:93 | HOLDS | 0250:118-123 |
| 79 | log block labels (site x method; `score` = electrofishing effort; group fwa_indexpoint() placed) | gwu:110-114 | HOLDS | fiss_visits grain and :83 |
| 80 | `gr_label()` list `c("gr", "arctic grayling")` against `to_code()` | gwu:94 | HOLDS | `str_squish` + case-fold on both sides; only code GR has name "Arctic Grayling" (M6) |
| 81 | say lines: "Boat electrofishing: … none scores." / "Backpack (method `electrofishing`): … %d score." | gwu:119-123 | HOLDS | fiss_visits.R:79-83 |
| 82 | funnel step labels (8) | gwu:211-213 | HOLDS | `wp` = placed sites (0250 `snap_tol_m` 500); `k` in label order |
| 83 | block titles and comments (FDIS visits per group, river-polygon by MAD, classes beside gr_use; own line = greatest start ≤ measure + 1 mm; `cw_agree_min`; GR's range from visits_species) | gwu:138, 167, 175-177, 196, 204, 222-224, 233, 240, 269 | HOLDS | SQL orders by measure DESC then id; 0310:86 `cw_agree_min <- 0.9`; same `.tune_population()` call as grayling_use.R |
| 84 | Copy elsewhere of a value the branch moved: "`site_gradient_vs_fwa_median_ratio` holds the median ratio … within 0.25–4 (0.925 over 16 sites, 2026-11-20)" | scripts/README.md:524-525 | FAILS (F1) | M7: the tracked reconcile now holds 1.008 over 17 sites, moved by 24234cf3 |

Copies checked and holding (not rows above): `research/habitat_thresholds_tuned.md:99` ("workbooks add 871 placed
sites, 92 … with electrofishing effort") describes the published evidence build, which the branch does not rebuild;
`research/fdis_export.md:437-443` and scripts/README's 0250 "Grain" and "Dedupe" bullets name no species and
`fiss_fdis_overlap.csv` is unchanged; no copy of `evidence_sites_unplaced`'s 16 or the `not_focal` count exists in prose;
no surviving copy of "0310's size classing", "none with an electrofishing effort" or "presences with no absences"
outside `planning/active/review-round*.md`.

Round 4's five fixes (rows 17-18, 25, 27, 42, 44, 47) each hold, and no fixed sentence contradicts another: the
"presences without the workbook visits that missed grayling" wording now stands alone in NEWS.md:3, research:246-247
and gwu:18, and the "none … effort the tuning reads" wording in NEWS.md:3, research:241 and research:367.

## Findings

- **[severity: fragile]** scripts/README.md:524-525 — "`site_gradient_vs_fwa_median_ratio` holds the median ratio of
  `gradient_pct` to `fwa_gradient_pct` at the same sites within 0.25–4 (0.925 over 16 sites, 2026-11-20)". The branch's
  0250 run (24234cf3) rewrote that row of the tracked `data/fiss_evidence_reconcile.csv`: it now holds 1.008 over 17
  sites, since the check is taken over every evidence site and grayling's sites joined it (the plan listed the row as
  expected to move). The date keeps the parenthesis literally true of 2026-11-20, but the bullet describes the tracked
  row, which no longer carries the value it quotes, and nothing in the branch revised this copy. Update the figure to
  the current run's (1.008 over 17 sites, 2026-12-04).
  - **Rule:** code-check.md "Written data outlives the fix" (a copy of a value outlives the run that moved it; the
    branch-mechanism "a fix reworded one copy of a claim while another copy of it stayed")

index, diff and changed files read from file
