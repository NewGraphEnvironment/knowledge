## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under Mechanisms (table rows skipped), "Extracted PDF text carries
  corrupted glyphs, and a tolerant parser turns them into wrong numbers" and "Documentation Staleness"; 23 of 39 not read.
- `code-check-r.md`: "`strsplit()` drops a trailing empty field, so a trailing separator vanishes"; "`system2(stdout =
  TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "Long non-ASCII
  text makes base R extraction crawl"; "Tests that silently do not run"; "`paste()` with a zero-length argument returns
  length ONE, not zero"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "`ifelse()` with
  an all-NA test returns a logical vector, whatever `yes` and `no` are"; "`\<` and `\>` are word boundaries in R's default
  regex, not escaped `<` and `>`"; "A `skip_if_not()` skips only its own `test_that()` block"; "Copy a live SQLite
  database with its `-wal`"; "testthat 3e `expect_message()` returns the condition, not the expression's value"; the
  other headings not read.
- `code-check-shell.md`, `code-check-spatial.md`: none (no shell or spatial code in the diff).

index, diff and changed files read from file (the start of the index from the file, the rest as the same lines in
`CLAUDE.md`)

## What each changed check computes, against what it stands for

| check | answers from | stands for | not covered, and not stated |
|---|---|---|---|
| `.knw_hyphen_restore()`, which hyphens go back | box text: a line of text ending in a hyphen, the next line starting with a digit or "." and a digit | numbers read as the page prints them | nothing found. After the restore, every hyphen still missing before a number is alone on its line |
| the same, before a letter or another sign | left out | no false number | nothing: every remaining place with a digit or "%" before the hyphen was listed, and none reads as a false number; no fraction sign among them, as the header says |
| alignment | equality of the characters that are neither space nor dash | the same page in both outputs | nothing: no page emptied |
| page count | form feeds against `<page>` lines | the same pages | nothing |
| `.knw_pdftotext()` | exit status | the PDF was read | nothing |
| `.knw_zot_pdf_held()` | file on disk, hash, `syncState` | the item has a PDF | only what its header states |
| `QUOTED_DEFAULT` | a typed list | the research files that quote sources | nothing new |

## Findings

- **[severity: fragile]** NEWS.md:3 — "One quote in the tables and research files had been written without its hyphen"
  is false as a count over the tables. It holds only for a hyphen before a number. Seven other `text` quotes in
  `data/literature_evidence.csv` still lack a hyphen `pdftotext` dropped at a line's end, before a letter: data row 111
  ("fourthorder"), rows 194, 195, 199 and 200 ("fielddetermined"), and rows 888 and 1274 ("young-ofthe-year"). The page
  has "fourth-" / "order", "field-" / "determined" and "young-of-" / "the-year". Found by locating each `text` quote of
  the evidence table and the research files in the `-bbox-layout` text and listing the words it joins over a line-end
  hyphen. The code leaves these on purpose and says so, so only the sentence is wrong: a reader would take it that no
  quote in the tables is missing a hyphen now. "One quote had been written without the hyphen before its number" is what
  was measured. This bullet was reworded once already, after round 1, for the wrong population of another count; the
  mechanism is the same, a count made over one set (numbers) and stated over a wider one. `findings.md` and
  `task_plan.md` state it correctly.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and found sound

- Over 203 of the 204 cited PDFs (one file name was not matched by my listing): 15,859 pages, 1,517 hyphens put back in
  151 files, no page emptied, no dash in the restored text that the box text lacks. This agrees with 1,519 in 152.
- Before and after on the cited PDFs: "36%" to "3-6%", "as low as 40" to "as low as -40", "= 14.2%" to "= -14.2%",
  "10 12.5" to "10 -12.5", and "1220%" to "12-20%" (data row 1168, whose note describes the raw text layer and stays true).
- `scripts/0280-literature-verify.R` on data rows 937, 763, 765 and 1027 and the thermal file: all verified, the thermal
  file's 7 passages among them (6 `text`, 1 `ocr`).
- The committed logs: evidence and registry byte-identical to 2026-12-15's; 1,304 rows split 783, 337, 117, 7 and 60 as
  `findings.md` says; 702 research quotes in 20 files, all verified.
- The new test file: 10 blocks, 38 expectations, none failed or skipped. `lintr` is clean on `R/literature_verify.R`.
- The attachment rule equals the stub rule in `R/zot_check_files.R` and `research/zotero_database.md`.
- The public sweep reports only the two accepted lines of `progress.md`.

The full gate was not rerun.

## What was done

The NEWS sentence is cut, not reworded a second time; `findings.md` lists the seven rows, which stay as they are.
