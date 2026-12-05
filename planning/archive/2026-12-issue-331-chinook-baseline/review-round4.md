# Review round 4 (#331): the enumeration

## Checklist read

- `code-check-python.md`: read in full (the diff runs no Python; nothing applies).
- `code-check.md`: the index, and under `## Mechanisms` the prose of "A guard that fails toward pass", "A guard's
  scope, escape hatches, and remedies" and "One fact derived twice" (the mechanism this round enumerates: one fact
  with several copies); the other Mechanisms H3s by their index lines.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: by heading, from the index; the diff's code is
  three `test_that()` blocks in `tests/testthat/test-baselines-register.R` (checked against `R/baselines_register.R`'s
  messages at lines 92 and 122 and its `.knw_baselines_stages` / `.knw_baselines_parts`), so "`expect_match(x, ...,
  all = FALSE)` passes silently on `character(0)`" and "A `skip_if_not()` skips only its own `test_that()` block" were
  the sections read; neither fires (each `expect_match` pastes the messages into one string, and the skips sit in
  the blocks they guard).
- index, diff and changed files read from file.

Evidence was taken from: `data/tune/CH_rear_tune.csv` (minimal) and the same file at `5500b94a` (#92's), read in R;
`data/tune/parameter_sets/ch_spawn_scores.csv` (common, stream, lines_all); `data/ch_mad_use.csv`;
`data/literature_evidence.csv` and `data/ip_model_registry.csv` by data row; the logs
`scripts/logs/habitat/20261205_*`; link's `configs/{default,bcfishpass,default_tuned}` at `v0.104.0`-`v0.106.0`;
`R/tune_grid.R`; the PDF text extracts of the cited keys; `gh issue view` of link#588, link#389, link#343, #331,
#139, #137 (2026-12-05).

## Enumeration

`HL` = `research/habitat_literature.md`, `BA` = `research/baseline_anchoring.md`, `BR` = `inst/method/baselines.csv`.

| where | claim | evidence | verdict |
|---|---|---|---|
| HL:3-4 header | "Chinook's baselines" verified 2026-12-05, issue #331 | commits on the branch | holds |
| HL:8-9 header | the 2026-12-05 `0280` run after the corrections found the same (1,244 quotes, 7 abstract, 60 `none`) | `20261205_literature_verify.csv`: 783 text + 337 table + 117 ocr + 7 abstract = 1,244, 60 `none_row`; committed with the last data change (`f58e8d3c`) | holds |
| HL:9-10 header | the retune's logs are `20261205_baseline_repick-CH_rear.*`, `20261205_tune_*-ch-*` | `scripts/logs/habitat/` | holds |
| HL:48 `rear_mad_min` row | 0.28 is Agrawal via Sheer p. 13, ocean-type fall-run, northern California coast; Woll 2015 0.5 for stream-type Mat-Su (row 412) | rows 120 (note, region), 412; Woll PDF p. 35 | holds |
| HL:62 | checked on link v0.106.0 and run `20261103_0838`, minimal network | CLAUDE.md (published run); repick log | holds |
| HL:64-65 | link's `default` gives chinook **six** numbers for where it rears and spawns | link `v0.106.0` default CH row also holds `rear_mad_max` 100 and the near-river trio (3 m³/s, 15 m, 1000 m), which HL:100 and HL:133-134 name | **fails** (quantifier) |
| HL:65-66 | bcfishpass's configuration in link holds the same six | `configs/bcfishpass` CH row: 0.0449, 4, 0.46, 0.0549, 1.5, 0.28 | holds |
| HL:66-67 | most trace to Rebellato Table 1, whose sources do not give them | rows 1, 4, 5, 67, 69, 117, 118 | holds |
| HL:69-73 | definitions of standing and purpose | `BR` columns | holds |
| HL:75-76 | each a register row "with every row ... it rests on" | `BR` `source` column | holds |
| HL:78 table header | column "what it rests on" | rearing gradient row lists rows 45, 37, 401, 57, 50 (6.5 % to 10 %), which `BR`'s note lists as "Against it"; rearing width row lists row 43 (no minimum) | **fails** (counter-evidence under "rests on") |
| HL:80 rear gradient | 5 % Interior Columbia (row 12), Mat-Su (row 40); 6.5-10 % elsewhere (45, 37, 401, 57, 50) | rows 12, 40 = 5; 45 = 6.5; 37, 401 = 7; 57 = 8; 50 = 10 | holds (values) |
| HL:81 rear width | 1.5 m placeholder; no source (rows 5, 69); smallest interior streams rate highest (row 43) | rows 5, 69 notes; Porter tree rows 42-44, 468-470: HIGH only at < 2.6 m, >= 3.25 % | holds |
| HL:82 rear MAD | 0.5 grounded, row 412; 0.28 ocean-type California (rows 118, 120) | rows 118, 120, 412 | holds |
| HL:83 spawn gradient | 1-4 % Bartz (row 239); 5 % Interior Columbia (row 11) | rows 11, 239 | holds |
| HL:84 spawn width | 4 m Busch (24), Woll 2017 (36); 3.6 m wetted Interior Columbia (16) | rows 16, 24, 36 | holds |
| HL:85 spawn MAD | borrowed; "no row gives a spawning MAD (row 117)" | row 117 gives 0.46 (Rebellato's uncited Table 1 value); row 301 (Bjorkstedt 2005) gives a spawning mean annual discharge, 50 m³/s, an upper breakpoint | **fails** (quantifier; meant "no source gives a spawning MAD minimum") |
| HL:87 | only the rearing MAD changes | `BR` CH rows vs link v0.106.0 | holds |
| HL:87-88 | 5 % held as 5.49 %, 4 % as 4.49 % | link CH row | holds |
| HL:88-89 | 0.5 is Woll's juvenile summer table; winter the same (417) | rows 412, 417; Woll pp. 39-40 | holds |
| HL:89-90 | Woll's chinook nearly all stream-type, a year in fresh water | Woll PDF p. 35 ("nearly all ... stream-type ... spending a year rearing in freshwater") | holds |
| HL:90 | 0.28 from an ocean-type fall-run model, northern California coast | row 120 note | holds |
| HL:90-91 | Woll's flows a regional regression on drainage area and precipitation; carried across flow models (#137) | Woll App. B p. 8 (Parks & Madison 1985: flow accumulation, precipitation); #137 measures source disagreement | holds |
| HL:91-93 | caught under 0.5 m³/s at 0.14-0.61 times the average class's rate; no register row cites it | `ch_mad_use.csv` mad_pick ch_caught rel_rate 0.142, 0.468, 0.607; `chinook_stream_size.md:33` (1 = average class); `BR` `source` cites only row 412 (its note names the file, per #331 gate answer 2) | holds |
| HL:95-98 | region = within 1 SE of best; pick fewest parts from start; a start moves no score or region | `R/tune_grid.R`; `20261205_tune_table_compare-ch-proposed-vs-control.txt` (0 differences) | holds |
| HL:98-102 | two starts, both without link's exception (1000 m of a large river, `rear_river_*`); grid counts parts from size and gradient alone | `R/tune_grid.R:9-14, 92-95`; link default `rear_river_*` 3, 15, 1000 | holds |
| HL:104-105 | every rule scores as before; picks read offline on minimal and #92's | compare logs; repick log | holds |
| HL:107-110 table | width pick best on both; flow 0.28: 25.7 (27.4) / 24.8 (26.9); 0.5: 7.6 (17.7) / 6.5 (17.5) | repick log; anchor-check csvs | holds |
| HL:112-113 | width start three parts from every one of the 102 region rules; tie to best score | minimal region: 102 rules, `departures` = 3 for all; #92's: 164, all 3 | holds |
| HL:113-114 | flow pick 0.28 to 0.5, nearer the best, one part (size) | anchor csvs `flow_moved_allowed_parts` = size | holds |
| HL:114-115 | every start outside the region: width 238 (95), flow 199 (85), ours 213 (84) | table: 238.28/94.96, 199.26/84.79, 213.40/84.23, `in_region` FALSE | holds |
| HL:115-117 | 102 region rules: MAD 0.1-1 (16 at 0.5), gradient 7-30 %, every one an exception, no start holds one | region: size_min 0.1..1, 16 at 0.5; grad 0.07..0.30; 0 without `exc_q` | holds |
| HL:117 | so the literature's floor is one the records admit | 16 region rules at 0.5 | holds |
| HL:117-118 | steers flow start's pick not width start's, because `default` sizes rearing by width | `R/tune_grid.R:89` (width where default has one) | holds |
| HL:118-119 | a MAD-sized `default` (link#389) takes the flow start's place and its floor chooses among region rules | link#389 open, "MAD in every group"; with a 0.5 start, the 16 rules at 0.5 sit two parts away, the rest three | holds |
| HL:119-121 | a pick from bcfishpass's values is the pick from `default`; example sets in `parameter_sets.md` | same six numbers; tuning reads `default` without exception | holds |
| HL:123-125 | #323's scores; 116 groups all four rule sets can draw; stream lines | `ch_spawn_scores.csv` common: groups 116, four non-ladder rules | holds |
| HL:125-126 | `default` captures 0.935 on 0.184 (0.752) | link_default 0.9354, 0.1836, 0.7518 | holds |
| HL:126 | same rule on 0.46 m³/s scores 0.761, level | `mad>=0.46\|g<=0.0449\|none` 0.7609, "level with" | holds |
| HL:126-127 | best keeps 0.46, lifts gradient to 30 % (0.775, better); level with default up to 11 % | `mad>=0.46\|g<=0.3` 0.7748 "better"; 0.46 ladder "level with" at 0.04-0.11, "better" from 0.13 | holds |
| HL:127-129 | known reaches are mapped reaches, not redds, so they do not show spawning above 7 % | `parameter_sets.md:243-245` (says where chinook spawn, not where not) | holds |
| HL:131-132 | not a change to link or the table; link decides (link#588); promotion its own decision | link#588 open | holds |
| HL:132-134 | does not settle the exception's size (3 m³/s, 15 m, 1000 m); a later #139 piece | link default; #139 body line 42 | holds |
| HL:134-136 | no size-matched use rate; #139 decided 2026-12-03; link's use rates cover BT, GR, KO, RB | #139 Decisions; #331 body | holds |
| HL:138 | each of the 42 rows a register row cites or names was read against its PDF | 42 distinct rows named or cited by the six CH `BR` rows (parsed) | holds |
| HL:138-139 | every quote verbatim on its page | verify log | holds |
| HL:140-141 | Woll 2015's chinook rows say stream-type (p. 35), as do its three chinook registry rows; notes put the regression and mapping in Appendix B | evidence rows 40, 41, 412-419, 436 `stream_type`; registry rows 55-57 `stream_type`; the only "Appendix A" left is row 412's note saying the main text calls it that (PDF p. 29) | holds |
| HL:142-143 | Porter's p. 67 rules (rows 42-44, 468-478) fitted on the Interior Freshwater Ecoregion's FDIS data (pp. 15-16) | Porter printed pp. 15-16 holds; but rows 101 and 108 are also Porter p. 67 CART rules (BT) and still say `region` "Thompson River drainage, BC", while row 474, the same BT tree, says Interior Freshwater Ecoregion | **fails** (copy missed; set incomplete) |
| HL:144-145 | Partridge & Platts' widths an average and a share; Gregersen 2 % is Tabor and Moore's central tendency in Lake Washington tributaries; 3.5 % the steepest reach sampled | P&P pp. 6, 9; Gregersen p. 25 and appendix ("highest gradient sampled at 3.54%"); its reference list holds Tabor & Moore 2018 on two Lake Washington tributaries | holds |
| HL:146-148 | Busch 7 % about chinook generally; Montgomery zone almost all < 1 %, wholly < 3 %; Sheer's Bartz table three classes only; C&H 3.8 m bankfull is steelhead's | rows 23, 28, 237, 239, 58; Montgomery p. 381; C&H Table C-2 | holds |
| BA:3-4 header | verified chinook 2026-12-05; #331 | branch | holds |
| BA:126-128 | on both readings the `default` pick is the best, so the width start chooses nothing; flow pick one part (size, 0.28 vs 0.75) | repick log; BA:36 defines "0 parts from the best: the start chose nothing" | holds |
| BA:128-130 | the proposed baseline changes only the rearing MAD, so moves only the flow start | dev log line 16 (width start unchanged) | holds |
| BA:130-131 | retuned START=register, DEV, every score the control's; repicked from saved tables | dev log lines 2, 9; compare log | holds |
| BA:133-136 table | 25.7 (27.4) → 7.6 (17.7); 24.8 (26.9) → 6.5 (17.5); size, both | repick log | holds |
| BA:138-139 | at 1.96 SE width picks unchanged; flow picks `mad>=0.5\|g<=0.0549\|Q10@D1000` (was `0.28\|...\|Q3`) and `mad>=0.5\|g<=0.0549\|Q3@D1000` (was 0.28) | repick log, `_196` columns | holds |
| BA:139-142 | every start far outside (238.3, SE 95.0; 213.4, SE 84.2), because every region rule has an exception and gradient >= 7 % and no start does | table; region query; `R/tune_grid.R` | holds |
| BA:142-144 | the floor brings the flow pick nearer; the part the start sets is the size floor, 0.5 vs 0.75 | anchor csvs | holds |
| `chinook_rearing_tuned.md`:23-26 | P&P juveniles > 1.6 km up only in three tributaries averaging > 5.5 m; 71 % in reaches > 9.1 m; Porter across the Interior Freshwater Ecoregion | P&P pp. 6, 9; Porter pp. 15-16 | holds |
| `chinook_rearing_tuned.md`:28-29 | Gregersen to 3.5 %, steepest sampled; cites Lake Washington non-natal streams < 2 % | Gregersen p. 25, appendix; reference list | holds |
| `coho_rearing_tuned.md`:22 | Porter from FDIS catch across the Interior Freshwater Ecoregion | Porter pp. 15-16; rows 471-473 | holds |
| `westslope_cutthroat_rearing_tuned.md`:23-24 | Thompson-region model fitted to catch across the Interior Freshwater Ecoregion (rows 79, 80) | Porter pp. 15-17; registry rows 79, 80 | holds |
| `ip_models.md`:8-11 | registry changed since 2026-10-01 only by #331; Woll CH rows stream-type; Woll notes Appendix B; Porter region Interior Freshwater Ecoregion | `git log --since=2026-10-01 -- data/ip_model_registry.csv`: only `1ce28254`, `f58e8d3c`; registry rows 55-62, 77-80 | holds |
| `ip_models.md`:32 | `porter2008` (Thompson; fitted on the Interior Freshwater Ecoregion) | Porter pp. 15-17 | holds |
| `ip_models.md`:126 | RB only in Porter 2008, juvenile O. mykiss mapped in the Thompson | registry row 80; Porter p. 15 | holds |
| `research/README.md`:15 | HL row: 0.5 from Woll in place of 0.28, other five kept | `BR` | holds |
| `research/README.md`:40 | BA row: pick unchanged, flow pick 0.28 → 0.5 | repick log | holds |
| `NEWS.md` bullet | six rows; 0.5 Woll stream-type in place of 0.28 ocean-type California; other five kept; 0.46 borrowed, no source gives it | `BR`; row 117 | holds |
| `NEWS.md` bullet | every row cited or named read against its PDF; 42 evidence and 12 registry rows corrected | diff: 42 and 12 changed lines | holds |
| `NEWS.md` bullet | Woll stream-type, Appendix B; Porter's rules fitted on the Interior Freshwater Ecoregion | as HL:140-143; rows 101 and 108 still say the Thompson | **fails** (same as HL:147-148) |
| `NEWS.md` bullet | pick does not move (width start equally far from every region rule, so best picked); flow pick 0.28 → 0.5, nearer; spawning changes nothing | region query; repick log; spawn scores | holds |
| `CLAUDE.md`:61-62 | register: one row per species × stage × part (grayling's and chinook's six each) | `BR`: 6 GR, 6 CH | holds |
| `CLAUDE.md`:63-64 | a cited row must match species, stage (overwintering is not rearing) and parameter; every row cited or named read first | `R/baselines_register.R:92`; test-baselines-register.R new block 3 | holds |
| `BR` CH rear_gradient_max note | 5 % Interior Columbia (12), Mat-Su (40; winter 416); 5.49 %; against: 7 % (37, 401), 8 % (57), 6.5 % (45), 10 % (50), no upper limit in BC's interior (42); Rebellato's 5 % uncited (4, 67) | rows as listed | holds |
| `BR` CH rear_channel_width_min note | no source for 1.5 (5, 69); smallest interior streams rate highest (43); 2 m (223), 3.6-3.7 m (17, 403); 71 % > 9.1 m in Idaho (53; 52 an average) | rows as listed | holds |
| `BR` CH rear_mad_min note | Mat-Su stream-type < 0.5 no potential (412; winter 417); 0.28 Agrawal fall-run ocean-type northern California (118, 120); regression not wet (#137); 0.14-0.61 | rows; `ch_mad_use.csv` | holds |
| `BR` CH spawn_gradient_max note | Bartz 1-4 % (239); 5 % Interior Columbia (11); 3 % Rebellato (1) and Montgomery (29); "redds under 1 % (rows 28, 31)"; 7 % (13, 21, 23, 61) | row 31 is redds < 1 %; row 28 is Montgomery's chinook zone (fish-use mapping, not redds), almost all under 1 % and 100 % under 3 %, as row 28's corrected note and HL:152 say | **fails** (row 28 is neither redds nor wholly under 1 %) |
| `BR` CH spawn_channel_width_min note | Busch <= 4 m bankfull (24); Woll 2017 < 4 m (36); 3.6 m wetted, 3.7 m bankfull (16, 15); 3-5 (25), 5 (237), 5.7 (58), 2 (217); HL reads it as a screen | rows; HL:45 | holds |
| `BR` CH spawn_mad_min note | bcfishpass's value in Rebellato Table 1 (117), none of five sources gives it; "No row gives a spawning MAD" | row 117 gives 0.46; row 301 gives a spawning MAD breakpoint of 50 m³/s | **fails** (as HL:85) |
| link#588 para 1-2 | rests on the literature checked (#331); 0.28's only source an ocean-type fall-run northern California model; same from v0.104.0 to v0.106.0 and in `configs/bcfishpass` | link tags v0.104.0-v0.106.0 CH rows identical; bcfishpass config | holds |
| link#588 table | six values, purposes, standings | `BR` | holds |
| link#588 rearing MAD bullet | Woll < 0.5 no summer or winter potential, nearly all stream-type; 0.28 Agrawal via Sheer; regression, not wet's; 0.14-0.61 | rows 412, 417, 120; Woll p. 35; `ch_mad_use.csv` | holds |
| link#588 "The rest" | gradients grounded (5 %, 4 %, held 5.49, 4.49), 4 m grounded; no source for 1.5 m or 0.46 | `BR` | holds |
| link#588 retune para | pick does not move; width start equidistant, best picked; flow 0.28 → 0.5 (7.6, SE 17.7; was 25.7, SE 27.4); every start outside because exception and gradient >= 7 %; MAD-sized default chooses (#389); spawning 0.46 at 4.49 % level | as HL rows above | holds |
| link#588 last line | "`default_tuned`'s minima are #343's" | link#343 is "Re-tune default_tuned's GR, RB and KO MAD minima"; `default_tuned`'s CH row (MAD 0.75, gradient 0.09) is the tuning's chinook pick, not #343's | **fails** (quantifier: all `default_tuned` minima vs #343's three species) |
| #331 struck 4th bullet | decided on #139 2026-12-03; link has no chinook use rate; nothing filed | #139 Decisions | holds |
| #331 Outcome | 0.5 proposed in link#588; other five kept; pick does not move; flow 0.28 → 0.5; write-up HL | as above | holds |
| #139 row #331 | 0.5 proposed (link#588), other five kept, pick does not move | as above | holds |
| #139 line 42 | chinook's rows filed as #331; the exception's own discharge (3 m³/s within 1000 m), which every rule in chinook's one-SE region carries, left to a later member | link default; region query (102 and 164 rules, all with an exception) | holds |

## Findings

- **[severity: bug]** `data/literature_evidence.csv` data rows 101 and 108 (file lines 102, 109); `research/habitat_literature.md:142-143`; `NEWS.md` bullet — The branch corrected Porter et al. 2008's p. 67 CART rules to "fitted on the Interior Freshwater Ecoregion" (rows 42-44, 468-478, registry rows 77-80, and the NEWS line "Porter et al.'s rules were fitted on the Interior Freshwater Ecoregion"), but rows 101 and 108 are the same p. 67 bull trout tree (quotes "If Bankfull Width >= 3.05m and Bankfull width <=3.35m and Gradient >= 9.75% Then" and "If Bankfull Width < 3.05m Then LOW", notes "CART on FDIS electrofishing CPUE") and still carry `region` "Thompson River drainage, BC", while row 474, the third branch of that tree, now says "Interior Freshwater Ecoregion, BC". The data file contradicts itself on one tree, and HL's bullet names the p. 67 set as rows 42-44 and 468-478, which omits them. This is the round-1 mechanism (another row of the same source) once more. Fix both rows' `region` to the corrected value and add 101 and 108 to HL's list; `research/bull_trout_tuned.md:72` cites those rows ("the Thompson HSI"), which reads as the model's area and can stay.
  - **Rule:** code-check.md, "One fact derived twice"
- **[severity: fragile]** `inst/method/baselines.csv` CH `spawn_gradient_max` note — "redds under 1 % (rows 28, 31)": row 31 (Roberge, Skagit redds) is redds under 1 %, but row 28 is Montgomery's chinook zone, a fish-use mapping, of which almost all (14 of 15 % of network length), not all, is under 1 % and all under 3 % (Montgomery p. 381). Row 28's own corrected note and `research/habitat_literature.md:146-147` say so; the register note, a copy of the same fact, was not updated.
  - **Rule:** code-check.md, "One fact derived twice"
- **[severity: fragile]** `inst/method/baselines.csv` CH `spawn_mad_min` note ("No row gives a spawning MAD") and `research/habitat_literature.md:85` ("no row gives a spawning MAD (row 117)") — false as written: row 117 gives 0.46 m³/s (Rebellato's uncited Table 1 value, the row both sentences cite) and row 301 (Bjorkstedt et al. 2005, ocean-type spawning) gives a mean annual discharge of 50 m³/s, an upper breakpoint. What holds is that no source gives a spawning MAD minimum (NEWS says "no source gives it", which holds).
  - **Rule:** none
- **[severity: fragile]** `research/habitat_literature.md:64-65` — "link's `default` gives chinook six numbers for where it rears and spawns": link v0.106.0's `default` CH row also bounds rearing with `rear_mad_max` 100 and the near-river exception (`rear_river_discharge_min` 3, `rear_river_channel_width_min` 15, `rear_river_distance_max` 1000), which the same section names at lines 100 and 133-134. The six are the ones the register covers, not all link gives.
  - **Rule:** none
- **[severity: fragile]** `research/habitat_literature.md:78-81` — the proposals table's last column is headed "what it rests on", but the rearing gradient row lists rows 45, 37, 401, 57 and 50 (6.5 % to 10 %), which the register row's note lists under "Against it", and the rearing width row lists row 43 (Porter implies no minimum width), evidence against any floor. A reader of the table takes the 6.5-10 % rows as support for 5.49 %.
  - **Rule:** none
- **[severity: fragile]** NewGraphEnvironment/link#588 body, last paragraph — "`default_tuned`'s minima are #343's": link#343 re-tunes `default_tuned`'s GR, RB and KO MAD minima; `default_tuned`'s CH row (MAD 0.75, gradient 0.09 at v0.106.0) is the tuning's chinook pick, not #343's, so the sentence claims all of `default_tuned`'s minima for an issue that covers three species. Name the species or the source of CH's.
  - **Rule:** none
