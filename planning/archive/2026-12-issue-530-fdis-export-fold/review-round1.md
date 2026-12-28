# Code-check round 1: #530, the fold of `research/fdis_export.md`

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under "Mechanisms" (table rows skipped), "Documentation Staleness",
  "A link to a repo-hosted artifact must be *tracked*, not merely present" and the three rules that follow under
  "Spreadsheets and PDFs" from "Verify PDF links". 20 of 39 headings not read.
- `code-check-r.md`: "Numeric routines that err at their edge, and `round()`". 138 of 139 not read.
- `code-check-shell.md`: "A failed `git fetch`...", "A failed `cd`...", "A skill's bash blocks...", "`gh api`
  prints...", "`git worktree prune`...". 73 of 78 not read (two of them seen in part).
- `code-check-spatial.md`: "A point on a polygon edge...", the four FWA headings on route measure, main flow, lookup
  area and watershed codes, "terra: `focal(na.rm = TRUE)`..." and "`terra::plot()` and `plotRGB()`...". 96 of 103 not
  read.
- index, diff and changed files read from file

## Findings

The three wording fixes below add 7 words (2,988 to 2,995, limit 3,000). The date fix adds none.

- **[severity: bug]** `research/fdis_export.md:267-268`: "at the limits published until 2026-11-13" is wrong by one
  promotion. The bullets' limits (CH 11 %, BT rearing 30 %, BT spawning 13 %) left `data/thresholds.csv` when #145's
  run reached `main` on 2026-11-04 (merge `ceb53bb01`), which published CH 13 %, BT rearing 25 % and BT spawning 11 %.
  The values of 2026-11-13 replaced #145's, not these. A reader would take these for the limits in force from 11-04
  to 11-13. Fix: "until 2026-11-04" (0 words). The same date is in `planning/active/progress.md:136` and
  `task_plan.md:71-72`; it came from the plan review and was carried without a check of the file's history.
  - **Rule:** none
- **[severity: fragile]** `research/fdis_export.md:279-280`: "so link cutting a segment at a catch does not produce
  it" says more than the two logs show. The gap narrows on the minimal network: CH 2.4 to 1.8 points, CO 9.3 to 7.8,
  GR 12.8 to 12.5. It mostly stays, so the cut may still produce part of it for CH and CO. Fix: "does not produce
  most of it" (+2 words). `progress.md:137-138` words it the same way.
  - **Rule:** none
- **[severity: fragile]** `research/fdis_export.md:221`: "`flag_far_snap` holds two placements in one column" lost the
  two tables. No table is named in the sentence, so it reads as if one file's column mixes two placements. Each file
  holds one; only the pair bound by row holds two (`scripts/0240`'s header). Fix: "so `flag_far_snap` means two things
  across `data/fdis_evidence.csv` and `data/fiss_evidence.csv`" (+1 word).
  - **Rule:** none
- **[severity: fragile]** `research/fdis_export.md:128`: with the preference sentence gone, "**Which copy:**" is
  answered only by "in 94 of the 95 groups ... it is the higher id", which reads as an id preference. The rule is most
  measured fish first, and its last tie-break is the lowest id. The section's lead points to `scripts/0230`'s header, which does carry the rule.
  Fix: "**Which copy:** most measured fish first; in 94 of the 95 groups ..." (+4 words).
  - **Rule:** none

No other finding. The repo's public sweep (`tree` and `commits`) reported no hits for home paths, host names, private
repository names or client identifiers.
