## Checklist read

- `code-check-python.md`: in full (9 headings).
- `code-check-r.md`: 15 of 138 headings read, 123 not, the longer ones only in their first part. Read: Read-back shape must match write-back shape; `normalizePath()` renames through a symlink; `match()` treats NA as a matchable VALUE; `summarise()` and `mutate()` evaluate in order; Inside a dplyr verb, a column named like a local variable wins; `identical()` on two reader results; Regenerated binaries churn git; `system2(stdout = TRUE)` warns; `nzchar(NA)` is TRUE; CSV whitespace; Cross-function consistency for label/string normalization; `ifelse()` with an all-NA test; Under `R CMD check`, tests run from a temp dir; Rscript reads a script as it runs; `tempfile()` lives in the session tempdir.
- `code-check-shell.md`: 7 of 77 headings read, 70 not, in their first part. Read: `git diff a..b` compares TIPS; Quoting; Paths; BSD vs GNU sed/grep portability; macOS `/usr/bin/awk` aborts; A failed `cd`; `a && b || c`.
- `code-check-spatial.md`: 3 of 103 headings read, 100 not, in their first part. Read: A GeoPackage is a SQLite database; The same leak reaches R and OGR SQL; `summarise()` on a grouped `sf`.
- `code-check.md`: the prose of the 14 H3 under Mechanisms (table rows skipped, the longest lines cut short), and Documentation Staleness. 24 of 39 headings not read past the index.
- The index file made for this round was empty. The index read was round 2's: the five checklist texts are byte-identical between the two rounds, and each of their 370 headings is in it.
- index (round 2's copy), diff and changed files read from file

## Findings

### The mechanism

**A stand-in is trusted in place of the thing.** A path's spelling stood for the directory, one file's md5 for a whole build, and a planned or remembered description for what the log, the code or the table holds. The first two kinds are closed in code. The third is what is left: a sentence stays as written when the thing it describes changes or was never built. Where it reaches in this diff:

| place | the stand-in | the thing | result |
|---|---|---|---|
| directory guards in `0230` (`PLACE=KEEP`), `0240`, `0310` | the resolved path of each name | the directory written to | nothing found. Tried again on `0230` and `0240`: a trailing slash, `./` and `..` are all refused. Where neither directory exists it compares spelling, as its comment says |
| directory test in `0336:67` | the spelling of `BUILD_DIR` | the directory read | another spelling refuses, so it fails safe |
| ledger md5s in `PLACE=KEEP` | `sites.rds`, `fish.rds` | those, `catch.rds`, `reconcile.csv`, `data/fdis_repeat_surveys.csv` | `catch.rds` is compared by contents, `reconcile.csv` through `data/archive_index.csv` (an edited one is refused), the repeat list is rebuilt and compared |
| `reading` against `haul` in `0230` | each row alone | the group | a reading changed without its haul is refused. A row taken out of a group with both edited passes `0230`, and `data-raw/fdis_split_hauls.R` stops on it, as CLAUDE.md says to rerun |
| `PLACE=FALSE` | passes, time and area summed per visit | the `sites.rds` beside it | nothing found |
| `data-raw/fdis_hauls_check.R` | md5s of both builds' site, fish and catch tables, the visit tables and the corrected `fdis_sites.csv` | those | the pass and age tables are logged, not compared |
| `0310` | `BUILD_DIR`, `EVIDENCE_DIR` | the build it reads | its ledger names the directory and the md5s |
| counts in NEWS.md, CLAUDE.md, `research/`, `scripts/README.md`, `data/fdis_README.md` | the sentence | the export and the tables | those recounted below are true; one description of a row is false (finding 1) |
| script headers and comments | the sentence | what the script writes or accepts | two are false (findings 2 and 3) |
| `planning/active/` | what was true while planning | the branch as it stands | one list is out of date (finding 4) |

### Defects

No defect found in the load, the guards, the merge or the fixes of rounds 1 and 2. Four statements are false. None of them is a sentence an earlier round's fix wrote.

- **[severity: bug]** research/fdis_export.md:44-45 and 58-59 — "Every file keys on `KEY` … which is **one electrofishing pass**", and "47,270 of the 53,018 visits have one pass, the rest 2–24, so per-pass tables would weight multi-pass visits up to 24×". The section this branch adds at line 149 says a row is only meant to be a pass, and that 287 rows are 95 passes. The counts are of rows: the visit with 24 rows, `151746_1_1`, is one whose hauls were typed once per species, and after joining the most passes on any kept visit is 19 (`224722_4_1`). The branch corrected the same two statements in the header of `scripts/0230-fdis-load.R` (lines 7-9) and not here, so a reader who stops at the join structure sums the repeated effort.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: bug]** data-raw/fdis_split_hauls.R:15-16 — a no-fish row at the same time as a row with fish "is no row of a group; the log lists the visits". It does not. The `.txt` prints only the count (62, and 42 where one row holds fish), and the `.csv` has a row per group, so its `no_fish_hauls` names 3 of the 62 visits (`101383_40_1`, `101349_1_1`, `101385_42_1`). The other 59 are named nowhere, though they are the ones a reader would need to go back to decision 3. The ticked box at planning/active/task_plan.md:57-60 says they are written there too. The count beside it is round 2's fix, and is right; this sentence is older.
  - **Rule:** none
