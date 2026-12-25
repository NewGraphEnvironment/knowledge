# Task: Backlog move 67: the central Zotero library's wrong document, unfiled items and duplicate records (#511)

**If we do it:** the Missinka River inventory's record holds that report, the fish passage methods items sit in the
collections their subject belongs to, and the duplicate records the owner agrees to are merged. **If we never do:** a search of the `peace`
store returns a lake inventory under the river report's name, and a citation key can name the copy without the PDF.

Move 67 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 67, and places it nowhere in the backlog file.

## Decided at the gate

No plan gate ran in this pane. What follows was decided while planning, on 2026-12-23, as mechanism; the owner's
answers are under "Decided by the owner".

- **#477: the lake inventory gets its own record, read from its title page**, with no EcoCat report id in `extra` or
  `url`: `0153` reads a report id off a parent record, and an id on two parents stops a re-file of that report.
- **#477: the two triage rows are edited by hand before the `0276` run**, because `0276` refuses an `upload` row on a
  `keep` verdict. `RZ4AH385`: `decided_by` `hand`, `verdict` `present`, `library9_key` `AQQGPKSX`, `reason`
  `the report itself, carried to its central record (#477)` (never opening `same document:`; `0276` does not rewrite it).
  `8D6IEC4I` (the same bytes, 70 pages): `decided_by` `script`, `verdict` and `reason` both blank, or the triage refuses
  the row; it matches by bytes after the sync.
- **#483 is two items, not a set.** Of the 29 items in the personal fish passage collection's subcollections (methods,
  monitoring, regulation), the central copies of all but two already sit under `Fisheries/Fish Passage` (2026-12-23). `9X2YUIGR` is in no
  collection and joins `Fish Passage/methods` (`TP39CLFG`). `UVBBU9X7`, a guideline on in-stream and off-channel
  restoration monitoring, stays in `methods/restoration_monitoring`, the collection of its subject. No store reads
  `Fish Passage/methods`, so filing there updates none. `XEN469RH`, already in that collection, holds the same bytes as
  `9X2YUIGR`; both keys are cited, so the pair falls under decision 2 and the collection shows both until it is settled.
- **#483: the Okanagan chinook document moves with a `0275` `patch` row** setting `collections` to `species/chinook`
  alone, and its `0276` `copy` row's `collection_key` changes to match, or the next `0276` run would add it back to
  `Fisheries`.
- **#484: read the profile Zotero marks as default in `profiles.ini`; with none marked, use the value the profiles agree
  on and refuse when they differ.** A default profile that sets no base folder gives none, whatever another sets; with no
  `profiles.ini` the second rule applies. Its cases join `data-raw/zotero_upload_check.py`, which already loads `0270` offline.
- **#495: the title is corrected by a `0275` `patch` row**, so the verdicts table records it, to exactly
  `Fish passage assessments: Prince George Forest District: Willow, Tabor and Bowron watersheds – 787 locations`. Only
  `vignettes/planning-method.bib` is committed from the bibliography run.
- **#482: a group is merged only when its records are one work, read file against file.** A shared title, DOI or file is
  a lead: some groups are volumes, neighbouring creeks or two stages of a report.
- **#482: the kept record is the one whose key a committed document or an evidence row cites**, then the one holding the
  file. A pair where neither holds a PDF is merged by `patch` rows, since `merge-items` refuses it.
- **#482: records carrying different EcoCat report ids are not merged**: an id on the wrong record, or two on one, breaks
  `0153`'s filed test and `data-raw/store_key_map.R`. Four of the 39 store groups are like this.
- **#482: one PDF per record, as #126 settled.** Where two copies hold different versions of one document, the better one
  is kept and the other stays on the trashed record.
- **#482: every group read gets its verdict in a tracked table**, `data/zotero_duplicate_groups.csv` (item keys, verdict,
  kept key, reason; no titles), since the verdicts table records only what is merged.

## Decided by the owner

Answered in #511's body, "Answered at the plan gate, 2026-12-24".

1. **How many duplicate records this move merges:** (a) the 39 groups where a search store reads a copy. The other 67
   become their own issue. Up to 11 stores are updated.
2. **When our reports cite both copies of a work:** (a) leave those groups as they are and list them for the owner.
3. **At the keyboard for the live library changes and the store uploads:** (b) no, go ahead unattended. Everything is
   dry-run first; trashed records can be restored until the trash is emptied, and a store's previous copy for 30 days.

## Phase 1: Batch 85, the code fix and the decided rows (no live write)

- [x] Before building: the backlog's members re-check for batch 85, as /planning-init step 4 gives it
- [x] #484: `base_attachment_path()` in `scripts/0270-habitat-collection-build.py` reads the default profile from
      `profiles.ini`, refuses profiles that disagree when none is marked, and takes the Zotero support folder as an
      argument so it can be tested. Cases first, failing on the old code: one profile; two with the default listed
      second; two disagreeing with none marked; two agreeing; none; the default setting no folder while another does;
      no `profiles.ini`
- [x] #484: the triage run with `--check` reads the same before and after the change, run before any triage row is edited
- [x] #477: a `split` row for `AQQGPKSX` / `9U26CVS5` (title, author Kristine Mason, July 1999, Triton Environmental
      Consultants Ltd., all from its title page); an `upload` row for `RZ4AH385`; the two triage rows, cell for cell as decided above
- [x] #483: a `file` row for `JFFAJWDW` into `TP39CLFG`; a `patch` row for `RNTR3EHK`; `VYBXX8YD`'s `copy` row to
      `RXNFPBPH`
