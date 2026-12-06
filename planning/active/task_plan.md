# Task: Backlog sweep 2026-12-06 (#377)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work. Its plan session ran the sweep's steps 0 to 4 and parks the report below as its
plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the
umbrella issue and the research issue, comments the agreed closure's reason, and opens one pull request that closes
this issue and the agreed closure when it merges. A no closes this issue, with the owner's words as its comment, and
the next sweep reads them.

Sweep: 3 moves, 4 batches, 1 closures, 87/87 placed

## Decided at the gate

No plan gate in this pane: the coordinator dispatched this park, and the owner's yes to the report is the go. Decided
here as mechanism (one line of why each):

- **#369 and #374 are each their own move's umbrella** (one-issue moves whose own body lists no member): an umbrella
  filed to carry one issue only restates it, and `/planning-init` reads such a move as having no member to re-check.
  Move 35 carries four issues in two batches, so it gets a filed umbrella.
- **If the build does #371** (the open decision below), **its fix for #177, #180 and #232 is to drop their `umbrella`
  label**, not to add a `## Members` table: they are backlog moves, which `planning/backlog.md` orders, and the move
  umbrellas filed from move 20 on carry no such label; no coordinator lease queues them (read 2026-12-06), and
  `members_check.sh` already reads their `### Batch <n>.` headings (`--list` on #177 reads all seven members), so their
  bodies are not otherwise edited. #301's waits-on cell for #219 becomes `#365 merged`, and its note, "for
  `knowledge/fdis/v3`", moves into the row's piece cell: an `owner:` part never clears by itself (`umbrella.sh`'s
  `wait_of`), and the piece cell already says each upload goes up on Al's word. #371's own suggested form,
  `#365 merged, <note>`, does not parse.
- **Move 11 waits on move 36**, not the reverse: move 11 is parked on the owner's word since 2026-09-04, so a move
  waiting on it would never run, and #374's rebuild changes what move 11's `0154` and `0161` read. **Move 28 waits on
  moves 35 and 36** for the same reason of order: both write files move 28 writes (the attachment verdicts table, `0153`).
- **#374 stays its own move**, not a third batch of move 35 (the Plan review's alternative): it is blocked by batch 52,
  and its gate is a design question across five scripts, which would hold move 35's library work for it. The cost, the
  harvest-store lines in the instructions file and `scripts/README.md` edited twice, is two line edits.
- **The Plan review was run before this park and folded in** (`review-plan.md`): Touches gaps in batches 52 to 55, move
  35's wait on move 33, move 28's waits, the parameter-set blocks two scripts guard, and the acceptance checks of #371.

## Open decisions

1. **Does this sweep's build do #371, or is #371 placed as a single?** Recommended: the build does it. It is four
   issue-body edits about the backlog's own umbrellas, no repo file, and the PR still changes only `planning/`. The
   sweep procedure would place it instead, since all of its asks are open at report time: then #371 becomes a single
   (model `sonnet`, "body edits only"), the `## Closed and transferred` line moves to `## Singles`, and Phase 2's #371
   items and `Closes #371` drop out.

## The report

### Proposed closures

- **#371** (umbrella bodies `umbrella.sh` cannot read): closed by this pass's PR, done in its build (the open decision
  above). Its asks, each with its verdict against `origin/main` 78bbd2ab (`umbrella.sh next`, run 2026-12-06):
  - #301's waits-on cell of #219 reads `#365 merged (for knowledge/fdis/v3)`, which the script refuses: open; the build
    writes `#365 merged`, moves the note into the piece cell, and reruns `umbrella.sh next NewGraphEnvironment/knowledge#301`.
  - #232, #180, #177 carry `umbrella` with no `## Members` table (each confirmed: "has no ## Members table"): open; the
    build drops the label from all three (decided above).
  - "Body edits only; no code": holds.
  The owner filed none of #369 to #376 by hand; #371 to #376 came out of move 34's park and build, so #371 closes on the
  owner's yes to this report.

