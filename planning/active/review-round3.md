# Review round 3 (#510)

## Checklist read
- code-check-python.md: in full.
- code-check.md: the prose of all 14 sections under "Mechanisms" and the section's opening, each to its first 2,600
  characters (table rows skipped; 11 of the 14 run longer), plus "Documentation Staleness", "An ordered dispatch makes
  severity ordering load-bearing, and nothing enforces it", "An assertion that matches an interpolated value cannot see the
  claim around it" and "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers"
  (same limit); the other headings by index line only.
- code-check-r.md: 10 headings read, each to its first 1,800 characters: "Tests that silently do not run", "testthat counts
  an uncaught error under `error`, not `failed`", "A `skip_if_not()` skips only its own `test_that()` block", "`$` on a list
  partial-matches, so a longer sibling key answers for a missing one", "`nzchar(NA)` is TRUE", "`paste()` with a zero-length
  argument returns length ONE, not zero", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package",
  "`match()` treats NA as a matchable VALUE", "`system2(stdout = TRUE)` warns on a non-zero exit" and "Copy a live SQLite
  database with its `-wal`"; the others by index line or heading only.
- code-check-shell.md: 2 headings read, "BSD vs GNU sed/grep portability" (first 1,800 characters) and "An Actions `run:`
  step with no `shell:` has no `pipefail`"; the others by heading only.
- code-check-spatial.md: none read; the diff uses no spatial tool.
- index, diff and changed files read from file

## Mechanism
The shared assumption: a sentence about a set (every state, every window, all the notes, each mode) was written from the
member the author had in view, a sibling line, or the source's own opening words, and not from a walk over the set. A wrong
scope then sits beside a correct example. Every place in the diff it reaches, with what the check gave:

| place | claim | check |
|---|---|---|
| `R/literature_verify.R` states | six `syncState` values, five states | each value from 0 to 5 and NA is named in the comment or falls to a stated default; the test holds 0 to 5 and NA; holds |
| same, `.knw_zot_pdf_status()` | "not found" only when every file was read | order out of date, to download, gone, current, stub; a stub beside a current file reads `quote_not_found`; holds |
| `0280` header, `scripts/README.md`, `CLAUDE.md` on the three statuses | when each is given | agree with the helper and with `resolve()`; abstract rows return before it; holds |
| `0280` "non-zero" comment, `zero = 0` | states a 0 | 13 quotes hold "zero", 32 rows hold a 0 value, none both; holds |
| `NEWS.md` "four values" (inside round 1's fix) | credited to Brett, not in his paper | rows 595, 599, 610 and 646, of the seven rows that cite him; row 630's 26.0 is explained against his Table IV; holds |
| `NEWS.md`, the rest | statuses, rows 1308 to 1310, the lower limit filled, the sweep | holds |
| `scripts/README.md`, `window_low_flow.R` (inside round 1's and round 2's fixes) | windows with both ends, three measures, two against normal, three outputs, needs, refusals, order | each clause against the script: the half-window drop, `normal_mean` and `normal_min7` only, the three `write.csv()` calls, the `git status` paths, and the next script's input; holds |
| `data-raw/public_sweep.py` usage (inside round 1's and round 2's fixes) | what each mode reads, its time, when to run it | against `tree()`, `commits()`, `github()`, `history()` and `main()`; `tree` 15 s, `history` 42 s here; `github`'s minutes are #487's own figure; holds |
| `CLAUDE.md`, the sweep; `data-raw/README.md`, the same facts, not in the diff | seconds, and over nine minutes; what each mode reads | same; the two agree with the usage text; holds |
| `research/flow_requirements.md` (inside round 1's fix) | 1,310 rows, 429 of them flow rows, 21 `none`, 38 later rows, last changed | recounted from the table and the log; the only flow rows changed are 865 and 866; holds |
| `research/thermal_requirements.md` | 300 of 1,310; five rows added; every temperature cell has a value; the row ranges | recounted: 220 + 40 + 26 + 14; no temperature row outside the ranges it names; all 30 cells have a value; holds |
| `research/coho_spawning.md` | one river's average dates; Sandercock cites the report for BC | page image of p. 60, and the sentence the diff removed; holds |
| notes of 595, 599, 603, 610, 630, 634, 646 | every egg, young fish only, no such value, most tolerant of the five | page images of pp. 272, 304, 305, 306, 316 and 322; 599 by a search of the text layer too; holds |
| notes of 604 to 606 and 648 | 28.21, 29.13, 29.23, no 27, paper not held | the item's abstract in a copy of the library's database; holds |
| notes of 672, 865 and 866 | what the search found then; 9 of 13 against 8 | page image of p. 7, and `research/segment_low_flow.md`; holds |
| notes of 194, 195, 199, 200, 1274 | the hyphen ends a line on the page | page images, below; holds |
| the workflow's comments | two PDF tests skip in the check; runner pinned as the shared one's | two `skip_if()` on `pdftotext`; the shared workflow's default is the same runner; holds |

## Clean
No issues found.

## Checked and held
- Burnett et al. 2007 p. 69 (PDF page 4), on the page image: "for the field-" ends its line and "determined constrained
  class (median = 5.06)" starts the next, as the notes of rows 194, 195, 199 and 200 say; the signs print as ≤5.06 and
  ≥8.87. Mathias et al. 1998 p. 30 (PDF page 35): "young-of-" ends its line and "the-year juveniles" starts the next, the
  second hyphen, as row 1274's note says.
- Brett 1952: Table XI (spring 25.1 at 24 and 20, 25.0, 24.3, 21.5; coho 25.0 ± 0.2 at 23 and 20), Table XII (coho 6.4, 4.5,
  3.5, 1.7, 0.2; spring 7.4, 4.5, 2.5, 0.8, none), Table IV (coho at 20 °C: 2,630 minutes at 26.0, 420 at 26.5), and the
  quotes, pages and codes of rows 1308 to 1310.
- Bjornn & Reiser 1991 Table 4.8 (p. 113), on the page image: coho 1.7 and 26.0, chinook 0.8 and 26.2, with footnotes of
  10 °C and 5,500 minutes, and 20 °C and 1,000 minutes.
- Fraser et al. 1983 p. 60 (the three dates, 106 days, the fence) and Table 31 (p. 63).
- Reiser and Bjornn 1979 is not in the group library, by citation key; every PDF there is at `syncState` 2 today.
- The committed logs: 1,310 rows and 703 research quotes, no failing status. The table and the research files' quotes have
  not changed since that run; only a header and code for a state no PDF is in have.
- Run here: `test-literature_verify.R` as the CI job runs it (12 tests, none failed, erred or skipped); `ONLY=research` on
  `coho_spawning.md` and `thermal_requirements.md` (44 quotes, all verified). The branch's CI run passed both jobs, at a
  commit before the state 5 change.
- Sweep: `tree` and `commits`, no hits; the diff's added lines, the files the tree scan skips or part-reads included, by a
  second search (searched: host names, home and scratch paths, credential words, database ports, file-share names,
  password-manager references): only the words of the earlier reviews' own lists of kinds.
- Not run: the whole gate, the whole suite, the sweep's `github` mode.
