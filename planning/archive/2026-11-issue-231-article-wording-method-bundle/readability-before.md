# Blind readability pass, before (#231)

An `Explore` agent given only the rendered text of the method, chinook rearing and stream-splits articles at the
baseline (2026-11-28). Its reply, verbatim:

I read only the three files, start to finish. Abbreviations used below: **M** = tuning-method.txt ("Tuning fish habitat definitions with fish sampling records"), **C** = tuning-chinook-rearing.txt ("Tuning habitat: chinook rearing"), **S** = tuning-stream-splits.txt ("Splitting streams at fish records shifts the steepest slope mapped as habitat"). Line numbers are from the text files.

## 1. Terms used before they are explained (or never explained)

**M (method)**
1. "fresh": first used in the intro ("running its habitat definitions on the BC Freshwater Atlas through fresh", l.25). M never says what fresh is until the very end, in "Software and citation" ("fresh (the habitat tests)", l.1612).
2. "knowledge", "wet", "fwapg", "bcfishobs", "FDIS", "PCIC": all appear as boxes in the first diagram ("What happens, in order?") before any text mentions them.
   - "knowledge": the article never says it is "this package" until "Software and citation" ("knowledge (the evidence and the tuning)", "To cite this package").
   - "FDIS": first in the diagram, then "FDIS electrofishing export" and "FDIS sentinel value: 9999" in step 1. It is spelled out only in the References ("Fisheries Data Information System (FDIS)"), never in the body. "sentinel value" is also never explained.
   - "PCIC": in the diagram, and step 4 has "PCIC's modelled streamflow". It is never expanded. "Pacific Climate Impacts Consortium" appears only as the Schnorbus publisher in the References.
   - "wet": step 4 says "Flows come from wet". What wet is comes only in "Software and citation" ("wet (flows)").
3. "parameter sets ... most of them an organization's own" (intro, l.34–35): what an organization's parameter set is, or whose, is never explained.
4. "config" ("Each question has a cut-off in a config", intro l.42): never explained in M.
5. "blue line and measure" (step 2 code box) and "fwa_streams_20k_50k" (step 2): never explained.
6. "edge type" ("Edge type never snapped to: 6010 edge type", step 2): 6010 is explained later in "How is a site placed?" ("lines that carry a stream across a watershed group's boundary (edge type 6010)"). The other codes are never explained: "1100, 1150, 1300, 1350, 2300 FWA edge type" (step 5), "1000, 1100, 2000, 2300" (step 7), "1000, 1050, ... 1350" (step 10). "FWA" is never expanded either.
7. "1:50k code" and "the basin" ("1:50k code digits below the basin that, all zero, mark a code not checked", step 2): only gestured at in "How is a site placed?" ("names its tributary in a form the Atlas can check"). "basin" is never explained.
8. "unconfirmed pick" and "code-confirmed pick" (step 2 settings): only implied by the step 2 prose.
9. "stream-line site" (step 3, "a stream-line site that caught fish"): explained much later, in "Where are fish sampling records lost?" ("on a stream line (not in a river polygon, a wetland of 1 ha or more or a lake of 100 ha or more)").
10. "hand-mapped habitat" (step 3): never explained. It is called "hand-entered habitat" in step 10.
11. "kept sites" ("About 87 % of the kept sites use PCIC's flow", step 4): "kept" is only defined in step 5 ("About 46,000 sites remain").
12. "a parent's flow", "a dam's regulated reach", "wetland branch", "lake branch", "Degree of regulation" (step 5 settings): never explained.
13. "walk", "hops", "walk targets", "walks.csv" ("Edge types a walk never ends on", "Most hops a walk takes", step 5; "Walk targets on a lake or regulated river excluded", step 7; "Walk cap read by the curve", step 9): the word "walk" is never defined. The nearest thing is step 5's "the distance downstream to rivers of each size".
14. "MAD" ("MAD floors in the grid", step 6; "under a MAD rule: mad_pick", step 9): never expanded.
15. "pick" ("Exception distance the pick moves off: 200 m", "Flow source the rules read: pick", step 7; "where the pick has no exception", step 9; "mad_pick"): never defined. It seems to mean different things in different places.
16. Step 7's settings block uses many terms that are never explained anywhere in M:
    - "Group intercepts absorbed: fe"
    - "Prior SD on data set and era: 2.5 cloglog"
    - "cloglog"
    - "Smoke gate: tolerance on no rule: 0.25 deviance"
    - "largest nuisance coefficient"
    - "Era breaks of the nuisance term"
    - "Fold seed", "Group folds"
    
    "Smoke" is only implied by "A short trial run checks the scoring". The "data set" that a record "comes from" is unexplained: M names only one source, FDIS, as two exports.
