# Code-check round 8 (#1)

## Checklist read

- **code-check-python.md:** in full. The diff adds no Python.
- **code-check.md:** I read the prose of all fourteen H3s under `## Mechanisms`, skipping the table rows and the evidence
  blocks. For "Restore the bug and prove the guard fires" through "Serialization loses meaning silently" I read the
  opening paragraphs and remedies; I did not read the rest of "Serialization loses meaning silently" or "One fact
  derived twice" past their first paragraph. I did not read the 25 headings under "Rules that stand alone", "Security"
  and "Spreadsheets and PDFs".
- **code-check-r.md:** I read 16 headings: "`nzchar(NA)` is TRUE…", "`vapply(..., USE.NAMES = FALSE)`…",
  "`system2(stdout = TRUE)` warns…", "Under `R CMD check`, tests run from a temp dir…", "A `skip_if_not()` skips only
  its own `test_that()` block", "CSV whitespace…", "`identical()` on two reader results…", "A `data-raw/` script must
  load the source tree…", "`kable()` with no `format`…", "`match()` treats NA…", "`sort()` and `order()` collate…",
  "`paste()` with a zero-length argument…", "`ifelse()` with an all-NA test…", "`expect_gt()` and friends…", "Rscript
  reads a script as it runs…", "A duplicate knitr chunk label…", "knitr and pandoc rewrite a caption…" (several only
  to their first paragraphs, as the prepared extract held them). I did not read the other headings.
- **code-check-spatial.md, code-check-shell.md:** no heading read in full this round; the diff's spatial and git calls
  (`sf::st_read`, `st_transform`, `git log -1 -- <path>`, `git merge-base --is-ancestor`) were checked by running them.
- **writing.md:** "Check that each guard covers the set its sentence names" and "State each claim by the code's
  definition", in full.
- index, diff and changed files read from file. I read `diff_round7_fixes` and `review-round7.md` first.

## Method

All work ran in detached scratch worktrees at d86fcaa8 (`base`, `m1`–`m4`, `m4c`), since removed; the main checkout was
not written to.

- **Baseline.** I reran `data-raw/vignette_planning.R` in `base`. The bundle is `identical()` to the committed one bar
  `meta$written` and `meta$commit`. The article's chunks pass (`knitr::purl()`, with `vd()` pointed at the source
  tree's `inst/`), and `test-vignette-planning.R` passes after `load_all()` with `NOT_CRAN=true`: 30 passed, 0 failed,
  0 errors, 0 skipped.
- **Inputs since round 7.** `git diff --stat 4fb9312c HEAD` touches only the bundle script, the bundle, the article
  and planning files. The CSV (last commit b9333c59), the GeoPackage (86481e85), 0161 and 0162 are round 7's bytes, so
  round 7's measured places stand where no fix touched them. The commit-order stop passes at HEAD (the CSV's last
  commit is an ancestor of the GeoPackage's).
- **Probes** sourced a copy of the bundle script with its writes removed, from each worktree's root, and computed the
  extra counts below. Nothing names a crossing, stream or position.
- **Mutations** (each committed inside its scratch worktree; then the bundle, the chunks):
  - **m1:** the CSV's last line appended again, committed. Stops: "data/priority_farmed_all.csv was committed after
    data/rag_priorities.gpkg". Round 7's fix 1 fires.
  - **m2:** one `report-utm` priority point deleted from both layers by `ogrinfo -sql DELETE` (the two layers' rows
    joined on report, coords, priority and table label: exactly one match), committed. Passes every stop and every
    `stopifnot()`; prints 4,657 unplaced, 255 priority rows, "12 have no point", "the other 133 are not on the map".
  - **m3:** the CSV's last line appended and committed, then the GeoPackage's header rewritten (`pragma user_version`,
    as an application that opens it does) and committed. Passes; prints 4,657 unplaced. The commit-order stop's proxy
    limit, which round 7 named. Control: a no-op `UPDATE` left the GeoPackage's md5 unchanged, so nothing was
    committed.
  - **m4:** one crossing-table row that is off the layer and reads "low" reworded to "no follow-up required" (a
    byte-preserving line edit; the control `m4c`, the same rewrite with nothing changed, left the CSV's bytes as they
    were), committed; then the GeoPackage's header rewritten and committed, standing in for a 0162 rerun, which would
    write the same layer since the row has no position, crossing or stream and stays unplaced. Passes every stop and
    every `stopifnot()`; `crossing_rank_by_note` 0; the article prints "Of the 268 rows recorded as high or moderate
    in a crossing table, 256 are placed and 12 have no point" (finding 2).

