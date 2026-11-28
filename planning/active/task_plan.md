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
`## Open decisions`.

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
- **Where each merge goes:** a tracked input, `data/zotero_library_merges.csv` (`group_id`, `item_key`,
  `collection_key`, `files`), one row per `merge` verdict, Zotero ids only. `files` is blank (every stored file) or
  the attachment keys to carry. The driver refuses a row that is not a `merge` verdict and a `merge` verdict with no
  row. Expected placements from the verdicts' reasons: the 26 detection-methods items in `statistics/detection`
  (`73PNRGJF`), the 16 fish-passage items in `Fisheries/Fish Passage` (`ESNB4BQB`, never `passage_limits`), the
  thermal-tolerance review in `Fisheries/temperature` (`SW2RXUJC`), the other eight in the existing collection that
  fits each, read at the build.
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
  - the same document: the row is marked held (Open decision 4 says how);
  - a better copy of the same work (OCR, complete): on a child attachment, a `replace` row in
    `data/zotero_attachment_verdicts.csv` carried out by `0275`, the file staged under the ignored `data/rag/pdf/` and
    named by keys only; on the two standalone central attachments (2796581 `QVS9MZ3G`, `UKZVACL9`, which `0275`'s
    `replace` cannot take, `0275:143-148`), the driver attaches the file to a parent item made for it;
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

## Open decisions

1. **The four `discard` verdicts** (#251 step 2, the owner's): a standalone image file that is not a work; two papers
   outside BC freshwater fisheries (protected-area management, reservoir walleye stocking); a PDF-less duplicate of a
   work merged from another satellite library. Approve all four, or name any to merge (then it joins Phase 3's run).
   Their titles print to the terminal with `python3 data-raw/zotero_library_triage.py --titles`.
2. **Retiring the five groups** (the owner's, irreversible). When: within this build, once every group reads ready
   (recommended: the PR then closes #251 with the retirement recorded), or after the merge, which leaves #251 open.
   And how: a group Al does not own can only be left, not deleted; say for each whether retired means deleted or left.
3. **What `item_json()` does not carry** (the owner's, since deletion loses it): child notes, PDF annotations, tags,
   relations and any linked (not stored) files of the 51 merges and the 113 `present` items. Phase 1 counts them;
   decide whether any are carried over before a group is retired. Recommended: carry child notes and annotations of
   the merges; leave tags and relations.
4. **How a file judged the same document is recorded** (the shape of a tracked file): a reason starting
   `same document:` on a hand `present` row (recommended: no new column, and the script reads it only on hand
   `present` rows), or a new `file_verdict` column in `data/zotero_library_triage.csv`.

## Phase 1: Refresh the triage and file the split

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 273 273-backlog-move-21-the-dormant-zotero-libra --batch 30` (T from `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing: write the line under `## Open decisions` and stop.
- [ ] Zotero synced on the build machine with all five satellite libraries; re-run
      `python3 data-raw/zotero_library_triage.py` and record the counts that moved since 2026-11-21 in `findings.md`
      (counts and keys only)
- [ ] Read each hand `merge` row the re-run now matches; flip a same-work row to hand `present` naming its copy
- [ ] Check every stored file of the `merge` rows and the 27 `present` rows is on disk under `~/Zotero/storage/`;
      download any Zotero holds on demand
- [ ] Count, per row, child notes, annotations, tags, relations and linked files (Open decision 3), in `findings.md`
- [ ] Apply Al's answers to Open decisions 1, 3 and 4 to the triage file and this plan
- [ ] File the personal-library triage as its own issue naming move 21 (its body carries #251's step 3, the 11
      several-PDF items, the `YK5IUK37` collection and the gate question on personal reading); edit #251's body so
      those sections name it

## Phase 2: The merge driver

- [ ] `scripts/0276-zotero-libraries-merge.py` as decided above: copy by `(group_id, item_key)` with its own tags,
      every stored file with its content type, a provenance note, finish a found copy, write the triage row after a
      2xx; a second action uploads a `present` row's satellite files to its central copy (or to a new parent of a
      standalone central attachment); `--dry-run` does every read and no write
- [ ] `data/zotero_library_merges.csv` written from each item's metadata (Zotero ids only); `F9AFFPEF`'s `files`
      decided
- [ ] Triage script: same-document rows count as held; per-group ready lines
- [ ] `scripts/README.md`: the `0276` run-order row and its section; `CLAUDE.md`'s data list names the merges file
- [ ] `--dry-run` reads every row cleanly

## Phase 3: Carry out the merges (Web API; Al present)

- [ ] `0276 --dry-run`, then live; every row `copied` or `copy exists`
- [ ] A second live run reports only `copy exists` and uploads nothing
- [ ] Zotero syncs; triage re-run: every satellite row `present` or `discard`, each merged row's key live
- [ ] The truncated title: a `patch` row, read and swept, `0275` live
- [ ] Merged citation keys appended to `data/detection_members.csv` and `data/temperature_members.csv`, read and swept

## Phase 4: The 27 files

- [ ] `none` rows: `0276`'s upload action, dry run then live
- [ ] `other` and `part` rows: text compared and each decided (same document, `replace`, new parent, or its own
      item), recorded as decided above
- [ ] Triage re-run after sync: every group's ready line says ready

## Phase 5: Stores

- [ ] The store list derived from the merges file and Phase 4's touched items against `scripts/README.md`
- [ ] On m1, Zotero synced and quit with a 0-byte `-wal`: `0150 ACTION=update` for each store on it (expected
      `statistics`, `temperature`, `habitat_modelling`) with each whole build list; push, read each push's result
      before any verified connect
- [ ] A query on each updated store returns a merged document

## Phase 6: Retire

- [ ] Triage script's `RETIRED` set and guards; proved by runs with a retired group absent (carried), present
      (refused), not ready (refused), and an unlisted group absent (refused)
- [ ] Al retires the five groups as Open decision 2 settles; after sync, `--check` passes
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
