# Code-check round 4, an enumeration (#549)

Reviewed: the branch at b2d003fe (the limits cleared in `link` 0.120.0), 2026-12-28. Two sets walked member by member: every sentence the
branch wrote in the published files, and every column and code the two scripts read.

## Checklist read

- `code-check-python.md`: 0 of 11 read (no Python in the diff).
- `code-check-r.md`: the openings of 3 ("A database driver's value is not a base R type — and it fails twice", "Postgres row order is
  never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it", "`match()` treats NA as a
  matchable VALUE, so two unknowns join to each other"); the other 136 not read past the index.
- `code-check-shell.md`: 0 of 78 (no shell in the diff).
- `code-check-spatial.md`: the opening of 1 ("A name is not a key: `GNIS_NAME` matches features all over BC"); the other 102 not read past
  the index.
- `code-check.md`: "Documentation Staleness" in full; up to 45 lines each of "A proxy is not the property", "A guard's scope, escape
  hatches, and remedies", "The probe is broken before the world is", "Verification that reads its own output" and "One fact derived
  twice"; about 16 lines each of seven other mechanisms and of "An assertion that matches an interpolated value cannot see the claim
  around it". Not read: "A shared working tree, and what
  generators leave in it", "A wrapper's exit is not the work", and the remaining stand-alone rules.

index, diff and changed files read from file, in part: the index's headings; the two scripts, both logs, the CSV, the page, `findings.md`
and rounds 1 to 3 from the checkout; the other published files as their diffs. `link` was read at its v0.120.0 tag.

## Enumeration

- **Set A, 150 members, 8 failed.** 134 on the page (split on sentence ends, one per table row, headings included), 6 in `NEWS.md`,
  3 each in `data-raw/README.md` and `inst/NOTICE.md`, 1 each in `CLAUDE.md`, `research/README.md`, `research/chinook_stream_size.md` and
  `planning/backlog.md`. The eight sentences b2d003fe changed are among them.
- **Set B, 32 members, 4 failed.** 21 for the visits, 11 for the observations, a member being one row of its table below: a column, a
  code, or a few columns that do one job.

The mechanism is round 3's. Three of the four columns that failed have a second column, or a second table, that says more, and neither
script reads it: `source_ref` beside `life_stage`, `source_ref` beside `gazetted_name`, and the length ranges of the counts table beside
the measured fish. The fourth, `status`, is a word the page read in another sense.

## Findings

1. **[severity: bug]** research/large_rivers.md:134-137, and data-raw/large_river_records.R:14-15 and its `stage` — "The Province's fish
   observations add little … Six name a young stage … None names a young steelhead" rests on `life_stage` alone. The same records
   carry `source_ref`, and 71 of those on the Bulkley above the limits come from one survey, "01-SEP-99 SUSTUT AND BULKLEY RIVERS JUVENILE
   STEELHEAD SURVEYS": 29 chinook, 14 coho and 28 rainbow trout records at 29 places, 1 to 165 km up the river, all with a blank stage. So
   43 of the 64 chinook and coho records the log counts as "not recorded" come from a survey of juveniles. The page's "six" is the
   count of a filled-in field, not of what the records hold on young fish.
   - It bears on steelhead too. A survey aimed at juvenile steelhead has rainbow trout recorded at 28 of its 29 places on the Bulkley and
     steelhead at none. That is the page's own point, "Crews may have written rainbow trout", on the river the map draws, and the page
     does not have it: rainbow trout are in the log and not on the page.
   - Limits of this: the title names the survey, not each fish, so a record is not proof of a young fish, and a rainbow trout record is not
     proof of a steelhead. The first report cites this same survey (Bustard 1999b), so it is not independent of the reports either.
   - Fix: read `source_ref` in the script, log the records of surveys whose title names juveniles, and rewrite the paragraph and its lead. No
     verdict moves; steelhead's and chinook's on the Bulkley gain support. The paragraph was changed in rounds 1 and 3.
   - **Rule:** code-check.md "A proxy is not the property"
2. **[severity: bug]** research/large_rivers.md:37 — "not blocked to it" reads as a barrier to the fish. The column is `status`, and `blocked`
   there means that no absence can be claimed, because the catch holds a code that could be the species. (Barriers are another
   column, `barrier_dnstr_*`, which the script also applies.) So the page never says that visits with an unidentified fish are left
   out. On unregulated rivers above the limits, with an area in range, that drops 11 chinook, 11 coho and 17 steelhead visits, every one
   with a fish coded `SP`, "Fish Unidentified Species". Of steelhead's 17, 16 are on the Iskut in the Lower Iskut, the one group that
   "could have shown them" (line 100, "Its 78 visits above the limit"). The "Limits" list names the visits left out for want of an area
   and not these.
   - Fix: say "no natural barrier lies below it, and no fish was recorded under a code that could be the species", and give the 17 in the
     steelhead section or under "Limits". No verdict moves: 11 more visits without chinook would make 61 of 183.
   - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
3. **[severity: bug]** research/large_rivers.md:85-86 — "Lengths were taken on 18 of the 61 visits with chinook and 39 of the 95 with coho."
   That counts `fish.rds`, the fish measured one by one. The export's counts table gives a smallest and largest length for many
   catches, and counting either, a length is recorded on 24 of the 61 and 58 of the 95. The longest stay 98 and 123 mm, so "the fish were
   young" gains support and `NEWS.md`'s "every fish measured under 125 mm" holds. This is the table round 1 found the ages in.
   (Read from the 2020-11-16 `counts.csv` by visit and species, before the load's repeat handling, so the final counts can
   differ a little.)
   - Fix: "Fish were measured one by one on 18 … and 39 …", or add the ranges to the script.
   - **Rule:** code-check.md "The probe is broken before the world is"
4. **[severity: bug]** NEWS.md:3 — "Chinook were caught above their limit on 61 of 172 electrofishing visits and coho on 95 of 224" and
   "Steelhead were caught on none of 177" do not say that regulated rivers are left out. Over all visits above the limits chinook were
   caught on 598 of 845, coho on 280 of 799 and steelhead on 105 of 400, those 105 on the Bridge River. So "none of 177" reads as
   steelhead never caught above 60 m³/s, which the page's own "Limits" contradicts. `research/README.md` has "unregulated". The
   entry was changed in rounds 1 and 3 and in b2d003fe.
   - Fix: "on 61 of 172 electrofishing visits to unregulated rivers", which then covers the steelhead sentence.
   - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
5. **[severity: bug]** NEWS.md:3 — "the upper flow limits `link` held them to until 0.120.0". Only `link`'s tuned build was held to them and only it
   changed (`default_tuned` and the two bundles that inherit it). `default`'s table still reads 100, 40 and 60 at v0.120.0; it sizes all
   188 groups by channel width, so there the limits never acted. The page has it right ("`link`'s tuned build left …"). New in b2d003fe.
   - Fix: "the upper flow limits `link`'s tuned build held them to until 0.120.0".
   - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
6. **[severity: fragile]** research/large_rivers.md:134-136 — three of the "six" young records are kept as the Bulkley's by `gazetted_name`, though
   their own project is creek sampling. The chinook fry of 2010 and the coho fry of 2009 and 2010 come from "Seymour and Lower Bigelow
   Creek(s) Sampling", at the very point (103.3 km, 83 m from the river's line) of the 2007 coho fry of the same series, which the script
   leaves out because its water body reads Seymour Creek. The other three, coho of 2012, lie 258 to 269 m from the river's line and nearer to
   two creeks. So "all on the Bulkley" is what the field says, and the field changes between years at one point.
   - Fix: say that three of the six come from a project sampling two creeks, at one point by the river, or leave the count out once
     finding 1 is in. The paragraph was changed in rounds 1 and 3.
   - **Rule:** code-check.md "A proxy is not the property"

## Set A, a verdict per member

Numbers are the page's sentences in order.

| members | what they say | from | verdict |
|---|---|---|---|
| 1-3 | title, header, which script reads what; `link`'s issue is closed and the limits cleared there | logs, `link` | hold |
| 4-8 | the answer; b2d003fe's "until the three limits were cleared in link 0.120.0 (2026-12-28)" | CSV, `link`'s release and pull request | hold: tuned build named |
| 9-12 | first table and its new heading | CSV | hold |
| 13-14 | unregulated; one line is one river | `regulated`, `blue_line_key` | hold |
| 15-18 | what it is not | - | hold |
| 19-22 | where the limits come from | evidence rows 119, 333, 341 (rounds 1 and 2) | hold |
| 23, 25-29 | population, polygons, regulated apart | script; all 245 distinct visits are on edge type 1250 | hold |
| 24 | "not blocked to it" | `status` | **fails**, finding 2 |
| 30-40 | shares by river size | CSV | hold |
| 41-58 | like with like, ratios, intervals, classes | CSV | hold |
| 59-61, 63 | sizes and ages | log, counts table | hold; no adult count, adult maturity code or hatchery comment on any of these visits |
| 62 | visits with lengths | `fish.rds` | **fails**, finding 3 |
| 64-66 | two groups; the rest | evidence | hold: 83; 49 + 1 and 49 + 2; the 6 and 12 rivers named |
| 67-77 | steelhead: the rule, the one group, rainbow trout | log | hold as counts; 72-74 omit finding 2's 16 visits, 75-77 finding 1's survey |
| 78-82 | the two rivers, their flow, one visit, workbooks | logs | hold |
| 83-96 | the reports and their seven quotes | all seven read in their passages; the share of coho rearing in tributaries, the surveys' dates and what the second report cites are on trust from rounds 2 and 3 | hold |
| 97, 99, 100 | "add little", "six name a young stage", "none names a young steelhead" | `life_stage` | **fail**, finding 1; 99 also finding 6 |
| 98, 101-103 | 204, 88 and 46 records; the releases | log, database | hold; 33 of the Morice's 45 without a stage are one line a year in the steelhead database, 1968 to 2000 |
| 104-116 | the recommendations, with "leave the limit cleared", and the next retune | page's own results | hold, and read right with the limits already cleared |
| 117-126 | margins, regulated rivers, no area | evidence recounted: 673/537/486, 575/185, 223/105; 24/46/40 and 9/18/0 | hold |
| 127-131 | placement | evidence: 14, 43, 12; 189 m; 7 on 4, 34 on 8 | hold |
| 132-134 | two flow loads | logs | hold |
| `NEWS.md` 1 | the limits `link` held them to | `link` | **fails**, finding 5 |
| `NEWS.md` 2, 3 | 61 of 172, 95 of 224, none of 177 | CSV | **fail**, finding 4; the 13 groups, 9 and 15 rivers and 125 mm hold |
| `NEWS.md` 4-6 | reports, margins, nothing published changes | page | hold |
| `data-raw/README.md` 1-3 | what the scripts ask, write and leave out | scripts | hold |
| `inst/NOTICE.md` 1-3 | observation counts, quotes, modelled flow | page, logs | hold |
| `CLAUDE.md`, `research/README.md`, `research/chinook_stream_size.md` | the table; the index row; the pointer | scripts, CSV | hold |
| `planning/backlog.md` | the layers made again with the limits cleared; the grades' page is PR #550 | `link`'s release notes; PR #550, open | hold |

## Set B, a verdict per member

The visits (`data-raw/large_river_use.R`), checked on the 245 distinct unregulated visits above any limit.

| column or code | what it really records | verdict |
|---|---|---|
| `site_visit` | one sampled plot, not one trip: the 172 and 224 visits are 136 and 189 place-days, and the catches 60 and 87 | holds; intervals redraw rivers, and the verdict needs 10 |
| `species_code` CH, CO | the crew's code; no sub-code or doubtful form in use | holds |
| `species_code` ST | no `SST` or `WST` in the extract | holds |
| `species_code` RB | rainbow trout as written, young steelhead perhaps among them | holds, said on the page |
| `present` | a positive count on every visit marked present | holds |
| `status` | `blocked` is a code that could be the species, not a barrier | **fails**, finding 2 |
| `in_range` | `link`'s presence table | holds |
| `barrier_dnstr_*` | natural barriers below | holds |
| `edge_type`, 6 values | river polygon main lines above the limits; 1450 left out | holds |
| `wb_river`, `wb_wetland`, `wb_lake` | the water body the line lies in | hold |
| `area_m2` | fished area; blank ones counted on the page | holds |
| `mad_pick` | modelled natural flow | holds |
| `regulated` | a dam recorded upstream | holds |
| `blue_line_key`, `gnis_name`, `watershed_group_code` | the line the visit was placed on. The export's own `GAZETTED_NAME`, which the script does not read, names the same river on 71 of the 72 visits that have one row or more in the measured-fish files, 28 of them visits with no stream code to check; the 72nd is blank | hold |
| `snap_confirmed`, `flag_ws50_mismatch` | the crew's 1:50,000 code; blank reads as no code | hold |
| `distance_to_stream` | to the line | holds |
| `year`, `data_set` | model terms | hold |
| `fish.rds` `length_mm` | fish measured one by one; the counts table also holds length ranges | **fails**, finding 3 |
| `fish.rds` `age` | blank here, and logged as such | holds |
| `fdis_catch_age.csv` `age_code`, `age_max` | age by count; "Unknown" and blank left out | holds |
| evidence, ledger and fish md5s | the published build | hold |

The observations (`data-raw/large_river_records.R`), checked on all 378 rows with every column of the table.

| column or code | what it really records | verdict |
|---|---|---|
| `blue_line_key`, `linear_feature_id` | where the point was snapped, within 500 m by the table's `match_type` for the records kept | hold with `gazetted_name` |
| `gnis_name` | the Atlas name, used to drop the lakes | holds |
| `species_code`, 6 values | as coded; the river also holds one `TR` (trout, no species), not read | holds |
| `life_stage`, 6 values and blank | a field most sources leave empty. `life_stage_code` adds one record, on Bulkley Lake, which is left out | **fails**, finding 1 |
| `source` | the database a record came from; "Releases Database" is all 11 releases | holds |
| `gazetted_name` | the water body named in the source, which changes between years at one point | **fails**, finding 6 |
| `activity` | none without a stage names rearing, as the log says; 13 of the records above the limits counted as naming no stage are spawning locations | holds |
| `observation_date` | often the report's date, or blank | holds, only years are printed |
| `observation_key` | unique; one fish or one place, not one visit | holds |
| `length_metre`, `mad_pick` | the river's length and flow | hold |
| the limits, by species | rainbow trout held to steelhead's | holds |

## Not done

- No bootstrap was run and the fit was not probed again: neither script has changed since the logs were written (1e321e9b).
- The groups and rivers in the comparison's fits (13 and 20 rivers) were read from the CSV only.
- Private text: the added lines were searched for home paths, local addresses, ports and connection names, and the repository's sweep
  was run in its `commits` mode; neither had a hit. Its `tree` mode was not run.
