# Plan review for #236 (batch 24, #235): PSCIS stream slope against link's gradient

Blockers raised: 2
Owner forks: 1

Plan agent, run synchronously before the baseline on 2026-11-28, read the plan against #236, #235, #121, #70,
CLAUDE.md and the code it names. Each finding with its verdict; probes are named where one was run.

## Blockers

- **B1. `knw_link_place()` cannot return the segment ending at a crossing.** Confirmed: its window is
  `downstream_route_measure - 1` to `+ start_window_m` above the point, then the containing segment
  (`R/link_place.R`). Folded: the segment below is read with its own SQL where the crossing is at a break; off a break
  the containing segment is reported once; columns `full_up`, `full_dn`.
- **B2. `data/pscis_gradient/` is not ignored.** Confirmed: `git check-ignore -v data/pscis_gradient/x.csv` exits 1.
  Folded: a `.gitignore` task before the first run.

## Owner fork

- **S1. The placement works around a gap in link** (it keeps no PSCIS placement in its output schemas). Accepted as
  the owner's (a gap in a first-party contract goes to the gate). Written under `## Open decisions` in `task_plan.md`
  with options (a) file a link issue and reproduce link's pick meanwhile, recommended; (b) nearest snap; (c) call
  link's internal build.

## Scope

- **S2. No new export for one check.** Accepted: placement stays in the script; `R/pscis.R` untouched. This drops the
  review's O1 (document and pkgdown order), G6 (fresh in Suggests: confirmed in `DESCRIPTION`, now the script's own
  version check) and A4 (the function's filter).
- **S3. One PR's worth; no fallback if the guide is missing.** Accepted: fallback written into the decisions.

## Gaps

- **G1. Nearest-snap failure modes unmeasured.** Accepted: measures by snap band and a confirmed-crossing sensitivity;
  the at-break share reported as an upper bound.
- **G2. The parent gradient read through `knw_parent_read()`.** Accepted.
- **G3. Builds held to run uids, PSCIS provenance logged.** Accepted.
- **G4. Distance above a large river unspecified.** Accepted: source `pick`, sizes 1 and 3 m³/s, classes, cache write
  said, flow load checked.
- **G5. Stream branch and flips population undefined; no access gate.** Accepted: waterbody join, `access_<sp> > 0`
  on the segment below, tune tables as input, `meas` named.
- **G7. Host and service names out of public text.** Accepted.
- **G8. No yardstick.** Accepted: said plainly, with nearby FDIS visits as context.

## Ordering

- **O2. Sentinels set after the guide, as a named constant.** Accepted.
- **O3. `.gitignore` before the first run.** Accepted (B2).

## Assumptions

- **A1. Not every crossing is cut.** Accepted, stated in the at-break task.
- **A2. Minimal segment is the parent only within straddles.** Accepted, straddles counted.
- **A3. The host's database holds everything; never `REMOTE=TRUE`.** Accepted.

## Acceptance

- **AC1. Do not rerun #121's numbers; cite the minimal-network rerun.** Accepted.
- **AC2. Placement acceptance before the run.** Accepted: 70 % confirmed.
- **AC3. Register, build-ignore and data-dir tests need nothing.** Noted.

## Files the plan names

planning/active/task_plan.md
planning/active/findings.md
planning/active/progress.md
planning/backlog.md
CLAUDE.md
.gitignore
R/site_gradient.R
R/link_place.R
R/link_walks.R
R/build_record.R
R/db_latency.R
R/parent_read.R
R/tune_run.R
R/tune_grid.R
scripts/0230-fdis-load.R
scripts/0310-evidence-build.R
data-raw/site_gradient_check.R
data-raw/grayling_segments.R
data-raw/pscis_gradient_check.R
data/thresholds.csv
data/thresholds_groups.csv
data/tune/BT_rear_tune.csv
data/tune/BT_spawn_tune.csv
data/tune/CH_rear_tune.csv
data/tune/CO_rear_tune.csv
data/tune/GR_rear_tune.csv
data/tune/ST_rear_tune.csv
data/tune/WCT_rear_tune.csv
inst/NOTICE.md
inst/method/settings.csv
NEWS.md
research/README.md
research/fdis_export.md
research/minimal_network_tuning.md
research/field_gradient.md
scripts/logs/habitat/20261103_site_gradient_check.txt
