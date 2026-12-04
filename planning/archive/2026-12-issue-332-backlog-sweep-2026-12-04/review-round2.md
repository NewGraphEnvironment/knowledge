# Code-check round 2: backlog sweep 2026-12-04 (#332)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of the 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); none of the
  other H3s (no heading names a tool or shape this diff uses: Markdown read by a shell parser, no code changed).
- `code-check-r.md`: 0 headings read (no R in the diff).
- `code-check-shell.md`: 0 headings read (no shell added; the parser was run on the file and on a scratch copy, not changed).
- `code-check-spatial.md`: 0 headings read (no spatial code).

## What was checked

- `backlog_moves.sh` `list`, `next`, `free`, `lanes`, `prwaits` on the branch's `planning/backlog.md`: no `REFUSE`, no
  `UNKNOWN`; `next` and `free` name #342 (move 31). Every `CLASH` pair is ordered by a direct `waits on` edge; no wait
  without a clash behind it among the new ones. `tick` of #342 to #345 on a scratch copy finds each row and batch, after
  which `free` names #307 (move 23).
- `unplaced` against the 83 open issues: #332, #334, #337, #338, #339 only. Frozen set (84) minus open = the nine
  recorded closures; open minus frozen = the four new issues and #342 to #345.
- GitHub: PR #335 closes #278, #286; #336 closes #245, #270; #340 closes #14, #130, #290, #306; #341 closes #280, as
  recorded. #76 does not resolve. #301 carries `track:habitat-map`, its members table lists #302 and #303. #139's members
  order #280, #281, #323, #331. Umbrella bodies #342 to #345 agree with the file's waits and gates, and #345 now says #322
  and move 32 run one after the other, as the tracks sentence does.
- `origin/main`: `inst/method/baselines.csv` exists; PR #336 edited `research/fdis_export.md`, `_pkgdown.yml`,
  `NAMESPACE`; the pinned headings batch 42 names exist; `data-raw/bayesian_alignment_check.R:54` holds `n_quotes` 23;
  `research/bull_trout_life_history.md:305` cites the habitat-literature heading; `scripts/0310-evidence-build.R:453`
  calls `knw_bcfishobs_match()`.
- Round 1's fixes: no private repository name, home path or host name remains in any added line of the six files.

## Findings

- **[severity: fragile]** `planning/backlog.md:747` (batch 45), and umbrella #345's body — the same defect round 1 fixed
  for #322, one track item over. Batch 45 says "The baselines track's #281 also edits `0250`", and move 32's Touches name
  `scripts/0250-fiss-evidence.R`, but neither the batch, #345, nor the baselines sentence at line 116 orders #281 against
  move 32. #281 is now `in-flight` (label on GitHub; branch `origin/281-grayling-read-the-fiss-workbook-records`, parked
  2026-12-04) and its plan edits `scripts/0250-fiss-evidence.R` (a new presence species and group logic in `group_of()`),
  `data/fiss_evidence.csv`, `scripts/README.md`'s `0250` lines, `inst/NOTICE.md` and `NEWS.md`. Move 32 changes how
  `0250`'s dedupe is reused for the workbook classes. `lanes` cannot see a track item, so nothing stops a move-32 session
  from starting while #281's PR is open on the same script. Say where #281 sits against move 32 (it is in flight, so
  likely "#281 first; move 32 plans on its `0250`") in batch 45, #345's body and the baselines sentence. The same plan
  also shares `scripts/README.md` with moves 23, 25 and 28 and `inst/NOTICE.md` with moves 25 and 26, which the text
  does not mention either; those moves wait on 29 to 31 and cannot start soon, but the round-1 fix's own wording
  ("runs beside no open move") is the shape that would cover them.
  - **Rule:** none

- **[severity: fragile]** `planning/backlog.md:728` (batch 44), `planning/active/findings.md:287`, and umbrella #342's
  body — "the `0290` to `0293` tables frozen on the published v2 visit tables" contradicts the tree. On `origin/main`,
  `scripts/0290-bt-use-build.R` (header, lines 3 to 11) is written from the current evidence build (`scripts/0310`,
  #57) and says only "0291-0293 are frozen on the published v2 tables (0299 PULL=TRUE VERSION=v2) and are not run on
  this table"; `CLAUDE.md` says the same (`0290`, `0294` and `0296` write from the `0310` build; `0291`–`0298` are
  frozen on v2). Move 31 re-verifies `research/habitat_weights.md` and `research/bt_spawning.md` against these tables and
  is told to say "which build its figures are on", so the spec hands that session a wrong premise: it may restore v2 to
  rerun `0290`, or record `0290`'s population as v2's when the current `bt_use_visits.csv` is the newer build's. Write
  "`0290`'s visits (from the current evidence build) and the `0291` to `0293` tables frozen on the published v2 visit
  tables", in the file and in #342's body.
  - **Rule:** none

index, diff and changed files read from file
