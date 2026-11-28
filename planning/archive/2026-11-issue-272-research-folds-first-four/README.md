## Outcome

First of three PRs for move 20 (#272): `research/chinook_window_flow.md` (#261), `database_builds.md` (#265), `minimal_network_tuning.md` (#268) and `rainbow_rearing_tuned.md` (#269) each read as one statement under the research-file check's limits. #261's guard anchor moved rather than being retired: `rule_block()` in `data-raw/chinook_window_tune.R` now reads the verdict rule from its own `### The verdict rule` heading, and returns the same 32 lines at the rule's first commit (`267fcd06`) and now, so the guard protects the rule and no longer the readings. #263, #266 and #267 are the next PR; #264 and #292 (`grayling_life_history.md`) the last. What the review taught: trimming kept sentences and dropped what made them true (a quantifier's exception, a caveat bullet, half a claim beside its row cite), so a fold's check is the original's quantified sentences, not the figures alone.

## Measurement

Prose words before and after: 3,508 to 2,720, 3,208 to 2,960, 3,874 to 2,997, 3,433 to 2,277; no issue-headed heading remains. Full suite: FAIL 0, PASS 2650. Code-check: round 1 found 8 low findings and round 2 found 10 real plus 8 lower, all dropped qualifiers (round 2 also found one in round 1's fix); round 3 was clean over an enumeration of the folded files' quantified sentences. The review ran on a four-point brief (claims against the originals, citers, the guard, public hygiene), not soul's full checklist.

Closed by: PR for #261, #265, #268, #269 (#272 stays open)
