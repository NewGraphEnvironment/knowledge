# Code-check round 6 (#1)

## Checklist read

- **code-check-python.md:** read in full. The diff adds no Python.
- **code-check.md:** I read the prose of all fourteen H3s under `## Mechanisms` and skipped the table rows and the evidence blocks. I did not read the headings under "Rules that stand alone".
- **code-check-r.md:** I read 17 headings:
  - "`nzchar(NA)` is TRUE…"
  - "`vapply(..., USE.NAMES = FALSE)`…"
  - "`system2(stdout = TRUE)` warns…"
  - "Under `R CMD check`, tests run from a temp dir…"
  - "A `skip_if_not()` skips only its own `test_that()` block"
  - "CSV whitespace…"
  - "`identical()` on two reader results…"
  - "A `data-raw/` script must load the source tree…"
  - "`kable()` with no `format`…"
  - "`match()` treats NA…"
  - "`sort()` and `order()` collate…"
  - "`paste()` with a zero-length argument…"
  - "`ifelse()` with an all-NA test…"
  - "`expect_gt()` and friends…"
  - "Rscript reads a script as it runs…"
  - "A duplicate knitr chunk label…"
  - "knitr and pandoc rewrite a caption…"

  I did not read the others.
- **code-check-spatial.md:** I read 5 headings: "A coordinate stored as an attribute…", "A GeoPackage is a SQLite database…", "The same leak reaches R and OGR SQL…", "A name is not a key…" and "A GDAL failure partway through `sf::st_read()`…". I did not read the others.
- **code-check-shell.md:** I read 1 heading, "Git plumbing calls whose default answers a different question". I did not read the others.
- **writing.md:** I read "Check that each guard covers the set its sentence names" and "State each claim by the code's definition" in full.
- index, diff and changed files read from file.

## Method

I made a detached scratch worktree at 878ecd93 and reran `data-raw/vignette_planning.R` there.
- The bundle was `identical()` to the committed one, apart from `meta$written` and `meta$commit`.
- The article's chunks passed. I ran them with `knitr::purl()` after `load_all()`.
- `test-vignette-planning.R` passed: 30 passed, 0 failed, 0 errors.
- I also rendered the article and read every printed sentence from the HTML.

I ran three mutations. Each was committed in the scratch worktree, and only the bundle was rerun, as a reader who skips the test's message would do. After each I ran the article's chunks and the test:

1. **0161's table rewritten and 0162 not rerun.** I removed 20 read, unmatched, non-priority rows that sit on the layer at their printed position, and left the GeoPackage as it was.
2. **0162's `parse_utm()` reads `Zone 10 <E>E <N>N`, and 0162 not rerun.** This one stopped: "a point placed on a stream holds a position parse_utm() reads". Round 4's stream check fires on it.
3. **0162's `parse_utm()` reads `<E>E <N>N (UTM, zone not stated)` as zone 10, and 0162 not rerun.** I chose this form by a probe: every row it newly reads is unmatched, none is on the layer, and all of them lie inside the groups.

To check where unplaced positions lie, I read the nine groups' union from a database's `fwa_watershed_groups_poly` and buffered it by 0162's 0.012°. Nothing from that probe is in the repo. The worktree has been removed, and the main checkout is clean.

## Enumeration

Round 5's 40 places, re-walked against 878ecd93:

| # | Place | Now |
|---|---|---|
| 1 | `d$tried` from 0161's parse tree | holds. The pattern read is `habitat-inventory` with ignore.case; the run reproduced |
| 2 | `crossing_table`, `rank`, `candidate` from 0162's text | holds (the bundle reproduces) |
| 3 | md5 of 0161/0162 as a token for the code that wrote the data | **does not hold** for rows absent from the layer. Mutation 3 passes every guard (finding 1) |
| 4 | gpkg md5; the bytes-only remedy | holds |
| 5 | `zone_printed` by `swap` | holds (`n_swapped` = 1) |
| 6 | the `stated` zone construction | holds. I tabulated the masked shape of each match: all 955 are a zone statement (`## ####`, `##U`, `UTM##`, `Zone #`, `zone ## inferred`). The 155 are zone 9 |
| 7 | Table 1, 841 / 293 | holds (printed) |
| 8 | Not tried 4,522; Francois Lake 2,366 of 2,498 | holds |
| 9 | "163 of them gave rows" | holds |
| 10 | 40 crossings each in two reports | holds, and the guard is exact. Each crossing's term rows−1 is at least its multi-report indicator, so the equality forces every such crossing to 2 rows from 2 reports and every other crossing to 1 row |
| 11 | caption "sums to more than the 196 points" | holds: 198 > 196, guard `>`. The excess can only come from points shared across routes, because per-route distinct counts minus the overall distinct count equals the cross-route repeats |
| 12 | same-named stream caveat | holds. It is 0162's `ST_GeometryN(…,1)` on `fwa_named_streams`, with `match()` taking the first row |
| 13 | worked case "which prints no position for them" | holds: `coords_printed` = 0 and guarded |
| 14 | 155 zone 9, 94 placed far east | holds. All 94 are `report-utm`, their longitudes 6° east of where zone 9 puts them |
| 15 | 1,251 unread, "on a few, another number" | holds. 903 carry a UTM word, 137 are lat/long-shaped and 211 others are mostly dotted `#.#.#` forms. One holds a distance |
| 16 | 47 in degrees and minutes | holds: 45 are D°M'S" and 2 are degrees with minutes |
| 17 | high and moderate rows left off the layer (line 79-80) | **does not hold in the converse** (finding 2): 13 priority-layer rows recommend deactivating the road |
| 18 | data-raw/README.md paragraph | holds. Its remedy is the broad one: any change to 0161 or 0162, rerun them |
| 19 | cited pages | unchanged since round 5 read them. Round 5's fixes did not touch lines 69-74, 125-127 or 141-143. Not re-read |
| 20 | "read under two to four groups"; Bowron | holds (reread 8, max 4) |
| 21 | old drop sentence | cut in round 5. Its claim survives at line 273-274 (finding 1, place 46) |
| 22 | "every surveyed crossing we match against lies inside the groups" | holds. Every matched row is on the `pscis` route (601 = 601), so none was clipped |
| 23 | tributary-only rows on the stream they join | holds (34 `stream-snap-parent`) |
| 24 | "high or moderate … at a road crossing" | holds by `is_crossing_domain()` |
| 25 | "only its wording made common" | holds |
| 26 | "The provincial number … names one crossing" | holds |
| 27 | the ladder against `choose()`/`norm_key()` | holds: `recon_row()` tries pscis-id, then external-ref, then normalized-ref |
| 28 | "told to label…", "told to copy…" | holds (unchanged) |
| 29 | "four ways" | holds (unchanged) |
| 30 | `moved`, `groups`, `worked`, `multi`, `xy_key`, `read_other_zone_placed` | hold |
| 31 | privacy test | holds. It passed, and nothing in this file names a crossing, stream or position |
| 32 | "None of them is a priority row" | holds: `read_other_zone_candidates` = 0, guarded over all 155 |
| 33 | the 61 not on the map, none matched | holds: `read_other_zone_matched` = 0, guarded |
| 34 | "WGS 84" | accepted (C). It holds as 0162's code |
| 35 | "about a kilometre" (line 189) | accepted (C). It holds as 0162's 0.012° |
| 36 | one label per reading | holds: 0 readings carry two `table_source` values |
| 37 | "such as road deactivation prescriptions, habitat assessments and sediment hazard inventories" | holds by content: the 467 restoration, 242 habitat-assessment and 131 hazard rows |
| 38 | "Rows from other habitat and riparian assessments are tried" | holds: 242 of 242 are tried |
| 39 | the round-4 message | replaced; see 44 |
| 40 | header lines 13-15, priority-layer membership | holds in part, as round 5 found: the `report-utm` rows are compared by coords and the others by count |