17. "SE" ("Region width: 1 SE", "Stricter reading: 1.96 SE", step 7): defined later, in "How are two habitat definitions told apart?" ("The standard error (SE) of the difference").
18. "score" (step 7 "Each habitat definition is scored"; step 8 "1,323 against 1,460; lower is better"): defined later, in "How are two habitat definitions told apart?". Even there it has no unit, and the reader is never told what 1,323 measures.
19. "close call" (step 8, "It stayed a close call on all 4 splits"): defined later ("within 1 SE of the best are close calls").
20. "groups", "parts", "splits", "redraws" (step 8, "with the groups split 4 other ways; leaving out one part of the groups ... 200 random redraws"): "watershed group" is never explained in M. Its first use is step 7, "its watershed group".
21. "Maturity codes ... IM, M, MT, SP, ST" and "spawner evidence" (step 7): the codes are never explained.
22. "Wetland structure reported as tuned: door" and "discharge_source in link's default bundle: unset" (step 10): "door" and "bundle" are never explained.
23. "Connectivity bridge distance/gradient" (step 10): it is not tied to "dropping rearing that has no spawning nearby".
24. "the evidence" and "the grid" ("In: the evidence; the grid", steps 7–8): used as nouns, never introduced as names.
25. "Bulkley" (step 10, "On the Bulkley") and "BULK" ("Three BULK sites", "How is a site placed?"): neither is explained, and nothing says they are the same.
26. "no code that could hide it" and the "not hidden" column ("Where are fish sampling records lost?"): the reader is never told what kind of code hides a species.
27. "where link expects the species" and the "where expected" column: never explained as a species range.
28. Issue references "#70", "#91", "#92", "link#463", "link#441" (step 7 "Open work: #70" onward): never explained.

**C (chinook rearing)**
29. "link": first used one sentence before it is explained ("than link's current fish habitat definition allows. link (Irvine 2026b) is an R package...", intro).
30. "fish habitat definition" (intro): C defers to the sibling article ("How the tuning works says what a habitat definition is"), so within C it is unexplained.
31. "bcfishpass" and "New Graph" ("the thresholds New Graph runs bcfishpass with", intro): never explained in C.
32. "watershed group" ("the Bulkley watershed group", intro paragraph 2): never explained.
33. "minimal network" (intro, "link's minimal network, the segments the habitat definitions were tuned on"): why it is "minimal", and what a "segment" is, are explained only partly, in the "How was this done?" table's Slope row ("which does not cut streams at sites that caught fish").
34. "stream lines" ("none on stream lines", "What changes?" table): never explained. "Lines through wetlands" and "reachable stream, river and wetland lines" in the table note are not explained either.
35. "usual fished area" (table note under "What changes?"; also the Records row): never given a value in C.
36. "the comparison" ("when the comparison ran", table note): never explained.
37. "grade" (intro, "the grade, the use to expect on each segment"): glossed there, but the scale behind "a median grade of 0.31" ("Before you use it") is never given.
38. "one standard visit" (figure caption, "Why does a nearby river matter?"): never explained.
39. "Scores" ("Scores carry error", "How sure are we?"): the score is explained only later, in the Scoring row of "How was this done?".
40. "dial" ("differ from link's on stream lines in every dial", "How sure are we?"): explained later in the Candidates row ("from three dials").
41. "sets" ("4 other random splits into sets", "Chosen on four sets, scored on the fifth", "Three other checks." table): explained later in the Scoring row ("split into 5 sets").
42. "groups" ("200 redraws of the groups", same table): never explained.
43. "SE" (table headers "Chosen at 1 SE", "Chosen at 1.96 SE"): the abbreviation is never tied to "standard error" in C.
44. "near-a-river pair" ("Before you use it", the wetland paragraph): never explained.
45. "Lakes keep their own condition" ("Before you use it"): "condition" is never explained.
46. "1:50k tributary code" and "the Atlas's crosswalk" (Placement row): never explained.
47. "PCIC" (Flow row): never expanded.
48. "fresh" (Run by row): never said what it is.
49. "a code in the catch that could hide chinook" (Records and Left out rows): never explained.
50. "This package's thresholds table (data/thresholds.csv, column rule_196)" (note under the 1.96 table): the package's name and purpose appear only in the citation ("knowledge: Tests Fish Habitat Definitions...").

