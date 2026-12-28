# Code-check round 5: #530, round 4's set with fc9e7f80 applied

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under "Mechanisms" (table rows skipped), "Documentation Staleness", "A link to a
  repo-hosted artifact must be *tracked*, not merely present", "An assertion that matches an interpolated value cannot
  see the claim around it". 22 of 39 headings not read.
- `code-check-shell.md`: "`git diff a..b` compares TIPS". 77 of 78 not read.
- `code-check-spatial.md`: "A relation between FWA watershed codes is not a place", "A name is not a key". 101 of 103 not
  read.
- `code-check-r.md`: none, since the diff is Markdown. 139 of 139 not read.
- index, diff and changed files read from file

## Clean

No issues found in what fc9e7f80 changed, or in anything that depended on the wording it replaced.

## Enumeration

**The delta (`git diff 2aeabfe3..fc9e7f80`), every changed unit:**

| unit | checked against | verdict |
|---|---|---|
| span sentence, "upstream from the visit's placed point" | `R/fdis_span.R`, `data-raw/fdis_downstream_end_check.R` and its log, cd5d903 | holds; the bullets' "its point" and "its span" now have this antecedent |
| "`FIELD_MEASURMENT` widths are FDIS sites" | cd5d903, `R/link_width.R`, `CLAUDE.md` | same claim as cd5d903; no longer reads as the 3,637 `MODELLED` sites (see the note below) |
| "#92's evidence build, `1bd35829`" | header of the 2026-10-30 log, cd5d903 | holds |
| column head "log r, both > 0" | `knw_gradient_agree()`, the log (0.886, 0.641, 0.619) | holds: logs are over pairs both above 0 |
| column head "ratio p10–p50–p90, both > 0" | same (zero pairs 185, 487, 337) | holds |
| the other three columns, unqualified | same | hold: rank r, absolute difference and "model higher" are over every pair |
| "how recorded: `scripts/0250`" | the script's "SEEN FISH" header, cd5d903 | holds: it gives the three ways the forms record them |
| "row by row" cut; "reads each of the 98 ..., on 2026-12-15" | `data/fiss_seen_rows.csv` (98 lines), the candidates log (104 = 98 + 6), the script header | holds; nothing else in the file leaned on the three words |
| `progress.md` "Measurement" (2,998; 48; 148; 2) | the research length check: 2,998, OK, sections=0 (2,997 at 2aeabfe3, 3,472 at cd5d903) | holds |
| `progress.md` "Statements deleted", gradient bullet | header of `data-raw/site_gradient_check.R`, header of the log | holds: branch definition and `<=` in the script, hashes in the log |
| `task_plan.md` validation line (2,998; 48; 2) | the same length check | holds |

**The rows of round 4's table that the delta does not touch:** I read the whole file and searched it for wording that
points back at a replaced phrase ("the point", "these", "both", "build", "routes", "row by row"), and searched tracked
files outside `planning/` and `scripts/logs/` for the replaced phrases. No row is affected. "Every visit with both" above
the gradient table means both readings present, and the new column heads then narrow two columns, which the figures
bear out. This was a check of dependence, not a second verification of each row.

**Private text:** `public_sweep.py tree` reports no hits (client and project identifiers, host names, ports and logins,
credential paths, password-manager references, private repository links, home paths).

**Looked at and not counted (predates the branch):** the widths sentence is wider than the producer of those widths
supports. fwapg's `extras/channel_width/README.md` and `sql/channel_width_measured.sql` take measured widths from FISS
stream sample sites and from PSCIS crossing assessments, so not all of them can be FDIS electrofishing sites. cd5d903
said the same ("are these sites"), as do `CLAUDE.md` and `R/link_width.R`; the header of `scripts/0240` says "FISS
sites". I did not read the database, so how much of the loaded table comes from each is unmeasured. It belongs in an
issue, not in this fold, which re-measures nothing. If it is changed here anyway, "widths are FISS and PSCIS
measurements" costs 2 words and takes the file to 3,000.

**Verdict:** "nothing in this set is wrong" holds for everything the branch changed. The one reservation is the older
widths claim above, which the fold carried over unchanged in meaning.
