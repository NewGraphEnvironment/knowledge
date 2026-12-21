# Code-check round 3 (#1)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), with "A guard that fails toward pass", "A proxy is not the property", "Verification that reads its own output" and "A guard's scope, escape hatches, and remedies" read closely; the other headings were not read.
- code-check-r.md: "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "A `data-raw/` script must load the source tree, not the installed package". The other headings were not read.
- code-check-spatial.md: "A name is not a key: `GNIS_NAME` matches features all over BC", "A GeoPackage is a SQLite database, and that leaks in three ways" (from the index line). The other headings were not read.
- code-check-shell.md: none read, since the diff adds no shell.
- index, diff and changed files read from file.

## The two tokens, tabulated

| What the code reads | md5 test (`meta$md5`) | "commit these first" refusal |
|---|---|---|
| `data/priority_farmed_all.csv` | covered | covered |
| `data/rag_priorities.gpkg`, both layers | covered (in rollback mode, header 01 01, so a WAL switch moves the md5 too) | covered |
| `scripts/0162`: `num`, `parse_utm`, `rank_priority`, `is_crossing_domain`, `%||%` | covered (today's text) | covered |
| `scripts/0161`: `recon_row()`'s `grepl()` pattern and `ignore.case` | covered (today's text) | covered |
| `data-raw/vignette_planning.R` (`worked_report`, `near_km`, the zone construction) | covered | covered |
| **the 0161 and 0162 code that wrote the two tables** (commit b9333c59, 2026-07-28, under earlier paths; 0161 has changed since, 0162 in comments and connections only) | **not covered**: the token is today's text, which did not write the data | **not covered** |
| **whether 0162's run had a database**, so that the clip and the stream snap ran | **not covered** | **not covered** |
| stringr, sf and PROJ versions | not covered (no file to hash; immaterial at the 0.1 km / 20 km split) | not covered |

The tokens cover every file the bundle reads. What they leave out is how the two data files were made.

## Mechanism

**The shared assumption:** a set or quantity the code defines is named, counted or guarded through a stand-in written by hand: a regex, a copied function, a list of files, a word like "crossing table" or "chose", or "today's script". Each time it is assumed that the stand-in and the code pick out the same members, and nothing compares the two over the population. Rounds 1 and 2 found instances of it: a zone regex short of the code's spellings, typed copies of 0161's skip and 0162's `num()`, an md5 list short of the scripts, "tables that do not list crossings" for `is_crossing_domain()`, and "match every row" while some rows are never tried.

Where it reaches in this diff:

| # | Element | Stand-in | The code's definition | Holds? |
|---|---|---|---|---|
| 1 | `d$tried` | 0161's `grepl()` pattern and `ignore.case`, taken from the parse tree | `recon_row()` on `ts %||% ""` | Holds. NA and "" give the same result, and no `table_source` is blank. |
| 2 | `crossing_table`, `rank`, `candidate` | 0162's functions, taken from its text | 0162 on `read_csv()` input | Holds. `read.csv` and `read_csv` give the same text on every field (0 differing rows, no whitespace trimmed), and no `table_source` is NA. |
| 3 | md5 of 0161 and 0162 | today's text | the code that wrote the data | **Does not hold** (finding 1). It agrees today only because the functions read are unchanged since b9333c59. |
| 4 | the gpkg md5 | the file's bytes | a 0162 run that clipped and snapped | **Does not hold** (finding 1) |
| 5 | `zone_printed` | a hand regex, `UTM\s*[0-9]{1,2}\.` OR the bare pair's third group | `parse_utm()`'s branch that read a zone | Holds by measurement: 0 of 1,119 read rows differ. **Unguarded** (finding 3). |
| 6 | `stated` zone construction | the regex plus the stop on "not exactly one" | the zone each no-zone field states | Holds. Every match is a zone token. Shapes found: a leading 1–2 digit token (with "U" or not), "UTM10", "Zone 9(N)", "utm 10". Matched rows in zone 9: 0. |
| 7 | "Tried, not matched: from a fish passage crossing table" (293) and the "another table" sentence (841) | the word "table" | `is_crossing_domain()` on one free-text label per *reading* (175 labels for 175 readings) | **Does not hold** for 7 + 8 rows (finding 2) |
| 8 | "Not tried: habitat inventory" (4,522), Francois Lake's 2,366 | the skip | the label `habitat-inventory` | Holds. All 4,522 rows carry exactly that label. |
| 9 | "we chose 163 reports" | the word "chose" | `n_distinct(report_id)` of rows, so reports that gave at least one row | **Unverified** (finding 4) |
| 10 | "named in two reports" (40), 191 rows on 151 crossings | the arithmetic stopifnot | `n > 1` distinct reports | Holds. The equality Σ(rows − 1) = #(crossings with more than one report) forces exactly two rows from two reports on each. |
| 11 | Table 2 caption: "sums to more than the 196 points" | `stopifnot(sum(...) >= st$points)` | | Holds (198 > 196). The guard is weaker than the sentence (`>=` against "more than"). |
| 12 | "says which stream the report meant" | a stream name plus its group | `match()` on `fwa_named_streams` by lower(name) and group, with no ORDER BY | **Does not hold for 1 row** (finding 5) |
| 13 | "all 15 ... which prints no position for them" | `worked_not_compared` | not in `ok` | Holds. All 15 have empty `coords`. |
| 14 | "155 zone 9 ... 94 ... far east, the other 61 well outside ... None of them is a priority row" | `report_id` + `coords` key | | Holds. All 155 are unmatched, none is a candidate, 155 distinct keys, no key shared with another row, and the 94 are all `report-utm`. |
| 15 | the 1,251 unread: "a UTM position in a form we do not read, ... packed digits, or, on a few, another number" | | | Holds by shape: about 1,230 UTM in unread forms (E/N suffixes, zone.easting.northing), 13 packed lat/long, and a few others (road km, watershed code). |
| 16 | 47 rows "in degrees and minutes alone" | `°`, `\bdeg`, `\blat` | | Holds. All 47 are degree–minute(–second) positions. |
| 17 | "high or moderate ... road to deactivate, bank to replant, a crossing that sheds sediment" (the 295 off-layer high/moderate rows) | the exclusion words | | Holds loosely: 105 restoration, 103 habitat-assessment, 86 habitat-inventory and 1 other; 63 mention sediment and 128 bank or riparian work. |
| 18 | data-raw/README.md: "refuses to run while it, `0162` or a source is uncommitted" | the typed list | `git status` on five paths, 0161 among them | Does not hold (understates; omits 0161). Docs only. |
| 19 | cited pages: Hooft pp. 1 and 7, MoE p. 16, FPTWG pp. 13–14 | | the PDF text | Hold |

## Findings

- **[severity: fragile]** tests/testthat/test-vignette-planning.R:14-25 and data-raw/vignette_planning.R:9-12, 53-55 — Neither token covers how the data were made. Both treat today's `scripts/0161` and `scripts/0162` as the code that wrote `data/priority_farmed_all.csv` and `data/rag_priorities.gpkg`. Both tables were last written at b9333c59 (2026-07-28), under the old `data/planning/` paths. 0161 has changed since (two commits on 2026-12-15) and 0162 has changed since (connections). The bundle's counts agree with the data today only because `parse_utm`, `rank_priority`, `is_crossing_domain` and `recon_row`'s skip have not moved.
  - What goes wrong: edit 0162's `parse_utm()` without rerunning 0162. The test fails, and its message says "rerun Rscript data-raw/vignette_planning.R". That rerun rebuilds the bundle from the new `parse_utm()` against a gpkg the old one placed, and the test goes green. Two things then break:
    - The one-way stop at line 89 (`a skipped row is matched`) cannot see a widened skip that turns tried, unmatched rows into "not-tried".
    - The gpkg records nothing of whether 0162's run had a database. Run without one, 0162 skips the clip and the stream snap (`(no DB — skipping union clip)`). Every guard still passes: `pl["report-utm","sites"] <= p$read_unmatched` admits equality, and no stopifnot requires a stream-snap row. Yet the article's "A point more than about a kilometre outside the nine groups is dropped" and "the rest fall well outside the nine groups" (`r n0(p$read_unmatched)` minus the report-utm count, then 0) become false.
  - Remedy: change the test's message to name the producers (rerun 0161, then 0162 with a database, then the bundle). Make the bundle's guards strict where the prose asserts a drop or a snap: `pl["report-utm","sites"] < p$read_unmatched`, `p$read_other_zone_placed < p$read_other_zone`, `sum(pl[c("stream-snap","stream-snap-parent"),"sites"]) > 0`. Optionally, record in `meta` the commit that last touched the two tables.
  - Hits earlier change (3), the md5 test over five files, and (4)/(7) indirectly.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (a remedy in the error message is code the caller will run; ask whether the producer left a record that it ran); code-check.md, "A guard that fails toward pass" (provenance).

