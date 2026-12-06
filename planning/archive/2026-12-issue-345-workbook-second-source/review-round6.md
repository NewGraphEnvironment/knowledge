# Code-check round 6 of #345: the merge of origin/main, the #359 fold, the NEWS line

## Checklist read

`code-check-python.md` read in full. Mechanisms in `code-check.md` read as prose (every H3 under `## Mechanisms`, tables
and evidence blocks skipped). By heading: nothing in `code-check-r.md`, `code-check-shell.md` or `code-check-spatial.md`
names a tool or shape in this round's diff, which is Markdown prose (`research/grayling_habitat.md`,
`research/README.md`, `NEWS.md`) and a merge; the R, shell and spatial index lines were read, none applies. The rules
that bear are `code-check.md` "A guard's scope, escape hatches, and remedies" (its "Compression runs both ways"
paragraph), "A fix lands in one of two callers that share a harness" (its merge paragraph) and "A relative descriptor"
from agent-operations §3. Index, diff and changed files read from file.

## Method

Pre-fold `git show 66622a19^:research/grayling_habitat.md` against the folded file (`66622a19`, identical to HEAD).
Tables: every `|` line extracted from both and compared with `cmp`: identical, same count. Prose words (lines outside
fences not opening with `|`): 4,040 before, 2,615 after. Each sentence citing a data row was read against that row of
`data/literature_evidence.csv` (quote and note, read with Python's csv module), each capture-record sentence against
`scripts/logs/habitat/20261126_grayling_use.txt` and `data/gr_use.csv`, each workbook sentence against
`scripts/logs/habitat/20261206_grayling_workbook.txt` and `data/gr_use_workbook.csv`. The merge: `git diff 0d34a5dc
ae92aa5e` and `git diff da530db1 ae92aa5e` on `NEWS.md` and the research file, and main's added lines grepped for the
old effort read.

## Findings

- **[severity: bug]** research/grayling_habitat.md:118 — "The 54 steeper visits caught 5, too few to read." The fold
  deleted the sentence before it ("At 5.49–8 % grayling were caught on 2 of 152 visits"), which was the anchor of
  "steeper". The preceding sentence now ends at "every class up to 5.49 %", so "the 54 steeper visits" reads as the
  visits steeper than 5.49 %, which are 206 (152 + 49 + 5) and caught 7. The 54 are the visits steeper than 8 %. Fix:
  "The 54 visits steeper than 8 % caught 5" (or restore the 5.49–8 % clause).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression drops the condition)

- **[severity: bug]** research/grayling_habitat.md:197 — "`data/literature_evidence.csv` holds 115 grayling rows
  (data rows 1190-1304)". The pre-fold sentence said "115 grayling rows from #140". The table holds 145 GR rows (data
  rows 903-1304; the 30 before #140 are what NEWS's #140 entry calls "the table held 30"). Dropping "from #140" turns a
  true count of one issue's rows into a false count of the table's. Fix: restore "from #140".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression drops the condition)

- **[severity: bug]** research/grayling_habitat.md:232-233 — "For spawning, a constructed 3.0 m channel drew spawners
  (1203); every other source calls spawning streams small, names rivers, or both, with no width". The pre-fold sentence
  read "apart from the review's class every other source …". The Northwest Territories review's class, cited two
  sentences earlier (1202, 1214), is spawning and rearing habitat about 10 m wide: row 1202 is
  `spawn_channel_width_min`, "Small (~10 m wide) …". So "every other source … with no width" is now false for 1202.
  Fix: restore "apart from the review's class".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression drops the condition)

- **[severity: bug]** research/grayling_habitat.md:231-232 — "other sources place juveniles and fry in small
  tributaries or mainstem margins, with no width (1217, 1218, 1274)". The pre-fold sentence said "or possibly along
  mainstem margins". Row 1274's quote is "the mainstem shore margin areas may be the most important rearing location",
  and its note opens "Hedged ('may')". The fold drops the hedge, so the sentence states as placed what the source
  offers as possible. Fix: "or possibly along mainstem margins".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression drops the condition)

- **[severity: bug]** research/grayling_habitat.md:251 — "grayling as \"more limited to cooler fifth order streams\"
  (1233 …)". The pre-fold quote was "appear more limited to cooler fifth order streams". Row 1233's note: "hedged
  ('might', 'appear')". Cutting "appear" from the front of the quoted fragment keeps the words verbatim but drops the
  hedge, so the sentence now relays an unhedged claim. Fix: restore "appear" inside the quote.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression drops the condition)

