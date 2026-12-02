# Review round 8 (diff8 against 8e0110d7)

## Checklist read

`code-check-python.md` in full; `code-check.md`'s `## Mechanisms` H3 prose (fourteen headings, with "Zero-length,
empty, and unset are three different things", "A proxy is not the property", "One fact derived twice" and "A guard's
scope, escape hatches, and remedies" read closely); the index for the R, shell and spatial files. The index carries no
`writing.md`, so prose findings name a mechanism where one fits, else `none`.

What was run: the class check rerun in a detached worktree (`data/sample_site_gradient` symlinked) reproduces the
committed class log byte for byte below its two header lines (header differs only in the run minute). The gradient
check needs the database, so its code was read; its numbers were re-derived from the per-site table it wrote
(`data/sample_site_gradient/20261202_sample_site_gradient.csv`, md5 `1a1f39c3…`, the md5 the class log names). The
ladder came from `formals(knw_tune_grid)$grid_grad` and `R/tune_grid.R:80`; the break sources from link 0.78.1's
`configs/default/config.yaml` and `configs/default_minimal/config.yaml`; the 100 m window from `fresh::frs_break_find()`
(`distance = 100`, "Upstream window in metres for gradient computation"); #70's Members table and the titles of #320 and
fresh#257 through `gh`.

## Findings

- **[medium]** research/field_gradient.md:44-47 ("In short", coverage bullet) — "sites that cover half of it or more
  rank no better than those that cover a twentieth or less (0.678 against 0.680), and are off by only half a point
  less". 0.678 and 2.38 points are the `(0.5,1]` row only; "half of it or more" also takes in the `(1,Inf]` row (1,903
  sites at 0.636, median 2.58 points). Over coverage > 0.5 (4,498 sites) the per-site table gives rank r 0.659 and a
  median difference of 2.47 points, 0.40 less than the twentieth-or-less row's 2.87. The body (line 242-243) says it
  correctly ("half of the segment to all of it"). The direction holds; the numbers belong to a narrower set than the
  sentence names. **Rule:** code-check.md, "A proxy is not the property".
- **[medium]** research/field_gradient.md:44-45 and :240-242 — "a crew surveyed a median 100 m, about a fifth of the
  696 m the published gradient averages over at the median"; the body: "a median 100 m … a median 696 m …, so a crew
  sees a median 19 % of it". 100 / 696 is 14 %, a seventh. 19 % (0.1897) is the median of each site's share, a
  different statistic, so neither "about a fifth of the 696 m" nor "so" holds. Say the median site covers about a fifth
  of its own published segment. (README's "crews cover a median fifth of the published segment" is correct.)
  **Rule:** none.
- **[low]** research/field_gradient.md:43 — "to 0.48 for those 200 to 500 m from it". The log prints 0.475, and the
  per-site table gives 0.47479 for the 682 sites in `(200,500]`, which rounds to 0.47. **Rule:** none.
- **[low]** research/field_gradient.md:61-62 ("Terms", step) — "the gap to the next limit the tuning tries (3, 4,
  5.49, 7, 9, 11, 13, 15, 20, 25, 30 %)" lists `grid_grad`'s default only. `knw_tune_grid()` adds each key's link
  default limit (`R/tune_grid.R:80`, `sort(unique(c(grid_grad, g_def, …)))`), so bull trout rearing's 10.49 % and
  steelhead rearing's 8.49 %, both in the class table and both picks, are tried limits the list omits, and the logs'
  bands for those keys, `(0.09, 0.11]` and `(0.07, 0.09]`, are one step either side of them. **Rule:** none.
