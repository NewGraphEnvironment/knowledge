## Outcome

A pkgdown article, "How the fish passage priorities in past reports are mapped" (`vignettes/planning-method.Rmd`),
the menu's "Past reports" section, written for report repositories to port as a methods appendix. It says what a
priority on `data/rag_priorities.gpkg` is, which reports were read, how a report's table becomes rows, how a row is
matched to a PSCIS crossing and placed, how far a point can be trusted, and what the map misses. Every number is
computed inline from `inst/vignette-data/planning_method.rds`, a counts-only bundle (no crossing, stream or position,
since the report text's terms are open, #361) that `data-raw/vignette_planning.R` writes from the farmed table and both
layers of the GeoPackage with 0162's own functions taken from its text and 0161's skip taken from its parse tree;
`tests/testthat/test-vignette-planning.R` pins the five sources' md5s. The owner decided at the plan gate (2026-12-21)
to publish the article with the map's wrong locations stated and counted, and to leave the map unchanged.

What was learned, mostly from ten review rounds: a hand-written stand-in for a set the code defines (a zone regex, a
label read as a concept, a typed copy of a skip, a rank guard keyed to the flag that found a defect) kept producing
sentences short of their source, and each ended only when the guard was rebuilt from its population: the stated zone
by a construction that stops unless each field states exactly one zone; the printed-zone flag by swapping
`parse_utm()`'s assumed-zone literal in its parse tree; the priority wording by a read list of the ten crossing-table
wordings, so a new wording stops the build. A second class was counts about rows absent from the layer, which checks on
the layer's own rows cannot see: closed by holding the layer to this table (every point a row of it, and the table
committed no later than the layer) and by cutting every reason the layer cannot show ("dropped, lying outside the
groups" became "not on the map"). Named limits, accepted: a layer stale against an edited 0162 for rows it never placed,
a point deleted by hand from both layers, and a GeoPackage rewritten without a 0162 run are visible only to a 0162
rerun with a database.

## Measurement

On the tables as committed (farmed table 2026-07-28, GeoPackage 2026-09-02):

- 6,257 rows from 163 reports (175 readings; 8 reports read under two to four groups); 4,522 rows never tried (habitat
  inventories); 601 matched (438 by the report's own number, 23 normalized, 140 by provincial id); 4,656 rows have no
  point.
- 196 priority points under 256 priority rows (183 high, 73 moderate), from 267 crossing-table rows recorded high or
  moderate; 11 have no point.
- The match check: of the 472 matched rows we can compare with their printed position, 445 lie within 100 m of their crossing and 27
  more than 20 km away, none between; all 27 matched by the report's own number, in four reports. Six priority rows
  from two reports sit on the wrong crossing, 76 to 249 km from where their report put them.
- Positions: 1,119 of 2,370 UTM-shaped fields are read; of the 955 that state their zone in a form 0162 does not
  read, 155 state zone 9 and are read as zone 10, 94 of them placed far east of their site.

These turned the map's trust from an assumption into a count, and decided what the plan gate asked the owner.

Review cost: ten reviewer rounds plus the plan review and a blind reader, twelve agents against the bound of about
five per task. Rounds 2, 4, 6, 7, 8, 9 and 10 each found a defect inside an earlier fix; the loop ended by enumeration
(`review-verdict.md`).

## Owed

- Confirm the published site serves the article and its menu entry

Closed by: the pull request for branch 1-planning-method-article-for-reports-to-p
