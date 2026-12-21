## Outcome

#448 was the segment piece of #227: how low a segment's flow gets in a dry year, or which segments sit near a flow
need. Al chose (c) at the plan gate: flag here, and ask wet afterwards to carry a dry year to every segment. The flag
is one reach and one need: the Bulkley mainstem above the Morice (116.6 km, 295 Atlas segments) against the
1 m³/s September migration need for coho and sockeye (Gottesfeld & Rabnett 2007; evidence rows 121, 865, 866).
`data-raw/segment_low_flow_flag.R` reads every BULK gauge's September and counts how often it runs under the need at
the Bulkley near Houston (08EE003). It then classes each reach segment as under the need in a normal, a typical or
only a dry September, or clear, under four readings: wet's two flows, each as published and scaled to the gauge.
The dry year comes from the gauge, not by basin size. The source's Figure 4 turned out to be 08EE003's own September
series (1980 to 1998, point for point), so the need is a gauge reading applied as local flow; the write-up says so.
`research/segment_low_flow.md` is the durable result, and its quotes joined `0280`'s checked list. Decision 2 (a):
no issue for the percent-of-MAD needs.

## Measurement

- **At 08EE003** (HYDAT 2026-10-19; 45 Septembers kept, 19 of them in 1981–2010): September's mean flow was under
  1 m³/s in 20 of the 45, 8 of the 19 and 7 of the 13 in 1986 to 1998, the source's count. At or under 1.1 m³/s it
  was 8 of the 13, against the source's 9 (1989 reads 1.1007). Normal September 1.65 m³/s; the median year is 68 % of
  it (1.12 m³/s) and a dry year 25.5 % (0.42 m³/s).
- **On the reach**, routed flow as published, ratios from the gauge: 73.5 km under the need in a normal September,
  32.0 km more in a typical one, and 10.6 km (below Buck Creek, which joins 10.63 km above the Morice) only in a dry
  one. Scaled to the gauge, every segment above Buck Creek with a flow (105.6 km) is under the need in a normal
  September.
- **Model against gauge** at 08EE003's segment, September: routed 1.60 times the gauge's normal, the balance 5.11
  times. The published flows therefore put less of the reach under the need than the gauge would.
- **Basin size carries a dry year poorly.** Among the BULK box's gauges of 1,000 km² and more, lake outlets left out,
  a dry September keeps 25 to 77 % of normal, and 08EE003 is the lowest. The size class's median would give it
  0.99 m³/s in September and 1.48 m³/s in the chinook spawning window, against the gauge's own 0.42 and 0.58. That
  turned "flag by basin size" into "flag from the reach's gauge".
- **Wrong turns kept.**
  - The plan's area stop compared HYDAT's gross area (2,319 km²) with the Atlas's (2,315 km²) and fired with no
    defect present; it now compares wet's area at the gauge's segment.
  - Two first-draft sentences were wrong against the tables: 08EE003's 27 % was called below the small streams' 26 %
    median, and every lake segment was said to be under the need.
  - Code review found a Fraser-only figure from wet (the lowest September 21 % high) quoted as province-wide, and
    run-record inputs not named (the catchment tree, the manifest URLs and part digests). Each was fixed and the
    script rerun. The data tables were byte-identical on every rerun.
- `/code-check branch` took four rounds (5, 5, 5, 0 findings). Rounds 2 and 3 found defects inside earlier fixes, so
  it ended on round 4's enumeration: 18 run inputs and 52 numeric or quantified claims, all holding
  (`review-verdict.md`).

## Evidence

`scripts/logs/flow_window/20261221_segment_low_flow_flag*`; the tables `data/segment_low_flow_*.csv`.

## Owed

- After the merge, file a new issue in wet (not a comment) asking for a dry-year ratio on segments by its donor
      method, citing the merged `research/segment_low_flow.md`, naming wet's open issue on donor departures at
      ungauged sites, and giving the spread within a size class, wet's own scores for carrying a window mean and a
      lowest week, and what knowledge would read. The merge is Al's, so this is filed after it, and #448's body
      carries it as a task.

Closed by: the pull request for branch 448-low-flow-on-segments-flag-window-flows-n
