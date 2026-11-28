# Plan review for #272

Blockers raised: 0
Owner forks: 0

Reviewed by a Plan agent against the issue, its members and the code (2026-11-28). Verdicts, each probed against the
files it names:

- **#261 anchor sound** (`### The verdict rule` at `research/chinook_window_flow.md:188`, block ends before the level-3
  heading at 220; the first commit `267fcd06` stays the pickaxe's first hit). Folded in: the guard now protects the
  rule and not the readings, said in its comment and the PR; the proof runs on the committed fold; the block's
  trailing blank line is kept; "Phase 1" in the verbatim rule is defined once.
- **Gap, citers:** `data-raw/chinook_window_tune.R:4` and `:72-73`, `research/README.md:26`,
  `research/habitat_thresholds_tuned.md:147, 154, 237` (figures and a heading it cites). Folded in.
- **Overstated acceptance items dropped:** NEWS names no heading; the vignette quotes no figures; no heading of
  `rainbow_rearing_tuned.md` is cited. Replaced by greps for each kept heading and figure.
- **Closing keywords** need one per issue. Folded in.
- **Header:** the first `**Verified:**` date must be the fold's. Folded in.
- **`--added` is weak alone:** paired with a grep that no issue-headed heading remains. Folded in.
- No other repo's issue or private repo is named by the plan. The folded text keeps existing `link#` references:
  check link is public before the fold keeps them (carried into Phase 1).

## Files the plan names

research/chinook_window_flow.md
research/database_builds.md
research/minimal_network_tuning.md
research/rainbow_rearing_tuned.md
research/README.md
research/chinook_stream_size.md
research/baseline_anchoring.md
research/habitat_thresholds_tuned.md
data-raw/chinook_window_tune.R
data-raw/chinook_window_flow.R
data-raw/README.md
R/link_flow.R
scripts/README.md
CLAUDE.md
vignettes/tuning-stream-splits.Rmd
