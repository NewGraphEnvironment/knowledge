# Task: Backlog sweep 2026-12-25 (#528)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work: this plan is the sweep's report (`/backlog-sweep` steps 0 to 4). The owner's yes,
or the coordinator's plan gate where the report counts no closure, is the go; the build then writes
`planning/backlog.md`, files one umbrella issue and one research issue, and opens one pull request that closes this issue.

Sweep: 2 moves, 2 batches, 0 closures, 57/57 placed

## Decided at the gate

Drafted with no plan gate in this pane (parked for the coordinator's plan gate, 2026-12-25). Mechanism decided in the
plan, each with its reason:

- **#482 is placed, not closed.** Its own tasks are ticked, but its aim, one record per work, is not reached: 13 groups a
  store reads still hold more than one record, and move 67's pull request says it stays open for them. It joins #521, which takes
  three of those records and works in the same files. Whether it then closes is that move's gate.
- **#521 and #482 make a new move (73).** #521 was split from move 67, which has merged, and no open move touches its files.
- **#527 is a move of its own (74), open now.** wet 0.15.0, released 2026-12-25, carries the column it needs. It does not
  wait for wet to mend the flow tables too: that work has not started, the rerun is short, and the present run record
  names a tree wet has replaced.
- **#520 joins move 65**, as its own body says the retune's pick report covers it. As a single it would wait on the same
  evidence build. #303's pick report on link's new minimal build covers it too if that comes first (Plan review).
- **Corrected at code-check round 3:** the Nazko in link's coho range moves neither the coho rearing folds nor the pick by
  itself (#520's own section said the folds move), and four of #482's 13 groups can be settled here. Whether #520 closes on
  that measurement is the owner's.
- **A research issue is filed for `research/fdis_export.md`**, 3,472 prose words against the 3,000 limit. No open issue
  carries it (#431, which last cut it, is closed). The next pass places it.
- **The pass's edits are a script**, `planning/active/backlog_pass.py`, which wrote the draft the lanes check read and
  refuses if any text it edits has moved. It takes the new umbrella's number as its third argument.

## The report

### Proposed closures

None.

### Moves and batches

| move | umbrella | batch | members | gate | model, and why |
|---|---|---|---|---|---|
| 73 | to file | 92: duplicate central Zotero records no search store reads | #521, #482 | whether #482 closes once the four groups this repository can settle are settled, the other nine left recorded in the verdict table (recommended), or stays open for them; whether the live library writes and any store push run unattended | opus: 67 groups read file against file, live writes |
| 74 | #527 | 93: the low-flow flag on wet's mended segment areas | #527 | — | sonnet: a rerun with a known expected result, and one section of a research file |
| 65 (waiting) | #491 | 46: the retune | adds #520 | unchanged | unchanged |

**Why here, 92:** one search of our repositories for the citation keys, one read of the groups and one triage rerun serve
both issues. The listing script, rerun 2026-12-25, gives 83 groups of 178 records: 16 a store reads, all settled, and 67
(141 records) with no verdict. The 67 touch no store, but #521's side items can: `5F63ZQUX` and `3H7AW369` are both in
`fraser`, and three of the left groups hold a record other stores read, so a merge that hands one a file changes a store.
18 of the 67 hold no PDF on any record, which `0275` merges by `patch` rows and not by `merge-items`, and 11 hold a record
with a note, which `merge-items` leaves behind unless the row names it (Plan review, corrected at code-check rounds 2 and 3).

**Why here, 93:** wet's catchment tree was rebuilt 2026-12-25 and `data/segment_low_flow_run.csv` names the one of
2026-12-04. This script is the repo's only reader of wet's segment traits. The last run already worked the size readings
at the mended areas and 0 km changed outcome, so the reach table's km are expected to stand.

**Touches, 92:** `data/zotero_duplicate_groups.csv`, `data-raw/zotero_duplicate_groups.py`,
`data/zotero_attachment_verdicts.csv`, `data/zotero_library_triage.csv`, `data/zotero_library_merges.csv`,
`data/zotero_key_map.csv`, `data/corpus_tags.csv`,
`research/zotero_libraries.md`, `research/README.md`, `scripts/README.md`, `CLAUDE.md`, and, where the three
keys are changed, `data/literature_evidence.csv`, `data/coho_members.csv`, `data/bull_trout_members.csv`,
`data/temperature_members.csv`, `research/kokanee_sockeye.md`, `research/coho_rearing.md`, `research/coho_smolts.md`,
`research/coho_overwintering.md`, `vignettes/planning-method.Rmd`, `vignettes/planning-method.bib`
(Plan review: the research README; `0275` left out at code-check round 2, since it needs no change)

**Touches, 93:** `data-raw/segment_low_flow_flag.R`, `research/segment_low_flow.md`, `data/segment_low_flow_run.csv`,
`data/segment_low_flow_reach.csv`, `data/segment_low_flow_gauges.csv`, `scripts/README.md`, `research/README.md`, `inst/NOTICE.md`,
a new `scripts/logs/flow_window/20261226_segment_low_flow_flag.txt` (Plan review: the three descriptions)

The `## Order` table's `headless` cell reads `likely` for batch 93 and `—` for 92.

**Tracks:** no issue joins or leaves one.

### Ranked top three

1. **#162, on the provenance track:** not a move, but the one thing in this repo the waiting retune (move 65) still needs,
   and move 49 waits behind that.
2. **Move 74 (#527):** small, and until it runs our published flag names a tree wet has replaced.
3. **Move 73 (#521, #482):** no store or report is wrong meanwhile; keys go on naming a copy without its file.

No recurrence was found among the four. `research/fdis_export.md` is over the length limit for a second time since it was
folded (#266, then #431).

### The waits

- **Move 11:** the owner's word, since 2026-11-09. Left alone.
- **Move 44:** #429 is open (`gh issue view 429 --json state`), waiting since 2026-12-17.
- **Move 65:** since 2026-12-21. link's move for the province-wide builds is still listed as waiting in link's own
  backlog, and #162 is open. Its other two waits, moves 68 and 69, have merged.
- **Single #239:** the database holding the published build has no `discharge.wet_load` (`to_regclass` returns NULL).
- **Singles whose order is now met**, left as singles: #228 (after move 32) and #186 (after move 29).

### What claimed branches already build

No move is claimed, and no pull request is open.

### Lanes the pass makes

One new `CLASH`, between the two new moves, `UNORDERED`: 73 and 74 both edit `scripts/README.md` and `research/README.md`
(Plan review). It is no wait: each edits its own lines there, both can run at once, and whichever merges second brings `main` in.
Both are `FREE` against every other open move (lanes W and AG), and there is no `UNKNOWN`. No `waits on` cell changes and no
older Touches line is narrowed.

### Research issues

One to file; the other five flagged files are carried (`research/field_gradient.md` by #329; the coho, grayling,
steelhead and westslope cutthroat `_tuned` files by #426 to #429).

Title: `Consolidate research/fdis_export.md under the length limit`

> **If we do it:** `research/fdis_export.md` is back under the research-file length limit, so a reader finds what the
> export holds without reading a log of every move that touched it. **If we never do:** the research-file check flags it
> at every pass, and each move that adds a finding makes it longer.
>
> It holds 3,472 prose words against a limit of 3,000 (the research-file check, 2026-12-25). #431 cut it under the limit
> on 2026-12-18; since then the published FDIS tables (#219), the hauls entered once per species (#499) and the
> unidentified-fish codes (#277) added to it.
>
> Consolidate it: revise each statement in place, delete what a later finding superseded, and keep each measurement's date
> and the issues it came from. Headings other files cite ("Placement", "The site span") stay, or their citers move with them.
> Two open issues still add to it, the sample-site gradient follow-ups (#322) and the retune (#491), which rewrites what it
> says of the published build; say in the plan whether to fold it before or after them.
>
> The next backlog sweep places it.

### Umbrella drafts

One to file, as move 73's umbrella.

Title: `Backlog move 73: Duplicate central Zotero records, the groups no search store reads`

> **If we do it:** every group of central Zotero records that look like one work has been read and settled, so a citation
> key names one record wherever our own documents allow it. **If we never do:** those keys go on naming whichever copy a
> report happened to cite, some of them the copy without the file; no search store is affected.
>
> Move 73 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request. It
> waits on no move. When the plan finds that a batch, or one of its members, is more than one pull request's work, it
> carries the first piece and files each other piece as its own issue naming move 73, and places it nowhere in the backlog
> file.
>
> ## Batch 92: Duplicate central Zotero records no search store reads
>
> **Why here:** one search of our repositories for the citation keys, one read of the groups and one triage rerun serve
> both issues. #521 holds the work: 67 groups of 141 records with no verdict (counted 2026-12-25). #482 is what is left of
> the 39 groups move 67 read: 13 still hold more than one record. Three records in the ten that citations hold are cited by no document: #521
> merges `GGQI5PI7` and `JQ79N33U`, and `TV74532E`, whose group holds no stored PDF, by `patch` rows.
> Four of the 13 can be settled here: in three, one copy is cited only by this repository (`PJKEP8P6`, `DSV49VIG` and
> `87KUWYF3`; code search of 2026-12-25, default branches only), so citing the other copy's key frees it, and
> `8YL29334;ZBQX4NDZ` is held only by its note. The other nine stay for the reasons in `data/zotero_duplicate_groups.csv`.
>
> The 67 touch no search store. #521's side items can: `5F63ZQUX` and `3H7AW369` are both in `fraser`, and a merge that
> hands a file to a record a store reads changes that store. The plan names the stores it updates and pushes.
>
> 18 of the 67 groups hold no PDF on any record. The `merge-items` action of `scripts/0275-zotero-attachments-tidy.py` refuses
> those, and its `patch` rows merge them (`scripts/README.md`), as move 67 did for three groups; `patch` rows check nothing, so
> read first what only the copy to go holds, a saved web page or a note. 11 of the 67 hold a record with a note, which
> `merge-items` leaves behind unless the row names it (read in the script, so dry-run it first).
>
> **Touches:** the Touches line of batch 92 above, unchanged.
>
> **To decide at the plan gate:** whether #482 closes once those four are settled, the other nine left recorded in the verdict
> table (recommended), or stays open for them, when the plan writes what it waits on; and whether the live library writes and
> any store push run unattended, as batch 86's did by the owner's answer (decision 3 of #511).
>
> | issue | title |
> |---|---|
> | #521 | Settle the duplicate central Zotero records no search store reads (backlog move 67) |
> | #482 | Merge duplicate central Zotero records of one work |

Five other bodies are edited (Phase 1): #491's gains #520 in its members table; #482, #520, #521 and #527 each name their move.

### Placed count

57 frozen, 57 placed: 13 singles, 26 on tracks, 15 in moves, 2 (#64, #90) placed through open batches 63 and 68, which
carry part of what is left of them, and #528, this pass's own issue, which its pull request closes. One of the 57, #482,
had been left open in a ticked batch (86); it is placed this pass.

public repo: the file and the umbrella bodies will be scanned before writing.

## Phase 1: Write the pass

- [x] Merge `origin/main` into the branch first: each move that merges ticks `planning/backlog.md` there, and the script
  edits the file as it stands
- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to
  `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or
  empty
- [x] `/backlog-sweep` step 5: its re-list and go stamp, then
  `python3 planning/active/backlog_pass.py planning/backlog.md planning/backlog.md 99973` (99973 stands in for the
  umbrella until it is filed); a `GO-CLOSED` or `GO-MERGED` line is applied by hand as step 5 says, a `GO-NEW` issue is
  left for the next pass and named in the report, and an edit the script refuses is made by hand to the same text; then
  its coverage block with `SWEEP_ISSUE=528`. Read again whatever the pass states as of its date (#429, #162, wet's
  manifest, claimed moves and open pull requests) and correct a sentence that no longer holds
- [x] `/backlog-sweep` step 6: draft `umbrella_73.md` in the git dir after the go stamp, with batch 92's Touches line
  written out, `UMBRELLAS=1`, then, once the count passes, the research issue's body as `umbrella_research.md` (the scan reads
  only `umbrella_*.md`), then the scan over the file and both drafts; remove both once filed
- [x] Step 7: file the umbrella and the research issue; put the umbrella's number in place of 99973 everywhere in the file;
  no closure to comment; the tick check on a copy, the lanes check, the model check
- [x] Edit five issue bodies, each scanned first as `umbrella_<N>.md`: #482 (in move 73 with #521; what is left is the 13 groups), #491 (its members table gains #520, and its opening says moves 68 and 69 have
  merged), #520 (joined move 65; closes at #303's pick report if that comes first), #521 (in move 73, with the umbrella) and #527 (move 74, its own umbrella, wet 0.15.0
  the release it needs)
- [ ] `/code-check` after the last edit to `planning/backlog.md` and before step 8, whose commit deletes the frozen set, go
  stamp and drafts; after any fix rerun coverage, scan, tick and lanes (Plan review)
- [ ] Step 8 on this branch, never the default branch: `prwaits` and `unwait`, then commit `planning/backlog.md`
  ("Backlog pass: 2 moves, 2 batches, 0 closures"); the push is the branch's, through `/gh-pr-push`
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #528`, outside any code span

## Validation

- [ ] Tests pass (no code changes; the coverage, tick, lanes and model checks of steps 5 and 7 are the tests)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: step 5's coverage block prints `COVERAGE: all 57 frozen issues placed` (#528 exempt); step 7's tick check
prints `TICK: every open move ticks cleanly on a copy`; `lanes` prints no `UNKNOWN` and no new `CLASH` but the one between moves
73 and 74; no `99973` is left in the file; the scan prints `SCAN: clean`; the move-order parser's `free` lists moves 73 and 74.
