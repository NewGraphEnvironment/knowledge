## Checklist read

- `code-check-python.md`: in full (9 headings).
- `code-check-r.md`: 15 of 138 headings read, 123 not, and the longer ones only in their first part. Read: `normalizePath()` renames through a symlink; Read-back shape must match write-back shape; `nzchar(NA)` is TRUE; `match()` treats NA as a matchable VALUE; `summarise()` and `mutate()` evaluate in order; Cross-function consistency for label/string normalization; `ifelse()` with an all-NA test; Inserting a helper between a roxygen block and its function; Inside a dplyr verb, a column named like a local variable wins; Under `R CMD check`, tests run from a temp dir; `sort()` and `order()` collate by `LC_COLLATE`; `identical()` on two reader results; CSV whitespace; Tests that silently do not run; `on.exit()` at a script's top level never fires.
- `code-check-shell.md`: 3 of 77 headings read, 74 not. Read: Quoting; Paths; A verification command can be shadowed by a shell function or alias.
- `code-check-spatial.md`: 1 of 103 headings read, 102 not. Read: FWA `upstream_route_measure` misses the next segment's start.
- `code-check.md`: the prose of the 14 H3 under Mechanisms (table rows skipped, the longest sections cut short), and Documentation Staleness. 24 of 39 headings not read past the index.
- index, diff and changed files read from file

## Findings

### Tokens: what each is computed from, against what the guarded code reads

| token | computed from | what the guarded code reads | not covered |
|---|---|---|---|
| `.knw_same_dir()` in `0230`, `0240`, `0310` | the resolved path of each name | the directory written to | nothing found: a trailing slash, `./`, `..`, a doubled separator, an absolute path, a link and another letter case all read as the same directory. Where neither directory exists it compares spelling, as its comment says |
| ledger md5s in `PLACE=KEEP` | `sites.rds`, `fish.rds` | those, `catch.rds`, `reconcile.csv` | `catch.rds`: compared by contents, and rewritten without a refusal where it differs; `fdis_hauls_check.R` stops on it afterwards |
| `reconcile.csv` with `sites.rds`, by `data/archive_index.csv` | both md5s under one evidence build | the snap limits and the excluded-line count | nothing found |
| `reading` against `haul` in `0230` | each row alone | `haul` | a row taken out of its group with both columns edited: `0230` joins the rest (95 hauls from 286 rows), and `data-raw/fdis_split_hauls.R` stops on it, as CLAUDE.md says to rerun. Not a defect |
| `fdis_hauls_check.R` | published `sites`, `fish`, `catch`, `visits_link`, `visits_species`; the corrected `sites`, `fish`, `catch` and `fdis_sites.csv` | those, and it logs the md5s of the pass and age tables | the corrected build's pass and age tables are logged, never compared: with the published `passes.rds` put in their place it finished. `0230` writes them in the same run as `sites.rds`, and refuses to mix them under `PLACE=FALSE`, so I found no ordinary route to that state. Not a defect |

### Defects

No defect found in the load, the guards or the fixes of round 1. Three statements are false:

1. - **[bug]** research/fdis_export.md:173-174 — "The pairs with a reason to doubt them are `unsure` and left as recorded, as are rows that differ in fished length or width." Seven groups differ in length or width: five are `unsure`, and two are read `passes` (`178925_5_1` and `236001_1_1`, in `scripts/logs/fdis/20261224_fdis_split_hauls.csv`). All seven are left as recorded; only the reading is wrong. data-raw/fdis_split_hauls.R:23 says the same ("and unsure where ... the fished length or width differs between the rows"), but `rule_reading()` returns `passes` for a row of several species with one repeated before it looks at the area.
   - **Rule:** none
2. - **[bug]** data-raw/fdis_split_hauls.R:221 — the count printed as "41 where one row holds fish" is 42. It takes away every visit that has a group at any time, not at the time of the no-fish row. Visit `224354_2_1` has one fish row and one no-fish row at 2,138 s, and is dropped because two other rows of it, by another method, share 2,441 s. The committed `scripts/logs/fdis/20261224_fdis_split_hauls.txt` carries the 41. No table and no other text reads it.
   - **Rule:** code-check.md "A proxy is not the property"
