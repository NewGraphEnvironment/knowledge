# Findings — Baselines register still reads proposed for three values link ships since 0.107.0 (#462)

## Issue context

**If we do it:** the baselines register and the chinook rearing page say which link release holds each value. **If we
never do:** both say three values are only proposed when link has shipped them since 0.107.0, and nothing holds them
to link's `default`.

## Problem

`inst/method/baselines.csv` carries `link_version = proposed` on three rows: grayling `rear_gradient_max` 0.0549,
grayling `spawn_channel_width_min` 3 and chinook `rear_mad_min` 0.5. link 0.107.0 moved all three into `default`'s
thresholds, from this register, and link 0.112.2 still holds them. `test-baselines-register.R` holds only rows that
name a version, so these three are unchecked. `research/tuning/chinook_rearing.md` prints the chinook row as
`proposed`.

## Proposed solution

Set the three rows to `0.107.0`, run the register test against link's checkout, and rerun
`data-raw/tuning_reports.R`, since the chinook page pins the register's rows.

Found re-verifying #451.


## What else it takes (checked 2026-12-18 at a09e5268)

- **The values hold.** All three match link's `default` at v0.107.0, v0.112.2 and v0.112.3, and none does at v0.106.0.
  With the three rows set to `0.107.0`, the whole register passes its source and link checks.
- **The generator refuses until the chinook block changes.** `research/tuning/blocks/chinook_rearing.yml` has an
  expectation that the MAD floor is `proposed`, a second one named "the proposed MAD floor is below the tuned one", and a
  `left_open` sentence saying the register proposes the floor. Edit those before running `data-raw/tuning_reports.R`.
  `default` still sizes rearing by width, so the sentence should say link holds the floor, not that the rule reads it.
- **Prose that still says proposed:** `research/grayling_habitat.md` (status line, section lead, and the table's "link
  now" and "in link" cells), `research/habitat_literature.md` ("Chinook's baselines"), `research/baseline_anchoring.md`
  and the matching rows of `research/README.md`. The retune results there are dated records and stay.
- **Overlap:** PR #457 also changes `research/tuning/chinook_rearing.md` and `R/tuning_report.R`, so whichever merges
  second reruns the generator. PR #461 holds `research/chinook_stream_size.md`.


## Checked while planning (2026-12-18, at a09e5268)

- The three values against link's `default` by tag: v0.106.0 holds none (0.0349, 4 and 0.28); v0.107.0, v0.112.2 and
  v0.112.3 hold all three. Every other register row also holds at v0.112.3.
- No test needs a `proposed` row in the register; the tests that read `proposed` filter it out.
- The bull trout pages pin only the register's header, so a changed row does not move them.
- No test suite and no generator run was made while planning.

## Errors Encountered

| Error | Resolution |
|-------|------------|
