# Task: Backlog move 15: PSCIS stream slope against link's gradient (#236)

**If we do it:** link's segment gradient is checked against the stream slope crews measured at assessed road
crossings, the second field check after #121's FDIS sites, and the first piece of the gradient track. **If we never
do:** the gradient every habitat rule reads is checked against electrofishing sites only.

Batch 24 of `planning/backlog.md`, one member: #235 (PSCIS stream slope at assessed crossings against link's segment
gradient), member 1 of the gradient track (#70). One phase per batch, one PR.

## Decided at the gate

No plan gate in this pane: a running coordinator dispatched this park (`park review`), so the draft below goes to the
coordinator's plan gate. The Plan review ran before the baseline (`planning/active/review-plan.md`); what it changed is
folded in below and marked "(review)". Decided in the plan as mechanism (one line of why each):

- **What `STREAM_SLOPE` measures is read, not chosen.** It is a fact about the Province's form, settled by reading
  the field guide in Phase 1 before any number is compared. A web search on 2026-11-28 found only FPInnovations'
  culvert-assessment pamphlet, which points to the Ministry of Environment's *Field Assessment for Determining Fish
  Passage Status of Closed Bottom Structures* (4th ed., 2011) and its field card, and says a slope under 4 % is read
  with a level to 0.1 %; it does not say where along the stream the slope is taken. The comparison covers both sides
  of the crossing, so either answer is served. **Fallback (review):** if the guide cannot be had or does not say where
  the slope is taken, record "not stated" with what was read, report both sides, and go on.
- **A script of its own, `data-raw/pscis_gradient_check.R`, not an extension of `site_gradient_check.R`.** That
  script reads no database and is held to the FDIS evidence's md5s and each key's tracked population; the crossings
  need a database placement and have no species outcome. The two share one code path for the statistics:
  `knw_gradient_agree()` and `knw_gradient_flips()` (`R/site_gradient.R`, unchanged).
- **No new export (review).** The placement and the comparison stay in the script, as `0230` keeps its snap: only code
  that has run on two regions graduates to `R/`, and this is one check. `R/pscis.R` is not edited, though the move's
  Touches named it; a placement that a later member reuses graduates then.
- **Both of link's networks, and the Atlas line.** The published rules read the full segment through its minimal
  parent's slope (since 2026-11-13); the full network (`fresh_default`, run `20261103_163715-269b585a`) cuts a segment
  at most crossings, so its segment there starts or ends at the road. Each number names its network and build.
- **Runs on the database's host**, the one holding both published schemas, wet's 2026-10-24 load and the walk cache;
  `knw_db_latency_check()` guards it, and the run never sets `REMOTE=TRUE` (review). Host and service names stay out
  of the script, the log, the research file, commits and the PR (`RUN: PGSERVICE=<entry> Rscript ...`, as
  `data-raw/grayling_segments.R` writes it).
- **The per-crossing table stays untracked** (PSCIS is "Access Only", `inst/NOTICE.md`): an ignored
  `data/pscis_gradient/`, given its own `.gitignore` entry first (review: nothing ignores it today); only the log's
  aggregates and the research file are tracked.
- **The field guide joins the group library** before it is cited, by `/zotero-api`, and the research file cites it by
  its Better BibTeX key.
- **Placement acceptance is set before the run (review).** A crossing is "confirmed" when its PSCIS `stream_name`
  matches the snapped line's `gnis_name` or it sits within 1 m of one of link's PSCIS barrier positions on the same
  blue line. If under 70 % of placed crossings are confirmed, the write-up leads with placement as the larger error
  and states the model's agreement on confirmed crossings only.

## Open decisions

1. **How the crossings are placed on the network** (review: a workaround for a gap in link's contract, so it is the
   owner's). link matches PSCIS to streams inside each group's working schema (150 m, five candidates, name and
   width/order scores, a pull to the modelled road crossing within 100 m, de-duplication, its hand-made xref
   corrections) and keeps no such table in its output schemas: `fresh_default` and `fresh_default_minimal` hold only
   `barriers_pscis_unified` (10,121 barrier rows, no `stream_crossing_id`), and the 126 `working_<wsg>.pscis` tables
   on the database are leftovers no run record names. Options:
   - **(a, recommended)** File an issue in link asking it to keep its PSCIS placement (`stream_crossing_id`, blue line,
     measure, snap distance, scores) in its output schemas, and meanwhile reproduce link's pick in the script
     (`fresh::frs_point_snap(num_features = 5)` into a scratch table, link's score SQL and pick order with
     `fresh::frs_candidates_pick()`, its xref corrections from `lnk_load_overrides()`), named as the stand-in for that
     issue. Costs some SQL copied from link until link keeps the table.
   - **(b)** Nearest stream within 150 m with `fresh::frs_point_snap()`, plus the placement measures below. Simplest;
     a crossing on a small tributary beside a road often snaps to the parallel mainstem, a biased error.
   - **(c)** Call link's internal PSCIS build into a scratch schema per group. Exact, but an unexported function of
     another package.
   Phase 1 asks this before its placement task; the tasks after it hold for any answer.

## Phase 1: Batch 24, #235 PSCIS stream slope against link's gradient

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 236 236-backlog-move-15-pscis-stream-slope-again --batch 24` (T from `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions` and stop.
- [ ] Add `data/pscis_gradient/` to `.gitignore` with a comment naming PSCIS's "Access Only" terms (as `data/hagen_segments/`'s entry does); confirm with `git check-ignore -v data/pscis_gradient/x.csv` (review).
- [ ] Settle what `STREAM_SLOPE` measures: find and read the 2011 field guide (4th ed.) and its field card (and the PSCIS user guide, v2 2017, where it defines the field): where the slope is taken relative to the structure, over what length, with what instrument and resolution. File the guide to the group library and record the definition, with page, in `findings.md` (fallback above). Then the values: 13,097 of 19,905 assessments carry one (2026-11-28), median 5 %, range −40 to 100, 936 zeros and 69 negatives (review's count); decide from the guide which are sentinels and set the filter as one named constant in the script (review).
- [ ] Ask the owner Open decision 1 if still open, then write the placement in `data-raw/pscis_gradient_check.R` as answered. Whatever the answer, log by snap-distance band (0–10, 10–25, 25–50, 50–150 m, as `0230` bands its snaps) (review): name agreement (PSCIS `stream_name` against `gnis_name`), width–order compatibility (`downstream_channel_width` against `stream_order`, link's −100 cases), distance to the nearest modelled crossing on the snapped blue line, agreement with link's barrier positions (within 1 m of a `barriers_pscis_unified` row on the same blue line), and agreement with the leftover `working_<wsg>.pscis` picks by `stream_crossing_id` (same blue line, measure difference; said to be unrecorded). The funnel counts every assessment before any filter.
- [ ] The segments (review: `knw_link_place()` only ever takes the segment at or above a point). Rename `stream_crossing_id` to `site_visit` for the call. On `fresh_default`: `knw_link_place()` gives the segment at or above (`id_segment`, `segment_downstream_m` as d0, `segment_start_offset_m`); "at a break" is `abs(segment_start_offset_m) <= 1`; only there, read the segment below with SQL on `fresh_default.streams` (same group and blue line, `abs(upstream_route_measure - d0) <= 0.01`), NA and counted where d0 is about 0 (the line's mouth); off a break the point lies inside one segment, reported once as the containing segment. Columns by side, `full_up` and `full_dn`. The published reading is the full segment's minimal parent gradient by `knw_parent_read(conn, "fresh_default", "fresh_default_minimal", keys = )` (review), for both sides, beside a direct placement on `fresh_default_minimal`, with the straddles where they differ counted. The Atlas line's gradient (`fwa_gradient`) as the sensitivity. Report the at-break share beside the share whose break is not an FWA line's own start, as an upper bound on agreement with link's cuts: link cuts only crossings in its break order and its filters keep, so the share measures both (review).
- [ ] The builds held, not only recorded (review): `knw_build_record()` with `run_uid` from `data/thresholds.csv` (`20261102_203300-60ab009d` for `fresh_default_minimal`) and `20261103_163715-269b585a` for `fresh_default`; the knowledge commit and dirty state stamped as `site_gradient_check.R` does; fresh and link versions; PSCIS's provenance (rows, rows with a slope, newest `assessment_date`, md5 of the sorted `(stream_crossing_id, stream_slope)` pairs).
- [ ] The stream branch for crossings (review): `edge_stream` from `formals(knw_tune_run)`, and no river, lake, wetland or manmade polygon (`segment_waterbody_key` joined to those polygons); the fished-area filter does not apply, and the log says so.
- [ ] Distance above a large river (review: #121 has none to copy): `knw_link_walks()` with a connector function, `starts` of the crossings' blue line and measure, source `pick` (the register's `walk_q`), sizes 1 and 3 m³/s (the published exceptions'), `cache = "knw.walk_cache"` (it writes new rows to the shared cache: say so); check the walk's flow load equals the build record's `discharge_load`. Classes ≤ 250, 250–1,000, 1,000–2,000, > 2,000 m, none found.
- [ ] Compare through `knw_gradient_agree()` with `meas = stream_slope / 100`: rank correlation, log correlation and the ratio's p10/p50/p90, against the parent gradient (up and down), the full segment (up and down), the direct minimal segment and the Atlas line; by gradient class on the tuning's ladder, stream order, distance class, crossing type, at a break or not, and snap band; again on confirmed crossings under 25 m (review). There is no second reading at a crossing, so no yardstick like #121's: say so, and as context set PSCIS slope against FDIS `gradient_pct` where an FDIS visit sits on the same blue line within 200 m (review).
- [ ] Flips with `knw_gradient_flips()` at each published gradient limit (`data/thresholds.csv`), against the parent gradient (the Atlas line as sensitivity), over crossings on the stream branch in that key's groups (`data/thresholds_groups.csv`, all in range already) with `access_<sp> > 0` read on the segment below the crossing (review: above a barrier crossing access is 0), each key's ladder from `data/tune/<key>_tune.csv`. Beside every number, the road fill and where the slope is taken.
- [ ] Log to `scripts/logs/habitat/<yyyymmdd>_pscis_gradient_check.txt`; the per-crossing table to `data/pscis_gradient/`.
- [ ] Run it on the database's host; read the log against the definition and the placement acceptance before writing anything.

## Phase 2: Write-up

- [ ] New research file for the gradient track, `research/field_gradient.md`: header (`**Verified:**`, `**Issues:** #235, #236, #70, #121`, `**Produced by:**` the script and log); a plain-language walk first (what link reads, what was asked, how it was judged, what was found, what it is not), then the tables, the caveats (road fill, where the slope is taken, placement and its agreement with link's cuts, no yardstick) and the specification. Set it beside #121's FDIS result on the published network, `research/minimal_network_tuning.md`'s rerun (rank r 0.678; log `scripts/logs/habitat/20261103_site_gradient_check.txt`), and link `research/fdis_export.md`, naming the build each number holds for (review).
- [ ] A row for it in `research/README.md`; a pointer from `research/fdis_export.md`'s gradient section to the new file.
- [ ] `NEWS.md` bullet under the development heading; lintr on the new script; the full test suite (nothing in `R/` changes, so `document()` and `check_pkgdown()` only confirm that).

## Owed at the end (reported, done after merge)

- [ ] Mark #235 done in #70's Members table, and name the next member (FISS workbook gradients, waiting on #34).
- [ ] With Open decision 1 answered (a), the link issue's number in `research/field_gradient.md` once filed, and the stand-in placement replaced when link keeps the table.

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the placement by its measures and the acceptance level set above, logged; the segment
below by a spot check of five crossings' up and down segments against `fresh_default.streams` by hand; the statistics
by the shared helpers' existing tests (unchanged); the builds by `knw_build_record()` refusing another run; every count
in the research file read from the committed log. The PR body carries `Closes #235` and `Closes #236`.
