# Code-check round 1, branch for #235/#236 (PSCIS stream slope against link's gradient)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped).
- code-check-r.md, by heading: "`on.exit()` at a script's top level never fires"; "Postgres row order is never fixed
  unless the query fixes it, so a pick, a float sum and a presence check can each depend on it"; "`system2(stdout = TRUE)`
  warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "Inside a dplyr verb, a
  column named like a local variable wins"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each
  other"; "An `information_schema` lookup by the literal table name misses what Postgres resolves". 6 read, the rest
  (about 140) not.
- code-check-spatial.md, by heading: "FWA `upstream_route_measure` misses the next segment's start"; "A Freshwater Atlas
  main stem's downstream end lies on the receiving river's centreline, not at the confluence"; "A relation between FWA
  watershed codes is not a place". 3 read, the rest (about 120) not.
- code-check-shell.md: no heading read (the diff has no shell code beyond `system2("git", ...)`, covered by the R
  heading above).

Sources checked beside the diff: link v0.78.2 `R/lnk_pipeline_pscis_build.R`, `R/lnk_points_snap.R`,
`R/lnk_pipeline_crossings.R`, `inst/extdata/configs/default/config.yaml` (no diff in `R/` or the default config between
v0.78.1 and v0.78.2; the installed xref CSV's md5 equals v0.78.2's); installed fresh 0.57.0 `frs_candidates_pick()`;
this repo's `R/link_place.R`, `R/parent_read.R`, `R/link_walks.R`, `R/site_gradient.R`, `R/build_record.R`;
`research/minimal_network_tuning.md`, `research/fdis_export.md`; the committed log.

The placement equivalence holds as far as I can read it: Steps 1 to 4 are province-wide in link too (identical in every
group's schema); the AOI filter, DBSCAN (`OVER ()` on a one-group table = `PARTITION BY watershed_group_code`, and
`DISTINCT ON (group, cid)`), the position de-dup (per group, `NOT EXISTS` with the group equals link's `NOT IN` within
one group's table), the province-wide deletion of every xref id (link stages the whole CSV in every group and deletes by
id regardless of where the xref row lands), and the xref insert (`DISTINCT ON (group, id)` with the group taken from
the modelled crossing in branch A and the stream in branch B, equal to link's per-AOI branch filters) all match, in
link's order. Helper return shapes are used correctly (`knw_link_place()$placed/$species_access/$overlap`,
`knw_parent_read()` one row per full segment with `wsg` and a `provenance` attribute, `attr(walks, "cache")` as a named
numeric, `knw_gradient_agree()` / `knw_gradient_flips()` one-row tibbles). Every `DISTINCT ON` ends on a unique key or
mirrors link's own order.

## Findings

