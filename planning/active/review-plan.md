# Plan review for #571 (2026-12-31, a read-only Plan agent, before the baseline)

Blockers raised: 0
Owner forks: 1

The one owner fork is the label decision under `## Open decisions` in `task_plan.md`, which the issue itself puts as a
gate. The reviewer found no fork beyond it.

The reviewer replayed the repick in memory and read a block `sources` entry through the generator's CSV reader, and
found the mechanics work. Checked again here, writing nothing to the tree: the register passes at 0.1349 / 0.128.0 and
is refused at 0.15 / 0.128.0, and both tables give the figures now in Phase 2.

## Findings and verdicts

1. Gap: moving the baseline to 13.49 % reverses what some of the evidence argues. **Folded** (Phase 1 note, Phase 3).
2. Gap: "link's test is not a source of the baseline either" becomes false, and the independence caveat is missing.
   **Folded** (Phases 1 and 3).
3. Gap: swapping numbers leaves false interpretation ("the case for 15 % is the literature's", "What 15 % buys").
   **Folded** (Phase 3).
4. Acceptance: the block's new expectation was unspecified and the easy form could not fail. **Folded** (Phase 3, the
   four expectations and the check against the old log).
5. Ordering: commit the script edit before the repick run. **Folded** (Phase 2).
6. Ordering: the page test is red between Phases 1 and 3. **Folded** (said at Phase 1).
7. Assumption: the log is dated in UTC. **Folded** (Phase 2).
8. Gap: the block calls 10.49 % link's limit in more places than planned. **Folded** (Phase 3).
9. Gap: the open decision written for the builder. **Folded** (under the decision). Editing #139's body is
   **declined**: it is closed and a record.
10. Gap: research file headers and log lines. **Folded** (Phase 3).
11. Acceptance: nothing checked the research-file length limit. **Folded** (Validation).
12. Acceptance: no test would show a `proposed` row accepted, and "no skip" must be read from output. **Folded**
    (Phase 1, Validation).
13. Assumption: `habitat_weights.md`'s dates. **Folded** (Phase 3).
14. Scope: the backlog's `Touches` names `CLAUDE.md` and the plan did not. **Folded** as a clause on the register
    sentence, with `judgement` only.
15. Ordering: #491 would point at a write-up main does not have yet. **Partly folded**: edit in Phase 4, saying the
    write-up lands with the PR. Waiting for the merge is declined, since the numbers do not depend on it.

## Files the plan names

```
inst/method/baselines.csv
R/baselines_register.R
tests/testthat/test-baselines-register.R
data-raw/baseline_repick.R
data/tune/BT_rear_tune.csv
research/habitat_literature.md
research/baseline_anchoring.md
research/README.md
research/habitat_weights.md
research/tuning/blocks/bull_trout_rearing.yml
research/tuning/bull_trout_rearing.md
research/tuning/README.md
data-raw/tuning_reports.R
R/tuning_report.R
tests/testthat/test-tuning-report.R
CLAUDE.md
NEWS.md
data-raw/public_sweep.py
```
