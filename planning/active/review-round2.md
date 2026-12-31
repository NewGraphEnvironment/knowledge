# Code-check round 2: branch 572-backlog-sweep-2026-12-31

## Checklist read

- code-check-python.md: in full
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped), and "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present", "\"Public bucket\" ≠ listable: GetObject vs ListBucket"; 22 headings not read
- code-check-r.md: "Regenerated binaries churn git even when nothing changed", "`identical()` on two reader results tests the reader, not the file"; 140 not read
- code-check-shell.md: "A failed `git fetch` leaves the comparison you make next reading stale refs"; 78 not read
- code-check-spatial.md: no heading names anything this diff uses; 103 not read
- index, diff and changed files read from file

## Clean

No issues found.

## Checked and found true

- Round 1's two fixes. NewGraphEnvironment/link PR #733 merged 2026-12-31 19:15 UTC, and link#502's last dated decision says both things its runs waited for are in; the claim there is of 2026-12-31. The new wording holds in `planning/backlog.md`, the script, `task_plan.md` and `findings.md`. `progress.md` says the update was open at 19:09 UTC, which was so. `link` holds 9999 for westslope cutthroat's `rear_mad_max` from v0.129.0 and 40 at v0.128.0; #573 names the three issue bodies, and a search of the tree and of nine open issues found no further current text that treats 40 m³/s as standing.
- The script over `origin/main`'s file gives the committed file byte for byte (7 edits); a second run refuses with exit 1. `main` has not moved past the branch.
- Parser, on copies: moves 82 and 83 are free and tick cleanly; `umbrellacheck` prints nothing for either body; `unplaced` over the 53 frozen numbers gives #572 alone; the only new clashes are 44, 49 and 65 with 82, and 65 with 83. Every Touches path is tracked but the two marked new.
- Batch 101: the register's row, its check and its test; `link`'s bull trout values at v0.127.0, v0.128.0, v0.129.2 and v0.129.3; the basis against `link`'s NEWS. The picks were worked out again from both saved tables with a separate script: 65.3, 56.5 (SE 75.5) and 30.6 behind on the published network from 10.49, 13.49 and 15 %, and 69.3 (SE 73.7) on #92's tables from 13.49 %. No generated page hashes `R/baselines_register.R`, and the other two pages pin only their own rows or the header, so the one page named is the one that changes. The text that calls 15 % proposed is in the files named.
- Batch 102: every tracked use of the old address outside logs, archives and run records is in a named file or in the bundle's two elements. The six local pins of the methodology bundle are in the newest archived evidence build. The script needs a database, writes no other bundle, and the bibliography script writes six files. Four public files gave the same bytes and ETag at both addresses, two private ones were refused at both, and the provenance note's published copy differs from the tracked one.
- Closure lines, track edits and dates, against the issues and pull requests; #564 was filed after the previous pass froze its list.
- `findings.md`'s line references, read one by one for the code files.
- Private text: the public sweep's `tree` and `commits` modes, and a read of the added text for hosts, home paths, credentials, clients and private links. Nothing found.

One clause is out of date and harms nothing: batch 102 says "Two places the issue does not name", and #568's body names both since this pass edited it. The sentences after it name the same two places.

Not checked: the absence of `discharge.wet_load`, and a rebuild of the methodology bundle.