- **[severity: bug]** research/grayling_habitat.md:183-184 — "Since `0250` keeps a site only where a kept species was
  caught, these are presences without the visits that missed grayling". The pre-fold sentence gave two facts: 0250
  keeps a site only where a kept species was caught, *and* these are only the sites where a grayling was. The fold
  keeps the first and makes it the cause. But 0250's rule alone does not drop grayling misses: a site where another
  kept species (BT, CH …) was caught and grayling was not is kept. What makes these presences only is that this file
  takes only the sites with grayling. The causal link the fold added is wrong. Fix: "These are only the sites where a
  grayling was caught, so they are presences without the workbook visits that missed grayling, …".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a sentence that gained a causal link)

- **[severity: fragile]** research/grayling_habitat.md:151 — "The pattern holds under a logit link and with
  river-polygon visits added back". Before the fold the sentence named what holds: "channels under 2 m, MAD under
  0.021 m³/s and gradients of 5.49–8 % stay low". Now "the pattern" is unanchored and follows straight on from the
  paragraph's "every interval holds 1" and "the four visits over 5 m³/s caught none". The log's sensitivity table gives
  point ratios only, no intervals, and with river polygons kept the 5-20 m³/s class reads 2.053. So the sentence now
  claims more than the log shows. Fix: name the lows again ("the low classes stay low under a logit link and with
  river-polygon visits added back: channels under 2 m, MAD under 0.021 m³/s, gradients of 5.49–8 %").
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression drops the condition)

- **[severity: fragile]** research/grayling_habitat.md:79-80 — "So the retune says nothing about the width floor or the
  exception." The pre-fold reason was that the proposed start moves only the gradient, to where every one-SE pick
  already was. The fold makes it follow from the pick sitting two parts from the best on size and exception. That is a
  different reason, and a weak one: a pick that sits off the best on width says the data cannot tell those rules
  apart, which is what the earlier text meant by the retune being uninformative there. Fix: restore the pre-fold
  reason ("The proposed start moves only the gradient, to where every one-SE pick already was, so the retune says
  nothing about the width floor or the exception").
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a sentence that gained a causal link)

## The merge (ae92aa5e)

Both sides kept. `NEWS.md`: main's `# knowledge 0.10.3` entry (#344, #264, #292) is below the branch's development
heading, which holds both branch bullets (#346, #333); `DESCRIPTION` reads 0.10.3. The research file's header carries
main's life history pointer ("the six life history files from `research/grayling_forms.md` …") and the branch's
2026-12-06 date, #346 and `20261206_grayling_workbook.txt`; main's body edits (the spawning, fry, summer and movements
pointers in the opening and the gradient section) are in the merged file. Main's added lines carry no copy of the old
effort read (grepped for `coded \`EF\``, `EF-coded`, `rows coded`, `knw_fiss_visits`).

## The NEWS line (90c67994)

"`research/grayling_habitat.md` reads as one topic statement under the research-file check's limits (#359), with the
workbook records read again on the fixed effort read." Holds: 2,615 prose words; the workbook sentences are #346's
rerun (log `20261206_grayling_workbook.txt`). #359's title is the fold.

## research/README.md's row

The appended clause holds against the file: workbook sites mostly on large rivers (300 of 315 on a segment), 10 on
small and mid-sized streams, 5 with the fished area the reader takes (log funnel `sites_ef_effort` 5), "one topic
statement since #359". The rest of the row is unchanged by this round.

## Every sentence of the folded file

Line numbers are the folded file's. "Holds" means it says only what the pre-fold sentence and its source say.

Header (3-11): dates, issues, producers, status: holds (2026-12-06 covers the workbook rerun; the log is
`20261206_grayling_workbook.txt`, every workbook number in it).

In brief
- 15-16 link's six values: holds (unchanged).
- 16-17 "set to get the work started": holds.
- 17-20 spawn in spring in tributaries and mainstems; fry in slow, shallow margins; summer and winter vary by study:
  holds (pointers to the four life history files kept).
- 22 Gradient: no source gives a limit, some tie steeper reaches to less use or spawning: holds.
- 22-24 gradients given mostly under 2 %, sites to 6.96 %: holds (1263).
- 24-26 catch rate does not fall at 2.49 or 3.49 %; none detectably lower to 5.49 %; 2 of 152 at 5.49-8 %: holds on
  the main reading (the river-polygon caveat dropped from the brief is kept at line 151).
