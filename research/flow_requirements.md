# Flow needs by species and life stage

**Verified:** 2026-12-15; the pointer to `window_low_flow.md` 2026-12-16 · **Issues:** #44 (this), re-verified in
#412; flows to compare against in `modelled_discharge.md` (#42) and, at gauges, `window_low_flow.md` (#227); companion to `thermal_requirements.md` (#38) · **Produced by:** rows of
`data/literature_evidence.csv` (1,304 data rows, last changed 2026-12-05) with `variable` `instream_flow`, `depth` or
`velocity`, 429 rows: data rows 687–1070 are #44's (1015–1070 from six sources read after the first draft); 121, 250,
257, 264, 407, 497 and 498 are from earlier issues, and #44 recoded all but 407; 1146–1304 hold 38 later rows, 33
grayling depth and velocity rows from 12 sources and 5 `instream_flow` rows coded `FISH` from two. They are gated by
`scripts/0280-literature-verify.R` (log `scripts/logs/habitat/20261214_literature_verify.csv`, read 2026-12-15: all
429 verify or are `none` rows).
The sources are the group's `Fisheries/flow` collection (`FWTJDD8Z`; `data/flow_{members,additions}.csv`) and the
`flow` store, and for most grayling rows the `species/grayling` collection. Read on 2026-12-15, the collection held 43
items, all with a PDF (26 in `flow_members.csv`, 17 in `flow_additions.csv`), and
the `flow` store's entry in the bucket's manifest held 43 documents, completed 2026-12-04. Of the 38 later rows, 9 are
from four `Fisheries/flow` items (the Province's 2022 policy, Iacarella et al. 2025, Stewart et al. 2007, Stuart &
Chislett 1979) and 29 from items outside it: 28 from nine in `species/grayling` and one culvert-test velocity from
`Fish Passage/passage_limits`. Those 29 are read through `0280` from the group library's PDFs, not from the `flow`
store. The earlier rows 250, 257, 264 and 407 rest on `Fisheries/habitat_modelling` items, which sit in neither `Fisheries/flow` nor `species/grayling`.

**Status:** every species × cell of the gate's flow grid (CH, CO, SK, ST, BT, GR, WCT; 60 cells) has a value or a
`none` row: 39 cells have a valued row and 21 only `none` rows (data rows 870–875 and 992–1006), counted on 2026-12-15
by the gate's own rule (`meets_flow`). Cited flow needs exist for CH and ST, and thinly for BT. CO and SK have only a
September low flow from the upper Bulkley. GR and WCT have none in any source read. Spawning depth and spawning and
rearing velocity have values for every species (SK has no rearing-velocity cell); passage depth is `none` for BT and
WCT. Six sources that reached the collection late were read too (rows 1015–1070, below); none fills a cell that had
only a `none` row. The 38 rows after 1070 move three cells, all grayling's: spawning depth (3 to 5 valued rows),
spawning velocity (6 to 8) and rearing velocity (5 to 8). The five `FISH` rows among them fill no cell.

## How to read the rows

- **`instream_flow` is a flow need: the water a life stage needs while it is in the stream.** `discharge` is
  stream size: the MAD an intrinsic-potential model uses to say a stream is big enough. The two never mix. Of the
  45 `discharge` rows before #44, one was a need (Gottesfeld & Rabnett's migration low flow, row 121) and moved.
  Isaak 2015 and Boughton & Goslin 2006 give summer flows, but both use them to size streams, so they stay
  `discharge`. Boughton & Goslin's envelope (rows 310, 311, 318, 319) is still the nearest thing to an
  over-summer need for juvenile steelhead in a dry climate.
- **The unit is as the source wrote it:** m3/s, cfs, `percent MAD`, a `percentile` of a flow distribution (the
  90th is a high flow), or a `percent exceedance` (Q95, exceeded 95 % of the time, is a low flow). Never
  convert. Depth is in m, cm or ft, and velocity in m/s, cm/s or ft/s. A bankfull depth is stream size, so it is
  `m bankfull` and fills no cell. `0280` no longer rescales cm/s to m/s, and its m/km rescale is for bridge
  distance only.
