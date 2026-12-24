# Code-check round 5: the merge of main into #500 (5cbb8395..fd290e78)

## Checklist read

- `code-check-python.md`: in full (no Python in the range; nothing applies).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (14), table rows and evidence blocks skipped; "A fix lands in one of two callers that share a harness" (its merge paragraph) and "A shared working tree, and what generators leave in it" (`--ff-only` and level refs) bear on this range. No `## Rules that stand alone` heading read in full; all of them not read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read in full (the range is one hand-resolved `NEWS.md` conflict and two auto-merged text files; no R, shell, git-scripting or spatial code changed). All headings not read.

## What was checked

- **The range.** `git log 5cbb8395..HEAD` holds main's commits and the one merge, fd290e78 (parents 5cbb8395 and a07e1ab2 = `origin/main`).
- **Conflict markers.** None in `NEWS.md`, `CLAUDE.md` or `DESCRIPTION` at HEAD.
- **No bullet lost or doubled.** `NEWS.md` at HEAD has 129 top-level bullets, `origin/main` 128. The branch's one added bullet (#500) appears once. `git diff origin/main HEAD -- NEWS.md` adds only the development heading, its bullet and a blank line, and removes nothing.
- **Heading order.** `# knowledge (development version)`, then 0.21.3, 0.21.2, 0.21.1, 0.21.0, 0.20.6 and on down. That is development first and released sections in descending order. `DESCRIPTION` reads `Version: 0.21.3` on both sides, which matches the top released section. A `Bump: patch` merge then takes it to 0.21.4 with nothing out of order.
- **Auto-merged files.** I compared the whole-tree diff `git diff <merge-base 2c213089> 5cbb8395` (what the branch changed) with `git diff origin/main HEAD` (what HEAD adds over main), with `index` lines stripped. They differ only in the unchanged context lines of the `NEWS.md` hunk (`0.21.0` against `0.21.3`). The `CLAUDE.md` hunk (the #500 table paragraph) and the `DESCRIPTION` hunks (`chef (>= 0.4.3)`, `lt (>= 1.0)`, the `NewGraphEnvironment/chef` Remote) are byte-identical on both sides. Both sides changed only these three files: `NEWS.md`, `CLAUDE.md` and `DESCRIPTION`. Main's `CLAUDE.md` and `DESCRIPTION` changes (the fdis v3 text, the sweep-mode sentence, the 0280 currency sentence, the Version and Date lines) sit in hunks apart from the branch's.
- **Main's added lines against the branch's invariant** ("A fix lands in one of two callers", merge paragraph). Main changed no vignette, no `R/tuning_report.R` and no `R/rule_short.R`, so nothing it added prints a habitat definition the old way. Main's new `pdf-tests` job in `.github/workflows/R-CMD-check.yaml` sources only `R/literature_verify.R`, so it does not reach the branch's Suggests.
- **Private text.** I searched the added `NEWS.md` lines and this file for home paths, host names and private repository names, and found none.

## Clean

No issues found.

index, diff and changed files read from file
