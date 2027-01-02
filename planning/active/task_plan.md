# Task: Backlog sweep 2027-01-02 (#580)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started.
**If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work: this plan is the sweep's report (`/backlog-sweep` steps 0 to 4). The owner's yes, or
the coordinator's plan gate where the report counts no closure, is the go; the build then writes `planning/backlog.md` and
opens one pull request that closes this issue.

Sweep: 3 moves, 3 batches, 0 closures, 54/54 placed

## Decided at the gate

Drafted with no plan gate in this pane (parked for the coordinator's plan gate, 2027-01-02). Mechanism decided in the plan,
each with its reason:

- **Three one-issue moves, each its own umbrella.** #573, #574 and #575 are three research files with no source, script or check in
  common, so one move for them would only hold the quick ones back. No umbrella issue is filed. All three can run at once.
- **None joins an open move.** Moves 11, 44 and 65 wait outside the backlog, and move 49 waits on two of them.
- **#573's move corrects places its body does not name** (review): the words on the limit in two scripts, `data-raw/large_river_use.R` and
  `data-raw/large_river_records.R`, and the instructions file's line on their table.
- **#573's move also corrects the schema names in the instructions file** (review). They are wrong now, the retune that would fix them has no
  date, and that move edits the file anyway.
- **#574's move deletes and uploads nothing.** It says what each unlisted folder is, and lists in its pull request what could go or be
  archived. Deleting or archiving is the owner's word.
- **Move 65's state cell is left as it is.** One of the two builds it names has been made, but the wait as a whole is not met. The
  news goes into the pass's provenance and into batch 46.
- **Batch 46 gains one paragraph:** `link` renamed the builds our published tables were made on, and some scripts cannot read them under
  the new names. The owner has decided `link` deletes them once nothing here reads them, and this plan takes that as not before the
  promotion, since the published tables are of those builds until then. It asks `link` for nothing.
- **The pass's edits are a script**, `planning/active/backlog_edits.py`, so they survive `main` moving before the go.

## The report

### Proposed closures

None.

### Moves and batches

| move | umbrella | batch | members | gate | model, and why |
|---|---|---|---|---|---|
| 84 | #573 | 103: `research/large_rivers.md` consolidated, with cutthroat's limit as `link` holds it | #573 | — | sonnet: a document edit, with a word count and a quote check as its proof |
| 85 | #574 | 104: `research/run_archive.md` re-verified | #574 | — | sonnet: a read of one file against the code and index it describes |
| 86 | #575 | 105: `research/zotero_database.md` re-verified | #575 | — | sonnet: one check rerun, and a read against its log |

**Why 103:** the file is 1,050 words over its limit, and it tells a reader that `link` stops cutthroat rearing at 40 m³/s, which
`link` cleared on 2026-12-31.

**Why 104:** its status line says the first archived run is still to come. The index holds five runs.

**Why 105:** every store build rests on how Zotero keeps its database. That was first measured on Zotero 10.0.7, and 10.0.11 is installed.

The Touches lines are in `backlog_edits.py`. The `## Order` table's `headless` cell reads `likely` for all three.

### Ranked top three

1. **Move 84 (#573):** a public page says something about `link` that is no longer true. It can start now.
2. **#558's first question, on the access track:** whether its gate rides the retune (move 65) or follows it. It has to be answered
   before that move's evidence build, and `link` has made two of its province-wide builds.
3. **#426, the tuning pages track's next page (coho rearing):** the figures (move 44) and then the data bundles (move 49) wait on
   that track's last page.

No issue names a failure that has happened again.

### The waits

- **Move 11:** the owner's word (parked 2026-09-04; the row has waited since 2026-11-09). Left alone.
- **Move 44:** #429 is open; waiting since 2026-12-17.
- **Move 65:** since 2026-12-21, still not met. `link` made its province-wide minimal and full builds on 2027-01-01. Still to come when
  read (2027-01-02, 03:10 UTC): the flow reload, the minimal build on wet's flow, and #162 here. Three small faults were measured in the
  two new builds, and their fixes go into a later one; batch 46's plan checks where that stands.
- **Move 49:** open, behind moves 44 and 65.
- **Single #239:** the database holding the published build still holds wet's load of 2026-10-24 and has no `discharge.wet_load`.
- **Single #329:** #320 and #322 are open. **Single #505:** the 2026 eDNA results. **Single #209:** the report owners.
- **#303, on the habitat-map track:** waits on `link`'s parent-slope build, which had not been made when this was read.

### What claimed branches already build

No move is claimed and no pull request is open (read 2027-01-02).

### Lanes the pass makes

No new clash and no `UNKNOWN`. The three new moves are `FREE` against each other and every open move, sharing only the research index
and the instructions file. No existing row's `waits on` changes, and no older Touches line is narrowed.

### Documents several moves add to

None needs a section per move. The check lists 17 documents named above the Moves table, all in provenance paragraphs.

### Orders outside the moves

- #558 and #301 (tracks) and #491 (move 65) each hold a paragraph move 84 corrects. They are issue bodies, not files, so no order is needed.
- Move 84 and any rerun of `data-raw/large_river_use.R` after a promotion: either order.

### Research issues

Eight files are flagged and all are carried: three by this pass, `research/field_gradient.md` by #329, and the coho, grayling,
steelhead and westslope cutthroat `_tuned` files by #426 to #429. Nothing new to file.

### Umbrella drafts

None: each new move is its own umbrella.

### Placed count

54 frozen, 54 placed: 14 in moves, 13 singles, 24 on tracks, 2 (#64, #90) through open batches 63 and 68, which carry part of
what is left of them, and #580, this pass's own issue. None had been left open in a ticked batch.

public repo: the file and the issue bodies will be scanned before writing.

## Phase 1: Write the pass

- [x] Merge `origin/main` into the branch first: each move that merges ticks `planning/backlog.md` there
- [x] `/backlog-sweep` step 0 again; write `findings.md`'s `## Frozen set` to the git directory's frozen list every time,
  replacing whatever is there, and refuse when that section is missing or empty
- [x] `/backlog-sweep` step 5, with this issue exempt (580): `planning/active/backlog_edits.py` makes the draft from `main`'s
  file. Apply each line the go prints as step 5 says, and read again what the pass states as of its date (#429, #162, `link`'s
  builds, their faults and the flow reload, the names of the published builds' schemas, `link`'s upper flow limits, the installed Zotero and
  cred). Make each fix in `backlog_edits.py`, not in the draft. Then the draft is the file, and the coverage check passes
- [x] Step 6: the scan over the file. No umbrella body is drafted (`UMBRELLAS=0`)
- [x] Step 7: nothing to file and no closure to comment. The tick check on a copy, the lanes check, the model check
- [x] Step 7's body block for moves 65, 84, 85 and 86. #491's batch section takes batch 46's new paragraph from the file. The bodies of
  #573, #574 and #575 are the issues' own and hold no batch section: where the block would add one, or reports text it would lose,
  leave the body and edit it as the next task says
- [x] Edit these issue bodies, each scanned first:
  - #573: the move that carries it and how to start it; the places batch 103 adds; that `default` still holds the limits of
    the other three species, which act in the two bundles that size by flow
  - #574: the move that carries it and how to start it; what each of the five folders is; that the move deletes and uploads nothing;
    "one machine" in place of the machine's name; the receipt declarations added to the first box
  - #575: the move that carries it and how to start it; the Zotero version first measured and the one installed; the second
    reader of the stored-file rule

## Phase 2: Review and land

- [ ] `/code-check branch` after the last edit to `planning/backlog.md`: before each round, merge `origin/main` and run step 8's
  re-read with `MODE=round`, applying each new line before the round reads. After any fix to the file, run step 6's scan and the
  body block again (review)
- [ ] Step 8 on this branch, never the default branch, with the re-read in `MODE=push` before each push
- [ ] `/planning-archive`, then `/gh-pr-push`, with the push re-read between them over the archived `findings.md`; the PR body
  carries `Closes #580` outside any code span, and `Bump: none`

## Validation

- [x] Coverage check: every issue of the frozen set is placed
- [x] Every open move ticks cleanly on a copy
- [ ] `/code-check` clean over the branch with `/code-check branch`
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How the change is proved: `backlog_edits.py` run over a copy of `main`'s file gives the draft this report was read from, and a
second run refuses; the coverage, tick and lanes checks pass on the result; each sentence of the added text was read against its
source at planning (`findings.md`) and again by the Plan review. No file outside `planning/` changes.
