# Review round 5: the merge of origin/main (v0.18.1) into the branch

## Checklist read

- `code-check.md`: "Written data outlives the fix", "One fact derived twice", "A shared working tree, and what generators leave in it" (the index headings nearest to merges and release bookkeeping; the index carries no heading naming NEWS or merges).
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's" (applied: the branch's delta was taken from the merge base, the merge's from `origin/main`).
- Project `CLAUDE.md`'s R-package Releasing rule (bullet under the development heading, version left to the merge).

## Clean

No issues found.

- `NEWS.md`: the hand resolution only dropped the conflict markers and put one blank line between the branch's development section and main's `# knowledge 0.18.1`. `git diff origin/main -- NEWS.md` adds only the `# knowledge (development version)` heading and the branch's two bullets (#455, #454) above it; main's 0.18.1 section and everything below are byte-identical to main's. Heading order: development (line 1), 0.18.1 (6), 0.18.0 (10). No branch bullet sits under a released version.
- `CLAUDE.md`: the changed lines of `git diff origin/main HEAD -- CLAUDE.md` equal those of `git diff <merge-base> b8dcb567 -- CLAUDE.md` exactly (compared with `cmp`): the check-register paragraph and the outcomes-article bullet naming #455, nothing else. Main's #447 edit (the `UV_CONSTRAINT` paragraph) is kept, since the merge differs from main only by the branch's edits.
- `DESCRIPTION`: identical to `origin/main` (0.18.1); the branch changes no version.
