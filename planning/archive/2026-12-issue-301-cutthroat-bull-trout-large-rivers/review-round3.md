# Review round 3: the enumeration (#301, #564)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped), "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it", "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers". 22 headings not read.
- `code-check-r.md`: "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "A database driver's value is not a base R type — and it fails twice", "`summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column", "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it", "Inside a dplyr verb, a column named like a local variable wins", "`c(name = x)` keeps `x`'s own name, so a value from a named vector becomes `name.X`", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "`strsplit()` drops a trailing empty field, so a trailing separator vanishes", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires", "Numeric routines that err at their edge, and `round()`". 131 headings not read.
- `code-check-spatial.md`: "A name is not a key: `GNIS_NAME` matches features all over BC", "A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline, not at the confluence", "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is not edge type 1000 alone", "FWA lookup area follows watershed codes, so side channels get the river's", "A relation between FWA watershed codes is not a place". 97 headings not read.
- `code-check-shell.md`: none; the diff has no shell. 79 headings not read.

index, diff and changed files read from file (the long changed files in the checkout)

## Findings

Findings 1 and 2 are the mechanism again, each one filter further upstream than the last fix looked. No number in the tables disagrees with the logs.

- **[severity: bug]** research/large_rivers.md:19, 199-216 (the Pine, Sukunka and Seton rows, and the last column), 224-225, 260, 281-282; NEWS.md:3; research/README.md:30; planning/active/findings.md (the "11 catches in 50 visits" line) — **the evidence build had already dropped every visit with neither an area nor a fishing time, so "All its visits together caught them on 11 of 50" and "a few of 110 to 132 mm on the Pine" are false of the export.** `knw_fdis_quality()` drops them (its ledger: 1,593 visits, "sentinel effort, or neither fished area nor time"), so `visits_link.csv` never held them. They are in `sites.rds`, placed on the river, and their fish are in `fish.rds`.
  - **The Pine above 10 m³/s has 18 more such visits, 9 with bull trout:** 1 of 1 at 17 m³/s, 4 of 4 at 94, and 4 of 13 at 177 to 179. The 17 at 94 m³/s and up are from June and July 2008. Other placed visits to the Pine are also outside the 50: 10 whose catch held an unidentified fish, 6 on the connector at the mouth (2 caught bull trout, one of 235 mm), and one catch at 8 m³/s.
  - **The Pine's smallest bull trout are missing.** Visit `203207_1_1` (2013-09-08, 17.2 m³/s) measured fish of 70, 75, 75, 85 and 290 mm. It is at the same coordinates as `203205_1_1` and `203206_1_1`, made a week earlier, which the page does count. So "three were 110 to 132 mm and the rest 300 mm or longer" is wrong of what was measured, and the answer, the recommendation, NEWS and the README row repeat it.
  - **The table's last column says it holds the visits left out for no area, and does not.** The Sukunka reads 3 (0), and 3 more visits caught bull trout twice. The Seton reads 0 left out and no catch, and 5 more visits at 17 m³/s (2014) caught them twice. The Nanika River (Morice group, 29 to 30 m³/s) has no row, and both its visits (2007) caught a char recorded as bull trout or Dolly Varden, which `link` pools there.
  - **The Limits counts are of visits that recorded a time.** For bull trout above 100 m³/s "35, with 3 catches" leaves out at least the 13 on the Pine with 4 catches. For cutthroat, "24 visits" leaves out 3 empty ones on the open Elk (2012, 2018, 2019, at 55, 73 and 51 m³/s).
  - Remedy: list these visits too, or say that visits with neither an area nor a time were dropped before the count. Either way correct the Pine's sizes and drop "All". The "All its visits" line and the last column were added in round 1.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "A proxy is not the property"

