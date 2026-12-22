## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under Mechanisms (table rows skipped), "Documentation Staleness" and
  "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers"; 23 of 39 not read.
- `code-check-r.md`: "`strsplit()` drops a trailing empty field, so a trailing separator vanishes"; "`system2(stdout =
  TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "Long non-ASCII
  text makes base R extraction crawl"; "`paste()` with a zero-length argument returns length ONE, not zero"; "`match()`
  treats NA as a matchable VALUE, so two unknowns join to each other"; "`ifelse()` with an all-NA test returns a logical
  vector, whatever `yes` and `no` are"; "`\<` and `\>` are word boundaries in R's default regex, not escaped `<` and
  `>`"; "Copy a live SQLite database with its `-wal`"; "`expect_message(expr, regexp)` checks only the FIRST condition,
  so a progress line hides the message under test"; "A `skip_if_not()` skips only its own `test_that()` block";
  "testthat 3e `expect_message()` returns the condition, not the expression's value"; "Tests that silently do not run";
  "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"; "A database driver's value is not a
  base R type — and it fails twice"; "Cross-function consistency for label/string normalization"; "`unlist()` prefixes a
  `split()` group's name, so reassembling by name silently yields all-NA"; "A `pkg::` call in a test passes
  `devtools::test()` and fails `R CMD check` if `pkg` is undeclared"; "`deparse()` re-encodes non-ASCII, so it answers
  about itself rather than the file"; "R's `yaml` returns a mixed int/float sequence as a list, not a numeric vector";
  "testthat counts an uncaught error under `error`, not `failed`" (long sections read to their first 2,600 characters);
  the other headings not read.
- `code-check-shell.md`, `code-check-spatial.md`: none (no shell or spatial code in the diff; neither names pdftotext).

index, diff and changed files read from file

## Claims enumerated

Evidence, by letter:

- **F** one full gate run at HEAD: exit 0, its three logs byte-identical to the committed 2026-12-21 ones.
- **C** all 204 PDFs the quotes cite, read both ways and restored: 15,875 pages.
- **B** the gate at 87d7d538 and at HEAD on the same stub rows and quotes, with a hashless attachment row added to an
  abstract row's item in a scratch copy of each script.
- **P** small PDFs written with the test file's `pdf_of()` and read in each `pdftotext` mode.
- **T** the test file: 10 blocks, 38 expectations, no failure, error or skip.
- **L** the committed logs, counted. **S** the source line itself.

