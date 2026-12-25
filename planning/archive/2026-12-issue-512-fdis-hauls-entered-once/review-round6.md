## Checklist read

- code-check-python.md: in full
- code-check-r.md: 2 of 138 headings read ("A `data-raw/` script must load the source tree, not the installed package"; "`package_version()` errors on a pre-release version string"); 136 not read
- code-check-shell.md: 4 of 77 headings read ("`git diff a..b` compares TIPS; a change on `a` shows up as the branch's"; "A failed `git fetch` leaves the comparison you make next reading stale refs"; "A verification command can be shadowed by a shell function or alias"; "Git plumbing calls whose default answers a different question"); only the third's first 5,000 characters, the fourth's first 9,000 and the opening of the first were read; 73 not read
- code-check-spatial.md: 2 of 103 headings read ("FWA lookup area follows watershed codes, so side channels get the river's"; "A relation between FWA watershed codes is not a place"); 101 not read
- code-check.md: the prose of all 14 headings under Mechanisms, and "Documentation Staleness"; 24 not read

index, diff and changed files read from file

## Clean
No issues found, in the resolution or between the two sides.

What was checked, on merge fa3dd9f0 (parents 87624677 and 4aeacbc4, merge base df272e3f; 4aeacbc4 was `origin/main` in the local refs, which this review did not fetch):

- **NEWS.md, released sections.** From `# knowledge 0.21.6` to the end of the file, the merge is byte-identical to main's NEWS.md.
- **NEWS.md, the branch's bullet.** The first four lines (development heading, blank, the one bullet, blank) are byte-identical to the branch's. The rest of the branch's NEWS.md equals the merge base's, so that bullet was the branch's only NEWS change and nothing of it was dropped. No conflict marker is left in any tracked file.
- **Every other file.** Over all paths in the four trees, only NEWS.md and `scripts/README.md` changed on both sides. Every other path holds the blob of the side that changed it, or the base's, so the merge added no edit of its own. DESCRIPTION and CITATION.cff are main's, at 0.21.6.
- **`scripts/README.md`.** The lines the merge adds to main's copy are exactly the lines the branch added to the base's. The two sides edit separate sections (the FDIS load; the low-flow script).
- **Main's text against the branch's changes.** Of main's added lines outside `scripts/logs/`, one names a script or term the branch changed: a planning note that `scripts/0310-evidence-build.R` calls an exported function of wet, which still holds. `data-raw/segment_low_flow_flag.R` loads `R/run_ledger.R`, where the branch only adds a helper. The two NEWS bullets describe different work and do not contradict.
- **Tests, in a separate clone at the merge commit.** `test-fdis_hauls.R`, `test-fdis_species.R`, `test-fdis_passes.R`, `test-run_ledger.R`, `test-archive.R`, `test-vignette-data.R`, `test-settings-register.R` and `test-pkgdown-navbar.R`: 996 expectations, 0 failed, 0 errors, 3 skipped (all in `test-vignette-data.R`). `pkgdown::check_pkgdown()` found no problems. `data-raw/segment_low_flow_flag.R`, `0230`, `0240` and `0310` parse. The whole suite, the database scripts and R CMD check were not run.
- **Private text in main's added lines (outside the logs).** Searched for home paths, scratch paths and local addresses: none.
