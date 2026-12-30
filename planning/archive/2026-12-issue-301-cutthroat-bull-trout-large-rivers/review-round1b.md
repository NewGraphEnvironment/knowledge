# Review round 1b: the prose (#301, #564)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3 under "Mechanisms" (table rows skipped; a few very long lines read to their first 900
  characters), and "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it",
  "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers". 22 headings not read.
- code-check-r.md: "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each
  depend on it", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", and most of "A `data-raw/` script must load the source
  tree, not the installed package". 139 not read: the code is the other reviewer's.
- code-check-spatial.md: "A name is not a key: `GNIS_NAME` matches features all over BC", "A Freshwater Atlas main stem's downstream
  end lies on the receiving river's centreline, not at the confluence", "FWA `upstream_route_measure` misses the next segment's
  start", "FWA main flow is not edge type 1000 alone", "A relation between FWA watershed codes is not a place". 98 not read.
- code-check-shell.md: none read; no shell in this half. 79 not read.
- Index (its headings), diff and changed files read from file; the long changed files were read in the checkout.

## Findings

- **[severity: bug]** research/large_rivers.md:19-20, 203-204, 250, 267-269; NEWS.md:3; research/README.md (the `large_rivers.md` row) —
  **the Pine's reading rests on a filter the page does not disclose, and the visits it drops hold most of the bull trout catches.**
  - The page counts 34 visits on the Pine above 10 m³/s and 2 catches, says the map's other rivers "show few or none", and tells the
    map to say "our records say little of the Pine".
  - In the same evidence (`visits_link.csv`, `visits_species.csv`; in range, not blocked), 16 more Pine visits above 10 m³/s have no
    fished area recorded, and **9 of the 16 caught bull trout**: 6 of 6 at 10–30 m³/s, 2 of 9 at 30–100, and 1 of 1 at 181. With
    them it is 11 of 50 visits, not 2 of 34.
  - At 30–100 m³/s the table's 1 of 24, with none measured, becomes 3 of 33. One of the fish added is **110 mm** at 36.6 m³/s (visit
    184501_37_1, 2011), in the page's own 70–149 mm class. The other two catches were 360 mm (35.7 m³/s) and 308 mm (181 m³/s).
  - The Limits bullet gives the bull trout visits with no area only above 100 m³/s ("35, with 3 catches"), so a reader cannot tell.
    The log lists left-out visits only above 100 as well.
  - Dropping them from a catch rate is right, since a rate needs an area. Dropping them from "what was caught on the map's rivers",
    which is presence, without saying so is not. Print them beside the table, and reword the answer, the recommendation and both copies.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "A proxy is not the property"