| # | where | claim | evidence | verdict |
|---|---|---|---|---|
| 1 | `CLAUDE.md`:585 | a `text` quote is matched on `pdftotext`'s reading order | S: `pdf_pages()` takes `.knw_pdf_text()` | true |
| 2 | `CLAUDE.md`:586 | the hyphens it drops at a line's end are put back where a number starts the next line | C, P | true |
| 3 | `CLAUDE.md`:586 | "3-" and "6%" had read "36%" | B, P | true |
| 4 | `CLAUDE.md`:587 | so quote a range or a negative number as the page prints it, not as plain `pdftotext` does | B: the page's form passes, the plain form fails, for a range and for a minus sign | true |
| 5 | `CLAUDE.md`:588 | the gate cannot see a row that says the wrong thing around a true quote | S (sentence moved, unchanged in meaning) | true |
| 6 | `CLAUDE.md`:632 | `0280` refuses an abstract row once the item has a PDF, one still to download included | B: `abstract_but_pdf_held` at `syncState` 1 | true |
| 7 | `NEWS.md`:3 | the gate reads a range or a minus sign broken across a line as the page prints it | B, C | true |
| 8 | `NEWS.md`:3 | `pdftotext` drops a hyphen that ends a line | P, C | true |
| 9 | `NEWS.md`:3 | the joined number passed the gate and the range failed | B at 87d7d538 | true |
| 10 | `NEWS.md`:3 | the hyphen is now put back where a number starts the next line | C | true |
| 11 | `NEWS.md`:3 | data row 937 now reads "10 - 12.5 cm/s", as its page does | the box text of PDF page 76: "between 10 -", "12.5 cm/s" | true |
| 12 | `NEWS.md`:3 | its values unchanged | the diff of that one line | true |
| 13 | `NEWS.md`:3 | the gate refuses an abstract-only row whose paper is still to download | B | true |
| 14 | `NEWS.md`:3 | it checks the thermal file's seven passages on every run | L: 7 rows (6 `text`, 1 `ocr`), all verified; S: the default list | true |
| 15 | `R/literature_verify.R`:1-2 | the file holds the PDF text reading and the PDF-held reading | S | true |
| 16 | :2 | the matcher stays in the script | S | true |
| 17 | :2-3 | the functions sit here so the test file can reach them | S, T | true |
| 18 | :5 | the default output is the reading order a `text` quote is matched on | S | true |
| 19 | :5-6 | it drops a hyphen that ends a line, and joins the next line on where no space came before | P | true |
| 20 | :6-7 | "3-" / "6%" reads "36%" | P, B | true |
| 21 | :7 | "as low as -" / "40" reads "as low as 40" | P, B | true |
| 22 | :7-8 | the false number passed and the page's failed | B | true |
| 23 | :8-9 | `-bbox-layout` prints the same characters in the same order | C: spaces and dashes aside, 0 of 15,875 pages differ | true |
| 24 | :9 | and keeps the hyphen | P, C | true |
| 25 | :10 | it splits words elsewhere, at a superscript ("oC") | C: a number and "oC" stand together 187 times in the default text, 10 in the box text | true |
| 26 | :12 | only a hyphen that ends a line of text with a number, ".5" too, next is put back | S, P, T | true |
| 27 | :12-13 | before a letter it is a broken word's, or one like "10-" / "fold" | T, C | true |
| 28 | :13 | before any other sign, "3-" / "<6" reads "3<6" | T, P for "(" and "$" | true |
| 29 | :14 | neither makes a false number, unless the sign is a fraction's | P: "3-" / "-5" reads "3-5" and "0-" / ",5" reads "0,5" | **overstated** (Findings) |
| 30 | :14 | "1-" / the one-half sign reads as one and a half | the rule on that string | true |
| 31 | :14-15 | no PDF cited on 2026-12-21 has a fraction sign there | C: none | true |
| 32 | :15-16 | a hyphen alone on its line is an axis tick or an empty cell, not a sign | C: putting those back fails data rows 763 to 765 and no other evidence row | true |
| 33 | :18-19 | "-" goes last in a character class; first, it reads as a range | S; a class with "-" before another character failed to compile in my own probe | true |
| 34 | :23 | a failed `pdftotext` is an error | T | true |
| 35 | :23 | with no text, a quote would read as not found | S | true |
| 36 | :31-32 | one string per page, words joined by a space, a break after each line | T | true |
| 37 | :39 | `&amp;` decoded last keeps "&amp;lt;" as "&lt;" | T | true |
| 38 | :50-51 | what `pages` and `box` hold, and which hyphens go back | S, C | true |
| 39 | :51-52 | the two outputs share the characters that are neither space nor dash | C: all 15,875 pages | true |
| 40 | :52-53 | the hyphen goes just before the number, unless a dash is there | T | true |
| 41 | :53-54 | a page that cannot be aligned is emptied and named | T; C: none was | true |
| 42 | :78 | the gate deletes a soft hyphen | S: `clean()` | true |
| 43 | :86 | pages end in "\f", as `pdftotext` ends them | T, P | true |
| 44 | :94-96 | Zotero writes `storageHash` only on a download or an upload here | `research/zotero_database.md`, `R/zot_check_files.R` | true, on their reading |
| 45 | :96-97 | a hashless row is a stub only at 0 or 2, as in `R/zot_check_files.R` | S: the same two values there | true |
| 46 | :97 | any other state, a missing one too, counts as held | T | true |
| 47 | :99-100 | a row synced before its file is registered reads as a stub | `research/zotero_database.md`, last sentence of its section | true |
| 48 | `data/literature_evidence.csv`:938 | the quote, "between 10 - 12.5 cm/s (Griffith 1972)" | F, page text | true |
| 49 | the same, note | Table 52 gives the same span | page text: "10-12.5 cm/s" | true |
| 50 | `inst/NOTICE.md`:94-95 | the segment flow and thermal files quote passages | L: 4 and 7 rows | true |
| 51 | `research/README.md`:24 | the thermal file's passages are checked by `0280` | L, S | true |
| 52 | `research/thermal_requirements.md`:11-12 | `0280` passed all 296 rows, in the 2026-12-21 log | L: 278 verified and 18 `none` rows, none failing | true |
| 53 | the same, :12-13 | it checks this file's passages on every run since 2026-12-21, in the research log | L, S | true |
| 54 | `research/zotero_database.md`:86-87 | `0280` reads a hashless row at 0 or 2 as no PDF for an abstract-only row | S, B at `syncState` 2 | true |
| 55 | `scripts/0280-literature-verify.R`:23-25 | the text is the reading order with the hyphens put back | S, C | true |
| 56 | the same, :32-34 | an item with a PDF, one still to download included, fails the abstract row | B | true |
| 57 | the same, :180-181 | a PDF not yet here is still a PDF | S, B | true |
| 58 | the same, :181-183 | a hash is written once the file is here; `syncState` tells the two hashless kinds apart | as 44 and 45 | true |
| 59 | the same, :245-246 | a dropped hyphen before a number is already back in the text | C | true |
| 60 | the same, :246 | `-layout` and an OCR keep theirs | P; 185 OCR lines end in a digit and a hyphen | true |
| 61 | `scripts/README.md`:790-791 | how a text quote is read | as 2 | true |
| 62 | `scripts/README.md`:793 | an abstract-only row fails once its item has a PDF, one still to download included | B | true |
| 63 | test file:1 | each case is one page of default text and one of box lines | S | true |
| 64 | test :4 | a hyphen dropped between two digits is put back | T | true |
| 65 | test :8 | a space before the hyphen leaves two numbers | P | true |
| 66 | test :10 | a dash or a soft hyphen that ends the line is the same range | T | true |
| 67 | test :15 | each place is found among several, and for one number after another | T | true |
| 68 | test :18 | the same digits printed as one number stay one | T, P | true |
| 69 | test :22 | a kept hyphen is not doubled; a soft hyphen is not taken for one | T | true |
| 70 | test :25 | deleting the soft hyphen would leave "3 6" | S: `clean()`, then the line break | true |
| 71 | test :29 | a sign, a unit or a word before, or a decimal point after, makes no difference | T | true |
| 72 | test :37-38 | alone on its line, before a letter or another sign, it is left out | T | true |
| 73 | test :48 | an unplaceable page is emptied and named, one with none is left alone | T | true |
| 74 | test :56 | the box output is read by page and line, entities decoded | T | true |
| 75 | test :67-68 | R's `pdf()` draws a hyphen as a minus sign, which is kept at a line's end | P, on a page made with that device | true |
| 76 | test :94 | a real page that breaks a range is read as it prints | T | true |
| 77 | test :110 | the pages keep their breaks, an empty one too | T | true |
| 78 | test :114 | a file `pdftotext` cannot read is an error naming it | T | true |
| 79 | test :121 | a row waiting for its file counts as held, a stub does not | T | true |

