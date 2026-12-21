## Checklist read

- code-check.md: "A guard's scope, escape hatches, and remedies" (index line), "A shared working tree, and what generators leave in it", "Written data outlives the fix"; 36 other headings not read.
- code-check-r.md, code-check-shell.md, code-check-spatial.md, code-check-python.md: index lines only; no heading names a pattern this resolution uses (a NEWS.md text merge, no code changed by the resolution).

## Scope

The merge 16112655 (origin/main at 62142dcb into the branch at 0ae598cb), the one first-parent commit after the reviewed tree. Read: the remerge diff, the full resolved NEWS.md down to the 0.18.0 heading, `git diff 0ae598cb HEAD --stat`, `git diff 0ae598cb HEAD` and `git diff 62142dcb HEAD` on CLAUDE.md and scripts/README.md, and data-raw/segment_low_flow_flag.R's clean-tree check.

## What was checked

- NEWS.md: headings in order, `# knowledge (development version)` (the #448 bullet, the only one under it), then `# knowledge 0.18.1` (the #447 bullet, as released), then `# knowledge 0.18.0` unchanged. No conflict marker in any tracked file (`git grep` of HEAD). #448's bullet appears once (`grep -c '#448'` counts 2: the second hit, line 32, is the released #227 bullet, which mentions #448 in passing, not a copy of the new bullet). #447's bullet appears once. The resolution matches both intents: the unreleased bullet sits under the development heading, the released section keeps its bullet. DESCRIPTION reads 0.18.1, consistent with a development heading above it. No test or R code reads NEWS.md.
- CLAUDE.md and scripts/README.md: `git diff 62142dcb HEAD` shows only this branch's additions (the segment_low_flow tables and parquet in CLAUDE.md, the segment_low_flow_flag.R bullet in scripts/README.md); `git diff 0ae598cb HEAD` shows only main's #447 rewrites of the PDF-reader paragraph and bullet. Both sides survive.
- data-raw/segment_low_flow_flag.R's clean-tree check lists `R`; main's R/pdf_reader.R arrives committed, so it adds no dirty path, and the script sources only R/run_ledger.R. The committed run record names a pre-merge branch commit, which a merge (not a rebase) keeps reachable, so that record stays true.

## Clean

No issues found.

index and diff read from file
