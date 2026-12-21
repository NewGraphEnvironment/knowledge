# Code-check round 7 (#1)

## Checklist read

- **code-check-python.md:** read in full. The diff adds no Python.
- **code-check.md:** I read the prose of all fourteen H3s under `## Mechanisms`, skipping the table rows and the evidence
  blocks. I did not read the 25 headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs".
- **code-check-r.md:** I read 10 headings in full: "CSV whitespace…", "`match()` treats NA…", "`sort()` and `order()`
  collate…", "`paste()` with a zero-length argument…", "`nzchar(NA)` is TRUE…", "`identical()` on two reader
  results…", "A database driver's value is not a base R type…", "Under `R CMD check`, tests run from a temp dir…",
  "A `skip_if_not()` skips only its own `test_that()` block", "Rscript reads a script as it runs…". I did not read the
  other 126.
- **code-check-spatial.md:** I read 4 headings: "Ask the file about its field names, not R", "A coordinate stored as an
  attribute…", "A GDAL failure partway through `sf::st_read()`…", "A reader that accepts a UTC offset…". I did not read
  the other 97.
- **code-check-shell.md:** I read 1 heading, "Git plumbing calls whose default answers a different question". I did not
  read the other 76.
- **writing.md:** I read "Check that each guard covers the set its sentence names" and "State each claim by the code's
  definition" in full.
- index, diff and changed files read from file. I also read `diff_round6_fixes` and `review-round6.md` first.

## Method

All work ran in a detached scratch worktree at 4fb9312c, since removed; the main checkout is clean.

- **Baseline.** I reran `data-raw/vignette_planning.R`. The bundle is `identical()` to the committed one apart from
  `meta$written` and `meta$commit`. The article's chunks pass (`knitr::purl()` after `load_all()`), and
  `test-vignette-planning.R` passes with `NOT_CRAN=true`: 30 passed, 0 failed, 0 errors, 0 skipped. I knit the article
  and read the changed sentences in the output.
- **Inputs unchanged since round 6.** `git diff --stat 878ecd93 4fb9312c` touches only the bundle script, the bundle,
  the test, the article and planning files. The CSV, the GeoPackage, 0161 and 0162 are byte-for-byte round 6's, so
  round 6's code readings of 0161 and 0162 stand. I re-measured every data place below rather than carrying its numbers.
- **The new stop's key.** The two share 20 columns (`pscis_lon` and `pscis_lat` are table-only; `coord_source` and
  `priority_rank` layer-only). No CSV header is renamed by `read.csv()`. 0162 reads the CSV with `readr::read_csv()`,
  so four shared columns arrive typed in the layer (three numeric, one logical). I simulated the layer's key for every
  one of the 6,257 table rows (readr's parse, then the script's `as.character()` and NA-to-"" folding): 0 rows key
  differently from the table's key. The table holds no duplicate key, and every one of the 1,601 layer keys occurs
  exactly as often in the table as in the layer.
- **Mutations** (each committed in the scratch worktree; only the bundle rerun, then the chunks and the test). I
  appended rows to the CSV with `write.table(append = TRUE)`. The original 6,258 lines stayed byte-identical in both
  mutated files, which is the control on the writer:
  - **dup:** 20 exact copies of read, unmatched rows that sit on the layer at their printed position (20 duplicated
    keys, measured);
  - **distinct:** the same 20 rows with their `notes` field extended, so each is a new key.
- **Database.** The database reached with the environment's connection held the clip polygons. I read the nine groups'
  union, buffered by 0162's 0.012°, and tested both the off-map rows and every layer point against it. Nothing from that
  probe is in the repo.

## Enumeration

Round 6's 50 places, re-walked against 4fb9312c:

