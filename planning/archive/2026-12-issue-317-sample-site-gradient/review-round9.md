# Review round 9 (diff9 against 8e0110d7; round 8's fixes)

## Checklist read

The index (`code-check-python.md`, `-r`, `-shell`, `-spatial`, `code-check.md`), and the H3 prose of `code-check.md`'s
`## Mechanisms`, with four read closely: "Zero-length, empty, and unset are three different things", "A fix lands in one
of two callers that share a harness", "Written data outlives the fix" and "A proxy is not the property". The index has
no `writing.md`, so a prose finding names a mechanism where one fits and `none` where none does.

What was run:
- The class check, rerun in a detached worktree against the per-site table now on disk (md5 `9ff69418…`). Below its
  two header lines it matches the staged class log byte for byte.
- Every coverage figure, re-derived from the per-site table (`data/sample_site_gradient/20261202_sample_site_gradient.csv`)
  with `knw_gradient_agree()`.
- The tried gradient limits per key, read from `data/tune/<key>_tune.csv` (`grad_max`): the flips use these.
- link 0.78.1's `default`, `default_tuned` and `default_minimal` configs and their thresholds tables.
- `R/tune_grid.R`.
- The staged gradient log against HEAD's copy (only the header and the two new blocks differ) and against diff8's
  coverage blocks (identical).

The main checkout was not touched: the staged class log's md5 is unchanged.

## Findings

- **[medium]** research/field_gradient.md:15 and :70 — "reads the gradient of the longer minimal-network segment it
  sits in" and, in Terms, "**Minimal parent**: the longer segment of the minimal network it lies in". At the main
  sample sites the minimal parent is the full segment itself (lengths within 0.1 %) at 11,677 of 24,216 (48.2 %).
  It is longer at 12,536, and shorter at 3. The median parent/segment length ratio is 1.04. The full network adds no
  cut to about half of these segments, so "longer" fails for half of the set it describes. Readers of the coverage
  bullets would take the published gradient to be always over a longer stretch than the full segment. Fix: say "the
  minimal-network segment it lies in, as long as or longer than the full segment". This text was already in diff8 and
  round 8 did not check it. **Rule:** none.
