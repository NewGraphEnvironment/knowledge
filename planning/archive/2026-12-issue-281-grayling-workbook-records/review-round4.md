# Code-check round 4 (terminal enumeration), branch 281-grayling-read-the-fiss-workbook-records (base 15a08d58, head 3ed55a4b)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check-r.md, by heading: "`system2(stdout = TRUE)` warns on a non-zero exit…", "Inside a dplyr verb, a column
  named like a local variable wins", "Postgres row order is never fixed…", "Cross-function consistency for label/string
  normalization", "`match()` treats NA as a matchable VALUE…", "A `data-raw/` script must load the source tree…",
  "`ifelse()` with an all-NA test…", "A database driver's value is not a base R type…", "`summarise()` and `mutate()`
  evaluate in order…" (9 read; the other ~150 not read: no tool, shape or pattern of theirs in the diff).
- code-check-shell.md, by heading: "git pathspec excludes: use the long form", "Git plumbing calls whose default answers
  a different question" (2 read; the rest not read).
- code-check-spatial.md, by heading: "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is
  not edge type 1000 alone", "FWA lookup area follows watershed codes…", "A relation between FWA watershed codes is not
  a place" (4 read; the rest not read).
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped).

## How the enumeration was taken

Every added line of `git diff 15a08d58...HEAD -- research/ NEWS.md scripts/README.md inst/NOTICE.md
scripts/0250-fiss-evidence.R data-raw/`, taken sentence by sentence (a sentence spanning lines once), plus the
repo-wide copies (`git grep` for "no FISS workbook", "fiss_evidence", "BT, CH and DV", "presence species",
"gr_use_workbook": no stale copy outside the diff; `research/fdis_export.md:436-443` and `scripts/README.md`'s 0250
"Grain" bullet still read true with GR rows `unmeasured`). Probes ran in a detached worktree of HEAD (removed) against
the tracked `data/` and, read-only, the published evidence in the main checkout's `data/fdis/derived` (md5s
c746c582/6a2e28f1/2e0f0f41, the build `data/thresholds.csv` names). No database was reached, so per-site segment values
are taken from the committed log, which is stamped 2e1f3c8 with no uncommitted changes; only the log itself changed
between 2e1f3c8 and HEAD.

Measurements used below (M):
- M1 `fiss_evidence.csv` GR rows: 388 rows = 388 sites, `n_caught` sum 1,100, no NA `n_caught`, all `size_class`
  `unmeasured`, `n == n_caught` on all 388, 346 with lengths, 23 reports; groups UPCE 308, LPCE 36, PINE 23, LHAF 9,
  UHAF 9, MURR 1, NA 2. origin/main has 0 GR rows; the file minus its `,GR,GR,` rows is line-identical to origin/main.
- M2 `gr_use.csv` and `inst/method/baselines.csv`: unchanged against 15a08d58.
- M3 Raw workbook records: 1,113 distinct `site_key`s carry a grayling-labelled Step 2 row (count > 0 or blank) or
  Step 3 fish; the 388 kept are all among them; the 725 not kept are 703 `EF`, 20 `electrofishing`, 1 boat, 1 `RS`
  (48996:586, no Step 1 attributes). Step 3 GR rows at the 725: 1,552, one with no length.
- M4 Effort on the 261 electrofished kept sites (236 boat, 25 `electrofishing`): 257 have Step 2 seconds and a fished
  length and width.
