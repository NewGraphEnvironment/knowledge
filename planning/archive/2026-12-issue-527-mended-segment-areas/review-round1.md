## Checklist read
- code-check-python.md: in full.
- code-check-r.md: `$` on a list partial-matches; `data.frame()` recycles a scalar; `match()` treats NA; A `data-raw/` script must load the source tree; `ifelse()` with an all-NA test. The other 133 headings not read in full (index only).
- code-check-shell.md: no section read in full (the diff adds no shell code; the only commands are a recorded resume block in planning). All 77 headings not read.
- code-check-spatial.md: FWA lookup area follows watershed codes; A relation between FWA watershed codes is not a place. The other 101 headings not read in full.
- code-check.md: the prose of every H3 under Mechanisms (table rows and evidence blocks skipped); Documentation Staleness. The other 24 headings not read.
- index, diff and changed files read from file (diff: whole; index: in part, its headings also carried in the project context; changed files: from the checkout copies, the research file whole and the script's changed regions and surroundings, not every line of each).

## Clean
No issues found.

What was checked:
- Script: `area_source` guard, the closing case block, header notes; no reference to the removed objects remains; no code or input change since the run's commit 0169757, so the run record still describes it.
- Logs and tables: the 2026-12-25 and 2026-12-26 logs diff only where stated; the same 24 segments, 7.66 km; every new area equals the old tree area as printed; five change size class (2.58 km); the four 1,103 to 882 and the one 107 to 99 match.
- wet at v0.15.0: the tag is the run's commit; the compare file supports the "no other column, no other row" claim, and its before build is the tree the 2026-12-25 run read (md5 and build time confirmed against the v0.14.1 lut file); the lut file supports the routed-flow and runoff-depth sentence; wet#373 closed 2026-12-25, wet#374 open with the same rule decided.
- research/README.md and scripts/README.md rows agree with the above.
- Private text: `public_sweep.py tree` and `commits` report no hits; searched the new log, research file and planning files for home paths; found none.
