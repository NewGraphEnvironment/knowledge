## Checklist read
- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks left out), and "Documentation Staleness"; 24 of 39 H3s not read.
- code-check-r.md: "A `data-raw/` script must load the source tree, not the installed package", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "`data.frame()` recycles a scalar against a zero-length column", "Rscript reads a script as it runs, so never edit a script while a run of it is in flight"; 134 of 138 not read.
- code-check-shell.md: none read (the diff adds no shell code outside a recorded prompt in planning); all 77 not read.
- code-check-spatial.md: "FWA lookup area follows watershed codes, so side channels get the river's", "A relation between FWA watershed codes is not a place"; 101 of 103 not read.
- index, diff and changed files read from file (index whole; diff whole; changed files from the checkout copies, the research file whole and the script by its header, diff hunks and searches).

## Clean
No issues found.

What was checked:
- Numbers, by joining the 2026-12-25 and 2026-12-26 logs: the same 24 segments, every new area equal to the old main-flow-tree area as printed, five in another size class totalling 2.583 km. Five segments read 1,103.4 km2 before, at 50.6 to 54.9 km; now one at 1,056.0 and four at 881.7.
- wet at v0.15.0: the compare file supports the "other 271 segments" sentence (round 3's fix, which reads correctly), and its "before" build matches by md5 and build time the tree the 2026-12-25 run read. The lut file supports the routed-flow and runoff-depth sentence (round 2's fix). wet#373 is closed; wet#374 is open and its body states the same rule.
- Referring phrases ("this", "that", "them", "those", "its", "other", "both") in the rewritten section, header and README rows: each takes the intended referent or cannot sensibly be read another way.
- Stale copies: searched tracked files outside planning/ and logs for the old wet floor, the old section's wording and the main-flow tree; inst/NOTICE.md, CLAUDE.md, research/window_low_flow.md and NEWS.md's released entry still hold.
- Private text: public_sweep.py `tree` and `commits` report no hits; searched the new log and the branch's added lines for home paths, temp paths, local database endpoints and host names; found none.
