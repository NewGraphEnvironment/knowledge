## Checklist read

- `index`: in full.
- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under Mechanisms (table rows skipped), "Extracted PDF text carries
  corrupted glyphs, and a tolerant parser turns them into wrong numbers" and "Documentation Staleness"; 23 of 39 not read.
- `code-check-r.md`: "Tests that silently do not run"; "`strsplit()` drops a trailing empty field, so a trailing separator
  vanishes"; "`paste()` with a zero-length argument returns length ONE, not zero"; "`system2(stdout = TRUE)` warns on a
  non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "Long non-ASCII text makes base R
  extraction crawl"; "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"; "`deparse()`
  re-encodes non-ASCII, so it answers about itself rather than the file"; "A `pkg::` call in a test passes
  `devtools::test()` and fails `R CMD check` if `pkg` is undeclared"; "A `skip_if_not()` skips only its own `test_that()`
  block"; "Copy a live SQLite database with its `-wal`"; "testthat 3e `expect_message()` returns the condition, not the
  expression's value"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "`ifelse()` with an
  all-NA test returns a logical vector, whatever `yes` and `no` are"; "`unlist()` prefixes a `split()` group's name, so
  reassembling by name silently yields all-NA"; "A database driver's value is not a base R type — and it fails twice";
  "`\<` and `\>` are word boundaries in R's default regex, not escaped `<` and `>`"; 120 of 136 not read.
- `code-check-shell.md`: "Assert capabilities, not versions — a tool upgrade can remove one silently"; 76 of 77 not read.
- `code-check-spatial.md`: none; 101 of 101 not read (no spatial code in the diff).

index, diff and changed files read from file

## What each changed check computes, against what it stands for

| check | answers from | stands for | not covered, and not stated |
|---|---|---|---|
| `.knw_range_restore()`, where a hyphen goes back | digit, hyphen, line break, digit in the box text | "a quote reads as the page prints it"; no joined or false number | a minus sign that ends a line, and a second number that starts with a decimal point (findings 1 and 2) |
| `.knw_range_restore()`, alignment | equality of the characters that are not spaces or dashes | the two outputs hold the same page | nothing found: equal on all 15,859 pages of the 203 cited PDFs |
| page count | form feeds against `<page>` lines | the same pages | nothing found |
| `.knw_pdftotext()` | exit status | the PDF was read | nothing found; a failure now stops the gate, as documented |
| `.knw_zot_pdf_held()` | file on disk, hash, `syncState` | the item has a PDF | only what its header states |
| `QUOTED_DEFAULT` | a typed list of files | the research files that quote sources | nothing new; the thermal file's 7 passages verify and their log lines match HEAD |

## Findings

- **[severity: bug]** R/literature_verify.R:59 (`split_range`), and the claim at R/literature_verify.R:12-13 — a minus sign
  that ends a line is still dropped, so the gate passes a quote with the sign lost and fails the correct one. The pattern
  needs a digit before the hyphen. Where a page prints "as low as -" and, on the next line, "40°C", the text stays "as
  low as 40°C". The header lists what is left alone as a word's hyphen and one after a unit, "which makes no false
  number"; a lost sign is neither, and it does make one. This is prose in PDFs the tables cite, not a made-up case.
  Run through `scripts/0280-literature-verify.R` at HEAD with a scratch `QUOTED=` file:

  | quote | status |
  |---|---|
  | "withstand cold temperatures as low as 40°C, making them suitable" (house2021Interdisciplinaryapproaches) | `verified_text`, PDF page 51 |
  | "withstand cold temperatures as low as -40°C, making them suitable" (the same) | `quote_not_found` |
  | "slope of scaled ER regression = 14.2%" (arbeider_etal2020InteriorFraser) | `verified_text`, PDF page 104 |
  | "slope of scaled ER regression = -14.2%" (the same) | `quote_not_found` |

  The box text shows the same break in at least three more cited PDFs: `PINE__56963.pdf` ("t = -" / "2.17"),
  `wilson2021.pdf` ("at -" / "20°C") and `Fs41-31-105-eng.pdf` ("Bo =-" / "0.007"). No committed quote is affected: I
  re-matched the 1,572 `text` quotes with a hyphen restored after any character before a number, and none changed.
  The matter is the next temperature, slope or coefficient quoted. The box text already holds the hyphen, so the same
  placement can put it back. `CLAUDE.md` ("quote a range as the page prints it") does not warn of it either.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers"

- **[severity: fragile]** R/literature_verify.R:59 — a range whose second number starts with a decimal point still joins
  into one false number, the #475 defect itself. The lookahead `(?=[0-9])` misses `.5`. A one-page PDF printing "depths of
  0-" / ".5 ft" reads "depths of 0.5 ft" from `.knw_pdf_text()`, so the joined number would pass and "0-.5 ft" fail. In
  the cited PDFs it occurs only in figures: `decker_hagen_the_distribution_...pdf` page 85, where "0-" / ".1" to "0-" /
  ".8" read "0.1" to "0.8", and the Toboggan Creek overwintering study's page 112, where "4-" / ".0" reads "4.0". No
  committed quote is affected (the same 1,572-quote check). Old US reports write depths and velocities this way.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "A fixture that cannot reach the failure mode"

- **[severity: fragile]** R/literature_verify.R:8-10 — the header contradicts itself, and its second half is false. It says
  `-bbox-layout` prints "the same characters in the same order", then that it is not read in place of the default because
  it "orders the cells of some tables differently". With spaces and dashes removed, the two outputs are equal on all
  15,859 pages of the 203 cited PDFs, so no table's cells are ordered differently; the alignment depends on that. The
  difference is where words are split or spaced. A maintainer who believes the comment would expect table pages to be
  emptied.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** NEWS.md:3 — "Of the 783 quotes it reads that way, one was wrong" gives the wrong population. 783
  is the evidence table's `text` rows alone. The gate reads 1,572 quotes that way: those, 117 registry quotes and 672
  research quotes (counted from the three 2026-12-21 logs). `planning/active/findings.md` has the 1,572. Say "of the 783
  `text` rows of the evidence table", or use the whole count.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: security]** planning/active/progress.md:14 and :18 — two home-directory paths, in the pasted resume block.
  `CLAUDE.md` says `planning/` carries no home paths from 2026-10-16, and the repo's own check,
  `python3 -I data-raw/public_sweep.py tree`, reports exactly these two lines as `local_path`. They name a folder layout,
  not a credential.
  - **Rule:** code-check-shell.md "Paths"

## Checked and found sound

- The evidence and registry logs are byte-identical to 2026-12-15's; the research log has 702 quotes in 20 files, all
  verified; data row 937 is `verified_text` on PDF page 76.
- The new test file: 9 blocks, 29 expectations, none failed or skipped. `tools:::.check_packages_used_in_tests()` is
  silent, and both new files are ASCII.
- `research/thermal_requirements.md`'s 296 rows match the table's count at HEAD.
- 1,143 hyphens restored and no page emptied over the cited PDFs, as `findings.md` says.

## What was done

- 1 and 2: fixed by one rule in place of the digit-hyphen-digit one: a hyphen that ends a line of text goes back where a
  number starts the next line. The first form also took a hyphen alone on its line, and the full gate run then failed
  data rows 763 to 765 (axis ticks), so such a hyphen is left out. Tests added for each.
- 3 and 4: the header and the NEWS bullet reworded.
- 5: accepted. The planning tool writes that resume block, in the `~` form, and the archived plans carry the same line.
