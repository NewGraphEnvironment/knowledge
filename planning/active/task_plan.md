# Task: Backlog move 21: the dormant Zotero libraries merged and retired (#273)

**If we do it:** one Zotero library answers for every key, the satellite group libraries are retired, and the
personal library stops answering for the group's keys. **If we never do:** 51 merges and 27 files stay only in
libraries nobody reads, and their deletion would lose them.

Move 21 is batch 30, whose one member is #251: carry out the 51 `merge` verdicts in `data/zotero_library_triage.csv`,
carry over the 27 files the central library lacks, have Al review the four `discard` verdicts, triage the personal
library, and retire the five satellite group libraries. This PR carries the satellite libraries; the personal
library's triage is split off (below), so after it the personal library still answers for some keys until that issue
lands.

## Decided at the gate

No plan gate in this pane: a coordinator started this park, and its plan gate reads this plan. The decisions below are
the drafting session's (2026-11-28), on mechanism, revised by the Plan review (`review-plan.md`); the owner's are under
`## Decided with the owner`.

- **Split.** #273's body asks a batch that is more than one PR's work to carry its first piece and file the rest as
  their own issues naming move 21, and #251 step 4 retires a group "once its merges are done". This PR carries the
  satellite libraries: the merges, the 27 files, the discards and the retirement. The personal library's triage (about
  280 unmatched items, the `group_id` token or column it needs, whether a personal item that is only reading is
  `discard` or stays, the 11 personal items with several PDFs, and the personal `fisheries/fish_passage` collection
  `YK5IUK37`) is filed as its own issue naming move 21, for the next backlog sweep to place, and the gate question on
  personal reading moves with it. `research/zotero_libraries.md`, "What retirement waits on", lists that triage as
  item 2; Phase 6 revises it to say retirement of the satellite groups does not wait on it.
- **A merge driver of its own.** `scripts/0276-zotero-libraries-merge.py` loads `0270` as
  `data-raw/zotero_library_triage.py` does and reuses `db()`, `item_json()` and `group_copy()`, but finds each source
  item by `(group_id, item_key)`, never by citation key (Better BibTeX keys are not unique across libraries, and
  `0270`'s `do_member()` takes the first library holding a key). Three things `0270` does not do it does itself:
  - **Tags:** `item_json()` tags every copy with `0270`'s `COLLECTION` (`habitat_modelling` by default,
    `0270:212`), so the driver replaces the tags with its own (none, or a `merged` tag), never `habitat_modelling`.
  - **Files:** `local_pdf()` returns one child PDF and `ensure()` refuses a non-PDF (`0270:156-188`, `363-365`), so
    the driver reads every stored file of an item by `storageHash` with its content type, compares by md5 against the
    copy's live children, and uploads each missing one with its own content type (`0153`'s `upload()` types anything
    not named `.pdf` as `application/octet-stream`, `0153:227`, so the driver passes the type).
  - **Half-done items:** a copy `group_copy()` finds is finished, not skipped: collection added, files checked by md5
    and uploaded where missing, triage row written. An attachment item left without a stored file by a failed upload
    is not counted as held, as `0275`'s `stored()` already guards.
- **Where each merge goes:** a tracked input, `data/zotero_library_merges.csv` (`group_id`, `item_key`, `action`,
  `collection_key`, `files`, `why`), one `copy` row per `merge` verdict and one `upload` row per `none` row, Zotero ids
  only; `why` says why the files a row leaves out need not be kept (corrected at the build: the plan had no `action` or
  `why`). `files` is blank (every stored file) or
  the attachment keys to carry. The driver refuses a row that is not a `merge` verdict and a `merge` verdict with no
  row. Expected placements from the verdicts' reasons: the 26 detection-methods items in `statistics/detection`
  (`73PNRGJF`), the 15 fish-passage items and the Columbia Basin fish passage analysis in `Fisheries/Fish
  Passage/references` (`JPYFPKLT`, where the passage literature sits; the parent holds two reports, and never
  `passage_limits`), the thermal-tolerance review in `Fisheries/temperature` (`SW2RXUJC`), the two evidence and
  decision-making papers in `statistics` (`LP4R4VYR`), the sockeye paper in `species/sockeye_kokanee` (`RFMHD7P5`),
  the chinook genetics paper in `species/chinook` (`RXNFPBPH`), the three Elk Valley and Columbia basin reports in
  `regions/kootenays` (`47SAQN8A`), and the provincial water-quality trends report in `Fisheries` (`TRXPJHQE`).
