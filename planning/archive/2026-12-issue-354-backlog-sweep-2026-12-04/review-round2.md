# Code check, round 2: branch 354-backlog-sweep-2026-12-04 against origin/main 3f725956

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms`, table rows skipped (all 14: A guard that fails toward
  pass; A fixture that cannot reach the failure mode; A proxy is not the property; Verification that reads its own
  output; A guard's scope, escape hatches, and remedies; A fix lands in one of two callers that share a harness;
  Restore the bug and prove the guard fires; A shared working tree, and what generators leave in it; A wrapper's exit
  is not the work; Zero-length, empty, and unset are three different things; The probe is broken before the world is;
  Written data outlives the fix; Serialization loses meaning silently; One fact derived twice). The other H3s not read:
  the diff is Markdown planning text and touches none of their tools.
- code-check-shell.md: "Paths" and "A failed `cd` lets every later command run in the directory you were already in"
  read (the resume block in `planning/active/progress.md` carries shell lines); the rest not read.
- code-check-r.md: none read (no R in the diff).
- code-check-spatial.md: none read (no spatial code in the diff).
- Index, diff and changed files read from file.

## What was run (read-only; mutations only on copies in the scratchpad)

- `git fetch`: `origin/main` is still 3f725956, so the branch's base is current.
- The parser's `list`, `next`, `free`, `lanes`, `prwaits` on `planning/backlog.md`: rc 0, no `REFUSE`, no `UNKNOWN`.
  `next` is move 23 (#307); `free` is moves 23 and 31. Every CLASH pair has one side waiting on the other.
- `tick` on copies for moves 8 (#177), 32 (#345), 33 (#357), 34 (#358): each ticks its row and every batch it names
  (8: 13, 23, 46; 32: 45; 33: 47; 34: 48, 49).
- `unplaced` over all 92 open issues: #354, #355, #359 only (all three accepted).
- Every Touches path the pass added exists on `origin/main` (27 paths checked by `git cat-file -e`).
- `data/archive_index.csv` parsed: the seven `fdis_sites.csv` rows before 2026-11-29 carry `2de46c60…`, the
  `20261129T005822Z-df34a038` row (evidence `cf4f0020…`) carries `081ef5be…`, as #339's edited body and
  `planning/backlog.md:74` say. `scripts/0310-evidence-build.R:306` reads `discharge.fwa_v1_segment_monthly`, and
  `q-fwapg` is in the tracked grade records, as #348's edited body says. Every file #359 says names
  `research/grayling_habitat.md` does.
- GitHub bodies re-read: #177's title no longer says waiting; its waits (12, 13, 19, 27, 32), batch 46 Touches and gate
  match the file. #345 (waits 23, 29; members #346, #333; moves 13, 25, 26, 27, 28 waiting on it), #357 (waits 23; #353,
  #352, #318; move 28 waits on it) and #358 (waits 23; moves 11, 25, 28 wait on it; batches 48 and 49) match the file.
- A copy of `planning/backlog.md` with `CLAUDE.md` added to batch 48's Touches line, then `lanes` (for finding 1).
- `lanes` on 3f725956's `planning/backlog.md` against the branch's, CLASH pairs diffed (for finding 3).
- The added lines grepped for home paths, host and machine names, private repositories and logins.

## Findings

- **[fragile]** `planning/backlog.md:870` and `planning/active/task_plan.md:50` (the round-1 fix) — the justification
  now says a backticked `CLAUDE.md` "would make move 34 wait on the seven open moves whose Touches name it (13, 23, 25
  to 28 and 32)". The membership is right (those seven name `CLAUDE.md` per `lanes`), but the consequence is not.
  With `CLAUDE.md` added to batch 48 on a copy, `lanes` prints CLASH 34 with 13, 23, 25, 26, 27, 28 and 32, and three
  of those are already ordered by this pass: move 34 already waits on 23, and moves 25 and 28 wait on move 34 (their
  `waits on` cells name 34). Making move 34 wait on 25 or 28 would be a cycle. The real cost of the backticked path is
  four new orderings, against 13, 26, 27 and 32, whose direction the sweep would choose (by this pass's own rule for
  25 and 28, those long-waiting moves could equally wait on 34). The sentence is the stated reason for keeping a known
  `CLAUDE.md` edit off the parser's Touches line, so it overstates that cost; the fix of round 1's quantifier carries
  a new wrong claim one step on.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[security]** `planning/active/task_plan.md:58` — the batch 48 cred-floor bullet states a fact about our machines
  (how many there are, of what kind, and the package version installed on them). The repo's `CLAUDE.md` keeps machine
  facts out of everything tracked, `planning/` included, and this public repo's planning files travel into the archive
  on `/planning-archive`. The bullet's reason stands without it ("one floor across the repo's cred readers is
  simpler"); drop the clause.
  - **Rule:** none

- **[fragile]** `planning/active/progress.md:78` and `planning/active/task_plan.md:158` — both record that `lanes`
  printed seven `CLASH` lines `main`'s file does not. Diffing `lanes` on 3f725956's file against the branch's gives six
  new pairs (8/13, 11/34, 23/34, 25/34, 28/33, 28/34). CLASH 8 27 is already on `main`'s file (through
  `vignettes/tuning-method.Rmd` and `inst/method/pipeline.csv`); the pass widened it with `inst/method/settings.csv`
  and `inst/vignette-data`, which `task_plan.md:161` half-says ("already waits on 27"). The validation the record
  supports (no CLASH the report did not name, no UNKNOWN) still holds; the count in the measurement record does not.
  - **Rule:** code-check.md "One fact derived twice"

No parse, tick, `next`, `free`, `unplaced` or `prwaits` defect found; no wrong issue number; no Touches path missing on
`origin/main`; the file and the umbrella bodies on GitHub agree on every batch's members, waits and Touches; no home
path, host name, client or private-repo name in the added lines beyond the second finding.
