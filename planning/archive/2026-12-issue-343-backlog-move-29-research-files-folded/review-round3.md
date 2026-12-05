# Code-check round 3: #343 branch, the terminal enumeration

## Checklist read

- `index` (all headings and first sentences of the six convention files) read in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (14 sections, `|` rows skipped), read from file. The
  mechanism this round enumerates is "A guard's scope, escape hatches, and remedies" (its "Compression runs both ways"
  and time-qualifier paragraphs) and "One fact derived twice" (one column name carrying different populations).
- The diff (`diff3`), round 2's fix alone (`diff_round2fix`), round 1's (`diff_round1fix`) and the changed-file list
  (`changed3`); the three folded files at HEAD and at 054036c4 (`git show 054036c4:research/<file>`);
  `planning/active/review-round1.md` and `review-round2.md`'s scope from the brief.
- Sources opened for the verdicts: `scripts/logs/fdis/20261027_snap_candidate_check.txt`,
  `20261204_fdis_age_codes.txt`, `20261204_fdis_age_size_check.txt`, `20261119_fdis_load-place-false.log`,
  `20261204_fdis_load-place-false.log`; `scripts/logs/habitat/20261030_site_gradient_check.txt`,
  `20261019_tune_run.txt`, `20261019_compare.txt`; `data/compare/checks.csv`, `data/compare/floodplain.csv`,
  `data/thresholds.csv`, `data/tune/*_summary.csv`, `data/fdis_size_breaks.csv`; `research/minimal_network_tuning.md`,
  `field_gradient.md`, `discharge_resolution.md`; the `R/` lines the unkeyed-choices table names; `git log` of the
  #185 archive; the published evidence's `visits_link.csv` (`pick_source`, read-only, outside the repo tree).

Index, diff and changed files read from file.

## Enumeration

Every prose sentence (outside `|` rows and code fences) in the three folded files that carries a number, count,
percentage, version, run or build, or a quantifier, and every table the fold built or merged. "pre" = the 054036c4
text. Verdicts: holds / **wrong**.

### research/fdis_export.md