**S (stream splits)**
51. "standard settings" ("the smallest change to link's standard settings", paragraph 2): never explained in S.
52. "research notes" ("the research notes hold every species tuned", paragraph 3; also "How was this done?"): never explained.
53. "full network" (paragraph 4, "13 % on link's full network"): it is explained only in "Why does a cut at a catch matter?" ("The full network adds cuts...").
54. "hand-mapped habitat" (paragraph 4): never explained.
55. "watershed group" ("Morkill River watershed group", map caption): never explained.
56. "Atlas line" ("where one Atlas line meets the next", "Why does a cut at a catch matter?"): never explained. In particular, the reader is never told how an Atlas line differs from a segment.
57. "bcfishobs" and "bcfishpass" (same section): named and cited, but what they are is never said.
58. "a tuned limit" ("on opposite sides of a tuned limit", "The same happens elsewhere"): which limit is clear only later ("9 % or 13 %").
59. "minimal-network slope" (map caption, paragraph 4): the idea arrives before "minimal parent" is defined in "What does each network choose?".
60. "chinook's range" ("visits in chinook's range"): never explained.
61. "usual range" of fished area and "the stream lines the tuning scores" (figure caption, "How often does it happen?"): never explained.
62. "link 0.66.0's, link 0.78.2's and link 0.78.1's" networks (same caption): the reader is never told which version is which network, or what the third network is.
63. "flow floor" (note under the "What does each network choose?" table): never named before. It was earlier "the smallest stream (by flow or by channel width)".
64. "wet", "PCIC", "fwapg" ("How was this done?"): "their flows are wet's", "PCIC's modelled flow", "New Graph's fork of fwapg". None of the three is explained.

## 2. One thing, several names

1. **The habitat definition itself.**
   - M: "fish habitat definition", "habitat definition", "Candidate rules" (step 6 title), "Running the rule on link's streams" (step 10), "both rules run on link's streams" (lineage diagram), "Flow source the rules read", "Gradient the rules are scored on", "tolerance on no rule", "under a MAD rule", "under a width rule", "the winner" (step 8), "the pick" (step 7/9 settings), "a tuned threshold".
   - C: "candidates".
   - S: "recipe" (the config that holds it); "candidate habitat definitions, each a different set of parameters".
2. **The chosen definition.**
   - M: "chosen", "tuned", "the choice".
   - C: "the recommended habitat definition", "Recommended" column, "Chosen at 1 SE" column. C never says outright that "recommended" means the 1 SE choice.
   - S: "chosen".
3. **link's existing definition.**
   - M: "link's current habitat definition", "link's habitat definition", "link's current values", "link's default configuration", "link's default bundle".
   - C: "Its standard settings, default", "link's default" ("link's default leaves that exception off"), "link now" column, "link's".
   - S: "link's standard settings".
4. **The parts of a definition.**
   - M: "threshold", "cut-off", "limit".
   - C: "dials" ("from three dials", "every dial", "the fewest of link's dials").
   - S: "the three parts of the habitat definition"; "parameters".
5. **The near-river exception.**
   - M: "exception" ("any exception its biology adds"), "allowance for small streams near a large river", "an allowance for small streams close to a big river" (step 6), "Exception river sizes / distances". Table wording: "a smaller stream also counts if it passes the slope test and a river carrying at least ... lies within ... downstream".
   - C: "near-a-river allowance", "Near a river" row, "the flow-and-distance allowance", "near-a-river pair" (possibly a different thing). bcfishpass's version is the "stream-order exception".
   - S: "the allowance near a large river (how large the river, and how close)", "the allowance for small streams near a large river", "the allowance near large rivers".
