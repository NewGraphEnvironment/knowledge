# Code-check round 5 (#1)

## Checklist read

- code-check-python.md: in full. The diff adds no Python.
- code-check.md: I read the prose of all fourteen H3s under `## Mechanisms` and skipped the table rows. I read these closely: "A guard's scope, escape hatches, and remedies", "A proxy is not the property", "A guard that fails toward pass", "Verification that reads its own output", "Restore the bug and prove the guard fires" and "One fact derived twice". I did not read the headings under "Rules that stand alone".
- code-check-r.md: I read 8 of its headings:
  - "`system2(stdout = TRUE)` warns on a non-zero exit…"
  - "`identical()` on two reader results tests the reader, not the file"
  - "A `data-raw/` script must load the source tree…"
  - "`vapply(..., USE.NAMES = FALSE)`…"
  - "CSV whitespace…"
  - "A `skip_if_not()` skips only its own `test_that()` block"
  - "Under `R CMD check`, tests run from a temp dir…"
  - "`kable()` with no `format`…"

  I did not read the others.
- code-check-spatial.md: I read 4 headings: "A coordinate stored as an attribute can disagree with the geometry it describes", "A GeoPackage is a SQLite database, and that leaks in three ways", "The same leak reaches R and OGR SQL, and a GeoPackage's bytes are not its content" and "A name is not a key: `GNIS_NAME` matches features all over BC". I did not read the others.
- code-check-shell.md: I read 1 heading, "Git plumbing calls whose default answers a different question", for the refusal's `git status --porcelain -- <paths>`. That refusal is fine: all five paths are tracked. I did not read the others.
- index, diff and changed files read from file.

## Method

I made a detached scratch worktree at eb9203cc and reran `data-raw/vignette_planning.R` there. Its bundle was `identical()` to the committed one, apart from `meta$written` and `meta$commit`. I probed the tables, and then ran one mutation:

1. I committed the mutation in the scratch copy and reran only the bundle.
2. I ran the article's chunks with `knitr::purl()`, pointed at the rebuilt bundle.
3. I ran `test-vignette-planning.R` with `load_package = "source"`.

I read the cited pages: MoE 2011 at PDF page 16 and printed page 16, FPTWG 2014 pages 13–14, and Hooft pages 1 and 7. The worktree has been removed.

## The tokens and checks, tabulated

| What the guarded code reads, or what the article rests on | md5 test (5 files) | "commit these first" refusal | round 4's layer checks (vignette_planning.R:161-181) |
|---|---|---|---|
| `data/priority_farmed_all.csv` | covered | covered | — |
| `data/rag_priorities.gpkg`, both layers | covered (a bytes-only change is now sent to `git checkout`) | covered | — |
| 0162 `parse_utm()`, for rows **in** the layer | text covered | covered | **covered**: report-utm rows must be read, unmatched and at the parsed position (tol 1e-7°), and no stream-snap row may hold a readable position |
| 0162 `parse_utm()`, for read, unmatched rows **absent** from the layer (the ones the article calls dropped) | text covered | covered | **not covered** (finding A, by mutation) |
| 0162 `rank_priority()` | text covered | covered | covered: `identical()` ranks on every placed row |
| 0162 `is_crossing_domain()` (membership of `rag_priorities`) | text covered | covered | **partly covered**: report-utm rows are compared by coords, the other routes by count only. A change that swaps rows but keeps the count passes. Today the full row keys are identical, so this is noted here and not raised as a finding. The header (lines 13-15) claims the layer's membership is checked, which is more than the check does |
| 0162 clip buffer (`0.012`°), the basis of "more than about a kilometre" | text covered | covered | **not covered**: no bundle element carries it (finding C) |
| 0162 CRS (`32600 + z`, WGS 84), the basis of "on the WGS 84 datum" | text covered | covered | **not covered**: check 3 types the same 32600, and a NAD83 layer passes it (finding C) |
| 0162 placement order (crossing, then printed position, then stream) | text covered | covered | partly: `pscis` sites must equal the matched rows |
| 0161 `recon_row()`'s skip pattern | text covered (read from the parse tree) | covered | — (a skipped row must not be matched, line 92) |
| the 0161 and 0162 code that wrote the tables | not covered: the pinned 0161 (last changed 2026-12-15, with a behavioural change) postdates the table (2026-07-28) | not covered | covered for placed rows only (finding A) |
| 0161's `FARM_JSON`, `data/<wsg>/crossings.csv` | not covered (untracked / out of scope) | not covered | — |
| `scripts/wf_farm_priority.js` ("told to copy… told to label") and `scripts/README.md` ("four ways") | not covered. These are prose sources, and no bundle element reads them | not covered | — |
| FWA polygons and `fwa_named_streams` in 0162's database | not covered (out of scope) | not covered | not covered |

