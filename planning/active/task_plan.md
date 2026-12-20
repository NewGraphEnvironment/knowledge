# Task: Low flow on segments: flag window flows near a need, or ask wet for a dry-year ratio (rest of #227) (#448)

**If we do it:** a segment's life-stage window flow says how low it gets in a dry year, or which segments sit near a
flow need. **If we never do:** segments carry only normal window flows (30-year means of mean days), which overstate a
dry year's low week most on the small streams where it falls furthest.

The issue asks for a choice between two ways, with the gauge table of #227 in hand: flag segments whose normal window
flow lies near a threshold of `research/flow_requirements.md`, reading a dry year by basin size from the gauge table;
or ask wet for a dry-year ratio carried to segments by region. Either way wet's monthly error is read first. The issue
has no comment that asks for anything (its one comment is the claim).

## Decided at the gate

No plan gate ran in this pane: the phases below were drafted by the planning session on 2026-12-20, reviewed by a
Plan review the same day (`review-plan.md`), and parked for the coordinator's plan gate. The route is the owner's and
is under `## Open decisions`; the phases are written for its recommended option, which narrows the issue's first
route to one need on one reach. That narrowing is scope, and decision 1 is where the owner accepts or refuses it. "If
decision 1 is answered (b) or (c)" below says what changes otherwise.

