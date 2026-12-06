# Code-check review, round 4 (#345: #346 effort read, #333 workbook classes; round 3's fixes in eded98b7)

## Checklist read

- code-check-python.md: in full (no Python in the diff; nothing applies).
- code-check-r.md: read by heading. Full sections read: "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "Inside a dplyr verb, a column named like a local variable wins", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`paste()` with a zero-length argument returns length ONE, not zero", "`$` on a list partial-matches, so a longer sibling key answers for a missing one" (7). The others (about 145) from their index lines only.
- code-check-shell.md: index only (no shell in the diff); no headings read in full.
- code-check-spatial.md: index only (the UTM distance is plain arithmetic; no sf/terra/GDAL); no headings read in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (tables and evidence blocks skipped); "Rules that stand alone" from the index only.

## Restatements, each against its source

Sources: the three logs (`scripts/logs/fdis/20261206_fiss_visits_effort.txt`, `scripts/logs/fdis/20261206_workbook_bcfishobs_class.txt`,
`scripts/logs/habitat/20261206_grayling_workbook.txt`), the tracked CSVs re-read in a scratch R session (no database),
and the code.

| where | claim | verdict |
|---|---|---|
| NEWS #346 | old read: rows coded `EF` only, every row's seconds summed | holds (`git show 366c9b8d:R/fiss_visits.R`) |
| NEWS #346 | 1,249 read seconds for the first time, 2,277 read fewer | holds (effort log, section 2) |
| NEWS #346 | 190 rows over 182 sites newly score, all electrofishing | holds (log; 287 - 97 rows from its table) |
| NEWS #346 | no tuning reads the workbook tables | holds (no `workbook` in 0320, 0330, `R/tune*.R`) |
| NEWS #346 | the same sum in `knw_fiss_nfc()` is #381 | holds (`R/fiss_nfc.R:67-68`) |
| NEWS #333 | 26,263 = 12,422 + 10,204 + 2,953 + 684; 11.5 %; 9.5 to 15 % | holds (3,755 / 25,579 = 14.7 %, 2,423 / 25,579 = 9.47 %) |
| NEWS #333 | bcfishobs_only "mostly boat electrofishing and other methods" | holds (525 of 10,204 carry electrofishing) |
| NEWS #333 | bcfishobs_only units are "where the workbook adds count, effort and span" | **does not hold** (finding 1) |
| NEWS #333 | `knw_bcfishobs_match()` gains `table` "so #384 can reread the classes" | **does not hold** (finding 2) |
| research/fdis_export.md | 375,959 records, newest 2026-10-10 | holds |
| research/fdis_export.md | table: 12,422 / 10,204 / 2,953 / 684 units; 154,088 / 160,682 / 25,783 / 3,702 fish | holds (sum 344,255.4 = input) |
| research/fdis_export.md | unmatchable "a label read as no bcfishobs code" | holds (all 474 `species not in bcfishobs` units are uncoded labels) |
| research/fdis_export.md | 9.5 to 15 % within 50 to 250 m and ±1 day; no workbook postdates 2021 | holds |
| research/fdis_export.md | each workbook pass's seconds read once; the published evidence predates it | holds |
| research/grayling_habitat.md | 24 of 25 backpack sites carry an effort; 17 the fished area | holds (`scores`; `ef_effort` = scores and area in 10 to 10,000 m²) |
| research/grayling_habitat.md | 10 stream sites, 5 with the fished area | holds (funnel's last row; each class block of `gr_use_workbook.csv` sums to 5) |
| research/grayling_habitat.md | boat electrofishing never scores; effort not read | holds (`knw_fiss_visits()` sets `scores` only for method `electrofishing`) |
| data-raw/README.md (effort check) | stops and inputs | holds |
| data-raw/README.md (classes) | the four classes; stops on every unit and fish and on the band | holds |
| data-raw/workbook_bcfishobs_class.R header | the unit count guards "nothing lost or doubled in collapsing methods and joining records" | **does not hold** (finding 3) |
| data-raw/workbook_bcfishobs_class.R header | the two export checks hold by construction; the band is the one the function does not decide | holds |
| data-raw/fiss_visits_effort_check.R header | stops | holds |
| data-raw/grayling_workbook_use.R header | effort from every row read as electrofishing, each pass once | holds |
| CLAUDE.md, scripts/README.md, 0250 header | `fiss_site_species.csv` and the class table's grain | holds |
| inst/NOTICE.md | the class table's bcfishobs fields; workbook fields under EcoCat (`data/fiss_*.csv`) | holds |
| roxygen `knw_fiss_visits()`, `knw_fiss_method()`, `knw_bcfishobs_match_workbook()` | the pass key, the boat exclusion, the one-pass area, the four classes | holds, apart from the `bcfishobs_only` sentence (finding 1) |
| #381 | `R/fiss_nfc.R:67-68`; 17042:72 reads 1,962 for one 327 s pass, six species rows | holds (`data/upce/fiss_sites_upce_all.csv`) |
| #384 | 2,953 of 25,579; `table` on both functions; 375,959 on 2026-12-06 | holds |
| #384 | "375,962 on 2026-11-20, so the table has changed since" | **not established** (finding 4) |
| #386 | 448 multi-pass sites, 54 with two method numbers, 27 with differing areas; `.tune_base()` offset; 0230 sums area, takes longest length | holds |
| #386 | "448 of 4,760 electrofishing sites" | **does not hold**: 4,759 (finding 5) |
| #387 | `to_code()` exact code or name; `TP` "Trout-perch", `PCC` "Peamouth Chub"; 52 rows; `TP` 138 in_export; no size-class group | holds |

## Findings

- **[severity: fragile]** NEWS.md:4 ("10,204 only in bcfishobs (...), where the workbook adds count, effort and span"), R/bcfishobs_match_workbook.R:13-15 (roxygen, `bcfishobs_only`: "so the workbook adds the count, effort and span to presence-only records") and data-raw/workbook_bcfishobs_class.R:6 ("the workbook adds count, effort and span"). This is the round-3 mechanism again: the class's purpose stated more widely than what the code reads. `data/fiss_bcfishobs_class.csv` carries an effort (`ef_seconds` or `ef_area_m2`) for 524 of the 10,204 `bcfishobs_only` units (re-read 2026-12-06). The script blanks every effort column unless the unit's `methods` include `electrofishing` (data-raw/workbook_bcfishobs_class.R:195), and `knw_fiss_visits()` reads no effort for boat electrofishing, the bulk of this class (5,952 of its units), by the owner's decision. That decision is stated in the bullet just above in the same NEWS file ("Boat electrofishing stays presence-only"). No column holds a "span" either: the table has `ef_fished_length_m`, and only for electrofishing units. As written, a reader takes 10,204 units to gain effort, when about 5 % do. Write "adds the count, and for its electrofishing units effort and fished length", or drop "effort and span".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** NEWS.md:4 ("`knw_bcfishobs_match()` gains a `table` argument, so #384 can reread the classes on a fresh bcfishobs load"): the classes are `knw_bcfishobs_match_workbook()`'s, and it has its own `table` argument. `data-raw/workbook_bcfishobs_class.R`, the one step #384's plan runs, never calls `knw_bcfishobs_match()`. That function matches the FDIS visits (0310's `bcfishobs_fdis_match`, the downstream-end check). Nothing on the branch passes it `table`. So the reason NEWS gives for the new argument is not what the argument does. Name `knw_bcfishobs_match_workbook()`'s `table` as what #384 uses, and say what `knw_bcfishobs_match()`'s is for (the same snapshot for the visit match), as #384's own body does.
  - **Rule:** none

- **[severity: fragile]** data-raw/workbook_bcfishobs_class.R:18-20 (round 3's header: "the units number its distinct site x species (nothing lost or doubled in collapsing methods and joining records ...)") against lines 107-109 and 113-115. `un` is `distinct(cl, site_key, species_code, .keep_all = TRUE)`, so a unit whose rows were doubled in the join collapses back to one before `nrow(un)` is compared with the input. The fish total reads `un` too, so it cannot see the doubling either. Planting duplicate `pairs` rows in `.knw_workbook_class()` would pass every stop and land in the written CSV, with `record_units` doubled. The unit count can catch only a unit lost (or split under two keys). A failure to collapse methods would show only through the fish total, since `distinct()` keeps one row's `n_caught`. Either write "nothing lost" and drop "doubled", or add a stop on the row-level table, for example `!anyDuplicated(cl[c("site_key", "species_code", "observation_key")])`.
  - **Rule:** code-check.md "Verification that reads its own output"

- **[severity: fragile]** #384 body, Problem ("375,962 on 2026-11-20, so the table has changed since"), repeated in planning/active/findings.md:35-36: the 375,962 comes from `scripts/logs/fdis/20261119_fdis_downstream_end_check.txt`, which says only "the snapshot this database holds". The 375,959 comes from the class log, which does not name its database either. More than one database holding the published builds keeps its own `bcfishobs`, so the two counts may come from two copies rather than from one copy changing. The issue's framing, that the snapshot moves in place, rests on that inference. Say "375,962 in an earlier read (2026-11-20), whether of the same database is not recorded", or confirm both counts on one database before keeping "changed since".
  - **Rule:** code-check.md "The probe is broken before the world is"

- **[severity: fragile]** #386 body, Problem ("448 of 4,760 electrofishing sites"): the effort log prints 4,759 Step 2 sites with electrofishing rows. A recount of the tracked forms (distinct `site_key` where `knw_fiss_method()` reads `electrofishing`, or where the label is `EF`/`electrofishing` in any case) gives 4,759 as well. The 4,760 was carried from round 1's review into the issue unchecked. Write 4,759. The 448, 54 and 27 recount as stated.
  - **Rule:** code-check.md "Written data outlives the fix"

## Round 3's fixes (eded98b7)

- NEWS's "2,953 match no bcfishobs record" and the README's four classes now state what the code tests. They hold.
- The header now says which stops hold by construction (the two export checks: `record_in_export` is set by the same `%in% export_coll`, and `in_export` by `any(record_in_export)`) and that only the `agree_min` band checks the classes against something the function does not decide. That holds, but the new parenthesis on the unit count claims more than the count can see (finding 3).
- The README's "agree with 0250's FDIS judgement within a band set before the first run" matches the one-sided stop (`agree < agree_min`).

## Checked and clean apart from the findings above

- The code the committed outputs came from, against HEAD. `knw_fiss_method()` moved from `case_when()` to assignment in 4f01151b, and gives the same branch for `NA`, the four codes, mixed case and upper-case codes. 0250's `.data` change is equivalent. The blank-cell guard (6841a11e) is a no-op on the script's readr input. So the logs and CSVs written before those commits still describe HEAD.
- Every step-2 reader passes `col_types = cols(.default = "c")` (0310, `grayling_workbook_use.R`, both data-raw scripts), so `chk_character_or_factor()` in `knw_fiss_method()` never meets an all-`NA` logical column there.
- `match()` on the pasted site × method key, and `[[` on `cand`, both match exactly. A `NA` method or zone builds a key that never meets a real one. `$` reads only names that `check_names()` has checked, or that the code assigns itself.
- No host names, home paths, ports or credentials in the tracked text or the four issue bodies.

index, diff and changed files read from file
