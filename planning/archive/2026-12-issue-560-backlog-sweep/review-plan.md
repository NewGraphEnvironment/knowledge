# Plan review: backlog sweep 2026-12-30 (#560)

Blockers raised: 0
Owner forks: 0

One round, 2026-12-30, by a fresh reviewer over the plan, the draft, the issues and the code. Each finding was probed before it was
folded. The reviewer named every one of the 57 placements and recounted the word counts; it did not read the database, the
empty-visit counts beyond #491's text, or the parts of `research/modelled_discharge.md` on fwapg, PCIC's network and terms.

| finding | verdict |
|---|---|
| **Gap 1.** Batch 99's list of what no longer holds misses the monthly statements | confirmed in wet's files at v0.17.3, and folded into batch 99, which now says "among others" |
| **Gap 2.** Batch 46 does not say what either answer to #558's question does to the order | confirmed and folded: rides, move 65 waits on #558's code; follows, #558 waits on the promotion |
| **Gap 3.** Batch 46's Touches lack `research/access_gate.md`, one sentence of which its fix makes false | confirmed (line 179) and added |
| **Gap 4.** #558's evidence needs link 0.93.0, not 0.84.0 | confirmed: `R/link_lifts.R:103` selects `lift_rule`; corrected |
| **Ordering 1.** The edit script refuses once move 79's row is ticked | reproduced on a ticked copy; the rows now go in above the line under the table, which no tick changes |
| **Ordering 2.** "#557, then move 65" was only in the plan | folded into batch 46 |
| **Assumption 1.** The gate also counts confirmed habitat, not other surveys' records alone | confirmed and reworded |
| **Assumption 2.** PR #559's date is the UTC one | no change: this file dates in UTC |
| **Acceptance 1.** Three files lean on what `research/habitat_literature.md` says, and no test would see it go | confirmed and named in batch 100 |

## Files the plan names

planning/backlog.md
research/modelled_discharge.md
research/habitat_literature.md
research/README.md
research/access_gate.md
research/access_gradients.md
research/baseline_anchoring.md
research/bull_trout_redds.md
research/bt_spawning.md
research/ip_models.md
research/tuning/blocks/bull_trout_rearing.yml
inst/method/baselines.csv
R/link_barrier_dnstr.R
R/link_lifts.R
scripts/0280-literature-verify.R
