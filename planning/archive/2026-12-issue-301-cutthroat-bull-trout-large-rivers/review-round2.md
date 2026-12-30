# Review round 2 (#301, #564)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped), "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it". The other 23 H3s not read past their index line.
- `code-check-r.md`: "`$` on a list partial-matches, so a longer sibling key answers for a missing one", "A database driver's value is not a base R type — and it fails twice", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`strsplit()` drops a trailing empty field, so a trailing separator vanishes", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "`summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column", "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it", "Inside a dplyr verb, a column named like a local variable wins", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires", "`c(name = x)` keeps `x`'s own name, so a value from a named vector becomes `name.X`", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are". The other headings (about 130) not read past their index line.
- `code-check-spatial.md`: "A name is not a key: `GNIS_NAME` matches features all over BC", "A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline, not at the confluence", "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is not edge type 1000 alone", "FWA lookup area follows watershed codes, so side channels get the river's", "A relation between FWA watershed codes is not a place". The other headings (about 97) not read past their index line.
- `code-check-shell.md`: no heading read past its index line; the diff has no shell.

index, diff and changed files read from file (the long changed files in the checkout; of the use log's diff, the log itself)

## Findings

- **[severity: bug]** research/large_rivers.md:178-179 (and planning/active/findings.md:87) — the bullet "The Province's records name young cutthroat there 14 times above 40 m³/s, from 2007 to 2020, at 3 places" reads as further evidence beside the visits. Most of it is the pond, and the rest is the same visits counted again.
  - 11 of the 14 records are at measures 23,318 to 23,870 m, in the pond above Elko Dam, all from Elko salvages (2009, 2012, 2017, 2020). The page says two bullets earlier that the pond is not the open river, and does not say it here.
  - Matched on measure (within 3 m) and date, 5 of the 14 are visits already among the page's nine catches: `133710_3_1`, `133710_4_1`, `198708_3_1` (pond), `108577_1_1` (km 50) and `150588_6_1` (km 90). A sixth, `129321_1_1` (km 90, 2012), is the no-area catch the Limits section already gives.
  - So the three records outside the pond are all visits the page has already counted or named. The records add nothing for the open river. What they add is 8 pond records, 2012 to 2020.
  - The same match shows that some of the page's own catches came from salvages (the three pond visits above and the km 50 one). The page says "salvage" only of the Province's records.
  - Say that 11 of the 14 are in the pond and that the other 3 are visits counted above. Not among the lines round 1 changed.
  - **Rule:** code-check.md "One fact derived twice" ; code-check.md "A proxy is not the property"

- **[severity: bug]** "46 m³/s" is a wrong number. It is in research/large_rivers.md:19 (the answer), 218 (the first-year bullet), 257 (the recommendation) and 292 (Two flow loads), in the NEWS.md bullet, and in the research/README.md row for `large_rivers.md`.
  - The flow at the Elk's km 90 is 45.4916 m³/s in the evidence (`mad_pick`, all visits there), and 45.4916 to 45.4934 in the database's load of 2026-12-27. That rounds to 45. The logs print 45.5, and rounding that again gave 46.
  - The page contradicts itself: the same reach is the lower end of "45 to 55 m³/s" for cutthroat. One visit there, `150588_6_1`, caught both species, so the answer paragraph and the NEWS bullet each give one visit's flow as both 45 and 46.
  - It should read 32 to 45, "45 and 32", and "from 36 to 45". The answer, the recommendation, "Two flow loads", NEWS and the README row are lines round 1 changed; its fix brought the 46 in.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** research/large_rivers.md:291-292 — "No limit falls inside a river's range near a record: the Elk crosses cutthroat's 40 m³/s in one step" is false in its first half.
  - The step is at measure 90,822 m (45.49 below it, 35.86 above). A counted visit, `118247_1_1`, is at 90,789 m, 33 m below it, and is not placed by a stream code. The Province's 2012 young record is at 90,712 m, 110 m below it. The two counted catches at km 90 are at 90,429 m, about 390 m below.
  - What holds is the narrower claim: no record changes side between the two loads, because the flow jumps from 36 to 45 and both loads agree there. Say that instead. This line was changed in round 1.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/large_rivers.md:194-213 — the bull trout table says it is "By river, for the ones carrying more than 10 m³/s" with the left-out visits in its last column, but it drops two rows of its own log block.
  - The log's left-out table has Cayoosh Creek (Seton group, unregulated, 17.3 m³/s, 1 visit in 2009, no catch) and an unnamed regulated line in the same group (17.3 m³/s, 1 visit in 2010, no catch). The page has neither. Its last column sums to 52, and the log says 54.
  - No catch is lost, but the table reads as complete. Add the two rows, or say which rivers with no catch are omitted. The column and its rows were added in round 1.
  - **Rule:** code-check.md "One fact derived twice"

## What was checked

- **`data/large_river_use.csv`.** All 52 new rows were recounted in separate code that uses none of the scripts' functions: visits, catches, streams, streams with a catch, groups, groups with a catch. 0 differ. The rainbow column was not recounted. The CH, CO and ST rows are byte-identical to origin/main's.
- **The `base_no_area` pass.** No fault found.
  - It applies the edge type, lake, wetland, range, blocked and natural-barrier steps, and only the area range is lifted. An independent count of the same set gives 9 visits with 4 catches for cutthroat and 54 with 12 for bull trout, as logged, and the same rivers and flow ranges.
  - `prep()` and `classify()` behave on it. It runs after `set.seed()`'s draws and after `res` is built, and writes only to the log.
- **The other new code in `large_river_use.R`.** The settings vectors, `large`, the by-area block and the pooled-code block do what the header says. The pooled counts (270, 41, 1 and 1 by class, none above 100 m³/s) came back.
- **`large_river_records.R`.** Rerun from the branch: its log equals the committed one but for the commit in line 1. Each of the four rivers has one edge-type 1450 segment, the lowest on its line (5,665 m on the Elk, 62 to 275 m on the others), so `on_river` drops nothing in mid-river.
- **The page.** About 95 new or changed sentences and 145 table cells, against the table, the two logs and the evidence.
  - Everything not listed above holds. That includes the fish lengths one by one on the Elk, Pine and Burnt; the Pine's 11 of 50 and nine fish; the pond's 21 visits and 7 on the open river; 106 of 267; 51, 11 and 9; 39 visits in 4 groups; 9 of 302; the regulated, left-out, unidentified and placement counts; the single visit to the Morice, and none to the Bulkley below the Morice's mouth at any step.
  - The three groups with no cutthroat below a natural barrier hold it only above one, area filter or not.
- **Quotes.** Read on their pages: Cope and Morris p. 14, Elk River Alliance p. 55, Cope et al. p. 211, McPhail and Baxter pp. 13 and 15, Bustard and Schell p. 105, Hagen p. 33. Each says what the page draws from it.
- **link at v0.121.0.** Cutthroat's limit is 40 in `default` and `default_tuned` and open in `default_tuned_review`; its config records bcfishpass's example file as the origin.
- **NEWS.md, CLAUDE.md, data-raw/README.md, inst/NOTICE.md, research/README.md, research/review_grades.md.** No finding beyond the 46.
- **Private text.** The branch's added lines were searched for home paths, host names, ssh, local addresses, ports, service entries and passwords. None found. The repo's own sweep (`tree` mode) did not finish in 100 s on this loaded Mac, so it is not a result here.
- **Not checked.** The age lines (the age table is not on this Mac), the report search's "nothing found", and that the dam records hold no reservoir at Elko Dam.
