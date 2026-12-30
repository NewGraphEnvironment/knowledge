# Review round 5: the enumeration, once more over the sentences (#301, #564)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped), "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it", "An assertion that matches an interpolated value cannot see the claim around it". The other H3s not read.
- `code-check-r.md`: "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "Numeric routines that err at their edge, and `round()`", "`summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column", "Inside a dplyr verb, a column named like a local variable wins", "`paste()` with a zero-length argument returns length ONE, not zero". The rest not read.
- `code-check-spatial.md`: "A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline, not at the confluence", "FWA main flow is not edge type 1000 alone", "A name is not a key: `GNIS_NAME` matches features all over BC", "A relation between FWA watershed codes is not a place", "FWA lookup area follows watershed codes, so side channels get the river's", "FWA `upstream_route_measure` misses the next segment's start" (its last lines cut off). The rest not read.
- `code-check-shell.md`: none; the diff has no shell.

The prepared diff equals `git diff <merge base>...HEAD` byte for byte. Read from it or from the checkout: the round 4 fixes, both scripts' headers, `large_river_use.R` and the page in full, and the branch's changes to the other copies; `large_river_records.R` past its first 110 lines, and the earlier rounds' files in the diff, were not read again.

index, diff and changed files read from file

## Findings

Every number round 4's fixes wrote on the page is right. What is left is one false statement in the issue draft for `link` and three places that name a set wider than the one counted.

- **[severity: bug]** planning/active/link-issue-draft.md:12 and 17 — **only one of the two contract files carries the sentence the draft quotes.** The draft says `review_tiles_v1.yaml` and `review_segment_v1.yaml` both carry a limit that ends "Westslope cutthroat on the Elk River was not checked."
  - At link v0.121.0 and on its main branch (`c5152d18`), that sentence is in `review_tiles_v1.yaml` alone. In `review_segment_v1.yaml` the note is a comment that ends "Westslope cutthroat, open above 40 m3/s since link#700, was not part of that count."
  - So the task "Replace the last sentence of that limit, in both contracts" points at a sentence the second file does not have. Quote each file's own ending.
  - Written in round 4's fixes.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** research/large_rivers.md:231 and 287 — **"21 visits" in the pond above Elko Dam is the counted visits, where the words name all of them.** The export places 24 there, at 23.5 to 23.9 km. The other three (2008 twice, 2011) fished 3 to 8 m².
  - Line 231 sits in the bull trout section, whose table is of "every visit the export places", and the Pine's bullet after it uses that total ("20 of its 81"). Line 287 says "the 21 visits just above it are to a pond".
  - The catches do not move: the three caught neither species. Line 176 says "counted" and is right. Say "21 counted visits" in both places.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** data-raw/large_river_use.R:31-33 and data-raw/README.md:70-71 — **"every other visit the export places on those rivers ... is listed" misses the two on the Nanika.** By the flow of their own segments the export places 376 visits above 10 m³/s in the five groups, and the log lists 374.
  - Round 4 noted this of the script comment, and its fixes changed the page and `findings.md` but not the comment. The README says the log lists "each river above 10 m³/s in the review map's groups", and the Nanika, at about 30, is only named in the line on visits with "no flow to read".
  - Say that a visit is listed where a kept visit on its river gives a flow.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** the body of issue #564, its bullet on cutthroat above 40 m³/s — **it still says the three groups "hold no cutthroat below a natural barrier",** the sentence round 4 found false and the page no longer says. Two visits dropped for distance caught them there. The issue is public and is not a file in this diff.
  - **Rule:** code-check.md "Documentation Staleness"

## The fixes of round 4, one by one

- **The Illecillewaet and Duncan sentences:** right. `73760_82_1` and `118417_1_1` lie 222 and 230 m from their streams, past the 200 m limit for a pick no code confirms. Neither has a natural barrier downstream on the published network. The Duncan one is 10 fish of 35 to 50 mm, on a side channel that carries the Duncan's own code. A third uncounted catch, on Enterprise Creek in the Slocan group, was dropped for its stream code and sits above a barrier, so "two" is complete.
- **The Nanika:** right. Segment flows of 30.0 and 28.9 m³/s; three fish each under the code for either char, 97 to 185 and 49 to 88 mm; no evidence visit on that line.
- **"Mostly regulated":** right. The Bridge has 133 regulated, 18 not and 18 with no flag; the Seton 12, 1 and 13.
- **The unnamed line and the sum:** right. The rows add to 74 visits and 51 counted, as the log does.
- **The nine placed visits:** nine, six on the Elk, and each is in the right row by its own segment's flow. Elk: 15, 15, 45, 51, 55 and 73 m³/s. Flathead: 13 twice, where the borrowed flow reads 23. Wigwam: 17. The Wigwam one caught cutthroat and measured none.
- **No fished area, unregulated:** right for all five: 24 with 9 catches, 46 with 18, 40 with none, 24 with 1, 35 with 3.
- **The `sites.rds` guard:** stops on a different file, a missing file, a ledger without the row and a ledger with the row twice; passes on the published file. The ledger it reads names the md5 of the copy here.
- **The "borrowed" class:** all four blocks it changed equal my recount, 130 rows of 130. The rest of the log is unchanged but for its first line.

## The enumeration

A member is one statement of a count, share, set, range, quantifier or absence. A sentence with several numbers from one count is one member; each row of the two river tables is one.

**154 members: 143 true, 5 false or wider than the count, 4 not settled, 2 carried from round 4 without a second reading.** The 5 are the first three findings.

The letter is the file and the number its line: P the page, N `NEWS.md`, R `research/README.md`, C `CLAUDE.md`, D `data-raw/README.md`, O `inst/NOTICE.md`, V `research/review_grades.md`, L the issue draft, S `large_river_use.R`, E `large_river_records.R`. "Placed" is every visit the export places; "counted" is the population of the rates. Under filters, "named" means the page names them.

| # | where | statement | what its words name | what it was counted on | filters between | verdict |
|---:|---|---|---|---|---|---|
| 1 | P11 | chinook, coho and steelhead limits 100, 40, 60, cleared in link 0.120.0 | link's tuned build | `rear_mad_max` at v0.119.0 and v0.121.0 | none | true |
| 2 | P12 | caught above the limit on 9 and 15 rivers | unregulated rivers | counted visits | area, barrier, range | true |
| 3 | P12 | no comparison shows clearly less use | the ratios fitted | all 12 limit rows of the CSV hold 1 | none | true |
| 4 | P17 | cutthroat at four places, 45 to 55 m³/s, one the pond | the Elk | counted catches, km 24, 27, 51, 90 | counted; the uncounted tenth is at km 91, the fourth place | true |
| 5 | P18 | contradicts the limit on one river; `link` holds it outside the review map | link today | 40 in `default` and `default_tuned`, open in `default_tuned_review`, v0.121.0 to v0.126.0 | none | true |
| 6 | P18 | other rivers hardly test it | other unregulated rivers above 40 | 71 counted visits; no visit dropped or uncounted there caught cutthroat either | none that matters | true |
| 7 | P19 | first-year bull trout at 32 to 45 m³/s | the Elk | 9 fish of 59 to 67 mm on two visits | none | true |
| 8 | P19 | a few of 70 to 132 mm | the Pine | 7 of 23 measured, every placed visit | none | true |
| 9 | P24 | chinook 172, 61, 9 rivers, 8 groups | unregulated above 100 | counted | page says so in Limits | true |
| 10 | P25 | coho 224, 95, 15 rivers, 13 groups | unregulated above 40 | counted | same | true |
| 11 | P26 | steelhead 177, 0 | unregulated above 60 | counted | same | true |
| 12 | P27 | cutthroat 99, 9, 1 river, 1 group | unregulated above 40 | counted | same | true |
| 13 | P28 | bull trout 173, 45, 3 rivers, 4 groups, 43 on the Iskut | unregulated above 100 | counted; with every placed visit it is about 51 of 58 on the Iskut | same | true |
| 14 | P30 | no reservoir and no regulation of 10 % or more recorded | visits of the first table | the `regulated` flag's code | none | true |
| 15 | P43 | cutthroat's 40 has no row in our evidence table | the literature table | no upper flow row for either species | none | true |
| 16 | P43 | `link` took it from bcfishpass's example file | link | round 4's reading, not repeated | - | true by round 4 |
| 17 | P44 | 40 in `default` and `default_tuned`, open only in the review config | link 0.121.0 | read at the tag | none | true |
| 18 | P45 | bull trout has no upper flow in any of the three | link 0.121.0 | 9999 in all three | none | true |
| 19 | P49 | what counts as a visit | both species | the population code | none | true |
| 20 | P52 | every unregulated visit above a limit is on a river polygon | four species | 172, 224, 177, 99 of the same; and 173 of 173 for bull trout | counted | true |
| 21 | P53 | the tuning's population holds none above the limits, none for bull trout above 100 | unregulated | log lines, 0 for all five | none | true |
| 22 | P56 | regulated visits take no part in the answer | the answer | first table is unregulated | none | true |
| 23 | P102 | Iskut 83; Kitlope and Tezwa 50 and 51; outside, 19 of 39 on 6 and 44 of 90 on 12 | unregulated above the limits | counted | none | true |
| 24 | P113 | 13 groups; only the Lower Iskut; 2 of 40; 78; 16 left out | steelhead, unregulated | counted, and the blocked visits | none | true |
| 25 | P116 | rainbow trout on 35 of 177, most under 70 mm | the same visits | 52 of 82 measured | none | true |
| 26 | P121 | one visit on either river above 40, no area and no catch | every placed visit on the two main stems | 1, at km 5 of the Morice | none | true |
| 27 | P122 | the Bulkley 112 to 188 over 165 km; the Morice 67 to 98 | main stems | records log | connector and lake left out | true |
| 28 | P123 | the workbooks cover neither river | workbooks read | five groups, neither BULK nor MORR | none | true |
| 29 | P148 | 29 places; rainbow 28, chinook 29, coho 14, steelhead none | 1999 survey, Bulkley above the limits | records log | none | true |
| 30 | P150 | steelhead at 3 of its 32 other places | the survey off the Bulkley | database, all in the Sustut group | none | true |
| 31 | P151 | 11 fry records are releases | Morice, 1983 to 1988 | 5 and 6 in the log | none | true |
| 32 | P156 | cutthroat drawn in the Elk River group alone | the review map | the other four groups have no visit in its range | none | true |
| 33 | P157 | more than 40 over 85 km, Sparwood to Lake Koocanusa | the Elk's channel | 85.2 km; the step is at Michel Creek | connector left out | true |
| 34 | P157 | every visit the export places on the group's larger rivers | placed visits above 10 m³/s | 74 of 74 in seven rows; own flows checked for the nine borrowed | none | true |
| 35 | P162 | Elk over 40: 38, 28, 10, 20 fish, 6, 13, 1 | placed | 34 on their own flow and 4 borrowed | none | true |
| 36 | P163 | Elk 32 to 34: 2, 2, 1, 2 fish | placed | same | none | true |
| 37 | P164 | Elk 10 to 30: 16, 10, 10, 47 fish | placed | 14 and 2 borrowed; 7 counted and 3 uncounted catches | none | true |
| 38 | P165 | Fording: 4, 4, 4, 32 fish | placed | same | none | true |
| 39 | P166 | Wigwam: 8, 7, 5, 18 fish | placed | 7 and 1 borrowed | none | true |
| 40 | P167 | Flathead: 5, 0, 0 | placed | 3 and 2 borrowed | none | true |
| 41 | P168 | an unnamed line: 1, 0, 0 | placed | 10.5 m³/s, no fish | none | true |
| 42 | P170 | not counted mostly for want of a usable area | the 23 uncounted visits | 15: 9 with none, 6 out of range | none | true |
| 43 | P171 | of the 10 catches above 40, 9 are counted | placed | the tenth has no area | none | true |
| 44 | P171 | July 2007, cutthroat with no species | placed, above 40 | code CT, km 91 | none | true |
| 45 | P172 | nine visits with no flow of their own, six on the Elk, none with a cutthroat measured | the table's visits | 9: Elk 6, Flathead 2, Wigwam 1; one caught cutthroat, unmeasured | none | true |
| 46 | P172 | placed by where on the river they are | the nine | each segment's own flow puts it in the row it is in: Elk 15, 15, 51, 45, 55, 73; Flathead 13, 13; Wigwam 17 | none | true |
| 47 | P174 | 19 of the 20 at 109 mm or shorter | measured above 40 | the one other is 428 mm | measured one by one | true |
| 48 | P175 | ages two and three averaged 136.5 and 184 mm, few | 32 cutthroat of the Wigwam report | 6.3 % and 3.1 % of 32 | none | true |
| 49 | P176 | most of the 28 in one pond: 21 at about 24 km, 5 catches | counted | counted, km 23.5 to 23.9 | named | true |
| 50 | P177 | the dam impounds about a kilometre | Elko Dam | the report's sentence | none | true |
| 51 | P178 | 7 counted visits, 4 catches, about 27, 51 and 90 km; young at all three | counted, open river | counted | named | true |
| 52 | P180 | 2019, a side channel, 200+ juvenile cutthroat and whitefish | one site | the report's page | none | true |
| 53 | P181 | the Fording report gives the main stem to adults | upper Fording | the report's page | none | true |
| 54 | P184 | similar patterns found in the Elk | the same report | round 4's reading, not repeated | - | true by round 4 |
| 55 | P185 | 15 records of young above 40, 2007 to 2020; 11 from salvages in the pond | Province, the Elk | 14 WCT and 1 CT; 11 by title and km | releases and other waters left out | true |
| 56 | P186 | 3 of the 11 are catches counted above | the 11 | dates and km match three counted catches | none | true |
| 57 | P186 | the 4 of 2020 look like one salvage filed twice | the 11 | one permit, one day, two project numbers | none | true |
| 58 | P187 | of the other 4, 3 in the table and one of July 2007 | the 15 | 2007, 2010 and 2012 match; the fourth is CT | none | true |
| 59 | P187 | four of the nine on salvages, three in the pond | counted catches | by title: 2007, two of 2009, 2012 | none | true |
| 60 | P190 | none of the other 71 | unregulated above 40, off the Elk | counted; none of the uncounted caught one | named | true |
| 61 | P190 | 51 on four rivers, three groups, no counted catch below a barrier | the 71 | 36, 6 and 9; 0 of 366 smaller visits | named | true |
| 62 | P191 | two visits left out for more than 200 m did | placed visits in the three groups | 230 and 222 m; no natural barrier below either. A third left out for its code sits above a barrier | none | true |
| 63 | P192 | one of them 10 fish of 35 to 50 mm, a side channel near the Duncan | that visit | the catch record; edge type 1100 on the Duncan's own code, 484 m off | none | true |
| 64 | P192 | 11 on the Kettle, 4 of 206 on smaller streams | the 71 | counted | none | true |
| 65 | P193 | 9 on the Kootenay, 106 of 267 | the 71 | 2 and 7; 55 of 171 and 51 of 96 | counted | true |
| 66 | P194 | another 17 with no fished area, none caught | Kootenay | 2 and 15 in the evidence; three more had neither area nor time, which Limits covers | stated in Limits | true |
| 67 | P196 | 9 visits on one river do not meet 10, 5 and 3 | cutthroat | counted | none | true |
| 68 | P198 | 39 visits in 4 groups that hold cutthroat; 19 on the Elk; a third caught them | counted above 40 | 19, 11, 2 and 7; 9 of 28 | none | true |
| 69 | P204 | bull trout drawn in all five groups | the review map | visits in range in all five | none | true |
| 70 | P204 | every visit the export places on a river above 10 m³/s | placed | 374 of 376; the two on the Nanika are set out under the table | corrected at P225 | true |
| 71 | P209 | Elk 56, 40, 10, 21 fish, 11, 1, 9 | placed | same | none | true |
| 72 | P210 | Fording 4, 4, 2, 14 fish | placed | same | none | true |
| 73 | P211 | Wigwam 8, 7, 7, 200 fish | placed | same | none | true |
| 74 | P212 | Flathead 5, 0, 1 | placed | same | none | true |
| 75 | P213 | Pine 81, 34, 20, 23 fish | placed | same | none | true |
| 76 | P214 | Sukunka 10, 2, 2, 5 fish | placed | same | none | true |
| 77 | P215 | Burnt 1, 0, 1, 5 fish | placed | same | none | true |
| 78 | P216 | Murray 1, 0, 1, 1 fish | placed | same | none | true |
| 79 | P217 | Bulkley above the Morice 6, 1, 0 | placed above 10 | 6 of 12 on the river; the rest carry under 4 | named | true |
| 80 | P218 | Morice 1, 0, 0 | placed | one, no area | none | true |
| 81 | P219 | Bridge, mostly regulated: 169, 115, 18, 36 fish | placed | 133 regulated, 18 not, 18 with no flag of their own | none | true |
| 82 | P220 | Seton, mostly regulated: 26, 8, 2 | placed | 12 of the 13 with a flag | none | true |
| 83 | P221 | Cayoosh Creek 1, 0, 0 | placed | same | none | true |
| 84 | P222 | Fraser, regulated: 1, 0, 0 | placed | flag TRUE | none | true |
| 85 | P223 | four visits to unnamed lines | placed | 1 Elk River, 3 Seton | none | true |
| 86 | P225 | two Nanika visits, not in the table, no counted or kept visit there | placed | 2; no evidence visit on that line | none | true |
| 87 | P226 | about 30 m³/s; three char each, 49 to 185 mm | the two | 30.0 and 28.9; 3 and 3 under BT/DV, 97 to 185 and 49 to 88 | none | true |
| 88 | P226 | no visit at all to the Bulkley below the Morice's mouth | placed | 0 of 12, nor on any line with its code | none | true |
| 89 | P230 | two visits of 2010 at 90 and 108 km, 45 and 32 m³/s, 9 of 10 under 70 mm | the Elk | 4 of 4 and 5 of 6 | none | true |
| 90 | P231 | in the pond 21 visits caught bull trout once | the section's visits, every one placed | 21 counted; the export places 24 | a usable area, not said here | **false, finding 2** |
| 91 | P231 | the five measured were 282 mm or longer | the pond | 282 to 524; none on the other three | none | true |
| 92 | P233 | 20 of 81; 18 of the 20 with no usable area | placed, the Pine | 9 with none recorded, 9 dropped with none | none | true |
| 93 | P234 | 7 of 70 to 132 mm, the rest 266 or longer | measured, the Pine | 23 lengths listed | none | true |
| 94 | P235 | the 14 under 70 mm on the Bridge | measured, the Bridge | 14, at 100 m³/s modelled | none | true |
| 95 | P237 | young bull trout mostly in smaller streams | three reports | the three passages | none | true |
| 96 | P242 | bull trout on all four main stems, not one with a life stage | Province | 38, 5, 1 and 69 records, none staged | none | true |
| 97 | P245 | catches on the largest nearly all on one river | unregulated, province | 43 of 45 counted; about 51 of 58 placed | counted | true |
| 98 | P246 | shares by class, 10,153 to 116 | unregulated | all six recounted | counted | true |
| 99 | P248 | 270 of 855 with no bull trout, none above 100; matters only on small streams | unregulated catches | 270, 41 of 692, 1 of 84, 1 of 69, 0, 0 | counted | true |
| 100 | P248 | all 43 above 200 on the Iskut | unregulated above 200 | same | counted | true |
| 101 | P249 | one of the 45 measured a fish, 77 mm | unregulated above 100 | same | measured one by one | true |
| 102 | P252 | the counts were known before how to read them was written | both species | a statement of order, not of data | - | not settled |
| 103 | P253 | five stores searched by question and by scan | the report stores | the search was not repeated | - | not settled |
| 104 | P255 | nothing on young in the Pine, Fraser or Bridge main stems | the five stores | the search was not repeated | - | not settled |
| 105 | P265 | contradicted on the Elk, hardly tested elsewhere; four places | as P17 to P18 | same | none | true |
| 106 | P268 | 32 to 45, 70 to 132, one visit each to the Morice and the Fraser, none to the lower Bulkley | placed | same | none | true |
| 107 | P271 | every unregulated visit above the limits is on a polygon | as P52 | same | none | true |
| 108 | P274 | cutthroat's would rest on the Elk alone | counted catches | 9 of 9 | none | true |
| 109 | P281 | regulated: chinook 673, 537, 486; coho 575, 185; steelhead 223, 105 | regulated above the limits | counted; 486 is the Nechako, 105 the Bridge | named | true |
| 110 | P284 | 693 cutthroat visits, none with a catch | regulated above 40 | counted; the 87 with no area caught none either | named | true |
| 111 | P284 | 1,479, 210, 160 on the Columbia; 627 of 661; 14 on the Bridge | regulated above 100, bull trout | counted | named | true |
| 112 | P287 | the Elk is counted as unregulated; no reservoir recorded at the dam | the flag and the dam table | every Elk visit FALSE; the dam's reservoir and regulation fields are blank | none | true |
| 113 | P287 | the 21 visits just above it are to a pond | visits above the dam | 21 counted; 24 placed | a usable area, not said here | **false, finding 2** |
| 114 | P289 | no fished area: 24, 46 and 40; caught 9, 18 and never | unregulated, now said | same | none | true |
| 115 | P290 | cutthroat 24, one a catch on the Elk; bull trout 35, 3 catches | unregulated, now said | same | none | true |
| 116 | P292 | neither area nor time: in no count | every species | the evidence holds none | none | true |
| 117 | P293 | the two river tables hold them, bar the Nanika's two | placed above 10 in the five groups | 45 of 47; no other dropped visit there has a flow above 10 | none | true |
| 118 | P294 | 203 on the Kettle, 1 m², 2010, 9 of 302 | unregulated above 40 | same | none | true |
| 119 | P296 | 11, 11 and 17; bull trout 11, cutthroat none with a usable area | unregulated | same | named | true |
| 120 | P299 | 14, 43 and 12 by code; up to 189 m; 7 of 14 on 4, 34 of 43 on 8 | counted above the limits | same | none | true |
| 121 | P302 | 19 of 99, 7 of the 9; 16 of 173, none a catch | counted | same | none | true |
| 122 | P304 | no record changes side between the two loads | all records | the older load is not in this database | - | not settled |
| 123 | P306 | from 36 to 45 in one step, where Michel Creek joins | the Elk | 35.9 to 45.5 at the creek's mouth | none | true |
| 124 | N3 | 9 of the 28, 5 in the pond, 4 at three places, nearly all young | counted, the Elk | same | named | true |
| 125 | N3 | one river; other rivers hardly test it | as P18 | same | none | true |
| 126 | N3 | 32 to 45, a few of 70 to 132 mm, reports | as P19 | same | none | true |
| 127 | N3 | the three species' rows are unchanged | the CSV | all 100 old rows are in the new file | none | true |
| 128 | R30 | 61 of 172, 95 of 224, none of 177 | unregulated | counted | named | true |
| 129 | R30 | four places, one the pond; 32 to 45; 70 to 132 | as P17 to P19 | same | none | true |
| 130 | C205 | BT has no limit; ratios for CH and CO alone; link's `default` | the CSV and link | only CH and CO carry ratios; `default` still holds 100, 40, 60 and 40 | none | true |
| 131 | D65 | limits where there is one | link | same | none | true |
| 132 | D70 | the log lists each river above 10 m³/s in the map's groups | those rivers | every one but the Nanika | a flow to borrow | **false, finding 3** |
| 133 | D72 | the four main stems | the records script | `look` | none | true |
| 134 | O24 | counts on the four main stems | the records log | same | none | true |
| 135 | O172 | flow ranges along them, flows by river | the two logs and the page | same | none | true |
| 136 | V150 | what records say for the five species is in the page | the page | same | none | true |
| 137 | L1 | a limit the records contradict on one river | as P18 | same | none | true |
| 138 | L7 | 9 of 28, 5 of 21, 4 of 7, 19 of 20 | counted, named | same | named | true |
| 139 | L7 | none on the other 71; 62 in groups with hardly any; 9 on the Kootenay | counted | 51 and 11; 9 | named | true |
| 140 | L8 | two visits, 45 and 32; 70 to 132; one visit each, none | as P230, P268 | same | none | true |
| 141 | L12 | both contract files carry the limit that ends "was not checked" | two files in link | one of the two, at v0.121.0 and on main | - | **false, finding 1** |
| 142 | L13 | 40 in two configs, open in one; no source in our table | link 0.121.0 | read at the tag | none | true |
| 143 | L17 | 45 to 55, four places, the pond, hardly tested | as P17 | same | none | true |
| 144 | L18 | one river is under 10 visits, 5 rivers and 3 groups | cutthroat | 9, 1 and 1 | none | true |
| 145 | S3 | limits 100, 40, 60 and 40, bull trout none | link's `default` | same | none | true |
| 146 | S14 | Dolly Varden pooled where link pools them | bull trout | `pooling` column | none | true |
| 147 | S28 | steelhead has no catch above its limit; nearly every other catch on one river | unregulated | 0; 9 of 9; 43 of 45 | named | true |
| 148 | S31 | every other visit the export places on those rivers is listed | placed above 10 | 374 of 376 | a flow to borrow | **false, finding 3** |
| 149 | S37 | `sites.rds` held to the ledger | the input | the guard | none | true |
| 150 | S444 | a visit the build dropped has no flow there | 66 and 54 | none is in the evidence | none | true |
| 151 | S488 | a borrowed flow does not say the class | the 66 | all four log blocks equal my recount | none | true |
| 152 | E5 | rivers and species read | the records script | `look` | none | true |
| 153 | E19 | most records name no life stage | the log's records | 458 of 645 | none | true |
| 154 | E66 | 5.7 km of the Elk's is the connector | the Elk's mouth | the lowest placed visit, km 5.9, is past it | none | true |

**Also recounted, outside the set:** the chinook, coho and steelhead class table (18 cells), the ratios quoted from `data/large_river_use.csv`, and the lengths (550, 457, 98 mm; 1,545, 1,386, 123 mm). All hold.

**Does the page contradict itself?** Only on the pond's 21 and 24. The answer, the first table, the two sections, the recommendation and the limits agree on every other figure they share. The lead-in to the bull trout table says "every visit" above 10 m³/s, and the paragraph under the table takes out the Nanika's two.

**Not settled**

- **The report search** (two members): not repeated.
- **"No record changes side of a limit between the two loads":** the older load is not in this database.
- **That the counts were known before the reading was written down:** a statement of order the data cannot test.
- **The ages of the chinook and coho:** the age table is not on this Mac; the log supports the sentence.
- **The quotes on chinook, coho and steelhead** in the Bulkley and Morice section: not read again. The passages behind the cutthroat and bull trout quotes were read on their pages and say what the page says.

**True as written, and worth knowing**

- **The Morice's side channels are not the Morice here.** The page counts a river as one Atlas line. A second visit, `148791_18_1`, is on a side channel of the Morice, where the flow reads 0; it caught coho.
- **Counting every placed visit leaves the bull trout reading as it is:** above 100 m³/s on unregulated rivers it gives about 58 catches, 51 on the Iskut and 5 on the Pine.

**Private text.** The page, the draft, the two scripts, the two logs and `NEWS.md` were searched for home paths, email addresses, a database port and a connection variable. Nothing was found.
