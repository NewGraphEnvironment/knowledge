# Task: Backlog sweep 2026-12-21 (#476)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work: this plan is the sweep's report (`/backlog-sweep` steps 0 to 4). The owner's yes,
or the coordinator's plan gate where the report counts no closure, is the go; the build then writes
`planning/backlog.md`, files the umbrella issues and opens one pull request that closes this issue.

Sweep: 5 moves, 5 batches, 0 closures, 76/76 placed

## Decided at the gate

Drafted with no plan gate in this pane (parked for the coordinator's plan gate, 2026-12-21). Mechanism decided in the
plan, each with its reason:

- **No new issue joins a parked move.** Moves 55 and 60 share files with batch 80, but both carry parked, reviewed
  plans (read on their branches), and adding members would change a plan already reviewed; batch 80 is its own move,
  clashing with them on shared files only.
- **Batch 46 gets a move of its own (65), waiting,** with #63's and #148's remainders, since all four need the same
  evidence build and promotion. Its method-table question is dropped from its gate: the owner settled it at link's plan
  gate (2026-12-14), as #348's body records.
- **#474 is a move apart from the retune (63, open now):** the retune is blocked on link's builds while the fix can land
  today. The retune does not wait on it (#474 expects no score to move): it is best landed first, an order of
  preference (Plan review).
- **Move 49 waits on move 65:** batch 68 inherited move 8's promotion wait (`scripts/0335-promote.R` reruns the chinook
  bundle script move 49 replaces), and move 8 is ticked, so the cell read as met (Plan review's blocker).
- **The retune's state names the provenance track's #162,** which move 8's gate put before the retune's runs.
- **#467 and #470 share one move (62)**: two research-file edits, one sonnet session, no open move on either file.
- **One-issue moves 63 and 64 are their own umbrellas,** as moves 56 to 59 are; umbrellas are filed for moves 61, 62
  and 65 only.
- **The pass's edits are a script**, `planning/active/backlog_pass.py`: it reproduces the draft the lanes check read
  (checked with `cmp`), and refuses if any anchor in `planning/backlog.md` has moved, so the build writes exactly what
  this report shows or stops.

## The report

### Proposed closures

None. Every unplaced issue has an open ask on `origin/main` (`findings.md`, "What the pass measured").

### Moves and batches

| move | umbrella | batch | members | gate | model, and why |
|---|---|---|---|---|---|
| 61 | new | 80: the evidence gate reads ranges across a line, files still to download and the thermal file | #475, #471, #459 | — | opus: code in a script the whole evidence table passes through (its testable helper moved under `R/`), and a count across every `text` row before the fix |
| 62 | new | 81: `research/flow_requirements.md` consolidated, `research/fdis_export.md`'s pass range | #467, #470 | — | sonnet: research-file edits, well specified |
| 63 | #474 | 82: the fixed-effects fit drops a constant column by tolerance | #474 | — | opus: a numerical change in the scorer, checked by a DEV run |
| 64 | #463 | 83: the public sweep's GitHub hits | #463 | per hit, edit with older revisions deleted by the owner, or recreate | sonnet: a pattern change and a read of each hit; the forks are the owner's |
| 65 | new | 46: the retune on link's current builds, with the exception and rainbow trout remainders | #348, #349, #63, #148 | one or two candidate runs; the full network; #219's v3 upload; the near-a-river tie-break | fable then opus: the plan carries every gate decision, the build runs the scripts |

Why each is here:

- **Batch 80** (`scripts/0280-literature-verify.R`): #475 (a range split by a line break read as one number, the cause
  of #442's wrong note), #471 (a PDF still downloading read as a failed upload) and #459 (the thermal file into
  `QUOTED_DEFAULT`) share one full `0280` run and its committed logs. Open now.
- **Batch 81**: #467 consolidates the flow-needs file (3,026 words, over the limit); #470 corrects the FDIS pass range
  (2–24, not 2–8), the added sentence paid for by a cut, since that file stands at 2,980 of its 3,000 words. One
  session, one PR. Open now.
- **Batch 82**: #474, filed from move 8: the fixed-effects fit keeps a non-dyadic per-group constant column instead of
  dropping it. Open now; best landed before the retune's runs.
- **Batch 83**: #463, the GitHub half of the public sweep's triage (move 48 did the tree). Open now.
- **Batch 46** (already in the file, now move 65): #348 and #349 retune on link's current minimal and full builds; #63's
  thresholds-table columns and per-species reading and #148's rainbow trout, steelhead and kokanee read ride its evidence
  build and promotion. **Waiting** on link's province-wide builds at its current tokens, which link's backlog lists as
  waiting, and on the provenance track's #162, which lands before its runs (move 8's gate, decision 4). Its stale
  sentences (batches 13 and 23 riding, the move opening after moves 13 and 27, wet's blended build not yet uploaded)
  are rewritten.

The `## Order` table's `headless` cell reads `likely` for batches 80, 81 and 82, `—` for 83 and 46.

**Tracks:** #462 stays on the baselines track (#139), in flight with PR #469; #464 stays on the tuning-pages track
(#413), one at a time with the page members, after #462's PR (which changes the chinook page only), and whichever of
it and moves 44, 49 and 60 (each editing `R/tuning_report.R`) merges second brings `main` in. The tracks paragraph says
so.

### Ranked top three

The previous pass's first, #449 (move 56, a recurrence), is claimed by a parked plan. Of the free work:

1. **Move 61:** the gate is the check every evidence row passes, and #475 is a found defect class (#442's note), not a
   hypothesis; moves 55 and 60 append rows the fixed gate would read.
2. **Move 63:** small, and best landed before the retune's runs, so the regrade runs on settled code.
3. **Move 62:** #470 states a wrong number in a research file readers size models from.

### Lanes the pass makes

New `CLASH` pairs (all `UNORDERED`, each a shared file and no wait): 44–65, 49–65, 59–65, 60–65 (batch 46's promotion
files, uncounted while batch 46 sat under ticked move 8; move 60 is still best landed before the promotion, an order of
preference), 55–61 (`scripts/0280-literature-verify.R`, `data/literature_evidence.csv`) and 60–61
(`data/literature_evidence.csv`); move 55's plan compares its full `0280` run with the 2026-12-15 logs, so whichever
of 55 and 61 lands second compares with the logs on `main` then. Real dependency written into `waits on`: move 49
waits on 65 (existing row changed). Move 65 does not wait on 63 (an order of preference). No older batch's Touches
line is narrowed. Lanes: 61 AD (with 55), 62 AE, 63 AF, 64 AB, 65 E.

### Research issues

None: the research-file check flagged three files, each carried by an open issue (#329, #467, #427).

### Umbrella drafts

Filed at step 7 with these titles and bodies, through `--body-file`.

#### Move 61

Title: `Backlog move 61: the evidence gate reads ranges across a line, files still to download and the thermal file`

```markdown
**If we do it:** the evidence gate reads a number range broken across a line as the page prints it, refuses an
abstract-only row whose paper is still downloading, and checks `research/thermal_requirements.md`'s quotes on every
run. **If we never do:** a number joined by a line break can pass the gate, as the one behind #442 did, an abstract
row can pass on a machine still downloading its PDF, and the thermal file's quotes can drift unchecked.

Move 61 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 61, and places it nowhere in the backlog file.

## Batch 80: The evidence gate reads ranges across a line, files still to download and the thermal file

**Why here:** all three change `scripts/0280-literature-verify.R` and share one full `0280` run, its logs committed;
#475's count reads every `text` row once. Move 55 edits the same script and move 60 runs it; neither needs this move's
code, so this move starts now, and whichever merges second brings `main` in.

**Touches:** `scripts/0280-literature-verify.R`, a new `R/literature_verify.R`, a new
`tests/testthat/test-literature_verify.R`, `data/literature_evidence.csv`, and a test page that breaks a range across
a line.

**To decide at the plan gate:** nothing for the owner. A row #475's count finds wrong is corrected against its PDF;
data row 1027's note stays move 55's. Move 55's plan compares its full `0280` run with the 2026-12-15 logs, so
whichever of moves 55 and 61 lands second compares with the logs on `main` then.

| issue | title |
|---|---|
| #475 | 0280 reads a number range broken across a line as one number (3-6 % as 36 %) |
| #471 | 0280 reads a PDF still to download as a failed upload |
| #459 | Evidence gate: add research/thermal_requirements.md to QUOTED_DEFAULT |
```

#### Move 62

Title: `Backlog move 62: research/flow_requirements.md consolidated, research/fdis_export.md's pass range`

```markdown
**If we do it:** `research/flow_requirements.md` is back under the research-file length limit, and
`research/fdis_export.md` states the pass range the FDIS export holds. **If we never do:** the research-file check
flags the flow file at every pass, and a reader sizes a pass-level model for at most 8 passes when 53 visits have more.

Move 62 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 62, and places it nowhere in the backlog file.

## Batch 81: `research/flow_requirements.md` consolidated, `research/fdis_export.md`'s pass range

**Why here:** two research-file edits, one sonnet session and one pull request; no open move edits either file, though `research/segment_low_flow.md` (move 58's write-up, merged) cites the flow file's percent-of-MAD needs, so the consolidation keeps them or updates that citation. The
gradient track's #322 and the single #277 add to `research/fdis_export.md` after this, which stands at 2,980 of its
3,000 prose words, so #470's added sentence is paid for by a cut in the same file.

**Touches:** `research/flow_requirements.md`, `research/fdis_export.md`, and, in words, the flow file's row of the
research README.

**To decide at the plan gate:** nothing for the owner.

| issue | title |
|---|---|
| #467 | research/flow_requirements.md: consolidate under the length limit |
| #470 | research/fdis_export.md: the FDIS pass range is 2–24, not 2–8 |
```

#### Move 65

Title: `Backlog move 65: the retune on link's current builds (waiting)`

```markdown
**If we do it:** the published thresholds are retuned on link's current minimal network with wet's filled discharge and
on its full network, the thresholds table says per species what distance to a river rests on, and rainbow trout and
kokanee come back read against steelhead. **If we never do:** link keeps reading picks made on an older network and
another flow source, and the near-a-river exception and the rainbow trout rule stay unread on current evidence.

Move 65 of `planning/backlog.md`, **waiting** on link's province-wide builds at its current tokens (its minimal bundle
on wet's filled discharge and its full `default` build), which link's backlog lists as waiting, and on the provenance
track's #162. Move 63 (#474) is best landed before its runs. Move 49 waits on this move. Start it with `/planning-init <this issue>` once both are met: one phase per batch, one
pull request. A full retune and a promotion start on the owner's word, given for this retune on 2026-12-05; the
promotion still waits on it after the candidates. When the plan finds that a batch, or one of its members, is more than
one pull request's work, it carries the first piece and files each other piece as its own issue naming move 65, and
places it nowhere in the backlog file.

## Batch 46: Retunes on wet's discharge and link's full network

**Why here:** each is a full regrade and a promotion: one evidence build carries #148's read, and one promotion carries
#63's columns and the owed list #348 and #349 both carry (move 8's cargo). The provenance track's #162 lands before the
runs (move 8's gate, decision 4). Move 49 waits on this promotion, which reruns the chinook bundle script it replaces.

**Touches:** `R/link_flow.R`, `tests/testthat/test-link_flow.R`, `scripts/0320-tune-run.R`, `data/archive_index.csv`,
`data/thresholds.csv`, `data/thresholds_groups.csv`, `data/tune/`, `data/compare/`, the vignette bundles and
bibliographies, `man/figures/readme-bulk.png`, `inst/method/settings.csv`, `research/tuning/`, `R/thresholds_table.R`,
`inst/receipt/thresholds.yaml`, `research/exception_evidence.md`, `research/bayesian_alignment.md`,
`vignettes/tuning-bayesian-practice.Rmd`, `tests/testthat/test-tune_repick.R`, `tests/testthat/test-vignette-data.R`,
`tests/testthat/test-thresholds_table.R`, the four other tuning articles' inline checks, `README.md`,
`research/habitat_thresholds_tuned.md`, `research/rainbow_rearing_tuned.md`.

**To decide at the plan gate:** one candidate run or two, and whether #349's full-network run also reads wet's
discharge; whether the published table moves to the full network; whether #219's `knowledge/fdis/v3` upload waits for
this evidence rebuild or goes up first from the published build; the near-a-river tie-break (decision 2 of move 8's
gate), put again on `research/exception_evidence.md`'s numbers before the promotion.

| issue | title |
|---|---|
| #348 | Retune the published flow thresholds on wet's discharge, on the minimal network |
| #349 | Tune the published rules on link's full network |
| #63 | Distance to a river: measure its evidence per species and decide the tie-break on it |
| #148 | Bring rainbow trout rearing back when link models it: a test of the return, and the outcomes it would be tuned on |
```

### Placed count

76 frozen, 76 placed: 13 singles, 28 on tracks (#462 and #464 among them), 32 in moves (27 members and 5 umbrellas
that are not members; the new moves hold #475, #471, #459, #467, #470, #474, #463, and batch 46 gains #63 and #148),
2 (#64, #90) named first in ticked batches 7 and 20 and read as placed through open batches 63 and 68, which carry
what is left of them, and #476, this pass's own issue, which its pull request closes. Whether #64 and #90 can close
is left for the next pass to read ask by ask.

public repo: the file and the umbrella bodies will be scanned before writing.

## Phase 1: Write the pass and file the umbrellas

- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to
  `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or
  empty
- [x] `/backlog-sweep` step 5: its re-list and go stamp, then
  `python3 planning/active/backlog_pass.py planning/backlog.md planning/backlog.md`; a `GO-CLOSED` or `GO-MERGED`
  line is applied by hand as step 5 says, and an anchor the script refuses is edited by hand to the same text; then its
  coverage block with `SWEEP_ISSUE=476`
- [x] `/backlog-sweep` step 6 with `UMBRELLAS=3`: the three bodies above drafted to `$GD/umbrella_61.md`,
  `umbrella_62.md` and `umbrella_65.md` after the go stamp, then the scan over the file and the drafts
- [x] Step 7: file the three umbrellas; replace the stand-ins `#9061`, `#9062` and `#9065` in the Moves table, the
  `## Order` table and the carry lines with the filed numbers; the tick check on a copy, the lanes check, the model
  check. No closure is commented: the pass has none
- [x] Step 8 on this branch, never the default branch: `prwaits` and `unwait`, then commit `planning/backlog.md`
  ("Backlog pass: 5 moves, 5 batches, 0 closures"); the push is the branch's, through `/gh-pr-push`
- [x] `/code-check` after the last edit to `planning/backlog.md`
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #476`, outside any code span

## Validation

- [ ] Tests pass (no code changes; the coverage, tick, lanes and model checks of steps 5 and 7 are the tests)
- [x] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: step 5's coverage block prints `COVERAGE: all 76 frozen issues placed` (#476 exempt); step 7's tick
check prints `TICK: every open move ticks cleanly on a copy`; `lanes` prints no `UNKNOWN` and no `CLASH` beyond the
six named above; the scan prints `SCAN: clean`; `backlog_moves.sh next` names a free move.