- **The merge with two PDFs** (2517476 `F9AFFPEF`) gets a verdict of #126's kinds (merge into one, keep one) before it
  is copied, written in its `files` cell and in `findings.md`: never a second PDF on one central item.
- **Where it came from:** each copy gets a child note naming the satellite group by id and the item key and the date,
  never a group's name (one names a client project). `extra` is left alone, since Better BibTeX exports it.
- **The record lands with the write.** Only after a copy's key comes back from a 2xx and its files land, the driver
  rewrites that row of `data/zotero_library_triage.csv` as `hand` `present`, `library9_key` the new central key,
  reason `merged into the central library <date> (#251)`. The triage script refuses a hand `present` whose key is not
  yet in the local database, so it is run only after Zotero has synced the driver's writes.
- **Rows the central library now holds are not copied.** `data/detection_additions.csv` changed on 2026-11-25 (#274),
  after the triage (2026-11-21). A hand `merge` row whose `match_kind` is no longer `none` after Phase 1's re-run is
  read against its match, and where it is the same work becomes a hand `present` naming the copy. `group_copy()`
  before every POST is the second guard.
- **The 27 files.** `central_file` `none` (the copy holds no file): the driver uploads the satellite's stored files to
  it. `other` and `part`: the two files' text is compared (`pdftotext`; the Word file, 2796596 `XILGZYL7`, through
  `textutil` or `pandoc`). Then one of:
  - the same document: the row becomes a hand `present` whose reason starts `same document:`;
  - a better copy of the same work (OCR, complete): on a child attachment, a `replace` row in
    `data/zotero_attachment_verdicts.csv` carried out by `0275`, the file staged under the ignored `data/rag/pdf/` and
    named by keys only (`0275`'s upload now passes a Word file's own type). The plan's route for "the two standalone
    central attachments" (2796581 `QVS9MZ3G`, `UKZVACL9`) is dropped: they are the satellite's standalone
    attachments, scans with no text, and OCR of three pages matches their central copies' text;
  - a different work: its triage row becomes hand `merge` with a merges-file row, and the driver copies it.

  Never a second PDF on one central item, which #126 spent move 3 undoing.
- **What "ready" means, mechanically.** The triage script's summary counts a file as held when `central_file` is
  `same` or blank, or the row is a hand `present` marked the same document; it prints one line per group, ready to
  retire or what it still holds back.
- **After a group is deleted.** The script gains a `RETIRED` set (group id and date). A retired group's rows are
  carried unchanged when the database no longer holds it; a group in `RETIRED` that the database still holds is
  refused, as is one whose rows are not all ready; a retired row whose `library9_key` is no longer a live central item
  warns. The change lands before or with the deletion, so no checkout runs a script that refuses the missing groups.
- **Member lists stay whole.** The merged detection-methods items' citation keys are appended to
  `data/detection_members.csv`, the thermal review's to `data/temperature_members.csv`, once Better BibTeX has keyed
  them, with source `merged from a satellite library (#251)`; `0270` never removes a member, so this is the record only.
- **The truncated title** is taken from the item's PDF after the merge, by a `patch` row in
  `data/zotero_attachment_verdicts.csv`.
- **Public discipline.** Nothing tracked or posted carries a satellite library's name or an item's title from it:
  `--titles` output stays in the terminal (not in `findings.md`, `progress.md` or issue text). The text that could
  leak one (the patch row's title, a `replace` row's `file` and `why`, citation keys appended to member files, which
  embed title words) is read and run through the public sweep before each commit that adds it.
- **Stores.** Derived, not listed by hand: the collection keys in the merges file plus the collections of every
  central item Phase 4 changes, matched against `scripts/README.md`'s build lines. From the expected placements:
  `statistics` (`73PNRGJF`), `temperature` and `habitat_modelling` (both read `SW2RXUJC`). `Fisheries/Fish Passage`
  feeds no store (`fish_passage` reads only `passage_limits`, `HJZKI75D`). Each is brought up to date with
  `0150 ACTION=update` and its whole build list, on m1, after Zotero has synced and been quit with a 0-byte `-wal`.

## Decided with the owner (2026-11-28, at the resume)

1. **The four `discard` verdicts are approved** (5JF2CEY3, 7JPPXD5R, P4VQ6SGZ, 2XRV3SBW): each goes with its library.
2. **The groups are retired in this build**, once every group reads ready, and the PR records the date and closes
   #251. Revised with Al at the retirement (2026-11-29): 2517476 is a group a collaborator owns and shares with us, so it
   is **kept**, not left (everything in it worth keeping is already in the central library, and keeping it costs
   nothing); Al deletes 2796581, which Al's account owns; Al's account was already out of the other three (absent from
   the web library, 404 to the key), so retiring them is removing the local copies m1's Zotero still held.
