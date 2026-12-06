# Task: Backlog move 33: kokanee and sockeye items, duplicates merged and scans OCRed (#357)

**If we do it:** each kokanee and sockeye work the group library holds more than once, and the Site Card Field Guide, is one item with one citation key, and seven scanned kokanee and sockeye reports join the `sockeye_kokanee` and `habitat_modelling` stores as text. **If we never do:** two keys stay in circulation for one work, a store built from both collections indexes the same PDF twice, and every build skips the seven scans as no text.

Backlog move 33 in `planning/backlog.md`, batch 47: kokanee and sockeye items, duplicates merged, scans OCRed. One batch, one PR; members #353 (merge the duplicate kokanee and sockeye items), #352 (OCR the seven scans) and #318 (merge the duplicate Site Card Field Guide items). It waits on move 23 (#307), which is merged. When the build finds that a member is more than one PR's work, this branch carries the first piece and files each other piece as its own issue naming move 33, placed nowhere in the backlog file.

**Touches:** `data/zotero_attachment_verdicts.csv` (#352's `replace` rows and each merge's row, through `0275`), and `data/sockeye_kokanee_members.csv`, `data/habitat_modelling_members.csv` and `data/flow_members.csv` where a merge changes a kept key. The merges are Web API writes, each after a grep of the repositories for both keys.

## Decided at the gate

No plan gate was held in the pane: this baseline was drafted by a session `/backlog-dispatch` started for a running coordinator (2026-12-05) and is parked for the coordinator's plan gate. Decisions below are mechanism, decided from the issue bodies and the code as it stands, and a Plan review (`review-plan.md`) probed them; the three "Gate" questions of the issue are settled by stated rules, for the owner to overrule at the resume. No owner fork is open.

- **Which item each merge keeps** follows the issue's own rule, in order: the one a committed document or a member file cites (found by grep of this repository's tracked files by item key and by citation key, of the other local checkouts and of GitHub code search, with a negative confirmed by clone-and-grep); then the one holding a stored PDF; then the one whose key carries no `a` suffix. A pair that disagrees between the first two rules is settled by Phase 1 reading the PDFs, and written in `findings.md` before any write.
- **Two PDFs on a pair.** Where both items of a pair hold a stored PDF (COSEWIC 2017, Coxson 2020, Gottesfeld and Rabnett, the Site Card Field Guide), Phase 1 records each md5. `merge-items` trashes the dropped item with its children, so a dropped PDF whose bytes differ from the kept one's is read first: a different document stops that pair (written under `## Open decisions`), a different edition or version of the same work keeps the fuller one.
- **A pair with no stored PDF on either item** (Ericksen et al. 2009's three items, and any other Phase 1 finds) cannot go through `merge-items`, whose guard refuses a kept item with no stored PDF (`do_merge_items`), a guard that is right where a PDF could be lost. No code changes: such a pair is merged by two `patch` rows each, which the verdicts record carries: one on the kept item setting `collections` (the union, written out) and `relations` (`dc:replaces` the dropped item's URI, plus any it already holds), and one `{"deleted": 1}` on each dropped item. Phase 1 confirms no item of such a pair has a stored child, since `patch` bypasses the stored-copy guard. This replaces the draft's change to `0275` and its test.
- **The two Fraser sockeye maps** (DN8J55CI, E26IZIB8) are replaced by their OCR when it reads a title line and legend text, measured by word count and a read of the first page. A map whose OCR reads nothing a search could use stays a scan, with no `replace` row and a sentence in `scripts/README.md` saying so, as the issue asks ("say so if a map is not worth a document").
- **#318's catalogue captures** (four "Stream Inventory Sample Sites" and two "... - Datasets - Data Catalogue" items) are merged only where Phase 1 finds the same record (same URL and the same content, with no snapshot, note or tag on the dropped item that the kept one lacks, since `merge-items` carries collections and `dc:replaces` only); captures that differ stay separate and, if any stay, `Closes #318` is dropped and the remainder is filed as its own issue naming move 33. The Site Card Field Guide pair keeps `AXSUBBYH` as the issue says (#317's research write-up cites its key).
- **The seven scans are item keys** (#352's table is headed "item"); each `replace` row's `item` is that key and its `attachments` the item's child scan, which Phase 1 reads. An item holding more than one live PDF is a decision for the pair's reading, written in `findings.md`.
- **Stores affected** are found without pulling every store: Phase 1's item read gives each item's collections, which are intersected with the build lists in `scripts/README.md` (`habitat_modelling`, `bull_trout_grayling`, `bull_trout`, `sturgeon`, `westslope_cutthroat`, `coho`, `sockeye_kokanee`, `temperature`, `flow`, `fish_passage`, `statistics`). A store needs `ACTION=update` if its list holds either copy's collection, or a collection the kept item newly joins. The harvest stores (`fraser`, `peace`, `pine`) are never updated by `0150`; a dropped copy there is noted in `findings.md` and waits for their next `0152` build.
- **The work is one sitting** with Zotero running and synced, the Web API key read from its file, and a person present, as the issue's "Why here" says. Phases 1 and 2 are reads and local files; Phase 3 on are the writes.

- **Answered 2026-12-06 (owner, in the pane): both keys cited elsewhere.** Gottesfeld and Rabnett's and Pearce et al.'s pairs have both keys cited by other repos' committed bibliographies; the owner chose the option *merge, keep the newer key*, which named `gottesfeld_rabnett2007SkeenaFish` and `pearce_etal2019FirstNations` as the keys kept (the keys the current work cites). Phase 6 files an issue in each repo citing a dropped key, naming the swap for its next bibliography rebuild. The same grep reversed two of the plan's expectations, settled by its rule 1 (the cited key is kept): COSEWIC keeps BSV85PJ2 (`cosewic2017COSEWICassessment`, cited by the Fraser reports) and its member row's key changes; Ericksen keeps BCBNSQ7B (cited 19 times by one report). Decision table in `findings.md`.
- **#318's captures:** 9ST67T5H and PBJ87XTR merge into JXYDYBQF by `patch`; RM99UAKK (cited in text) and TISWFWZ2 (a different 2024 snapshot) stay, so `Closes #318` is dropped and its body is edited to the remainder.

## Phase 1: Read each pair and decide the kept item (reads only)

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 357 357-backlog-move-33-kokanee-and-sockeye-item --batch 47` (`T` from `soul_published_tree`); on any line but `FREE`, build nothing and write the line under `## Open decisions`
- [x] Read every item of #353's six works and #318's pair and six captures through the Web API (item type, title, creators, date, DOI or URL, collections, and each child's key, filename, content type, md5 and trash state, notes and tags included), into `findings.md` as one table per issue
- [x] Read the seven scan items' children (the attachment key, filename, md5, trash state of each live PDF) into `findings.md`
- [x] For each pair, record both items' citation keys, then grep the item keys and the citation keys: this repository's tracked files (`git grep -I`, outside `planning/archive/`, `scripts/logs/` and `planning/active/`), the other local checkouts, and GitHub code search (`gh api -X GET search/code`, default branches only; confirm a negative that matters by clone and grep); record which key is cited where
- [x] Apply the kept-item rule and the two-PDFs rule (Decided at the gate), and list each store to update from the collections the kept item will hold
- [x] Read #318's six captures and decide which merge (Decided at the gate)
- [x] Write the decision table (work, kept item and key, dropped item and key, route: `merge-items` or `patch`, why) at the top of `findings.md`; file an issue naming move 33 for any piece the reading shows is its own work (a missing PDF worth sourcing, captures left unmerged)

## Phase 2: OCR the seven scans (local files only)

- [x] Fetch each scan attachment (from Phase 1's table) from Zotero, checking each download's md5 against the server's
- [x] `ocrmypdf --deskew` each into `data/rag/pdf/ocr352/<item key>_ocr.pdf` (ignored, as #217's `ocr217/`; named by item key, since one citation key holds a semicolon and `0275` splits `attachments` on it); read each result's first page for its title and report its word count (`pdftotext`)
- [x] Apply the maps rule (Decided at the gate) and record each file's word count and verdict in `findings.md`
- [x] Confirm no row of `data/literature_evidence.csv` or `data/ip_model_registry.csv` quotes any of the seven (the repository holds none today), so no `0280` run follows

## Phase 3: The Zotero writes

- [x] Before building: the member re-check of Phase 1, run again
- [x] Add one row per merge (`merge-items`, or the two `patch` rows of the no-PDF route) and one `replace` row per OCRed scan to `data/zotero_attachment_verdicts.csv`, each `why` starting with the issue number and carrying the measured word count or the md5 comparison, in the form the #217 rows use
- [x] `0275 --dry-run`, then live, then a no-op dry run (every row reads `done`); keep the three outputs under `scripts/logs/` and note the attachment keys it printed as added and trashed. A rebuilt OCR file is other bytes and `0275` refuses it, so no OCR is rerun after the live run
- [x] Read through the Web API that each dropped item and its children are in the trash (`merge-items` patches the item only, so a child's `deleted` is read, not assumed), and that each kept item holds the collections and `dc:replaces` the decision table says
- [x] Wait for Zotero to sync the writes before anything reads the library: a build before the sync takes the old attachment again and gives no sign. The sync is proved by a read of the local database that shows the trashed items and the seven replacement files under `~/Zotero/storage`, not by elapsed time

## Phase 4: Member files, evidence and the collections

- [x] Where a merge dropped a key a member file names (`data/sockeye_kokanee_members.csv` names A56NJA3Z and MK6VKBZX in its notes; read the rest from Phase 1), change the note, or the key where the kept key differs; `data/habitat_modelling_members.csv` and `data/flow_members.csv` only where they name a dropped key (they name the kept Gottesfeld key today)
- [x] Where a kept key differs from a key cited elsewhere (`data/literature_evidence.csv`, `data/life_history_timing.csv`, `research/kokanee_sockeye.md` cite `gottesfeld_rabnett2007SkeenaFish`), change the citing rows and run `0280`; where the kept key is the cited one nothing changes
- [x] `0270 --dry-run` only for a collection whose member file changed a key (`sockeye_kokanee` with `--parent 9U54XAND`; `flow` and `habitat_modelling` with their default parent), then live where the dry run says anything would change. `0270` never removes a member, so a note-only change needs no run
- [x] Confirm the kept item is a member of every collection the dropped one was in

## Phase 5: Update the stores and push

- [x] For each store Phase 1 listed (at least `sockeye_kokanee` and `habitat_modelling`): pull it local (`ACTION=query VERIFY=TRUE`), confirm the embedder answers, and confirm each kept item's PDF and the seven OCR PDFs are on disk
- [x] `0150 ACTION=update` with the store's whole build list (`sockeye_kokanee` `COLLECTIONS=RFMHD7P5`; `habitat_modelling` its list in `scripts/README.md`); check each prints the documents it dropped (the trashed copies) and the documents it added (the OCRed scans)
- [x] `0150 ACTION=push CONFIRM=TRUE` for each, and read each push's result before any verified connect (a push that failed partway leaves the local file to be replaced by the bucket copy)
- [x] `0150 ACTION=check` on each updated store; every document resolves to a live item, and a search of `sockeye_kokanee` for kokanee spawning in the Nechako lakes returns the Endako and Cluculz reports
- [x] Save the update, push and query logs under `scripts/logs/rag/`

## Phase 6: Documents and the record

- [x] `scripts/README.md`: the sentence "Seven of its scans have no text layer and are not in the store until OCR'd" (under the `sockeye_kokanee` store) says what holds now, naming any map left as a scan; the `0275` bullet notes the `patch` route for a pair with no stored PDF
- [x] `CLAUDE.md` and `research/kokanee_sockeye.md` only where they name a dropped key or a changed fact (grep each key and each sentence; neither names the scans today)
- [x] `NEWS.md`: add a development-version heading above 0.10.2 with one entry, the counts measured from the verdicts file (merges, OCRed scans, documents added to each store); the PR body carries `Bump: patch`, since no `R/` file changes
- [x] File each piece that proved to be its own work as an issue naming move 33 (placed nowhere in the backlog file)

## Validation

- [ ] Tests pass (`devtools::test()` from the root); no code file changes in this plan, so no new test is owed
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion, then `/gh-pr-push` with `Closes #357`, `Closes #353` and `Closes #352`, and `Closes #318` only if every capture was settled

Each change is proved by its own evidence: a merge by the no-op dry run reading `done`, the dropped item and its children read as deleted through the Web API, and `dc:replaces` on the kept one; an OCR by its word count and first page; a store update by its before-and-after document counts and `ACTION=check`.

## Owed at the end (reported, done after merge)

- [ ] Tick move 33 in `planning/backlog.md` and mark #357's member rows done by hand once the PR has merged (a commit of its own, as the earlier moves' ticks were)