| line | claim (abbreviated) | source | verdict |
|---|---|---|---|
| 3-11 | header: verified 2026-12-05, issues incl. #266 (fold), logs named, v2 published, v3 built not uploaded | gh #266 title; logs exist; CLAUDE.md | holds |
| 15 | 62,892 passes on 53,018 site visits | pre 45, 55 | holds |
| 16 | 51,587 visits remain, 45,529 placed on link's segments | pre 178, 357 | holds |
| 18 | 7.0 % of fish counted carry a code that reads as an age | age_size_check §3 (kept visits) | holds (body L83 carries the scope) |
| 19 | rank 0.678 against link's published segment gradient | minimal_network_tuning.md:198 (16,279 stream-branch visits) | holds |
| 19-20 | 0.90 between two readings at one site | pre 369 | holds |
| 24-28 | exported 2020-11-16, 2022-03-22; no use terms; moved 2026-09-26; public 2026-10-16 | pre 13-19 | holds |
| 32 | checked 2026-11-01 | pre header | holds |
| 37-40 | manifest names rows, checksum, script, source CSV, commit; v1 predates #35, once per copy; v3 not uploaded | pre 28-33; CLAUDE.md | holds |
| 41 | both prefixes read without credentials; bucket does not list | pre 34-36 | holds |
| 56-57 | 0 of 326,388 missing; 2022 adds 15,219 | pre 51-53 | holds |
| 58 | 19,669 of 19,817 detail keys; habitat covers 23,254 of the 62,892 passes | pre 54 ("visits", i.e. `visits.csv` rows, pass grain) | holds |
| 59-60 | 47,270 of the 53,018 visits one pass, rest 2-8, up to 8x | pre 55-57 | holds |
| 62-64 | 61,388 passes, 73,567 rows; 35,642 / 25,279 / 467 | 20261119 log; pre 61-63 | holds |
| 64-65 | each kept visit's passes number `n_pass` and sum to its time and area | pre 64 | holds |
| 65-66 | 885 catches have no pass row because their KEY has no `visits.csv` row, **so** they are in no visit table | pre 64-67; 20261204 log line 7: "catch rows on a site visit with no visits.csv row" | **wrong** (F4) |
| 66-67 | 161 sum above `n_caught`; workbook passes stay summed (#333) | 20261204 log line 5 | holds |
| 71 | measured 2026-12-04 (#245) | pre 73 | holds |
| 73 | 66,015 and 75,273 rows | pre 79 | holds |
| 74 | stops unless each sums over ages to its sibling's counted number | pre 77 | holds |
| 77 | 126 distinct age codes in the export | age_codes log line 6 (counts + 2022 fish files) | holds |
| 78-80 | whole years, range, set, open, stage, unreadable, unknown; letters never guessed | pre 84-87 | holds |
| 80-81 | ages 9 to 25 mostly suckers, MW, char (226 of 267 fish) | pre 87 "in the fish files"; age_codes log (267 measured rows; 14 more counted fish at age 14 in counts.csv) | **wrong**, scope widened (F6) |
| 81 | 27-30, 58, 59 sit on small fish | fish.rds: RB 79 and 149 mm, sculpins 41-68 mm, MW 175 mm | holds |
| 83-84 | kept visits, sentinels excluded: 978,820; 25.1 %, 7.0 %, 74.9 % | age_size_check §3 | holds |
| 84-85 | 11.2 % in the 1990s to 4.3 % in the 2010s | §3 by decade | holds |
| 85-86 | RB 15.1, CO 12.0, CH 7.5; under 2 % of five named species | pre 95-96 (round 1 fix) | holds |
| 88-89 | measured char with a single-year age; classes from `fdis_size_breaks.csv` | age_size_check §1 | holds |
| 91-96 | size-class table (built by the fold): fry 1,310 / 1,164; juvenile 1,457 (35, 584, 509, 329); subadult 406 / 289; adult 356 / 355 | §1 rows char fry..adult, summed over age 0-3+ | holds |
| 98 | 1,977 of the 2,123 fry-class char with a single-year age are age 0 | §2b char fry (1977+135+11+0) | holds (round 2 fix) |
| 99 | 51 of 54 measured CH with a single-year age are age 0 | §1 CH (23+28 of 54) | holds |
| 99-100 | 646 CH and 4,667 char count rows with both bounds in one class | §2 | holds |
| 100-101 | no age from a length, no class from an age code | pre 111-112 | holds |
| 105-111 | units; 25,692 values median 3, p95 22, max 990; 25,835 values, 2.2, 24 | pre 116-123 | holds |
| 115 | every no-data encoding declared once in `0230` | pre 127 | holds |
| 130 | 4,770 no fished length; 1,084 no UTM; years 0200 ... 2029 | pre 147-150 | holds |
| 131 | 644 habitat rows | pre 143 | holds |
| 135 | measured 2026-10-17; two to four ids | pre 155, 176 | holds |
| 140 | copies differ in time in 33 groups | pre 160 | holds |
| 141-143 | every member own id; 65 groups and 13 stay separate | pre 161-164 | holds |
| 145-146 | 94 of the 95 groups, the higher id | pre 166-167 | holds |
| 146-147 | 5 pairs; `0230` stops if any would be lost | pre 168-170 | holds |
| 148-149 | 1,308 groups; 1,431 dropped (623, 623, 185); 3,591 rows; 9,597 of 990,606; 51,587 remain | pre 176-178 | holds |
| 149-150 | one copy gives up 78 rows, 3 maturity-coded fish **and 1 species** | pre 172-174: "1 species measured only on a dropped copy" | **wrong** (F5) |
| 151 | no other visit column holds a value only on a dropped copy | pre 174-175 | holds |
| 155-157 | built 2026-10-27; snapped twice within 500 m | pre 192-194 | holds |
| 160-161 | of the 10,889 visits whose code the crosswalk knows, 4,045 one key, rest two or more (388 > 20) | snap_candidate_check.txt 37, 46 (sums to 10,889) | holds (round 2 fix) |
| 164 | none within 500 m: dropped as a mismatch | pre 204-205 | holds |
| 166-168 | 200 m / 500 m limits; none of the three line kinds on link's segments | pre 207-210 | holds |
| 169 | all 13 visits nearest 1425 placed on it, 12 kept | pre 214-215 (final build) | holds |
| 171-172 | probe on the 2026-10-17 placement, snap excluded 1425; partitions 50,550 | pre 218-220 | holds |
| 184-185 | median 135-151 m; 92 % against 93 % within 25 m, 186 checked | pre 234-236 | holds |
| 185-186 | the 29 ties lie between two different streams | pre 280-282 | holds |
| 188-191 | the rule set before the run (radius; under one in three; step down if region moves) | pre 239-243 | holds |
| 201 | unconfirmed limit 200 m; clears by 0.1 point | pre 253 | holds |
| 201-203 | neither stepped down; regions 51 to 244 rules; CH's pick moves, 200/200 outside 500/500; BT same in all six | pre 253-260 | holds |
| 203-204 | 56 moved picks under 25 m and 200-500 m from the coded one | pre 262-263 | holds |
| 206 | ledgers of 2026-10-22 and 2026-10-27, one schema and flow load | pre 265-266 | holds |
| 216 | 10,210 confirmed, 748 moved | pre 276-277 | holds |
| 222-226 | measured 2026-11-20; span on `fdis_sites` since #231; 375,962 records, newest 2026-10-10 | pre 284-290, 309 | holds |
| 228-229 | 24,163 of 60,098 (40.2 %); 34,372 unmatched (508 a dropped copy) | pre 292-294 | holds |
| 230-231 | 14,056 (58.2 %) own UTM; the 13,218 on the blue line all within 5 m | pre 297-298 | holds |
| 231-233 | rest median 13 m (p90 80 m); 81 / 9 / 6 / 2 / 2 % | pre 299-301 (round 2 fix) | holds |
| 235-237 | 19,349 visits; median 100 m (38, 200; p90 800; 1,799 no length); 338 past the top | pre 304-306 | holds |
| 237 | `discharge_resolution.md` weighs it (was #137) | discharge_resolution.md header: #137 | holds |
| 242-243 | first read 2026-09-26, counts after #35, thresholds of that date | pre 339-341 | holds |
| 251 | 2 CH >= 150 mm in the whole export | pre 349 | holds |
| 251-252 | a third of SP/ST char are 80-200 mm | pre 350 | holds |
| 252-254 | 3,637 sites, log r 0.54; FIELD widths are these sites | pre 351 | holds |
| 256-260 | every published limit is on the segment gradient; RISC 2008 p. 13; 16,279 visits | pre 356-372 | holds |
| 262-266 | gradient table (copied) | pre 376-380 | holds |
| 268-269 | p90 error 9.3 against 13.0; why #92 moved to it | pre 383-386 | holds |
| 269-270 | best on 50-250 m and orders 2-4 (0.70-0.73), **worst on segments of 10 m or less (0.53)** | pre 389-391 "and on orders 5 and 6"; site_gradient_check.txt 77-80: orders 5, 6 rank 0.495, 0.466 | **wrong** (F3) |
| 271-273 | share of each species' **scored visits**: CH 6.4 % of 2,453; BT 0.8 % of 4,427; WCT 0.7 % of 461; CO, GR; BT spawning 8.5 % **of 5,660 BT visits passing every filter but** spawner and groups | pre 393-398 ("scored visits that carry a measured gradient"; "11,805 visits, 5,660 with a measured gradient"); site_gradient_check.txt 220-224 (CH 4,858 scored, 2,453 measured) | **wrong** (F2) |
| 274 | within one step 33 to 42 % flip | pre 398-399 | holds |
| 276-277 | caught flips less: CH 4.1/6.5, CO 18.1/27.4, GR 2.2/15.0 | pre 409-410 | holds |
| 278 | `minimal_network_tuning.md` reruns it | pre 410 (#120) | holds |
| 279-280 | 55 visits negative, all on excluded edge types; rule_in fails, curve and grade clamp | pre 412-417 | holds |
| 282 | no rule's gradient changes | pre 419 | holds |
| 283-286 | spec: #92's evidence build `1bd35829 …`; 29,335 visits; tracked `n_visits`; `<=` | pre 426-431; round 1 fix | holds |
| 301-303 | value at the pass where measured; EF only; biases against rivers, lakes, adult chinook | pre 326-337 | holds |
| 307-312 | five groups; 45 of 68 reports >= 90 %; Peace 2012-2016; none postdates 2020 | pre 437-443 | holds |

fdis_export.md: 82 entries, 77 hold, 5 wrong.

### research/habitat_thresholds_tuned.md

| line | claim (abbreviated) | source | verdict |
|---|---|---|---|
| 3-6 | verified 2026-12-05; issues; supersedes #28, #33, #52, #54; link#346 | pre 3-17; gh #267 | holds |
| 8-11 | published run's logs; "the key tables ... are its own (not `floodplain.csv` or the subdirectories)" | logs exist; `git ls-files`: the only other top-level file is `floodplain.csv` | holds (round 2 fix) |
| 12-13 | #145's, #92's, #73's/#65's/#57's log globs | each glob matches (`/bin/ls`) | holds |
| 14-16 | Parquet sets still #73's, published 2026-10-25 | pre 33-36 | holds |
| 19-22 | species files hold #73's reading; this file current where they differ | pre 42-47 | holds |
| 27-28 | keeps every version within one SE, closest to `default`, not among them for any species | summaries `default_in_region` | holds |
| 29 | minimal network does not cut where fish were caught | pre 56-57 | holds |
| 29-31 | less for four of six rearing keys (3 % to 43 %), more GR 11 %, WCT 18 %, two thirds more BT spawning | km table | holds |
| 32-33 | grade only where it beats no rule; CO and WCT no grade | summaries | holds |
| 38-41 | `fresh_default_minimal`, link#441, run `20261102_203300-60ab009d`, link 0.78.1; wet 2026-10-24; run `20261103_0838`; promoted 2026-11-13 | pre 142-148 | holds |
| 42-43 | 3.4 % against 3.0 % | pre 146 | holds |
| 45-56 | published table (copied) | pre 158-170 | holds |
| 58 | `default` outside every region; GR narrowest 1.22 SEs | pre 177 | holds |
| 58-59 | each key scores the same visits as #145's | pre 148-149 | holds |
| 59-61 | three moves inside #145's region; BT rearing's is not | pre 171-175 | holds |
| 61-62 | Atlas-line gradient: all seven repeat #145's sensitivity picks | pre 176 | holds |
| 63 | most keys size by flow rather than `default`'s 1.5 m width | table: 5 of 7 MAD; compare log `channel_width BETWEEN 1.5` | holds |
| 64 | where a region holds both, the exception is a tie-break | pre 367-369 (conditional) | holds |
| 64-65 | ST and BT spawning thin; WCT 6 groups underpowered | pre 370-372 | holds |
| 68-76 | nested-selection table (built by the fold) | pre 178-182; summaries | holds |
| 78-79 | GR, ST, WCT choosing worse than `default`, as on #145's | pre 179-180 | holds |
| 83-86 | sources of the one-SE rule; Chen & Yang; 100 %; Bengio & Grandvalet; Bates et al. | pre 405-408 | holds |
| 86 | fixed before the run (#79) and kept | pre 403-408 | holds |
| 87-89 | `knw_tune_repick()`; `rule_recommended_196`, `_flow_196` | pre 197-198 | holds |
| 91-99 | 1.96 table (copied) | pre 186-194 | holds |
| 101 | four of seven keep `default`, each region most of the grid | table (6,759/7,095 ... 7,215/7,224) | holds |
| 102-104 | CH moves to 5.49 % with MAD 1 and the same exception; BT rearing keeps `default`'s limit, lower floor; CO to width and limit, nearer exception | table | holds (round 2 fix) |
| 104-105 | `rule_196`, `holds_196` | pre 432-433 | holds |
| 109-110 | gate on the curve's own visits; grade log glob | pre 200-205; glob matches | holds |
| 112-120 | grades table (built by the fold) | summaries `dev_curve`, `null_heldout_curve` | holds |
| 124-125 | every group the habitat table covers; `door`, link's `stream` | pre 209-210 | holds |
| 127-135 | km table (copied) | pre 212-220 | holds |
| 137-138 | km are the minimal network's; CH loses 1,042 km (link#462) | pre 151-153 | holds |
| 140-143 | checks: what each column measures; consistency not a test; ratio rewards drawing less | pre 321-330 | holds |
| 145-153 | checks table (built by the fold) | `data/compare/checks.csv` recomputed (n_detect / n; lift) | holds |
| 158 | #28 and #54 on the 55 groups link had run | pre 73-74 | holds |
| 165 | 51,587 visits, 45,529 kept | pre 81 | holds |
| 167-168 | 29 % FDIS's own for the twelve codes link modelled on #92's build (64,735 of 225,153) | pre 87 (round 1 fix) | holds |
| 170-171 | `pick` routed on 86.7 % of kept visits, balance 13.3 % | pre 91-92; published evidence `visits_link.csv` (md5 c746c582) re-read: 86.7 / 13.3 | holds |
| 172-173 | walks to 1-50 m³/s, ending at the bank | pre 96-97 | holds |
| 174 | workbooks add 871 sites, 92 with EF effort | pre 98-99 | holds |
| 179-181 | Al chose it 2026-10-27 (#92) after two measurements on the full network of that date | pre 103-108 | holds |
| 184-185 | stream branch 29,335; 86.2 % against 10.2 %; 113 m and 305 m | pre 113-114 | holds |
| 186-187 | gap 0.0083 either way; smaller where present for CO, GR, ST, WCT | pre 117-121 | holds |
| 187-188 | why the published run is on the minimal network; 3.4 % and 3.0 % | pre 56-57, 144-146 | holds |
| 189-190 | 9,997,708 segments; 0.99-1.03 | pre 125-126 | holds |
| 194-197 | method article; `settings.csv`; `0320`'s header | pre 133-137 | holds |
| 201 | each run scored the same visits from #92 on | pre 148-149, 234 | holds |
| 203-212 | "How the picks moved" table (built by the fold): #92's, #145's, published picks and km | pre 251-258, 304-310, 343-345, 485-492; published table | holds |
| 214-217 | #92: link 0.66.0's network, `fresh_default_20261017`, wet 2026-10-19; compared against 0.68.3's `default`; six passed; CO and WCT withheld on every run since | CLAUDE.md; pre 448-454, 480 (round 2 fix) | holds |
| 218-220 | #145: link 0.78.2, wet 2026-10-24; three picks outside #92's region; BT spawning withheld by 0.5; RB retired, rule in git | pre 232-243, 263-267, 290-295 | holds |
| 221-222 | accessible km match #145's within 2 km | pre 229 | holds |
| 224-227 | #92's `change.csv` in git history; 61,172 of 69,699; 24,250 of 30,477; 21,562 of 24,556; gains; under 1,400 km | pre 495-507 (round 1 fix) | holds |
| 227-228 | CH's graded km rose though its km fell | pre 508-510 | holds |
| 228-230 | since #112 `free` and `door_wetland` figures are #92's | pre 485-487 | holds |
| 232 | floodplain: #65's run, **on picks no row now holds** | 20261019_compare.txt 10, 18 (tuned `mad>=0.35\|g<=0.1049\|none`, `mad>=0.75\|g<=0.09\|Q3@D1000`); `data/thresholds.csv` (the same two rules published) | **wrong** (F1) |
| 232-233 | `floodplain.csv` keeps its rows but RB's, removed by #145 | `floodplain.csv` species list (no RB) | holds (round 1 fix) |
| 234-235 | 30 m cells, nearest segment, catalog groups | pre 547-551 | holds |
| 235-236 | fell less than the km for BT rearing, CO, RB, ST, WCT | pre 564-566 | holds |
| 238-247 | floodplain table (merged: ha from pre 553-562, km change from pre 564-567) | pre | holds |
| 251-252 | spawning response for char only; river polygons, wetlands, lakes keep `default` | pre 574-575 | holds |
| 255-257 | ST 90 / 11, WCT 6; CO and WCT no grade | pre 578-580 | holds |
| 257-258 | #73's steelhead measurement not repeated | pre 581-583 | holds |
| 260-262 | #73's grades: 43,497 of 224,459; 31,542; 9,684 of 147,668; 24-36 % (#65) | pre 586-591 | holds (carried in run context) |
| 263-264 | reference over the stream branch; 66-89 %; 1.4 to 4 times | pre 593-595 | holds |
| 266-267 | BULK, 2,460 starts, 0 differ | pre 601-602 | holds |
| 267-268 | positive on 67 % of found starts, median 31.8 m, largest 599 m | pre 603-604; walk_bank_check (round 1 fix) | holds |
| 268-269 | within 1 m on an earlier run's grades: 53,897, 51,257 | pre 605-607 (round 1 fix) | holds |
| 270-271 | width rules (GR, BT spawning) leave out unmeasured first-order streams | published rules (width for GR and BT spawning); pre 523-525 (round 1 fix) | holds |
| 272-273 | every grade table records run and load; `0325` refuses | CLAUDE.md | holds |
| 274-275 | gate on `streams_access`; ledgered per run | pre 616-617 | holds |
| 276-278 | `default` regenerated; `stored_vs_default_differ_km` | pre 622-626 | holds |

habitat_thresholds_tuned.md: 72 entries, 71 hold, 1 wrong.

### research/bayesian_alignment.md

| line | claim (abbreviated) | source | verdict |
|---|---|---|---|
| 3-9 | verified 2026-12-05; gate figures the minimal run's, read 2026-11-14; #185, #263, #95, #186, #203, #93, #204; check log glob | pre 3-6; gh titles; logs exist | holds |
| 17-21 | grid; region; pick nearest `default`; curve grades every segment unless no better than no rule | pre 16-21 | holds |
| 23-26 | ch. 7 core; SE of a difference; near-ties kept; prior at BDA3's scale; curve pools | pre 29-34 | holds |
| 28-31 | fixed intercept refit on own visits; within-group question; penalty, pick and range | pre 36-41 | holds |
| 33-36 | two changes; neither moves a pick; guard (#203); third answered by #120 | pre 43-49 | holds |
| 36-37 | 66 of the 111 groups | pre 47; CH summary 111 / 45 | holds |
| 49-51 | folds of whole groups; coefficients from other folds; refit intercept; summed deviance | pre 68-71 | holds |
| 51-52 | strict form for new clusters (p. 428); book predicts from the population | pre 75-77 | holds |
| 53 | plug-in where lppd averages (BDA3 p. 174) | pre 78-79 | holds |
| 54-55 | optimistic by about one parameter per group **for every rule alike** | pre 82-84 "about the same for every rule (derived here; BDA3 notes that the effective number of parameters itself varies with the data, p. 174)" | **wrong**, hardened (F8) |
| 67-69 | √(groups) × sd; `sqrt(n*var(diff))` p. 228; each score's SE understates (p. 227); 6 and 11 groups | pre 103-105; WCT 6, ST 11 groups_both (round 2 fix) | holds |
| 69-71 | one-SE width neither book sets; pick a preference; #141 | pre 105-110 | holds |
| 76-77 | nested check not nested; "another level" p. 182 | pre 115-117 | holds |
| 78-79 | bootstrap refits nothing | pre 119-121 | holds |
| 83 | regularising prior slows learning (p. 214) | pre 127-129 | holds |
| 88-90 | SD 2.5 cloglog, ridge and `paraPen`; rule, effort, group none; hazard ratios past a hundred million (#84) | pre 135-143 | holds |
| 94 | BDA3 default scale 2.5 (p. 416) | pre 147 | holds |
| 98-101 | dummies differ by 1; 2.5·√2; centring; family, link, scope (p. 416) | pre 151-156 | holds |
| 105-107 | fallback out of reach of penalised terms; only an aliased unpenalised column | pre 137-140 | holds |
| 115 | amnesiac (p. 399); pooling helps small groups (p. 413) | pre 170-172 | holds |
| 116-118 | drops one-outcome groups; CH 45 of 111, ST 11 of 78, WCT 6 of 14 | summaries `groups`, `groups_both` | holds |
| 119-121 | curve pools by REML on the reduced groups; dropped groups, most for the thinnest keys | pre 180-187 | holds |
| 125-127 | average or marginal (pp. 428-429); grade excludes group, median effort, commonest set, latest era, 95th percentile | pre 191-198 | holds |
| 128-129 | no score tests the between-group part | pre 202-203 | holds |
| 133-137 | point comparison, tie withholds; P-splines p. 490, ridge p. 118; two lean toward publishing; withholds two of seven (CO, WCT) | pre 207-217; summaries | holds |
| 145-148 | log(area) free; coefficient of one = constant chance per m² (derived); not tested | pre 225-235 | holds |
| 154-157 | response caught or not; occupancy named p. 499; repeat-surveys file is duplicate loads | pre 247-254 | holds |
| 165-167 | BDA3 p. 198; nuisance terms (p. 183); three arrows | pre 260-266 | holds |
| 167-170 | `access_bt = 2` never a predictor; minimal network since 2026-11-13 (#120, #70) | pre 266-270 | holds |
| 170-171 | blocked absences left out, drops recorded zeros only | pre 270-273 | holds |
| 175-179 | blocking code mostly a loose name; p. 503; access before overrides; range a fixed table | pre 277-288 | holds |
| 183 | every input an estimate; walk capped at 50 km | pre 292-293 | holds |
| 188-189 | drops the worst, carries the rest as exact | pre 297-298 | holds |
| 193-194 | one row per step of `pipeline.csv` | pre | holds |
| 196-312 | the three tables | unchanged but the unkeyed choices' line numbers; each `R/` line re-read and holds its code | holds |
| 289-290 | check fails when the line no longer holds its code or the code appears elsewhere | pre 397-398 | holds |
| 319-324 | #203; none moves a pick; 55.3; BT spawning 0.56, GR 14.4; minimal run 3.4 and 16.2 | pre 426-432; summaries (403.85 − 400.43; 822.64 − 806.41) | holds |
| 325-331 | #70; #186's terms; #204's article | pre 433-444 | holds |
| 335-342 | fits nothing; MacKenzie, Wood not in the store; unquoted pages not checked; check scope | pre 446-454 | holds |
| 346-347 | a second reader audited every row **over three rounds (2026-11-12 to 2026-11-14)**, ending on an enumeration | pre 458, 482-483 ("(2026-11-12)"); `git log`: meaning audit rounds 1-3 committed 2026-11-12 00:08-00:26 -0700; the 2026-11-13/14 commits are #204's article review | **wrong** (F7) |
| 347-350 | pages re-read (union of rounds 1-3) | pre 466-483 | holds |

bayesian_alignment.md: 41 entries, 39 hold, 2 wrong.

**Total: 195 entries; 187 hold, 8 wrong (8 findings; F2 covers two denominators in one sentence).**

## Findings

- **[medium]** research/habitat_thresholds_tuned.md:232 — "**Floodplain** (#65's run of 2026-10-19, on picks no row
  now holds; …)". False for two rows. #65's comparison drew BT rearing's tuned habitat on `mad>=0.35|g<=0.1049|none` and
  CH rearing's on `mad>=0.75|g<=0.09|Q3@D1000` (`scripts/logs/habitat/20261019_compare.txt` lines 10 and 18), and those
  are exactly the published rules (`data/thresholds.csv`; the table at line 47 and 49). The phrase descends from the
  pre-fold "#92's picks differ from #65's for every key, so no row describes the recommended rule", true only in #92's
  run; moved into present tense it is now wrong. The floodplain rows are on #65's build, so the honest form is "#65's
  run, on its picks (BT and CH rearing's are the published rules, read on an earlier build; the others are not)".
  (Inside round 1 fix: yes in place: round 1 rewrote this parenthetical and kept the phrase, which the fold wrote.)
  **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a "then" statement re-pointed to the present;
  compression dropped its time qualifier)

- **[medium]** research/fdis_export.md:271-273 — the "At the limits" bullet gives the wrong denominators. "The share of
  each species' scored visits … CH rearing at 11 %, 6.4 % of 2,453": CH rearing scores 4,858 visits; 2,453 of them carry
  a measured gradient (`scripts/logs/habitat/20261030_site_gradient_check.txt` lines 220-224, the same 4,858 that
  `habitat_thresholds_tuned.md:49` prints). And "BT spawning at 13 %, 8.5 % (of 5,660 BT visits passing every filter
  but the spawner and group ones)": 11,805 visits pass those filters, and 5,660 of them carry a measured gradient
  (log line 223; pre-fold 396-397, "11,805 visits, 5,660 with a measured gradient"). The fold dropped "that carry a
  measured gradient" from both. Fix: "each species' scored visits with a measured gradient" and "of the 5,660 measured
  among the BT visits passing …" (about +6 words). (Inside round 1/2 fix: no.)
  **Rule:** code-check.md "One fact derived twice" (one label carrying two populations) and "A guard's scope, escape
  hatches, and remedies" (compression)

- **[low]** research/fdis_export.md:269-270 — "Agreement is best on segments 50 to 250 m long and orders 2 to 4 (rank
  r 0.70 to 0.73), worst on segments of 10 m or less (0.53)". The pre-fold text also named orders 5 and 6 as worst, and
  they rank lower than 0.53: 0.495 and 0.466 (`20261030_site_gradient_check.txt` lines 77-80). With the sentence
  pairing lengths and orders, "worst … (0.53)" now reads as the lowest agreement of either. Fix: "worst on segments of
  10 m or less (0.53) and orders 5 and 6 (0.47-0.50)" (+6 words). (Inside round 1/2 fix: no.)
  **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[low]** research/fdis_export.md:65-66 — "885 visit × species catches have no pass row because their `KEY` has no
  `visits.csv` row, so they are in no visit table either". A pass KEY with no `visits.csv` row does not imply its site
  visit has none; the measured fact that carries the "so" is that none of their site visits has any `visits.csv` row
  (pre-fold 65-67; `scripts/logs/fdis/20261204_fdis_load-place-false.log` line 7, "catch rows on a site visit with no
  visits.csv row … 885"). The conclusion is true; the stated reason is not the one measured. Fix: "…because no pass of
  their site visit has a `visits.csv` row, so…" (about +3 words). (Inside round 1/2 fix: no.)
  **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a sentence that gained a causal link)

- **[low]** research/fdis_export.md:149-150 — "One copy gives up 78 measured fish rows …, 3 maturity-coded fish and 1
  species". Pre-fold: "1 species measured only on a dropped copy". The signature requires the copies' catch by species
  to match (line 139-140), so no species leaves the catch; one species' measured fish do. Fix: "1 species' measured
  fish" or "1 measured species" (+1 word). (Inside round 1/2 fix: no.)
  **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[low]** research/fdis_export.md:80-81 — "Ages 9 to 25 sit mostly on suckers, mountain whitefish and char (226 of
  267 fish)". Pre-fold: "Ages 9 to 25 in the fish files". The sentence now sits in a paragraph about codes across
  `counts.csv` and the fish files, but 267 is the measured fish rows only; `counts.csv` adds 14 counted fish at age 14
  (`20261204_fdis_age_codes.txt`, code `14`: 1 count row, 14 fish). Fix: "(226 of 267 measured fish)" (+1 word).
  (Inside round 1/2 fix: no.)
  **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[low]** research/bayesian_alignment.md:346-347 — "A second reader audited every row for meaning against the code
  and the pages over three rounds (2026-11-12 to 2026-11-14)". All three meaning-audit rounds are dated 2026-11-12: the
  pre-fold text says "(2026-11-12)", and `git log` shows "#185: meaning audit round 1/2/3" committed 2026-11-12 between
  00:08 and 00:26 (-0700). The 2026-11-13 and 2026-11-14 commits that touch the file are #204's article and
  minimal-network rewrite reviews, not this audit. Fix: "(2026-11-12)". (Inside round 1/2 fix: no.)
  **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a merge of two sections widened a date)

- **[low]** research/bayesian_alignment.md:54-55 — "optimistic by about one parameter per group for every rule alike
  (derived here), so comparisons between rules hold". The pre-fold claim was "about the same for every rule (derived
  here; BDA3 notes that the effective number of parameters itself varies with the data, p. 174)". The fold turned
  "about the same" into "alike" and dropped the caveat, so the sentence now asserts an equality its derivation gave
  only as an approximation, and the conclusion rests on it. Fix (word-neutral): "optimistic by about one parameter per
  group, about alike for every rule (derived here)". (Inside round 1/2 fix: no.)
  **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression added a quantifier)

None of the eight wrong entries lies inside round 2's fix; F1's phrase lies inside the parenthetical round 1 rewrote.
Word budget: the fdis_export.md fixes together add about 17 words to its 2,975, under 3,000. No private fact found
(grep for home paths, host names, consultancy names and private repos over the three files and the README rows: none).
