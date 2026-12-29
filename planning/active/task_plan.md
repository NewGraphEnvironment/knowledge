# Task: Backlog sweep 2026-12-28 (#551)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work: this plan is the sweep's report (`/backlog-sweep` steps 0 to 4). The owner's yes, or
the coordinator's plan gate where the report counts no closure, is the go; the build then writes `planning/backlog.md` and
opens one pull request that closes this issue.

Sweep: 2 moves, 2 batches, 0 closures, 55/55 placed

## Decided at the gate

Drafted with no plan gate in this pane (parked for the coordinator's plan gate, 2026-12-28). Mechanism decided in the plan,
each with its reason:

- **Two one-issue moves, each its own umbrella.** #541 and #547 share no build and no decision, and only the research index as a
  file. No umbrella issue is filed. Both can run at once.
- **Neither joins an open move.** The four open moves all wait on something, and these two can start now.
- **#541's database reload is not move 78's.** Move 78 reads wet's published files. The reload is link#687's, and the retune (move 65)
  checks what it left and loads only where a check fails (cut back so in code-check round 4; the draft gave the reload to the retune). After a reload `scripts/0326-review-grade.R` refuses that database until a promotion, so an
  early one would stop the review map's grades from being made again from it.
- **link's move reloads first, so move 65 checks before it loads** (Plan review). link's province-wide builds need the new flow, and
  move 65 waits on those builds. link's own script loads a part of the table, which the evidence build cannot use.
- **The old flow table: left to link's issue and the owner** (code-check rounds 1 to 4, 2026-12-28). The plan had it renamed aside,
  never dropped. Four review rounds found the rename step short of link's own plan, which copies the annual pick to a side table and
  drops the table, so the text was cut back to what the code verifies: the retune checks what link's reload left and loads whole where a
  check fails. Whether the 2026-10-24 load is kept whole is open below and on link#687.
- **#162 lands last of move 65's waits** (Plan review, the Blocker). The first draft had #162 and move 65 waiting on each other. It
  lands once link's builds are in, just before the retune's runs, as move 8's gate decided.
- **#547 is a move and not a baselines track member.** Every member the track lists is closed, and #547 is one reading job
  that can start. A baseline value it would move is still the owner's to decide.
- **#549 stays on its track.** The habitat-map track's claimed branch is already building it.
- **The pass's edits are a script**, `planning/active/backlog_edits.py`, so they survive `main` moving before the go.

## Open decisions

1. **Keep the 2026-10-24 flow load whole when link reloads?** On the database holding the published build, the load the published
   grades were made on holds every month and source, and wet no longer publishes it. link#687's tasks copy its annual pick to a side
   table and drop the table; renaming it aside keeps all 29 GB. Asked on link#687; it decides nothing in this pass's file.
   - (a) Recommended: rename it aside before link's reload, and delete it only on the owner's word later
   - (b) link's side copy of the annual pick alone, as link#687's tasks say
   - If not answered: link#687's tasks as written, (b)
   - With (a), link's own steps for link#687 change too: they copy the annual pick to a side table named for the load, which a
     rename aside could want the same name as (code-check round 5)

## The report

### Proposed closures

None.

### Moves and batches

| move | umbrella | batch | members | gate | model, and why |
|---|---|---|---|---|---|
| 78 | #541 | 97: the low-flow flag on wet's new segment flow | #541 | — | sonnet: one rerun of a script, with a stated expectation |
| 79 | #547 | 98: seven more sources on bull trout rearing's limits | #547 | whether a width or flow limit a source gives moves a baseline value, asked once the sources are read | opus: each row's meaning is judged against its paper |
| 65 (waiting) | #491 | 46: the retune | unchanged | unchanged | unchanged; its text gains the flow reload |

**Why 97:** `data/segment_low_flow_run.csv` names wet's flow build of 2026-12-05, and wet replaced it on 2026-12-27.
`research/segment_low_flow.md` says the change was still to come and unmeasured. Measured for this pass: 24 of the reach's 295
segments carry changed flow, on the water balance alone, and 0.887 km changes class, on the readings scaled to the gauge.

**Why 98:** bull trout rearing's width and flow baselines have no source. The central Zotero library holds none of the seven.

**Touches, 97:** `data-raw/segment_low_flow_flag.R`, `research/segment_low_flow.md`, `data/segment_low_flow_run.csv`,
`data/segment_low_flow_reach.csv`, `data/segment_low_flow_gauges.csv`, `research/README.md`,
a new `scripts/logs/flow_window/20261229_segment_low_flow_flag.txt`

**Touches, 98:** `data/habitat_modelling_additions.csv`, `data/bull_trout_additions.csv`, `data/literature_evidence.csv`,
`inst/method/baselines.csv`, `tests/testthat/test-baselines-register.R`, `research/habitat_literature.md`,
`research/habitat_weights.md`, `research/baseline_anchoring.md`, `research/flow_requirements.md`,
`research/thermal_requirements.md`, `research/tuning/bull_trout_rearing.md`, `research/tuning/blocks/bull_trout_rearing.yml`,
`research/README.md`, a new `scripts/logs/habitat/20261229_literature_verify.csv`,
a new `scripts/logs/rag/20261229_0270_habitat_modelling_547_live.log`

The `## Order` table's `headless` cell reads `likely` for batch 97 and `—` for batch 98, which has a gate.

### Ranked top three

1. **Move 78 (#541):** a published table rests on a flow build that no longer exists, and one short rerun puts it right.
2. **Move 79 (#547):** may give two placeholder baselines a source. A moved value reaches the retune only if link adopts it before
   its next province-wide run, so sooner is better.
3. **#426, the tuning pages track's next page (coho rearing):** the figures (move 44) and then the data bundles (move 49)
   wait on that track's last page.

No issue names a failure that has happened again. #162, ranked third by the last pass, is out of the list: it changes the walk,
which stops the review map's grades from being made again from `main` until a promotion, so it lands just before the retune.

### The waits

- **Move 11:** the owner's word (parked 2026-09-04; the row has waited since 2026-11-09). Left alone.
- **Move 44:** #429 is open; waiting since 2026-12-17.
- **Move 65:** since 2026-12-21. link's move for the province-wide builds is still listed as waiting on the operator's word, and
  #162 is open. A build of the bundle it needs exists for four watershed groups only (read 2026-12-28).
- **Move 49:** open, behind moves 44 and 65.
- **Single #239:** the database holding the published build has no `discharge.wet_load` (read 2026-12-28); the flow reload writes it.
- **Singles #228 and #186:** the moves they followed have merged, so their lines now say they can start.
- **Single #329:** #320 and #322 are open. **Single #505:** the 2026 eDNA results are not in. **Single #209:** the report owners.

### What claimed branches already build

No move is claimed. #301 is, on `301-large-river-flow-limits`, whose branch builds #549 (`research/large_rivers.md`, two scripts
and a table). It also rewrites the habitat-map sentence of this file's track paragraph, so this pass leaves that sentence
alone and names #549 in its own singles list.

### Lanes the pass makes

Move 79 clashes with moves 44, 49 and 65 on `research/tuning/`, all three `UNORDERED`. Those moves rewrite every page there, so the
directory on their Touches lines is right and is not narrowed. No wait: whichever merges second generates bull trout rearing's
page again. Moves 78 and 79 are `FREE` against each other. No `UNKNOWN`. No `waits on` cell changes.

### Documents several moves add to

None needs a section per move: the two new moves edit their own places in each file they name.

### Orders outside the moves

- #351 (access track) also appends rows to `data/literature_evidence.csv`, as move 79 does: whichever merges second appends after
  the other's rows and corrects the row numbers it cites.
- #464 (tuning pages track) rewrites every generated page, bull trout rearing's among them: the second generates them again.
- PR #550 (habitat-map track) is the only open pull request, and it edits no file a new move names.
- The new research issue on `research/habitat_literature.md` comes after move 79, which adds to that file.

### Tracks, and what each has next

Baselines (#139): every listed member is closed. Habitat map (#301): link's rebuild without the upper flow limits closed on
2026-12-28; what is left of it here is PR #550, with #549 beside it. Tuning pages (#413): #426. Timing (#243): #241. Gradient (#70): #320; the fresh issue its windows and lidar
waited on was closed on 2026-12-22 and replaced by three, still open, so the track's line is corrected. Access (#132): one piece
to file. No issue joins or leaves a track.

### Research issues

Seven files are flagged. Five are carried: `research/field_gradient.md` by #329, and the coho, grayling, steelhead and westslope
cutthroat `_tuned` files by #426 to #429. Two get an issue, filed on the go and placed by the next pass:

**1. `research/habitat_literature.md: consolidate under the length limit`**

> **If we do it:** `research/habitat_literature.md` is back under the research-file length limit, so a reader finds what the
> literature says about chinook and bull trout habitat limits without reading two reviews in full. **If we never do:** the
> research-file check flags it at every pass, and each species' baseline review makes it longer.
>
> `research/habitat_literature.md` holds 3,459 prose words, over the 3,000-word limit (research-file check, 2026-12-28). #544 added
> bull trout rearing's baselines beside chinook's (#331). Consolidate it: revise each statement in place, delete what a later
> finding superseded, and keep each measurement's date and the issues it came from. `research/baseline_anchoring.md`,
> `research/bull_trout_redds.md` and the bull trout rearing page's block name its sections by heading, and
> `research/access_gradients.md` quotes it, so search for a heading or that sentence before changing it. #547 (backlog move
> 79) adds to this file, so this comes after it. The next `/backlog-sweep` places it.

**2. `research/modelled_discharge.md: re-verify against what it describes`**

> **If we do it:** `research/modelled_discharge.md` says what wet's published flow is as of a current date, so a reader can rely on
> it when choosing a flow. **If we never do:** it keeps describing a build of October 2026 that wet has replaced several times, and
> the research-file check flags it at every pass.
>
> `research/modelled_discharge.md` was last verified on 2026-10-27 (its older sections on 2026-10-07), and the research-file check
> flags it for age (2026-12-28). Re-read it against wet's current release and build. Since then the water balance's
> flow on 53,833 main-flow segments has become the flow at the segment, with an `area_source` column saying so (#541), and the
> file's account of which build the database holds is out of date. The database's flow is reloaded before the next retune (#348), so
> say which build each figure is on rather than which one a database holds, and give it a current
> `**Verified:**` date; its `research/README.md` row says what it covers today. The next `/backlog-sweep` places it.

### Umbrella drafts

None: each new move is its own umbrella.

### Placed count

55 frozen, 55 placed: 13 in moves, 13 singles, 26 on tracks, 2 (#64, #90) through open batches 63 and 68, which carry part of
what is left of them, and #551, this pass's own issue. None had been left open in a ticked batch.

public repo: the file and the issue bodies will be scanned before writing.

## Phase 1: Write the pass

- [x] Merge `origin/main` into the branch first: each move that merges ticks `planning/backlog.md` there
- [x] `/backlog-sweep` step 0 again; write `findings.md`'s `## Frozen set` to the git directory's frozen list every time,
  replacing whatever is there, and refuse when that section is missing or empty
- [x] `/backlog-sweep` step 5, with this issue exempt (551): `planning/active/backlog_edits.py` makes the draft from `main`'s
  file. Apply each line the go prints as step 5 says, and read again what the pass states as of its date (#429, #162, #549 and
  its branch, PR #550, claimed moves, wet's release and flow build). Make each fix in `backlog_edits.py`, not in the
  draft. Then the draft is the file, and the coverage check passes
- [x] Step 6: the scan over the file and over each issue body below. No umbrella body is drafted (`UMBRELLAS=0`)
- [x] Step 7: file the two research issues above. No closure to comment. The tick check on a copy, the lanes check, the model
  check
- [x] Step 7's body block for moves 65, 78 and 79. #541's and #547's bodies are the issues' own and hold no batch section: where the
  block would add one, or reports text it would lose, leave the body and edit it as the next task says
- [x] Edit these issue bodies, each scanned first: (the rename wording below was cut back in code-check round 4: the reload is link#687's, the retune checks what
  it left, and keeping the 2026-10-24 load whole is open decision 1)
  - #541: name move 78; its first task becomes "the reload is the retune's (#348) on the database it runs on, and link's
    on every other", its second carries this pass's counts (124 of
    45,529 visits; 24 of 295 reach segments), and its third is the low-flow rerun
  - #547: name move 79, the two track issues that share its files, and the research issue that follows it
  - #348: the reload's steps, from batch 46's new paragraph: check what link's reload left, rename the old table aside, load whole,
    and what stops working until the promotion
  - #162: when it lands: once link's province-wide builds are in, just before the retune's runs, and why not sooner
  - #351 and #464: the order with move 79
  - link's open issue on the same reload: after it, this repo's review grades cannot be made again from that database until the next
    promotion; and a suggestion to rename the old table aside instead of dropping it, which also keeps the old flow its count needs
- [ ] `/code-check branch` after the last edit to `planning/backlog.md`: before each round, merge `origin/main` and run step 8's
  re-read (`MODE=round`), applying each new line before the round reads
- [ ] Step 8 on this branch, never the default branch: open any move whose pull request has merged, then commit
  `planning/backlog.md` ("Backlog pass: 2 moves, 2 batches, 0 closures"); the re-read with `MODE=push` before each push
- [ ] `/planning-archive`, then the push re-read over the archived `findings.md`, then `/gh-pr-push`, the PR body carrying
  `Closes #551` outside any code span

## Validation

- [ ] Tests pass (no code changes; the coverage, tick, lanes and model checks of steps 5 and 7 are the tests)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: the coverage check prints all 55 frozen issues placed; the tick check passes for every open move; `lanes` prints no
`UNKNOWN` and no new `CLASH` but move 79's three; the scan is clean; the free list names moves 78 and 79; #491's body agrees with
the file.
