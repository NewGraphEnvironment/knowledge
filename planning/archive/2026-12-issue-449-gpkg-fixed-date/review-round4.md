# Review round 4: merge of origin/main into #449 (692d73cf)

Range: `d702d6d406186db323cc8a12045c4801d065e6c7..692d73cf` (first parent), parents `d702d6d4` (branch's reviewed
tip) and `41428abe` (origin/main, confirmed after a successful `git fetch`).

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms`, table rows skipped. None of the 28 other headings
  read: the diff is one NEWS.md conflict resolution, and no rule outside Mechanisms names a shape it uses.
- code-check-shell.md: read "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's" and "A failed
  `git fetch` leaves the comparison you make next reading stale refs". The other headings were not read; none names
  a tool or shape this merge uses.
- code-check-r.md: read "Tests that silently do not run". The other headings were not read; the merge changes no R
  code.
- code-check-spatial.md: no headings read; the merge changes no spatial code (0220's GeoPackage writer is the same as
  at `d702d6d4`).

## What was checked

- `git log -p --first-parent --remerge-diff d702d6d4..HEAD`: the only hand-resolved hunk is NEWS.md. Both conflict
  sides are kept, the markers are gone, and a blank line now separates the #449 bullet from `# knowledge 0.19.0`.
- `git diff origin/main HEAD -- NEWS.md`: the only change is the four added lines at the top (the development
  heading, a blank line, the #449 bullet, a blank line). 0.19.0, 0.18.1, 0.18.0 and every heading below them are the
  same as on main.
- `git diff d702d6d4 HEAD -- NEWS.md`: adds main's 0.19.0 and 0.18.1 sections, byte for byte, below the
  development section. Nothing of the branch's text is lost.
- No `<<<<<<<`, `=======` or `>>>>>>>` line in NEWS.md, CLAUDE.md or scripts/README.md, and no conflict marker
  anywhere in the tracked tree. No repeated `# ` heading in NEWS.md. The heading order is development, 0.19.0,
  0.18.1, 0.18.0, 0.17.1 and so on.
- `git diff origin/main HEAD -- CLAUDE.md scripts/README.md`: only #449's own change to the 0220 sentences. Main's
  text in both files is kept.
- `git diff origin/main HEAD -- DESCRIPTION CITATION.cff`: empty, so the branch changes no version.
- `git diff origin/main HEAD --stat`: only #449's files (0220, its test, CLAUDE.md, scripts/README.md, NEWS.md and
  its planning archive).
- Code-check.md, "A fix lands in one of two callers that share a harness", says to grep main's added lines for the
  invariant's old form. On `git diff <old merge-base 7f3f1c80> origin/main`, no added line uses the old
  `last_change` pin (`last commit touching`, `OGR_CURRENT_DATE`, `gpkg_contents`, `0220`). Main changed
  `R/pdf_reader.R`. Under the old rule that change would have moved the GeoPackages' date. Under #449's fixed date
  it moves nothing, which is the case the branch was written for. Lines that still describe the old pin are
  release history (NEWS 0.x for #405) and `planning/backlog.md`. `0225`'s own stamp is unchanged, as intended.
- `tests/testthat/test-fiss_stamp.R` on HEAD with `NOT_CRAN=true`: 5 passed, 0 failed, 0 errors, 0 skipped. Afterwards
  `git status` was clean.

## Clean

No issues found.

index, diff and changed files read from file