## Enumeration: mechanism 1 (every member, file:line, verdict)

Ways each can go stale: (T) the table changed and committed after the layer; (L0) the layer rewritten by a 0162 rerun;
(Lh) the layer changed or recommitted without 0162 (m2, m3); (C2) 0162 changed (accepted); (C1) 0161 changed.
Held by: SM = the layer-in-table sub-multiset stop (script 171-180); CO = the commit-order stop (script 59-65); MD5 =
the test's md5 check, which forces a bundle rerun on any byte change to the five files; PS = `placed pscis == matched`
(script 164).

| # | Member | Verdict |
|---|---|---|
| 1 | script:271 `unplaced = nrow(d) - nrow(sites)` | T: CO (m1 fires). L0: MD5, rerun reflects it. Lh: **not held** (m2 4,657; m3 4,657). C1: MD5 then T |
| 2 | script:278 `candidates_not_placed` | T: CO. L0: MD5. Lh: **not held** (m2 12). C1: as 1 |
| 3 | script:265 `read_other_zone_placed` and Rmd:254-256 "the other 61 are not on the map" | T: CO; a layer point keyed to a zone-9 row the table lacks: SM. Lh: not held for a hand-deleted zone-9 point |
| 4 | Rmd:249-251 "the other 132 are not on the map" (`read_unmatched` less layer `report-utm`) | T: CO. Lh: **not held** (m2 133) |
| 5 | Rmd:205 caption "N rows have no point" and Rmd:273 bullet | as 1 |
| 6 | Rmd:211-212 "Of the 267 …, 256 are placed and 11 have no point" | as 2 |
| 7 | Rmd:180, 189 "Each row is placed by the first of these that applies … A row with none of these has no point. A point more than about a kilometre outside the nine groups is dropped" | T: CO. Lh: false for m2's row (its printed position is one the layer held). Database fact (round 7 place 22/57) not re-measured: inputs unchanged |
| 8 | Rmd:190-191 "This never happens to a point on a matched crossing" | PS (holds under T, L0, Lh for a `pscis` point) |
| 9 | Rmd:233-234 "they are placed on their crossing" | PS |
| 10 | Rmd:249 "A row whose position we do not read is placed by its crossing or its stream, or not at all" | stops at script 183 and 189 (no `report-utm` point without a read position, no stream point with one) |
| 11 | Rmd:241-242 "The other N cannot be checked this way" (`standouts_not_compared`, table less table) | the identity at Rmd:224 against the layer's `pscis` priority rows; PS |
| 12 | Rmd:121-122 `w$standouts == w$rows` (worked case all on the layer) | guarded both ways |
| 13 | script:290, test:42, test:48 identities | identities of how 1 and 2 are defined; their meaning rests on SM + CO |
| 14 | **Rmd:61-62, "placed each row on the crossing it matches …, or, where it matches none, at the position the report printed, or else on the stream it named"** | **does not hold today**: 4,656 of 6,257 rows, and 11 of the 267 crossing-table high or moderate rows, have no point (finding 1) |
| 15 | **Rmd:275, "Francois Lake has N rows and no priority row"** | holds today (FRAN: 0 candidates in the table, 0 on the layer); its guard `g["FRAN","standouts"] == 0` (Rmd:264, script 240) counts the layer, while the sentence speaks of the group's rows. Three groups have candidates off the layer today (BOWR 17 against 14, LCHL 3 against 2, NECR 13 against 6), so the shape that turns it false with the guard green is live (finding 3) |
| 16 | Rmd:59 "in eight of the nine watershed groups" | of the map; guard `length(with_priority) == 8` counts the layer, as the sentence does. Holds |

Lh (m2, m3) is not raised: it needs a committed GeoPackage that 0162 did not write, and without the database no check
can tell a hand-deleted point inside the groups from one 0162 clipped. It reaches the same places as the accepted
"layer stale against an edited 0162". Recorded so the caller can accept it by name.

## Enumeration: mechanism 2 (every member, line, verdict)

Every sentence of `vignettes/planning-method.Rmd` naming a set of rows, tables, points or reports, with the code that
defines it:

| Line | Sentence (set) | Defined by | Verdict |
|---|---|---|---|
| 58-59 | rows "recorded as high or moderate priority for work at a road crossing" | `rank_priority() <= 2 & is_crossing_domain()` | holds today: crossing-table rows ranked 1-2 read only "high" (176), "high-known-fish" (12), "moderate" (79). Guard covers one arm only (finding 2) |
| 59-60 | "the nine watershed groups we read" | distinct `watershed_group_code` (guard); "read" is `code` | holds: distinct `code` is the same nine |
| 61-62 | "placed each row …" | 0162's routes | finding 1 |
| 63 | "the two agree for most rows" | `near` of `compared` | holds (445 of 472); unguarded (finding 4) |
| 76 | "one row of such a report's crossing table that the report recorded as high or moderate" | as 58 | finding 2 |
| 77 | 183 high, 73 moderate | `priority_rank` 1, 2 | holds |
| 79-80 | "Some reports also rate rows of their other tables high or moderate" | `rank <= 2 & !crossing_table` (295) | holds: 252 of the 295 lead with "high"/"moderate"/"medium"; guard `> 0` is the code's set, existential |
| 84 | `rag_sites_all` "every placed row" | 0162's `g` | holds |
| 85 | "the fields read from its row" | `keep_cols` | holds: the CSV's columns not on the layer are `pscis_lon`, `pscis_lat` (the geometry) |
| 97-100 | 163 reports, readings, re-read | `report_id`, `distinct(report_id, code)` | holds |
| 111 | "Most rows come … [from] habitat inventories" | 0161's skip | holds, guarded |
| 115-116 | habitat inventories never tried; other assessments tried | 0161's skip | holds (round 7 place 38) |
| 128-133 | worked case's 15 rows, groups | `candidate & report` | holds, guarded |
| 135 | a row's group: matched crossing's, else read-under | 0161 line 129 `coalesce(wsg, code)` | holds: 0 unmatched rows with group ≠ `code`; unguarded, held by 0161's code |
| 144 | "A report usually prints only the assessors' reference" | `pscis_crossing_id` | holds: 18 of 19 reports with crossing tables print none; 140 of 1,735 tried rows print one; unguarded |
| 162-176 | Table 1 and "tables whose label we do [count as a fish passage crossing table]" | `is_crossing_domain()` | holds by the code's definition, which the prose states. Note: 7 unmatched rows in 2 reports carry labels that say "no crossing" ("no-crossing-…", "NO crossing-…") and count as crossing tables by 0162's substring match; none is ranked 1-2 |
| 174-175 | "such as road deactivation prescriptions, habitat assessments and sediment hazard inventories" | `!is_crossing_domain()` | holds (round 7 place 37) |
| 182-187 | the three routes | 0162 | holds |
| 211 | "rows recorded as high or moderate in a crossing table" | `candidate` | finding 2 |
| 212-214 | 191 on 151 crossings, 40 in two reports | identity guard | holds: guard forces one row per report and at most two reports per crossing |
| 214-215 | 256 on 196 points | `xy_key` | holds |
| 216-217 | top group | `which.max(g$standouts)` | holds |
| 232-242 | compared, near, far, priority rows far | guarded | holds |
| 244-248 | printed / read / not read; degrees | `utm_shaped`, `read`, `degrees` | holds: of 1,251 not read, 0 are decimal-degree pairs; the 47 are degrees-minutes(-seconds), one OCR-garbled |
| 252-256 | zone printed / assumed / 10 / 9; placed / not | the zone construction | holds (stop passes) |
| 258-259 | same-named streams | 0162's `match()` | holds |
| 268-276 | the misses | | holds bar 275 (finding 3) and 273 (member 1 of mechanism 1) |

## Round 7's places re-walked

Inputs unchanged since round 7 and the bundle reproduces, so places 1-16, 18-40, 42-45, 49, 50, 53, 59 and 60 hold as
round 7 measured them. The places the fixes touched:

| # | Now |
|---|---|
| 17, 52 | clause (d) cut; the sentence now ends "so we leave those off the priority layer". (a)-(c) hold |
| 41, 46, 47, 48, 55, 57 | round 7's finding 1: the commit-order stop fires on an appended row (m1). It does not hold once the layer is recommitted without 0162 (m3), which round 7 named as the proxy's limit |
| 51 | the sub-multiset stop: unchanged, holds |
| 54 | the test message: unchanged, holds |
| 56 | now guarded for a parenthetical note; other arms of `rank_priority()` that override or stand in for the level word pass (finding 2) |
| 58 | not raised (accepted) |