- **[severity: bug]** scripts/0230-fdis-load.R:95-96 — "anything but unset, TRUE or FALSE refuses here". Line 98 now also accepts `KEEP`, which this branch added, and the comment was left.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** planning/active/findings.md:139 and 142 — "`0310` reads `data/fdis/build` by a fixed path" is false since this branch gave `0310` a `BUILD_DIR` (line 132 of the script), and "`fdis_sites.csv` here is `2de46c60…` in every local copy" is false of this checkout, whose `data/fdis/derived/fdis_sites.csv` is `081ef5be…`, the one the bundle pins. Both sit undated under "Where each fact lives", which the archive will keep as the place to look.
  - **Rule:** code-check.md "Documentation Staleness"

### Checked and found sound

- **The merge:** NEWS.md keeps this branch's bullet under the development heading and both of 0.21.5's below it. Nothing main brought in contradicts the branch.
- **Recounted from the export, without the load's code:** 62,892 rows, 53,018 visits, 5,748 of more than one row; 152 groups (95 one haul, 37 passes, 20 unsure), each cell of the research table; 95 hauls from 287 rows on 82 visits; 62 visits with a no-fish row beside fish, 42 where one row holds fish and 20 where two or more do; 45 visits of several rows in the 153555 to 153615 survey, all at one time, 41 of them joined.
- **Effort:** 147,341 s of 32,433,822 and 32,101.6 m² of 48,726,507; visit `151746_1_1` goes from 21,491 s to 10,919 s.
- **Round 2's fixes:** seven groups differ in length or width, five unsure and two passes, as the research file now says; the header's sentence on where a group reads unsure agrees with the list; 42 and 62 are right.
- **Rebuilds in a copy:** `HAULS=recorded PLACE=FALSE` wrote nothing; `PLACE=KEEP` then `0240` gave every `.rds` and `.csv` byte for byte (the GeoPackage's bytes differ, its contents were not compared); the check's log differs only in its commit line; the split-hauls log came out with the same counts.
- **`method.rds` against main:** only `meta` differs (date, commit, and the md5 of `data/fdis_species_codes.csv`).
- **The whole test suite in a copy:** 3,852 expectations, 0 failures, 0 errors, 6 skipped. `devtools::document()` changed nothing.
- **Private text:** `data-raw/public_sweep.py` in its tree and commits modes reported no hits on the repo's own text.
- **The published build:** the nine files of `data/fdis/build` and `data/fdis/derived` re-hashed at the end have the md5s they had at the start.
- **Not run:** a full `0230` or `0310`, `vignette_method.R`, and anything needing a database.