- **`metric` is the flow statistic the need is held to.** It is `unstated` unless the source names one, and it
  is `unstated` on most rows: the BC standards name none. The Province's 2022 policy classes long-term mean monthly discharge,
  so its rows (1146–1149) are `monthly_mean`. Tennant asks for *instantaneous* flows (p. 10,
  recommendation 1). Warkentin et al. use mean August flow and Gottesfeld & Rabnett average September flow
  (rows 865, 866), both `monthly_mean`; Gottesfeld & Rabnett's salmon sentence (row 121) names no statistic and is
  `unstated`. DFO 2013 states its 30 % MAD as an instantaneous flow.
- **`bound`:**
  - `min` is a minimum flow.
  - `optimum` is a PHABSIM or WUA peak, Tennant's optimum range, the best class of a three-class scheme (Raleigh et
    al.'s base flow "excellent" class, 760, 1039, 1041), or a flow the source calls optimal or near-optimal.
  - `range` is a span between two limits.
  - The 30–200 % MAD standard has **no bound**: it is one minimum per stream, about 200 % of MAD in the smallest
    streams falling to 30 % in the largest. A program reading `min` would take 30 %, which is right only for big
    rivers. The equation is in the `qual` rows (809, 824).
  - The 2022 policy's sensitivity classes have **no bound** either: the value is a class edge (20 or 10 %), not a
    minimum (rows 1146–1149, below).
- **`species_code`** is the species measured, or the scope a standard states: `FISH`, `SALMON` or `SALMONIDS`
  (Al, 2026-10-07). A group-code row fills no cell, so a full grid means species evidence, not a generic floor
  copied seven times.
  - A curve that pools steelhead and resident rainbow is one row per named species: the ST row and its RB twin
    cross-reference each other.
  - Generic cutthroat is `CT`, never `WCT`. Ford's fry velocity of <1 cm/s comes from a study of Cascade
    Mountain cutthroat whose subspecies is uncertain (row 928).