- **[severity: bug]** research/large_rivers.md:19-20; NEWS.md:3; research/README.md (the `large_rivers.md` row) — **"the map's other
  unregulated large rivers show few or none" is contradicted by the page's own table.**
  - The bull trout section defines its rivers as "the ones carrying more than 10 m³/s". There the Wigwam (13–17) caught bull trout on 7
    of 7 visits, with 170 of 200 measured fish under 70 mm, and the Fording (10) on 2 of 4, with 9 of 14 under 70 mm.
  - The sentence holds only if "large" means above about 30 m³/s, which none of the three places says. State the flow.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** research/large_rivers.md:18-19; NEWS.md:3; research/README.md (the `large_rivers.md` row) — "A few in their
  first year were caught on the Elk, on two visits" counts only the stretch above 30 m³/s. Line 200 shows 2 more bull trout under 70 mm
  on the Elk at 10–19 m³/s, from two further visits (44 and 64 mm, 14 June 2010). By the page's own size rule that is four visits on
  the Elk. Say "where it carries 32 to 46 m³/s". (The two visits quoted are dated 14 and 19 August 2010, so their first-year reading holds.)
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: bug]** NEWS.md:3 ("no other river that size could test it"); research/large_rivers.md:182 ("Other rivers above 40 m³/s
  cannot answer for it"), and "untested elsewhere" at 18, 27 and 246 and in research/README.md — **stated as a universal, and the
  paragraph under it says otherwise.**
  - 20 of the 71 empty visits are in groups where cutthroat were caught on smaller streams. The page plays down only the Kettle's 11 (4 of 206).
  - The other 9 are on the Kootenay, in groups where cutthroat were caught on 51 of 96 and 55 of 171 smaller-stream visits. Those 9
    could have shown them and did not. They are weak evidence (one river, all in April 2018, 42.3 m² each), but not none.
  - The specification says "for other rivers the records do not say, since **most** of the empty visits are in groups where these
    records never show cutthroat". The page and NEWS dropped "most". Its fixed wording "untested elsewhere" has the same fault.
    "Barely tested elsewhere: 9 visits to the Kootenay caught none" is what the counts support.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/large_rivers.md:210 and 250-251 — "There is no visit on the Morice, on the Fraser in the Seton group" is
  false as written, and contradicts line 121 of the same page.
  - The evidence holds one visit on each for bull trout: the Morice in 2011 (97 m³/s) and the Fraser in 2009. Neither has a fished area
    and neither caught bull trout. Line 121 already says one visit is on the Bulkley or Morice above 40 m³/s.
  - The Bulkley below the Morice's mouth has none, as stated. Say "no visit that counts" and name the two.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** research/large_rivers.md:43 — Cutthroat's 40 m³/s has "no source we know of", but link records where it came
  from. At v0.121.0, `configs/default/config.yaml` gives the thresholds file as derived from bcfishpass's
  `parameters/example_newgraph/parameters_habitat_thresholds.csv` at `4699d0f`, and that file holds `rear_mad_max` 40 for WCT (and
  `rear_mad_min` 0.03, the same pair as coho's). What is unknown is what bcfishpass's value rests on. Say that instead.
  - **Rule:** code-check.md "The probe is broken before the world is"

- **[severity: fragile]** research/large_rivers.md:174-178 — "Reports agree on where the young are: side channels and margins" reads past
  both sources.
  - Cope et al. 2016 (p. 211) gives the quoted words as a general account of the species, cited to Cleator et al. 2009, and puts the
    young in "tributaries, side-channels and headwater habitats that serve as juvenile nurseries", against "mainstem river habitats
    that serve as adult rearing and over-wintering habitats". The page keeps "mostly in tributaries" but omits that the main stem is
    given to adults, which is the part that bears on a main-stem limit and points the other way.
  - The words also describe fry, which the page keeps, and "larger juveniles" in natal streams for one to four years, which it does not.
  - Elk River Alliance 2020 (p. 55) describes one side channel, with cutthroat and whitefish counted together, and says nothing of margins.
  - So one report supports a side channel of the Elk, and the other supports tributaries first. Reword the bold sentence, give the
    main-stem sentence, and cite Cleator et al. 2009 as the origin.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/large_rivers.md:168-170 — the Wigwam lengths are given as averages with no sample size. Table 3.5 on the
  quoted page rests them on 22 (0+), 7 (1+), **2** (2+) and **1** (3+) fish, caught 9–14 August 2000. The conclusion survives: the 19
  fish are 109 mm or shorter, under the 2+ range of 135–138 mm. But "the size of a two-year-old" rests on two fish. Say so, or say that the 19 are all 109 mm or shorter.
  - **Rule:** none

- **[severity: fragile]** data-raw/large_river_use.R:6-7 (header) — "Each spec was fixed and committed before its counts were made here"
  reads as if the counts were unseen. For #564 the specification itself says "Seen before this was written: every count above", which
  covers every cutthroat and bull trout class count, the nine Elk catches and the fish sizes. The research page makes that disclosure
  for the first three species (line 108) and nowhere for these two. Say in both places that the counts were known when the reading was fixed.
  - **Rule:** code-check.md "Verification that reads its own output"

- **[severity: fragile]** research/large_rivers.md:265-266 — "210, of them 160 on the Columbia River in the Revelstoke group), where 627 of
  the 661 fish measured were 150 mm or longer": "where" attaches to the Revelstoke group. 627 of 661 is over every regulated river above
  100 m³/s; Revelstoke's own is 579 of 586. The 14 fish under 70 mm are all on the Bridge, which the sentence hides.
  - **Rule:** none

- **[severity: fragile]** research/large_rivers.md:280-281 — "the two rivers' ranges were read from the database's load of 2026-12-27" was
  not updated. The page now also takes from that load the Elk's 91 km above 40 m³/s (line 157) and the side of the limit of the
  Province's 14 Elk records (line 179). Name the Elk.
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and right

- **Counts.** About 110 sentences and 127 new table cells. Every cell of the three tables matches `20261230_large_river_use.txt`; the
  faults above are in what the tables leave out and what the prose draws from them. The shares, 9 of 302, 39 visits in 4 groups, 19 of
  39, 71 / 51 / 20, 24 and 35 without an area, 11 unidentified, 19 of 99 and 16 of 173 placed by code, 693 and 1,479 regulated all match.
- **Places.** Visits at km 23, 26, 50, 51 and 90, catches at four, young measured at all four. Km 90 is by Sparwood, by the visits' coordinates.
- **Three groups with no cutthroat below a natural barrier.** Holds without the area filter too: Duncan and Slocan hold them only above
  one, and the Illecillewaet's group holds none.
- **Province's records.** 14 young cutthroat above 40 m³/s, 2007 to 2020, 3 places, 13 from salvages; no life stage on any bull trout record.
- **link at v0.121.0.** 40 for cutthroat in `default` and `default_tuned`, open in `default_tuned_review`; bull trout open in all three.
  `default` still holds 100, 40 and 60 for the first three species, so `CLAUDE.md` and the script header are right.
- **Quotes.** McPhail and Baxter pp. 13 and 15, Bustard and Schell p. 105 and Hagen p. 33 say what the page draws from them.
- **`data/large_river_use.csv`.** 52 rows added, none changed, as NEWS says.
- **The report search's "nothing found".** Checked in part: a scan of `pine` and `bull_trout` for main-stem passages naming the Pine,
  Fraser or Bridge with a young stage found no counterexample. The other three stores were not checked.
- **CLAUDE.md, data-raw/README.md, inst/NOTICE.md, research/review_grades.md, data-raw/large_river_records.R's header:** no finding.
- **Private text:** searched this half's added lines for home paths, host names, ports, ssh and password-manager references. None found.
