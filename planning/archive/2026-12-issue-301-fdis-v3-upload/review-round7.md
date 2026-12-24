# Review round 7: the merge of origin/main (faaeb617) with its fix (82af5dce)

## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: no heading's tool, shape or pattern is used by this diff (two prose files and a findings file, no R); 0 sections read, the rest not read.
- `code-check-shell.md`: no heading's tool, shape or pattern is used by the diff itself; 0 sections read, the rest not read.
- `code-check-spatial.md`: no heading applies; 0 sections read, the rest not read.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms` (table rows skipped), and "Documentation Staleness" under `## Rules that stand alone`; the other standalone headings not read.

## What was checked

- Refs after `git fetch`: HEAD is 82af5dce, `origin/main` is 943d52b2 and is an ancestor of HEAD, the branch's pre-merge tip is a2b5e3f4, the merge base 678c09c7.
- NEWS.md at HEAD: `# knowledge (development version)` is line 1, holding the branch's one bullet; from line 5 on the file is byte-identical to `origin/main`'s NEWS.md (`cmp`), so `# knowledge 0.21.1` and every released section below it are intact. 104 top-level headings against main's 103, the one added being the development heading. DESCRIPTION reads 0.21.1, matching the top release. No conflict markers in either file.
- planning/backlog.md: `git diff origin/main HEAD` holds exactly the branch's own four hunks (the habitat-map track paragraph at 362 to 363, the move 46 table row at 452, 674, 1116), each identical to its hunk in `git diff <merge-base> a2b5e3f4`. The branch's fifth hunk, its rewrite of the #277 singles entry, is gone with main's removal of that entry; its one fact beyond the upload date (that #277's edit publishes as a later version) still follows from batch 88 (move 65's build carries both) and batch 46 at 1116 (that rebuild publishes as a later version). So nothing of main's is lost and nothing of the branch's is duplicated.
- The fix: batch 88's sentence at 2022 to 2024 is now main's text byte for byte (no hunk there in `git diff origin/main HEAD`), so round 6's self-contradiction is gone, and the fix re-opens nothing: the merge now adds no line of its own to the backlog beyond git's merge of the two sides.
- Main's added text that names the upload or the gate question the branch removed from the move 46 row: grepped the file for `fdis/v3`, `#219`, `two routes`, `goes up first`, `upload waits`, `waits for this batch`, `evidence rebuild` and `later version`. The hits are the pass summary at 264, the move 69 row at 354 and batch 88 at 2022 (main's, which say the move waits on the upload), the branch's own four hunks, and lines 424 and 788 (move 18's gate on whether the per-pass tables join v3 before its first upload), which are unchanged from the merge base on both sides, so neither side's work and not the resolution's. The move 65 row (350) names no v3 wait. None names the removed gate question.
- The one standing tension, batch 88, the move 69 row and the pass summary saying move 69 waits on the upload while the branch's track paragraph and batch 46 say it happened on 2026-12-23, is between main's text and the branch's text, each kept as written by instruction. The resolution wrote none of it, so it is the accepted tradeoff and not a finding.
- Other files both sides touched (`scripts/README.md`) merged cleanly in disjoint places (main's at 671, the branch's at 169). CLAUDE.md and research/fdis_export.md changed on the branch only.
- `news_check.sh` was not run: it computes the merged tree with `git merge-tree --write-tree`, which writes objects into the repository, and this review is read-only. The NEWS.md checks above cover what it reads: the branch's bullet sits under the development heading, and no bullet was added under a released heading.
- Private text: the added lines of both commits and their messages hold no home paths, host names or private repository names.

## Clean

No issues found.

index, diff and changed files read from file