79 rows: 78 true, 1 overstated.

`planning/active/findings.md`, the two sections asked for:

| claim | evidence | verdict |
|---|---|---|
| the five-row table of both guards | B: all five rows the same | true |
| `.knw_pdf_text()` compared with the prototype on 114 PDFs | L: 114 PDFs hold the `text` and registry quotes; the comparison itself not redone | count true |
| about 40 s more than the default over them | 39.8 s against 12.6 s here, 27 s more | a timing, which moves with the machine's load; not a finding |
| the four-row before and after table ("now" and 87d7d538) | B: the same verdicts; the drafted rule's column follows from its pattern | true |
| data rows 763 to 765 failed under any hyphen before a number, on two pages | C: exactly those three; PDF pages 47 and 48 | true |
| 1,519 hyphens in 152 of 204 PDFs, no page emptied | C: the same | true |
| 1,143 in 130 under the drafted rule | C, with that pattern: the same | true |
| later full logs byte-identical to the first | F | true |
| `-bbox-layout` has the same characters in the same order | C | true |
| seven evidence quotes carry a word joined over a hyphen | C, with hyphens before letters put back: of the quotes that then differ, those seven are the ones that print a joined compound | true |

## Copies elsewhere

Each other place found that states a fact the branch changed.

| # | where | what it states | still true |
|---|---|---|---|
| 1 | `CLAUDE.md`, the layout's literature row | `literature_evidence.csv` holds verbatim quotes gated by `0280` | yes |
| 2 | `CLAUDE.md`, Zotero section | a stub is no hash and `syncState` 0 or 2; a hash alone does not tell a stub from a file still to come | yes, and `0280` now agrees |
| 3 | `CLAUDE.md`, end of the drafting section | `EVIDENCE=`, `REGISTRY=`, `QUOTED=` check a file alone; exit 1 on coverage | yes |
| 4 | `scripts/README.md`:229-231 | what `0280` verifies, and the files `QUOTED` lists | yes |
| 5 | `scripts/README.md`:804-809 | how a research file's passages are read | yes |
| 6 | `scripts/README.md`:759 | a replaced scan needs a `0280` run | yes |
| 7 | `research/thermal_requirements.md`:55 | the gate refuses an abstract row once the item has a PDF | yes |
| 8 | `research/habitat_literature.md`:25-26 | that file is not in `QUOTED_DEFAULT` | yes |
| 9 | the bull trout, grayling and coho files, `coho_upper_fraser.md`, `kokanee_sockeye.md` | each is listed in `QUOTED` | yes: all are in the research log |
| 10 | `research/README.md`, rows of the quoted files | every quote checked by `0280` | yes |
| 11 | `research/westslope_cutthroat_rearing_tuned.md`:19 | row 937 as 10–12.5 cm/s | yes |
| 12 | `R/literature.R`:18-20 and its `man/` page | what `text`, `table`, `ocr` and `abstract` mean | yes |
| 13 | `R/ip.R` and its `man/` page | `scripts/0280` checks the model link | yes |
| 14 | `R/zot_check_files.R`:9-18 | the same stub rule, for the store build | yes |
| 15 | `scripts/0270-habitat-collection-build.py`:33, 581, 586 | an abstract-only work is checked against its abstract | yes |
| 16 | `scripts/0275-zotero-attachments-tidy.py`:30 | a replaced file needs a `0280` run | yes |
| 17 | `data-raw/bayesian_alignment_check.R`:12-15 | it compares tokens as `0280` does, a line-end hyphen joined or kept | yes: it reads `-layout`, which keeps the hyphen |
| 18 | `data/literature_evidence.csv` data row 1168, note | the text layer reads "1220%" | yes, of the plain text; the quote elides it |
| 19 | `planning/backlog.md`, move 61 and its batch | the three defects as open | a record of the plan, true when written |
| 20 | `NEWS.md`, earlier releases | what `0280` checked at each | dated; true of their releases |