## Enumeration

Round 4's 31 places, re-walked against the current tree:

| # | Place | Now |
|---|---|---|
| 1 | `d$tried` from 0161's parse tree | holds |
| 2 | `crossing_table`, `rank`, `candidate` from 0162's text | holds (the bundle reproduces) |
| 3 | md5 of 0161/0162 as a token for the code that wrote the data | **does not hold** for rows the layer does not hold. Round 4's layer checks cover placed rows only (finding A) |
| 4 | gpkg md5 against a 0162 run that clipped and snapped; over-coverage | holds. The message now names `git checkout` for a bytes-only change |
| 5 | `zone_printed` from `parse_utm()` by `swap` | holds |
| 6 | the `stated` zone construction | holds. It fails closed: my first mutation, an `E`/`N`-suffixed pair, stopped with "20 read fields state no zone" |
| 7 | Table 1's label rows; 841 / 293 | holds |
| 8 | "Not tried: habitat inventory" 4,522; Francois Lake 2,366 | holds |
| 9 | "163 of them gave rows" | holds |
| 10 | 40 crossings each named in two reports | holds: 40 crossings with exactly 2 rows from 2 distinct reports, and 111 with 1 |
| 11 | Table 2 caption "sums to more than the 196 points" | holds today (198). The guard is `>=` (finding B) |
| 12 | same-named stream caveat | holds |
| 13 | all 15 of the worked report not compared, "which prints no position for them" | holds: all 15 rows' `coords` are empty. The guard counts only "not compared" (finding B) |
| 14 | 155 zone 9, 94 placed far east | holds |
| 15 | the 1,251 unread | holds |
| 16 | 47 in degrees and minutes | holds |
| 17 | high and moderate rows left off the layer | holds. Line 79's three examples are present among the 295 high or moderate rows outside the crossing domain: 31 mention deactivation, 82 of the 103 habitat-assessment rows mention riparian, and 17 mention sediment and a crossing. No `hazard` row carries a priority (all 131 are blank) |
| 18 | data-raw/README.md's paragraph | holds. It does not mention the layer checks, but nothing it says is false |
| 19 | cited pages | hold. MoE p. 16: printed p. 16 holds Tables 2–3 (scores, and 20+ barrier, 15–19 potential, under 15 passable), and PDF p. 16 holds §3.2.4. FPTWG pp. 13–14: assessors' recommended priority sites, and "high, moderate, low or nil". Hooft p. 1: 787 inspections; "15 priority sites (5 in each watershed) … replacement or removal". Hooft p. 7: Table 4 by "My Crossing Reference" |
| 20 | "read under two to four groups, once for each"; "We read the report under the Bowron group" | holds (round 4's fix; `read_under` is guarded) |
| 21 | "the rest are dropped, lying more than about a kilometre outside the nine groups" (line 250) | holds by the code's clip (0.012°, 0.78–1.33 km at 54°N), for a layer written by today's `parse_utm()`. **Unguarded against a layer written by other code** (finding A), and the distance is typed by hand (finding C) |
| 22 | "every surveyed crossing we match against lies inside the groups" | holds (round 4's measure) |
| 23 | tributary-only rows placed on the stream they join | holds |
| 24 | "high or moderate … at a road crossing"; "crossing table" | holds |
| 25 | "only its wording made common" | holds |
| 26 | "The provincial number … names one crossing" | holds |
| 27 | the matching ladder against `choose()`/`norm_key()` | holds. The ladder did not change between the table's 0161 and today's |
| 28 | "told to label habitat inventories", "told to copy and not to infer" | holds (round 4) |
| 29 | "four ways" | holds (round 4) |
| 30 | `moved`, `groups`, `worked`, `multi`, `xy_key`, `read_other_zone_placed` | hold |
| 31 | privacy test | holds |

Places the list missed:

| # | Place | Now |
|---|---|---|
| 32 | "None of them is a priority row" (line 255): of all 155 zone 9 rows | holds today: 0 of the 155 are high or moderate in a crossing table. **The guard covers only the 94 placed** (finding B) |
| 33 | "the other 61 are dropped the same way" (line 254-255) | holds today: 0 of the 155 are matched, and it is subject to finding A. **No guard** says none of the 155 is matched (finding B) |
| 34 | "We read every position on the WGS 84 datum" (line 250) | holds as code. It is typed by hand (finding C) |
| 35 | "more than about a kilometre" (lines 189, 250) | holds as code (0.012°). It is typed by hand (finding C) |
| 36 | "Each reading's rows carry one label … the language model's own words" (line 172-173) | holds. 0 readings carry two labels, by construction in 0161 (one `table_source` per extract) |
| 37 | "such as road deactivation prescriptions, habitat assessments and sediment hazard inventories" (line 175) | holds. No label says "deactivation", but 377 of the 467 `restoration` rows mention a road and 149 deactivation. There are 229 habitat-assessment rows and 131 hazard rows |
| 38 | "Rows from other habitat and riparian assessments are tried" (line 115-116) | holds. All 242 habitat-assessment rows are tried, and 124 mention riparian. No label names riparian |
| 39 | the round-4 test message: "without it, keep 0161 as the table was written" | **does not hold** (finding D) |
| 40 | the script header's claim (lines 13-15) that the layer is held to `is_crossing_domain()` | holds in part: membership is checked by count off the report-utm route (table above) |

## Findings

- **[severity: fragile]** data-raw/vignette_planning.R:157-181; vignettes/planning-method.Rmd:249-250, 254-255. Round 4's layer checks see only the rows the layer holds. A read, unmatched row that is absent from the layer passes all of them, whether or not the code that wrote the layer read its position. The article calls every such row dropped by the clip, "lying more than about a kilometre outside the nine groups".
  - **Mutation.** In a scratch copy I added a second bare-pair pattern to 0162's `parse_utm()`. It accepts an `E`/`N`-suffixed easting and northing followed by a stated zone. I committed it and reran only the bundle, as a reader who skips the message would.
    - What moved: `read` went from 1,119 to 1,228 and `read_unmatched` from 632 to 741. The layer still has 500 `report-utm` points, so "the rest" grows from 132 to 241. 109 of those rows were never read by the code that wrote the layer, so none of them was tested against the clip.
    - What passed: every `stop()` in the script, the zone construction, every `stopifnot` in the article's chunks, and `test-vignette-planning.R` (30 passed, 0 failed, 0 errors).
    - Why it passed: the 109 rows were unplaced in the stale layer. They are neither stream-snapped (check 2) nor report-utm (checks 1 and 3).
  - **Remedy.** Hold the drop by key, as the placed rows are held. One way: 0162 writes the rows its clip drops (report and printed position only) as a third layer. The bundle then requires every read, unmatched row to be either a `report-utm` site or a dropped row, so the two sets partition `read & !matched`. The other way: the bundle reads the group polygons where a database is reachable and refuses the dropped count otherwise.
  - Hits earlier changes (17), the layer checks, and (7), the drop wording.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (a guard that reads a coarser grain than its property passes on the grain); code-check.md, "A proxy is not the property".

- **[severity: fragile]** vignettes/planning-method.Rmd:205-207, 226, 240-241, 254-255. Four sentences claim more than the guard beside them checks. Each holds today.
  - **"None of them is a priority row"** (line 255). The sentence is about all 155 zone 9 rows. Line 76 defines a priority as a high or moderate row of a crossing table. The guard `p$read_other_zone_standouts == 0` (line 226) counts only `rag_priorities` points. A high or moderate crossing-table row among the 61 dropped can never reach that layer, so the guard passes it. Today `sum(other_zone & d$candidate)` is 0.
  - **"the other 61 are dropped the same way"** (lines 254-255). The 61 is computed as `read_other_zone - read_other_zone_placed`. A matched zone 9 row would sit on its crossing, would not be dropped, and would still be counted among the 61. Nothing guards `sum(other_zone & d$matched) == 0`, which is 0 today.
  - **"sums to more than the 196 points"** (Table 2 caption, lines 205-207). The guard is `sum(pl$standout_points) >= st$points` (line 195). At equality the caption is false and the guard passes. Today it is 198 against 196.
  - **"which prints no position for them"** (line 241). The guard `w$rows == k$worked_not_compared` counts rows not compared. A row can also go uncompared because it prints a position in a form 0162 does not read. Today all 15 rows' `coords` are empty.
  - **Remedy.** Carry the four quantities in the bundle and guard each at the sentence's own precision: `sum(other_zone & d$candidate)`, `sum(other_zone & d$matched)`, `>` in place of `>=`, and the count of the worked rows with a non-empty `coords`.
  - Hits earlier change (15), the strict guards.
  - **Rule:** writing.md, "Check that each guard covers the set its sentence names"; code-check.md, "A guard's scope, escape hatches, and remedies".

- **[severity: fragile]** vignettes/planning-method.Rmd:189, 250; data-raw/vignette_planning.R:172. Two of 0162's constants reach the article only as hand-typed words. No bundle element reads either from 0162.
  - **The clip.** "more than about a kilometre outside the nine groups" (lines 189 and 250) stands for 0162's `st_buffer(poly, 0.012)` in degrees: 0.78 km east–west and 1.33 km north–south at 54°N. Suppose 0162's buffer changes and the tables are rerun. The md5 test forces a bundle rerun, every guard passes, and the sentence keeps its kilometre.
  - **The datum.** "We read every position on the WGS 84 datum" (line 250) stands for 0162's `crs = 32600 + z`. Check 3 types the same `32600` (line 172), so it is a copy of the code and not a check of it. EPSG:26910 (NAD83) and EPSG:32610 (WGS 84) transform to 4326 within 1.1e-9°, measured. Check 3's tolerance is 1e-7°, so a layer written on NAD83 passes it, and the sentence would be stale.
  - **Remedy.** Read the buffer and the CRS base from 0162's parse tree, as `swap` reads the assumed zone. Then put the buffer's two km in the bundle for the article to print, and either use the CRS base in check 3 or stop unless it is 32600.
  - Hits earlier changes (7) and (17).
  - **Rule:** writing.md, "State each claim by the code's definition"; code-check.md, "Verification that reads its own output" (an oracle sharing a constant with its subject moves with it).

- **[severity: fragile]** tests/testthat/test-vignette-planning.R:24-25. For 0161 the message says: "its FARM_JSON input is not tracked; without it, keep 0161 as the table was written".
  - **Why that cannot be followed.** The repo does not record which 0161 wrote the table, and the bundle does not pin that version. `data/priority_farmed_all.csv` was last written on 2026-07-28. The pinned 0161 (md5 `bc68e74d…`) was last changed on 2026-12-15, by a behavioural change: the refusal of a joined `code`, from #374.
  - **What a reader would do.** One who takes "as the table was written" literally restores 0161 to the CSV's commit. That reverts #374's refusal and the paths 0161 now reads. Restoring the pinned text is what actually greens the test, and that is not the table's version either.
  - **Remedy.** Say what is meant. Either "restore 0161 to the text the bundle pins (`git checkout <bundle commit> -- scripts/0161…`)", or "if the change cannot alter `recon_row()`'s skip or the ladder, rerun only this script".
  - Hits earlier change (3), the message.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (a remedy in the error message is code the caller will run; run it for every input the clause can receive).
