# Code-check review, round 3 (#345: #346 effort read, #333 workbook classes; round 2's fixes in 6841a11e)

## Checklist read

- code-check-python.md: in full (no Python in the diff; nothing applies).
- code-check-r.md: read by heading, from the index lines of the tools the diff uses (`read.csv`/readr blanks, `ifelse()`, `tapply`, `split`, `[[`, `paste()`, `sort()`/`order()`, `system2()`); the full sections were read in rounds 1 and 2, and this round worked from their index lines. About 140 headings not read in full.
- code-check-shell.md: index only (no shell in the diff); no headings read in full.
- code-check-spatial.md: index only (the UTM distance is plain arithmetic; no sf/terra/GDAL); no headings read in full.
- code-check.md: the prose under `## Mechanisms` of "A proxy is not the property", "Verification that reads its own output" and "One fact derived twice" (tables and evidence blocks skipped); the other Mechanisms H3s and "Rules that stand alone" from the index only.

## The mechanism behind rounds 1 and 2

Each earlier finding was a fact the branch states twice: once where it is computed (the code, the log, the CSV) and
once restated by hand somewhere else (a range or total copied from the log into prose, a class or row grain described
by what it was meant to be rather than by the code's test, a column named for what it was meant to hold, an example
reader assumed to read blanks as the writer wrote them, a per-site area taken on a different grain from the seconds
beside it). Nothing re-derives the copy from the source, so the two agree only when whoever wrote the copy
re-derived it. Where it reaches, and what this round found:

- **Every number in NEWS.md, research/fdis_export.md, research/grayling_habitat.md, data-raw/README.md, CLAUDE.md and
  data/gr_use_workbook.csv**, re-derived from the three 20261206 logs and the tracked CSVs: all hold (26,263 = 12,422 +
  10,204 + 2,953 + 684; 2,953 / 25,579 = 11.5 %; 9.5 to 15 %; 25,783; 23,801.42 from 120 rows, all of report 17042,
  119 of them in `in_export` units and one in `not_in_bcfishobs`; 1,249 / 2,277 / 179 / 190 / 182; 24 of 25 and 17;
  10 and 5; "no workbook postdates 2021").
- **Every description of a class or set**: the `not_in_bcfishobs` class is described more widely than its test in two
  places (finding 1).
- **Every reader of `data/fiss_site_species.csv`**: the example now passes `na.strings`, the function maps `""` to `NA`
  in the three columns it keys or lists on, the class script reads with readr. `step1`, `placeable` and `in_fdis` are
  never blank in the tracked file (0250 writes them with `%in%` and `coalesce()`), and `utils::read.csv()` reads a
  blank logical or number as `NA`, so no other column carries the `""` defect.
- **Every guard that compares the function with its input**: the class script's stops restate the function's own
  derivations, so they share its defects (finding 2).
- **Per-site quantities in `knw_fiss_visits()`**: area and fished length are one pass's, seconds every pass's (#386,
  filed); nothing else.

## Findings

- **[severity: fragile]** NEWS.md:4 ("2,953 in neither") and data-raw/README.md:50 ("in the export, in bcfishobs only,
  in neither, or unmatchable"): the class behind both is `not_in_bcfishobs`, which the code sets when no bcfishobs
  record matches (`R/bcfishobs_match_workbook.R:134-135`). It does not test the export. The committed log
  (`scripts/logs/fdis/20261206_workbook_bcfishobs_class.txt`) prints "In the export by 0250's judgement but matching no
  bcfishobs record: 957 units", so 957 of the 2,953 (32 %) are sites 0250 judged to be FDIS export surveys. For those
  units "in neither" (neither the export nor bcfishobs) is not what the data say. The research table's row ("no record
  matches") and the roxygen ("no record matches, ... (on the bcfishobs table read)") state the class as the code does.
  Write "2,953 match no bcfishobs record" in NEWS and "matched to no record" in the README.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** data-raw/workbook_bcfishobs_class.R:110-119 (and the header's "Stops unless" list at
  lines 18-21, and data-raw/README.md's "stops unless the classes hold every unit and fish of its input"). Each stop
  repeats the function's own derivation, so none of them can disagree with it:
  - The unit count builds its key as `coalesce(species_code, species)`, the same key `.knw_workbook_class()` builds with
    `ifelse(is.na(species_code), species, species_code)`. Round 2's blank-cell defect would have passed it: with `""`
    in `species_code`, both sides key every uncoded label as `""` and the counts agree.
  - Line 113 tests `fshclctn_id[record_in_export] %in% export_coll`, but the function sets `record_in_export` as exactly
    that test, against the same `export_coll`.
  - Lines 115-119 test that each `in_export` unit has a record in the export, which is how the function defines
    `in_export`.

  Only the fish total and the `agree_min` band measure something the function does not set. The header presents all
  of them as checks on the classes. Either derive the expected unit count from the raw rows without the function's key
  (for example, count distinct site × label with a blank cell mapped to missing in its own code), or say in the header
  that the last two hold by construction.
  - **Rule:** code-check.md "Verification that reads its own output"

## Round 2's fixes (6841a11e)

They hold. The blank-cell guard maps `""` to `NA` in `species_code`, `species` and `method` before the key and
`methods_of()`, and it also works on a factor column. The commit says its test fails with the guard removed (not rerun
here), and its assertions are the ones that fail without it: two uncoded labels would fold into one unit, and `""`
would enter `methods`. The example's `na.strings = c("", "NA")` also
keeps `colClasses = "Date"` off a blank string. The research table's 25,783 and its header's 23,801 (17042) match the
CSV, and CLAUDE.md's "one row per unit and matched record" matches the roxygen and the log.

## Checked and clean apart from the findings above

- `knw_fiss_method()`: an all-capitals long label ("ELECTROFISHING") would stay upper case and not read as
  electrofishing. The effort check's direct sum would count it, through `tolower(m) == "electrofishing"`. The tracked
  forms carry none (the direct and fixed totals agree, 3,194,871 s over 4,386 sites), and 0250's reading was the same
  before the move, so this is latent only.
- `knw_fiss_visits()`: `split()` and `tapply()` order their groups by locale, but every result is matched back by name.
  A report bound from two groups repeats identical rows, so its distinct seconds do not change. Boat rows are dropped
  before the pass key.
- `.knw_workbook_class()`: `[[` on `cand` matches exactly; a key from an `NA` zone never meets a matchable unit; the
  inner `ifelse()`'s array attributes do not reach `un$class`; the radix sort.
- 0250's `site_species`: `step1` and `placeable` are never `NA`. The zero-catch filter drops about 10 Step 2 species rows
  besides the no-fish entries, which does not move "every site × species × method".
- `NOTICE` coverage. No host names, home paths or credentials in the tracked text.

index, diff and changed files read from file