20 rows; `README.md` and the vignettes state none of these facts.

## Findings

- **[severity: fragile]** `R/literature_verify.R`:13-15 — the header says that leaving out a hyphen before a sign other
  than a number makes no false number "unless the sign is a fraction's". Two other signs make one: a minus and a
  decimal comma. Probed on pages written with the test file's `pdf_of()` and read by `.knw_pdf_text()`: "from 3-" /
  "-5 units" (3 to minus 5) comes out "from 3-5 units", the 5 without its minus, and "from 0-" / ",5 units" comes out
  "from 0,5 units". Through the script's own `text_pages()` and `find_quote()`, the quotes "flow was from 3-5 units"
  and "flow was from 0,5 units" are both found, so the gate would pass them, the case #475 is about. No committed quote
  is affected: over the 204 cited PDFs a digit and a hyphen meet a dash or a comma and a number on the next line in seven
  places, each read as the axis or label of a figure. The sentence was checked on the cited PDFs and written as a
  property of the rule, the mechanism of the earlier rounds. Naming the two signs beside the fraction's closes it. A
  wider pattern alone would not mend the minus case: the restore counts the minus already before the number as the
  hyphen and adds none.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers"

Otherwise the code held: no page of the cited PDFs was emptied, `lintr` and the package's non-ASCII check are clean on
`R/literature_verify.R`, `withr` is declared, and the page counts of the two outputs agree in every cited PDF.

## What was done

The header's claim about false numbers is cut; the three signs are named as examples of what can still read wrong. Only
the comment changed: the parsed code is identical before and after.