No other closure: each of the other six unplaced issues has its asks open (the five split from move 34 depend on its
unmerged branch; #369's file is still 5,125 words).

### Moves and batches

**Move 35** (new umbrella, filed at the go): batches 52 and 53, 4 issues. Waits on moves 33 and 34: move 34 (#358)
writes `data-raw/store_key_map.R` and the key map's `twin_same` column both batches read (on move 34's local build, not
yet on origin or `main`), and move 33 (#357, in flight) writes the attachment verdicts table, which this move's OCR and
any recorded merge write too. Model: `opus` (the default: library writes and store builds with real choices, which key
to keep and how our own reports enter the library). Lane W, with moves 34 and 36.

- **Batch 52, `fraser`'s twice-filed reports merged, copies dropped**: #372, #373. Why here: one sitting with Zotero
  synced, the merges through the Web API, then the `fraser` dedup run and push, then one rerun of the key map; #374 is
  blocked by both. The FWCP 2017 grayling synthesis pair is one of #372's merges: its cited key
  (`stamford_etal2017FWCPArctic`) is kept, so the key map script's hand-joined entry for `pine`'s copy is repointed to
  it, and `data/grayling_members.csv`'s note on the other item changes. Touches: `data/zotero_key_map.csv`,
  `data/corpus_tags.csv`, `data-raw/store_key_map.R`, `data/zotero_attachment_verdicts.csv`, `data/grayling_members.csv`.
  Gate: a report id whose two parents are both cited by a committed document (which key stays); whether the merges are
  recorded as `0275` `merge-items` rows. Headless: —.
- **Batch 53, `pine` and `peace` rebuilt through cred**: #375, #376. Why here: after batch 52, whose FWCP merge changes
  one of `pine`'s five keys; the same build-check-push chain, and the key map rerun once after the stores move. An OCR
  goes through a `replace` row in the attachment verdicts table and `0275`, as Stuart & Chislett 1979's did. Touches:
  `data-raw/store_key_map.R`, `data/zotero_key_map.csv`, `scripts/0150-store.R`, `data/zotero_attachment_verdicts.csv`,
  and line edits named in words (the instructions file's lines on stores outside Zotero storage, `scripts/README.md`'s
  store build lines). Gate: how New Graph's own five reports enter the group library from their report repos (the
  reference convention keys one of our reports by its repository name); whether Tredger & Wightman 1977 is OCRed before
  the build; whether `pine` is built from a new collection (`0150 ACTION=build` takes collections) or from a keys input
  to `0150`. Headless: —.

**Move 36** (#374, its own umbrella): batch 54, `fraser` rebuilt through cred, 1 issue. Waits on move 35 (#374 is
blocked by #372 and #373). Touches: `scripts/0154-corpus-tag.R`, `scripts/0156-rag-dedup.R`,
`scripts/0161-priority-farm-reconcile.R`, `scripts/0152-rag-add-harvest.R` (dedups an ingest by its harvest name),
`scripts/0153-reports-to-zotero.py` (its `--from-store` reads harvest names), `scripts/0150-store.R`,
`data-raw/store_key_map.R`, `data/zotero_key_map.csv`, `data/corpus_tags.csv`, and the instructions file's and
`scripts/README.md`'s lines on `fraser` as a harvest store, in words. Gate: how a cred-built `fraser` carries each
document's watershed group, which `0152` to `0156` and `0161` read from harvest names now. Model: `opus` (multi-file
code with a real design choice across five scripts). Lane W.

**Move 37** (#369, its own umbrella): batch 55, `research/parameter_sets.md` folded, 1 issue. Waits on nothing: no open
move edits the file, and its `research/README.md` row is a line edit named in words, extending the file's rule for
track items and singles to a move's batch as batch 48 did (batch 51's fold listed the file instead and so waited on move
30; here the trade keeps move 37 free of moves 13, 25, 26, 30 and 32). Three blocks stay word for word, at `###`, each
ending where it ends now: `### The verdict rule` (`data-raw/parameter_sets_score.R` refuses to run without it) and
`### The spawning readings` and `### The spawning verdict rule` (`data-raw/parameter_sets_spawn_score.R` likewise); the
check is each block read by the scripts' own extractors before and after the fold. Gate: —. Headless: likely. Model:
`sonnet` (a well-specified doc fold, as moves 20, 29 and 30 were). Lane X.

Other repos' open work on these subjects: cred has no open issue or pull request on store builds (one open issue in
all, on a vignette; read 2026-12-06).

