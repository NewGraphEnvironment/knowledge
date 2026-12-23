# Code-check round 4: the closing enumeration (#453, at 121a4249)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md` (39 headings): the prose of all 14 under Mechanisms, plus "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it", "Secrets in Committed Files" and "An assertion that matches an interpolated value cannot see the claim around it". 18 read, 21 not.
- `code-check-r.md` (137 headings): "Read-back shape must match write-back shape", "A `data-raw/` script must load the source tree, not the installed package" (most of it), "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`paste()` with a zero-length argument returns length ONE, not zero", "Inside a dplyr verb, a column named like a local variable wins", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent", "Tests that silently do not run", "A `skip_if_not()` skips only its own `test_that()` block", "Cross-function consistency for label/string normalization", "`identical()` on two reader results tests the reader, not the file", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package" (first part), "`expect_false(identical(x, y))` cannot fail when the two are different types" (part), "A URL handed to a reader goes through R's 60 s connection timeout", "R's default curl user-agent fails on canada.ca, and the error names HTTP/2, not the agent", "Reproducibility", "`summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column", "`read.delim()` quotes by default, so a `"` in a field silently swallows rows". 20 read, 117 not.
- `code-check-shell.md` (77 headings): "`curl -o` without `-L` saves the redirect page as the download" and "`pipefail` fails `cmd | head -N | grep -q` on SIGPIPE". 2 read, 75 not: the branch holds no shell script.
- `code-check-spatial.md` (101 headings): "A name is not a key: `GNIS_NAME` matches features all over BC". 1 read, 100 not: round 3's fixes touch no spatial code.

index, diff and changed files read from file

## Enumeration

**The run itself.** A copy of `data-raw/nuseds_psf_compare.R` run outside the repository on the pinned inputs exits 0 and writes `data/nuseds_psf_changes.csv` and the committed log byte for byte. `tests/testthat/test-nuseds-psf.R` passes: 20 expectations in 3 blocks, none skipped.

"Raw sets" below are the published NuSEDS records and the Foundation's file, read again and recomputed apart from the script. "Collation script" is the Foundation's, at the pinned commit.

### Table 1: every claim or behaviour round 3's fixes added (46)

| # | file:line | claim or behaviour | held to | verdict |
|---|---|---|---|---|
| 1 | CLAUDE.md:282-286 | lists each record removed, moved or changed with its reason, and each that differs for no stated reason (`absent`, `unit_differs`) | CSV: the unknown reason is on those two actions and no other | true |
| 2 | NEWS.md:4 | 4,698 removed, moved or changed | 397 + 4,245 + 56 | true |
| 3 | NEWS.md:4 | 1,223 differ for no stated reason | 567 + 656 | true |
| 4 | nuseds_psf_compare.R:23-24 | the header's meanings of `moved` and `unit_differs` | the class code :186-195, :234 | true |
| 5 | nuseds_psf_compare.R:33-34 | what the CSV holds, in that order | :284 and the CSV's row order | true |
| 6 | nuseds_psf_compare.R:87 | `unit_filled`: no unit in DFO's record, filled in | raw sets: all 3,820 blank in ours, filled in theirs | true |
| 7 | nuseds_psf_compare.R:191 | the arm is `moved`, or `unit_differs` where no reason is found | :234 | true |
| 8 | nuseds_psf_compare.R:196-197 | the class list is complete | `stopifnot` at :198; log | true |
| 9 | nuseds_psf_compare.R:234 | only a moved record with no reason becomes `unit_differs` | 656 rows, all with the same population and place | true |
| 10 | nuseds_psf_compare.R:238-240 | an unknown record is absent or differs in unit alone, and every other class has a reason | recomputed on the CSV | true |
| 11 | nuseds_psf_compare.R:284 | sort order of the five actions | CSV | true |
| 12 | nuseds_psf_compare.R:288-289 | the printed totals | log; rows 2 and 3 | true |
| 13 | nuseds_psf_compare.R:295 | combined estimates "in another class" | counts `combined` outside `changed` | true |
| 14 | nuseds_psf_compare.R:320 | lists `unit_differs` by water | log: 15 waters | true |
| 15 | nuseds_psf_compare.R:345-346 | six units with no designatable unit number | crosswalk: CK-77, PKO-2, SEL-9-xx, SEL-18-10, SEL-21-2-LW, SEL-21-10 | true |
| 16 | nuseds_psf_compare.R:347 | 65 units with a COSEWIC status | crosswalk, recounted | true |
| 17 | nuseds_psf_compare.R:360-365 | the new join kind and the list of kinds | Table 4 | true |
| 18 | NOTICE.md:54-56 | what the files carry from the Foundation, and that the classes and reasons are ours | the CSV's columns; the coho file's table | true |
| 19 | research/README.md:15 | what the write-up covers | nuseds_psf.md | true |
| 20 | coho_upper_fraser.md:25 | the range takes in two groups with no survey behind them (BOWR, WILL) | the file's verdicts: doubtful, compilation | true |
| 21 | coho_upper_fraser.md:25 | and leaves out two with surveys (NAZR, FRAN) | the file's verdicts | true |
| 22 | nuseds_psf.md:16 | 102,123 are in a series with no number in any year when the Foundation read it | raw sets; log | true |
| 23 | nuseds_psf.md:17-18 | 397 removed; 4,245 moved, 3,820 of them to fill a blank unit | CSV | true |
| 24 | nuseds_psf.md:40-51 | the ten classes and their counts | log; they sum to 421,001 | true |
| 25 | nuseds_psf.md:44 | moved: for a reason the code states | Table 3 | true |
| 26 | nuseds_psf.md:47 | `unit_differs`: same population and place, probably DFO's own change | raw sets; no unit assignment in the collation script names these populations | true |
| 27 | nuseds_psf.md:58-64 | species by action, 25 cells | CSV; log | true |
| 28 | nuseds_psf.md:70 | 5,921 records, one row each | CSV; `act_id` unique | true |
| 29 | nuseds_psf.md:75-76 | units filled in; the sources include DFO's census sites and the units' mapped areas | collation script, the census join and the polygon intersection | true |
| 30 | nuseds_psf.md:77-78 | 351 removed, 231 moved, 56 changed, and 36 more for one chinook population | CSV: 31 + 5 at :3102 | true |
| 31 | nuseds_psf.md:78-79 | one series per unit at a place: merged, summed, or dropped as a repeat or a conflict | collation script, its three cases | true |
| 32 | nuseds_psf.md:79-80 | apart from that population the script does not list the records | collation script: its named exceptions are series, not records | true |
| 33 | nuseds_psf.md:81 | two places: 127 moved, 7 removed | CSV: 24 + 1 + 5 + 30 + 65 + 2, and 7 | true |
| 34 | nuseds_psf.md:81-82 | corrected one at a time by name, others left at two places or more | collation script: named cases, and cases marked as no change | true |
| 35 | nuseds_psf.md:96-97 | 656 records from 15 creeks, rivers and lakes, which the log names | CSV; log | true |
| 36 | nuseds_psf.md:97-98 | the code stops where DFO's two files disagree on a unit | collation script, the check after the census join | true |
| 37 | nuseds_psf.md:99 | 339 absent records dated 2025 and 228 earlier | CSV | true |
| 38 | nuseds_psf.md:106-107 | Fraser coho: 8,514 same, 123 moved, 1 changed, 6 removed, 4 another unit, 10 never numbered | log; the four changed classes recounted; sum 8,658 | true |
| 39 | nuseds_psf.md:107 | 69 of the moves fill a blank unit, more than half | log | true |
| 40 | nuseds_psf.md:129-135 | the join table, 25 cells, with its "none" column | log | true |
| 41 | nuseds_psf.md:134 | 253 pink records join to a unit with none | raw sets: all `PKO-2` | true |
| 42 | nuseds_psf.md:141-142 | a COSEWIC status for 65 of 431 units | crosswalk | true |
| 43 | nuseds_psf.md:141-142 | as of early 2023; a blank is not a finding | findings.md; the crosswalk's assessment years run 2016 to 2021 | consistent; date from findings.md |
| 44 | test-nuseds-psf.R:15 | the five actions | CSV | true |
| 45 | test-nuseds-psf.R:27 | unknown reason exactly on `absent` and `unit_differs` | CSV | true |
| 46 | test-nuseds-psf.R:36 | no `unit_differs` row has moved population or place | CSV | true |

The lines round 3's fixes changed in `planning/active/findings.md` and `progress.md` (4,245 moved, 656 apart) agree with the log.

### Table 2: round 3's false rows, re-checked (14, and row 48)

Copies were sought in the tree outside the planning archive and the logs. The old figures and phrases (4,901, 33,093, "compilations alone") now stand only in round 3's own findings file, as quotations.

| round 3 row | fact as it now stands | copies found | verdict |
|---|---|---|---|
| 4 | 102,123 records are in a series with no number in any year when the Foundation read it | nuseds_psf.md:16 and :49, findings.md, the script's check | corrected; copies agree |
| 6, 43, 45, 47 | 4,245 moved for a stated reason; 656 apart, reason unknown; 4,698 with a reason and 1,223 without | CLAUDE.md, NEWS.md, research/README.md, nuseds_psf.md, the script, the log, the test, findings.md, progress.md | corrected; copies agree |
| 18, 60 | a blank unit was filled in, from sources that include DFO's census sites and the units' mapped areas | nuseds_psf.md:75-76, the script's reason, the CSV | corrected; copies agree |
| 20, 22 | one series per unit at a place: one is merged or summed into the other, or dropped; the script lists the records of one chinook population only | nuseds_psf.md:77-80, the script's reason, the CSV | corrected; copies agree |
| 24 | a population at two places is corrected by name, and others are left | nuseds_psf.md:81-82, the script's reason | corrected; copies agree |
| 35 | pink: 32,840 join to one designatable unit, 253 to a unit with none | nuseds_psf.md:134, the log | corrected; copies agree |
| 39 | a COSEWIC status for 65 of the 431 units | nuseds_psf.md:141, the log | corrected; copies agree |
| 54 | the quality rating is of the upper Fraser coho records, not of the records that differ | NOTICE.md:54-56 | corrected; one copy |
| 67 | two groups with no survey behind them | coho_upper_fraser.md:25 | corrected; agrees with the file's verdicts |
| 48 | how each species joins (followed F6) | research/README.md:15, nuseds_psf.md:129-135, the log | corrected |

### Table 3: `data/nuseds_psf_changes.csv` by action, reason and source (29 groups, 5,921 records)

Line numbers are the collation script's.

| # | action | reason (short) | line | records | does it hold for all? |
|---|---|---|---|---|---|
| 1 | absent | unknown | none | 567 | yes: 339 in 2025, 228 earlier |
| 2 | changed | two series of one unit at one place | 2953 | 56 | yes: the Foundation's estimate exceeds the record's own, or fills a blank, on all 56 |
| 3 | moved | no unit in DFO's record: filled in | 2896 | 3,820 | yes: none also changes population or place |
| 4 | moved | moved to the other run of the same river | 4434 | 1 | yes: 45165 to 45164 |
| 5 | moved | place recorded under two ids | 1353 | 8 | yes: one old place id, one new |
| 6 | moved | population at two places | 3202 | 24 | yes |
| 7 | moved | population at two places | 3742 | 1 | yes |
| 8 | moved | population at two places | 3910 | 5 | yes |
| 9 | moved | population at two places | 3974 | 30 | yes |
| 10 | moved | population at two places | 4067 | 65 | yes |
| 11 | moved | population at two places, repeats dropped | 3862 | 2 | yes |
| 12 | moved | name does not match the place | 4025 | 1 | yes: 44577 to 44599 |
| 13 | moved | to 1994, to another population and place | 4396 | 10 | yes: 1985 to 1994 |
| 14 | moved | to 1994, later years removed | 4275 | 10 | yes: none after 1994 |
| 15 | moved | merged, then moved to another place | 2953 | 6 | yes: coho 46602 to 46632, then place 2746 to 261 |
| 16 | moved | two series of one unit at one place | 2953 | 231 | yes: own place kept, unit equal wherever ours names one |
| 17 | moved | two series of one unit at one place | 3102 | 31 | yes: the one chinook population |
| 18 | removed | one estimate conflicts | 3212 | 2 | yes for the series: one estimate, and one record with no number |
| 19 | removed | one estimate conflicts | 3945 | 1 | yes |
| 20 | removed | no number; the merged series has the year | 3277 | 10 | yes: all without a number, and the year is there |
| 21 | removed | no number; the merged series has the year | 3834 | 2 | yes, as above |
| 22 | removed | population at two places, repeats dropped | 3862 | 7 | yes |
| 23 | removed | repeats another population's series | 4151 | 5 | yes: equal in every year |
| 24 | removed | repeats the same population's series elsewhere | 3883 | 5 | yes: equal in every year |
| 25 | removed | replaced by the series moved here | 4398 | 7 | yes: 7 years, each filled by the incoming series |
| 26 | removed | later years removed | 4275 | 2 | yes: both after 1994 |
| 27 | removed | two series of one unit at one place | 2953 | 351 | yes: the record's series is gone and another of its species is kept there |
| 28 | removed | two series of one unit at one place | 3102 | 5 | yes: the one chinook population |
| 29 | unit_differs | unknown | none | 656 | yes: same population and place, both units given, all differ |

### Table 4: the arms of every `case_when` the comparison writes a label from (3 calls)

| call | last arm | what reaches it | verdict |
|---|---|---|---|
| `half`, :151 | "odd" | pink in odd years; other species leave at the first arm | fits |
| `class`, :186 | "same" | records with no change of population, place or unit, no combined estimate and no count that differs | fits |
| `class`, :190-191 | "absent", "moved" | both are re-labelled below by reason, and the check at :238-240 stops on any left over | fits |
| `joined`, :357 | "one designatable unit" | units with exactly one number in the crosswalk; none, several, unlisted and blank leave earlier | fits |

`data-raw/coho_upper_fraser_records.R` has no `case_when`.

### Table 5: what round 3 could not check (7 rows)

| round 3 row | claim | checked against | verdict |
|---|---|---|---|
| 12 | the older NuSEDS release is no longer listed | findings.md, read 2026-12-22 | supported |
| 62 | the published 2025 report's reading of the eDNA | findings.md, the eDNA facts | supported |
| 70 | the lab's four-droplet rule | findings.md; the records script's header | supported |
| 71 | the recovery strategy's quote and page | findings.md; task_plan.md records the quote gate as passed | supported; PDF not opened here |
| 75 | the inventory's years with no coho | findings.md, appendices 3-3 and 3-4 | supported |
| 79 | 2026 samples wait on the lab | issue #505 | supported by the issue; the results are not in |
| 82 | 370 of the Nazko River's 371 named stream lines lie in one group | the archived round 3 of #284, which counted 370 and 1 in the database | supported; no database here |

**Private text.** The branch's added lines, the two data files left out, were searched for home, temporary and per-user paths, network addresses and names, database ports, credentials and e-mail addresses. Nothing was found.

## Clean
No issues found.