Round 5's new places:

| # | Place | Now |
|---|---|---|
| 41 | "the other 132 are not on the map" (line 250-251) | **holds today.** By (report, position) key, 500 of the 632 read, unmatched rows are on the layer and 132 are not. In the database, 0 of the 132 lie inside the buffered union. **It does not hold under mutation 1**: it printed 112, while 132 of the table's rows were still off the map, and every guard passed (finding 1) |
| 42 | "the other 61 are not on the map" | holds. It is keyed: there are 155 distinct keys, none shared with another row, and 94 on the layer |
| 43 | stop "a point placed on a crossing is an unmatched row" | holds. 0 layer `pscis` rows are unmatched. In the table, matched ⇔ `pscis_lon` present (0 exceptions each way), and that is 0162's route. The stop reads the layer's own field, so it says nothing about the table (finding 1) |
| 44 | the test message | **does not hold as a remedy** (finding 3) |

Places the list missed:

| # | Place | Now |
|---|---|---|
| 45 | line 79-80, read the other way: no row calling a road to deactivate "high priority" is on the priority layer | **does not hold**: 13 (finding 2) |
| 46 | bullet line 273-274: the unplaced rows are those with no match, no read position and no stream found, or whose point falls outside the groups, "4,656" | **holds today** (database: 0 of the 132 read, unmatched off-map rows are inside). **Under mutation 3 it is false for 19 rows, with every guard passing** (finding 1) |
| 47 | test lines 41, 43 and 47, and vignette_planning.R:267: "each row is placed by one route or not placed" and the standout sums | **cannot fail**: each is an identity of how the bundle defines `unplaced` and `candidates_not_placed` (finding 1) |
| 48 | `unplaced = nrow(d) − nrow(sites)`, `candidates_not_placed = candidates − nrow(stand)`, and the N of 41: a table count minus a layer count | **holds today**. The layer is a sub-multiset of the table on all 20 shared columns: 0 layer rows match no table row, and no key has more layer rows than table rows. **Unguarded** (mutation 1) |
| 49 | comment lines 157-160: "so a read, unmatched row is on the layer only by its printed position" | holds of the layer's rows. As a claim about the table's rows, it rests on 48 |
| 50 | Table 2 "Every placed row" column, and "Of the 267 … 256 are placed and 11 have no point" | holds today, and rests on 48 |

## Findings

