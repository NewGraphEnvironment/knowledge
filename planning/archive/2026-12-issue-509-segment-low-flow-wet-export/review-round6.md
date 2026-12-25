## Checklist read

- `code-check.md`, under `## Mechanisms`, the opening prose of: "A fix lands in one of two callers that share a harness"
  (its paragraph on merges), "A shared working tree, and what generators leave in it", "Written data outlives the fix",
  "One fact derived twice".
- The `index` file: only the first part of its heading list.

## Scope

Round 6: the hand resolution in the merge commit `aecd4dc7` (branch tip `53b857cb`, `origin/main` `df272e3f`, merge
base `e2bcf154`).

## Checked

- `NEWS.md`: the merged file differs from `origin/main`'s by four added lines only (the development heading, the
  branch's bullet and two blank lines). The bullet is the same text as at `53b857cb`, and it sits above
  `# knowledge 0.21.5`. No released section is altered, nothing is lost or duplicated, and no conflict marker is left.
- `research/README.md`: main's change (the `zotero_libraries.md` row) and the branch's change (the
  `segment_low_flow.md` row) are both present.
- `scripts/README.md`: main's two changes (the duplicate-groups script lines and the linked-files profile sentence) and
  the branch's `segment_low_flow_flag.R` bullet are all present.
- Of the files either side changed since the merge base, only those three differ from a parent at HEAD, so every other
  file is exactly one side's version. `git diff origin/main HEAD --stat` lists the branch's 19 files and nothing else.
- Main's added lines, outside `planning/archive/` and `scripts/logs/`, carry no call into `wet` and no reference to the
  segment low-flow script or its outputs, and nothing found there makes a sentence the branch wrote false.
- No conflict marker in any tracked file at HEAD (searched for the `<<<<<<<` and `>>>>>>>` forms).

## Clean

No issues found.
