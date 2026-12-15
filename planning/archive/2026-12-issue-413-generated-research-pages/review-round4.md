# Code-check round 4 of #413: audit of the enumeration (`review-enumeration.md`) and of commit 93237d74

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (tables skipped); in full the sections "A guard's
  scope, escape hatches, and remedies", "A proxy is not the property", "An assertion that matches an interpolated
  value cannot see the claim around it". The other 23 stand-alone and security/spreadsheet headings not read (nothing
  in the diff uses them).
- `code-check-r.md`: read by heading for the shapes the diff uses ("Zero-length, empty, and unset…" via the
  mechanism, "`nzchar(NA)` is TRUE", "R's `yaml` returns a mixed int/float sequence as a list", "`ifelse()` with an
  all-NA test"); the rest (about 115 headings) not read.
- `code-check-shell.md`, `code-check-spatial.md`: no heading names a tool, shape or pattern this diff uses; none read.

Index, diff and changed files read from file.

## What was checked

- Every row of the enumeration's bull trout table against the rendered pages, `R/tuning_report.R`, `R/tune_run.R`
  (`.tune_base()`, `.tune_population()`), `R/spawner_evidence.R`, `R/compare_rules.R` (the change reasons and the
  stream-branch test), and the facts recomputed from the tracked tables (region allowance counts, departures,
  change-table rows, fold picks, `rule_196`, raw rates).
- Literature rows 70, 80, 82, 85, 86, 95, 98, 105, 107, 122, 123, 124, 188, 189 and 190 of
  `data/literature_evidence.csv` (quote and note) against each sentence citing them.
- Completeness: the 49 rendered block sentences of both pages are all in the table; every changed file in the diff
  against the "Other sentences" table.
- In a scratch worktree at HEAD: `test-tuning-report.R` passes (27 expectations, 0 failed, no error, no skip); stub
  blocks for `CO_rear`, `GR_rear`, `ST_rear`, `WCT_rear` render through `.knw_report_write()` with no refusal after
  round 3 (GR_rear's two groups with no `default` km are named and left out; CO_rear and WCT_rear print the withheld
  grade sentence).

## Findings

- **[severity: bug]** `research/tuning/blocks/chinook_rearing.yml:53` (rendered at
  `research/tuning/chinook_rearing.md:107`) — the branch changed chinook's left-open sentence to "the other tuned
  keys' pages sit beside it, listed in `README.md`." Of the six other tuned keys (`research/tuning/README.md` counts
  six fitted keys, chinook among them, and WCT_rear underpowered), only BT_rear and BT_spawn have pages; CO_rear,
  GR_rear, ST_rear and WCT_rear have none (their `page` cells are blank). So the sentence is false for four of the six,
  carries no expectation, and is missing from the enumeration's "Other sentences" table, which lists every other file
  the branch changed but not this block. It is the mechanism round 3 named, run the other way: a universal ("the other
  tuned keys' pages") written from the two pages this branch adds. Word it as what holds ("bull trout's two pages sit
  beside it; the README lists which keys have one"), or hold it with an expectation over the README's pages.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `research/tuning/blocks/bull_trout_spawning.yml` expectation "the change table holds
  river-polygon lines" (enumeration row BT_spawn-21) — the test is
  `any(grepl("river-polygon", facts$change$reason, fixed = TRUE))`, which matches the label
  `other (river-polygon branch or mixed)`. In `R/compare_rules.R:412` that label is the fall-through for every changed
  segment no other reason claims, stream-branch segments whose parts match no listed case included (a segment with a
  missing tuned or default gradient, for one, since an NA index assigns nothing). So the expectation holds whenever any
  segment falls through, whether or not one is on a river polygon, a large wetland or a lake, and the enumeration's
  "582 km gained on that branch" overstates what the row shows. The sentence it holds ("the comparison draws the rule on
  some of those lines") is plausible (582 km, 2.7 of them first-order, and the river branch takes the tuned gradient),
  but nothing tested shows it. Either reword to what the change table separates ("a gain the table does not assign to
  the stream branch"), or hold it with a fact that counts the non-stream-branch km.
  - **Rule:** code-check.md "A proxy is not the property"

## Rows checked and held (no finding)

BT_rear-01 to -27 and BT_spawn-01 to -22 otherwise hold by what their rows name. Points that needed the source
rather than the expectation, all of which held:

- BT_rear-02 "bull trout of any size": `.tune_population()` sets `U <- as.integer(present)`, no size or stage cut.
- BT_rear-06/23 "the close call with the fewest changes": two region rules share the minimum of one departure; every
  one-departure close call keeps 10.49 % and no allowance (every close call reads MAD), so the sentence holds for either.
- BT_rear-09/11/20: row 95's "<1% of species occurrences" above 15 % implies occurrences beyond 15 %, above link's
  10.49 %; rows 98 (22.5 %) and 190 (14.5 %) are above it too.
- BT_rear-14: row 124 says "Same search as spawn_mad_min", whose list is row 123; "a search" is scoped to that.
- BT_rear-15: rows 107 and 122 both state Isaak's threshold is a summer flow.
- BT_rear-21: 0.214 > 0.169 inside and 0.080 > 0.063 outside; a higher rate outside the tuned rule than outside
  `default`'s means the dropped streams' rate exceeds 0.063, so they hold bull trout.
- BT_rear-26: `.tune_base()` keeps edge types 1000, 1100, 2000, 2300 outside river polygons, wetlands and lakes; the
  rearing change table has 41.8 km gained and 12,223 km lost on through-wetland lines (1050, 1150).
- BT_spawn-02: `knw_spawner_evidence()` counts SP or ST at any date and M in August to October (Aug, Sep-Oct kinds).
- BT_spawn-03: 96 of 97 close calls carry the allowance; the minimum gradient is 0.11.
- BT_spawn-06/15: raw rates 0.2106 and 0.2097; `rule_196` is `width>=2|g<=0.0549|none`, `default`'s rule.
- BT_spawn-08, -09, -10, -12: rows 85, 80, 82, 188, 189, 86 and 70 read as the sentences say.
- BT_spawn-16: the five fold picks all start `width>=2|`, split 25 % and 13 %; folds 1 to 3 beat `default`.

The record's own count is off by one ("four sentences changed in this enumeration" names five rows, BT_spawn-15 and
-21 counted as one); it is a planning note, not published text, so it is not a finding.

## Round-3 fixes (93237d74)

The rewordings (any size; a search; steeper than link's limit; no causal "so"; the stream-branch bullet in both blocks;
the within-group clause cut) each hold against the code and rows above, bar the river-polygon expectation in the
second finding. The pages reproduce byte for byte from a fresh run.
