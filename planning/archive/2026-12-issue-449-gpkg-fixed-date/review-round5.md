# Review round 5: merge of origin/main into #449 (38ed2f75)

Range: `99e9c22c898c024aa8a396cb131ae9a7b1f78981..38ed2f75` (first parent), parents `99e9c22c` (branch's reviewed
tip) and `667ed900` (origin/main, confirmed equal to `origin/main` after a successful `git fetch`). Their merge base is
`41428abe`, the main tip that round 4's merge brought in.

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms`, table rows skipped. None of the other headings were
  read: the diff is one NEWS.md conflict resolution, and no rule outside Mechanisms names a shape it uses.
- code-check-shell.md: read "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "Git plumbing
  calls whose default answers a different question" and "A failed `git fetch` leaves the comparison you make next
  reading stale refs". The other 74 headings were not read; none names a tool or shape this merge uses.
- code-check-r.md: read "Tests that silently do not run". The other 135 headings were not read; the merge changes no
  R code of the branch's.
- code-check-spatial.md: no headings read (101 not read); the merge changes no spatial code (0220's GeoPackage writer
  is the same as at `99e9c22c`).

## What was checked

- `git log -p --first-parent --remerge-diff 99e9c22c..HEAD`: the only hand-resolved hunk is NEWS.md. Both conflict
  sides are kept, the three marker lines are gone, and a blank line separates the #449 bullet from
  `# knowledge 0.20.1`. No other file shows a remerge difference, so CLAUDE.md and scripts/README.md are git's own
  merge.
- `git diff origin/main HEAD -- NEWS.md`: the only change is the four added lines at the top (the development heading,
  a blank line, the #449 bullet, a blank line). 0.20.1, 0.20.0 and every heading below them are as on main.
- `git diff 99e9c22c HEAD -- NEWS.md`: adds main's 0.20.1 and 0.20.0 sections, with their blank lines, below the
  development section. Nothing of the branch's text is lost.
- Each side's delta survives the merge whole: the added and removed lines of `git diff 41428abe 99e9c22c` equal those of
  `git diff 667ed900 HEAD`, and those of `git diff 41428abe 667ed900` equal those of `git diff 99e9c22c HEAD`
  (compared with `cmp` over the `diff --git`, `+` and `-` lines; hunk offsets differ, as they must).
- No `<<<<<<<`, `=======` or `>>>>>>>` line anywhere in the tracked tree at HEAD. NEWS.md holds one
  `# knowledge (development version)` heading and no repeated `# ` heading; the order is development, 0.20.1, 0.20.0,
  0.19.0, 0.18.1 and so on.
- CLAUDE.md and scripts/README.md: the branch's hunks (the 0220 sentences, CLAUDE.md near line 565 and
  scripts/README.md near line 518) and main's (the article series line, the new `planning-method.Rmd` entry, the
  evidence-gate paragraph and the abstract-only bullet in CLAUDE.md; the `0280` bullet near line 789 of
  scripts/README.md) touch different paragraphs, and each merged paragraph reads as its side wrote it.
- `git diff origin/main HEAD -- DESCRIPTION CITATION.cff`: empty, so the branch changes no version.
- Code-check.md, "A fix lands in one of two callers that share a harness": on `git diff 41428abe 667ed900`, the one
  added line matching the old pin's words (`last commit touching`) is in another issue's archived review and about
  another file; none uses `OGR_CURRENT_DATE`, `gpkg_contents`, `last_change` or `0220`. Main changed
  `R/literature_verify.R`, which under the old rule would have moved the GeoPackages' date and under #449's fixed date
  moves nothing.
- `tests/testthat/test-fiss_stamp.R` on HEAD with `NOT_CRAN=true`: 5 passed, 0 failed, 0 errors, 0 skipped. `git status`
  was clean before and after.

## Clean

No issues found.

index, diff and changed files read from file