- M5 Site 58721:179 (the only LHAF `electrofishing` GR site, so the log's population row "LHAF electrofishing 1"):
  Step 2 `electrofishing`, one pass, 1,936 s, `ef_length_m` 225, `ef_width_m` 5 (1,125 m², inside 10-10,000).
- M6 Distinct boat-electrofishing `site_key`s in the Step 2 forms: 1,771, of which 1,567 have no grayling row.
- M7 `segment_gradient` in the published visits is rounded to 4 decimals (45,529 of 45,529), and 41 visits sit at
  exactly 0.0349; `grayling_classes.R` puts 0.0349 in "2.49-3.49 %" (`cut(right = TRUE)`).
- M8 `knw_fdis_species()` (R/fdis_species.R:99-104, used by 0310 at line 238) classes only groups the breaks tile
  (`tiled <- !is.na(grp_f) & grp_f %in% breaks$species_group`); 0240 (lines 173-176) sends every non-NA group to
  `knw_size_class()`, which stops on a measured fish in zero classes. `vignette_method.R` reads and pins
  `data/fdis_species_codes.csv` (`f_codes`, lines 63, 525, 566).
- M9 Published `visits_species.csv` holds one GR row per visit (45,529 = `visits_link.csv` rows), and `in_range` is
  constant within every group.

## Enumeration (78 rows)

| # | sentence or list | location | verdict | evidence |
|---|---|---|---|---|
| 1 | "Grayling from the Fish Data Submission workbooks (#281)." | NEWS.md:3 | no claim | heading |
| 2 | 0250 keeps grayling as a presence species, counts and no size class (none defined for grayling); fiss_evidence gains 388 sites and 1,100 fish; the 1,544 measured electrofished grayling already in FDIS are dropped, as for every species; every other row unchanged | NEWS.md:3 | HOLDS | M1; breaks have only `char`, `CH`; reconcile `presence_species_in_fdis` 1544 (1542 + 2 boat), Step 3 rows ("measured" = `n_measured`'s definition, 0250:261) |
| 3 | grayling_workbook_use.R places them: 300 of 315 on a segment in double-line rivers, 245 on ≥ 5 m³/s, 10 reach gr_use's streams, none with an effort the tuning reads (it reads only `EF`, #346) | NEWS.md:3 | HOLDS | log 82-90 (riv sum 300; 90+155), funnel 58/63, `sites_ef_effort` 0; fiss_visits.R:49; #346's title |
| 4 | "They sit where FDIS's grayling were caught and change nothing in the proposed grayling baseline (#280)." | NEWS.md:3 | HOLDS | every class with a workbook site has `fdis_gr_caught` > 0 (gr_use_workbook.csv); M2 |
| 5 | 0250 keeps only sites where a kept species was caught, so these are presences without the visits that missed grayling, counted in their own table with no model; research reads them | NEWS.md:3 | HOLDS | 0250:287-293 (`n_caught > 0` or NA); research:248 |
| 6 | NOTICE adds `data/gr_use_workbook.csv` under EcoCat fish data submissions | inst/NOTICE.md:102 | HOLDS | built from fiss_evidence.csv; its FDIS columns are covered by NOTICE:65's "use … tables" |
| 7 | Verified 2026-12-04 for the FISS workbook records; Issues #140, #280, #139, #281 with their roles | research:3-5 | HOLDS | log dated 20261204; issue titles (gh) |
| 8 | Produced by adds grayling_workbook_use.R (gr_use_workbook.csv, log 20261204_grayling_workbook.txt) | research:8-9 | HOLDS | files exist; script writes both (270, 272) |
| 9 | "…and most of the grayling sites the … workbooks add to FDIS are in large rivers that link's stream rules leave to its river branch." (the branch's clause; the other two clauses pre-existing) | research:40-42 | HOLDS | ≥ 300 of 388 on river-polygon lines (log 82-90), up to 364 with the 64 off-segment 1350/1450 sites |
| 10 | "The tables above count the Province's electrofishing export (FDIS)." | research:226 | HOLDS | gr_use.csv from the FDIS evidence |
| 11 | Consultants submit workbooks covering later years and every method; some from the Upper Peace, where grayling are best studied | research:226-228 | no claim | judgement; 0250's header states "every method" |
| 12 | "Until #281 the workbooks' grayling were not kept." | research:228 | HOLDS | M1 (origin/main 0 GR rows) |
| 13 | "They hold 388 sites where grayling were caught, 1,100 fish, in 23 reports, nearly all in the Upper Peace (308 sites), the Lower Peace, the Pine and the Halfway." | research:230-231 | FAILS (F4) | the counts hold for 0250's kept rows (M1); the workbooks hold 1,113 grayling sites (M3) |
| 14 | "Another 1,544 measured electrofished grayling in them are already in FDIS, the same surveys submitted twice, and are not counted again." | research:231-232 | HOLDS | reconcile row; M3 (1,552 Step 3 rows at the dropped sites) |
| 15 | "The rest were caught mostly by boat electrofishing (236 sites), angling and methods the workbooks record only by code (`RS`, `TN`)." | research:232-233 | HOLDS | log 18-22: 236+33+61+23 = 353 of 388; `method_of()` keeps bare codes |
| 16 | "Most electrofished sites record their seconds and fished length and width, but the tuning's reader takes effort only from rows coded `EF` (#346), so only 5 sites carry an effort it reads and 4 the fished area it needs to score a visit." | research:233-235 | HOLDS | M4 (257/261); fiss_visits.R:49, 83; log 14 (`score_sites` 5), funnel `sites_ef_effort` 4 |
| 17 | "Placed on link's segments, 300 of the 315 sites on a segment (all in grayling's range) lie in double-line rivers, 245 of them on rivers carrying 5 m³/s or more: the Peace and its large tributaries." | research:237-238 | HOLDS | log 58-59, 82-90; groups PINE, UHAF, LHAF, UPCE, LPCE (river names not probed: FWA, accepted) |
| 18 | "Most of the 71 sites with no segment lie on river side channels and connectors too." | research:238-239 | HOLDS | log 76-79: 64 on 1350/1450, 7 on 1100 |
| 19 | "Only 10 sites reach the small and mid-sized streams …, none with an electrofishing effort, and they fall in the classes where FDIS's grayling were caught (eight under 3.49 % gradient, all but one at or over 0.021 m³/s), and none carries an effort the tuning reads." | research:239-242 | FAILS (F1, F5) | 10: funnel 63 holds; "none with an electrofishing effort": M5 contradicts; "eight under 3.49 %": the class is ≤ 3.49 (M7); FDIS classes, "all but one ≥ 0.021" and "none … the tuning reads": hold |
| 20 | "They change nothing in the tables above or in the proposed baseline (#280)." | research:242-243 | HOLDS | M2 |
| 21 | "What they add is more of the picture this file already draws: where grayling are most studied, they were caught in large rivers." | research:243-244 | HOLDS | follows the 10 exceptions just named; ≥ 300 of 388 on river polygons |
| 22 | "`0250` keeps a workbook site only where a species it keeps was caught, … grayling presences without the workbook visits that missed grayling, which the forms do hold." | research:246-247 | HOLDS | 0250:287-293; M6 |
| 23 | "They cannot set a catch rate, and they are kept in their own table, `data/gr_use_workbook.csv`, beside `data/gr_use.csv`'s visits, with raw counts and no model." | research:247-248 | HOLDS | script 249-270 |
| 24 | 0250 keeps grayling as a presence species: counts, no size class, no length classes for grayling (`species_group` `GR`) | research:252-253 | HOLDS | M1; breaks file |
| 25 | "Its dedupe against FDIS drops a workbook site's electrofished fish where the site is an FDIS survey (same date and zone, within 50 m, a fish of the same species and length), as it does for every species." | research:253-255 | HOLDS | 0250:210-245 (`pairs`, `in_fdis_sites`, `drop_fdis`; a no-method fish there is taken as electrofished, 0250:243) |
| 26 | grayling_workbook_use.R counts what is left by method and group, places each site at the blue line and measure it was snapped to, taking edge type, flow and width from its own FWA line as an FDIS visit's are | research:255-257 | HOLDS | script 99-114, 175-198; 0310:330 |
| 27 | "It then follows this file's population: in grayling's range, on a stream-branch edge type, not in a river polygon, a wetland or a lake, and no natural barrier downstream." | research:258-259 | HOLDS | script 206-208 (`k`); `edge_stream` = tune_run.R:110; M9 |
| 28 | funnel table (388/1,100; 386/1,098; 315/986; 315/986; 13/104; 13/104; 10/28) | research:261-269 | HOLDS | log 56-63 (two "not in" rows merged, both 13/104) |
| 29 | "The 71 sites with no link segment lie on side channels and connectors (edge types 1350, 1450 and 1100) where the published minimal network holds no segment at the site's measure." | research:271-272 | HOLDS | log 76-79 (45+19+7); `is.na(id_segment)` from `knw_link_place()` on `fresh_default_minimal` |
| 30 | "Boat electrofishing never scores in the tuning, which takes a workbook's effort only from rows coded `EF`." | research:272-273 | HOLDS | fiss_visits.R:79, 83 (`method %in% "electrofishing"`), :49 |
| 31 | "One of the 10 stream sites lies within 50 m of an FDIS visit on the same stream in the same month, a visit already counted above." | research:273-274 | HOLDS | log 91; script 236-245 (same blue line, year and month) |
| 32 | "A MAD class on a river polygon need not be the river's size, since a connector line carries its tributary's flow, and 51 river-polygon sites read under 0.2 m³/s;" | research:274-276 | HOLDS | log 83-85: 30+2+19 |
| 33 | "the log gives the river-polygon sites by MAD class only to show where they sit." | research:276 | no claim | |
| 34 | "The FISS workbook records (#281) add 10 grayling sites on those streams, none with an effort the tuning reads," | research:366-367 | HOLDS | funnel 63, `sites_ef_effort` 0 |
| 35 | "…and their large-river sites are presences with no absences beside them." | research:367-368 | FAILS (F2) | M6: the records hold 1,567 boat-electrofishing sites with no grayling |
| 36 | scripts/README: 0250 keeps GR with counts and no size class; rows `unmeasured`, carry `n_caught` and the Step 3 lengths, `species_group` `GR`, which the codes table does not give it | scripts/README.md:530-532 | HOLDS | M1; codes table row 60 `GR,Arctic Grayling,fish,,,` |
| 37 | "That table stays as it is because it is a tracked source of the methodology bundle, and a group there would send grayling through `0240`'s and `0310`'s size classing, which has no grayling breaks." | scripts/README.md:532-534 | FAILS (F3) | bundle half holds (M8); 0310 half fails (M8) |
| 38 | "Its electrofished fish at sites that are an FDIS survey drop as every species' do; the reconcile's `presence_species_in_fdis` counts them by method." | scripts/README.md:534-535 | HOLDS | 0250:417-418, 454-455; reconcile row |
| 39 | 0250 header: "PRESENCE SPECIES (#281): grayling (GR) is kept with its counts and no size class." | 0250:35 | HOLDS | M1 |
| 40 | 0250 header: codes table gives GR no group and stays so: tracked source of the methodology bundle, and a group would send GR through 0240's and 0310's size classing, which has no GR breaks | 0250:36-38 | FAILS (F3) | M8 |
| 41 | 0250 header: names GR itself (`presence_species`), its code as its group (here and nowhere in the codes table), writes its fish as `unmeasured` rows carrying n_caught; Step 3 lengths still set min/max length | 0250:38-41 | HOLDS | 0250:68, 124-129, 289-293, 273-276; M1 (346 with lengths) |
| 42 | 0250 header: electrofished fish at FDIS-survey sites drop as every species' do (`presence_species_in_fdis`) | 0250:41-42 | HOLDS | as row 38 |
| 43 | `presence_species <- "GR"   # kept with counts and no size class (#281): see the header` | 0250:68 | HOLDS | |
| 44 | "a presence species is its own group; the codes table gives it none (#281)" | 0250:127 | HOLDS | codes row 60 |
| 45 | "classed once, on the focal rows only: a presence species is never classed, and every other group goes to knw_size_class(), which refuses a group it has no breaks for" | 0250:179-180 | HOLDS | 0250:182-183; size_class.R (stop on zero classes) |
| 46 | "every fish with a length, so a presence species keeps its Step 3 lengths; for a classed group a fish has a class exactly when its length is above 0" | 0250:275-276 | HOLDS | size_class.R `measured <- !is.na(length_mm) & length_mm > 0`, stop unless one class; remainder identity (M1) |
| 47 | "a presence species has no length class to compare a label with" | 0250:362 | HOLDS | |
| 48 | "a presence species' electrofished fish the FDIS dedupe dropped, by method (#281)" | 0250:417 | HOLDS | `in_fdis` (0250:243) |
| 49 | final `message()` format (rows, sites, fish caught for the presence species) | 0250:463-468 | no claim | computed |
| 50 | grayling_classes.R: classes of grayling's capture tables (#140), sourced by grayling_use.R and grayling_workbook_use.R so the two class visits and sites alike | grayling_classes.R:3-4 | HOLDS | `git grep grayling_classes`: only those two `source()` it |
| 51 | Gradient on `segment_gradient` upper-inclusive (link's `<=`); width on `cw_deploy`, MAD on `mad_pick` lower-inclusive (link's `>=`); a site with no width its own class | grayling_classes.R:4-6 | HOLDS | `cut_hi` right = TRUE, `cut_lo` right = FALSE, "no width" |
| 52 | "`vars[[v]]$f(d)` gives each row of `d` its class; `ref` is grayling_use.R's reference class for the rate ratios." | grayling_classes.R:6-7 | HOLDS | code moved verbatim from grayling_use.R |
| 53 | `# [lower, upper)` / `# (lower, upper]` | grayling_classes.R:13-14 | HOLDS | |
| 54 | grayling_use.R `dirty` adds grayling_classes.R (hand-written list) | grayling_use.R:82-83 | HOLDS | its new `source()`; rest as R3 |
| 55 | `source(...)   # grad_lab, width_lab, mad_lab and vars, shared with grayling_workbook_use.R (#281)` | grayling_use.R:118 | HOLDS | grayling_use.R uses no other name the file defines (grep) |
| 56 | workbook script header: what the workbooks add; 0250 keeps GR as presence; counts beside grayling_use.R's FDIS visits (#140) | gwu.R:3-5 | HOLDS | |
| 57 | COUNTS: GR rows turned into site × species × method rows by knw_fiss_visits() with the groups' Step 2 forms, exactly as 0310 does; sites, fish, reports, groups; by method; how many score | gwu.R:7-9 | HOLDS | 0310:425-428 binds every group's forms the same way; script 99, 107-112 |
| 58 | knw_fiss_visits() takes effort only from `EF` rows, scores only method "electrofishing", so boat never scores; counted on its own | gwu.R:9-10 | HOLDS | fiss_visits.R:49, 79-83; script 119 |
| 59 | "The fish 0250's FDIS dedupe dropped are its reconcile's `presence_species_in_fdis` row." | gwu.R:11 | HOLDS | script 115-118 |
| 60 | Beside them, the FDIS visits that caught grayling in the same groups (visits_species joined to visits_link for the group) | gwu.R:11-13 | HOLDS | script 126-138; M9 |
| 61 | raw Step 2 rows under each grayling label counted, reconciling the 804 `GR` UPCE rows the issue counted with every label 0250 reads as grayling | gwu.R:13-14 | HOLDS | log 5-9 (UPCE GR 804); #281 body names 804; `gr_label()` = `to_code()` (row 76) |
| 62 | CLASSES: sites placed on the published build's segments and classed beside gr_use's visits, raw counts, no model; 0250's evidence holds a site only where a kept species was caught, so presences without absences; gr_use.csv left as published | gwu.R:16-19 | HOLDS | M2; 0250:287-293 |
| 63 | placement with knw_link_place() at 0250's blue line and measure; edge type, flow and width and waterbody tests are the site's own FWA line's, as an FDIS visit's are; barrier from knw_link_barrier_dnstr() on that line's codes, as in 0310 | gwu.R:19-22 | HOLDS | script 175-202 |
| 64 | population follows grayling_use.R's, each step logged (list) | gwu.R:22-25 | HOLDS | `k` and funnel (rows 77) |
| 65 | "\"Not blocked\" is an absence rule and never applies to a presence." | gwu.R:25 | HOLDS | gate decision 2 (a); a presence cannot be a blocked absence |
| 66 | fished-area range (10-10,000 m²) applies to the "with electrofishing effort" column only, the only sites knw_fiss_visits() reads an area for (`EF` only, #346) | gwu.R:25-27 | HOLDS | tune_run.R:110 `area_range = c(10, 10000)`; script 171; fiss_visits.R:49, 81 |
| 67 | classes from grayling_classes.R on segment_gradient, cw_deploy, mad_pick; a site within 50 m on the same blue line of an FDIS visit, same year and month, marked as likely that survey by another method, at a place gr_use already counts | gwu.R:28-30 | HOLDS | script 143, 233-245; log 91 (1 of 1 in gr_use's population) |
| 68 | INPUT/OUTPUT/RUN header (hand-written list) against what the script reads and writes | gwu.R:32-40 | HOLDS | reads: fiss_evidence, reconcile, Step 2 forms, derived evidence (md5-held to thresholds.csv), gr_use.csv, thresholds.csv, the ledger ("its evidence ledger names"), grayling_classes.R (named in CLASSES); writes the two named outputs |
| 69 | `dirty` pathspecs (hand-written list) and their comment: untracked counts; each pathspec quoted so git matches the Step 2 glob; a deleted tracked form still shows | gwu.R:70-75 | HOLDS | every file the script opens is in the list or md5-held; `shQuote()` before `system2()`; `--untracked-files=normal` |
| 70 | "as scripts/0310 binds them (every group's rows, a report parsed in two groups in both), with the group read from the path for the label count only" | gwu.R:83-84 | HOLDS | 0310:427; `wsg_parsed` dropped before knw_fiss_visits (99) |
| 71 | "0250 reads a label as grayling by its code or its name, case and spacing ignored (its to_code())" | gwu.R:93 | HOLDS | 0250:118-123 |
| 72 | log labels: "Workbook grayling, all methods (rows are site x method)", "By method; `score` counts rows with electrofishing effort (only the method `electrofishing` can score)", "By watershed group (the group fwa_indexpoint() placed the site in)" | gwu.R:110-114 | HOLDS | knw_fiss_visits grain; :83; 0250 `watershed_group_code` from the indexed line |
| 73 | say: "Boat electrofishing: … none scores." / "Backpack (method `electrofishing`): … %d score." | gwu.R:119-123 | HOLDS | fiss_visits.R:79-83 guarantees "none"; "backpack" names the non-boat electrofishing method (the forms carry no gear column; boat is its own method) |
| 74 | block titles: "FDIS visits (every visit in the evidence; those that caught GR) …", "…on a river polygon (edge type 1250, 1350 or 1450, or a river waterbody), by MAD class", "Workbook GR sites by class, beside gr_use.csv's FDIS visits (also data/gr_use_workbook.csv)" | gwu.R:138, 224, 269 | HOLDS | M9 (one GR row per visit); script 223; 270 |
| 75 | comments: one row per site, effort from the scoring electrofishing row; own FWA line = greatest start at or below the measure, 1 mm slack; key cast to integer for the index; `scripts/0310's cw_agree_min` | gwu.R:167, 175-177, 196 | HOLDS | SQL 181-187 (ORDER BY measure DESC, id); 0310:86 `cw_agree_min <- 0.9`; index claim not probed (no database) |
| 76 | `gr_label()` list `c("gr", "arctic grayling")` against 0250's `to_code()` | gwu.R:94 | HOLDS | to_code matches `toupper(code)` or `tolower(name)`; only code GR has name "Arctic Grayling" (codes row 60) |
| 77 | funnel step labels (workbook GR sites; placed on an FWA stream (fwa_indexpoint within 500 m); + on a link segment; + in GR's range; + stream-branch; + not in a river polygon; + not in a wetland or lake; + no natural barrier to GR downstream) | gwu.R:211-213 | HOLDS | `wp` = indexed sites (0250 `snap_tol_m` 500); `k` in the same order |
| 78 | comments: "where the sites the stream branch leaves out sit…", "GR's range: the groups the published visits_species.csv marks in_range for GR", "FDIS visits at the same place and month…", "the FDIS visits those are, against gr_use.csv's population" | gwu.R:222, 204, 233, 240 | HOLDS | script 223, 205 (M9: group-constant), 234-238, 241 (same `.tune_population()` call as grayling_use.R:97) |

(gwu.R = `data-raw/grayling_workbook_use.R`; research = `research/grayling_habitat.md`, line numbers at HEAD.)

## Findings

- **[severity: bug (claim the data contradicts)]** research/grayling_habitat.md:239-242 — "Only 10 sites reach the small
  and mid-sized streams …, none with an electrofishing effort, and they fall in the classes … and none carries an
  effort the tuning reads." Round 3's F1 fix appended "and none carries an effort the tuning reads" but left "none with
  an electrofishing effort" in the same sentence, so it now says both. The first phrase is the claim round 3 measured
  false: population site 58721:179 (the log's "LHAF electrofishing 1", line 95) records one electrofishing pass of
  1,936 s over 225 m × 5 m (M5). Delete "none with an electrofishing effort,"; the appended clause carries the true
  statement. NEWS.md:3 and research:366-367 are already worded correctly.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (Terminating means enumerating every claim
    a diff makes; a fix that rewords around a claim leaves it standing)

- **[severity: bug (claim the data contradicts)]** research/grayling_habitat.md:366-368 — "The FISS workbook records
  (#281) add 10 grayling sites on those streams, …, and their large-river sites are presences with no absences beside
  them." Round 3's F2 named this line, and its fix reached NEWS and research:246-247 ("which the forms do hold") but not
  this sentence, whose subject is still the workbook records. The records hold large-river absences: 1,567 of the 1,771
  boat-electrofishing sites in the Step 2 forms have no grayling row (M6). What lacks absences is this count, built from
  0250's kept rows. The closing paragraph now contradicts the corrected one 120 lines above.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile (stated reason the code does not support)]** scripts/0250-fiss-evidence.R:36-38 and
  scripts/README.md:532-534 — "a group there would send GR through 0240's and 0310's size classing, which has no GR
  breaks". True of 0240, which sends every non-NA group to `knw_size_class()` (0240:173-176) and would stop. Not true
  of 0310: its `knw_fdis_species()` classes only the groups the breaks tile (R/fdis_species.R:99-104, "class only tiled
  species' fish (#57)"), so a GR group there leaves GR fish unclassed, with no error. The decision stands on its other
  reasons (the codes table is a pinned source of `method.rds`, M8, and 0240 would refuse), but the sentence states a
  second consumer's behaviour that the code does not have; the plan's gate note ("knw_fdis_species() (0310), which need
  GR length breaks") carries the same premise. Name 0240 only, or say what a GR group would change in 0310.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness" (diff the two callers' contracts
    rather than assuming the sibling behaves alike)

- **[severity: fragile (narrower artifact stated as the source)]** research/grayling_habitat.md:230-231 — "They [the
  workbooks] hold 388 sites where grayling were caught, 1,100 fish, in 23 reports". 388 is the sites 0250 kept after
  its FDIS dedupe (M1). The workbooks hold 1,113 sites with a grayling record; the other 725 (703 `EF`, 20
  `electrofishing`, 1 boat, 1 `RS`) are mostly the FDIS-survey sites whose grayling 0250 dropped (M3). The next
  sentence adds the 1,544 FDIS-duplicate fish, but not their sites, so a reader takes 388 as the workbooks' total.
  Say "388 sites not already in FDIS" (or give 1,113 beside it).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (the mechanism rounds 1-3 converged on)

- **[severity: fragile (claim finer than the class that supports it)]** research/grayling_habitat.md:241 — "(eight under
  3.49 % gradient". The eight are the sites in classes up to "2.49-3.49 %", which `grayling_classes.R` makes
  upper-inclusive (`cut(right = TRUE)`), so the table supports "at or under 3.49 %". Link's segment gradients are
  rounded to 4 decimals and 41 published FDIS visits sit at exactly 0.0349 (M7), so the one workbook site in that class
  can be at the limit; the per-site value is in the database, not in any committed artifact. Write "at or under 3.49 %"
  (link's rearing limit is `<=`, research:11).
  - **Rule:** code-check.md "A proxy is not the property" (a sentence describing a figure is a claim about the criterion
    the figure only stands in for)

index, diff and changed files read from file