- **[low]** research/field_gradient.md:254-255 and data-raw/sample_site_gradient_check.R:465 — c1d69eeb redefines a
  surveyed length of 0 or below as no length, but only for `coverage` and the percentile line. `length_class` still
  cuts the raw length (`cut(surveyed_length_m, c(0, 50, …), right = FALSE)`). So the 217 sites that recorded 0 sit in
  `[0,50)`, and the one negative in `<NA>`, which now holds 2,393 (the "Lengths" line says 2,392 have none). That gives
  one field two definitions in the same log and in adjacent bullets. The coverage bullet says 218 sites record "a
  length of 0 or below" and are left out. The next bullet's "the 1,162 under 50 m rank at 0.655" counts 217 of them.
  Without them the stratum is 945 sites at 0.661. The `gradient above 0: by surveyed length` block and
  `past_segment_top` (where 0 reads as "does not run past") read the same raw length. **Rule:** code-check.md,
  "Zero-length, empty, and unset are three different things" (the fix is also "A fix lands in one of two callers that
  share a harness": it reached one of the field's two consumers).
- **[low]** scripts/logs/habitat/20261202_sample_site_class_check.txt:2 — the staged class log names its per-site table
  as md5 `1a1f39c3…`. The c1d69ee rerun of the gradient check rewrote that table, whose `coverage` column changed; it
  is now `9ff69418…`, and the old bytes exist nowhere, since the table is ignored. Every class figure reproduces
  unchanged on the new table (rerun, byte-identical below the header). So no number is wrong, but the class log's
  provenance now points at a table that is gone. Rerun the class check to restamp it. **Rule:** code-check.md,
  "Written data outlives the fix".
- **[low]** research/field_gradient.md:62-64 (Terms, step) — "3, 4, 5.49, … 30 %, plus link's default limit for the rule
  where it is not one of them (rearing: 10.49 % for bull trout, 8.49 % …, 3.49 % for grayling)". That is still not
  every limit the tuning tries. `knw_tune_grid()` also adds the `extra` bundle's gradient where that row has a MAD floor
  (`R/tune_grid.R:80`, `if (!is.na(m_x)) g_x`). `0320` passes link's `default_tuned`, whose bull trout rearing
  gradient is 13.49 %. `data/tune/BT_rear_tune.csv` holds 13 limits, 10.49 and 13.49 among them, and the flips read
  their band from exactly that file (`sort(unique(tune$grad_max))`). No published band changes, because 10.49's
  neighbours are still 9 and 11. Round 8's finding 4 is resolved for the defaults only. **Rule:** none.
- **[low]** research/field_gradient.md:68-69 (Terms, full segment) — "cut at fish records, crossings, falls, other
  barriers and gradient barriers". The list still omits `habitat_endpoints`, the ends of the user habitat
  classification, from link default's `break_order`. Also, "fish records" are not every record: `observation_breaks:
  top_per_species` cuts only at each present species' farthest-upstream record on each line. Round 8's finding 5 is
  half fixed. **Rule:** none.
- **[low]** research/README.md:37 — "how closely the gradient every rule reads". This is the README half of round 8's
  finding 6, which was not changed (field_gradient.md:14 was fixed). Sockeye rearing, a modelled species, has
  `rear_gradient_max` NA and a 200 ha lake rule in link's default thresholds, so one rule reads no gradient. Kokanee
  rearing has the same lake rule but is paused. **Rule:** none.
- **[low]** research/field_gradient.md:249 — "The published gradient averages a median 696 m (198 to 1,833 m)". The
  range is the 10th to 90th percentile, but the sentence does not say so; only the previous sentence says "for the
  middle 80 %". The published segments at the main sites run from 1 m to 7,517 m, and the same bullet names 113 sites
  on segments over 4 km. Add "for the middle 80 %" here too. **Rule:** none.

## Round 8's findings: resolved?

| # | finding | fix | resolved | new error in the fix |
|---|---|---|---|---|
| 1 | "half of it or more" took in `(1,Inf]` | :46 now "half to all of it"; 0.678 / 0.680 and "half a point less" (2.87 − 2.38 = 0.49) are the `(0.5,1]` and `(0,0.05]` rows | yes | none |
| 2 | 100/696 called "a fifth" | :44-45 "a median 100 m, while … a median 696 m; the median site covers about a fifth of its segment" (median share 0.192); body :249-250 the same | yes | none |
| 3 | 0.48 for 200-500 m | :43 0.47 (table 0.47479) | yes | none |
| 4 | the ladder omitted the key's default | :62-64 adds the defaults | partly | 13.49 % (`default_tuned`, BT rearing) still left out (finding 4) |
| 5 | the full-segment cut list | :68-69 adds "other barriers", "gradient barriers" | partly | habitat end points still left out; "fish records" is the top record per species (finding 5) |
| 6 | "every habitat rule … limits gradient" | :14 "Every gradient limit in link's habitat rules is a limit on …" (holds) | file yes, README no | README:37 unchanged (finding 6) |
| 7 | fixed windows "the next step" | :54 "on #70's list for it" | yes | none |
| 8 | "can differ a little", one cause | :274-277 steelhead 16.9 / 13.2 (group set alone: 13.2 on the flips' groups → 16.9 on all, re-derived); westslope cutthroat 6.6 / 2.7 put mainly down to the 20 % access gradient (re-derived: 2.7 on the tuned groups at 25 %, 3.0 on all groups at 25 %, 6.6 at the access gradient, so the limit is the main cause) | yes | none |
| 9 | the coverage strata dropped 0 and negative lengths unstated | script: `coverage` NA where length ≤ 0; spec :333-334 names it; log names both counts | yes for coverage | `length_class` keeps the old reading (finding 2) |
| 10 | "a much longer one" held at the median only | :210 "at most sites" (coverage ≤ 0.5 at 17,108 of 21,606, 79.2 %; median 0.19) | yes | none |
| 11 | Terms lacked p90, model higher, log r, ratio | :65-67 adds them | yes | none |

## Script check

- `coverage = ifelse(surveyed_length_m > 0, surveyed_length_m / parent_length_m, NA_real_)`. Re-derived from the
  per-site table, it is identical to the stored column, value for value and NA for NA. No coverage ≤ 0 remains, and
  no main site lacks `parent_length_m`.
- The lengths line, re-derived:
  - 2,392 with no length.
  - 218 at 0 or below: 217 at exactly 0 and 1 negative.
  - 21,606 with a coverage, which is 24,216 − 2,392 − 218.
- The six coverage strata sum to 21,606, so the strata and the percentiles now cover the same set. The strata and the
  parent-length blocks are byte-identical to diff8's, so the strata are unchanged.
- Percentiles: surveyed length (over length > 0) 75 / 100 / 100 / 200 / 320 m; published segment 197.9 / 374 / 696.0 /
  1,188.4 / 1,832.9 m; share 0.055 / 0.098 / 0.192 / 0.418 / 0.917. All match the log at two decimals.
- Gradient log, staged against HEAD: only the header lines and the two new blocks differ, so every other block is
  unchanged by the rerun.

## Enumeration

Sources:
- **G**: `scripts/logs/habitat/20261202_sample_site_gradient_check.txt`
- **C**: `…_sample_site_class_check.txt`
- **P**: `…/20261129_pscis_gradient_check.txt`
- **F**: `research/fdis_export.md`, "Measured vs modelled gradient"
- **M**: `research/minimal_network_tuning.md`:197-198
- **T**: the per-site table, re-derived
- **L**: link 0.78.1's configs (`lnk_config(...)$dir`)

Line numbers are field_gradient.md's own.

| line | claim | source and value | verdict |
|---|---|---|---|
| 14 | every gradient limit in link's habitat rules is a limit on an Atlas slope averaged over a stretch | L thresholds: every non-NA `*_gradient_max` | ok |
| 15 | since 2026-11-13 each full segment reads its minimal parent's gradient | CLAUDE.md, M | ok |
| 15, 70 | the minimal parent is "longer" | T: equal at 11,677 / 24,216, longer at 12,536 | fails for 48 % (finding 1) |
| 23 | FDIS 16,279; 0.678; 2.2 points | M 16,279, 0.678; F 2.2 (full network) | ok, with the footnote at 27-28 |
| 24 | PSCIS 10,583; 0.581; 0.685; 2.8 | P parent_up 10,583, 0.581; above 0 0.685; 0.0278 | ok |
| 25 | sample 24,216; 0.668; 0.687; 2.5 | G main 0.668, above 0 0.687, 0.0252 | ok |
| 31-32 | rank r about 0.68 in every check (FDIS all; others above 0) | 0.678, 0.685, 0.687 | ok |
| 32-33 | typical site 2 to 3 points off | 2.2, 2.8, 2.5 | ok |
| 33-34 | one in ten off by 9 to 13 points or more | F p90 9.3; P 13.4 / 13.3; G 12.0 | ok |
| 35 | any segment gradient beats the Atlas line | FDIS 0.69 / 0.678 vs 0.65 / 0.653; P 0.568-0.582 vs 0.547; G 0.668 / 0.672 vs 0.645 | ok, every member |
| 36 | minimal parent vs full segment makes little difference | 0.678 / 0.690; 0.581 / 0.568-0.581; 0.668 / 0.672 | ok |
| 38-39 | within one step of a limit, 28 to 47 % flip | P band dn 34.2-46.9; G band 28.2-41.0 | ok |
| 39 | bull trout spawning 18 to 20 % | P 17.9; G 20.0 | ok |
| 40-41 | rearing 12 to 25 % (westslope cutthroat 7 %) | C 12.0-25.3; 6.6 | ok |
| 41-42 | spawning on default limits 22 to 30 % | C CH 26.8, CO 25.3, GR 29.8, ST 26.7, WCT 22.1 | ok |
| 42 | placement "matters most" | G stratum spreads: snap 0.222 the largest | ok |
| 43 | 0.70 within 25 m to 0.47 at 200-500 m | G 0.697; T 0.47479 on 682 | ok |
| 44-45 | median 100 m; median 696 m; median site covers about a fifth | G, T: 100; 696.0; median share 0.192 | ok |
| 46-47 | half to all vs a twentieth or less: 0.678 against 0.680, half a point less | G and T: (0.5,1] 0.678 / 2.38; (0,0.05] 0.680 / 2.87 | ok |
| 48 | two FDIS readings agree at 0.90 | F 0.90 | ok |
| 51 | model higher at 58 % over all sample sites | G main 57.6 | ok |
| 53 | barrier where the gradient over 100 m reaches access | `fresh::frs_break_find(distance = 100)` (round 8) | ok |
| 54 | fixed windows on #70's list | #70 Members (round 8) | ok |
| 62-64 | the tried limits: grid plus default (BT 10.49, ST and WCT 8.49, GR 3.49) | `data/tune/*_tune.csv`: BT rearing +10.49 and +13.49; GR +3.49; ST and WCT +8.49; BT spawning, CH, CO none; L defaults as stated | incomplete for BT rearing (finding 4) |
| 65-66 | median and p90 difference; model higher defined | `knw_gradient_agree()` columns absdiff_p50, absdiff_p90, model_higher_pct | ok |
| 67 | logs also give log r and the ratio spread | G columns log_r, ratio_p10/50/90 | ok |
| 68-69 | full-segment cut list | L `break_order`: observations (top per species), gradient_minimal, falls, barriers_definite, habitat_endpoints, crossings | incomplete (finding 5) |
| 70 | minimal cut only at barriers and access gradients | L default_minimal: gradient_minimal, falls, barriers_definite | ok |
| 71 | Atlas line | as stated | ok |
| 72 | stream branch without polygons | G edge types and no polygon | ok |
| 87-89 | PSCIS judged with #121's statistics, placement in Caveats | Caveats and Terms exist | ok |
| 201-203 | three databases, most 1995-2005, two thirds not FDIS visits | G 17,551 of 53,546 matched (32.8 %) | ok (round 8) |
| 209-212 | "much longer at most sites" | T: coverage ≤ 0.5 at 79.2 %, median 0.19 | ok |
| 216 | with #121's statistics ("Terms") | as stated | ok |
| 247-248 | median 100 m, 75 to 320 m for the middle 80 %, 2,392 none, 218 at 0 or below | G and T: 75 / 100 / 320; 2,392; 218 | ok |
| 248-249 | published median 696 m (198 to 1,833 m) | G p10 197.92, p90 1,832.95; true range 1-7,517 m | range unlabelled (finding 7) |
| 249-250 | median share 19 %; a tenth or less at about a quarter | T 0.192; ≤ 0.1 at 25.8 % | ok |
| 250-252 | half to all 0.678, 5 % or less 0.680, median difference 2.9 to 2.4 | G 0.678 / 0.0238; 0.680 / 0.0287 | ok |
| 252-253 | 250 m to 4 km, 0.651 to 0.683; 113 longer at 0.511 | G (250,500] 0.683 … (2000,4000] 0.651; (4000,Inf] 113, 0.511 | ok, true min and max of the four strata |
| 254-255 | 50-100 m 0.535; 100-200 m 0.662; longer 0.671; 1,162 under 50 m 0.655 | G as stated; T: 217 of the 1,162 recorded 0 (945 at 0.661 without them) | numbers ok; set contradicts 248 (finding 2) |
| 270-273 | three classes; habitat at or under the limit; too steep at or over access | C header, `klass()` | ok |
| 273-275 | only the gradient part; all groups where link models the species vs the tuned groups | C script POPULATION; flips' `thresholds_groups` | ok |
| 275-276 | steelhead 16.9 % against 13.2 % | C 16.9 of 4,326; G flips 13.2 of 790; T group set alone gives 13.2 → 16.9 | ok |
| 276-277 | westslope cutthroat 6.6 against 2.7, because habitat ends at 20 % | C 6.6; G 2.7; T 2.7 (tuned groups, 25 %) → 3.0 (all groups, 25 %) → 6.6 (20 %) | ok, the main cause |
| 283-288 | the class table (BT 10.49 % 15.9 % of 14,223, spawning 25 % 2.9 %; CH 9 % 12.0 % of 6,571, 4.49 % 26.8 %; CO 5.49 % 25.3 % of 5,011, 5.49 % 25.3 %; GR 5.49 % 22.8 % of 1,461, 2.49 % 29.8 %; ST 8.49 % 16.9 % of 4,326, 4.49 % 26.7 %; WCT 25 % held at 20 %, 6.6 % of 2,677, 5.49 % 22.1 %) | C limits and summary | ok, every cell |
| 290 | default spawning limits 2.49 to 5.49 % | C default rows 0.0249-0.0549 | ok |
| 290-291 | spawning changes more; densest at low gradients; coho counts equal | C; G ladder sites per point (round 8) | ok |
| 292 | 59 to 1,030 km | C habitat_change_km 59.4-1,030.2 | ok |
| 293-295 | CH 566 / 222; CO 736 / 531; GR 219 / 114 | C | ok |
| 296 | access disagreement 8.5 % (BT) to 16.8 % (WCT) | C change_pct 8.5-16.8 at those species | ok |
| 297-298 | which is more often the only one varies; BT 895 / 898, CH 927 / 1,017, GR 310 / 254 | C (CO, ST, WCT model-only more) | ok |
| 299 | blocks 96.9 % (WCT) to 100 % | C 96.9-100.0 | ok |
| 300 | lets in 16 % (GR) to 44 % (BT) | C 15.7-44.4 | ok |
| 333-334 | coverage leaves out no length and 0 or below, from strata and percentiles | script, G, T | ok (the length strata do not, finding 2) |
| README:37 | the gradient "every rule reads" | L: SK rearing has no gradient limit | fails one member (finding 6) |
| README:37 | crossings 0.58, 0.685 above 0 | P 0.581, 0.685 | ok |
| README:37 | 0.668 on 24,216 dated sites not matched | G | ok |
| README:37 | crews cover a median fifth | T 0.192 | ok |
| README:37 | coverage hardly changes agreement | G strata 0.636-0.680 (spread 0.044, against snap 0.222) | ok |
| README:37 | three checks: FDIS #121, crossings #235, sample sites #317 | file | ok |
