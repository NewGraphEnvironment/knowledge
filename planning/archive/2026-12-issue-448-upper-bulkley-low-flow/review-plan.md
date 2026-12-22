# Plan review of #448: low flow on segments

Blockers raised: 1
Owner forks: 2

A Plan review of `task_plan.md` against the issue, its comments and the code it names, run on 2026-12-20 before the
baseline. Each finding was probed before it was folded or declined; the probes are named with their verdicts. The
reviewer read wet at its `main` (0.13.6) and used no database.

## Blocker

1. **The known-answer check stops on a machine's default HYDAT with no defect present.** The gauge tables were
   written from HYDAT 2026-10-19 (`data/window_low_flow_run.csv`); the default copy where this was planned is
   2025-10-14, on which the reviewer got the normals for 31 of 31 gauges and the medians and dry years for 11 of 31.
   Probed: `tidyhydat::hy_version()` gives 2025-10-14; ECCC served 20261019 on 2026-12-20. **Folded:** Phase 1 fetches
   the release, the script refuses any other, and a newer release at ECCC stops the gauge side for the owner.

## Gap

1. **Classing "in September and in each window" contradicted the decision and cannot be built:** 08EE003 has rows for
   8 of BULK's 11 complete windows. Probed: 8 rows. **Folded:** September alone is classed; no timing window is read
   on segments.
2. **The class function was incomplete** (an `NA` ratio, percent or fraction, which size-class ratio, lakes).
   **Folded:** defined in Phase 3, lakes and wetland counted apart.
3. **"Scaled so the source matches the gauge" was undefined.** **Folded:** one factor per source, September only,
   `NA` where the source has no flow at the gauge's segment, the years each side covers printed.
4. **The share of days under the need took the wet tail and omitted `threshold`.** **Folded:** `threshold = 1`, the
   median and the 90th percentile.
5. **"Main-flow edge types only" would drop most of the river.** Probed in `inst/vignette-data/bulk_segments.rds`:
   the blue line is 281 km, 227 km of it edge type 1250; about 117 km lie above the Morice, 9 km in lakes, 6 km in
   wetland, about 23 km with MAD under 1 m3/s. **Folded:** every edge type of the blue line is kept, the predicate
   and the reach's upper end are named, and the length is a stop.
6. **The crossing distance was undefined** for several crossings, none, or gaps. **Folded** with 7: dropped.
7. **Three tracked things carried a flow on a segment** (the crossing distance, the ratio at the gauge's segment, an
   unspecified profile). **Folded:** the crossing distance is dropped, the profile prints km by class, and the ratio
   is disclosed on purpose.
8. **NOTICE has no convention for `data/tune/flow_window/`.** Probed: no line names it. **Folded:** the reach table,
   the log and the ratio go under "Modelled flows" in "Terms not yet settled".
9. **`CLAUDE.md`'s `data/flow_window/` bullet and the gauge write-up's header were not listed.** **Folded.**
10. **No route to the source's PDF, and no fallback for the 13 years.** Probed: the key is in
    `data/flow_members.csv`. The reviewer's count of 7 in 1986 to 1998 is from the older release. **Folded:** the
    route, two stated outcomes and the inferred-run fallback.
11. **The reach and the snap were not said to be script code.** **Folded:** the script's first section, with stops.
12. **The dry year over the normal window-years alone, and gauges with too few Septembers, were unclear.**
    **Folded.**
13. **Option (b) did not say whether the wet request is a new issue or a comment.** **Folded:** a new issue naming
    wet's open one in words.
14. **`progress.md` names a resume block that does not exist.** **Declined:** the park writes it before the baseline
    is committed.

## Ordering

1. **On (b), Phase 4 needed the by-size spread and the monthly-error reading that Phases 1 to 3 would have made.**
   **Folded:** the by-size section survives under (b), and the tick cites `findings.md`.
2. **On (c), the wet issue would cite a file on an unmerged branch.** **Folded:** filed after the merge, as an owed
   item.

## Assumption

1. **"Only in a dry year" rests on a mean-based normal that sits above a typical year;** the reviewer found the
   gauge's median September at 68 % of normal and 20 of 45 Septembers under 1 m3/s (older release). **Folded:** a
   typical year is its own outcome and the gauge's count leads.
2. **The 1 m3/s is very likely a reading at one gauge, applied as local flow over about 117 km.** **Folded:** the
   gauge leads, Phase 1 states which the source says, and the write-up says what the km by class apply.
3. **The install of wet cannot move a number.** Probed: no file under wet's `R/` differs between the installed
   commit and `main`. **Folded:** the claim is corrected; the install stays, for the record, as the convention on
   outdated first-party packages asks.
4. **2,722 words is `wc -w`, not the research-file check's count.** **Folded:** said so, and Phase 4 quotes the
   check.

## Scope

1. **The narrowing is scope, not mechanism, and the issue's first route was not among the options.** **Folded, and
   an owner fork:** the plan lists what the narrowing leaves out, and decision 1 says why the by-size flag on every
   segment is not offered.
2. **Decision 1 (a) did not say whether #448 closes, nor what the monthly error says for the choice.** **Folded,
   and an owner fork:** both sentences are in decision 1.
3. **The backlog's Touches line names three files and the plan touches more.** **Folded:** noted for the coordinator.

## Acceptance

1. **The area check could not fail.** **Folded:** a stop.
2. **The row-count check tested only the script's joins, and "segments with flow" was undefined.** **Folded.**
3. **The km sum fails on an `NA` class.** **Folded:** km not classed.
4. **The known-answer comparison needed `NA` equal to `NA` and the published rounding.** **Folded,** with `n_years`
   and `last_year` compared.
5. **The rerun's `cmp` needed the first run's files kept.** **Folded.**

## Checked and found right

The size-class figures and 08EE003's (recomputed from the tracked table); the six published medians; evidence rows
121, 865 and 866; no September window in BULK; the run record's constants; wet's signatures at `main`; the installed
and released wet versions; the ignore rule; the blue lines; the three pointers in the gauge write-up; no host, path
or private repository in the planning files. Not verified by the reviewer, for want of a database or network: the
segment count, the watershed codes and the catalogue's build, each of which the planning session read.

## Files the plan names

```
data-raw/segment_low_flow_flag.R
data-raw/window_low_flow.R
data-raw/segment_window_flow.R
data/window_low_flow_gauges.csv
data/window_low_flow_run.csv
data/literature_evidence.csv
data/life_history_timing.csv
data/flow_members.csv
data/segment_low_flow_gauges.csv
data/segment_low_flow_reach.csv
data/segment_low_flow_run.csv
inst/vignette-data/bulk_segments.rds
research/segment_low_flow.md
research/window_low_flow.md
research/flow_requirements.md
research/README.md
scripts/README.md
CLAUDE.md
inst/NOTICE.md
NEWS.md
.gitignore
```
