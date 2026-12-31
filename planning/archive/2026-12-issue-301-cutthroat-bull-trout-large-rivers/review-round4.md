# Review round 4: the enumeration that ends the loop (#301, #564)

## Checklist read

**Two of the round's inputs were not there.** The `index` file for this round was empty, and `changed` and four of the five
`code-check` files were missing (the prep stopped partway). The round 4 diff was checked byte for byte against
`git diff <merge base>...HEAD`. The index and the five full texts were read from round 3's copies, made by the same script half an hour
earlier (the Python file is identical in both), and the changed files from the checkout.

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped), "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it", "An assertion that matches an interpolated value cannot see the claim around it". 22 headings not read.
- `code-check-r.md`: "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "`summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column", "Inside a dplyr verb, a column named like a local variable wins", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "Numeric routines that err at their edge, and `round()`". 137 headings not read.
- `code-check-spatial.md`: "A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline, not at the confluence", "FWA main flow is not edge type 1000 alone", "A name is not a key: `GNIS_NAME` matches features all over BC", "A relation between FWA watershed codes is not a place", "FWA lookup area follows watershed codes, so side channels get the river's". 98 headings not read.
- `code-check-shell.md`: none; the diff has no shell. 79 headings not read.

index, diff and changed files read from file (index from round 3's copy, changed files from the checkout)

## Findings

The accounting holds: every row of the six log blocks and every cell of the two river tables came out the same in separate code. What
is left is in the sentences around the tables, and in one input nobody pins.

- **[severity: bug]** research/large_rivers.md:188-189 — **"in three groups where these records hold no cutthroat below a natural barrier" is false of the export.** It is the page's reason for setting aside 51 of the 71 empty visits.
  - Two placed visits there caught westslope cutthroat with no natural barrier downstream, tested with the repo's own `knw_link_barrier_dnstr()` on the published network: `118417_1_1` (Duncan group, 2010, 10 fish of 35 to 50 mm, on a side channel about 480 m from the Duncan River) and `73760_82_1` (Illecillewaet group, 2003, one of 219 mm).
  - The evidence build dropped both for lying 230 and 222 m from the stream they were placed on, past its limit. The log's "caught_below 0" is of counted visits alone.
  - Remedy: say "no counted visit caught cutthroat below a natural barrier", and name the Duncan visit, since the Duncan is one of the rivers set aside.
  - Written in round 1.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "A proxy is not the property"

- **[severity: bug]** research/large_rivers.md:222 and 289; planning/active/findings.md ("54 placed visits have no flow at all") — **the two Nanika visits do have a flow, and leaving them out hides the only char recorded on a large river in the Morice group.**
  - The segments they sit on carry 30.0 and 28.9 m³/s in the database's load, the one the page already uses for its river ranges. What is missing is a kept visit on the same line to borrow a flow from.
  - Both caught three char recorded as bull trout or Dolly Varden, which `link` pools with bull trout there: 97 to 185 mm at 1 km up, and 49 to 88 mm at 15.5 km. The page names the visits and not the catch.
  - So the lead-in's "every visit the export places on one carrying more than 10 m³/s" is short by these two, and so is line 289, "The two river tables of the map's groups hold them": both have neither an area nor a time.
  - The other 52 visits with no borrowed flow all sit below 4 m³/s, so nothing else is lost this way.
  - Written in round 3.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things" ; code-check.md "A proxy is not the property"

- **[severity: bug]** data-raw/large_river_use.R:53, 114-115 (and the INPUT header, lines 37-40) — **`sites.rds` is read with no check that it is the published build's.** Every other input from the build is held to an md5 or has its md5 logged.
  - The run ledger the script already opens carries `md5_sites`. The only test is that the evidence's visit ids are all present, which a re-placed `sites.rds` passes: a full `0230` rewrites the file with the same ids, and one rerun placed 245 visits differently (#246).
  - Both river tables' visits, groups and kilometres come from this file, and the log names no md5 for it. The header does not list it as an input.
  - The copy read today does match the ledger, and no evidence visit sits elsewhere in it, so no number is wrong now.
  - Remedy: hold it to `md5_sites` as `fish.rds` is held to `md5_fish`, and list it under INPUT.
  - Written in round 3.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** research/large_rivers.md:285-287 — **the counts of visits with no fished area are of unregulated rivers only, and the bullet does not say so.** For bull trout it matters: above 100 m³/s it says "35, with 3 catches", and regulated rivers hold another 1,539, with 451 catches.
  - Cutthroat has another 87 regulated, none a catch. The bullet just above gives the regulated totals without them, and the unidentified-fish bullet below does say "on unregulated rivers".
  - "So leaving them out hides nothing" reads as covering all of it. Add "on unregulated rivers" to the bold sentence.
  - The two species' counts were added in the first draft.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/large_rivers.md:216 — **18 of the 169 visits in the row "Bridge, regulated" are flagged unregulated.** They are 123 to 132 km up, above a natural barrier, at 21 to 34 m³/s, and caught no bull trout. One of the Seton's 26 is flagged the same way (4.4 km up).
  - The label was true of the 115 counted visits, and round 3 widened the row to every visit under it. No catch moves. Say "mostly regulated", or give the upper Bridge its own row.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** research/large_rivers.md:157-167 — **the cutthroat table leaves out one of the group's visits that its lead-in promises.** The log has 74 placed visits above 10 m³/s in the Elk River group and the table's rows add to 73. The missing one is `42950_122_1` (2002, an unnamed side line, 10.5 m³/s, no fish), which the bull trout table does show, among "four visits to unnamed lines".
  - Written in round 3.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** data-raw/large_river_use.R:439-447, 483-487; the log's "by river and flow" blocks — **a borrowed flow is printed as the visit's own flow class, and 13 of the 66 are in the wrong class.**
  - 12 Pine visits 70 to 91 km up are printed at 40 to 100 m³/s, on a flow borrowed from 32 to 52 km away. Their segments carry 177 to 179. The Pine is 7 visits at 40 to 100 and 14 at 100 to 200, not 19 and 2; its bull trout catches are 4 and 5, not 8 and 1.
  - One Elk visit is printed at over 200 m³/s, on the flow of the connector in the reservoir. Its own segment carries 73.
  - No visit crosses the 10 m³/s line either way, and the page quotes no flow for the Pine and puts that Elk visit in "over 40", so no cell or sentence of the page is wrong. The log's rows are, with nothing beside them to say the flow is borrowed.
  - Remedy: give those visits a class of their own, such as "borrowed".
  - **Rule:** code-check.md "A proxy is not the property"

## The enumeration

**Visits accounted for: 374 of 374, for each species.** Rebuilt from `sites.rds`, `catch.rds`, `fish.rds`, `visits_link.csv` and `visits_species.csv` with none of the script's functions.

| | westslope cutthroat | bull trout |
|---|---:|---:|
| placed visits above 10 m³/s in the five groups | 374 | 374 |
| counted | 51 | 211 |
| dropped by the evidence build | 66 | 66 |
| out of range | 243 | 0 |
| above a natural barrier | 4 | 24 |
| no area recorded | 3 | 40 |
| area outside the range | 6 | 14 |
| a fish that could be the species | 1 | 15 |
| on a connector | 0 | 4 |
| rows of the "by why" and "by river and flow" blocks that differ from the log | 0 | 0 |

- **Codes and lengths.** The catch codes agree between `catch.rds` and `sites.rds` on every visit, and no visit has a measured fish and no catch code.
- **The 66.** 45 have neither an area nor a time, 2 of them also past the placement limit. The other 21 have one or both and were dropped for distance alone: 12 are on the Bridge. The page's Limits explain the 45 and not the 21.
- **Between `sites.rds` and the page:** three visits are lost, the two Nanika ones and the unnamed Elk line above. Nothing else.

**Sentences and cells.** A script split the prose into sentences, table rows and headings, and kept each one holding a line the branch added or changed.

| file | members | false or short |
|---|---:|---:|
| research/large_rivers.md | 173 | 7 |
| NEWS.md | 7 | 0 |
| data-raw/README.md | 5 | 0 |
| inst/NOTICE.md | 2 | 0 |
| CLAUDE.md, research/README.md, research/review_grades.md | 1 each | 0 |
| **all** | **190** | **7** |

34 of the page's 173 are older sentences on chinook, coho or steelhead that the branch re-wrapped or edited. Their visit and catch counts above the limits, and the no-area counts, were recounted and hold; the rest of those 34 were not checked again. All 147 data cells of the two river tables match: 42 for cutthroat, 105 for bull trout, blanks included.

**The lines round 3 changed, and the ones named for this round**

- **"Of the 10 catches above 40 m³/s, 9 are counted":** right. The tenth is `129321_1_1`, with no area.
- **The July 2007 visit:** right. Its 11 cutthroat carry no species.
- **The pond:** right. 21 counted visits at 23.5 to 23.9 km, 5 with cutthroat, one with bull trout.
- **"About 27, 51 and 90 km up":** right (26.7, 50.9, 90.4).
- **The Province's 15:** right, as 11 + 3 + 1. The three counted catches among the 11 match on date and measure. The four of 2020 carry one permit number, one day and two project numbers.
- **"Four of the nine counted catches" on salvages:** right by the titles on the same dates and measures.
- **"Another 17 there have no fished area":** right of the evidence. The export places 3 more on the Kootenay, with neither area nor time and no cutthroat, which the Limits bullet on such visits covers.
- **The Pine:** right. 20 of 81; 18 of the 20 with no usable area (9 with none recorded, 9 dropped); 7 of 23 at 70 to 132 mm and the rest 266 mm or longer.
- **"On unregulated rivers across the province":** right, with every share, the 45 catches and the one fish of 77 mm.
- **The bullet on unidentified fish:** right (11 and none).
- **The quotes and page numbers** in the six cited reports: right, and the Fording report does name the Elk among rivers with similar patterns.
- **`link` at v0.121.0:** right for both species in all three configurations. The 40 is in bcfishpass's example files.

`large_river_records.R` was rerun: its log equals the committed one but for the commit in line 1. **The changed script comments** since `b2259862` hold, bar "every other visit ... is listed", which misses the Nanika pair.

**True as written, and worth knowing**

- **"693 cutthroat visits, none with a catch" on regulated rivers** holds because the Peace is outside cutthroat's range in `link`. The export has 52 visits recording them there in 2010; nearly all the fish measured were 150 mm or longer.
- **"Fish measured" is of fish measured one by one.** Some visits record only a length range, and those support the page. The tenth Elk catch is 3 fish of 80 to 85 mm, and two of the pond's are 60 mm and 45 to 53 mm. On the Pine two visits of 2015 give 135 to 350 and 225 to 269 mm.

**Not settled**

- **What the report search covered, and "We found nothing there"** (lines 248 to 251): the search was not repeated.
- **"No record changes side of a limit between the two loads":** the older load is not in this database. No placed visit in the five groups changes side of 10 m³/s between the evidence's flow and the database's.
- **The ages** of the chinook and coho (line 99): the age table is not on this Mac.

**Private text.** The page, the two scripts, the two logs and the planning files were searched for home paths, host names, email addresses and a database port. Nothing was found.
