# Code-check round 4 (#1)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms`, all fourteen (table rows skipped). "A guard's scope, escape hatches, and remedies", "A proxy is not the property", "A guard that fails toward pass" and "Verification that reads its own output" were read closely. The headings under "Rules that stand alone" were not read.
- code-check-r.md: 11 of 136 headings read: "`system2(stdout = TRUE)` warns on a non-zero exit…", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "A `data-raw/` script must load the source tree…", "Long non-ASCII text makes base R extraction crawl", "`sub()` takes one replacement…", "`[[` on a named ATOMIC vector…", "`kable()` with no `format`…", "CSV whitespace…", "Postgres row order is never fixed…", "`vapply(..., USE.NAMES = FALSE)`…", "A `skip_if_not()` skips only its own `test_that()` block". The other 125 were not read.
- code-check-spatial.md: 3 of 101 headings read: "A GeoPackage is a SQLite database, and that leaks in three ways", "The same leak reaches R and OGR SQL, and a GeoPackage's bytes are not its content", "A name is not a key: `GNIS_NAME` matches features all over BC". The other 98 were not read.
- code-check-shell.md: none of its 77 headings read. The diff adds no shell, and its one `git` call goes through `system2()`, which the R heading covers.
- index, diff and changed files read from file.

Method: I made a detached scratch worktree at c72345e1. There I reran `data-raw/vignette_planning.R`, whose bundle was equal to the committed one bar `meta$written` and `meta$commit`, and ran `test-vignette-planning.R` (30 expectations, 0 failed). I then probed the tables, ran one mutation, and measured against the group polygons and the stream-crossing files of a reachable fwapg database. The worktree has been removed.

## The two tokens, tabulated

| What the guarded code reads, or what the article rests on | md5 test (`meta$md5`) | "commit these first" refusal |
|---|---|---|
| `data/priority_farmed_all.csv` | covered | covered |
| `data/rag_priorities.gpkg`, both layers | covered. **Over-covers**: a change to the bytes alone moves the md5 with no change to the rows (finding D) | covered |
| `scripts/0162`: `num`, `parse_utm` (and the `swap` of its assumed zone), `rank_priority`, `is_crossing_domain`, `%||%` | covered, as today's text | covered |
| `scripts/0161`: `recon_row()`'s `grepl()` pattern and `ignore.case` | covered, as today's text | covered |
| `data-raw/vignette_planning.R` (`worked_report`, `near_km`, the zone construction, the `degrees` and `utm_shaped` patterns) | covered | covered |
| **the 0161 and 0162 code that wrote the two tables** | **not covered**. Round 3's remedy is a message only, and the guards admit a bundle rebuilt from changed code over the old layer (finding A) | **not covered** |
| whether 0162's run had a database | **now covered for what the article asserts**: a run with no database fails three guards (`report-utm < read_unmatched`, `stream-snap > 0`, `read_other_zone_placed < read_other_zone`). A run whose query for the stream snap failed also fails `stream-snap > 0`. A run with no clip polygon table stops in 0162 itself. | not covered (not its job) |
| 0161's own inputs (the `FARM_JSON` workflow output, `data/<wsg>/crossings.csv`) | not covered. `FARM_JSON` is tracked nowhere, so the first step the message prescribes cannot be run from the repo (finding A) | not covered |
| the FWA content of the database 0162 used (group polygons, `fwa_named_streams`) | not covered (out of scope) | not covered |
| stringr/ICU, sf/PROJ versions | not covered (immaterial at the 0.1 km / 20 km split) | not covered |

**Is round 3's remedy enough?** It is enough for a run of 0162 with no database: the strict guards catch it mechanically. It is not enough for a producer that changed after the tables were written. A mutation in a scratch copy showed this:

- **The mutation.** Widen 0162's bare-pair pattern to accept a comma between easting and northing, commit it, and rerun only the bundle, as a reader who skips the message would.
- **What passed.** The md5 test and every `stopifnot` in the article's chunks.
- **What went wrong in the bundle.** `read` became 1,127 and `read_unmatched` 640, while the stale layer still has 500 `report-utm` points. The article would then say that the other 140 "fall well outside the nine groups". For 8 of them that is false, because the old 0162 never read their position. Two of those 8 sit in the layer as stream-snapped points.

Cheap checks exist that need no database and pass on today's data:

- no stream-snapped site carries a `coords` that today's `parse_utm()` reads: 0 today, 2 under the mutation;
- every `report-utm` site's (report, coords) is a read, unmatched row, and its lon/lat is today's parse transformed: 0 rows off, 0 difference;
- `rank_priority(priority)` equals the layer's `priority_rank` on every site, and today's rank and domain functions select exactly the 256 rows of `rag_priorities`: 0 rows differ, 256 = 256.