3. - **[bug]** planning/active/findings.md:73 — "20 more visits pair a fish row with a no-fish row at the same time": 62 do. 20 is the number where two or more rows with fish share that time. planning/active/task_plan.md:17 gives the same 20 as the size of decision 3 ("about 20 visits"), which covers any no-fish row beside a row with fish, so the owner answered it on about a third of the visits it reaches. The research file and the log have 62. findings.md corrects the other planning count that moved (91 groups to 92) and not this one.
   - **Rule:** none

### Fixes of round 1, tried in a copy

- **`0240`:** refused `data/fdis/derived/`, `data/fdis/DERIVED`, a `..` spelling and no `SITES_DIR`; accepted the published build spelled with a trailing slash.
- **`0310`:** refused `BUILD_DIR=data/fdis/build_hauls` with the default `EVIDENCE_DIR`, before it reached the database. Issue #491's step now names an `EVIDENCE_DIR` of its own.
- **`0230 PLACE=KEEP`:** refused a `reconcile.csv` with one snap limit edited, the published directory under another spelling, and a group whose `reading` was changed and its `haul` left.
- **`fdis_hauls_check.R`:** passed on the table rewritten unchanged; stopped where the corrected `fdis_sites.csv` was absent, was the published one, lacked its last row, or had one value changed in the area, the modelled flow or the blocks.
- **Text:** the NEWS sentence on codes, `TR`'s note and "nearly every group of both kinds" agree with the tables. Of the 152 listed groups, frequency and voltage each differ within 1 and start and end times within 2; of the 92 same-species groups, each of the four differs within 1; pulse differs within none.

### Numbers and populations walked, and found true

- **Recounted from the export, without the load's code:** 53,018 visits, 5,748 of more than one row, up to 24; 39 of the 53 visits above 8 rows use several methods; 414 list rows in 152 groups (95, 37, 20); 95 hauls from 287 rows on 82 visits; 147,341 s and 32,101.6 m²; 92 same-species groups; 62 visits with a no-fish row beside fish.
- **The survey 153555 to 153615:** 59 visits, 45 of several rows, all 45 at one time, 41 joined, no single-row visit with two species. **The series 101349 to 101396:** 48 visits, each at one time on every pass.
- **Planning figures:** 71 of 75 groups and 59 visits with equal length and width; 58 visits on link's segments and 42 on the stream branch; rainbow 39, chinook 34, bull trout 31, coho 29 (18 present); 47 % and 92 % of adjacent pairs sharing a species. The pair totals came out at 329 and 1,583 against the 330 and 1,588 written, a difference my own rule for a row's species can explain.
- **The visit the stream branch loses** is `231522_14_1`, 16 m² to 8 m², below the least area of 10.
- **`knw_fdis_species()` before and after:** identical for the eleven tuned species; the brook trout, mountain whitefish, Dolly Varden and burbot absences are the ones findings.md gives.
- **Rebuilds:** `HAULS=recorded PLACE=FALSE` wrote nothing; `PLACE=KEEP` then `0240` gave every `.rds` and `.csv` byte for byte (the GeoPackage was not compared); both logs came out the same but for the check's commit line.
- **`method.rds` against main:** only `meta` differs (date, commit, and the md5 of `data/fdis_species_codes.csv`).
- **Tests:** ten test files (hauls, species, passes, age catch, run ledger, settings register, vignette data, archive, receipt, navbar) with no failure and no error.
- **Private text:** `data-raw/public_sweep.py` in its tree and commits modes reported no hits on the repo's own text; a search of the added lines for home paths, host labels, remote logins and credential references found nothing.
- **The published build:** every file under `data/fdis/` has the md5 it had when this round started.
- **Not run:** a full `0230` or `0310`, `vignette_method.R`, the whole test suite, and anything needing the database.