- **[severity: fragile]** vignettes/planning-method.Rmd:162-163, 171-175 (and the outcome split at data-raw/vignette_planning.R:94-95) — "Tried, not matched: from a fish passage crossing table" (293) and "841 come from tables that are not fish passage crossing tables" describe a set the code defines differently. The code applies `is_crossing_domain()` to one free-text `table_source` per *reading*: 175 labels for 175 readings, written by the model (scripts/wf_farm_priority.js:31, 85). It does not test the row's table.
  - Measured: 7 of the 293 rows come from two readings whose own label says the report has *no* crossing-priority table. They count as crossing tables because the label also contains "barrier" or "crossing".
  - Measured: 8 of the 841 (and 2 matched rows) carry a culvert-inspection-forms label, which the include words miss, so they count under "another table".
  - The priority layer itself is not affected: no standout comes from those readings.
  - Remedy: describe the split by what the code tests ("from a reading the model labelled as crossing, passage or barrier priorities"), or count the label's own negations apart.
  - Hits earlier change (12), the "fish passage crossing table" row.
  - **Rule:** code-check.md, "A proxy is not the property"; writing.md, "State each claim by the code's definition".

- **[severity: fragile]** data-raw/vignette_planning.R:104-105 — `zone_printed` is a hand regex standing for `parse_utm()`'s branch that read a zone. It agrees on all 1,119 read rows today (0 differ). The first alternative, though, `UTM\s*[0-9]{1,2}\.`, is wider than `parse_utm()`'s `GIS UTM`/`Field UTM` prefix with the full `zone.easting.northing` digits.
  - What goes wrong: a field such as "UTM 9. <e> <n>" is read by the bare-pair pattern with zone 10 assumed. The bundle would count it among the 164 that "state that zone in a form we read", and it would escape the exactly-one-zone construction (line 107 covers only `!zone_printed`). So the construction's stop cannot fire on the one spelling class this proxy admits. That is the round 1–2 mechanism again, on the complementary set.
  - Remedy: take the flag from `parse_utm()`'s own text, in the same way as `num` (for example, evaluate a copy whose `ifelse(is.na(z), 10, z)` returns `NA`, and test `!is.na(zone)`), or stop where the regex and that copy disagree.
  - Hits earlier change (1).
  - **Rule:** code-check.md, "A proxy is not the property"; code-check.md, "A fixture that cannot reach the failure mode" (ask the parse tree, not the text).

- **[severity: fragile]** vignettes/planning-method.Rmd:97 — "we chose `r n0(r$reports)` reports that have priority, crossing or habitat tables to read" quotes `n_distinct(d$report_id)`. That counts the reports that gave at least one row, not the reports chosen. `wf_farm_priority.js:90` returns a failed reading as `{table_source: 'ERROR', rows: []}`, and 0161:66 drops a reading with no rows, so a chosen report that gave nothing is not in the 163. The tracked data cannot say how many targets there were. The sentence's number is the data's only where every chosen report gave a row.
  - Remedy: "163 reports gave rows" (and "the 163 reports are 175 readings" likewise counts readings that gave rows).
  - **Rule:** writing.md, "State each claim by the code's definition".

- **[severity: fragile]** vignettes/planning-method.Rmd:255 (and the intro's line 65) — "A point halfway along a named stream says which stream the report meant" holds only where a name is unique in its group. In `whse_basemapping.fwa_named_streams`, the nine groups hold 603 rows on 602 distinct (lower(name), group) pairs. This was measured on a reachable fwapg database on 2026-12-20, which may not be the one 0162 ran on, though the FWA table is stable. The pair that repeats names two lines, 5.4 and 8.7 km long. One `stream-snap` row of the 500 snapped sits exactly on the midpoint of one of them, and no priority row does. 0162:127-136 takes whichever row the query returns first (`match()` over an unordered `SELECT`), so that row's stream is an arbitrary pick, and another run could pick the other.
  - Pre-existing 0162 behaviour; the article sentence is new.
  - Remedy: qualify the sentence ("which stream of that name"), or count such rows in the bundle.
  - **Rule:** code-check-spatial.md, "A name is not a key: `GNIS_NAME` matches features all over BC"; code-check-r.md, "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it".

Not findings, recorded above: element 11's `>=` against "more than" (holds, 198 > 196), and element 18's README omission of 0161 (docs).
