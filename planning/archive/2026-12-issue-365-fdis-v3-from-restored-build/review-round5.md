# Code-check round 5 (#365): commit 7bedcd45 only

## Checklist read

Read in full: code-check.md "A guard that fails toward pass", "Zero-length, empty, and unset are three different
things"; code-check-r.md index lines for "Regenerated binaries churn git even when nothing changed", "Inserting a helper
between a roxygen block and its function rebinds `@export`", "`paste()` with a zero-length argument returns length ONE,
not zero", "`lintr` also resolves against the installed package, not the source tree" (index read; no pattern of theirs
is used by this commit beyond the Rd regeneration and an empty-list guard). All other headings not read (about 180),
since the commit uses none of their patterns. Index, diff and changed files read from file.

## Checks made

- **Rd is roxygen's output.** In a detached worktree of HEAD (roxygen2 7.3.3, matching `RoxygenNote: 7.3.3`),
  `roxygen2::roxygenise(roclets = "rd")` left `git status --porcelain` empty over all 80 files in `man/`. Control: with
  `man/knw_archive_plan.Rd` deleted, roxygenise rewrote it byte-identical to HEAD's (status empty again); a full
  `roxygenise()` (NAMESPACE included) was also clean. Worktree removed after.
- **0299 guard placement.** `if (!length(recs)) stop(...)` sits inside `if (version == "v3")`, after the pull branch
  (which `quit()`s) and before `knw_publish()`, the first write in the publish path; nothing before it in that path
  writes (only reads, the dirty-tree check and `.knw_git_state()`). Before the fix an empty `recs` already stopped
  (`vapply` gives `character(0)`, `identical()` FALSE), so the guard changes only the message and breaks no path.
  Tested both ways: fires on `list()`, silent on a non-empty list; the script parses.

## Clean