- **The stage carries the season, and there is no month column.** A row's note names any months the source
  gives. To place a need in the year, join its stage to `life_history_timing.csv` (see the #42 join below). A
  year-round standard (DFO's 30 %, Hatfield 2003's lowest-month threshold) is coded `rearing` because the stage is
  required, and its note says it applies all year. That is a gap in the vocabulary. It costs no cell, because
  these are `FISH` rows.

## The generic floor (fills no cell)

- **BC (Ptolemy's standards).** These appear in Hatfield et al. 2002 Table 5 (rows 819–824; row 826 is the linear
  stand-in for the spawning equation on p. 43; the table's summer steelhead line is coded ST and listed under ST),
  Ptolemy & Lewis 2002 (rows 803–809 and 818; their steelhead PHABSIM optima are listed under ST) and Hatfield et al. 2003 (which restates Table 5, so it is not written again):
  - incubation, rearing and overwintering: 20 % MAD;
  - spawning and adult migration: 30–200 % MAD by stream size;
  - summer steelhead passage: 50–100 % MAD for days.

  These are the instream-flow standards of those 2002 and 2003 documents; the Province's 2022 policy, below, makes a
  different kind of statement. The Appendix A periodicity charts apply them to the Nechako,
  Ash, Cheakamus and Sinmax as worked examples. The Nechako conservation flow is marked preliminary.
- **Hatfield et al. 2003 fish-bearing threshold (row 847).** The 90th percentile of mean daily flows in the
  lowest-flow month, falling to the 20th percentile in the highest, interpolated between them. It needs daily
  flows; monthly means cannot reproduce it.
- **The Province's 2022 environmental flow needs policy (rows 1146–1149) and Iacarella et al. 2025 (1150).** The
  policy's risk assessment classes a month by its long-term mean monthly discharge as a percent of long-term MAD:
  above 20 % is low flow sensitivity, 10–20 % moderate and below 10 % high, defaults regions may adjust (p. 8). The
  classes weigh the risk of a withdrawal and state no need, so each edge is a `FISH`, `expert`, `monthly_mean` row with
  no `bound`, one for rearing and one for overwintering. The policy gives Ptolemy & Lewis's 20 % for summer and
  winter rearing flows just before the classes without saying its 20 % edge comes from it, so the rows are neither a second
  floor nor an independent source for the 20 % (rows 805, 806). Iacarella et al. score low and high flow as the
  minimum August and maximum May percent of MAD-monthly and give no threshold (1150, `qual`).
- **DFO 2013 (row 848).** Below 30 % MAD instantaneous flow, a more rigorous assessment is recommended. It is a
  screening level, not a need.
- **Tennant 1976 (rows 791–802).** Instantaneous flows as a percent of average flow, October–March / April–September:
  - 10 / 10 % is poor or minimum, short-term survival;
  - 10 / 30 % is fair or degrading;
  - 20 / 40 % is good;
  - 30 / 50 % is excellent;
  - 40 / 60 % is outstanding;
  - 60–100 % is the optimum range.

  Neuman & Newcombe's Okanagan variant halves the Montana flows (rows 788, 789).
- **Salmonids.** Raleigh et al. 1986 give a base flow ≥50 % of average annual flow as excellent and <25 % as poor
  (rows 760, 761). Bjornn & Reiser and Keeley & Slaney give generic spawning depths and velocities.

## By species (cells that are filled)

| species | flow need (rows) | depth, spawning / passage | velocity, spawning / rearing |
|---|---|---|---|
| CH | Ptolemy's standards on the Nechako (rows 832–835: 22 % spawning, 20 % incubation, rearing and overwintering) and Hatfield's 5.8 m3/s worked example (828–831); Warkentin et al. 2022, Nicola: mean August rearing flow below 10.6 m3/s (36 % MAD) drops productivity below replacement (862–864); Clear Creek, California: a WUA peak at 650 cfs (857) and the authors' recommended ≥600 cfs for September–December (858) | 14 rows: the ≥24 cm criterion (Levy & Slaney, 720, 721), HSI zero edges at 9–15 cm (Raleigh, 731, 738, 740, 742, 744) and 0.35–1.55 ft (Beecher, 762, 763, 766), Clear Creek's 0.8–7.0 ft HSC (849), observed redd depths (703, 704, 777) / 0.24 m passage (687–689); Bjornn & Reiser's ≥30 cm criterion (698) holds no value | 18 / 17 rows |
| ST | Ptolemy's summer steelhead passage, 50–100 % MAD (825, and 837 on the Ash); Ash and Cheakamus charts (836–846: 20 % rearing, incubation and overwintering; 34–45 % spawning and passage); PHABSIM optima from Ptolemy & Lewis (810–817: 12–128 % MAD, or 0.19–9.0 m3/s at named sites), which they contrast with the 20 % standard, and Hatfield's Salmon River run (827, 5.5 m3/s); Clear Creek, California: WUA peaks at 350 and 600 cfs (859, 860) and a recommended 200 cfs judged near the optimum (861) | 4 rows: ≥24 cm criterion (724), HSI edges at 0.65 and 0.4 ft (773, 853), observed 0.2–1.5 m (782) / 0.18 m | 4 / 4 rows |
| CO | upper Bulkley average September flow below 1 m3/s impairs adults reaching spawning areas (865); otherwise **none**: the coho HSI (McMahon 1983) ties rearing capacity to streamflow without a value (1036) | 3 rows: ≥18 cm criterion (722), Beecher's 0.15 ft zero edge (769), McMahon's ≥15 cm at preferred redds (1034) / 0.18 m | 2 / 4 rows; McMahon's preferred redd velocity 21–70 cm/s (1033) is an optimum and fills no limit cell |
| SK | as CO for migration (866); spawning and incubation **none** | 2 rows: ≥15 cm criterion (723), 0.15 ft zero edge (771) / 0.18 m | 2 rows / no cell (lake rearing) |
| BT | Nechako chart only: adult passage 40–80 % MAD (901); "rearing (adult and juvenile)" 55 % MAD, which is Ptolemy's *adult* rearing standard (902) | 4 rows (redd means 24–58 cm, 876; spawning-area depth 30–60 cm, 886; Ford's 0.15–0.84 m, 889; Beecher's 0.15 ft zero edge, 894) / **none** | 5 rows, ≤65 cm/s typical / 6 rows, fry ≤30 cm/s |
| GR | **none** in any source | 5 rows: Stewart et al. 2007 (905), Hubert et al. 1985 (914, 915), Stewart et al. 1982 (1241) and House 2021's incubating-egg sites (1242) / Hubert's passage curve: 0.3 ft zero edge (924), 0.4 ft minimum suitable (923) | 8 / 8 rows (new: 1249, 1251 / 1253, 1254, 1302) |
| WCT | **none** in any source | 3 rows (926, 929, 933) / **none** | 3 / 4 rows |

Each figure counts the cell's valued rows by the gate's rule (the species, stage and variable of the cell, a bound
on the cell's side, no `m bankfull`), recounted on 2026-12-15; where a cell lists no row numbers, find its rows by
those columns in `data/literature_evidence.csv`.

Of the 33 grayling rows after 1070, seven fill a cell (1241, 1242, 1249, 1251, 1253, 1254, 1302). Fifteen are rearing or
overwintering depths (1243–1248, 1287–1295), which the grid has no cell for; three are rearing-velocity optima
(1299–1301); seven have no bound (1250, 1252, 1296–1298, 1303, 1304: three `qual` rows and four single values); and 1185 is
the culvert-test velocity that stopped every spawning-run grayling under 300 mm.

Values are in each row's own unit and mix criteria, HSI zero edges and observed redd depths (row 777 is
deep-water spawning at Columbia dam outfalls, 4.0–8.1 m), so a single span across a cell's rows means
nothing; read the rows. The `none` rows (data rows 870–875 and 992–1006) name what was searched. Coho and sockeye are charted in
Hatfield's Appendix A without a standard of their own. The Ash River chart lists general standards under its
coho rows but names no species, so it is cited in the coho `none` notes, not coded as coho.

## Comparing a need with #42's monthly flows

- **Directly comparable:** `monthly_mean` rows in m3/s. Warkentin's August 10.6 m3/s is for the Nicola, and
  Gottesfeld's September 1 m3/s for the upper Bulkley. Compare them with the same month's modelled mean.
- **Comparable after scaling:** `percent MAD` rows. Multiply by the segment's MAD, then compare with the monthly
  mean of the stage's months. Most of these rows are `unstated`, so treating them as monthly means is an
  assumption, and a mild one only for the 20 % standards that run for months.
- **Stated on a monthly mean:** the 2022 policy's rows (1146–1149) class long-term mean monthly discharge as a percent of long-term MAD, so
  a modelled monthly flow divided by the segment's MAD sets against the 20 and 10 % edges directly. They are risk
  classes, so a month below an edge is not a failed need.
- **Not comparable with monthly means:**
  - `instantaneous` rows (Tennant, DFO), because a monthly mean hides the low days;
  - `percentile` rows (Hatfield 2003), which need the daily distribution, and Bradford & Heinonen's Q50 (1027),
    a median, not a mean.

  At gauges, `window_low_flow.md` (#227) gives each life-stage window's lowest day and lowest week (7-day minimum) by
  year: nearer the `instantaneous` rows than a monthly mean, though not the same statistic.

  #42 found that the model overstates drought low flows, so a modelled month that clears a need in a dry year is
  weak evidence that the need was met.
- **The timing table is the limit.** `life_history_timing.csv` has no `rearing` rows, no GR, and writes cutthroat
  as `CT` where this table writes `WCT`. It covers BULK and MORR for several species, and UFRA and COTR for CH alone
  (read 2026-12-15). Until it grows, a stage's months come from
  the source's own note or from the timing rows that exist.

## The six late sources (rows 1015–1070)

Read after the PR opened, with the same rules and two audit rounds:
- **Hatfield & Bruce 2000 (1015–1026).** Optimum flow (the WUA peak) regressed on MAD, pooled from western North
  American PHABSIM studies, for chinook, rainbow, steelhead and salmonids pooled, by stage. The paper prints
  equations only, so these are `qual` rows with the coefficients in the note. To use one, evaluate it at a
  segment's MAD. Brown trout and adults are left out. These are the regressions Ptolemy & Lewis and Hatfield 2002
  apply in rows 810–817 and 827.
- **Bradford & Heinonen 2008 (1027–1032).** A historic-flow method that recommends the median (Q50) monthly flow
  (1027). The authors read summer flow-reduction experiments as showing harm below about 10 % MAD (1028), which
  is a reading of experiments, not a standard. Four `qual` rows: the goals of a summer rearing flow (1029),
  winter incubation (1030, 1031) and overwintering (1032).
- **McMahon 1983, coho HSI (1033–1036).** Preferred redd sites at 21–70 cm/s and ≥15 cm. Winter fry seek water
  <15 cm/s. Rearing capacity rises with streamflow, but no value is given, so the coho flow cells stay `none`.
- **Raleigh et al. 1984, rainbow HSI (1039–1056).** Base flow ≥50 % of average annual flow is excellent and
  25–50 % fair. Spawning velocity is optimal at 30–70 cm/s and unsuitable below 10 or above 90 cm/s. Spawning,
  fry and juvenile SI curves. Steelhead winter velocities from Carnation Creek.
- **Hickman & Raleigh 1982, cutthroat HSI (1037, 1038).** Spawning velocities 11–92 cm/s and a 15 cm site depth.
  Its optimum (30–60 cm/s, pp. 5–6) is legible on the rendered page but missing from the scan's OCR, so it is
  quoted only through Ford (943).
- **Braithwaite 2011 (1057–1070).** Bear Lake (Bonneville) cutthroat in the Strawberry River, Utah: redd depth and
  velocity, and juvenile velocity, as central-50 % and central-95 % spans of use, by year. Coded `CT`.

**Reading the originals corrected a review.** Ford et al. 1995 had restated five of these values wrongly:
- a suitable span called optimal (954);
- a depth span the original never prints (955);
- cutthroat velocities given as rainbow (960);
- a 55 % "excellent" base flow that the original prints as ≥50 % (961, 963).

Those five rows are now `qual` statements that point at the original's rows. Seven more notes say where Ford and
the original agree or differ (936, 942, 943, 958, 959, 962, 964). A secondary source's number is not the
original's number until someone reads both.

## Left out, and why

- **Scans:** the store holds no text for the McMahon coho scan, and only a garbled layer for Raleigh 1984 and
  Hickman & Raleigh, so a store search will not find their values; rows from them go through `0280`'s OCR path.
- **Out of scope, not written:**
  - smolt (downstream) migration flows: `migration` is adult upstream passage;
  - adult holding;
  - rearing and overwintering depths, except grayling's (1243–1248, 1287–1295), which the table holds and the grid has no cell for;
  - values with no bound, by the salmon draft (the trout draft wrote four as `dist` rows with no bound, which fill
    no cell: the redd means 881–883, and 900, which its source does not call a mean or a limit);
  - equations with no tabulated values (Keeley & Slaney's regressions on fish length; the Washington toe-width
    method);
  - Baxter 1961, which is about Atlantic salmon.

  Both drafts' notes list the rest (`planning/archive/2026-10-issue-44-*/draft-*-notes.md`).
- **Scans:** Neuman & Newcombe's appendix depth and velocity tables are rotated and unreadable by OCR.
  Bjornn & Reiser's OCR garbles the "≥" depths, so those cells cite Levy & Slaney's text reproduction of the same
  tables, and the replacement PDF's text layer and OCR print its chinook ≥30 cm cell as "230", so row 698 is a `qual`
  row with no value.

## How the rows were checked

Every quote verifies in its PDF (`0280`; the log of 2026-12-14 verifies all 429 rows but the 21 `none` rows, which
quote nothing). Three rounds of meaning audit read every new row, or every row the
previous round changed, against its page:
- **Round 1:** 58 errors in 325 rows. The largest single cause was the drafter brief's own Tennant metric.
- **Round 2:** 24 errors in the 77 rows round 1 touched, several inside round 1's fixes.
- **Round 3:** 0 errors in the 44 rows round 2 changed, so the audit stopped there.

The 56 late rows (1015–1070) went through their own audit, which also read the review rows that cite the same
originals:
- **Round 1:** 5 errors in the 56 rows, plus 12 changes to second-hand rows (five Ford rows made `qual`).
- **Round 2:** 6 errors in the 17 rows round 1 changed, all inside its fixes.
- **Round 3:** 1 error in the 7 rows round 2 changed (row 954 again). Its fix was checked against the page, which
  ended the audit.

Every late error inside a fix had one cause: a note merged two nearly identical statements into one parenthesis.
In one, the text's edges were given to a plotted curve. In another, a review's row was cited as if it were the
original's.

Same-page groups with mixed kind, metric or unit were enumerated, 34 of them. Each is explained by its own
sentences or was fixed. Measurements and the full chain are in the #44 planning archive.

Re-verified on 2026-12-15 (#412): rows 1–1070 against the 2026-10-09 table, where 40 of the 391 flow rows were edited
in place (quote re-reads, and a respelled key on 497, 498 and 876–880) and only row 698 lost a value; and the 38 later
rows, 13 of which (the five `FISH` rows, the seven grayling rows that fill a cell and 1250) were read against their PDF
pages for meaning and match. The other 25 are gate-verified only.
