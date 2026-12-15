# Code-check round 3, branch 405 (#402, #403), against fd3ece4f

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check.md: the prose of every H3 under `## Mechanisms` (`|` rows skipped); of the rest, the index only.
- code-check-r.md: read "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent",
  "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "Inside a dplyr verb, a column
  named like a local variable wins", "`summarise()` and `mutate()` evaluate in order, so a later argument sees the
  summarised column", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)`
  around it never fires", "`paste()` with a zero-length argument returns length ONE, not zero", "`$` on a list
  partial-matches, so a longer sibling key answers for a missing one", "`vapply(..., USE.NAMES = FALSE)` strips ALL
  dimnames, row names included"; the other 128 headings from the index only.
- code-check-shell.md: read "Git plumbing calls whose default answers a different question"; the other 76 from the
  index only.
- code-check-spatial.md: read "A GeoPackage is a SQLite database, and that leaks in three ways" and "The same leak
  reaches R and OGR SQL, and a GeoPackage's bytes are not its content"; the other 99 from the index only.

Probes ran in a detached worktree of HEAD (95df200f), removed afterwards. `test-fiss_nfc.R` (66 passed) and
`test-fiss_seen.R` (30 passed) have no failures or errors there, and `knw_fiss_nfc()`'s example runs. No database was
used.

## The mechanism behind round 1

Each of round 1's five findings is **one rule written out by hand in two places, with nothing holding the copies
equal**. The copies agreed on the cases their author had in mind, and each check was built on one copy, so it could not
see where the other differed:

1. "This observation row records a fish": `.knw_fiss_seen()` used the method alone, while `knw_fiss_nfc()`'s `caught`
   also asks whether the row names a fish.
2. "What 0220 reads": the stamp's four `R/` files, against everything `load_all()` sources.
3. "The order of a cell": `sort()` in the roll-up used the session's collation, while 0250's site table used radix.
4. "Which list lines are read": the check's expected side reused the reader's report filter, so it could not see a
   line the filter dropped.
5. "A blank `n_seen_in_total`": the reader read it as 0, and the check's sum read it as NA.

The shared assumption is that a predicate or list restated in a second place stays equal to the first because it
was copied from it.

## Where that mechanism reaches in this diff, each checked