- [x] #495: a `patch` row for `TEEK5HKA`, with the exact title decided above
- [x] `0275 --dry-run --only` and `0276 --dry-run --only` on these rows; each prints the change intended and no other. The
      `RZ4AH385` upload refuses until the split is live, so its dry run belongs to Phase 3

## Phase 2: Batch 86, the reviewed duplicates (no live write)

- [x] Before building: the backlog's members re-check for batch 86, as /planning-init step 4 gives it
- [x] A script in `data-raw/` lists the groups from a guarded copy of the database: records sharing a DOI, a normalised
      title and year, or a PDF's bytes, with each record's files, notes, collections, stores, EcoCat report ids and triage
      rows. Standalone attachments are left out, as in the plan's count (the triage's `items()` returns them). It reads
      `data/zotero_duplicate_groups.csv` and names any group in scope with no verdict there. Ids and counts only in
      anything tracked
- [x] Search every repository of the organisation for the citation keys of the groups in scope (whole key, knitr's
      `packages.bib` excluded), shallow-cloning those with no local checkout. Which report cites which key is kept
      outside this repository
- [x] Read each group in scope and record one verdict in `data/zotero_duplicate_groups.csv`: merge, different works (other
      report ids included), or left for the owner (decision 2)
- [x] Report ids: where the kept record lacks the id its duplicate carries, a `patch` row before the `merge-items` row
      writes the kept record's whole `extra` with `EcoCat reportId: N` added. `merge-items` carries no `extra` or `url`,
      and without the id `0153` files the report again and the key map loses it (10 of the 39 groups mix the two)
- [x] Files: move one onto the kept record only when that holds no PDF, or when it is another document of the same report.
      Of two versions of one document, the better PDF stays. A trashed record's child notes and highlights are not
      carried by `merge-items`: a record holding any is left and listed (5 records in the 39 groups hold a note)
- [x] Write the `merge-items` rows (`patch` rows where no copy holds a PDF) and dry-run them
- [x] Triage rows: a hand `present` naming a record to be trashed is pointed at the kept one, or the triage refuses it. A
      `script` row is rewritten every run, so one that matched by the bytes of a PDF being trashed becomes a hand
      `present` naming the kept record, its reason opening `same document:`
- [x] The stores to update: for every row, the collections of each record before and after, met with the build lists in
      `scripts/README.md`. The scripts do not print this: `merge-items` prints the trashed item's key and not its PDFs',
      and a kept record can join a store through its duplicate's collections
- [x] File the groups left out as their own issue naming move 67, and place it nowhere in the backlog file

## Phase 3: The live library writes (decision 3: unattended)

- [x] Re-run both batches' member re-checks, and check that no other branch has changed the verdicts, merges or triage
      tables since the dry runs
- [x] `0275` live on the batch 85 rows, then `0276 --dry-run` and live on `RZ4AH385` and `JFFAJWDW`; `AQQGPKSX` holds one
      PDF, the 70-page report
- [x] `0275` live on the batch 86 rows, one group first and checked, then the rest
- [x] Re-run both scripts on the same rows: every `0275` row reads done, and every `0276` row shows only `member`, `held`,
      `note present` or `copy exists`. Keep the live logs under `scripts/logs/zotero/`
- [x] After Zotero syncs, records and files: `hooft2015Fishpassage` and every kept record still have the citation key they had

## Phase 4: The triage, the bibliography and the stores

- [x] Rerun `data-raw/zotero_library_triage.py`: `RZ4AH385` and `8D6IEC4I` read `present` with `central_file` `same`, no
      row is undecided, and `--check` passes
- [x] Rerun `data-raw/vignette_bib.R` and commit `vignettes/planning-method.bib` alone; render the article and read the
      Hooft reference in the page
- [x] Run `0280` before any push: every evidence row's key still names one live item whose PDF holds its quote (five of the
      106 groups have a copy an evidence row cites)
- [x] Check Phase 2's list of stores against the keys the live runs printed. `peace` and `habitat_modelling` are on it
      whatever batch 86 does
- [x] For each: pull the bucket's copy into this checkout's own `data/rag/`, `0150 ACTION=update` with its whole build
      list, and read every document it dropped against the merges before the push
- [x] Before the push, query `peace` for the Missinka River inventory and for the lake inventory, and `habitat_modelling`
      for the Okanagan chinook assessment: each comes back under its own key
- [x] `0150 ACTION=push CONFIRM=TRUE` once per store, reading each result (decision 3: unattended)
- [x] If `fraser` changed: `data-raw/store_key_map.R`, then `0154`, and commit both tables
- [x] The members lists: in `data/peace_members.csv` a row for the lake inventory, and the Missinka report's own `source`,
      which names the lake's file today; and the kept key wherever a list held a trashed one

## Phase 5: The record

- [x] `research/zotero_libraries.md`: the Missinka record, the two filed items and what the duplicates came to; its
      statements that #477 is still to come are revised
- [x] `CLAUDE.md` and `scripts/README.md` where they describe `base_attachment_path()` or the merged records, and the new groups table; `NEWS.md`
- [x] The public sweep on the tree and the branch's commit messages
- [x] Tick the plan boxes in the bodies of #477, #482, #483, #484 and #495; #482 stays open, with what is left, unless
      every group was settled

## Validation

- [x] Tests pass
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

How each change is proved: #484 by cases that fail on the old function; #477 by the page count of the PDF on `AQQGPKSX`
and a `peace` query; #483 by the two records' collections read back from the server and a `habitat_modelling` query; #495
by the rendered reference; #482 by a second run of the listing script, in which every group in scope has a verdict and every `merge` group is gone;
the stores by `0150 ACTION=check` on each one pushed.
