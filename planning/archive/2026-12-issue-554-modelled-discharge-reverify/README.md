## Outcome

`research/modelled_discharge.md` was re-read against wet `v0.17.3` and its published build of 2026-12-27, link
`v0.127.0`, fresh `v0.68.0`, fwapg `88b5536` and PCIC's public pages, and revised in place. It now opens with which
modelled flow to use (wet's `pick` per FWA segment), with its scores, the build each figure is on, and where the value
is another part of the river's; the older fwapg and PCIC sections follow. The reads of PCIC's API and the Houston gauge
check keep their 2026-10-07 date. No code, definition or grade changed. The claim table in `findings.md` gives each
statement its source line.

What the work showed: a claim table with one source line per sentence passed sentences that were wrong. Each had been
written from a source's headline figure and checked by finding that figure, so the kind of statistic, the exceptions
and the spread were lost. Five review rounds reading the passages around each source found 17 such problems.

## Measurement

- wet's `pick` against its 315 calibration gauges: mean absolute annual error 23.2 %, median 14.0 %. The file had no
  single figure for `pick` before.
- The balance's monthly median error is within 5 % except April (+8 %) and May (+6 %), while only 34 to 50 % of gauges
  are within 20 % in a given month.
- On 53,833 main-flow segments routed flow can be the river's further down, and `pick` is routed on 33,314 of them.
- The count of segments carrying a fwapg MAD could not be reproduced as written on 2026-10-27, so it was recounted and
  given with its definition.

## Evidence

The claim table and the reads behind it are in `findings.md`; the review rounds are `review-round*.md`, and the verdict
is `review-verdict.md`. The findings are in `research/modelled_discharge.md`.

Closed by: the pull request for branch 554-research-modelled-discharge-md-re-verify
