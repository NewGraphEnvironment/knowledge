# Code-check round 2: #530, the fold of `research/fdis_export.md`

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under "Mechanisms" (table rows skipped), "Documentation Staleness" and "A link
  to a repo-hosted artifact must be *tracked*, not merely present". 23 of 39 headings not read.
- `code-check-shell.md`: "A failed `git fetch`..." and "`gh api` prints an HTTP error's body...". 76 of 78 not read.
- `code-check-r.md`: none, since the diff is Markdown prose. 139 of 139 not read.
- `code-check-spatial.md`: none, for the same reason. 103 of 103 not read.
- index, diff and changed files read from file

## Findings

The four fixes to the research file add 2 words net (2,994 to 2,996, limit 3,000).

- **[severity: bug]** `research/fdis_export.md:29-34`: "start from the manifest" now leads nowhere for the raw extract.
  The first bullet no longer names `MANIFEST.md5`, so the only manifest the file names is v3's `manifest.json`. A reader
  applying the sentence to `s3://fresh-bc/fdis/` would ask for a `manifest.json` there, and the bucket does not list.
  `data/fdis_README.md` does name `MANIFEST.md5`, but a reader has to get into the prefix to find the copy published
  with it. Fix: "the extract as received, with `MANIFEST.md5` and a `README.md` listing the contents" (+2 words).
  - **Rule:** none
- **[severity: fragile]** `research/fdis_export.md:237`: "only the fished span upstream of it bounds" is a phrase the
  fold added, and "it" reads as "the site" ("Where along the site a fish was caught ... upstream of it"). The span runs
  upstream from the record's or visit's point, so a reader would take the stretch above the site, not the site itself.
  The sentence that said where the span starts (`knw_fdis_span()`, "from the visit's placed point") is gone from the
  section. Fix: "upstream of the point" (+1 word).
  - **Rule:** none
- **[severity: fragile]** `research/fdis_export.md:238-240`: "338 running past their blue line's top" has lost that
  those spans are cut there. The only statement of the cut in this file was the deleted `knw_fdis_span()` sentence, so
  the 338 now read as spans that extend beyond the line. The log says "338 with a span capped". Fix: "338 cut at their
  blue line's top" (0 words).
  - **Rule:** none
- **[severity: fragile]** `research/fdis_export.md:181`: "whose snap also excluded 1425" has lost what "also" added to.
  It meant: besides the 6010 connectors the placement itself excludes. The fold removed the 6010 and placeholder
  sentence, and 6010 is now nowhere in the file. The sentence just before says 1425 "stays a candidate", so "also" reads
  as if the placement excluded 1425 as well, or as if something else were named. Fix: "whose snap excluded 1425"
  (-1 word).
  - **Rule:** none
- **[severity: fragile]** `planning/active/progress.md`, "Measurement" (and `task_plan.md`, "Validation"): both still
  read 2,988 words and 12 words of headroom. The round 1 fixes took the file to 2,994, so the headroom is 6 (4 after the
  fixes above). The archive README, #322 and #491 would take the figure from here.
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and holding

- The gradient lead's date (2026-11-04) against the history of `data/thresholds.csv`, and the caught-or-not figures,
  the 24 negative gradients and "none on the stream branch" against the 2026-11-03 log.
- 88 effort-sentinel sites, the 2026-10-17 `_05` log's repeat counts, and the fresh-load counts against the 2026-12-15
  logs (375,963 records and the schema name are in them too).
- The deleted haul definition and reading rule, the age-code kinds, the span cap and the pass mechanics are each in the
  script or R header named for them.
- The public sweep (`tree` and `commits`) reports no hits for home paths, host names, private repository names or client
  identifiers.

Outside this diff, not counted: `research/field_gradient.md:25` sets the minimal network's rank r (0.678) beside the
full network's median difference (2.2 points; the 2026-11-03 log gives 0.0229, so 2.3). It read so before the fold.
