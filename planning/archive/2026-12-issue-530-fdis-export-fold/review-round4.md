# Code-check round 4: #530, the fold of `research/fdis_export.md` (closing enumeration, at 2aeabfe3)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under "Mechanisms" (table rows skipped), "Documentation Staleness", "An ordered
  dispatch makes severity ordering load-bearing, and nothing enforces it", "A link to a repo-hosted artifact must be
  *tracked*, not merely present" and the start of "An assertion that matches an interpolated value cannot see the claim
  around it". 21 of 39 headings not read.
- `code-check-shell.md`: "A failed `git fetch`...", "`git worktree prune`...", "`gh api` prints an HTTP error's
  body...". 75 of 78 not read.
- `code-check-spatial.md`: "A relation between FWA watershed codes is not a place", "FWA `upstream_route_measure` misses
  the next segment's start", "FWA main flow is not edge type 1000 alone", "A name is not a key". 99 of 103 not read.
- `code-check-r.md`: none, since the diff is Markdown. 139 of 139 not read.
- index, diff and changed files read from file

## Findings

"Nothing in this set is wrong" does not hold: five items, all of the round-3 mechanism (a surviving sentence or figure
lost its antecedent or qualifier). No figure is mis-copied. All five fixes with the one cut below leave the file at
2,997 prose words (counted on a scratch copy).

- **[severity: fragile]** `research/fdis_export.md:228`: "The span is the fished length upstream of the point". The only
  point named before it is the bcfishobs record's ("species, date, point"), so the span reads as starting at the record.
  `knw_fdis_span()` starts it at the visit's placed point, and the bullet below ("6 % inside its span") only means
  something that way. Earlier rounds changed this sentence. Fix: "upstream of the visit's point" (+1 word).
  - **Rule:** none
- **[severity: fragile]** `research/fdis_export.md:255`: "since `FIELD_MEASURMENT` widths are these sites". "These sites"
  meant the FDIS sites. With the sentences reordered, its antecedent is now "the 3,637 sites where the FWA width is
  `MODELLED`", which says the field-measured widths are the modelled ones. Fix: "widths are FDIS sites" (0 words).
  - **Rule:** none
- **[severity: fragile]** `research/fdis_export.md:322`: "(#403; routes: `scripts/0250`)". "Routes" has no referent: the
  clause it pointed back to ("and reach the forms three ways") is gone, so a reader cannot tell routes of what. Round 3
  changed this sentence. Fix: "(#403; how recorded: `scripts/0250`)" (+1 word).
  - **Rule:** none
- **[severity: fragile]** `research/fdis_export.md:269`: "the full network (#92's build, `1bd35829`)". The old text read
  "#92's evidence build". `1bd35829` is the md5 of that build's visit table (the header of
  `scripts/logs/habitat/20261030_site_gradient_check.txt`), and beside "full network" a bare "build" plus eight hex
  characters reads as a link build or commit. Fix: "#92's evidence build" (+1 word).
  - **Rule:** none
- **[severity: fragile]** `research/fdis_export.md:263`: the `log r` and ratio columns lost their population. The deleted
  specification paragraph said they are over pairs where both readings are above 0. The lead-in now gives the rows as
  16,279 visits (and every visit with both readings), so the two columns read as over all of them; the log drops 185,
  487 and 337 zero pairs from the three rows. Fix, in the table header only (0 words): "log r (both > 0)" and
  "ratio p10–p50–p90 (both > 0)".
  - **Rule:** none

The cut that pays for the three added words: "row by row on 2026-12-15" to "on 2026-12-15" (`research/fdis_export.md:323`,
-3 words). "Reads each of the 98" already says it, and `scripts/0250`'s header states "read row by row".

## Enumeration

Walk table: `review-round4/walk.md` in the session scratch folder.

| part | rows | how built |
|---|---:|---|
| 1. new or changed sentences, bullets, header clauses and table rows | 76 | sentence-level set difference against cd5d903 |
| 2a. old units gone or changed | 88 | the reverse difference |
| 2b. code spans and figures gone from the file | 24 | token difference |
| 3. tracked citers of the file, its sections or a changed fact | 20 | `git grep` |

What holds:

- The figures in new or changed wording match their log, header or data file. 45 of 68 recomputes from
  `data/fiss_fdis_overlap.csv`.
- Every deleted statement was found in a tracked home.
- Every tracked citer still matches. "91 sites" is restated nowhere else.
- The public sweep (`tree` and `commits`) reports no hits for home paths, host names, private repository names or client
  identifiers.

Looked at and not counted:

- The probe table's "old pick a placeholder" lost the deleted sentence that glossed a placeholder line as `999`. It
  still reads as a kind of line.
- The 100 m workbook flag left the file. `scripts/0240`'s header, `scripts/0250` and `CLAUDE.md` hold it.
- `planning/active/progress.md`, "Statements deleted", gives `data-raw/site_gradient_check.R` as the home of the other
  two evidence hashes. They are in the header of the 2026-10-30 log, not in the script.

Not verified:

- Figures in sentences and tables the fold left unchanged were not re-derived.
- Nothing that needs the database or the bucket was run (public reads, what `v3` holds, the md5s `PULL=TRUE` writes).
- Open issue bodies were not walked for facts taken from this file (only #329's was read, to check the note about
  `research/field_gradient.md`, which holds).