- 27 Width: no source gives a minimum: holds.
- 27-28 found from about 1 m; juveniles in Alaska selecting 1-8 m; 3 m channel drew spawners: holds (1272, 1215, 1203).
- 28-29 low under 2 m, where few visits caught any fish: holds (any-fish 0.215, 0.149 in `gr_use.csv`).
- 30 MAD: no limit; flows of other kinds, below detection to about 400 m³/s: holds (1277, 1226).
- 30-32 lowest under 0.021, few visits caught any fish, not lower given fish: holds (0.314; any-fish 0.143; 0.939).
- 34-36 most captures, Hagen's segments and workbook sites in large rivers: holds.
- 36 small-stream thresholds thinnest: holds.

The baseline we propose
- 40 two changes, four kept: holds.
- 40-42 rearing to 5.49 %, firmly carried: holds.
- 42-43 spawning from 3 m, placeholder on one channel: holds.
- 43-45 spawning gradient grounded; rearing width and MAD floors placeholders: holds.
- 45 each value a register row: holds.
- 56-57 row numbers; "In link" held by the test: holds.
- 61-62 one-SE region, closest to the start, start chooses among equals: holds.
- 62-64 retune on the published evidence moved nothing; repick on #92's moved nothing: holds.
- 64-66 proposed `default` is the pick on the published tables, link's outside; on #92's still outside: holds (table).
- 66-67 distances and the flow start defined: holds.
- 76 at 1.96 SE the region holds each start on the published tables: holds.
- 76-79 best rules; pick two parts from them; flow pick one and two: holds (table checked part by part).
- 79-80 "So the retune says nothing about …": changed meaning (finding above).
- 80-81 no independent check of the rearing gradient (#280's plan gate): holds.
- 81-82 spawning not retuned, `GR_spawn` `no_response`: holds.
- 84-85 `START=register` replaces values, keeps the grid, logs the md5: holds (compressed).
- 85-86 control reproduced all 7,740 scores; proposed equal: holds.
- 87-88 `baseline_repick.R` gives the picks from a saved table after checking its own: holds (#92's table is pinned in
  the script at `5500b94a`).

Where grayling were caught
- 92-94 population, 1,580 visits, 45 groups, 229 with grayling, three variables: holds.
- 94-96 rate ratio definition: holds.
- 96-98 cloglog, 200 stream refits: holds.
- 98 underpowered rule: holds.
- 100-101 882 of 1,231 in double-line rivers, by edge type: holds (same counts as before).
- 102-103 river polygons left out, 229 scored, small and mid-sized streams: holds.
- 117-118 no fall across 2.49 or 3.49 %, every class to 5.49 % holds 1: holds.
- 118 "The 54 steeper visits caught 5": changed meaning (finding above).
- 131-132 a quarter to a third under 2 m, 0.6 at 2-4 m: holds.
- 132 any-fish ratios 0.15-0.47: holds (0.149, 0.215, 0.473).
- 132-134 given fish, no class lower beyond its interval: holds.
- 147-148 a third under 0.021; any-fish 0.143; 0.939 given fish: holds.
- 148-149 0.021 to 5 m³/s intervals hold 1; four visits over 5 caught none: holds.
- 151-152 "The pattern holds …": changed meaning (finding above); the 0.62-0.78 range holds.
- 152-153 access code 2 never used: holds.
- 153-154 summer electrofishing, 1,357 of 1,580, 175 in May-June caught on 11: holds.

What the fish data submission workbooks add
- 158-160 388 sites, 1,100 fish, 23 reports, Upper Peace 308, presence species: holds (log).
- 159-160 1,544 dropped as in FDIS: holds.
- 160-161 the rest mostly boat (236), angling, `RS`, `TN`: holds.
- 161-162 reader takes effort from backpack rows; 24 of 25, 17 with area: holds (log line 40, funnel 17).
- 162-164 boat never scores (#345's plan gate): holds.
- 166-167 placement on the published build with its own line's attributes: holds (compressed).
- 179 300 of 315 in double-line rivers, 245 at 5 m³/s or more: holds.
- 179-180 the 71 with no segment on side channels and connectors: holds (log: 7 + 45 + 19 on 1100, 1350, 1450).
- 180-181 10 stream sites in FDIS's classes (eight to 3.49 %, all but one at 0.021 or more): holds (`gr_use_workbook.csv`).
- 181-182 5 carry the fished area; no tuning reads them: holds.
- 182 one within 50 m of an FDIS visit, same stream and month: holds (log line 91).
- 182-183 change nothing above or in the baseline: holds.
- 183-184 "Since `0250` keeps …": changed meaning (finding above).

Hagen et al.'s critical-habitat segments
- 188-189 85 segments, six core areas, each line once, connectors out: holds.
- 189-191 1,726 km, 93 %, MAD 30, width 57, over 99 % under 2.49 %: holds.
- 192 fry 37 m³/s, spawning 24 m³/s: holds.
- 192-193 where grayling live, not where small-stream rearing stops: holds.

What the literature says
- 197 "holds 115 grayling rows": changed meaning (finding above).
- 197-198 verbatim, audited, cited by data row: holds.
- 198-199 most say where found: holds.
- 203-204 reviews "medium", "low", "relatively low" (1190, 1193-1195, 1197): holds.
- 204-205 one sentence passed down three reviews: holds.
- 205-207 Stamford relays low-gradient middle reaches (1196); report found gradient poor at watershed scale (1264);
  juvenile sites to 6.96 % (1263): holds.
- 209-210 Adsett Creek marginal upstream (1266): holds.
- 210-211 Table and Anzac, Cowie and Blackman p. 9: holds (the file pointer dropped; the claim keeps its page).
- 211-212 Atigun spawning where gradient and scour less severe (1255): holds (row: lakes, side channels, tributaries
  "where the stream gradient and scour are less severe").
- 212-213 steep canyons suggested, Hawkshaw and Shrimpton p. 25: holds (passive voice keeps it a relayed suggestion).
- 213-214 Adsett densest in steep sections (1267): holds.
- 214-215 Stamford judge pools in clear moderate-gradient reaches a key need: holds ("judge" carries the hedge;
  `grayling_summer.md` line 102 words it the same way).
- 217-218 Williston reach values (1258, 1259, 1262, 1260, 1261): holds.
- 218-220 27 sites 0-6.96 % (mean 1.22), 30 without 0-12.55 % (1263): holds.
- 220-221 maximum gradients under 2.6 %, one possible reason (1264): holds (row note: the authors add it).
- 221-222 Osilinka reach inferred from fry (1257): holds.
- 222-223 Little Smoky 0.08-0.33 % (1201, 1268, 1269): holds.
- 227-228 Alaska juveniles 1-8 m, against over 14 m (1215, 1216): holds.
- 228 adults averaging 10 m (1216's note); preferences: holds.
- 228-229 NWT class about 10 m (1202, 1214): holds.
- 229-230 Williston juvenile sites 0.96-43 m (1272): holds.
- 230 Parsnip 60-70 m seining (1271): holds.
- 231 yearlings favoured the turbid Parsnip (1273): holds.
- 231-232 "small tributaries or mainstem margins": changed meaning (finding above).
- 232-234 "every other source …": changed meaning (finding above).
- 238-240 Table 12.9, Parsnip 142, Ingenika and Nation (1278-1281): holds.
- 240-241 0.21 and 0.25 in the channel (1224, 1225): holds.
- 241 Adsett 1.5 (1276): holds.
- 241-242 0.096-33.90 across 34 location-years (1223): holds.
- 242-243 Fond du Lac about 400 (1226): holds.
- 243 Interior Alaska bog streams (1228): holds.
- 243-245 Adsett below detection to 2.2 (1277); Sukunka 1-15 and 21-65 (1229, 1230): holds.
- 249-250 juveniles absent below fourth order, order a poor predictor (1231): holds ("found" keeps it to their study
  streams, as the row says).
- 250-251 Stamford relays "e.g. 4th order and larger" (1232): holds.
- 251 "more limited to cooler fifth order streams": changed meaning (finding above).
- 251-252 neither original has a fifth-order statement: holds.
- 252-253 Adsett second-order, spawning apparently, fry reared there (1283, 1284): holds.

What this is not
- 257-258 no source sets a limit; values where found, many large Williston rivers: holds.
- 258-260 capture records summer EF on small streams, captures mostly on river polygons, none aimed at spawning;
  workbooks add 10 sites: holds.
- 260-261 baseline rests on that, thinnest where link needs it: holds.

Count: 8 sentences changed meaning, every other sentence holds; tables byte-identical.
