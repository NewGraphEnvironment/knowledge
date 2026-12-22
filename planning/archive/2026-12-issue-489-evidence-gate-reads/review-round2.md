## Checklist read

- `index`: the start from the file (the output was cut), the rest as the same headings and first sentences in `CLAUDE.md`.
- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under Mechanisms (table rows skipped), "Extracted PDF text carries
  corrupted glyphs, and a tolerant parser turns them into wrong numbers" and "Documentation Staleness"; 23 of 39 not read.
- `code-check-r.md`: "Tests that silently do not run"; "`strsplit()` drops a trailing empty field, so a trailing separator
  vanishes"; "`paste()` with a zero-length argument returns length ONE, not zero"; "`system2(stdout = TRUE)` warns on a
  non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "Long non-ASCII text makes base R
  extraction crawl"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "`ifelse()` with an
  all-NA test returns a logical vector, whatever `yes` and `no` are"; "`\<` and `\>` are word boundaries in R's default
  regex, not escaped `<` and `>`"; "A `skip_if_not()` skips only its own `test_that()` block"; "`nzchar(NA)` is TRUE —
  non-empty checks silently pass NA"; "testthat 3e `expect_message()` returns the condition, not the expression's value";
  the other headings not read.
- `code-check-shell.md`, `code-check-spatial.md`: none (no shell or spatial code in the diff).

index, diff and changed files read from file

## What each changed check computes, against what it stands for

| check | answers from | stands for | not covered |
|---|---|---|---|
| `.knw_hyphen_restore()`, which hyphens go back | box text: a line of text ending in a hyphen, the next line starting with a digit or "." and a digit | the text reads as the page prints it | a number written as a fraction sign: "1-" / "½" stays "1½", so "Neither makes a false number" in the header has that one exception. No cited PDF has the case, so it is not a finding |
| the same, a hyphen alone on its line | the box line, which is not always the printed line | an axis tick or an empty cell | a range dash set apart by wide spacing would be missed if the default dropped it. After the restore, 1,065 line-end hyphens before a number are still missing, every one alone on its box line. 35 share the number's baseline; the prose-like ones and those I opened are empty cells or figure marks |
| the same, a hyphen that ends a page | the default text | the same | nothing: the one real range broken over a page ("835-" / "848") keeps its hyphen in the default output |
| alignment | equality of the characters that are neither space nor dash | the same page in both outputs | nothing: no page emptied |
| `.knw_zot_pdf_held()` | file on disk, hash, `syncState` | the item has a PDF | only what its header states; the rule equals `R/zot_check_files.R`'s stub rule |
| `QUOTED_DEFAULT` | a typed list | the research files that quote sources | nothing new |

## Clean

No issues found.

What was run, over the 204 PDFs the evidence, registry and research quotes cite:

- 1,519 hyphens go back in 152 files, no page is emptied, and the restored text differs from the default by hyphens only.
- Each place was listed with its line, the next line and their positions, and the list read. Where the number belongs to
  another block (a page number, a footnote, the next column) the hyphen before it is still one the page prints in that
  order, usually a broken word's. It makes no quote fail: the matcher refuses a quote that starts at a number only when
  the hyphen itself follows a number.
- `scripts/0280-literature-verify.R` on data rows 763 to 765 and 937, one registry row and the thermal file: all
  verified, and the thermal file's 7 lines are byte-identical to the committed research log's.
- The committed evidence and registry logs are byte-identical to 2026-12-15's; the research log has 702 quotes in 20
  files, all verified.
- The new test file: 38 expectations, none failed or skipped, the same under a C locale.
- `data-raw/bayesian_alignment_check.R`, the other script that checks quotes against a PDF, reads `-layout`, which keeps
  the hyphen, so it does not share the defect.

The full gate was not rerun.