- **[severity: bug]** research/large_rivers.md:178 and 287; planning/active/findings.md (the "14 records" line) — **"The Province's records add to the pond, not to the open river" and "There are none for cutthroat" are both false of one place: the Elk 90.6 km up, at 45.5 m³/s, in July 2007.**
  - The records log has a 15th young cutthroat above 40 m³/s: one `CT` (cutthroat, species not given), life stage Juvenile, 2007-07-04, at measure 90,642 m. It is on the open river, from a habitat survey and not a salvage, and the page counts it nowhere. "They name young cutthroat 14 times" is the `WCT` code alone, though the script's header says `CT` stands beside it.
  - The same collection is visit `89756_1_1` in the evidence (2007-07-05, area 94,500 m², catch `BT;CT;MW`). Its status for westslope cutthroat is `blocked`, because its cutthroat has no species, and its area is over the range. So it is in neither the left-out list, which skips blocked visits, nor the unidentified count, which reads only visits inside the area range. The page then says there are none.
  - Three cutthroat were measured there: 180, 281 and 470 mm. They bear on "Nearly all the fish measured above 40 m³/s were young".
  - Remedy: name the record and the visit, and narrow line 287 to visits with a usable area. Line 178 was rewritten in round 2.
  - **Rule:** code-check.md "One fact derived twice" ; code-check.md "A proxy is not the property"

- **[severity: fragile]** research/large_rivers.md:178-180 — **the 11 pond records are not 11 new findings, and the bullet reads as if they were.**
  - Three of the 11 are the page's own counted catches: `133710_3_1` and `133710_4_1` (October 2009) and `198708_3_1` (April 2012), matched on measure and date. The page says "visits already counted here" of the other 3 only, and gives "three of them in the pond" as a separate fact.
  - The four of 2020 look like one salvage filed twice: two project numbers, one permit number, one day, the same species, at 23,318 and 23,319 m and at 23,866 and 23,870 m.
  - So the pond gains 8 records at most, and 6 if the 2020 pairs are one filing. This bullet was rewritten in round 2.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** research/large_rivers.md:236 and 240-241; data-raw/large_river_use.R:28-29 — **"Across the province, the catches on the largest rivers are nearly all on one river" is true only of the unregulated visits, and the paragraph does not say so.**
  - Above 100 m³/s the evidence holds 255 catches: 45 unregulated and 210 regulated. The Iskut has 43 of them. The Columbia has 190.
  - The table just above includes regulated rivers, so a reader has no cue that this paragraph leaves them out. The script header makes the same claim ("nearly every catch of the other two on a large river is on one river").
  - Say "on unregulated rivers" in the bold sentence, before the shares, and in the header.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/large_rivers.md:159-165, 171 and 280-284; NEWS.md:3 — **the cutthroat table never got the left-out column that round 1 gave the bull trout table.**
  - On the Elk at 10 to 19 m³/s, 4 more visits caught cutthroat 3 times and measured 19 fish, 11 of them under 70 mm. The page does not mention them.
  - Above 40 m³/s the page accounts for 24 visits with no area and the Kettle's 203. It leaves out four empty ones: three in the pond (3 to 8 m²) and one on the Duncan (10,750 m²).
  - 17 of the 24 are empty visits to the Kootenay (2015). That is the one river the page says "could have shown them", and line 184 gives only 9 visits there.
  - NEWS says "9 of 28 electrofishing visits to the Elk River" with no word that these are the counted ones. The evidence holds 34 on that stretch, 10 of them with westslope cutthroat.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** research/large_rivers.md:170 — **"The dam is small" is not in the source, and the dam database says otherwise.** Hagen 2008 (p. 33) gives Elko Dam as 10 m high and 66 m long. The dam table in the project database (`cabd.dams`) gives 15.5 m and the size class "Large". What is small is the pond, about 1 km. Say that.
  - **Rule:** none

- **[severity: fragile]** research/large_rivers.md:171 (and planning/active/findings.md, "km 26, 50 to 51 and 90") — **"at three places 26, 50 and 90 km up" is cut down, not rounded.** The catches are at 26.7, 50.9 and 90.4 km, so 27, 51 and 90. The log groups by `floor()` of the kilometre and the page took its labels as distances. The pond's visits are at 23.5 to 23.9 km, which the page gives as "about 23".
  - **Rule:** code-check-r.md "Numeric routines that err at their edge, and `round()`" ; code-check.md "One fact derived twice"

