# Code-check round 2 (#231)

## Checklist read

- code-check-python.md: in full.
- code-check.md: every H3 under `## Mechanisms` (prose, evidence blocks and `|` rows skipped); also "An assertion that
  matches an interpolated value cannot see the claim around it" and "Documentation Staleness". The other standalone,
  Security and Spreadsheets headings were not read (none names a tool or shape this diff uses).
- code-check-r.md: read "A database driver's value is not a base R type — and it fails twice", "`match()` treats NA
  as a matchable VALUE, so two unknowns join to each other", "A `data-raw/` script must load the source tree, not the
  installed package"; the rest of its ~135 headings not read (checked by index line against the diff: no glue, kable
  format, sub, regex-boundary or caption change is new here beyond what those cover).
- code-check-spatial.md: read "FWA `upstream_route_measure` misses the next segment's start"; the other ~98 not read.
- code-check-shell.md: no heading read (the diff has no shell).
- the shared writing.md: "State each claim by the code's definition" and "Check that each guard covers the set its sentence
  names", in full.

Checked against the code, all holding: the round-1 fixes (the stream-splits best-fit sentence is now chinook rearing
only, and `departures == "3"` on every setup at tuning-stream-splits.Rmd:104 makes the minimal pick that setup's best
scorer; "A few more terms"); `knw_tune_repick()`'s order (fewest departures, then lowest held-out score; on the tracked
tune tables `d_floor` moved no key's pick, so "the close call that changes the fewest parts" holds for all seven);
the chinook close-call sentence (`all(region$departures == 3)`, and CH's pick is the overall best scorer); the
`smoke_coef_max` label (every non-group coefficient, `R/tune_smoke.R`); the hop (the walk's step from a line's mouth to
its parent, `inst/sql/ch_dist_profile.sql`); the door (slope and size-or-allowance, `R/compare_rules.R:188`); the grade
(`pmin(rate / q95, 1)` over accessible reference segments); `0330`'s `STRUCTURES` default `reported` against the new
row; the FDIS and PCIC expansions; the new table row label "Sites on the habitat that caught chinook" against
`r_dflt_in` (detections over visits on the habitat); the boot shares (0.095 exact against 0.44 for the slope limit);
`0240`'s line-top query, `knw_fdis_span()` call and select (no `flag_` duplication; `0310`'s receipt hashes
`sites.rds`, not `fdis_sites.csv`, so the evidence receipt still describes its inputs); `lab()`/`code_html()` output in
the rebuilt `method.rds` (monospace `<text>` elements, no double-escaped `&lt;FONT`, no stray backticks); every anchor
the changed prose links; first-mention links of each package in the three articles; NEWS's issue numbers resolve to
this work (#202, #201, #115, #23, #112).

## Findings

- **[severity: fragile]** NEWS.md:22 — "A slope prints at one precision in all of them" is true of slope limits
  only. tuning-stream-splits.Rmd prints measured segment slopes with `grad()` at one decimal (lines 51, 357, 372-373)
  and at two in the profile figure's labels (line 459), beside limits printed by `lim()` at three significant figures;
  and the chinook article's `grad()` is `signif(, 4)` (line 71) where the method and stream-splits articles use
  `signif(, 3)` (they agree today only because every grid value has three significant figures or fewer). A public
  sentence stating more than the code does; "A slope limit prints at one precision in all of them" would hold.
  - **Rule:** none

Not a finding: tuning-method.Rmd:288's "a count of one part alone, such as the slope limit, would be higher" has no
`stopifnot()`, but it holds by construction (a share over a superset of draws is at least the exact rule's) and
strictly on the bundle (0.44 against 0.095).

index, diff and changed files read from file
