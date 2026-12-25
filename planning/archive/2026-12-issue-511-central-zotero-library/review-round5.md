# Review round 5: the merge of origin/main (8beea876)

Scope: `git log -p --first-parent --remerge-diff 5745c16d..HEAD`, the hand resolution of the NEWS.md conflict, and
the auto-merged CLAUDE.md and scripts/README.md.

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms` (table rows skipped); no other headings, since the
  diff is a NEWS conflict resolution (about 60 headings outside Mechanisms not read).
- code-check-r.md, code-check-shell.md, code-check-spatial.md: no heading read; the diff uses no R, shell or spatial
  tool, shape or pattern (all their headings not read).
- index, diff and changed files read from file.

## What was checked

- NEWS.md as resolved: no conflict markers remain in NEWS.md, CLAUDE.md or scripts/README.md. The development
  section (lines 1 to 5) is byte-identical to 5745c16d's, and everything from `# knowledge 0.21.4` down is
  byte-identical to origin/main's NEWS.md, so no bullet was lost, duplicated or moved between sections. Headings run
  development, 0.21.4, 0.21.3, 0.21.2, in order.
- DESCRIPTION: Version 0.21.4 (main's), with `chef` in Suggests and Remotes, from #500.
- HEAD's second parent is e2bcf154, which is origin/main.
- Auto-merged files: the branch's hunks and main's hunks in CLAUDE.md and scripts/README.md touch separate,
  non-adjacent lines. HEAD differs from origin/main in those two files only by the branch's own hunks. Both
  files read coherently.
- Only CLAUDE.md, NEWS.md and scripts/README.md were touched on both sides (outside planning/).
- Semantic interaction (code-check.md, "A fix lands in one of two callers that share a harness", the merge
  paragraph): the branch merged duplicate Zotero records, so main's added citations could have pointed at a
  record the branch moved to the trash. Main's new or changed `data/literature_evidence.csv` rows cite seven
  keys, and its research files add one more. All eight resolve to live (not deleted) items in the group library
  (copied database, read on 2026-12-24). None of them is a merged-away record in
  `data/zotero_duplicate_groups.csv`. The one that appears there is in a `left` group, and neither of that group's
  records was trashed.
- Private text: the resolved NEWS lines were searched for home paths, host names and private repository names;
  none found.

## Clean

No issues found.
