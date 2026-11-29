# Code check, round 1 (#231, branch diff against origin/main)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (tables and evidence blocks skipped); 24 other H3s not read.
- code-check-r.md, by heading, 10 read: "A database driver's value is not a base R type — and it fails twice";
  "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "`vapply(..., USE.NAMES = FALSE)`
  strips ALL dimnames, row names included"; "knitr and pandoc rewrite a caption: `fig.cap` is evaluated late, and `alt`
  copies it"; "Read-back shape must match write-back shape"; "Moving prose into a code chunk hides it from tools that
  scan the document"; "Cross-function consistency for label/string normalization"; "Inside a dplyr verb, a column named
  like a local variable wins"; "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are";
  "`\<` and `\>` are word boundaries in R's default regex, not escaped `<` and `>`". 124 not read.
- code-check-shell.md: none read (no shell in the diff); 75 not read.
- code-check-spatial.md: none read (the only spatial code is an FWA SQL query on route measures); 99 not read.
- the shared writing.md: "State each claim by the code's definition" and "Check that each guard covers the set its sentence
  names", in full.

What was checked against code or data: `knw_tune_repick()` and `knw_tune_grid()`'s departures (three parts, ties to the
lower score, the `d_floor` move); `knw_tune_smoke()`'s coefficient check (every non-group coefficient, so the new
`smoke_coef_max` label is right); `0330`'s `STRUCTURES`/`TUNED_AS` defaults against the `structures` row and `tuned_as`
note; `knw_compare_rules()`'s `door` against the article's definition; the walk SQL's hop against the article's
definition; `knw_grade()`'s cap and reference quantile against the chinook article's grade definition; link's
`default` access gradients (all at least 15 %, chinook's 15 %) against "slopes chinook cannot pass"; the CH tune
table's exact-rule and slope bootstrap shares (0.095 and 0.44); `0240`'s new query, join and select (bigint returned as
numeric, no `flag_` duplication, `sites.rds` has no `upstream_route_measure` to clash with the archive's shared-column
check); the local rerun's `fdis_sites.csv` (columns 6 and 7, 5,240 without a span, 1,249 capped, no span below its
downstream measure); `lab()`'s escaping order and every caller's tooltip; `code_html()`'s callers; the stream-splits
anchor; the cut-points bundle's `parent` pick equal to `minimal` (guarded at line 92).

## Findings

- **[severity: bug]** vignettes/tuning-stream-splits.Rmd:160 — new sentence "For someone using this package's
  thresholds, each slope limit is the best fit for the slopes it was tuned on" widens the chinook-only claim of the
  "What does it mean for someone using the thresholds?" section (line 576, where it holds: each chinook setup's pick is
  that setup's best scorer) to every published threshold, and for three of the seven fitted keys it is false. The
  choice is the close call with the fewest departures from `link`'s current definition, not the best scorer
  (`knw_tune_repick()`, which the same article states at line 527), and on the tracked `data/tune/*_tune.csv`:
  BT rearing publishes `g<=0.1049` where the best scorer has `g<=0.2`; CO rearing `g<=0.0549` against `g<=0.04`;
  ST rearing `g<=0.0849` against `g<=0.0549`. No guard covers it. Fix by scoping it to chinook rearing (as the later
  section is), or by saying what the limit is for every key ("each slope limit was chosen on the slopes it was tuned
  on").
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** vignettes/tuning-method.Rmd:160 — "Two more terms recur." is followed by four defined terms
  (watershed group, segments, minimal network, full network), each in bold. A count in the article's own prose that
  its next sentences contradict.
  - **Rule:** none

Not a finding, noted for the record: NEWS.md says the published run's evidence "is archived under a new id" and that a
checkout restores with `PULL=TRUE scripts/0336-archive.R`; the branch does not yet carry the appended
`data/archive_index.csv` rows, so until task_plan.md's Phase 7 archive runs, a restore brings back the old
`fdis_sites.csv`, which the rebuilt `method.rds` no longer pins (`test-vignette-data.R`'s `md5_local` fails there).
That is the plan's stated order (archive after review), so it needs only to land before the PR.

index, diff and changed files read from file
