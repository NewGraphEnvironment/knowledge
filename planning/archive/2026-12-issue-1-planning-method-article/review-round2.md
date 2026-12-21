# Code-check round 2, branch review of #1 (2026-12-20)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading (11 read in full): "A `data-raw/` script must load the source tree, not the installed
  package"; "Tests that silently do not run"; "A `skip_if_not()` skips only its own `test_that()` block"; "Under
  `R CMD check`, tests run from a temp dir against the INSTALLED package"; "`system2(stdout = TRUE)` warns on a
  non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "CSV whitespace: `trim_ws` and
  `strip.white` do not do what the name suggests"; "`identical()` on two reader results tests the reader, not the
  file"; "Regenerated binaries churn git even when nothing changed"; "Moving prose into a code chunk hides it from
  tools that scan the document"; "`nzchar(NA)` is TRUE — non-empty checks silently pass NA"; "Numeric routines that
  err at their edge, and `round()`". The other headings (about 150) were read at index level only.
- code-check-shell.md, by heading (1 read in full): "Git plumbing calls whose default answers a different question".
  The other headings (about 100) at index level only.
- code-check-spatial.md: no heading read in full (the diff's spatial code is one `st_transform()` to UTM 10,
  `st_coordinates()` and `st_read()` of two GeoPackage layers; the index lines of the rest were read). About 130 not
  read in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped), and the index
  of the rest.

Method: in a detached worktree at 06968901 the bundle script was rerun (it reproduces the committed bundle, `meta`
included bar the write date and commit; no warning), `test-vignette-planning.R` run under `load_all()` (0 failed,
0 errors, no skips), and the script's own definitions re-evaluated with probes over the tracked CSV and GeoPackage.
The worktree was removed. Every count below was measured there; no coordinate, crossing id or stream name is quoted.

## What each token covers

| guard | computed from | the guarded code reads | not covered |
|---|---|---|---|
| `test-vignette-planning.R`'s md5 test (`meta$md5`) | md5 of `data/priority_farmed_all.csv`, `data/rag_priorities.gpkg`, `scripts/0161-priority-farm-reconcile.R`, `scripts/0162-priority-spatialize.R`, `data-raw/vignette_planning.R` | bundle script: the two tables; 0162's `parse_utm()`, `rank_priority()`, `is_crossing_domain()`, `%||%` (evaluated from its text); 0161's `recon_row()` skip pattern (from its parse tree); its own regexes and constants; **a typed copy of 0162's `num()`** (l. 57); installed dplyr, stringr (ICU regex), sf/PROJ (the 4326 to 32610 transform), R's PCRE. Article: the installed bundle and its own literals (group names, 787, 15, page locators) | 0162's `num()` (an edit to it reddens the test, but a rerun keeps the copy, so the regenerated bundle does not take it: finding 3); package versions (immaterial: no compared row lies between 0.1 and 20 km, and the article stops if one does) |
| "commit these first" refusal (`git status --porcelain --` the same five paths) | the same five files | as above | the same `num()` copy, through `f_self`; nothing else read is outside it |
| the article's `stopifnot()` guards | the bundle | the bundle | each guard holds only what the bundle's definitions count; finding 1 is a definition that undercounts, so the guards pass on the wrong number |

## Findings

- **[severity: bug]** data-raw/vignette_planning.R:105-106; vignettes/planning-method.Rmd:248-251 (rendered "Of those
  955, 40 state zone 9 in a form we do not read: 22 of them sit on the layer of every placed row far east of their
  site, and the other 18 fall well outside the nine groups"); NEWS.md:3 ("40 positions that state zone 9 ... 22 of
  which sit on the map far from their site") — this hits change (1) again. The `9U` alternative,
  `\b(9|11)\s*u\b`, has no `0?`, and there is no word boundary between `0` and `9`, so it misses `09U`. One Francois
  Lake report (a sediment-hazard stream crossing inventory, tried, never matched, no priority) prints `09U <easting>
  <northing>` on 115 rows. All 115 are read, none print a zone `zone_printed` takes, and all are read as zone 10.
  Read as zone 9 they lie in the Francois Lake area. Read as zone 10 they lie about 6 degrees of longitude east.
  72 of them are on `rag_sites_all` and 43 were clipped. With `\b0?(9|11)\s*u\b` the counts are 155 (not 40),
  94 placed far east (not 22) and 61 outside (not 18). None is matched and none is a priority row, so "None of them
  is a priority row" still holds. No other spelling turned up: a wider net (`(utm|zone|z|^|[^0-9.])\s*[:=]?\s*0?(9|11)`
  followed by a letter, the end, or a non-digit) over the read rows with no printed zone found only these 115 and one
  "zone 10 inferred ... Reach 9 Unit 1" row, which the widened pattern does not match. The DESIGN NOTE (l. 25)
  lists "9U" and so describes the intended set, not the one the regex takes.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** vignettes/planning-method.Rmd:171-174 — "Of the 1,134 that did not, 841 come from tables
  that do not list crossings, such as road deactivation prescriptions, habitat assessments and sediment hazard
  inventories". The code splits these rows by `is_crossing_domain()`, which asks whether a table is a fish passage
  crossing table, not whether it lists crossings. Of the 841, 116 rows come from a table whose own label is a
  sediment-hazard *stream crossing* inventory ("Stream Crossing Quality Index", 119 crossings surveyed), dropped by
  the `hazard` exclusion. Another 8 come from `culvert-inspection-forms`, which match none of the inclusion words
  (the same table's other 2 rows matched a PSCIS crossing). So the sentence's own example, "sediment hazard
  inventories", is a table of crossings. Line 79-80 says the same thing the right way ("a crossing that sheds
  sediment ... not fish passage priorities"). Say what the code tests, e.g. "tables that are not fish passage crossing
  tables, such as ...". This is not one of the earlier changes.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** data-raw/vignette_planning.R:57 with the DESIGN NOTE at l. 9-12 — `code_env$num` is a typed
  copy of 0162's `num()`, which `parse_utm()` calls for every easting, northing and zone. The note says the
  functions are "taken from scripts/0162-priority-spatialize.R's text ... so a count here is what that code does,
  not a copy of it". An edit to 0162's `num()` reddens the md5 test, and the rerun it calls for then rebuilds the
  bundle with the old copy. That leaves the test green on positions 0162 reads another way. 0162 defines `num`
  once at its top level (l. 34; the `num` inside `snap_name()` is local), so adding `"num"` to `want` takes it from
  the text like the other four. The same shape as round 1's typed 0161 skip (change (2)), one function over.
  - **Rule:** code-check.md "One fact derived twice"

Checked and supported, for the record: the bundle reproduces from the tracked files. Every other zone-9 row (40)
is unmatched, so the placed/outside split is not contaminated by a crossing placement. The other-zone join by report
and printed position is exact: no whitespace in `coords`, no key shared with a non-other-zone row, and every hit
is `report-utm`. The 191 crossing-placed priority rows are 111 crossings with one row from one report and 40 with
two rows from two reports, so "each named in two reports" holds exactly, not only as a sum. Of the 27 far matches,
at least a quarter have a surveyed crossing within about 6 m of their printed position, which bears out "led to
another crossing of the same number" (far matches stay counted, not excused, as accepted). Section 4.2.2's
"three-digit number assigned to all sites within a project" is checked against the RISC text. The test file passes.

index, diff and changed files read from file