## Enumeration

Round 3's 19 places, re-walked against the current tree:

| # | Place | Now |
|---|---|---|
| 1 | `d$tried`, from 0161's parse tree | holds |
| 2 | `crossing_table`, `rank`, `candidate`, from 0162's text | holds (the bundle reproduces) |
| 3 | md5 of 0161 and 0162 as a token for the code that wrote the data | **does not hold** (finding A) |
| 4 | the gpkg md5 against a 0162 run that clipped and snapped | holds for the no-database case, through the strict guards; the gpkg md5 over-covers (finding D) |
| 5 | `zone_printed`, now taken from `parse_utm()` by `swap` | holds. `n_swapped == 1` is guarded. 24 of the 164 are `GIS UTM`/`Field UTM` and 140 give a trailing zone token after the pair |
| 6 | the `stated` zone construction | holds. It fails closed: my first mutation, which read new forms, stopped it with "5 read fields state no zone" |
| 7 | Table 1's "table labelled …" rows and the 841 / 293 sentence | holds |
| 8 | "Not tried: habitat inventory" (4,522), Francois Lake's 2,366 | holds |
| 9 | "163 of them gave rows" | holds |
| 10 | 40 crossings named in two reports | holds |
| 11 | Table 2 caption "more than the 196 points" | holds (198 > 196; the guard is `>=`) |
| 12 | same-named stream caveat (line 257) | holds |
| 13 | all 15 of the worked report not compared | holds |
| 14 | 155 zone 9, 94 placed far east | holds. 0 of the 155 are matched, and all 94 are `report-utm`. Read in zone 9, 152 of the 155 lie inside the nine groups and 3 within 1.2 km, so zone 9 is their site and the zone 10 reading shifts each by 6.0° east. The clause "the other 61 fall well outside" **does not hold** (finding B) |
| 15 | the 1,251 unread | holds (round 3's measure of shapes) |
| 16 | 47 in degrees and minutes | holds |
| 17 | high and moderate rows left off the layer | holds loosely (round 3) |
| 18 | data-raw/README.md's list of what the refusal covers | holds (0161 now named) |
| 19 | cited pages | hold. Re-read: PSCIS user guide pp. 19 and 32, the reconnaissance manual's sec. 4.2.2 ("a unique three-digit number assigned to all sites within a project"), Hooft printed p. 1 ("15 priority sites (5 in each watershed)") and p. 7 (Table 4 by "My Crossing Reference"; its "Moderate" column is the habitat gain index, not a priority) |

Places the mechanism reaches that the list missed:

| # | Place | Now |
|---|---|---|
| 20 | "eight are filed under two to four groups and were read once for each" (line 99) and "The report is filed under the Bowron group" (line 128) | **does not hold** (finding C) |
| 21 | "the rest fall well outside the nine groups" (line 250) | **does not hold** (finding B) |
| 22 | "every surveyed crossing we match against lies inside the groups" (line 190) | holds. All 2,340 crossings in the nine `crossings.csv` lie inside the union, measured on a reachable fwapg's group polygons |
| 23 | "A row that names its stream only as a tributary" (line 186) against `snap_name()`, which strips everything before "trib of/to" | holds. Of the 34 `stream-snap-parent` sites, 30 have nothing before "trib", and 4 have only "unnamed" or "unnamed mapped" |
| 24 | "recorded as high or moderate … at a road crossing" and "crossing table" (lines 58, 76, 211), defined by `is_crossing_domain()` on the label | holds. All 9 labels the 267 candidates carry are crossing-priority tables |
| 25 | "only its wording made common" | holds. The standouts' priorities are `high`, `moderate` and `high-known-fish` |
| 26 | "The provincial number … names one crossing" | holds. The 2,340 ids are distinct across the nine groups |
| 27 | the matching ladder (lines 147–154) against `choose()` and `norm_key()` | holds (the code, not 0161's stale header) |
| 28 | "told to label habitat inventories" and "told to copy and not to infer" | holds (wf_farm_priority.js:15, 73, 80, 82–84) |
| 29 | "four ways" | holds (scripts/README.md "Report discovery — four axes") |
| 30 | bundle elements `moved`, `groups`, `worked`, `multi`, `xy_key`, `read_other_zone_placed` | hold. The `other_zone` key is shared with no other row, and no `other_zone` row is matched |
| 31 | privacy test (no id, stream or coordinate) | holds |

## Findings

- **[severity: fragile]** tests/testthat/test-vignette-planning.R:21-25; data-raw/vignette_planning.R:53-55, 137-153. Round 3's remedy for producers that changed after the tables were written is a message. Nothing mechanical ties the bundle's copy of 0162's functions to the layer those functions wrote.
  - **What goes wrong.** Change 0162 and rerun only the bundle. The md5 test goes green, and every guard in the article passes (mutation above: widened `parse_utm()`). The article's "the rest fall well outside the nine groups" then counts 8 rows the old code never read, 2 of which sit in the layer as stream-snapped points.
  - **The message cannot be followed as written.** Its first step, "scripts/0161 (FARM_JSON)", needs 0161's workflow output, which is tracked nowhere. A change to 0161's text alone forces it: a comment edit, like #374's after these tables were written. The only way to green the test is then to rerun the bundle alone, which is the case above.
  - **Remedy.** Add the three cross-checks tabulated above to `vignette_planning.R`. They need no database and pass on today's data:
    - no stream-snapped site carries a position `parse_utm()` reads;
    - each `report-utm` site is a read, unmatched row at its parsed position;
    - the layer's `priority_rank` and its `rag_priorities` membership agree with `rank_priority()` and `is_crossing_domain()`.

    Then have the message say what to do when 0161's input is unavailable.
  - Hits earlier changes (3) and (15).
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (a remedy in the error message is code the caller will run; run it for every input the clause can receive); code-check.md, "Verification that reads its own output".

- **[severity: fragile]** vignettes/planning-method.Rmd:249-250, 254-255. "the rest fall well outside the nine groups" (132 rows) and "the other 61 fall well outside the nine groups" assert a distance that neither the code nor any guard measures. What the code defines is the clip: more than a 0.012° buffer outside the group union, about 0.8 km east–west and 1.3 km north–south at these latitudes. The guards check only that some rows were dropped.
  - **Measured.** I placed each of the 132 at the position 0162 gives it and measured to the union of the nine groups' polygons in a reachable fwapg, which may not be the database 0162 used, though FWA groups are stable. The 132 lie 1.1 km to 5,284 km outside (median 7.8 km): 5 within 1.5 km and 50 within 5 km. The 61 zone 9 rows, read as zone 10, lie 1.1 to 13.2 km outside (median 4.2 km), 40 of them within 5 km.
  - **Remedy.** Say what the clip does: "lie more than about a kilometre outside the nine groups, so are dropped". Alternatively, compute the distance in the bundle, which needs the polygons.
  - Hits earlier change (15) indirectly: the strict guard proves a drop, not its distance.
  - **Rule:** writing.md, "State each claim by the code's definition"; code-check.md, "A guard's scope, escape hatches, and remedies" (a compression that adds a quantifier is unsupported until checked).

- **[severity: fragile]** vignettes/planning-method.Rmd:99-100, 128. Two sentences use "filed under" for a set the code defines as "read under", the distinct farm-target `code` per report:
  - "Of these reports, eight are filed under two to four groups and were read once for each";
  - "The report is filed under the Bowron group, and we read it there".

  The repo's record of filing contradicts both today. That record is `data/corpus_tags.csv`, the extent collections that 0161's header says a target's code is taken from. In it:
  - the worked report is filed under three groups (BOWR, TABR, WILL);
  - 5 of the 8 reports read more than once are filed under only one of the nine groups (for example, read under LCHL and NECR, filed under LCHL);
  - two reports filed under two or three groups were read once.

  The bundle cannot see filing at all: it counts readings.
  - **Remedy.** State them by the code's definition: "eight were read under two to four groups, once for each", and "We read the report under the Bowron group". The worked case's argument is unchanged.
  - **Rule:** writing.md, "State each claim by the code's definition"; code-check.md, "A proxy is not the property".

- **[severity: fragile]** tests/testthat/test-vignette-planning.R:21-25 (`data/rag_priorities.gpkg`'s md5). The token over-covers. The gpkg is the field layer, meant to be opened in QGIS, and a change to the file's bytes alone moves its md5. A journal-mode round trip (WAL, then back to DELETE) on a copy moved the md5 from the pinned value to another, with the rows untouched.
  - **What goes wrong.** The test then fails and tells the reader to rerun 0161 (whose input is untracked), then 0162 with a database, then the bundle, for a file whose rows are unchanged. The fix is `git checkout -- data/rag_priorities.gpkg`.
  - **Remedy.** Pin the layers' content rather than the file's bytes, or name the checkout in the message for that file.
  - Hits earlier change (3).
  - **Rule:** code-check-spatial.md, "The same leak reaches R and OGR SQL, and a GeoPackage's bytes are not its content"; code-check.md, "A guard's scope, escape hatches, and remedies".
