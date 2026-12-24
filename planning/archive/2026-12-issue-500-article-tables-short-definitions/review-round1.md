# Code-check round 1 (#500)

## Checklist read

- code-check-python.md: in full (nothing in the diff is Python).
- code-check.md: the prose of all 14 H3 under "Mechanisms", without the table rows; and, under "Rules that stand alone",
  "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it" and "A link
  to a repo-hosted artifact must be *tracked*, not merely present". 22 other headings not read.
- code-check-r.md, 15 headings read, 122 not: "knitr and pandoc rewrite a caption", "`kable()` with no `format` writes a pipe
  table", "A `pkg::` call in a test passes `devtools::test()`", "Two repos pinning the same remote at different tags" (most
  of it), "Moving prose into a code chunk hides it", "Under `R CMD check`, tests run from a temp dir against the INSTALLED
  package", "A duplicate knitr chunk label fails the build", "pak Behavior", "Base name shadowing in formal args",
  "Cross-function consistency for label/string normalization", "Long non-ASCII text makes base R extraction crawl",
  "`expect_false(identical(x, y))` cannot fail", "`R CMD build` ships every top-level directory", "A `data-raw/` script
  must load the source tree" (most of it), "`data.frame()` recycles a scalar against a zero-length column".
- code-check-shell.md: "`git diff a..b` compares TIPS". 76 others not read; the diff adds no shell code.
- code-check-spatial.md: none of 103; the diff has no spatial code.

index, diff and changed files read from file (`CLAUDE.md` above its generated part, the two articles, `DESCRIPTION`,
`R/rule_short.R`, its test and the planning files; of `NEWS.md`, the new section and the two before it).

## Findings

- **[severity: fragile]** NEWS.md:3 — the example given for a definition's short form, "≥ 2 m wide, ≤ 25 %", is not a
  definition either table prints. Only bull trout spawning's tuned definition has 2 m and 25 %, and it reads "≥ 2 m wide,
  ≤ 25 %; or ≤ 25 % above a ≥ 1 m³/s river within 500 m". The example drops its river allowance, so the release note
  states a different definition from the published one. A whole one would do: "≥ 2 m wide, ≤ 5.49 %" (`link`'s for bull
  trout spawning) or "≥ 0.35 m³/s, ≤ 10.5 %" (bull trout rearing's tuned). In the same line, "now stand 509 px tall where
  they stood 821 px" holds only at the 1,300 px window it was measured in: at 390 px the same rows are 587 px, from
  3,161 px. The line does not name the window.
  - **Rule:** none

## Checked and found right

- The short form against the grammar: all 32 printed cells (14 and 18) say what the long sentence in the same cell of the
  page built from `main` says, and 7,826 grid rules (the floors, slopes, rivers and distances tried, with `link`'s own
  slopes) give 7,826 different short forms.
- The reading paragraph against the rules it describes, and its `stopifnot()` in both articles: flow, width and "or" each
  occur.
- `row.names = FALSE`: without it chef prints a row-name column and the minimum width lands one column to the left, as the
  comments and `CLAUDE.md` say.
- Rebuilt measurements at 1,300 px: outcomes rows 821 to 509 px, picks 966 to 414 px, no sideways scroll in either. The
  methodology article's other tables keep their size (574 and 205 px).
- Text of both pages before and after: only the three tables, the reading paragraph, the moved note and the sentence on
  filtering differ.
- The 70 settings match `inst/method/settings.csv`'s 70 rows, and each setting's step is one the article has.
- Dependencies: chef is public, its `main` is 0.4.3, `lt` 1.0 is on CRAN, no pinned remote conflicts.
- `R/rule_short.R` holds ASCII only. The added lines hold no home path and no host name.
