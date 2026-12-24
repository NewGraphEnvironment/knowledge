# Code-check round 3 (#500)

## Checklist read

- code-check-python.md: in full (nothing in the diff is Python).
- code-check.md: the prose of all 14 H3 under "Mechanisms", without the table rows; and, under "Rules that stand alone",
  "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present" and "An assertion that
  matches an interpolated value cannot see the claim around it". The other 22 headings not read.
- code-check-r.md, 18 headings read, 119 not: "Moving prose into a code chunk hides it from tools that scan the document",
  "pak Behavior", "A duplicate knitr chunk label fails the build, and reading the diff will not find it", "Cross-function
  consistency for label/string normalization", "`nzchar(NA)` is TRUE", "Under `R CMD check`, tests run from a temp dir against
  the INSTALLED package", "A library call that dispatches on a global option is not a pure function", "Two repos pinning the
  same remote at different tags is an unsolvable install", "`vapply(..., USE.NAMES = FALSE)` strips ALL dimnames", "One very
  long table cell hangs paged.js", "`kable()` with no `format` writes a pipe table", "`deparse()` re-encodes non-ASCII",
  "`expect_false(identical(x, y))` cannot fail", "Long non-ASCII text makes base R extraction crawl", "A `pkg::` call in a
  test passes `devtools::test()`", "`sub()` takes one replacement", "Numeric routines that err at their edge, and `round()`",
  "knitr and pandoc rewrite a caption".
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's". The others not read; the
  diff adds no shell code.
- code-check-spatial.md: none; the diff has no spatial code.

index, diff and changed files read from file: the diff in full; the index by its headings, with the first sentences
of the R part; of the changed files, both
articles in full from file, `R/rule_short.R`, its test and the planning files through the diff, `DESCRIPTION` in the
checkout, and `NEWS.md` and `CLAUDE.md` only at their changed lines and by search.

## Findings

- **[severity: fragile]** planning/active/findings.md:83 — "The settings' 20 issue links left with their column" is false
  against the built page: the settings table still has its issue column, with the 20 numbers as plain text ("#91"), as
  task_plan.md's decision and the article's code say. Only the links went. A reader of the archive would take the column to
  have been dropped. "The settings' 20 issue links became plain text" would do. This is in the section "The branch's
  pages", written after round 1; round 2 checked its count (20, right) and not this half of the sentence.
  - **Rule:** none

## The mechanism behind round 1's finding, enumerated

A sentence restates part of something a table or a measurement holds whole, and drops what made it true. Checked here:

- Definitions quoted: NEWS.md's is bull trout rearing's whole tuned definition, and both tables print it. The one in the
  issue text, task_plan.md, the header of `R/rule_short.R` and the test is bull trout spawning's, whole.
- Heights and widths in findings.md, against the saved measurements: "The branch's pages" agrees, its three "before"
  heights measured again on the page built from `main` (821, 3,161 and 966 px); the probe's table agrees. NEWS.md's 509 and 821 px are the body rows at 1,300 px, and it says "on a desktop page".
- Counts: 70 settings, 20 of them with an issue, 10 distinct values in that column with the blank, 14 and 18 definition
  cells. progress.md's 3,769 expectations, 0 failed and 4 skipped are the saved log's; the package check reads OK.
- Versions: chef 0.4.3 and lt 1.0 as `DESCRIPTION` asks; chef is public and its latest release is 0.4.3.

## Checked and found right

- Both articles' prose around the new tables: no sentence still describes the old wording, the table footnote or the issue
  links. "The table can be filtered by any column" holds: all seven columns have a filter in the saved browser run.
- Dropping `issue()`'s NA test in the settings table is safe: the bundle's 50 empty issues are "", none is NA.
- What the diff removed: `rule_words()` is still defined where it is still called (the methodology article). The other
  articles' kableExtra footnotes are their own. No script, test, README or research page reads the removed parts.
- The two chef issues named are open and say what the planning files say of them.
- Private text: the branch's added lines were searched for home paths, host names and local addresses; none found.
  Private repository names were not searched for.