3. **Nothing more is carried over.** No satellite item has a child note or an annotation (Phase 1's count); the tags,
   the `owl:sameAs` relations (all to a group outside our Zotero) and the linked URLs are left.
4. **A file judged the same document** is a hand `present` row whose reason starts `same document:`; no new column, and
   the script reads the prefix only on hand `present` rows.

## Phase 1: Refresh the triage and file the split

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 273 273-backlog-move-21-the-dormant-zotero-libra --batch 30` (T from `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing: write the line under an `## Open decisions` heading and stop.
- [x] Zotero synced on the build machine with all five satellite libraries; re-run
      `python3 data-raw/zotero_library_triage.py` and record the counts that moved since 2026-11-21 in `findings.md`
      (counts and keys only)
- [x] Read each hand `merge` row the re-run now matches; flip a same-work row to hand `present` naming its copy
- [x] Check every stored file of the `merge` rows and the 27 `present` rows is on disk under `~/Zotero/storage/`;
      download any Zotero holds on demand
- [x] Count, per row, child notes, annotations, tags, relations and linked files (decision 3), in `findings.md`
- [x] Apply Al's answers to decisions 1, 3 and 4 to the triage file and this plan
- [x] File the personal-library triage as its own issue naming move 21 (#295; its body carries #251's step 3, the 11
      several-PDF items, the `YK5IUK37` collection and the gate question on personal reading); edit #251's body so
      those sections name it

## Phase 2: The merge driver

- [x] `scripts/0276-zotero-libraries-merge.py` as decided above: copy by `(group_id, item_key)` with its own tags,
      every stored file with its content type, a provenance note, finish a found copy, write the triage row after a
      2xx; a second action uploads a `present` row's satellite files to its central copy; `--dry-run` does every
      read and no write
- [x] `data/zotero_library_merges.csv` written from each item's metadata (Zotero ids only); `F9AFFPEF`'s `files`
      decided
- [x] Triage script: same-document rows count as held; per-group ready lines
- [x] `scripts/README.md`: the `0276` run-order row and its section; `CLAUDE.md`'s data list names the merges file
- [x] `--dry-run` reads every row cleanly

## Phase 3: Carry out the merges (Web API; Al present)

- [x] `0276 --dry-run`, then live; every row `copied` or `copy exists`
- [x] A second live run reports only `copy exists` and uploads nothing
- [x] Zotero syncs; triage re-run: every satellite row `present` or `discard`, each merged row's key live
- [x] The truncated title: a `patch` row, read and swept, `0275` live
- [x] Merged citation keys appended to `data/detection_members.csv` and `data/temperature_members.csv`, read and swept

## Phase 4: The 27 files

- [x] `none` rows: `0276`'s upload action, dry run then live
- [x] `other` and `part` rows: text compared and each decided (same document, `replace`, new parent, or its own
      item), recorded as decided above
- [x] Triage re-run after sync: every group's ready line says ready

## Phase 5: Stores

- [x] The store list derived from the merges file and Phase 4's touched items against `scripts/README.md`
- [x] On m1, Zotero synced and quit with a 0-byte `-wal`: `0150 ACTION=update` for each store on it (expected
      `statistics`, `temperature`, `habitat_modelling`) with each whole build list; push, read each push's result
      before any verified connect
- [x] A query on each updated store returns a merged document

## Phase 6: Retire

- [x] Triage script's `RETIRED` set and guards; proved by runs with a retired group absent (carried), present
      (refused), not ready (refused), and an unlisted group absent (refused)
- [ ] Al retires the five groups as decision 2 settles; after sync, `--check` passes
- [ ] `research/zotero_libraries.md` revised (merges done, files, discards, retirement date, the personal triage split
      off); `CLAUDE.md`, "One Zotero library is the source", says the satellite libraries are retired

## Validation

- [ ] `python3 data-raw/zotero_library_triage.py --check` exits 0; every row `present` or `discard`; every group
      ready (or retired)
- [ ] A second live `0276` run reports only `copy exists`, with no uploads
- [ ] The public sweep passes over the branch and the issue text written
- [ ] Each updated store answers a query with a merged document
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

`devtools::test()` reads none of these files, so it is no evidence here. The proof is the triage script re-run after
every Zotero sync, which reads the database (file md5s and keys), not the driver's report.