6. **The minimum stream size.**
   - M: "minimum stream size", "big enough", "MAD floors", "Width floors", "carries at least ... m³/s", "is at least ... m wide".
   - C: "Smallest stream" row, "flow floor", "average flow", "channel width".
   - S: "the smallest stream (by flow or by channel width)", "flow floor".
7. **Slope.**
   - M: "slope", "maximum slope", "steepest slope", "slope test", "slope limit", "Gradient maxima in the grid", "segment_gradient", "Gradient ceiling", "gradient". Values appear as % and as m/m.
   - C: "Steepest slope", "slope limit".
   - S: "slope limit", "steepest slope".
8. **Flow.**
   - M: "flow", "streamflow", "discharge" ("discharge.fwa_v1_segment_monthly", "discharge_source"), "MAD", "mad_pick", "routed flow", "PCIC's flow", "wet's estimate", "water balance".
   - C: "average flow", "wet's modelled average flow".
   - Units are printed both as "m³/s" and as "m3/s" (M settings).
9. **The FDIS data.**
   - M: "the Province's fish sampling records", "fish records", "the records", "electrofishing records", "FDIS electrofishing export", "the evidence" (step 7 "In:"), "site visits", "sites", "visits", "placed visits".
   - C: "electrofishing records", "Fisheries Data Information System's electrofishing sites".
   - S: "visits", "electrofishing visit".
   - "site" and "visit" are used interchangeably. M step 1 has "About 52,000 site visits", step 5 has "About 46,000 sites remain", and the table is titled "Rearing site visits per species".
10. **"fish records" means two different things** (a collision rather than a synonym).
    - In M's intro it means FDIS sampling: "from the fish records to values link can read".
    - In M's "Does where link cuts a stream change..." it means bcfishobs observations: "cuts some streams at fish records".
    - The title of S, "Splitting streams at fish records", uses the bcfishobs sense. S also calls these "records of the species link models".
    - M also uses "observations".
11. **The data splits.**
    - Groups: "watershed groups", "groups", "parts" (M step 8, "one part of the groups"), "sets" (C), "folds" (M "Group folds", "Fold seed").
    - The repeat check: "split 4 other ways" and "Extra fold seeds" (M), "4 other random splits into sets" (C).
    - The leave-one-out check: "leaving out one part ... for each part in turn" and "<key>_honest.csv" (M), "Chosen on four sets, scored on the fifth" (C).
    - The resampling check: "200 random redraws", "Group bootstrap resamples" (M), "200 redraws of the groups" (C).
12. **The close-call band.** "close calls" and "width of close call" (M); "Region width: 1 SE", "Stricter reading: 1.96 SE" (M settings); "1.96 SE is the stricter reading" (M prose); "A stricter bar" and "at each bar" (C).
13. **The tie-break.**
    - M: "the one that changes link's current habitat definition least".
    - C: "the close call nearest link's"; "the one that changes the fewest of link's dials".
    - S: "the one closest to link's standard settings ... and among equals the best scorer".
14. **The minimal network.**
    - M: "link's minimal network", "fresh_default_minimal", "fresh_default_minimal.streams".
    - C: "link's minimal network", "link's segments".
    - S: "minimal network", "minimal-network segment", "minimal parent".
15. **The full network.** "full network" (M, S); "Its full network" (M step 3).
16. **Line words that look alike but differ.** "Atlas line" or "the whole Atlas line" (M Limits, S), "stream line" (M, C), "stream-line site" (M), "line" (C "lines through wetlands").
17. **The grade.** "grade", "expected use" (M step 9), "the use to expect on each segment" (C), "habitat_grade/v1" (M step 11).
18. **The Freshwater Atlas.** "BC Freshwater Atlas", "Freshwater Atlas", "the Atlas", "FWA" ("FWA edge type"), "Atlas streams in a database" (M lineage diagram).
19. **Hand-mapped habitat.** "hand-mapped habitat" (M step 3, M Limits, S); "link's hand-entered habitat" (M step 10).
20. **The species range.**
    - M: "where link expects the species", "where expected" column.
    - C: "in groups where link expected chinook when the tuning ran"; "the 136 watershed groups link classified for chinook when the comparison ran".
    - S: "chinook's range", "species range".
21. **Fished area.** "how much stream was fished" and "of a usual fished area" (M), "Fished area kept: 10, 10000 m2" (M settings), "a usual fished area" (C), "a fished area in the usual range" (S).
22. **The nuisance term.** "its period (1994 or earlier, 1995 to 2004, or later)" (M step 7 prose), "era" ("Prior SD on data set and era"), "Era breaks of the nuisance term", "nuisance coefficient".
23. **The trial run.** "A short trial run" (M step 7 prose); "knw_tune_smoke()", "Smoke gate" (M settings).
24. **The tributary code.** "Where the record names the site's tributary in a form the Atlas can check" (M step 2), "code-confirmed pick" (M settings), "1:50k code" (M settings), "1:50k tributary code the Atlas's crosswalk knows" (C).
25. **The method article.** "How the tuning works" (C, S), "the methodology article" (S).
26. **The fwapg fork.** "New Graph's fork of fwapg", "the fwapg fork" (M lineage diagram), "a crosswalk in New Graph's fork of fwapg" (C).
27. **The Bulkley.** "the Bulkley" (M step 10), "BULK" (M "How is a site placed?"), "the Bulkley watershed group" (C).
28. **The Source column in M's settings table.** Its legend names "a published source", but the column's value for that case is "source" ("1:50k code length the check reads ... source"). So the column called "source" holds the value "source".

## 3. The same value at two precisions (or in two forms)

1. **link's chinook rearing slope limit:**
   - "no steeper than 5.5 %" (M intro, "What is a threshold..."; M table "chinook rearing" link column, and the chosen-at-1.96 column "no steeper than 5.5 %")
   - "5.49 %" (C intro, both C tables, "Before you use it", Candidates row)
   - "0.0549 m/m" (M step 6 "Gradient maxima in the grid")
   
   The same 5.5 % also appears for coho (link column and 1.96 choice), grayling (1 SE choice) and bull trout spawning (link column and 1.96 choice) in M's table, though the grid holds only 0.0549.
2. The tuned chinook slope appears as "9 %" (M, C, S) and as grid value "0.09" m/m (M). Same value in a different unit; worth noting given item 1.
3. Distances appear as "1 km" (M, C) and as "1000" m in the grid. The curve's last distance is "50 km or more" (C caption), while the cap is "Walk cap read by the curve: 50000 m" (M step 9). Thousands separators vary: "10000 m", "50000 m", "10000 m2" (M settings) against "1,000" and "5,000 m" (C Candidates row).
4. Site counts appear rounded and exact:
   - "About 46,000 sites remain" (M step 5) vs "45,529" (M table and M Limits)
   - "roughly 7,800 visits" (S) vs "7,823" (M table, C Records row)
   - "about 4,900 visits" (S, twice) vs "4,858" (M table, C Records row)
   - "between 6,100 and 8,400 candidate habitat definitions" (M) vs "6,149" (C)

## 4. Counts or shares that seem to report the same thing but differ

1. **Number of species and stages.**
   - M: "each of the 6 species and life stages with enough records" (intro), and "a close call for 3 of the 6 species and stages" (Limits). M's table lists 6, chinook rearing among them.
   - S Limits: "the 6 other species and stages both networks could fit". That is 7 counting chinook rearing.
2. **Watershed groups where link expects chinook.**
   - C table note: "Habitat is summed over the 136 watershed groups link classified for chinook when the comparison ran".
   - C Records row: "7,823 sites in 111 watershed groups ... in groups where link expected chinook when the tuning ran".
   
   Only "comparison" vs "tuning" hints at a difference. The text never says why the counts differ.
3. **"Placed" sites.**
   - M Limits: "Crews measured the slope of the channel at 18,759 of the 45,529 placed sites".
   - M step 5 says sites drop out after placement. About 52,000 minus about 4,000 dropped at placement leaves about 48,000 placed. 45,529 is the "kept" count in M's table.
4. **When a visit "starts a segment of its own".**
   - M settings: "Segment start taken as the visit's segment within: 5 m".
   - S figure caption: "A visit starts its own segment when the segment begins between 1 m below it and 5 m above it".
   - Both bear on the "3.4 % against 3.0 %" check (M step 3, M Limits). Nothing says whether these are two rules.
5. **Visits whose slope flips across a limit.**
   - S "How often does it happen?": "Of the roughly 7,800 visits ... about 400, and only 7 of those caught chinook".
   - S Limits: "of the roughly 4,900 visits the tunings scored, 225 read a slope on opposite sides of a chosen limit ... and 7 of those caught chinook".
   - The denominators are named. But "9 % or 13 %" vs "a chosen limit" and the identical "7" make it read like the same check giving two answers.
6. **Stability under redraws.**
   - M step 8: "the exact habitat definition came back ... in only 10 % of the redraws".
   - C "Three other checks.": "a flow floor is chosen in every draw; the recommended slope limit in 44 %".
   - The two measure different things (the exact definition vs one dial), but neither article reports the other's number. A reader comparing 10 % and 44 % has to work that out alone.
7. **Dropped records.**
   - M "Where are fish sampling records lost?": "66 % of the 6,100 dropped".
   - M step 1 gives "About 52,000 site visits" and M's table gives 45,529 kept. That gap is about 6,470.
   - M step 5 says "About 46,000 sites remain", which implies about 6,000.
   - Separately, "6,100" is also M's lower bound for candidate counts, which invites confusion.
8. **The candidate grid.**
   - M step 6's slope grid (0.03 ... 0.3) has no 0.105, 0.035 or 0.085. Yet M's table lists link's definitions at 10.5 %, 3.5 % and 8.5 %, and chooses "no steeper than 10.5 %" for bull trout rearing at 1 SE.
   - C says "6,149 habitat definitions, link's among them", which is exactly the size of the grid alone.
   - Nothing says link's values are added to the grid for other species, which the "6,100 and 8,400" range may reflect.
9. **The exception distance.** "Exception distance the pick moves off: 200 m" (M step 7), but 200 is not among the "Exception distances: 100, 250, 500, 1000, 2000, 5000 m" (M step 6).
10. **How many networks.** S describes two networks throughout, but its segment-start figure counts visits "on three of link's networks" ("link 0.66.0's, link 0.78.2's and link 0.78.1's"). All three articles cite link version 0.78.1.

## 5. What each article is for, and where I got most lost

- **M (method):** It describes the whole pipeline. It takes electrofishing sites, places them on streams, scores a grid of size, slope and near-river candidates by cross-validated deviance across watershed groups, and picks the close call nearest link's current definition. **Most lost:** steps 7–8 and their settings blocks ("fe", "cloglog", "Smoke gate", "nuisance coefficient", "pick", "1 SE", "close call", "1,323 against 1,460"). These come long before score, SE and close call are explained in the later "How are two habitat definitions told apart?" section.
- **C (chinook rearing):** It presents the recommended chinook rearing definition (0.75 m³/s floor, 9 % slope, smaller streams within 1 km of a 3 m³/s river), with the evidence and caveats behind it. **Most lost:** "How sure are we?" and the 1.96 choice.
  - The text says the stricter choice "raises the flow floor from 0.75 to 1 m³/s" while also moving "toward link's", though link's definition has no flow floor at all.
  - The wetland paragraph ("near-a-river pair", "none on stream lines") left me unsure what link's definition does off stream lines.
- **S (stream splits):** It shows that cutting segments at fish observations changes the slope a site is scored on, and so changes the tuned chinook slope limit: 13 % on the full network, 9 % on the minimal, 15 % on the Atlas line. It also says which one the published thresholds use. **Most lost:** the segment-start figure.
  - It brings in three link versions as "three of link's networks" in an article about two networks, and never maps them.
  - The opening line "Chinook rearing's slope limit is 13 % on link's full network" also reads as if link itself held these limits, not that they are tuning results.
