# Plan review: backlog sweep 2026-12-28 (#551)

Blockers raised: 1
Owner forks: 0

One round, 2026-12-28, by a fresh reviewer over the plan, the draft and the code. Each finding was probed before it was folded or
declined. The reviewer recomputed the measured counts and they hold; it
did not rerun the gauge snap.

| finding | verdict |
|---|---|
| **Blocker 1.** The new text of batch 46 had #162 wait for the retune, and the retune's row waits for #162 | confirmed and fixed: #162 lands last of the retune's waits, once link's builds are in |
| **Ordering 1.** link's own move reloads the flow table before the retune can start | confirmed: batch 46 now checks what link left, and loads only where a check fails |
| **Ordering 2.** A baseline moved by #547 reaches the retune only through link's next province-wide `default` run | folded into batch 98 as a reason to go soon, not a wait |
| **Ordering 3.** The re-verify issue on `research/modelled_discharge.md` would go stale at the reload | folded: it states builds, not what a database holds |
| **Ordering 4.** The reload also writes the table #239 waits for | folded into batch 46 and the waits |
| **Gap 1.** "Nothing to do where link has reloaded" is unsafe: link's script loads the annual pick alone | confirmed in its code: replaced by three checks |
| **Gap 2.** wet has a second open question on the same segments, their own depth of runoff | confirmed open: named in the Verified paragraph and batch 97 |
| **Gap 3.** Evidence row 116 rests on one of the seven sources too, and rows 106, 110, 151 and 547 cite others among their sources | row 116 confirmed and named; the rest are found by searching `cited_source` (the citations of 110 were not read to the end) |
| **Gap 4.** #541 says "wherever it is loaded" | folded: the retune's database here, every other in link's issue |
| **Gap 5.** No route for a source with neither a paper nor an abstract | folded into batch 98: no row, and the file says it was not read |
| **Gap 6.** Batch 98's Touches lack the store logs | one log named as the pattern; the others are new files no other move writes, so they are not listed |
| **Assumption 1.** "Cannot be made again" holds for a dropped table, not a renamed one, and for #162 only from `main` | confirmed: reworded |
| **Assumption 2.** 53,833 is wet's count of the rule; 53,800 segments carry a changed flow | confirmed by this pass's own read: 53,800 used |
| **Assumption 3.** link's rebuild without the flow limits had closed before the freeze | confirmed: corrected |
| **Acceptance 1.** The readings by basin size can be stated | recomputed here with the same result, and stated |
| **Acceptance 2.** More of `research/segment_low_flow.md` goes stale than one paragraph | folded: its header and the scaled balance row |
| **Scope 1.** Dropping the old flow table loses 29 GB that cannot be fetched again; the reviewer called it the owner's | settled without a fork: the table is renamed aside, which can be undone, and only deleting the copy waits for the owner's word |

## Files the plan names

planning/backlog.md
data-raw/segment_low_flow_flag.R
research/segment_low_flow.md
data/segment_low_flow_run.csv
data/segment_low_flow_reach.csv
data/segment_low_flow_gauges.csv
research/README.md
data/habitat_modelling_additions.csv
data/bull_trout_additions.csv
data/literature_evidence.csv
inst/method/baselines.csv
tests/testthat/test-baselines-register.R
research/habitat_literature.md
research/habitat_weights.md
research/baseline_anchoring.md
research/flow_requirements.md
research/thermal_requirements.md
research/tuning/bull_trout_rearing.md
research/tuning/blocks/bull_trout_rearing.yml
research/modelled_discharge.md
scripts/0326-review-grade.R
scripts/0325-publish.R
R/review_grade.R
