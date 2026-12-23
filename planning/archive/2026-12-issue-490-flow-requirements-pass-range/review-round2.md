## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows skipped), "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it"; the other headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" not read.
- `code-check-shell.md`: "`grep -c` prints the count AND exits 1 when it is zero" and "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's"; the other 75 headings not read.
- `code-check-r.md`: none of the 136 headings read (the only R change is two numbers in a comment).
- `code-check-spatial.md`: none of the 101 headings read (the diff runs no spatial tool).

index, diff and changed files read from file

## Clean

No issues found.

Checked and holding:

- Pass counts against the 2020-11-16 `visits.csv` (checksum matches the extract's manifest): 62,892 rows with no repeated KEY, 53,018 visits, 47,270 with one row, 5,748 with more, 53 above 8, maximum 24. The planning record's multi-method figures (2,569 visits, all on one UTM, 2,459 on one date, 39 of the 53) also hold.
- No other live copy of the old pass range in tracked files outside `planning/` and the logs.
- `flow_requirements.md` against its sources: the segment low-flow pointer (reach, need, both sources reading high at the gauge's segment), the 30-year-means sentence against `modelled_discharge.md`, the `0280` rescale sentence against the script, row accounting (1,304 data rows, 429 flow-variable), the re-verification figures against the #412 archive, and the audit scope and counts against the #44 archive.
- What was cut from `flow_requirements.md` is history, held in the #44 or #412 archive. The citing files (`segment_low_flow.md`, `modelled_discharge.md`, the README row) still find what they cite, and nothing links to the retitled section by name.
- No claim that all 429 rows were read for meaning.
- Planning records: the corrected note on which index rows moved on main holds (two rows, and no other plan file moved). Private text by kind (home paths, host names, private repository names): none found, and the public sweep of the tree reports no hits.