- **[low]** research/field_gradient.md:63 ("Terms", full segment) — "cut at fish records, crossings, falls and gradient
  changes". link's default `break_order` is observations, gradient_minimal, falls, barriers_definite,
  habitat_endpoints, crossings: the list omits definite barriers and habitat end points, and "gradient changes" are
  `gradient_minimal`, the access-gradient barriers (the same cuts the minimal parent's line 64 calls "access
  gradients"), not changes of gradient in general. **Rule:** none.
- **[low]** research/field_gradient.md:14 (and research/README.md:37, "the gradient every rule reads") — "Every habitat
  rule link applies limits gradient". Sockeye rearing (and kokanee rearing, paused) in link's default
  `parameters_habitat_thresholds.csv` has `rear_gradient_max` NA and a lake-area rule (`rear_lake_ha_min` 200), and SK
  is in `lnk_config("default")$species`. The text it replaced ("Every published gradient limit is a limit on …") held;
  this quantifier fails for one member. **Rule:** none.
- **[low]** research/field_gradient.md:54 — "fixed-window gradients (fresh#257) are the next step on #70". #70's
  Members table orders 2a (#320, repeat readings) and 2b (the province-wide workbook harvest) before 3 (fixed-window,
  waiting on fresh#257); the header's own Status sentence points to that table. **Rule:** none.
- **[low]** research/field_gradient.md:266-267 — "so a rearing share here can differ a little from its flip share".
  Steelhead rearing is 13.2 % of 790 in the flips and 16.9 % of 4,326 here (3.7 points, a quarter more); westslope
  cutthroat 2.7 % against 6.6 %, and that gap is not the group set but the class check ending habitat at the 20 % access
  gradient (the table's own "held at its 20 % access gradient"). The sentence gives one cause and "a little" for both.
  **Rule:** none.
- **[low]** research/field_gradient.md:322-323 (spec) and data-raw/sample_site_gradient_check.R:470-471 — the coverage
  strata leave out 2,610 main sites: the 2,392 with no surveyed length, plus 217 whose surveyed length is 0 and one
  whose length is negative, which `cut(coverage, c(0, …))` drops because its first bin is `(0,0.05]`. The quantile line
  (`qs(main$coverage)`, `na.rm = TRUE`) keeps those 218, so the log's percentiles and its strata are over different
  sites, and the spec names only "no surveyed length". The effect on the published numbers is nil at two decimals, but
  the negative length is a value the funnel never refused. **Rule:** code-check.md, "Zero-length, empty, and unset are
  three different things".
- **[low]** research/field_gradient.md:204-205 — "the crew reads the stretch it walked, and the model averages the
  Freshwater Atlas over a much longer one". True at the median; 4,498 of the 21,824 sites with a surveyed length
  (20.6 %) cover half or more of their published segment and 1,903 (8.7 %) more than all of it. **Rule:** none.
- **[low]** research/field_gradient.md:82-83 — "with #121's statistics ("Terms", above)". Terms defines rank r, points
  and flips; the PSCIS table and bullets also use the p90 absolute difference, "model higher" and (by mention) log r
  and the ratio, which the replaced sentence named and Terms does not. **Rule:** none.

No script bug beyond the coverage-zero point: coverage is `surveyed_length_m / parent_length_m` with
`parent_length_m = length_minimal` from `knw_parent_read()` (no main site lacks it: the parent-length strata sum to
24,216); the saved-read line's `rows_all` is written by the same commit (575f5620) that writes `read_at`, so no saved
read lacks it; the class log's UTC stamp and file date are both `tz = "UTC"`.

## Enumeration

Line numbers in the table are diff8's, not the file's; the findings above give file lines. Sources: G = `scripts/logs/habitat/20261202_sample_site_gradient_check.txt`; C = `…_sample_site_class_check.txt`; P =
`…/20261129_pscis_gradient_check.txt`; F = `research/fdis_export.md` "Measured vs modelled gradient"; M =
`research/minimal_network_tuning.md` line 197-198; T = the per-site table (re-derived).

| diff8 line (README: row 37) | claim | source | value | verdict |
|---|---|---|---|---|
| 145 | every habitat rule limits gradient | link default thresholds | SK, KO rearing: lake rule | fails one member (finding) |
| 146-147 | each full segment reads its minimal parent since 2026-11-13 | CLAUDE.md, M | as stated | ok |
| 154 | FDIS 16,279 sites, rank r 0.678 | M | 16,279; 0.678 (minimal) | ok |
| 154 | FDIS median 2.2 points | F table | 2.2 (full network, #121) | ok, footnoted |
| 155 | PSCIS 10,583, 0.581, 0.685, 2.8 | P stream branch / above 0, parent_up | 10,583; 0.581; 0.685; 0.0278 | ok |
| 156 | sample 24,216, 0.668, 0.687, 2.5 | G main / above 0, published | 24,216; 0.668; 0.687; 0.0252 | ok |
| 158-159 | FDIS r is the rerun, median from first read | M, F | as stated | ok |
| 162-163 | rank r about 0.68 in every check (FDIS all, others above 0) | M, P, G | 0.678, 0.685, 0.687 | ok |
| 163-164 | typical site 2 to 3 points off | three medians | 2.2, 2.8, 2.5 | ok |
| 164-165 | one in ten off by 9 to 13 points or more | F p90; P parent p90; G p90 | 9.3 (full network); 13.4/13.3; 12.0 | ok (FDIS figure is #121's first read) |
| 166 | any segment gradient beats the Atlas line | F, M, P, G | FDIS 0.69/0.678 vs 0.65/0.653; PSCIS 0.568-0.582 vs 0.547; sample 0.668/0.672 vs 0.645 | ok, every member |
| 166-167 | minimal parent vs full segment makes little difference | M, P, G | 0.678 vs 0.690; 0.581 vs 0.568/0.581; 0.668 vs 0.672 | ok |
| 168-170 | near a limit, 28 to 47 % flip | P band dn_parent (excl. BT spawn); G band | P 34.2-46.9 (WCT 40.0 on 5); G 28.2-41.0 (WCT NA) | ok |
| 170 | BT spawning 18 to 20 % | P 17.9 (dn); G 20.0 | 17.9, 20.0 | ok |
| 170-172 | rearing 12 to 25 %, WCT 7 % | C summary | 12.0-25.3; 6.6 | ok |
| 172-173 | spawning on default limits 22 to 30 % | C summary (CH CO GR ST WCT spawn) | 22.1-29.8 | ok |
| 174 | placement "matters most" | G strata spreads | snap 0.222, era 0.187, parent length 0.172, length class 0.136, order 0.125 | ok (largest spread) |
| 174-175 | 0.70 within 25 m to 0.48 at 200-500 m | G snap band; T | 0.697; 0.475 (T 0.47479) | 0.48 wrong rounding (finding) |
| 176-177 | median 100 m, about a fifth of the 696 m | G lengths line | 100; 696; 100/696 = 0.144; median share 0.19 | wrong arithmetic (finding) |
| 177-179 | half or more vs a twentieth or less, 0.678 vs 0.680, half a point less | G coverage block; T | (0.5,1] 0.678/2.38; (0,0.05] 0.680/2.87; >0.5 overall 0.659/2.47 | set mismatch (finding) |
| 180-181 | two FDIS readings agree at 0.90 | F | 0.90 | ok |
| 182-183 | sorting pulls toward the middle | body 232-236, G ladder blocks | as stated | ok |
| 183 | model higher at 58 % over all sample sites | G main published | 57.6 | ok |
| 185 | link's barrier from gradient over 100 m | fresh::frs_break_find distance = 100 | 100 m | ok |
| 186 | fixed-window the next step on #70 | #70 Members | 2a #320 and 2b come first | finding |
| 187 | two visits to one place is #320 | gh #320 title | "Repeat field readings beside the model …" | ok |
| 194 | ladder 3 … 30 % | formals(knw_tune_grid)$grid_grad | 0.03 … 0.30 | values ok; omits the key default added at R/tune_grid.R:80 (finding) |
| 195 | full segment cut list | link default break_order | + barriers_definite, habitat_endpoints | incomplete (finding) |
| 196 | minimal cut only at barriers and access gradients | default_minimal break_order | gradient_minimal, falls, barriers_definite | ok |
| 197 | stream branch | G "edge types 1000,1100,2000,2300, no river, lake, wetland or manmade polygon" | as stated | ok |
| 257-258 | two thirds not FDIS visits | G | 17,551 of 53,546 matched (32.8 %) | ok |
| 270-271 | model averages over "a much longer one" | T | 20.6 % cover ≥ half, 8.7 % > all | median only (finding) |
| 299 | crews surveyed median 100 m, 70 to 314 m, 2,392 none | G lengths line | 70 / 100 / 314.4; 2392 | ok |
| 300 | published median 696 m (198 to 1,833) | G lengths line | 197.92 / 696 / 1832.95 | ok |
| 301 | a median 19 %, a tenth or less at a quarter | G; T | median 0.19; p25 0.095, share ≤ 0.1 26.5 % | ok (but "so" follows from 100/696, see finding) |
| 302-303 | half to all 0.678, 5 % or less 0.680 | G coverage | 0.678; 0.680 | ok |
| 303 | median difference 2.9 to 2.4 | G coverage absdiff_p50 | 0.0287; 0.0238 | ok |
| 303-304 | 250 m to 4 km, 0.651 to 0.683 | G parent length (250,500] … (2000,4000] | 0.683, 0.668, 0.677, 0.651 | ok, true min and max |
| 304 | 113 sites on longer ones at 0.511 | G (4000,Inf] | 113; 0.511 | ok |
| 305-306 | 50-100 m 0.535, 100-200 m 0.662, longer 0.671, 1,162 under 50 m 0.655 | G length class | as stated | ok |
| 333-337 | three classes; too steep at or over access | C header, script | as stated | ok |
| 336-338 | groups where link models the species vs tuned groups | script lines 18-21, flips' thresholds_groups | as stated | ok; "a little" fails for ST, WCT (finding) |
| 344 | BT 10.49 %, 15.9 % of 14,223; spawn 25 % (tuned) 2.9 % | C | 0.1049 fitted; 15.9; 14223; 0.25 fitted; 2.9 | ok |
| 345 | CH 9 %, 12.0 % of 6,571; 4.49 default 26.8 % | C | as stated | ok |
| 346 | CO 5.49 %, 25.3 % of 5,011; 5.49 default 25.3 % | C | as stated | ok |
| 347 | GR 5.49 %, 22.8 % of 1,461; 2.49 default 29.8 % | C | as stated | ok |
| 348 | ST 8.49 %, 16.9 % of 4,326; 4.49 default 26.7 % | C | as stated | ok |
| 349 | WCT 25 % held at 20 % access, 6.6 % of 2,677; 5.49 default 22.1 % | C | 0.25 underpowered, access 0.20; 6.6; 2677; 22.1 | ok |
| 351 | default spawning limits 2.49 to 5.49 % | C limits (default rows) | 0.0249-0.0549 | ok |
| 351-352 | spawning changes more; coho equal | C summary | CH, GR, ST, WCT spawn > rear; CO equal; BT spawn tuned | ok |
| 351-352 | sites densest at low gradients | G published ladder, sites per point | (0,3] 1,872/pt, (3,4] 2,153, (4,5.49] 1,837, (5.49,7] 1,584, then falling | ok |
| 352-353 | 59 to 1,030 km per species and stage | C habitat_change_km | 59.4-1030.2 | ok |
| 354-355 | CH rear 566 vs 222 | C | 566; 222 | ok |
| 356 | coho 736 vs 531, grayling 219 vs 114 | C | as stated | ok |
| 357 | access disagree 8.5 % (BT) to 16.8 % (WCT) | C access change_pct | 8.5-16.8 at those species | ok |
| 359 | BT 895/898, CH 927/1,017, GR 310/254 | C access | as stated | ok |
| 360 | blocks 96.9 % (WCT) to 100 % | C | 96.9-100.0 | ok |
| 361 | lets in 16 % (GR) to 44 % (BT) | C | 15.7-44.4 | ok |
| 373-374 | coverage strata leave out no-length sites | script, T | also 217 zero and 1 negative | incomplete (finding) |
| README | crossings 0.58, 0.685 above 0 | P | 0.581/0.582; 0.685 | ok |
| README | 0.668 on 24,216 dated sites not matched | G | as stated | ok |
| README | crews cover a median fifth | G | 0.19 | ok |
| README | coverage hardly changes agreement | G coverage | 0.636-0.680 | ok |
| README | "the gradient every rule reads" | link default | SK rearing has none | see line 145 finding |

Script and logs: coverage and strata computed as the prose says (strata exclude NA, and also zero and negative, per
the finding); the class log reproduces on rerun; the gradient log's new blocks agree with the per-site table at every
value re-derived (coverage percentiles, the `(0,0.05]` and `(0.5,1]` rows' rank r and median, the parent-length strata
counts summing to 24,216, model higher 57.6 %).