| Restated rule | Copies | Verdict (measured on HEAD's tables and forms) |
|---|---|---|
| The NA set | `.knw_fiss_na_set` (R/fiss_nfc.R) and `na_str` (0250) | Identical literals |
| Observation methods | `.knw_fiss_observation()` on `knw_fiss_method()` output, and 0250's `obs_written` on raw lower-cased cells | Agree. The raw methods that map to an observation are exactly the three spellings `obs_written` lists, in Step 2 and Step 3 of all five groups. A new spelling would make `step2_seen_withheld` fail rather than pass |
| The no-fish label | `knw_fiss_nfc()`'s `is_no_fish` (trimws), `.knw_fiss_seen()`'s `no_fish` (squish) and 0250's `no_fish()` (squish) | No Step 2 species label in the five groups reads differently under trimws and squish. Zero-catch codes are NFC and ZZZ in every copy |
| "The row records a fish" | `.knw_fiss_seen()`'s `names_fish` (species not in the NA set as 0220 hands it), and `caught` | No observation row holds a species or total in the NA set, bar 42639:283's total (accepted) |
| What 0220 reads | `stamp_paths`, and the reads in 0220 | The script, `R/`, the codes table, the seen list, and the group's fetch log, manifest and reports file are every tracked read. The workbooks and the database are outside by design |
| Sorts that build a cell (0220's header claim) | `knw_fiss_nfc()`'s three sorts, and the rest of 0220's path | All three are radix. `R/fiss_parse.R`, `R/fiss_method.R` and 0220 itself have no other `sort()`, `order()` or `arrange()`. dplyr 1.2.1 groups in the C locale. The `order()` at `R/fiss_visits.R:90` is in `knw_fiss_visits()`, which 0220 does not call |
| The reports read | 0250's `stale` check (squished, on `step2_all`), the reader's `read` (squished, on the owner `step2`) and the check's `seen_ln` (raw) | Same set today. A divergence makes the reconcile fail, not pass |
| Seen fish in totals and beyond them | the reader's `n_seen` and `beyond`, and the check's list × `n_rows` plus raw observation totals | 743 and 69 on both sides. The 48 from the list plus the 695 from observation rows give 743 |
| The site's seen flag, and the units' `n_seen` | `knw_fiss_nfc()`'s `fish_seen` (Step 2 and the list), and 0250's unit `n_seen` (also Step 3 observation fish) | Every one of the 75 sites with a unit carrying `n_seen` has `fish_seen` TRUE. The one site with `fish_seen` and no such unit is 42639:283 (accepted) |
| A class unit's `n_seen` | the class script's join (max over methods), and its stopifnot (split by unit key) | Independent paths that agree. The class tables carry 104 units with fish seen, 0250's site table 105 units; 51767:8's two method units fold into one |

## Prose claims checked against the tables

These match the tables:

- NEWS: 98 lines, 18 sites gained, 21 rows left the evidence, none of them scoring, 58778:3 GR reads 1.
- research/fdis_export.md:
  - 743, 82, 2, 69 and 333 match `step2_seen_withheld` and the buckets.
  - The 21 gone rows are all char and grayling, 11 of them 48876 BT, from `git diff` of `fiss_evidence.csv`.
  - The class table's four rows (units, fish caught, units with fish seen) and the 11.6 % share match
    `data/fiss_bcfishobs_class.csv` (the dated table gives the same).
  - "the one observation row with no total" is exactly one unit: 42639:283.
- research/grayling_habitat.md:
  - 386 sites, 897 fish, 22 reports, Upper Peace 308, 1,544, 236, 20 of 25 and 15 match the log.
  - Every row of the funnel table matches the log.
  - 298 of 313, 243 and 71 match the log.
  - Eight at or under 3.49 %, all but one, 5 and one match the log.
  - 200 + 2 + 1 = 1,100 − 897.

Two claims do not match the tables; they are the findings below.

## Findings

- **[severity: bug]** NEWS.md:44, research/fdis_export.md (the "Fish seen and not caught" paragraph: "a site whose
  only fish were seen is a no-fish site (`nfc` ... with `nfc_source` "seen")"), CLAUDE.md:132-133 and :506-507,
  scripts/README.md (0220's paragraph and the `data/nfc.gpkg` bullet), R/fiss_nfc.R roxygen and man/knw_fiss_nfc.Rd
  ("a site whose only fish were seen is flagged `nfc` with `nfc_source = "seen"`").
  - **Every one of these says that a site whose only fish were seen reads `nfc_source` "seen", and the code and tables
    contradict it.** `knw_fiss_nfc()` puts "submitted" first (`case_when` at R/fiss_nfc.R:160-163). So a seen-only site
    that also has a no-fish row reads "submitted".
  - **Counts.** In the five groups' `_all` site tables, 12 site rows have `nfc` TRUE, `nfc_source` "submitted" and
    `fish_seen` TRUE, against 36 that read "seen". In `data/nfc.gpkg`, 8 of the 20 sites with `fish_seen` TRUE read
    "submitted": 42639:281, 42639:283, 20538:5, 42618:5, 42639:151, 56979:3, 56979:4 and 17119:8.
  - **NEWS's count rests on the same claim.** It writes "so `data/nfc.gpkg` gains 18 sites" right after the "seen"
    sentence, but only 12 of the 18 read "seen" and 6 read "submitted" (the check log's "sites entering data/nfc.gpkg,
    by nfc_source: seen 12, submitted 6").
  - **Why it matters.** The behaviour is the decided one: decision 4 keeps 17119:8 and 42618:5 as submitted, and the
    findings record that submitted comes first. But report repos read `data/nfc.gpkg`. A reader who takes this sentence
    at its word and drops `nfc_source == "seen"` to get absence keeps 8 sites where fish were seen. The instruction to
    drop by `fish_seen` is the correct one, and it appears in roxygen, scripts/README.md and CLAUDE.md, but not in
    NEWS's sentence.
  - **Fix.** State it by the code's rule: a seen-only site with no no-fish row reads "seen", one with a no-fish row
    stays "submitted", and `fish_seen` marks both.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** research/fdis_export.md ("`data/fiss_seen_rows.csv` holds the reading of each of the 98 rows a
  wide word search finds"), with CLAUDE.md:135-136, scripts/README.md (0220's paragraph) and R/fiss_nfc.R roxygen.
  - **The search does not find 98 rows.** It finds 104 distinct form rows (108 form rows), by
    `scripts/logs/fdis/20261215_fiss_seen_candidates.csv`. The list's 98 lines are the 104 less the 6 found by an
    observation method, and they cover 102 form rows, since four lines have `n_rows` 2.
  - **The list is described as rows that say fish were seen.** CLAUDE.md, scripts/README.md and the roxygen call it
    "the Step 2 rows whose comment says fish were seen". In fact 52 of the 98 lines read no fish seen (`n_seen_in_total`
    0 and nothing beyond): the false hits such as "no fish caught/observed", which are kept as readings.
  - No table is wrong. These are stated quantities the tracked files do not support.
  - **Fix.** "the 98 rows of 104 a wide word search finds whose method is not an observation", and "one line per form
    row read, whether or not it says fish were seen".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

No code defect found. Round 1's fixes hold, and no rule copy listed in the table above disagrees with its source on
the tracked forms.

index, diff and changed files read from file
