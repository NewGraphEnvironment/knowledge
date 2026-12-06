# Plan review of #377 (backlog sweep 2026-12-06), run before the park

Blockers raised: 1
Owner forks: 1

A read-only Plan reviewer read `task_plan.md`, `findings.md`, the draft, #369 and #371 to #376, #358, #177, #180, #232
and #301, ran `backlog_moves.sh`, `members_check.sh --list`, `umbrella.sh next` and its `wait_of` on four cell forms,
`research_check.sh` and the leak scan, and changed no file (2026-12-06). Each finding below was probed in the parent
session before it was folded in or declined.

## Blocker

- **B1. Batches 52 and 53 left out `data/zotero_attachment_verdicts.csv`, hiding a clash with move 33 (in flight) and
  move 28.** Probed: the table holds `replace` rows for Stuart & Chislett 1979 and a Tredger 1984 OCR, and 4
  `merge-items` rows; batch 47 (move 33) and batch 40 (move 28) list it. **Folded:** the path joins both batches; move
  35 waits on moves 33 and 34; move 28's `waits on` gains 35 (and 36, G2), named in the report's lanes section.

## Gap

- **G1. Batch 52 missed `data-raw/store_key_map.R`**: the FWCP 2017 synthesis merge keeps the cited key, so the map
  script's hand-joined entry for `pine`'s copy names a trashed item and the map rerun stops until it is repointed.
  **Folded:** the path, the FWCP case in batch 52's prose, `data/grayling_members.csv` (its note names the other item),
  and the 52-before-53 dependency in batch 53.
- **G2. Batch 54 missed `scripts/0152-rag-add-harvest.R` and `scripts/0153-reports-to-zotero.py`**, which read harvest
  names (probed: `0152`'s header, `0153`'s `--from-store`). **Folded:** both paths, the gate widened to them, the
  instructions file's and `scripts/README.md`'s `fraser` lines named in words; the new clash with move 28 settled by
  move 28 waiting on move 36.
- **G3. Batch 55 missed the blocks two scripts guard** (probed: `data-raw/parameter_sets_score.R`'s `rule_block()` reads
  `### The verdict rule` to the next `##`/`###` heading). **Folded:** the three blocks stay word for word at `###`, and
  the check reads each with the scripts' extractors before and after.
- **G4. Batch 53: `0150 ACTION=build` takes collections**, so building `pine` "from its five keys" needs a new
  collection or a keys input. **Folded** as a gate question; `scripts/README.md`'s build lines named in words. New logs
  under `scripts/logs/rag/` are not named (new files, no clash).
- **G5. The stand-in `#9001` also sits in `## Order` rows 52 and 53.** **Folded:** Phase 2 replaces every one and
  checks `grep -c` prints 0.

## Ordering

- **O1. Phase 2 said "wait for nothing"** without saying this review was folded. **Folded:** reworded.
- **O2. Grouping holds; alternative: #374 as a third batch of move 35.** **Declined** (mechanism, decided in the plan):
  #374 is blocked by batch 52 and carries a five-script design gate that would hold move 35's library work; the cost is
  two line edits made twice.

## Assumption

- **A1. The heading rewrite for #177 and #180 rested on a false claim**: `members_check.sh` already reads
  `### Batch <n>.` (probed: `--list` on #177 reads all seven members). **Folded:** the rewrite is dropped.
- **A2. `#365 merged; owner: <note>` parses but adds an owner hold that never clears by itself** (probed in
  `umbrella.sh`'s `wait_of` comment). **Folded:** the cell becomes `#365 merged`, the note moves into the piece cell,
  which already says each upload goes up on Al's word; not put to the owner, since that word is already recorded there.
- **A3. Move 34's inputs are on its local build, not on origin or `main`.** **Folded:** Phase 1 rewords the clause if
  move 34 merges before the go.
- **A4. Batch 55 leaving `research/README.md` out of Touches extends the file's rule.** **Folded:** said in its prose,
  with the trade against batch 51's precedent.

## Scope (owner's decision)

- **S1. A sweep build doing #371 departs from the procedure**, which places an issue whose asks are open. **Owner fork,**
  written under `## Open decisions` with the recommendation (the build does it) and what changes if not.
- **S2. Dropping the `umbrella` label is consistent** with #371's own text and with every move umbrella since move 20.
  Confirmed; kept.

## Acceptance

- **AC1. `umbrella.sh next` on #301 will end on RUNNING** (#365 is in flight). **Folded:** acceptance is exit 0, no
  `umbrella:` error, a final RUNNING, NEXT, TOFILE or NONE line.
- **AC2. The research issue body is filed into a public repo but not scanned.** **Folded:** Phase 1 scans it.
- **AC3. The leak scan flags `progress.md`'s branch name** as a project slug: this repo's own branch, a false positive.
  **Folded:** noted in Phase 3.

## Checked and correct (by the reviewer)

The draft file matches findings' diff; `lanes`, `free`, `unplaced` and `list` accept it; the placed count (50, 13, 22,
#371, #377 = 87); the nine research flags and eight carries; the models and headless cells; one-issue moves handled by
`/planning-init`'s no-member path; cred's open work; the facts quoted from #372 to #376; the public text of the plan files.

## Files the plan names

planning/backlog.md
research/parameter_sets.md
data-raw/parameter_sets_score.R
data-raw/parameter_sets_spawn_score.R
data/zotero_key_map.csv
data/corpus_tags.csv
data/zotero_attachment_verdicts.csv
data/grayling_members.csv
scripts/0150-store.R
scripts/0152-rag-add-harvest.R
scripts/0153-reports-to-zotero.py
scripts/0154-corpus-tag.R
scripts/0156-rag-dedup.R
scripts/0161-priority-farm-reconcile.R
scripts/README.md
research/README.md
CLAUDE.md
