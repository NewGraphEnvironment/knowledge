# Code-check round 6: the NEWS.md conflict resolution after merging main's v0.20.2 (#449)

Range reviewed: e3eb5efc..HEAD, HEAD = e3818663 (merge of origin/main 4354c71d, the v0.20.2 release plus its CITATION.cff auto-update, into the branch; merge base 667ed900).

## Checklist read

- code-check.md: the prose of all 14 H3s under `## Mechanisms`.
- code-check-shell.md: read "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's" and "Git plumbing calls whose default answers a different question".

Rules that bear on this resolution, and the re-checks they asked for (all run on HEAD e3818663):

- Two-dot against three-dot (code-check-shell.md): checks 5 and 8 use `git diff origin/main HEAD`, a two-dot diff of tips. `git merge-base --is-ancestor origin/main HEAD` exits 0 and the merge base of the two is origin/main itself (4354c71d), so here two-dot equals three-dot; `git diff 667ed900 e3eb5efc` runs from the merge base, so it is the branch's three-dot change.
- `git diff --name-only` follows renames and C-quotes odd paths (code-check-shell.md): check 8's file lists were re-taken with `--no-renames --name-only -z`; both lists still match, 16 files.
- An added line opening `++` reads as a `+++` header (code-check-shell.md): check 8's per-file delta filtered `^(\+\+\+|---) `, which would drop such a line on both sides. Re-run with `--output-indicator-new='>' --output-indicator-old='<'`, keeping only `>`/`<` lines: all 15 files besides NEWS.md still match their delta against the merge base, and the `>` and `<` counts over the whole diff (610, 25) equal `--numstat`'s totals, so no flag was dropped.
- A search that finds nothing has proven nothing (A guard that fails toward pass): the marker grep run on the remerge diff, which holds the removed markers, counts 3, so the pattern can hit; `cmp` of HEAD's lines 1-4 against main's lines 1-4 exits 1, so the `cmp` checks can fail.
- For "nothing else moved", compare the remainder, not a line count (A proxy is not the property): check 4 already does this (HEAD from line 9 on against each side's line 5 on, and against the base whole).
- After merging the default branch into a branch that changes an invariant, grep main's added lines for the invariant's old form (A fix lands in one of two callers): added as check 9 below.

No rule changed a verdict: every re-check above held, and check 9 passes.

## Checks

1. **What the hand resolution touched.** `git log -p --first-parent --remerge-diff e3eb5efc..HEAD` shows one file, `NEWS.md`: it deletes the three conflict markers and turns the `=======` line into a blank line. Every other file is git's automatic merge. Pass.

2. **Development heading on top, #449 bullet byte-identical to the branch's.** `cmp <(sed -n 1,4p HEAD:NEWS.md) <(sed -n 1,4p e3eb5efc:NEWS.md)`: identical (heading, blank, bullet, blank). Pass.

3. **0.20.2 section byte-identical to main's.** `cmp <(sed -n 5,8p HEAD:NEWS.md) <(sed -n 1,4p origin/main:NEWS.md)`: identical (heading, blank, #462 bullet, blank). Pass.

4. **Every earlier section unchanged.** HEAD lines 9 to the end are identical to the branch's lines 5 to the end, to main's lines 5 to the end, and to the merge base's whole NEWS.md (all by `cmp`). Line counts: base 613, branch 613, main 613, HEAD 617 (= 613 + 4). Pass.

5. **No dropped or duplicated bullets or headings.** `^\* ` bullets: base 117, branch 118, main 118, HEAD 119 (base + one from each side); `^# ` headings: base 96, branch 97, main 97, HEAD 98. `sort | uniq -d` finds no repeated bullet or heading in HEAD. `git diff origin/main HEAD -- NEWS.md` adds exactly the development heading, a blank, the #449 bullet and a blank, and removes nothing. Pass.

6. **Blank-line spacing.** One blank line between each heading and its bullet and between sections (checked with `cat -A` on HEAD's first 12 lines); an awk scan finds no consecutive blank lines in HEAD (none in main either); the file ends with one newline, as main's does. Pass.

7. **No conflict markers.** `grep -nE '^(<<<<<<<|=======|>>>>>>>)' NEWS.md` in the working tree: none. `git grep -nE '^(<<<<<<<|>>>>>>>)( |$)' HEAD` and `git grep -nE '^=======$' HEAD` over all tracked files: none. The working tree's NEWS.md is identical to HEAD's (`cmp`), and `git status --short` is empty. Pass.

8. **The rest of the merge kept both sides.** The files the branch changes against main (`git diff --name-only origin/main HEAD`, 16 files) are the same list as those it changed against the merge base (`git diff --name-only 667ed900 e3eb5efc`). For each of the 15 besides NEWS.md, the branch's added and removed lines against main equal its added and removed lines against the base, so main's own edits to the two other files both sides touched (`CLAUDE.md`, `scripts/README.md`, merged cleanly by git) are kept and the branch's are not altered. DESCRIPTION is main's (`Version: 0.20.2` on HEAD and on origin/main; the branch does not touch it). Pass.

9. **Main's added lines carry no old form of the invariant the branch changes.** The branch replaces "`0220` pins the GeoPackage's `last_change` to the last commit touching its inputs" with one fixed date (`CLAUDE.md`, `scripts/README.md`, `scripts/0220-fiss-xls-parse-nfc.R`). `git diff --no-renames --output-indicator-new='>' 667ed900 origin/main`, its `>` lines grepped for `last_change|last commit touching|gpkg_contents|pins the GeoPackage|0220|GeoPackage.s date|OGR_CURRENT_DATE`: no hit. Positive control: the same terms find the old sentences at the merge base (`CLAUDE.md:577`, `scripts/README.md:519`). In HEAD outside `planning/archive/`, the remaining hits are the #449 and #405 NEWS bullets (past tense), two `planning/backlog.md` lines that predate the merge base (#449's own entry and a note about `0225`), and `0225`'s `knowledge_commit` stamp, which #449 leaves unchanged. Pass.

Defects found: 0
