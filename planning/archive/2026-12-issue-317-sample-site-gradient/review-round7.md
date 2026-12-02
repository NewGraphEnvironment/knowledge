## Checklist read

- `code-check-python.md` in full (no Python in the diff; nothing applies).
- `code-check.md` `## Mechanisms` H3 prose, in particular "A proxy is not the property" and "One fact derived twice"
  (its last paragraphs: enumerate every derived column with its population and precision).
- The index (`codecheck.FqqnwN/index`) for the R and writing rules named below.

Method: every number, range, pair and quantifier in the lines the staged diff adds or changes in
`research/field_gradient.md` and `research/fdis_export.md` was checked against the log row and column it comes from.
Each range was checked against the column's min and max over the set the sentence names, each quantifier against every
member, and each one-decimal log value against the integer the prose prints. Then a copy of
`data-raw/sample_site_class_check.R` was run with its output sent to the scratchpad. Below line 2 it reproduces the
staged log byte for byte. A second copy was run with the km dedupe keyed on (group, segment); that is how finding 1 was
measured. No tracked file was edited.

## Findings

**[medium]** `data-raw/sample_site_class_check.R:75` (and `research/field_gradient.md:216`): `km()` counts distinct
segments by `id_segment` alone, and `id_segment` is unique only within a watershed group. In the per-site table,
12,385 of 26,594 `id_segment` values occur in more than one group, and every one of them has a different
`seg_length_m` in each group (for example id 10 is 110.1 m in KISK and 277.7 m in GOLD). So `!duplicated(x$id_segment)`
drops real segments from other groups, and every km in the log is short. `sample_site_gradient_check.R` itself joins
the parent table on `(watershed_group_code, id_segment)`. Keyed on both, the summary's `habitat_change_km` becomes
160.0, 1030.2, 953.2, 358.6, 623.4, 623.4, 277.5, 198.4, 595.5, 327.6, 251.2 and 59.4, against the logged 159.6,
1001.6, 935.2, 353.3, 615.7, 615.7, 275.4, 198.2, 590.2, 327.1, 251.2 and 59.4. The access table's `change_km` becomes
1004.8 / 976.2 / 759.1 / 316.9 / 416.1 / 482.3, against the logged 975.3 / 946.0 / 740.2 / 313.9 / 412.4 / 477.4. The
prose range "59 to 1,002 km per species and stage" should read 59 to 1,030 km. Every site count and percentage is
unchanged. Fix: `!duplicated(x[c("watershed_group_code", "id_segment")])`, rerun, and requote the range. The header's KM
paragraph and the Classes bullet ("distinct full-network segments") are then true.
**Rule:** `code-check.md`, "A proxy is not the property" (a segment id stands in for segment identity).

**[minor]** `research/field_gradient.md:70`: "the model reads higher at 96 % of crossings recorded at 0". The log
(`20261129_pscis_gradient_check.txt`, block "stream branch, by the measured slope's step", row `(-Inf,0]`) prints
95.5 for both `parent_up` and `parent_dn` over 772 pairs. The only count that prints 95.5 is 737 of 772, which is
95.47 %, so the integer is 95 %. Only `atlas_line` (95.6, 738/772) rounds to 96, and it is not the model reading the
sentence means. The 96 was copied forward from the pre-edit sentence, but the line is changed in this diff. Write
95 %.
**Rule:** `code-check.md`, "One fact derived twice" (re-derive each figure at the precision it is printed; a
one-decimal log value rounded again).

**[minor]** `research/field_gradient.md:220`: "with neither direction the more common across species". By the log's
access table, the model alone reads at or over the access gradient more often than the crew alone at four of six
species: CO 743/731, GR 310/254, ST 417/382 and WCT 483/451. The crew is ahead at two, BT 895/898 and CH 927/1,017.
Summed over species the model is also ahead, 3,775 against 3,733. So the model's direction is the more common under
both natural measures, by a small margin. The sentence's intent, no consistent direction, is supported; its words are
not. Say, for example, "the direction varies by species (the model alone more often at four of six, the crew at bull
trout and chinook) and the totals are within about 1 %", or simply "the direction varies by species".
**Rule:** `writing.md`, "State each claim by the code's definition" (a quantifier with no stated measure).