## Findings

- **[severity: bug]** vignettes/planning-method.Rmd:61-62 — "We read each report's tables and placed each row on the
  crossing it matches …, or, where it matches none, at the position the report printed, or else on the stream it
  named." Measured: 4,656 of the 6,257 rows have no point, and so do 11 of the 267 crossing-table rows recorded high or
  moderate, so the sentence is false under either reading of "each row". The article says so later (caption 205, line
  189, bullet 273), so the opening contradicts the body. A member of mechanism 1 (a sentence about what happened to
  rows not on the layer) that no earlier round listed. Remedy: say a row is placed by the first of these it has and
  that most have none (`x$unplaced > r$rows / 2` is already guarded at line 194), or cut the clause to the routes.
  - **Rule:** writing.md "Check that each guard covers the set its sentence names" ; writing.md "State each claim by the
    code's definition"

- **[severity: fragile]** data-raw/vignette_planning.R:276-277 and vignettes/planning-method.Rmd:53 (guarding lines
  58, 76, 211) — hits round 7's fix 3. `crossing_rank_by_note` counts only crossing-table rows whose rank changes when a
  parenthetical is stripped. It is keyed to the flag that found the defect, not to the outcome the sentence states (a
  crossing-table row is a priority exactly when the report recorded it high or moderate). `rank_priority()`'s other
  arms break that with the guard at 0:
  - "follow-up" anywhere → 2, shown as moderate ("no follow-up required" → 2);
  - "priority 1", "follow-up-priority-1", or "high" anywhere → 1 ("priority for step 3 at a high/overview level." is a
    row in the table today, ranked 1);
  - "removed", "no fix", "not assessed" or "no impact" anywhere → 4, before the high arm ("high - culvert removed" → 4,
    off the map).

  45 rows across all tables are ranked 1 or 2 by wording that does not lead with high, moderate or medium, or that leads
  with one level and is ranked the other ("follow-up-required" 17, "follow-up-priority-1" 13, "follow-up-priority-2" 6,
  "priority 1" 5, "moderate-high" 2, two others), every one outside the crossing tables; a 0161 rerun that puts one
  in a crossing table turns the sentences false with every check green. Measured by m4: one off-layer crossing-table row
  reworded "no follow-up required", every stop and `stopifnot()` passes, `crossing_rank_by_note` is 0, and line 211
  prints "Of the 268 rows recorded as high or moderate in a crossing table". Remedy, measured: an outcome guard, e.g.
  `lead <- ifelse(grepl("^high\\b", x), 1L, ifelse(grepl("^(moderate|medium)\\b", x), 2L, NA))` over
  `x <- tolower(trimws(d$priority))`, counting `d$crossing_table & (d$rank %in% 1:2 | !is.na(lead)) &
  !identical_rank(d$rank, lead)`. It is 0 at HEAD and 1 on m4, and it covers the parenthetical case too ("high
  (deactivation)": lead 1, rank 3).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (key the guard to the outcome, never to the
    flag) ; writing.md "State each claim by the code's definition"

- **[severity: fragile]** vignettes/planning-method.Rmd:275 with its guard at 264 — "Francois Lake has N rows and no
  priority row". N is the table's rows (`g$rows`), but the guard `g["FRAN", "standouts"] == 0` counts the layer
  (`groups$standouts`, script 240). A Francois Lake crossing-table row recorded high or moderate that is off the map
  would make the sentence false with the guard green, and three groups have such rows today (BOWR, LCHL, NECR).
  Today FRAN has 0 in both. Remedy: add a `candidates` column to `groups` (`sum(d$candidate & d$watershed_group_code ==
  g)`) and guard it `== 0`, or say "no row on the priority map".
  - **Rule:** writing.md "Check that each guard covers the set its sentence names"

- **[severity: fragile]** vignettes/planning-method.Rmd:63 — "the two agree for most rows" has no guard. Today it is
  445 of 472. The check chunk (line 222) holds "none in between" (`near_100m == near`, `far_20km == far`), not
  "most". Remedy: `k$near > k$compared / 2` in the check chunk.
  - **Rule:** writing.md "Check that each guard covers the set its sentence names" (a quantifier needs a producer and a
    guard)

Not raised: m2 and m3 (a GeoPackage committed without a 0162 run: the commit-order stop's proxy limit and a hand edit),
listed under mechanism 1 for the caller to accept by name.

index, diff and changed files read from file.
