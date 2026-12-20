# Code-check round 2 (#312)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: by heading, 9 read ("Moving prose into a code chunk hides it from tools that scan the document";
  "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"; "knitr and pandoc rewrite a caption:
  `fig.cap` is evaluated late, and `alt` copies it"; "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical
  form is locale-dependent"; "`$` on a list partial-matches, so a longer sibling key answers for a missing one";
  "`nzchar(NA)` is TRUE — non-empty checks silently pass NA"; "A duplicate knitr chunk label fails the build, and
  reading the diff will not find it"; "Tests that silently do not run"; "A `skip_if_not()` skips only its own
  `test_that()` block"); the rest not read (no tool, shape or pattern of theirs in this diff).
- code-check-shell.md: 0 headings read (the diff has no shell).
- code-check-spatial.md: 0 headings read (the diff has no spatial code).
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped); no other heading.

Round 1's four fixes were checked and hold: `link` v0.106.1 to v0.107.0 changes exactly GR rearing's slope (0.0349 to
0.0549), CH rearing's MAD floor (0.28 to 0.5) and GR spawning's width (4 to 3) in `default`'s thresholds; the
`smoke_tol_null` label matches `knw_tune_smoke()`'s `null_ratio` check; the new guard makes the "every other species
`link` models" bullet exactly the `no_response` keys; and the 200 m sentence matches `knw_tune_repick()`
(`ok_d[1]`, the first region rule in departures-then-score order whose `exc_d` is NA or at least `d_floor`).

## Findings

- **[severity: bug]** vignettes/tuning-method.Rmd:183-185 (the new **stream line** term), :~460 (#lost, "on a stream
  line (not in a river polygon, ...)"), and vignettes/tuning-chinook-rearing.Rmd:56 with its use at :427 ("ordinary
  stream lines (`r line_words`)") — the definition the articles give for the lines the tuning scores omits half the
  code's test. `.tune_base()` (R/tune_run.R) keeps a visit only if its edge type is in `edge_stream`
  (1000;1100;2000;2300) **and** it is in no river polygon, wetland of 1 ha or more or lake of 100 ha or more. The
  articles state only the waterbody half, then say "the tuning scores the sites on stream lines". Measured on the
  worktree's `data/fdis/derived/visits_link.csv`: of the 29,927 visits with an area in range that sit in none of
  those waterbodies, 592 (2.0 %) are on other edge types and are not scored (336 on 1200 lines, 114 on 1050, 65 on
  1410, 44 on 1450, and others), so the sentence names a set the code does not score. The Terms section already
  lists the edge-type codes, so the definition can name `edge_stream`'s.
  - **Rule:** none

- **[severity: bug]** vignettes/tuning-outcomes.Rmd:147-148 — "Their spawning sites are mostly on relatively low
  slopes [@mcphail_baxter1996reviewbull, p. 5]" misreads the cited row (`data/literature_evidence.csv` data row 74,
  file line 75): "Where spawning has been observed (mostly in the Columbia system), the sites are characterized ...
  by relatively low gradients". In the source "mostly" qualifies where spawning was observed (the Columbia system),
  not the share of sites on low slopes, so the sentence turns a regional caveat into a frequency the source does not
  state, and drops the caveat. The article's later "the low slopes where spawning sites have been described" is
  supported; this sentence is not as written.
  - **Rule:** none

- **[severity: bug]** vignettes/tuning-outcomes.Rmd:220 — "river-dwelling grayling centre on fry rearing areas in the
  low-slope middle reaches of larger tributaries" states as fact what the cited row hedges (data row 1195, file line
  1196: "Fluvial grayling populations in Williston watershed appear to be centered around fry rearing areas"); the
  row's note adds that the study behind it found gradient a poor predictor of juvenile occurrence. Dropping "appear"
  makes the claim stronger than its source.
  - **Rule:** none

- **[severity: bug]** inst/method/settings.csv:65 (`bridge_gradient`, printed in the methodology article's settings
  table) — the new label "Steepest single segment the connectivity step crosses between rearing and its spawning"
  says the 5 % limit holds on every connection. In `fresh` the limit applies only to the downstream trace
  (`frs_cluster()`'s `bridge_gradient`: "Upstream check is boolean (no gradient constraint)"), and `link` 0.78.1's
  `default` runs every clustered species with `cluster_direction` `both`, so rearing connected to spawning upstream
  crosses any slope. The article's own Terms entry ("spawning upstream of it, or within 10 km downstream over no
  segment steeper than 5 %") is right, so the table row and the Terms entry now disagree.
  - **Rule:** none

- **[severity: bug]** vignettes/tuning-method.Rmd:529 — "Crews measured the slope of the channel at 18,759 of the
  45,529 sites kept after every step above". `sgm$placed` is 45,529, the general funnel's last count
  (`no_link_segment`), before the per-species keep the #lost section describes just above it (stream line, fished
  area, range, no blocking code, no natural barrier) and before step 7's population, so "after every step above" names
  a smaller set than the number counts.
  - **Rule:** none

Checked and found true (no finding): the outcomes article's every key-level claim against `method.rds`'s `outcomes`
(rules, change signs, `beat`, `grade_withheld`, `checks_away`, `checks_not_run`, `groups`, `groups_both`); the
`bcfishobs_lift` sentences (the point lift, not only its lower bound, is negative for BT spawning, GR and WCT rearing);
the `default_tuned` sentence against `link` v0.112.1's README and thresholds; `default_parent` from v0.81.0 and its
four-group proof; the cuts table against `cut-full-top` (v0.78.2) and `cut-min` (v0.78.1) and v0.78.1's access
gradients; the edge-type words against `whse_basemapping.fwa_edge_type_codes`; the spawner-evidence, `fe`, penalty,
redraw (bootstrap of groups with replacement), `mad_pick` and connectivity Terms against `knw_spawner_evidence()`,
`knw_tune_score()`, `knw_link_flow()` and `fresh`; the relabelled `regulated_edges`, `flow_parent_edges`,
`snap_limit`, `snap_limit_code`, `cw_agree_min`, `grade_ref` and `spawn_codes` against their code; step 8's stability
sentence against `x$stability` (guarded); the #bayes hub paragraph against the spoke's answer; the literature rows
behind the bull trout rearing, chinook (Kirsch), coho (Porter) and steelhead (Cooney and Holzer) sentences; the
hub-spoke links and menu order the new tests hold; `.knw_report_outcomes()` against the README rows it replaced; chunk
labels unique in every article; the research pages' pins of `settings.csv` and `R/tuning_report.R` equal the files.

index, diff and changed files read from file
