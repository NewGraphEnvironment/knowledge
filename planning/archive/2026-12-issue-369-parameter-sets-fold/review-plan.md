Plan review for #369 (research/parameter_sets.md fold), run synchronously by a Plan agent on 2026-12-06

Blockers raised: 0
Owner forks: 0

Verdict: the plan's reading of the guards and its word arithmetic hold (reproduced: 5,125 = 1,728 frozen + 3,397; budget 1,272). Findings and what the plan did with each:

- Gap, folded: the rearing guard matches `^### The verdict rule` as a prefix and takes the first hit; "no other equal heading" was too weak. The plan now says no other heading may start with that text.
- Gap, folded: `####` does not end a block (`^#{2,3} `); the heading after each block must be exactly `##` or `###`.
- Ordering, folded: Phase 1 would have put rearing results inside `## The readings` after the frozen rule, absorbing them into the block. The plan now carries the outline (`## What came back` follows the block).
- Gap, folded: how the blocks enter the new file. Splice from git (`6464baa6`, `43cec8f2`) rather than retype; record SHAs and sha256 rather than copy 1,728 words into findings.
- Assumption, folded: 1,272 words is feasible with about 40 to spare; the review's budget table is in Phase 1. Cut the specification, repeated caveats and "What this is not"; never move caveats into table rows to pass the check; a limiting caveat that cannot fit stops the build and goes under `## Open decisions`.
- Gap, folded: Phase 2 listed too few citers. Added `data-raw/parameter_sets_score.R:4`, `data-raw/parameter_sets_spawn_score.R:5`, the line numbers, and the numbers `research/habitat_literature.md` quotes (0.935, 0.184, 0.752, 0.761, 0.775, "116 common groups").
- Gap, probed and folded: NEWS.md opens at released 0.11.0 with no development heading (checked). The plan adds `# knowledge (development version)` as #359 did; a mechanism, decided here.
- Acceptance, folded: Phase 3 lacked the CSVs `ch_set_methods`, `ch_sets`, `ch_spawn_{presence,known,by_group}` and the published `CH_rear_{summary,tune,honest}`; a numeric-token diff of old and new file; a list of every quantifier and causal clause with its table; a check that the frozen blocks' promises still point at tables; the scripts' own `rule_block()` and `block()` run verbatim, with a flipped-byte negative test; `research_check.sh --added`.
- Forks the review named, each decided as a mechanism or conditional: the `**Verified:**` dates stay (no value re-measured); moving the frozen blocks to their own file stays rejected (the run tables name the first-commit SHAs, `verdict_rule_commit`, and two scripts would change), to be reconsidered only if 1,272 words proves impossible.
- Not checked by the review: the scripts' own R functions were not run (they need the evidence or the database host); not every number against the CSVs.

## Files the plan names

research/parameter_sets.md
research/README.md
research/habitat_literature.md
NEWS.md
CLAUDE.md
scripts/README.md
data-raw/parameter_sets_score.R
data-raw/parameter_sets_spawn_score.R
data-raw/parameter_sets_read.R
data/tune/parameter_sets/ch_rear_scores.csv
data/tune/parameter_sets/ch_rear_by_group.csv
data/tune/parameter_sets/ch_rear_agree.csv
data/tune/parameter_sets/ch_rear_cw_mad.csv
data/tune/parameter_sets/ch_rear_run.csv
data/tune/parameter_sets/ch_sets.csv
data/tune/parameter_sets/ch_set_methods.csv
data/tune/parameter_sets/ch_spawn_scores.csv
data/tune/parameter_sets/ch_spawn_by_group.csv
data/tune/parameter_sets/ch_spawn_known.csv
data/tune/parameter_sets/ch_spawn_nested.csv
data/tune/parameter_sets/ch_spawn_presence.csv
data/tune/parameter_sets/ch_spawn_run.csv
data/tune/CH_rear_summary.csv
data/tune/CH_rear_tune.csv
data/tune/CH_rear_honest.csv
