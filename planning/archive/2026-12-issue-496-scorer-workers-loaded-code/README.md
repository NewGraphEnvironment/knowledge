# #496: the tuning scorer's parallel workers run the loaded code

## Outcome

`parallel::parLapply()` sent the scorer to its workers with the package's namespace as its environment, which a worker
takes from the installed package. The scorer itself was the checkout's; the two functions it calls,
`.tune_group_dev()` and `.tune_glm_fe()`, were the installed ones, and the copies exported to the worker were never read.
All three now travel in one environment whose parent is the worker's global environment (`.tune_score_worker()`), so
nothing comes from the installed package and a function left out stops the run. No other cluster in the package or the
scripts looks up a function of this package on a worker; a test holds the package's own to that. No past run needs
rescoring. What was learned: test such code with a stand-in that returns a value, never one that stops, because the
no-rule model is scored in the main process and would stop there whatever the workers ran; and with no copy installed the
old code passes, because a worker then falls through to the exported copies.

## Measurement

- The two new worker tests fail on the code before the fix, loaded over an older installed version and against an
  installed copy of the same version, and pass both ways after it.
- Seven sets of tables at five commits, 2026-10-24 to 2026-11-13, hold rules scored in the main process and again on the
  workers: 156 comparisons over 7 or 8 keys a set, largest difference 0. The "before" rows of #203's nested check are the
  published ones on all seven keys, and #91's chosen snap limit gives the pick and region of that day's Atlas-gradient
  tables. This turned "today's numbers, or a stop", the plan's first and wrong reading, into a measured answer.
- The wrong reading: an install made in the 17 hours to 2026-10-23 11:16 would have mixed an older group helper in with no
  sign, moving bull trout rearing by 151 to 158 on the three scores tried and chinook, grayling and steelhead rearing not
  at all. `findings.md` has the table by installed version and every past parallel run found, with why each stands.
- Full suite: 3,774 expectations, 0 failed, 4 skipped. Review: five rounds, no defect in the fix; it ended on an
  enumeration of 163 claims and the 20 sentences changed after it.

## Evidence

`scripts/logs/habitat/20261224_tune_worker_history_check*`, written by `data-raw/tune_worker_history_check.R`;
`scripts/logs/habitat/20261224_bayesian_alignment_check*`.

## Owed

- The machine note that tells a session to install the branch before a parallel tuning run is dropped, since the
  checkout's code is then what runs.

Closed by: the pull request for branch 496-tuning-the-scorer-s-parallel-workers-run