| # | Place | Now |
|---|---|---|
| 1 | `d$tried` from 0161's parse tree | holds (0161 unchanged; bundle reproduces) |
| 2 | `crossing_table`, `rank`, `candidate` from 0162's text | holds (0162 unchanged; bundle reproduces) |
| 3 | md5 of 0161/0162 as a token for the code that wrote the data | accepted for an edited 0162 (round 6). Its table-side twin is finding 1 |
| 4 | gpkg md5; the bytes-only remedy | holds |
| 5 | `zone_printed` by `swap` | holds (bundle reproduces, `n_swapped` stop not hit) |
| 6 | the `stated` zone construction | holds: 955 read fields with no zone 0162 reads, each states exactly one (the stop passes); 155 state zone 9 |
| 7 | Table 1, zone 164 printed / 955 assumed | holds (measured from the bundle) |
| 8 | Not tried 4,522; Francois Lake | holds: 4,522 `habitat-inventory` rows by label |
| 9 | "163 of them gave rows" | holds (bundle reproduces) |
| 10 | 40 crossings each in two reports | holds: `multi_report_crossings` 40, 191 − 151 = 40 |
| 11 | caption "sums to more than the 196 points" | holds: 198 > 196 |
| 12 | same-named stream caveat | holds (0162 unchanged: first part of the line, first matching row) |
| 13 | worked case "which prints no position for them" | holds: `coords_printed` 0, guarded |
| 14 | 155 zone 9, 94 placed far east | holds: all 94 are `report-utm`, each exactly 6° of longitude east of where zone 9 puts it |
| 15 | 1,251 unread | holds (count measured) |
| 16 | 47 in degrees and minutes | holds (count measured) |
| 17 | line 79-81, the priority set | rewritten in round 6; see 52 |
| 18 | data-raw/README.md paragraph | holds: its remedy is the broad one (rerun 0161/0162, then this script) |
| 19 | cited pages | unchanged: round 6's fixes touched Rmd hunks at lines 50, 76-81 and 270-274, none a citation line. Not re-read |
| 20 | "read under two to four groups" | holds: 8 reports re-read, max 4 |
| 21 | old drop sentence | cut in round 5 |
| 22 | "every surveyed crossing we match against lies inside the groups" | holds: 601 matched, 601 `pscis` points; and 0 of the 1,601 layer points lie outside the buffered union (database) |
| 23 | tributary-only rows on the stream they join | holds: 34 `stream-snap-parent` |
| 24 | "high or moderate … at a road crossing" | holds by `is_crossing_domain()` |
| 25 | "only its wording made common" | holds for the priority layer: no crossing-table row carries the one arm that does more than reword (see 56) |
| 26 | "The provincial number … names one crossing" | holds (0161 unchanged) |
| 27 | the ladder against `choose()`/`norm_key()` | holds (0161 unchanged) |
| 28 | "told to label…", "told to copy…" | holds (unchanged) |
| 29 | "four ways" | holds (unchanged) |
| 30 | `moved`, `groups`, `worked`, `multi`, `xy_key`, `read_other_zone_placed` | hold (bundle reproduces; chunks pass) |
| 31 | privacy test | holds: passed; this file names no crossing, stream or position |
| 32 | "None of them is a priority row" | holds: `read_other_zone_candidates` 0, guarded |
| 33 | the 61 not on the map, none matched | holds: `read_other_zone_matched` 0, guarded |
| 34 | "WGS 84" | accepted (C) |
| 35 | "about a kilometre" | accepted (C) |
| 36 | one label per reading | holds: 0 readings carry two `table_source` values |
| 37 | "such as road deactivation prescriptions, habitat assessments and sediment hazard inventories" | holds: among unmatched other-table rows, 467 `restoration`, 229 `habitat-assessment`, 131 hazard-labelled (15 + 116) |
| 38 | "Rows from other habitat and riparian assessments are tried" | holds by the code's definition: the skip is `habitat-inventory` alone, so every other row is tried; 242 of 242 `habitat-assessment` rows tried |
| 39 | the round-4 message | replaced; see 54 |
| 40 | header lines 13-15, priority-layer membership | holds today in full: the priority layer's 256 rows, keyed on the 20 shared columns, are the same multiset as the in-priority rows of `rag_sites_all`. The script still checks only the count and the `report-utm` coords (unchanged since round 5, not re-raised) |
| 41 | "the other 132 are not on the map" | holds: 632 read, unmatched rows; 500 on the layer by key (500 `report-utm` points), 132 not; 0 of the 132 inside the buffered union (database). **Does not hold under dup or distinct** (finding 1) |
| 42 | "the other 61 are not on the map" | holds: 155 zone-9 rows, 94 on the layer |
| 43 | stop "a point placed on a crossing is an unmatched row" | holds: 0 `pscis` layer rows unmatched; matched ⇔ `pscis_lon` present, 0 exceptions |
| 44 | the test message | replaced; see 54 |
| 45 | priority layer holds rows recommending deactivation | 13 rows; now consistent with the rewritten sentence (see 52) |
| 46 | bullet "4,656 … have no point" | holds of the layer. Under dup/distinct it prints 4,676 (finding 1) |
| 47 | test lines 42 and 48, script line 278: identities | still identities of how the bundle defines `unplaced` and `candidates_not_placed`. Their meaning now rests on the stop at 170, which holds one direction only (finding 1) |
| 48 | table count less layer count | holds today, and the layer-in-table half is now guarded (51). The table-gained-rows half is not (finding 1) |
| 49 | comment lines 157-164 | holds as a claim about the layer as it stands ("counts the table's rows off the map" is literally true of the GeoPackage) |
| 50 | Table 2 "Every placed row", and "Of the 267 … 256 are placed and 11 have no point" | holds today: 267 candidates, 256 on the priority layer, 11 not |