- **[severity: bug]** data-raw/pscis_gradient_check.R:365-368 (diff lines 394-397), and research/field_gradient.md,
  "Caveats", "The population" bullet — the funnel line counts negatives and zeros over `pl` (crossings *placed*, with
  or without a slope) but prints them as "of those" of all 13,097 assessments with a slope, beside an overall "kept"
  count from the database. The log line therefore reads "13097 with a stream slope; 49 of those negative (dropped),
  830 zero (kept); placed 10919 of the 13028 kept", and 13,097 − 49 ≠ 13,028: the province-wide negatives are 69
  (13,097 − 13,028, and `planning/active/findings.md` counts 69 negatives and 936 zeros), the 49 and 830 are the placed
  subset's. The research file restates it as "13,097 of 19,905 assessments carry a slope; 49 negatives (entry errors)
  are dropped; 10,919 of the rest are placed", a wrong count. Count the negatives and zeros from
  `whse_fish.pscis_assessment_svw` (as the kept count already is), or label them as the placed subset's, and fix the
  research sentence.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: bug]** research/field_gradient.md "The answer" paragraph ("it confirms #121 rather than adding to it: the
  published gradient beats the whole Atlas line's and the full segment's own") and "What it shows", first bullet ("The
  published gradient is the best of the three ... as at FDIS sites"); NEWS.md bullet ("ahead of the full segment's own
  gradient") — the log does not support the superlative against the full segment. On the stream branch the full segment
  below ties the published reading on rank r (0.581 against 0.581 above and 0.582 below) and beats it on both absolute
  differences (median 2.6 against 2.8 points, p90 12.2 against 13.4; the full segment above's p90 is 13.1); the
  published reading leads only on log r (0.587 against 0.568). And "confirms #121" contradicts the file it cites: at FDIS
  sites the full network's own segment ranked better than the minimal one (0.690 against 0.678,
  research/minimal_network_tuning.md:198), so at FDIS sites the published (minimal-parent) reading did not beat the full
  segment. Only the confirmed-within-25 m subset (0.711 against 0.696) puts the published reading clearly ahead. State
  which statistic each comparison is on, and drop "best of the three", "beats ... the full segment's own" and "as at FDIS
  sites" for the full segment, or restrict them to the statistics and subsets that show it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** data-raw/pscis_gradient_check.R:480 (diff line 509, `link_cut = ... abs(d0 -
  fwa_line_start_m) > 1`) — "the break is not an Atlas line's own start" is tested against the start of the line the
  PSCIS snap *picked* (`f.downstream_route_measure` of `p.linear_feature_id`), not the line the segment above belongs to.
  A crossing snapped to within 1 m of the top of its picked line (the snap's `CEIL(GREATEST(drm, FLOOR(LEAST(urm,
  ...))))` lands there for a point at a junction) has its "up" segment on the next Atlas line, starting at that line's
  own start, yet `d0 - fwa_line_start_m` is the picked line's whole length, so it is counted as link's cut. The log's
  "10515 of 10533 (99.8 %)" and the research file's "99.8 % of those at a cut of link's own rather than an Atlas line's
  start" can be inflated by an unmeasured amount. Test `d0` against the start of the line `segment_linear_feature_id`
  names (which `knw_link_place()` returns and the script drops), or against any Atlas line on the blue line starting
  within 1 m of `d0`.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** data-raw/pscis_gradient_check.R:325-329 (diff lines 354-358) — the log says a crossing placed
  in two groups by the xref is "kept in the group its modelled crossing names", but the code keeps whichever row sorts
  first: both rows are `placed_by == "xref"`, so `arrange(stream_crossing_id, placed_by != "xref")` leaves them in the
  query's order (`ORDER BY p.stream_crossing_id, p.watershed_group_code`) and `distinct()` keeps the alphabetically first
  group, not branch A's (modelled crossing's) group. No case occurred in this run (0), so no number moves today; on a
  later PSCIS or xref the log would state a rule the code does not apply. Carry `branch_rank` (or the modelled crossing's
  group) through the insert and keep on it, or reword the message.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/field_gradient.md, "Caveats", "Placement" ("The reproduction is exact where link's
  output can be checked") — the barrier check is cited in one direction only (every one of link's 10,121 barrier rows has
  a crossing placed here within 1 m). The log's converse line shows 80 of the 10,000 crossings PSCIS calls a barrier or
  potential barrier, placed here, at none of link's barrier rows; the write-up does not say what they are (link's
  barrier-status overrides would explain them; a misplacement would contradict "exact"). Account for the 80 or narrow
  "exact" to the two checks that are one-to-one (the barrier rows, the leftover working picks by id).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: security]** planning/active/findings.md:33 (diff line 684) and planning/active/progress.md:14 (diff line
  765) — both name the local `~/.pg_service.conf` entry the run used (a machine-local connection config name), in a
  public repo. The host label beside it has precedent in `planning/archive/` and the repo's CLAUDE.md lets `planning/`
  name hosts, but the plan's own decision (task_plan.md, "Runs on the database's host") keeps service names out of
  commits, and a service entry is local connection configuration rather than a measurement label. Replace with
  `PGSERVICE=<entry>`.
  - **Rule:** none

Not findings (checked): the log's S3 URL is wet's public manifest, already in tracked grade records; the FDIS evidence
path in the log is under `~` (allowed by CLAUDE.md) and its md5 prefix equals the published grades' first evidence md5;
every other number in research/field_gradient.md, research/README.md and NEWS.md matches the committed log or
research/minimal_network_tuning.md; the `dn` read's 0.01 m tolerance on link segments' `upstream_route_measure` sits
inside the 9.3 mm worst case the spatial rule names, and found 10,822 of 10,847 (the 25 misses all at a line's mouth).

index, diff and changed files read from file
