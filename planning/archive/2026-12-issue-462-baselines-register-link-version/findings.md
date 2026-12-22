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

## Built (2026-12-19)

- Phase 1 moved the chinook page on exactly the 4 lines predicted; the version prints plain ("from link 0.107.0"), not
  in code font, as the research files write link versions.
- `research/grayling_habitat.md`'s heading "The baseline we propose" became "The baseline we proposed, which link holds
  since 0.107.0", keeping the words the #280 archive cites.
- The validation searches, after Phase 2: every remaining "propos" hit in `research/` is a dated run's start, a log
  name, or the proposal named as such; every remaining 3.49 % / 0.0349 / 0.28 hit is a dated run (#73's grayling tuning
  and `habitat_thresholds_tuned.md`; `field_gradient.md`, measured 2026-12-02 on the 0.78-era published builds), a
  measured class, or another model's value (Agrawal's, bcfishpass's).

## Errors Encountered

| Error | Resolution |
|-------|------------|