Round 6's new places:

| # | Place | Now |
|---|---|---|
| 51 | the layer-in-table stop (script 163-172) | **Its key covers what the counts built on it need.** The key holds `report_id`, `coords`, `reconcile_method`, `priority` and `table_source`, every field the route checks, `in_priority`, N and `read_other_zone_placed` read; the reader's typing reproduces the table's text on all 6,257 rows. **It can pass while a table count less a layer count is wrong:** under dup and distinct, every stop, every `stopifnot` and the test pass (30/0/0), and the article prints "the other 152 are not on the map", "4,676 rows have no point", for rows 0162 would place (finding 1) |
| 52 | the rewritten priority-set sentence and its guard | clause (a), "Some reports also rate rows of their other tables high or moderate": holds, 295 rows in 20 reports, guarded `> 0`. Clauses (b) and (c), only crossing-table rows are priorities: hold, held by the script's line 191-194. Clause (d), "a crossing table's row stays on it whatever work it recommends": **holds today, unguarded, and the code has an arm that makes it false** (finding 2) |
| 53 | the unplaced bullet (line 274) | holds: 4,656 of 6,257, the count with no reasons |
| 54 | the new test message | holds as a remedy: the shortcut is keyed to the outcome (the table 0161 writes and the rules the article states of it), the parenthetical gives examples rather than a closed list, and a skip-pattern change falls in "otherwise" because it changes the table. Its last sentence ("If 0161's table … moved, rerun scripts/0162") is the remedy for finding 1, and nothing enforces it |

Places the list missed:

| # | Place | Now |
|---|---|---|
| 55 | rows added to the table and 0162 not rerun (the reverse of round 6's mutation 1) | **does not hold:** dup and distinct both pass every guard (finding 1) |
| 56 | 0162's `rank_priority()` arm `\\(deactivation\\)` → rank 3, against line 80-81 and line 78 | holds today: 61 table rows carry it, all in other tables (4 of them "h (deactivation)"); 0 crossing-table rows. Nothing guards it (finding 2) |
| 57 | line 181 and line 190: "Each row is placed by the first of these that applies … A row with none of these has no point. A point more than about a kilometre outside the nine groups is dropped" | holds today (database: 0 of 132 off-map read rows inside the buffered union; 0 of 1,601 layer points outside). False for the 20 added rows under dup and distinct (finding 1) |
| 58 | the stop's `as.character()` of the layer's numeric id columns | holds today (0 of 6,257 rows key differently). Latent only: R writes some round numbers in scientific notation (`as.character(1e5)` is `"1e+05"`), so a future row matched to such an id would stop with a remedy (rerun 0162) that does not fix it. It fails toward a refusal, not a pass; not raised |
| 59 | NEWS.md numbers (6 of 165, 76 to 249 km, 155 zone 9, 94 on the map) | holds (bundle) |
| 60 | CLAUDE.md entry: the test "fails when either source's md5 moves" | holds (the test holds both sources, among five files) |

## Findings

- **[severity: fragile]** data-raw/vignette_planning.R:163-172. The new stop holds the layer to the table in one
  direction only. It refuses a layer row the table lacks, but not a table row that the stale layer never saw because the
  table grew. This is the mechanism of round 5's (A) and round 6's finding 1 (guards that see only the rows the layer
  holds), now in the reverse direction. It hits round 6's fix.
  - **Mutations dup and distinct** (20 rows appended to the CSV, committed; 0162 not rerun; only the bundle rerun):
    - What printed: "the other 152 are not on the map" (line 252), "4,676 rows have no point" (caption line 206 and
      bullet line 274).
    - What was true: those 20 rows have the printed positions of rows on the layer, inside the groups, so 0162 would
      place them. The off-map read rows are 132, the unplaced rows 4,656, and line 181's "Each row is placed by the
      first of these that applies" and line 190's partition are false for 20 rows.
    - What passed: every `stop()`, every `stopifnot()`, and the test (30 passed, 0 failed, 0 errors). Rows added as
      matched rows would have been caught (the script's line 156); unmatched ones are not.
  - **How this differs from the accepted item.** Round 6 accepted a layer stale against an *edited 0162* because 0162's
    last commit postdates the layer's, so no commit-order check could stand in. For the *table* the order holds: the
    CSV's last commit is an ancestor of the GeoPackage's last commit at 4fb9312c.
  - **Remedy, measured:** stop unless the last commit touching `f_rows` is an ancestor of, or equal to, the last commit
    touching `f_gpkg` (`git merge-base --is-ancestor $(git log -1 --format=%H -- f_rows) $(git log -1 --format=%H --
    f_gpkg)`). The script already refuses uncommitted sources, so both are committed when it runs. On the scratch
    commits this check passes at 4fb9312c and fires on both dup and distinct. It is a proxy (a recommit is not proof
    that 0162 ran), but it catches the slip the test message warns about: 0161 rerun and committed, 0162 not. 0162
    rewrites the GeoPackage's bytes on every run, so a real rerun always gives the layer a new commit. Requiring each layer key
    to occur exactly as often in the table (`n_lay == n_tab`, which holds today) would catch dup only.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "Restore the bug and prove
    the guard fires" ; writing.md "Check that each guard covers the set its sentence names"

- **[severity: fragile]** vignettes/planning-method.Rmd:80-81, "and a crossing table's row stays on it whatever work it
  recommends". This hits round 6's fix: the rewritten sentence's guard (`st$other_table_ranked > 0`, line 53) covers
  only its first clause.
  - **What the code defines.** 0162 never reads `recommendation`, but `rank_priority()` has an arm that ranks a
    priority worded with "(deactivation)" as 3 (low) before the high and moderate arms, whatever level it names. So a
    crossing-table row the report recorded as "h (deactivation)" would be off the priority layer because of the work it
    names. That contradicts this clause, and line 76's "one row of such a report's crossing table that the report
    recorded as high or moderate".
  - **Today.** 61 rows carry that wording, every one in a table outside the crossing domain (4 of them "h
    (deactivation)"), and 0 crossing-table rows. So the sentence holds on today's rows and is unguarded, and a 0161 rerun
    that adds such a row to a crossing table turns it false with every check green.
  - **Why it was missed.** The clause is round 6's prescribed wording ("a crossing table's own row whose remedy is to
    deactivate the road stays"), written from the 13 layer rows whose `recommendation` mentions deactivation. It was not
    checked against `rank_priority()`'s arms.
  - **Remedy.** Cut the clause, which leaves the set defined by the table's label as the rest of the sentence does.
    Or keep it, add `crossing_ranked_by_work = sum(d$crossing_table & grepl("\\(deactivation\\)", d$priority,
    ignore.case = TRUE))` to the bundle, and add `st$crossing_ranked_by_work == 0` to line 53's `stopifnot()`.
  - **Rule:** writing.md "State each claim by the code's definition" ; writing.md "Check that each guard covers the set
    its sentence names" ; code-check.md "A guard's scope, escape hatches, and remedies"

**Mechanisms.** Finding 1 is still round 5's (A) mechanism, a count about rows absent from the layer, here through the
rows the table gained. It reaches the places that read a table count less a layer count, or a method sentence that
implies such a count:
- 41, the N of line 252;
- 46, line 274 and caption line 206;
- 48, `candidates_not_placed`, line 213, when added rows are candidates;
- 47, the identities at test lines 42 and 48 and script line 278;
- 57, lines 181 and 190;
- 55, the place itself.

Finding 2 is round 3's mechanism, a hand-written stand-in for a set the code defines: "whatever work it recommends"
stands in for `rank_priority()`'s arms. It reaches 52(d) and line 76 (place 56). Every other place holds, measured.
