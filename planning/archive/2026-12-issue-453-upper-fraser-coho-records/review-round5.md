## Checklist read
code-check.md, the prose of "A shared working tree, and what generators leave in it" and "One fact derived twice"; diff and changed files read from git

## Clean
No issues found.

- NEWS.md, the one file resolved by hand: against each parent it differs only by the other side's block, added whole. The two #453 bullets sit under the development heading, above 0.20.4 and its two bullets; no bullet appears twice, headings run in order, and no conflict marker is left. DESCRIPTION and CITATION.cff both read 0.20.4.
- The rest of the tree: the merge commit differs from the tree `git merge-tree` writes for the same two parents in NEWS.md alone.
- CLAUDE.md, the only other file both sides changed since the merge base: each side's added and removed lines are the same in the merge as on that side, and they cover different subjects (the check register and outcomes article; the NuSEDS comparison), with no contradiction.
- The second parent, 6858b14a, is on origin/main.
- An export of ff8ee091 passes the test files for the NuSEDS comparison, the article bundles, the tuning report, the check register and the navbar. Three bundle tests skipped: two need ignored data the export lacks, one needs an opt-in variable. The rest of the suite was not run.