- **[severity: fragile]** data-raw/vignette_planning.R:157-186, 253-255, 267; tests/testthat/test-vignette-planning.R:41, 43, 47; vignettes/planning-method.Rmd:204-205, 211-212, 250-251, 273-274. The same mechanism as round 5's (A) is still at work. The layer checks hold each row the layer holds to 0162's functions, by that row's own fields. Nothing holds the layer to **this table's** rows, and nothing holds a claim about the rows that are **absent** from it.
  - **What depends on it.** Every count that subtracts a layer count from a table count rests on the layer having been written by this code from this table: `unplaced`, `candidates_not_placed` and the new N of "the other N are not on the map". So does the bullet that assigns the unplaced rows their reasons.
  - **Mutation 1** (0161's table rewritten, 0162 not rerun, 20 read, unmatched rows removed):
    - What printed: "the other 112 are not on the map" and "4,636 rows have no point".
    - What was true: 132 of the table's rows were off the map, the true unplaced count was 4,656, and the layer carried 20 points that are no row of the table.
    - What passed: every `stop()`, every `stopifnot`, and the test (30 passed, 0 failed).
  - **Mutation 3** (0162's `parse_utm()` reads one more printed form, 0162 not rerun):
    - What moved: `read` went from 1,119 to 1,138 and N from 132 to 151.
    - What became false: the bullet at line 273-274. 19 rows have no match and a position the code now reads. They lie inside the groups (database, buffered union) and have no point.
    - What passed: everything. Round 4's stream check, which caught mutation 2, cannot see rows the stale layer never placed.
  - **Why the existing guards pass.** The checks that would compare the two sides are identities. `unplaced` is defined as `nrow(d) - nrow(sites)`, so the stop at line 267 and the test at line 41 ("each row is placed by one route or not placed") cannot fire. The same holds for test lines 43 and 47.
  - **Where round 5's fix left it.** The fix removed the drop's reason from line 250. Line 273-274 still states it as the partition of the 4,656.
  - **Today.** Every place holds, measured:
    - the layer is a sub-multiset of the table on all 20 shared columns;
    - 500 of the 632 read, unmatched rows are on it by key;
    - 0 of the 132 off it lie inside the buffered union.
  - **Remedy, in two parts:**
    1. Stop unless the layer's rows, keyed on the shared columns, are a sub-multiset of the table's rows. Then take `unplaced`, `candidates_not_placed` and N from that keyed match rather than from differences. This adds no number that moves today, and it catches mutation 1.
    2. For the bullet, either state the count without assigning reasons, or hold the reason where a database is reachable and refuse the bundle otherwise (round 5's second option). Mutation 3 cannot be caught without the polygons or a 0162 rerun.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "Restore the bug and prove the guard fires" ; writing.md "Check that each guard covers the set its sentence names"

- **[severity: bug]** vignettes/planning-method.Rmd:79-80. "Some reports also call a road to deactivate, a stretch of bank to replant or a crossing that sheds sediment 'high priority'; those are not fish passage priorities, and we leave them off the priority layer." The sentence describes the set by the content of its rows.
  - **What the code defines.** The code sets the line by the table's label, `is_crossing_domain()`, not by what a row recommends.
  - **What the layer holds.** 13 rows on the priority layer (12 high, 1 moderate) are rows of tables labelled as fish passage crossing tables whose recommendation is to deactivate the road. A reader takes the sentence to mean the layer holds no road-deactivation items, and it holds 13.
  - **Why earlier rounds missed it.** Round 5 (#17) checked only that the examples exist among the rows left off.
  - **Remedy.** Name the set as the code does, for example "rows of tables whose label is not a fish passage crossing table (road deactivation prescriptions, …) are left off, though a crossing table's own row whose remedy is to deactivate the road stays". Guard it with the count of priority rows whose recommendation mentions deactivation, or cut the examples.
  - **Rule:** writing.md "State each claim by the code's definition" ; code-check.md "A proxy is not the property"

- **[severity: fragile]** tests/testthat/test-vignette-planning.R:24-26. The message says: "If 0161 moved: where the change cannot alter what recon_row() skips or how choose() matches, rerun only Rscript data-raw/vignette_planning.R".
  - **Why the condition is too narrow.** The table 0161 writes, and the article's sentences about it, also depend on code outside those two functions:
    - the group stamp, `coalesce(get("wsg"), code)` at 0161:129, behind the article's line 135-137;
    - the ladder's order inside `recon_row()` and `norm_key()`, behind line 147-154;
    - the crossing indices `choose()` is handed;
    - the joined-code refusal.
  - **What a reader would do.** A reader who changes the group stamp reads the message as "rerun only the bundle". The test then goes green with the table and the group-rule sentence describing code that no longer exists.
  - **Round 5.** Round 5's prescribed wording ("recon_row()'s skip or the ladder") was itself narrower than the table's dependence, and the fix narrowed it again to `choose()`.
  - **Remedy.** Key the shortcut to the outcome: "where the change cannot alter the table 0161 writes, nor the rules the article states of it (the skip, the ladder, the group of a row)". data-raw/README.md:112-115 already states the broad remedy.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

The mechanism in finding 1 reaches these places:
- 41 and 48: the differences of counts;
- 46: the bullet;
- 47: the identities posing as checks;
- 49 and 50: the comment and the sentences built on the pairing;
- 43: the new stop, which reads the layer's own field.

Findings 2 and 3 are single places. Each is a sentence or remedy written by a member or a prescribed wording rather than by the code's definition.
