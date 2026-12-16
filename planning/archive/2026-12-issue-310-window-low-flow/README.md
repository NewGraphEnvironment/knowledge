## Outcome

Backlog move 26 (#310) carried #227 to its gauge table and filed the segment piece as #448 (the owner's gate answer
1a; answer 2a tracks the per-year rows too). `data-raw/window_low_flow.R` reads every complete window of
`data/life_history_timing.csv` at the natural HYDAT gauges in the lon/lat boxes wet pools for BULK, MORR, UFRA and COTR
(a station-number prefix would have given two regions, each mixing coast and plateau), on approved days only, and
writes each window-year's mean, 7-day minimum and minimum and each gauge-window's median year and dry year against the
1981–2010 normal; `research/window_low_flow.md` reads them. Learned: a dry year takes far more off small streams than
off large rivers, but the small gauges' records mostly start in the late 1990s, so part of that gap is era; and wet's
lake-outlet flag is set even where it refused the gauge's snap, so it is read only on accepted snaps. Review ran four
rounds and ended on an enumeration (a fifth, over the merge of v0.15.1, was clean) of the 15 places a run token, a reproduction claim, a log pointer or a copied figure
stands for something (`review-enumeration.md`); round 2's history fold removed a machine name from an unpushed
planning note.

## Measurement

The summary is in `research/window_low_flow.md` (verified 2026-12-16): over each box's gauges, a dry year (one in
ten) keeps 46 to 84 % of a window's normal mean and its lowest week 42 to 68 % of the normal lowest week; in the 15
BULK and MORR windows within June to September a dry year's window mean is 24 to 34 % of normal under 100 km² against
62 to 76 % at 1,000 km² and more (44 to 58 % against 63 to 77 % over 1981–2010 alone). 208 gauges in the boxes, 189
with approved daily flow, 62,000 window-years, 1,109 of 2,551 gauge-windows with 10 normal window-years. One summary
row (Buck Creek, 08EE013, chinook spawning) recomputed by hand from daily flows: every value agrees to the table's
rounding. Every rerun gave byte-identical data tables (HYDAT 2026-10-19, wet 0.13.1 at 3600344). The wrong turns:
the first summary had no size split, and the first size split had no era check; both were added to the log, not
computed apart.

## Evidence

`scripts/logs/flow_window/20261216_window_low_flow*` (the run at cd140b5, the script's last change); the tables
`data/window_low_flow_*.csv`.

Review: five rounds, the fifth over the merge of v0.15.1, ended on the enumeration (`review-verdict.md`).

Closed by: the pull request for branch 310-backlog-move-26-low-flow-in-life-stage-w
