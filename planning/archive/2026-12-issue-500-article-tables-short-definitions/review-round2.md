# Code-check round 2 (#500)

## Checklist read

- code-check-python.md: in full (nothing in the diff is Python).
- code-check.md: the prose of all 14 H3 under "Mechanisms", without the table rows; and, under "Rules that stand alone",
  "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present" and "An assertion that
  matches an interpolated value cannot see the claim around it". The other headings not read.
- code-check-r.md, by heading, read in full: "knitr and pandoc rewrite a caption: `fig.cap` is evaluated late, and `alt`
  copies it", "`kable()` with no `format` writes a pipe table, and `kable_styling()` rebuilds it without `table.attr`", "A
  `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is undeclared", "Moving prose into a code
  chunk hides it from tools that scan the document", "Under `R CMD check`, tests run from a temp dir against the INSTALLED
  package", "Long non-ASCII text makes base R extraction crawl", "Cross-function consistency for label/string
  normalization", "A library call that dispatches on a global option is not a pure function", "`vapply(..., USE.NAMES =
  FALSE)` strips ALL dimnames, row names included", "A duplicate knitr chunk label fails the build, and reading the diff
  will not find it", "One very long table cell hangs paged.js, and it presents as a Chrome timeout", "`R CMD build` ships
  every top-level directory not in `.Rbuildignore`", "`deparse()` re-encodes non-ASCII, so it answers about itself rather
  than the file", "Numeric routines that err at their edge, and `round()`"; most of "Two repos pinning the same remote at
  different tags is an unsolvable install". The others not read.
- code-check-shell.md and code-check-spatial.md: no heading read; the diff adds no shell or spatial code.

The diff was read in full from file, and the index by its headings, not its first sentences. Of the changed files,
`R/rule_short.R`, its test, `DESCRIPTION`, both articles and the planning files were read in full; of `NEWS.md` only the
new section; of `CLAUDE.md` the part above its generated half.

## Clean

No issues found.

## Checked

- The text new since round 1: the table in findings.md, "The branch's pages", matches the saved measurements figure for
  figure; its counts (14 and 18 cells, 20 issue links out, one link in) match the saved comparison of the two builds. The
  minimum widths were measured again on the built page: outcomes 776 of 776 px at 180 px and 779 at 185 px; picks 776 at
  195 px and 777 at 200 px.
- The two issues findings.md names in chef exist, are open and say what it says of them. The change to the shared rule is
  filed at its source, as progress.md says.
- NEWS.md's example is bull trout rearing's tuned definition, and its two heights are the 1,300 px ones.
- The re-split caption reads as before, rendered from the branch's last commit.
- `chf_kable()`'s and `chf_lt()`'s source against `CLAUDE.md` and the comments: the scroll box default, `row.names`, the
  type sizes and the filter on each of the seven columns are as stated.
- No setting's value or unit holds a backtick or HTML, so only the setting column needs `lt_html()`.
- `R/rule_short.R` is ASCII. The added lines hold no home path; no other kind of private text was searched for by pattern.
- Not checked: the count of 3,769 expectations in progress.md. The saved test log gives 669 tests, 0 failed, 4 skipped, and
  no count of expectations; the suite was not run again. The new test file was run and passes.
