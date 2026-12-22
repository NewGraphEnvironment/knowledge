## Outcome

The baselines register (`inst/method/baselines.csv`) now names link 0.107.0 on the three rows that still read `proposed`:
grayling rearing gradient 0.0549, grayling spawning width 3 m and chinook rearing MAD 0.5 m³/s, which link's `default`
has held since that release. With a version named, `tests/testthat/test-baselines-register.R` holds the three rows to
link's `default` at that tag. The chinook rearing block now says link holds the floor and, at that version, still sizes
rearing by width. Its page was regenerated. The research files that called the values proposed, or gave the earlier
values as link's, now date them to link versions: `grayling_habitat.md`, `habitat_literature.md`,
`grayling_rearing_tuned.md`, `baseline_anchoring.md`, `field_gradient.md` and `research/README.md`.
`chinook_stream_size.md` was left to PR #461.

What was learned: a search for the word "proposed" and the old numbers misses the stale sentences. The class is an owner
label with no version: "link's", "`default`" or a start, written when link held the old values. The branch review found
it one table at a time over rounds 2 to 4, and round 4 ended it by listing every line that ties one of the three values
to an owner.

## Measurement

- The values by link tag (read 2026-12-18 and again in review): v0.106.0 holds 0.0349, 4 and 0.28. v0.107.0 to v0.112.3
  hold 0.0549, 3 and 0.5. bcfishpass's configuration in link still holds 0.28. `default` sizes chinook rearing by width
  (`cw`) in all 188 groups at v0.107.0 and v0.112.3.
- The link check fires. In memory, with the three rows set to 0.106.0, `.knw_baselines_check()` returns exactly three
  problems (0.0349, 4, 0.28); at 0.107.0 it returns none.
- Tests:
  - with `LINK_REPO=../link`, the baselines-register and tuning-report tests passed 256 with 0 skipped;
  - the full suite ran 3,372 expectations with 0 failed and 4 skipped (a live build record, and ignored data this
    worktree lacks).
- The chinook page moved on the 4 lines predicted: the table row, the sentence, and the pins of the register and the
  block.
- The branch review ran five rounds and ended by enumeration. Round 4's pattern matched 809 lines in `research/` and
  `NEWS.md`; 145 of them tie a value to an owner. At HEAD, round 5 found 810 matched, 142 that hold, and 3 wrong ones in
  `chinook_stream_size.md`, which PR #461 rewrites. It spot-checked 33 of the dropped lines and found none dropped
  wrongly.

Closed by: the pull request for branch 462-baselines-register-still-reads-proposed