- **[severity: fragile]** data-raw/large_river_records.R:65-66 — **the comment says the connector at each mouth is "on that water's flow", which is true of the Elk's alone.** On the other three the connector carries the river's own flow: Pine 182.3 against 182.3 m³/s on the next segment, Bulkley 187.6 against 187.6, Morice 97.5 against 97.5. The Pine's 10 bull trout records at its mouth are left out on that reason. No figure on the page moves. The comment was written in round 1.
  - **Rule:** code-check-spatial.md "A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline, not at the confluence"

**The code.** No fault found in what the two scripts compute. The gaps in findings 1 and 2 are in what the inputs and the left-out pass hold, not in the arithmetic.

## The enumeration

The population was built from the diff: every sentence, table row, heading and comment that holds an added or changed line. **228 members.**

| file | members |
|---|---:|
| research/large_rivers.md | 167 |
| data-raw/large_river_use.R (comments) | 30 |
| data-raw/large_river_records.R (comments) | 14 |
| NEWS.md | 7 |
| data-raw/README.md | 5 |
| inst/NOTICE.md | 2 |
| CLAUDE.md, research/README.md, research/review_grades.md | 1 each |

Copies elsewhere: two in planning/active/findings.md, named above. None in the vignettes, the other research files or planning/backlog.md.

| settled by | members |
|---|---:|
| recount from the evidence, `sites.rds` and `fish.rds`, with none of the scripts' functions | 73 |
| the repo's own code, tables and history | 70 |
| no claim of their own (headings, lead-ins, table headers) | 28 |
| the cited PDF page | 19 |
| the use log alone | 15 |
| the Province's records, queried and the script rerun | 8 |
| `link` at v0.121.0 | 7 |
| the database (Atlas segments, flows, dams) | 5 |
| not settled | 3 |

29 members are touched by the findings above. The rest hold.

**The lines round 2 changed**

- **11 of 14, and the other 3:** the counts are right for the `WCT` code. All 11 are Elko salvages at 23,318 to 23,870 m, and the dam is at 22,912 m. The other 3 are `108577_1_1`, `150588_6_1` and `129321_1_1`. What the bullet omits is in findings 2 and 3.
- **"Four of the nine catches above":** right by the surveys' titles: `133710_3_1`, `133710_4_1` and `198708_3_1` in the pond, `108577_1_1` at 50.9 km.
- **"32 to 45" and "45 and 32", in every copy:** right. The flows are 45.4916 and 32.1883 m³/s.
- **"No record changes side of a limit":** the step is right. The Elk goes from 35.86 to 45.49 at 90,822 m, and Michel Creek's mouth is at the same measure. All 143 evidence visits on the four rivers carry the same flow in both loads.
- **Cayoosh Creek and the unnamed line:** both rows are right (17.3 m³/s, one empty visit each).

**Also recounted and right:** every visit, catch, stream and group count for the two species in `data/large_river_use.csv`'s class rows; every cell of the two river tables against the evidence; 99, 71, 51, 11, 9, 106 of 267, 39 in 4 groups and 9 of 302; 693, 1,479, 210, 160, 661, 627 and 14; the pooled-code counts; the 85 km. `large_river_records.R` was rerun, and its log equals the committed one but for the commit in line 1. No visit in the full FDIS build is placed on the Bulkley below the Morice's mouth, and one is on the Morice.

**Not settled**

- **The ages** of the chinook and coho (line 99): the age table is not on this Mac.
- **What the report search covered, and "We found nothing there"** (lines 244 to 246): the search was not repeated.
- **In part, "No record changes side of a limit":** the older load is not in this database, and no visit lies on the lower Bulkley to compare.

**Private text.** The added lines read here were looked over for home paths, host names, ports, logins and client names. None seen. No scan was run.