### Ranked top three

1. **Move 34 (#358), already in flight**: it unblocks moves 35 and 36, and moves 11, 25 and 28 wait on it.
2. **Move 37 (#369)**: the only new move free now, a `sonnet` fold with nothing for the owner to decide, which runs
   beside every open move.
3. **Move 35** once move 34 merges: its merges stop `0153` skipping eight `fraser` reports as ambiguous on every run.

No recurrence among the unplaced issues: #371's refusal recurs at every `/compact-prep` by its nature, and this PR ends
it.

### Lanes the pass makes

`backlog_moves.sh lanes` over the draft (2026-12-06, after the Plan review was folded in) prints seven new pairs, each
settled by `waits on`:

- move 34 and move 35 clash on `data/zotero_key_map.csv`, `scripts/0150-store.R`, `data/corpus_tags.csv` and
  `data-raw/store_key_map.R`: move 35 waits on move 34.
- move 33 and move 35 clash on `data/zotero_attachment_verdicts.csv`: move 35 waits on move 33 (in flight).
- move 34 and move 36 clash on those and `scripts/0153-reports-to-zotero.py`, `scripts/0154-corpus-tag.R`,
  `scripts/0156-rag-dedup.R`: move 36 waits on move 35, so on move 34 too.
- move 35 and move 36 clash on the key map, the tags, the map script and `0150`: move 36 waits on move 35.
- move 11 and move 36 clash on `scripts/0161-priority-farm-reconcile.R` and `scripts/0154-corpus-tag.R`: **move 11's
  existing row changes**, its `waits on` from `10, 34` to `10, 34, 36` (decided above).
- move 28 and move 35 clash on `data/zotero_attachment_verdicts.csv`, and move 28 and move 36 on
  `scripts/0153-reports-to-zotero.py`: **move 28's existing row changes**, its `waits on` gaining `35, 36`.

Move 37 clashes with nothing. No older batch's Touches line is narrowed.

### Research issue (filed by the build)

The research-file check flags nine files. Eight are carried as before: `bull_trout_life_history.md` (#264) and
`grayling_life_history.md` (#292) in move 30; `grayling_habitat.md` (#359) in move 32; `field_gradient.md` (#329, a
single); `parameter_sets.md` (#369, move 37); `bull_trout_tuned.md`, `chinook_rearing_tuned.md` and
`grayling_rearing_tuned.md` by #211 and its generated pages (move 13). One is new, `research/stream_temperature.md`,
flagged for age (verified 2026-10-06); a search of the repo's issues for it finds none.

Title: `research/stream_temperature.md: re-verify against what it describes`

Body:

> **If we do it:** `research/stream_temperature.md` says what the stream-temperature network models do as of a current
> date, so a reader can rely on it. **If we never do:** the file keeps a `**Verified:**` date of 2026-10-06 and the
> research-file check flags it at every pass.
>
> `research/stream_temperature.md` (1,079 prose words, under the length limit) was last verified on 2026-10-06, and the
> research-file check flags it for age (`research_check.sh`, 2026-12-06). Re-read it against what it describes: the
> model memos and code its header names, the issues in other repos it cites, and the group library's temperature
> collection and the `temperature` store. Revise what has moved, say which version each figure is on, and give it a
> current `**Verified:**` date; its `research/README.md` row says what it covers today. Its header names the company
> as "NGE": write "New Graph", the public form. The next `/backlog-sweep` places it.

### Umbrella for move 35 (filed by the build)

Title: `Backlog move 35: fraser's twice-filed reports merged, pine and peace rebuilt through cred`

Body:

> **If we do it:** each EcoCat report has one item in the group library, `fraser` stops returning 11 reports twice, and
> `pine` and `peace` are built by cred, so each of their documents carries its Zotero item record. **If we never do:**
> `0153` skips eight `fraser` reports as ambiguous on every run, 11 reports get two chances at every `fraser` search,
> and `pine` and `peace` keep textless documents and documents that join no item.
>
> Backlog move 35 in `planning/backlog.md`. It waits on move 34 (#358), which writes `data-raw/store_key_map.R` and the
> key map's `twin_same` column that both batches read, and on move 33 (#357), which writes the attachment verdicts table
> this move's OCR and recorded merges write too; moves 28 and 36 (#374, the `fraser` rebuild) wait on this move. Move 36 (#374, the `fraser` rebuild) waits on this move. Run
> `/planning-init <this issue>` once move 34 has merged: one phase per batch, one PR. When the plan finds that a batch,
> or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own
> issue naming move 35, and places it nowhere in the backlog file.
>
> ## Batch 52: fraser's twice-filed reports merged, copies dropped
>
> **Why here:** both split from move 34 at its gate (2026-12-06) and found by its batch 49; one sitting with Zotero
> synced: the merges through the Web API by the instructions file's merge recipe, the kept item being the one a
> committed document cites, then `0156`'s drop of the 11 copies the key map marks `twin_same`, the store checked,
> tagged and pushed (reading the push's result before any verified connect), then one rerun of the key map. #374 is
> blocked by both. The FWCP 2017 grayling synthesis pair is one of the merges: its cited key is kept, so the key map
> script's hand-joined entry for `pine`'s copy is repointed to it, and #375's key list follows.
>
> **Touches:** `data/zotero_key_map.csv`, `data/corpus_tags.csv`, `data-raw/store_key_map.R`,
> `data/zotero_attachment_verdicts.csv`, `data/grayling_members.csv`
>
> **Gate:** a report id whose two parents are both cited by a committed document: which key stays; whether the merges
> are recorded as `0275` `merge-items` rows.
>
> | issue | title |
> |---|---|
> | #372 | Merge the EcoCat reports filed twice in the group library (29 report ids, 20 of them fraser's) |
> | #373 | Drop fraser's 11 key-named copies whose text is their harvest twin's, and push the store |
>
> ## Batch 53: pine and peace rebuilt through cred
>
> **Why here:** both split from move 34 at its gate (one rebuild issue per store); after batch 52, whose FWCP merge
> changes one of `pine`'s keys; the same build-check-push chain, and the key map rerun once after the stores move. An
> OCR goes through a `replace` row in the attachment verdicts table and `0275`. Once both stores are cred-built, the
> instructions file's lines on stores outside Zotero storage and on `peace` being key-named change, and
> `scripts/README.md`'s store build lines gain them: line edits.
>
> **Touches:** `data-raw/store_key_map.R`, `data/zotero_key_map.csv`, `scripts/0150-store.R`,
> `data/zotero_attachment_verdicts.csv`
>
> **Gate:** how New Graph's own five reports enter the group library from their report repos (the reference convention
> keys one of our reports by its repository name, so the plan settles which key a group item carries); whether Tredger
> & Wightman 1977 is OCRed before the build; whether `pine` is built from a new collection or from a keys input to
> `0150`.
>
> | issue | title |
> |---|---|
> | #375 | Rebuild pine through cred from its five group items |
> | #376 | Rebuild peace through cred, with New Graph's own reports filed as items |

### Placed count

Frozen set: 87 open issues (re-listed 2026-12-06, the same set as the first read). Placed: 50 in moves (members and
umbrellas, the six new ones included), 13 singles, 22 on tracks, 1 closed by this PR (#371), and this sweep's own issue
(#377), named on the `**Verified:**` line. None was left open in a ticked batch. `backlog_moves.sh unplaced` over the
draft against the frozen set prints only #377.

public repo: the file and the umbrella bodies will be scanned before writing.

## Phases (the build, after the owner's yes)

### Phase 1: The pass written

- [ ] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to
  `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or
  empty
- [ ] `/backlog-sweep` step 5: re-list against the frozen set and apply each `GO-CLOSED`, `GO-NEW` and `GO-MERGED` as a
  fact; write `planning/backlog.md` as the draft below (`SWEEP_ISSUE=377` in the coverage check), with the owner's
  changes at the go
- [ ] `/backlog-sweep` step 6: draft the one umbrella body (move 35) to `$GD/umbrella_35.md` after the go stamp,
  `UMBRELLAS=1`, then the public scan over `planning/backlog.md` and the draft; draft the research issue body to a file
  outside `$GD`'s `umbrella_*.md` pattern and run the same `public_leak_scan` over it before filing

The draft, against `main` 78bbd2ab, is the diff in `findings.md`: a `**Verified:** 2026-12-06` block before "How to use
this file"; Moves rows 35 (umbrella the stand-in `#9001` until step 7), 36 (#374) and 37 (#369); move 11's `waits on`
`10, 34, 36` and move 28's gaining `35, 36`; `## Order` rows 52 to
55; batch sections 52 to 55 before `## Singles`, with the Touches lines in the report above; #371 under `## Closed and
transferred`. The session that wrote this plan built it as `backlog_draft.md` under its git dir and checked it with
`lanes`, `free` and `unplaced`. Where move 34 has merged by the go (step 5 prints `GO-CLOSED` for its members), reword
the `**Verified:**` clause that says its inputs are not yet on `main`, and the batch 52 line that move 35 waits on it
still holds as a ticked wait.

### Phase 2: Issues filed and edited

- [ ] Step 7: the Plan review ran before this park and is folded into the draft (`review-plan.md`), so nothing waits;
  file move 35's umbrella and the research issue through `--body-file`, each as the report shows it; replace every
  `#9001` in `planning/backlog.md` (the Moves row, `## Order` rows 52 and 53, batch sections 52 and 53) with the
  umbrella's number, and `grep -c '#9001' planning/backlog.md` prints 0
- [ ] Step 7's tick check on a copy, `lanes` re-run (the seven pairs above, no other), and the model check
- [ ] #371, if the owner's answer keeps it in this build: read #301's body, change only #219's waits-on cell to
  `#365 merged` with "(for `knowledge/fdis/v3`)" moved into its piece cell, and re-read it (#365 is in flight); drop
  `umbrella` from #177, #180 and #232, editing no body; then `umbrella.sh next NewGraphEnvironment/knowledge#301`
  exits 0 with no `umbrella:` error and ends on a RUNNING, NEXT, TOFILE or NONE line, and `umbrella.sh list` no longer
  names the three
- [ ] Comment #371's closure reason on #371 without closing it: "done by the 2026-12-06 sweep's build, closed by its
  PR: ..."

### Phase 3: Committed and opened

- [ ] Step 8 on this branch, never `main`: `prwaits` and `unwait` for any merged PR, then commit `planning/backlog.md`
  ("Backlog pass: 3 moves, 4 batches, 1 closure")
- [ ] `/code-check` after the last edit to `planning/backlog.md`
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #377` and `Closes #371` (the latter only if
  the build did #371), outside any code span. The archive commits `progress.md`, whose branch name the public scan
  flags as a project slug: this repo's own branch, a false positive

## Validation

- [ ] Coverage: `backlog_moves.sh unplaced` over the written file against the frozen set prints nothing but #377
- [ ] `backlog_moves.sh list`, `tick` (on a copy) and `lanes` accept the written file
- [ ] The public scan reads the file and the umbrella draft clean
- [ ] `/code-check` clean (once over the branch)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion
