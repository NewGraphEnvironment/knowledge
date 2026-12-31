# Task: Backlog sweep 2026-12-31 (#572)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started.
**If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work: this plan is the sweep's report (`/backlog-sweep` steps 0 to 4). The owner's yes, or
the coordinator's plan gate where the report counts no closure, is the go; the build then writes `planning/backlog.md`, files
three research issues, and opens one pull request that closes this issue.

Sweep: 2 moves, 2 batches, 0 closures, 53/53 placed

## Decided at the gate

Drafted with no plan gate in this pane (parked for the coordinator's plan gate, 2026-12-31). Mechanism decided in the plan,
each with its reason:

- **Two one-issue moves, each its own umbrella.** #571 and #568 share no file and no cost, so one move for both would only hold
  the simpler one back. No umbrella issue is filed.
- **Neither joins an open move.** Moves 11, 44 and 65 wait outside the backlog, and move 49 waits on two of them. Both new
  moves can start now.
- **#571's own question stays with its plan:** how the register records a value that rests on professional judgement. It changes a
  column that `link`'s notes quote, so it is the owner's, and it is written as batch 101's gate.
- **#568 takes two places its body did not name before this pass:** the flow figure inside the methodology bundle, and the address in three
  bibliographies, which come from the group library.
- **The provenance note is not uploaded by #568's move.** Its script uploads it with the tables, so it goes up with the next
  publication (move 65). The old address keeps working until then and after.
- **#491's body gets one dated line from this pass** saying which value was adopted, since nothing makes move 82 go before the
  retune (review). Move 82 rewrites the paragraph, which is one of #571's own tasks.
- **#568's move edits one item of the shared Zotero library,** the FDIS extract's address. A report that cites it prints the new
  address when it next rebuilds its references (review).
- **The pass's edits are a script**, `planning/active/backlog_edits.py`, so they survive `main` moving before the go.

## The report

### Proposed closures

None.

### Moves and batches

| move | umbrella | batch | members | gate | model, and why |
|---|---|---|---|---|---|
| 82 | #571 | 101: bull trout rearing's gradient as link adopted it | #571 | the word the register uses for professional judgement | sonnet: one register row and the text that follows it, with tests in place |
| 83 | #568 | 102: the published files read at their new address | #568 | — | sonnet: a mechanical change over named files, with a checksum as its proof |

**Why 101:** the register proposes 15 %, and `link`'s `default` has held 13.49 % since 0.128.0. #491's instructions for the next full
retune also name 15 %, and `link`'s runs for that retune can start at any time (its last prerequisite merged 2026-12-31, 19:15 UTC). From 13.49 % the saved tables pick MAD ≥ 0.35 m³/s
and 13.49 % on both networks (tried 2026-12-31).

**Why 102:** the new address serves the same bytes (six public files compared, 2026-12-31) and refuses private ones, and readers of
the files then use an address with a free monthly allowance. The old one keeps working, so this is not urgent.

The Touches lines are in `backlog_edits.py`. The `## Order` table's `headless` cell reads `likely` for batch 102 and `—` for 101,
which has a gate.

### Ranked top three

1. **Move 82 (#571):** the retune's written instructions name a value that was not adopted. It can start now.
2. **#426, the tuning pages track's next page (coho rearing):** the figures (move 44) and then the data bundles (move 49) wait on
   that track's last page.
3. **#558's first question, on the access track:** whether its gate rides the retune (move 65) or follows it has to be answered
   before that move's evidence build, and `link`'s runs for it can start at any time (its last prerequisite merged 2026-12-31, 19:15 UTC).

No issue names a failure that has happened again.

### The waits

- **Move 11:** the owner's word (parked 2026-09-04; the row has waited since 2026-11-09). Left alone.
- **Move 44:** #429 is open; waiting since 2026-12-17.
- **Move 65:** since 2026-12-21. `link`'s move for the province-wide builds was claimed there on 2026-12-31 (UTC); its last
  prerequisite, the update to the latest fresh, merged at 19:15 UTC that day, and the builds had not been made then. #162 is open.
- **Move 49:** open, behind moves 44 and 65.
- **Single #239:** the database holding the published build still holds wet's load of 2026-10-24 and has no `discharge.wet_load`
  (read 2026-12-31).
- **Single #329:** #320 and #322 are open. **Single #505:** the 2026 eDNA results. **Single #209:** the report owners.

### What claimed branches already build

No move is claimed and no pull request is open (read 2026-12-31).

### Lanes the pass makes

Four new clashes, none a wait: whichever merges second brings `main` in.

- Moves 44, 49 and 65 with move 82, on `research/tuning/`: each of the three runs across every page there. All three wait, so 82
  comes first in practice.
- Move 65 with move 83, on the methodology bundle, its script, three bibliographies, `README.md` and `data/fdis_README.md`. Move 65
  waits, so 83 comes first in practice.

Moves 82 and 83 are `FREE` against each other. No `UNKNOWN`. No existing row's `waits on` changes, and no older Touches line is narrowed.

### Documents several moves add to

None needs a section per move: moves 65 and 83 each edit their own lines of `README.md` and `data/fdis_README.md`.

### Orders outside the moves

- #464 (tuning pages track) and move 82: both generate the bull trout rearing page, in either order; the second generates it again.
- #361 (habitat-map track) and move 83: both edit `inst/NOTICE.md`, on different lines; either order.
- Move 82 and move 65: 82 first by preference, not as a wait, since the retune reads its start from `link`'s `default` (review).

### Left by #139

The baselines umbrella closed with three things on its "To file when reached" list and no issue for them: chinook's near-a-river
river size, the other species' baselines, and showing each value's standing in the published table. The owner closed it, so this
pass files nothing for them.

### Research issues, filed on the go and placed by the next pass

Eight files are flagged. Five are carried: `research/field_gradient.md` by #329, and the coho, grayling, steelhead and westslope
cutthroat `_tuned` files by #426 to #429. Three needed an issue (none had them in its title at planning), filed on the go as #573, #574 and #575:

**1. `research/large_rivers.md`: consolidate under the length limit**

> **If we do it:** a reader finds where young fish are caught on large rivers in one short file that matches what `link` draws now.
> **If we never do:** the file stays over the limit and goes on saying `link` stops cutthroat rearing at 40 m³/s.
>
> The research-file check reads 4,050 prose words against 3,000 (2026-12-31), since #564 added cutthroat and bull trout. Revise each
> statement in place and delete what a later finding replaced. One is out of date: `link` 0.129.0 cleared the 40 m³/s limit on
> westslope cutthroat rearing in `default` and `default_tuned`, where the answer's text and table, "Where the limits come from",
> "What we recommend" and the file's row in `research/README.md` treat it as standing. The bodies of #558, #491 and #301 say the
> same, and are corrected with it.
>
> - [ ] Under 3,000 words, with every number still traceable to its table or log
> - [ ] The cutthroat limit described as `link` holds it now, with the version
> - [ ] The file's quotes still pass the evidence gate, and `research/README.md`'s row agrees

**2. `research/run_archive.md`: re-verify against what it describes**

> **If we do it:** whoever restores a tuning run reads what the archive holds today. **If we never do:** the file goes on saying the
> first entry is still to come.
>
> The research-file check flags it for age: verified 2026-10-30, with two later additions. Its status line says the first entry is
> pending, and `data/archive_index.csv` holds 285 rows (2026-12-31).
>
> - [ ] Each statement read against `R/archive.R`, `scripts/0336-archive.R`, `R/grade_receipt.R`, `R/evidence_receipt.R` and the index
> - [ ] What is still to come (the first receipts) said as of the date it was read
> - [ ] A current verified date, and `research/README.md`'s row agrees

**3. `research/zotero_database.md`: re-verify against the Zotero and cred in use**

> **If we do it:** store builds rest on a check of how Zotero keeps its database now. **If we never do:** the file describes Zotero as
> read on 2026-10-31, and a change in how it writes would show first as a store missing papers.
>
> The research-file check flags it for age: verified 2026-10-31, with later readings to 2026-12-19. The cred installed is
> the version already measured (0.17.0), so Zotero is the likelier change.
>
> - [ ] `data-raw/zotero_copy_check.R` rerun on the Zotero and cred installed, with its log
> - [ ] Each statement read against the scripts and the cred version it names, and against that log
> - [ ] A current verified date, and `research/README.md`'s row agrees

### Umbrella drafts

None: each new move is its own umbrella.

### Placed count

53 frozen, 53 placed: 13 in moves, 13 singles, 24 on tracks, 2 (#64, #90) through open batches 63 and 68, which carry part of
what is left of them, and #572, this pass's own issue. None had been left open in a ticked batch.

public repo: the file and the issue bodies will be scanned before writing.

## Phase 1: Write the pass

- [x] Merge `origin/main` into the branch first: each move that merges ticks `planning/backlog.md` there
- [x] `/backlog-sweep` step 0 again; write `findings.md`'s `## Frozen set` to the git directory's frozen list every time,
  replacing whatever is there, and refuse when that section is missing or empty
- [x] `/backlog-sweep` step 5, with this issue exempt (572): `planning/active/backlog_edits.py` makes the draft from `main`'s
  file. Apply each line the go prints as step 5 says, and read again what the pass states as of its date (#429, #162, `link`'s
  province-wide move and the fresh update its runs wait for, `link`'s `default` for bull trout). Make each fix in `backlog_edits.py`, not in the draft. Then the draft is
  the file, and the coverage check passes
- [x] Step 6: the scan over the file. No umbrella body is drafted (`UMBRELLAS=0`). The three research issues' bodies are scanned
  the same way before they are filed
- [x] Step 7: file the three research issues, after a search for a duplicate; the pass does not place them. No closure to comment.
  The tick check on a copy, the lanes check, the model check
- [x] Step 7's body block for moves 82 and 83. Their bodies are the issues' own and hold no batch section: where the block would
  add one, or reports text it would lose, leave the body and edit it as the next task says
- [x] Edit these issue bodies, each scanned first:
  - #571: the move that carries it and how to start it; its gate; the pick from 13.49 %, with the date it was read
  - #568: the move that carries it and how to start it; the two places batch 102 adds; that the provenance note goes up with move 65
  - #491: under "Bull trout rearing's start", one dated line: `link`'s `default` has held 13.49 % (0.1349) since 0.128.0, not
    15 %; check the build for 0.1349; move 82 rewrites the paragraph with the new pick
  - #464: its order line names #547, which has merged; it names move 82 instead

## Phase 2: Review and land

- [x] `/code-check branch` after the last edit to `planning/backlog.md`: before each round, merge `origin/main` and run step 8's
  re-read with `MODE=round`, applying each new line before the round reads
- [ ] Step 8 on this branch, never the default branch, with the re-read in `MODE=push` before each push
- [ ] `/planning-archive`, then `/gh-pr-push`, with the push re-read between them over the archived `findings.md`; the PR body
  carries `Closes #572` outside any code span, and `Bump: none`

## Validation

- [x] Coverage check: every issue of the frozen set is placed
- [x] Every open move ticks cleanly on a copy
- [x] `/code-check` clean over the branch with `/code-check branch`
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How the change is proved: `backlog_edits.py` run over a copy of `main`'s file gives the draft this report was read from, and a
second run refuses; the coverage, tick and lanes checks pass on the result; each sentence of the added text was read against its
source at planning (`findings.md`) and again by the Plan review. No file outside `planning/` changes.