Script checks that pass:
- Classes and boundary: `over()` is `>= access_max - 1e-9`, as link's `lnk_barriers_unify()` (`cls_value >= sp_amax`,
  link source line 144). Habitat is `<= limit` and not over access, as the header says.
- Population: `main` is 24,216, the gradient check's main count. Within every group, `access_<sp>` is either NA at all
  sites or at none, so "groups where link modelled the species" equals "`access_<sp>` not NA" here. The class table
  uses `> 0`, the access table everything.
- Limits match `data/thresholds.csv` (7 gradient rows) and link's defaults. Both CSVs' md5s match the files at link
  commit 193cb8a (checked in a link checkout).
- The ratio in the sample-site prose: `knw_gradient_agree()` takes `m/g` over pairs with both above 0. With the zeros
  included the median is 0.878 against 0.882, so "0.88" holds either way.

## Enumeration

Logs: SSG = `scripts/logs/habitat/20261202_sample_site_gradient_check.txt`, SSC = `20261202_sample_site_class_check.txt`,
PSC = `20261129_pscis_gradient_check.txt`, FSG = `20261030_site_gradient_check.txt` (fdis_export's producer).

| # | file:line | claim | source (log, block, row, column) | log value | verdict |
|---|---|---|---|---|---|
| 1 | fdis_export:341 | model higher at 87 % of sites measured at 0 | FSG, stream branch by measured step, `(-Inf,0]` segment, model_higher_pct | 86.9 | match |
| 2 | fdis_export:341-342 | 67 % of those above 0 up to 3 % | FSG, same, `(0,0.03]` segment | 67.4 | match |
| 3 | fdis_export:342 | only 23 % of those above 30 % | FSG, same, `(0.3,Inf]` segment | 23.2 | match |
| 4 | fdis_export:342-343 | "whichever one is sorted on" (general) | SSG and PSC sorted both ways (rows 16-19, 22-25) | reverses in both | match (no reverse table in FSG; the claim is general) |
| 5 | fdis_export:376 | segment gradient ahead of the Atlas line's at crossings | PSC, stream-branch table (unchanged claim) | — | match (wording cut only) |
| 6 | field_gradient:45 | removed "pulls toward the middle" | — | — | n/a |
| 7 | field_gradient:69-70 | sorted by crew: 96 % at 0 | PSC, by measured step, `(-Inf,0]` parent_up and parent_dn | 95.5 (737/772 = 95.47) | **mismatch (95)** |
| 8 | field_gradient:70 | 72 % above 0 up to 3 % | PSC, same, `(0,0.03]` parent_up / dn | 71.7 / 71.6 | match |
| 9 | field_gradient:70 | 15 % above 30 % | PSC, same, `(0.3,Inf]` parent_up / dn | 15.3 / 14.6 | match |
| 10 | field_gradient:71 | sorted by published above: 40 % of (0,3 %] | PSC, by parent step (above), `(0,0.03]` parent_up | 40.2 | match |
| 11 | field_gradient:72 | 88 % above 30 % | PSC, same, `(0.3,Inf]` parent_up | 88.1 | match |
| 12 | field_gradient:190 | over all sites model higher at 58 % | SSG, main, published, model_higher_pct | 57.6 (direct 0.5759) | match |
| 13 | field_gradient:190 | crew 0.88 of model at median | SSG, main, published, ratio_p50 (m/g, both > 0) | 0.88 (0.878 with zeros) | match |
| 14 | field_gradient:191 | sorted by crew: 73 % of (0,3 %] | SSG, by measured step, `(0,0.03]` published | 72.9 | match |
| 15 | field_gradient:191 | 18 % above 30 % | SSG, same, `(0.3,Inf]` published | 18.3 | match |
| 16 | field_gradient:192 | sorted by model: 40 % | SSG, by published step, `(0,0.03]` published | 40.0 | match |
| 17 | field_gradient:192 | 84 % | SSG, same, `(0.3,Inf]` published | 84.0 | match |
| 18 | field_gradient:211 | three classes; access boundary at or over | script `over()` `>=`; link source line 144 `>=` | — | match |
| 19 | field_gradient:213 | rearing habitat change 12 % (chinook) to 25 % (coho) | SSC summary, habitat_change_pct, rear, excluding WCT: BT 15.9, CH 12.0, CO 25.3, GR 22.8, ST 16.9 | min CH 12.0, max CO 25.3 | match |
| 20 | field_gradient:214 | 7 % for WCT; 25 % limit above 20 % access | SSC WCT rear 6.6; limits 0.25 / 0.20 | 6.6 | match |
| 21 | field_gradient:214-215 | spawning on default limits 22 % to 30 % | SSC spawn, default: CH 26.8, CO 25.3, GR 29.8, ST 26.7, WCT 22.1 | min 22.1, max 29.8 | match (ends unnamed) |
| 22 | field_gradient:215 | 2.9 % BT spawning; limit = 25 % access | SSC BT spawn 2.9; limit 0.25, access 0.25 | 2.9 | match |
| 23 | field_gradient:216 | 59 to 1,002 km per species and stage | SSC summary habitat_change_km | 59.4 / 1001.6 as logged; **1030.2 once the dedupe is fixed** | match to log; **log wrong (finding 1)** |
| 24 | field_gradient:216 | "the changes run both ways" | SSC habitat_model_only vs crew_only: model ahead at BT rear, CH rear, ST rear, WCT rear, BT spawn; crew ahead at CO, GR, CH spawn, ST spawn, WCT spawn | both signs present | match |
| 25 | field_gradient:217 | CH rear: model habitat where crew over limit 566; reverse 222 | SSC CH rear habitat_model_only, habitat_crew_only (566 = 344 + 222 cells, all over 0.09; 222 = 219 + 3) | 566 / 222 | match |
| 26 | field_gradient:218 | CO and GR at 5.49 % | SSC limits CO rear 0.0549, GR rear 0.0549 | 0.0549 | match |
| 27 | field_gradient:218-219 | crew finds more habitat: 736 vs 531, 219 vs 114 | SSC CO rear crew_only/model_only 736/531; GR rear 219/114 | as stated | match |
| 28 | field_gradient:219-220 | access differs 8.5 % (BT) to 16.8 % (WCT) of all sites in groups | SSC access table change_pct: 8.5, 13.7, 13.8, 14.2, 10.3, 16.8 | min BT, max WCT | match |
| 29 | field_gradient:220 | neither direction more common across species | SSC access table model_over_only vs crew_over_only: model ahead 4/6, crew 2/6; sums 3775 / 3733 | — | **mismatch (finding 3)** |
| 30 | field_gradient:221 | BT 895 / 898 | SSC access BT | 895 / 898 | match |
| 31 | field_gradient:221 | CH 927 / 1,017 | SSC access CH | 927 / 1017 | match |
| 32 | field_gradient:221 | GR 310 / 254 | SSC access GR | 310 / 254 | match |
| 33 | field_gradient:221-222 | model-only blocked 96.9 % (WCT) to 100 % | SSC model_over_only_blocked_pct: 98.7, 99.7, 99.6, 100.0 (GR, 310/310), 99.3, 96.9 | min WCT 96.9, max 100 | match |
| 34 | field_gradient:222-223 | crew-only let in 16 % (GR) to 44 % (BT) | SSC crew_over_only_accessible_pct: 44.4, 27.7, 31.5, 15.7, 40.3, 35.7 | min GR, max BT | match |
| 35 | field_gradient:223 | link's barrier from gradient over 100 m | fresh `frs_break.R` interval/distance 100 (script header) | — | match |
| 36 | field_gradient:250-251 | class script reads that table, no database | script: reads CSV and link CSVs only | — | match |
| 37 | field_gradient:253 | species with a tuned rearing key BT CH CO GR ST WCT | `data/thresholds.csv` gradient rows | 6 rear keys + BT spawn | match |
| 38 | field_gradient:254 | access_gradient_max identical at link commit | md5 at 193cb8a f3030fa6…, a4fd259a… = logged | equal | match |
| 39 | field_gradient:255 | at or over = over access; habitat ends below access | `over()` / `klass()` | — | match |
| 40 | field_gradient:256-257 | population: groups where modelled (not NA); class `> 0`, access over all | script lines; NA constant within each group | — | match |
| 41 | field_gradient:257-258 | km = distinct full-network segments | `km()` keyed on id_segment only | — | **mismatch (finding 1)** |
| 42 | field_gradient:6 | header names class script | file exists, staged | — | match |
| 43 | rerun | copy reproduces staged log below line 2 | `diff` of tail -n +3 | identical | match |