What the narrowing leaves out of #448, so nobody reads it as done: every segment but one reach; MORR, UFRA and COTR;
the life-stage window flows on segments (the need's own month replaces them); the lowest week; small streams as the
subject; the rerun of `data-raw/segment_window_flow.R`; and the percent-of-MAD needs (decision 2).

What the planning session decided inside that, each measured or read on 2026-12-20:

- **The need is the upper Bulkley's 1 m3/s in September.** Of the flow needs in `research/flow_requirements.md`, the
  rows stated in m3/s on a monthly mean for a place inside the four groups the timing table covers are evidence data
  rows 865 and 866 (coho and sockeye, average September flow, upper Bulkley); row 121 is the same source's general
  sentence, the one the issue names. The other m3/s monthly-mean rows are the Nicola's (862, 864) and Davidson
  Creek's (989, 990), which Phase 1 confirms lie outside the four groups.
- **The need's own month is its window.** Rows 865 and 866 are held to the average September flow, and no BULK row of
  `data/life_history_timing.csv` is September (coho migration has no end, sockeye has no migration row). So the
  segment side reads September's monthly mean, as `research/flow_requirements.md` says to compare a `monthly_mean`
  row, and the gauge side computes a September window. No timing window is classed.
- **The figure is probably a reading at one gauge, so the gauge leads.** The source's "7 of the past 13 years" is a
  count of years at a gauge, and the Plan review found a 13-year run at the Bulkley near Houston (08EE003) that
  returns 7 (on another HYDAT release, so the build recomputes it). The first result is therefore how often
  September runs under 1 m3/s at that gauge; the segment classes apply the gauge's figure as a local flow along the
  river, and the write-up says so.
- **The reach is the Bulkley mainstem above the Morice, to the top of its blue line.** A passage flow stated for a
  river is not applied to other streams that carry the same flow. In the Freshwater Atlas the Bulkley River is
  `blue_line_key` 360873822 and the Morice River 360885316 joins it at watershed code `400.431358.585806`. In the
  tracked BULK segments (`inst/vignette-data/bulk_segments.rds`) the blue line is 281 km, 227 km of it river-polygon
  lines (edge type 1250), and about 117 km lie above the Morice, where MAD steps from 112 to 14.6 m3/s: 9 km in
  lakes, 6 km in wetland, and about 23 km whose MAD is itself under 1 m3/s.
- **A dry year on the reach is read from the gauge on the reach, with the by-size reading beside it.** The issue's
  first route reads a dry year by basin size. In `data/window_low_flow_gauges.csv`, BULK's chinook spawning window
  (1 August to 15 September), lake outlets left out: the 8 gauges of 1,000 km2 and over keep 27 to 85 % of normal in
  a dry year (median 71 %), the 6 of 100 to 1,000 km2 32 to 87 % (median 61 %), the 9 under 100 km2 0.5 to 64 %
  (median 26 %). The 27 % is 08EE003 (2,319 km2), on this reach: its normal window mean is 2.10 m3/s, so its own dry
  year is 0.58 m3/s, under the need, where its size class's median gives 1.48 m3/s, over it. Basin size alone gives
  the wrong answer where it can be checked, so the flag uses the reach's gauge and reports the by-size class beside
  it as a measured check of that carrier.
- **`data-raw/segment_window_flow.R` is not rerun.** The flag reads only the reach's segments in September, which the
  new script reads from wet's published parts itself (`wet::wet_segment_monthly()`). wet's catalogue was built
  2026-12-05, after the 2026-11-15 build of the last run's log, so the old parquet would be stale in any case.
- **Tracked tables hold aggregates and gauge statistics, never a flow per segment, with two disclosures made on
  purpose.** The per-segment table stays in ignored `data/flow_window/`. The tracked reach table holds river km by
  class, and the log and write-up give one ratio of modelled to gauged flow at the gauge's segment. Both rest on
  modelled flow on Atlas segments, which `inst/NOTICE.md` lists under "Terms not yet settled" (#361), so Phase 4
  adds them to that bullet. NOTICE has no line for the aggregates of `data/tune/flow_window/`; this plan does not
  follow that silence.
- **The gauge side reuses the published method and proves it, on the published HYDAT release.** The stations are
  those the tracked gauge table lists for BULK's box, the constants are read from `data/window_low_flow_run.csv`
  (`normal`, `min_normal`, `min_p10`, `min_frac`, `hydat_release`), and the script recomputes one published window
  and stops unless it returns the tracked rows. The tables were written from HYDAT 2026-10-19; a machine's default
  copy can be an older release (2025-10-14 where this was planned), on which the medians and dry years differ with
  no defect present, so the script refuses any other release. ECCC served 2026-10-19 on 2026-12-20 and replaces it
  about quarterly.
- **wet is installed at its current release, for the record.** The installed wet is 0.13.1 and its release is 0.13.6.
  wet's `R/` is the same at both (no file differs), so the install cannot move a number here; the build installs it
  because an outdated first-party package is treated as a missing one, and reports both versions.
- **File names:** `data-raw/segment_low_flow_flag.R` (the name the backlog gave it), `data/segment_low_flow_gauges.csv`,
  `data/segment_low_flow_reach.csv`, `data/segment_low_flow_run.csv`, `research/segment_low_flow.md`.
  `research/window_low_flow.md` is 2,722 words by `wc -w` (the research-file check counts prose words only, so
  fewer) against the 3,000-word limit, so the segment result gets its own topic file;
  `research/flow_requirements.md` is over the limit, has its own open issue (#467), and is not edited.
- **For the coordinator:** the backlog's move names three files under Touches; this plan touches more (the three
  tables, the new research file, `research/README.md`, `scripts/README.md`, `CLAUDE.md`, `inst/NOTICE.md`,
  `NEWS.md`). `review-plan.md` lists them.

## Open decisions

1. **Flag the upper Bulkley need here, ask wet to carry a dry year to every segment, or both?** The issue's first
   route, a flag on every segment by basin size, is not offered: within one size class the gauges' dry year runs
   from 27 to 85 % of normal, and at the Bulkley near Houston the size reading says the 1 m3/s need is met in a dry
   year where the gauge says it is not. wet's monthly error points the same way: its routed flow reads high in late
   summer, so a normal flow near a need is likely already too high.
   - (a) Recommended: flag here, on that reach only. The research files gain how often September runs under 1 m3/s
     at the gauge on the upper Bulkley, and which stretch of the mainstem the model puts under it in a normal, a
     typical and a dry year. Every other segment still carries only its normal flow, and #448 closes with no issue
     left for them. Nothing is asked of wet and nothing published changes; reverting the pull request removes it.
   - (b) ask wet only. A new issue is filed in wet asking for a dry-year ratio on segments by its donor method,
     with the gauge table as the evidence. Here only the write-up of why is built, and #448 closes on that
     pointer; segments carry a dry year only once wet builds it. The wet issue can be closed again.
   - (c) both. (a) is built here and the wet issue of (b) is filed after the merge, so the reach is answered now
     and the other segments wait on wet.
   If not answered: the build follows (a) and files nothing in wet.
2. **File an issue for the percent-of-MAD flow needs on segments?** The 20 % of MAD standards and the Province's
   2022 classes apply to every stream, not one reach, and are a second analysis that this plan leaves out.
   - (a) Recommended: no issue now. The new research file says these needs are not set against segments, and a
     later sweep can raise it.
   - (b) file it now, in this repository, for the next sweep to place. Nothing is built; the issue can be closed.
   If not answered: no issue is filed, as (a).

## If decision 1 is answered (b) or (c)

On (b), the script holds only the by-size section of Phase 2 (it reads the tracked gauge table alone, with no HYDAT
and no database) and writes its log; Phases 1 and 3 and the rest of Phase 2 are not built. Phase 4 shrinks to: the
spread within a size class added to `research/window_low_flow.md`, its three pointers revised to say the segment
piece is wet's, named in words; this issue's body ticked with the decision, the monthly-error task citing the reading
of wet's file recorded in `findings.md`; and a new issue in wet, filed after the merge so it can cite the merged
file, whose body names wet's open issue on donor departures at ungauged sites and gives the request, the spread,
wet's own scores for carrying a window mean and a lowest week, and what knowledge would read. It is a new issue, not
a comment. On (c), every phase is built and the same wet issue is filed after the merge; in both cases it is listed
under `## Owed at the end` when the decision is recorded.

## Phase 1: The inputs and the source

Changed by the review: the HYDAT box is new (the review's blocker), the source box names its route and its outcomes,
and the reach and snap moved into the script (Phase 2).

- [ ] Install wet's current release (`pak::pak("NewGraphEnvironment/wet")`) and write the version before and after,
      and the catalogue's build (`attr(wet::wet_catalog(), "built")`), to `findings.md`
- [ ] Fetch HYDAT's 2026-10-19 release into a directory outside the repository
      (`tidyhydat::download_hydat(dl_hydat_here = )`, leaving tidyhydat's default copy alone) and run every HYDAT
      step with `HYDAT=` naming it. If ECCC now serves a newer release, stop the gauge side there: the tracked
      gauge tables cannot be reproduced, and whether to rebuild them on the new release is written under
      `## Open decisions`, in the owner's terms, before anything else is built on HYDAT
- [ ] Read the source, citation key `gottesfeld_rabnett2007SkeenaFish` (in `data/flow_members.csv`; its PDF text
      through the `flow` store or the group library's file), pages 6 and 7 and Figure 4, for evidence rows 121, 865
      and 866: what reach "Upper Bulkley River" names, which gauge the September flows are from, and which 13 years
      "7 of the past 13 years" counts. Write what the pages say to `findings.md` before any code reads the need,
      with one of two outcomes stated: the 1 m3/s is a reading at a gauge (the write-up then says the km by class
      apply a gauge figure as local flow), or it is stated for the river's own flow along the reach. If the source
      names no years, Phase 2 reports the 13-year run of the gauge's record that returns 7 and says it is inferred.
      If the reach the source names is not the mainstem above the Morice, the reach changes with it and the change
      is recorded there
- [ ] Confirm from `data/literature_evidence.csv` that rows 989 and 990 (Davidson Creek) lie outside BULK, MORR,
      UFRA and COTR; if one lies inside, write it under `## Open decisions` as a second need, and build the first

## Phase 2: `data-raw/segment_low_flow_flag.R`, the reach and the gauge side

Changed by the review: the reach and the snap are the script's first section, with stops instead of checks that could
not fail; the edge types and the SQL predicate are named; the known answer compares on the published release with the
published rounding; the share of days under the need takes the dry tail; blank rows are stated.

- [ ] Start the script in the shape of `data-raw/window_low_flow.R`: the header (why, inputs with the database
      holding the Freshwater Atlas named as that script names it, outputs, run line), the refusal on uncommitted
      changes to itself, `R/` and the files it reads, the constants read from `data/window_low_flow_run.csv`, and a
      stop, naming the two releases and no path, unless `tidyhydat::hy_version()` is the run record's
      `hydat_release`
- [ ] The reach, in SQL, as the script's first section: the segments of blue line 360873822 whose
      `localcode_ltree` sorts above the Morice River's watershed code, read from blue line 360885316 and never
      typed; every edge type the blue line holds is kept (1000, 1050, 1200, 1250) and each segment carries whether
      it is river, lake (1200) or wetland (1050). Stops: the lowest segment kept lies within 1 m of the Morice's
      mouth; the segments are contiguous by route measure; the reach is 105 to 130 km (the tracked BULK segments
      give about 117)
- [ ] Snap every gauge the tracked table lists under BULK with `wet::wet_station_snap()` (it needs the database and
      writes a temporary table there) and mark those whose accepted snap is a reach segment. Stops: 08EE003's snap
      is accepted and on the reach, and the reach's lowest segment has an upstream area
      (`wet::wet_segment_traits()`, `10^log_area`) at or above the gauge's 2,319 km2
- [ ] Known answer: for the gauges the tracked table lists under BULK, recompute chinook spawning (08-01 to 09-15)
      from approved HYDAT days (`wet::wet_station_daily(sources = "hydat")`, then
      `wet::wet_window_stats(stats = c("mean", "min7"), min_frac = )`) with the script's own summary code, rounded
      as the published script rounds (`signif(x, 6)` for the normal, `round(x, 2)` for the percents), and stop
      unless `n_years`, `last_year`, `n_normal`, `normal_mean`, `mean_pct_of_normal_mean_median` and
      `mean_pct_of_normal_mean_p10` equal the tracked rows, a blank equal to a blank (5 of the 31 rows have no dry
      year). Prove the check fires: change the percentile in a scratch copy outside the repository and see it stop
- [ ] The September window (09-01 to 09-30) at the same gauges, by the same code: per gauge the normal September
      mean, the median year and the dry year (10th percentile over all its window-years, which needs `min_p10` of
      them) as a percent of normal, and the dry year over the normal window-years alone for every gauge kept, as
      the published script computes it
- [ ] The need at the gauge on the reach: at 08EE003, the number of Septembers whose mean is under 1 m3/s, over the
      whole record, over 1981 to 2010 and over the 13 years the source counts (or the inferred run), beside the
      source's 7; and the share of September days under 1 m3/s (`stats = "frac_below"`, `threshold = 1`) in a
      median year and at its 90th percentile, the dry tail of that statistic
- [ ] The by-size reading and its spread, from `data/window_low_flow_gauges.csv` alone, lake outlets left out and a
      gauge with no lake flag kept: per group, window and size class the gauges, and the lowest, first quartile,
      median, third quartile and highest dry-year percent. Stop unless the chinook spawning medians are the six
      `research/window_low_flow.md` prints (BULK 26, 61, 71; MORR 34, 56, 62). Then the same for September in
      BULK's box, from the rows just computed
- [ ] Write `data/segment_low_flow_gauges.csv`: one row per gauge the tracked table lists under BULK, with
      September's figures, the gauge's area and lake flag and whether it is on the reach; a gauge with fewer than
      `min_normal` normal Septembers keeps its row with blank figures; `na = ""`, rows ordered by station number

## Phase 3: The segment side and the flag

Changed by the review: September alone is classed; a typical year is its own outcome, since a mean-based normal sits
above one; the ratio's unit, the `NA` cases, the size-class ratio and the scaled reading are defined; km not classed
has a bucket; the crossing distance is dropped, since a located 1 m3/s is a flow on a segment.

- [ ] Read September's monthly mean (`month == 9`) on every reach segment from
      `wet::wet_segment_monthly(NULL, seg, groups = "BULK")`, each source on its own. A segment has flow when a
      source gives it a value, as `data-raw/segment_window_flow.R` defines it per segment; a segment and source
      with none is kept with `NA`. Stop unless rows equal reach segments times two sources
- [ ] Model against the gauge, the issue's "read wet's monthly error first" at the reach: at 08EE003's segment,
      each source's September flow over the gauge's normal September mean, printed beside the province-wide
      figures of wet's `research/monthly_error.md` (quoted with wet's commit; that file gives July to August, not
      September) and with the years each side covers (the gauge's normal Septembers are fewer than the model's 30)
- [ ] One class function with four ordered outcomes and `NA`, where a ratio is the table's percent over 100: under
      1 m3/s in a normal year (flow under 1); under it in a typical year (flow at or over 1, flow times the median
      ratio under 1); under it only in a one-in-ten dry year (flow times the median ratio at or over 1, flow times
      the dry ratio under 1); clear in all three. `NA` flow gives `NA`, and so does a flow at or over 1 with an `NA`
      ratio it needs. Assert it first on a made-up frame: one row per outcome, a flow of exactly 1, a product of
      exactly 1, an `NA` flow and an `NA` ratio
- [ ] Class every reach segment and source under four readings, never folded: ratios from the reach's gauge, or
      from the segment's size class (area from `wet::wet_segment_traits()`; the class's median over all years; a
      segment whose `trait_status` is not `own` named in the log); and the flow as published, or scaled by one
      factor per source (the gauge's normal September mean over that source's September flow at the gauge's
      segment, applied to the whole reach; the reading is `NA` for a source with no flow there)
- [ ] Write the per-segment table to ignored `data/flow_window/segment_low_flow.parquet`;
      `data/segment_low_flow_reach.csv`, per source, reading and kind of water (river, lake, wetland): km and
      segments in each class and km not classed, and how many times the class changes going upstream; and
      `data/segment_low_flow_run.csv` (knowledge commit, wet version, commit and catalogue build, HYDAT release,
      the constants, the reach's segments and km). Stop unless each source and reading's km sum to the reach's
      length
- [ ] Print to the log, per 10 km of river above the Morice, the km in each class (never a flow), the four readings
      side by side, and the km that change class between the reach-gauge and by-size readings
- [ ] Run it from a clean tree, the log to `scripts/logs/flow_window/<yyyymmdd>_segment_low_flow_flag.txt`. Copy the
      three tables outside the repository, run it again with the log named `-rerun`, and confirm with `command cmp`
      that the two data tables are byte-identical and the run record is too unless a commit lies between

## Phase 4: Write-up and the files that index it

Changed by the review: the NOTICE box is definite, the ignored-directory bullet and the gauge write-up's header are
listed, and the wet issue of (b) and (c) moved past the merge.

- [ ] `research/segment_low_flow.md`, new: the header line (Verified, Issues #448, #227, #42, Produced by the script,
      the three tables and the log); the answer first, with its numbers, the gauge's count of Septembers under
      1 m3/s leading; then a plain-language walk (what a segment's flow is, what the need says and where, how a dry
      year was read and why not by basin size, what was found), the one case at the gauge before the km by class,
      and "What it does not say": one reach and one need; the km by class apply a figure that is probably a gauge
      reading as local flow, on a reach whose upper part carries under 1 m3/s as its annual mean; a normal is a
      mean and sits above a typical year; the percent-of-MAD needs are not set against segments; other segments
      still carry only normal flows; the model's error at the reach; and carrying a dry year to ungauged segments
      is wet's donor method, named in words. Every number is one the log or a table prints
- [ ] Revise `research/window_low_flow.md` in place, adding no section: its header line (Verified, Produced by) for
      the figures it gains; the answer's last sentence, the second bullet of "Reading a segment's window flow
      beside this" and the first of "What it does not say" each say what #448 found and link the new file; the
      spread within a size class goes beside the size table's medians. Run the published research-file check on
      both research files and quote its word counts
- [ ] `research/README.md` gains the new file's row; `scripts/README.md` a bullet for the script beside
      `data-raw/segment_window_flow.R`'s; `CLAUDE.md` the three tables in its `data/` root list beside the
      `window_low_flow_*` ones and the parquet in its `data/flow_window/` bullet, in the words those lists use
- [ ] `inst/NOTICE.md`: the HYDAT section names `data/segment_low_flow_gauges.csv`; the "Modelled flows" bullet of
      "Terms not yet settled" gains `data/segment_low_flow_reach.csv`, the log and the write-up's ratio of
      modelled to gauged flow; the Freshwater Atlas is credited for the reach as that file credits it elsewhere
- [ ] `NEWS.md`: one bullet under the development heading; no version change
- [ ] Edit #448's body: tick the choice with what was decided and by whom, tick the monthly-error task with where it
      was read, and link `research/segment_low_flow.md`

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- The gauge side: the release stop; the known-answer check against the tracked chinook spawning rows, shown to fire
  on a planted defect in a copy; the six size-class medians reproduced.
- The reach: the three stops (the Morice's mouth, contiguity, length) and the gauge's snap on it.
- The segment side: the class function's made-up frame; row counts and km sums asserted in the script; a second
  run byte-identical.
- The write-up: every figure traced to the log or a table; the research-file check on both research files; the
  `0280` quote check is not needed, since no new quote is written.
- The tree: `NOT_CRAN=true` `devtools::test()` with no new failure; `lintr` compared per file with `origin/main` for
  the new script; `python3 data-raw/public_sweep.py` clean (the plan, the script and the logs name no host, path or
  private repository); `git check-ignore -v data/flow_window/segment_low_flow.parquet` prints the ignore rule.
