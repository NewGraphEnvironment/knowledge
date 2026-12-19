## Outcome

Backlog move 27 (#312) reorganised the tuning articles as hubs and spokes (#291), stated where each of `link`’s networks
cuts a stream (#315), and defined the terms the readability passes found (#299); the planning-method article (#1) was
split out at the plan gate (decision 1a) and its plan written into #1's body. A new hub, "What the tuning changed in
each fish habitat definition" (`vignettes/tuning-outcomes.Rmd`), reads `method.rds`’s new `outcomes`, built by the same
helper as `research/tuning/README.md`’s table (`.knw_report_outcomes()`), so the hub, the research pages and the
chinook spoke share one source. The methodology article became the method hub: a list answering each spoke's question
in brief, a new `#bayes`, a shorter `#cuts`, and a Terms section; settings labels and step texts were rewritten in plain
words (no value moved). What was learned: plain-language restatements of code rules and cited sources drop conditions,
directions and hedges unless each is read against the predicate itself; eight review rounds found 25 such claims
and no code bug, and one cut clause (the broader-code filter) proved the wrong remedy because the list it sat in
defined a printed count. Phases 3 and 5 landed in one commit (39961b4f), since the stream-splits article carries both.

## Measurement

Words a reader passes before the answer, on the built pages (#291's six questions): 3,257 to 111 (which keys are
tuned), 3,868 to 494 (does where `link` cuts matter), 3,245 to 515 (Bayesian practice), grayling's out-of-sample result
from not on the site to 175; chinook's own answer 205 to 224 (its new back-link line) and the control (site placement)
2,742 to 3,130, because the methodology article grew from 5,925 to 7,179 words, mostly Terms. Blind readability passes
before and after are `readability-before.md` and `readability-after.md`. `/code-check branch`: 8 rounds, findings 4, 5,
6, 2, 5, 2, 1, 0, ended on enumeration (590 added lines, 160 claims); full tests 3,404 pass; R CMD check 0 errors,
0 warnings, 1 note (Rd example widths, untouched files). #291's report is in its body.

## Owed

- File the general hub-and-spoke writing rule where the writing conventions live, worded from #291's report
- Confirm the published site serves the new pages and the three old redirects

Closed by: the pull request for branch 312-backlog-move-27-articles-as-hubs-and-spo
