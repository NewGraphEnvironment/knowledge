# Code-check round 3: #530, the fold of `research/fdis_export.md`

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under "Mechanisms" (table rows skipped), "Documentation Staleness" and "A link
  to a repo-hosted artifact must be *tracked*, not merely present". 23 of 39 headings not read.
- `code-check-shell.md`: "A failed `git fetch`...", "`gh api` prints an HTTP error's body...", "`git worktree
  prune`...". 75 of 78 not read.
- `code-check-spatial.md`: "A relation between FWA watershed codes is not a place", "FWA `upstream_route_measure`
  misses the next segment's start". 101 of 103 not read.
- `code-check-r.md`: none, since the diff is Markdown. 139 of 139 not read.
- index, diff and changed files read from file

## Mechanism

**Each deletion was gated on the sentence being deleted ("is its content kept somewhere?"), never on the sentences that
stay ("what did they take from it: a referent, a definition, a contrast, a qualifier?").** The guard in the plan
compares numbers, paths, issue numbers and headings. A dependent shares none of those with its antecedent ("the
crosswalk", "leaves its site blank", "beyond their rows", "its span", "anything else"), so nothing could show it. F1 to
F5 come from this, as did round 1's `flag_far_snap` and "Which copy" and round 2's manifest name, "running past" and
"also".

A second, smaller mechanism: wording added or recomposed from the plan, not from its source (round 1's date and "does
not produce it", round 2's "upstream of it"). F6 is the one left.

**Walked:** 81 rows, 64 removed or moved statements, clauses and names (from a clause-level comparison of the two
versions, plus a list of every code span, number and word that vanished) and 17 added ones against their sources. The
table is `review-round3/walk.md` in the session scratch folder.

## Findings

All six applied, with the two cuts at the end, the file reads 3,000 prose words at most (counted on a scratch copy:
2,999 with "Three routes"; the wording given below adds 1).

- **[severity: fragile]** `research/fdis_export.md:314-316`: "A pass whose rows disagree on seconds, length or area
  leaves its site blank, not 0" lost both things it stands on. Gone are "a form repeats its seconds and length on every
  species row" (why a pass has rows at all) and "summing seconds and area over passes and keeping the longest length"
  (what is left blank). It now reads as the whole site being blanked, next to "read each pass once", which no longer
  says once instead of what. `R/fiss_visits.R`: the site's effort reads none of the three. Fix: "read each pass once,
  not per species row" and "leaves its site's effort blank" (+5 words).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** `research/fdis_export.md:169-174`: "the crosswalk knows" (twice) and "name one 20k key" have
  no antecedent. The only introduction was "to each 20k stream ... (the code's `blue_line_key`s in
  `fwa_streams_20k_50k`, passed as a hint)", now "to the streams its 1:50k watershed code names". The table name is
  gone from the file, so a reader cannot tell what the crosswalk is or what a 20k key is. Fix: "to the 20k streams its
  1:50k watershed code names (crosswalk `fwa_streams_20k_50k`)" (+3 words).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** `research/fdis_export.md:227-239`, "The site span": the sentence that defined the span went
  (`knw_fdis_span()` runs the fished length upstream from the placed point; `fdis_sites` carries it since #231). The
  section now says "6 % inside its span" before anything says what a span is, then "the fished span" and "cut at their
  blue line's top", and no longer says the span exists as a published column or what computes it. This is the section
  other files cite by name, and nothing in it points at `scripts/0240` or `CLAUDE.md`, the homes claimed. Fix, after
  "100 to 500 m site.": "Span: fished length upstream (`knw_fdis_span()`, in `fdis_sites`)." (+7 words).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** `research/fdis_export.md:326`: "69 more beyond their rows" depended on the third route, "fish
  a comment names beyond its row's total", which was cut with the list of routes. As written it does not say what makes
  a fish "beyond" a row. Fix: "69 more a comment names beyond their rows" (+3 words).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** `research/fdis_export.md:30`: "Anything else is in the private `archive/fdis/`" was "Anything
  not part of the extract is". "Else" now means anything but the three things the bullet lists (the extract, the
  manifest, the README), and the export queries and data-model documents are no longer listed, so a reader takes them
  for private. `data/fdis_README.md` lists `queries/` and `fiss-database-structure/` in the public prefix. Fix:
  "Non-extract files are in the private `archive/fdis/`." (0 words).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** `research/fdis_export.md:4`: "2026-12-05 (code, tables and known defects, #266)". The fold
  added "and known defects"; the line read "(code and tables, #266)". The section's figures are not of that date: on
  2026-12-24 (#512, commit `fa99a5ab`) "4,770 visits" and "1,084" were found to be rows of `visits.csv`, and the site
  visit counts 3,834 and 984 were added. Fix: restore "(code and tables, #266)" (-2 words).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Cuts that pay for them, neither dropping a statement:

- `research/fdis_export.md`, "Known defects" lead: "No-data encodings (declared at the top of `scripts/0230`):" to
  "No-data encodings (`scripts/0230`):" (-5 words).
- "The submission workbooks": "They reach the forms by three routes; `scripts/0250`'s header and `R/fiss_nfc.R` say
  how." to "Three form routes: `scripts/0250`'s header, `R/fiss_nfc.R`." (-7 words).
