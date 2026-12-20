# Task: Backlog move 28: personal Zotero library triaged (#313)

**If we do it:** the personal library's items are triaged against the central library and its merges carried, so no
group key answers from the personal library. **If we never do:** about 280 personal items stay untriaged and 11
several-PDF items unsettled.

Member: #295, "Triage the personal Zotero library against the central library" (batch 40). Gate: whether a personal
item that is only reading is discarded or kept where it is.

## Decided at the gate

No plan gate in this pane: drafted for the coordinator's plan gate. Mechanism decided here, with the reason:

- **Every move this one waits on has merged** (13, 20, 22, 23, 25, 26, 27, 32, 33, 34, 35, 36, 39, 40, 42, 45, 53;
  read from `planning/backlog.md` on 2026-12-19).
- **The personal library is read as one more satellite by the same script**, `data-raw/zotero_library_triage.py`,
  with its matching (bytes, DOI, title, title prefix) unchanged, so its verdicts mean what the group rows' mean and the
  168 group rows are a regression check: they must come out byte for byte as now.
- **It is never retired**: no entry in `RETIRED` or `KEPT`; its summary line reads as a kept library's, and a verdict
  that leaves an item where it is is recorded, not acted on.
- **Linked files are files here** (changed by the plan review). 177 of the personal library's PDFs are linked files
  (`linkMode` 2), most recorded as `D:\...\storage\<Author>\<file>` on the old Windows machine. `0270`'s
  `local_pdf()` rebases them onto the base attachment path (`~/zotero/storage` in Zotero's prefs), and 170 of the 177
  resolve that way on m4 (2026-12-19; the first probe read the raw paths and found none). The triage script hashes each
  linked file that resolves and matches it as it does a stored file, and `0276` carries it (`sat_files()` takes
  `linkMode` 2, its md5 check against the hash of the bytes read, not `storageHash`). The 7 that resolve nowhere read as
  no file, and the summary prints how many.
- **The personal library is named `user`** in the `group_id` column of `data/zotero_library_triage.csv` and
  `data/zotero_library_merges.csv`, its rows sorted after the groups, so the 168 group rows keep their bytes. The two
  Python scripts are the column's only readers (moved here from the open decisions: nothing changes for the owner).
- **The script refuses another account's personal library**: libraryID 1 is whoever is signed in on that machine, so
  the triage records the signed-in account's id as a hash in the script (never the id in clear) and stops on any other.
- **A new verdict, `keep`**, is a personal item left where it is (decision 1's (a)); `readiness()` counts it as settled
  for the personal library and refuses it on a group row.
- **A carried standalone file gets a parent record** (53 of the unmatched items are standalone attachments, 49 PDFs):
  the record's type, title, creators and year read from the file, as #273 set a record from its PDF, then the file
  uploaded as its child. `0153`'s `upload()` makes only child attachments, so this is how a loose file can be carried.
- **One item per duplicate pair.** 52 citation keys are each held by two personal items; the build decides one per pair
  and records the other `present` (if the kept one is) or `keep`, so `0276` never meets the same work twice.
- **Notes, annotations, tags and relations are not carried** (111 child notes, 81 annotations on 5 attachments, tags on
  60 items): `0276` copies fields, creators and files, as for the groups. Decision 1 says what (b) would lose.
- **The tracked files and `findings.md` name items by item key**, never by citation key or title: a key carries title
  words, and one cited only in a private repository could name a client.
- **`0276` copies from the local database**, so a merge needs no read of the personal library through the Web API; the
  key reads and writes the personal library too (`/keys/current`, 2026-12-19), which only open decision 1's (b) uses.
- **A merged copy must keep the key a document cites.** Better BibTeX gives the group copy its own key; where it
  differs from the personal key a committed `.bib` cites, the report fails at its next bibliography rebuild
  (`CLAUDE.md`, reference management). Each carried copy's key is compared after the sync (Phase 3).
- **`0153` and `0275` stay group-only.** A personal item is never fixed in place: one carried is fixed on its central
  copy, and one kept is reading. `data/zotero_attachment_verdicts.csv` has no library column, and a personal address
  would put an account id into code (changed by the plan review).
- **Ids only in tracked files**: the personal items' titles and collection names stay in the terminal, as the group
  libraries' did (`CLAUDE.md`, "One discipline").

## Open decisions

1. **A personal item that is only reading (not cited by our work, not in a subject the central library collects):
   leave it in the personal library, or delete it there?**
   - (a) Recommended: leave it where it is. The triage records it as kept in the personal library; nothing in Zotero
     changes, and it stays yours to read and cite, with its notes and highlights.
   - (b) delete it from the personal library once the merges are carried. The personal library then holds only what
     the central library also holds. The items go to Zotero's trash, which you can restore from until it is emptied
     (Zotero empties it after 30 days by default); after that the items, their files, and the notes and highlights on
     them (111 notes, 81 highlights) are gone.
   If not answered: the build leaves them where they are, as (a).
2. **Which of the 294 items the central library lacks are carried into it?**
   - (a) Recommended: those a committed document of ours cites (81 of the 190 keys among them appear in a tracked
     `.bib` of a local checkout, to be confirmed across the organisation), those in the personal fish passage
     collection (4), and reports on BC freshwater fish and their habitat; the rest is reading, under decision 1. The
     central library gains about 100 to 150 items, each with a note saying where it came from.
   - (b) only those a committed document cites. The central library gains about 80 items; fisheries reports no report
     cites yet stay personal.
   - (c) every item that holds a file (about 150). The central library gains web clippings and general reading too.
   A carried copy can be undone by deleting it from the central library; the personal item is untouched either way.
   If not answered: the build carries (a)'s set.
3. **What happens to a report that cites a personal key the central copy does not carry?** Better BibTeX keys each
   library's items on its own, so a carried copy's key can come out different; 33 items the central library already
   holds also carry a personal key it does not, and 1 personal key already names a different central work.
   - (a) Recommended: the central copy keeps the key Better BibTeX gives it, and the build lists each citing report
     with the old key and the new, for the report's next bibliography rebuild. A report keeps building from its
     committed `.bib` until then; at that rebuild its citations are changed to the new keys, by hand, in that repo.
   - (b) the central copy is given the cited key by hand. Reports never change, but that key no longer follows the
     formula every other key does, and a later key refresh could move it.
   If not answered: the build lists them, as (a), and sets no key by hand.
4. **3 items of the personal fish passage collection have a central copy outside the central Fish Passage
   collection. File those central copies under Fish Passage as well?**
   - (a) Recommended: yes, added to `Fisheries/Fish Passage/references` beside where they are. Nothing is removed
     from where they sit now, and no store changes (the `fish_passage` store reads only `passage_limits`).
   - (b) no: they stay where they are, and the fish passage collection holds only what it holds now.
   If not answered: they are added, as (a).

## Phase 1: The triage script reads the personal library

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" origin 313 313-backlog-move-28-personal-zotero-library --batch 40`
  (T from `soul_published_tree`); on a non-zero exit or any line but `FREE`, build nothing: write the line under
  `## Open decisions` and stop
- [ ] Read the owner's answers first, in #313's body, the last `### Answered at the plan gate` subsection: record them
  under "Decided at the gate" and take each out of `## Open decisions`
- [ ] `data-raw/zotero_library_triage.py` reads the user library (`libraries.type = 'user'`) as `user`, beside the
  live groups. Every site that assumes an integer group id takes the word: the `int()` calls on `group_id` (sort keys,
  `RETIRED`/`KEPT` lookups, `readiness()`), the sort of the summary counts, the `gone` refusal (which must not refuse
  `user`), the loop over `libs` and the closing count; the docstring's header and OUTPUT
- [ ] It hashes linked files (`linkMode` 2) through `0270`'s rebasing (`base_attachment_path()`, the `local_pdf()`
  rule, factored so both read one function) and counts them as the item's files; the summary prints the linked files
  that resolve nowhere
- [ ] The `keep` verdict (personal rows only) and the signed-in account check (a hash of the account id, refused on
  any other)
- [ ] Run it: the 168 group rows come out unchanged (`git diff` adds rows only), `--check` reads current, and a second
  run writes nothing
- [ ] `findings.md`: the counts by match kind and `central_file`, against the probe of 2026-12-19 (868 items; 293 by
  bytes, 56 by DOI, 223 by title, 2 by prefix, 294 none: before linked files were hashed)

## Phase 2: Verdicts for the personal rows

- [ ] The duplicate pairs (52 keys held twice): one item per pair decided, the other recorded `present` or `keep`
- [ ] Each matched row whose `central_file` is `part`, `other` or `none`: read its files against the central copy's,
  as #251 did (text, pages, words, shared 5-word runs): a same-document `present` (hand, reason `same document:`), a
  better copy (a `0275` replace row in `data/zotero_attachment_verdicts.csv`), or an upload row for `0276`
- [ ] The 11 several-PDF items of #126 (listed in #295): settled by the above where the central copy is the record;
  tick each in #295's body with its outcome; one that stays in the personal library with several PDFs is left as it
  is (it is reading, not the record), and one carried gets a #126 verdict kind (merge, keep one, split) on its central
  copy
- [ ] The cited set: every personal key the central library lacks, matched rows included (the 33 above), searched in
  the organisation's repositories by whole key: a grep of every local checkout's tracked files, then
  `gh api search/code` for the rest (about 10 requests a minute: budget about 30 minutes); `findings.md` lists them
  by item key and repository count, not by key
- [ ] The 294 unmatched rows decided under decisions 1 and 2: `merge` with a collection key, or `keep`; every reason
  says which rule decided it
- [ ] If the reading of files and the verdicts outgrow one review, carry the cited items here and file the rest as
  its own issue naming move 28

## Phase 3: Carry the merges (Web API writes, with Al present)

- [ ] `scripts/0276-zotero-libraries-merge.py` reads `user` rows: its library from `libraries.type`, linked files in
  `sat_files()`, the note naming "the personal library" and the item key (no account name or id), the issue reference
  in the note and the reasons `#295` for personal rows; docstring updated
- [ ] `0276` carries a standalone file as a parent record plus its child file (`copy` with the record's fields from
  the file, read against the PDF; never `item_json()` of the attachment itself)
- [ ] Under decision 4's (a): an action, or a `0270 zotero:<key>` addition, that adds an existing central copy to a
  collection; `check()` refuses a `collection_key` on `upload` today
- [ ] `data/zotero_library_merges.csv`: a `copy` row per `merge` verdict, an `upload` row per `present` that needs a
  file; run with `--only` naming the personal rows (the 30 retired groups' rows fail as "not in this Zotero database",
  and the kept group's would be walked again)
- [ ] `--dry-run`, then live: first one item of each type #273 never copied (web page, book section, standalone file,
  video, program) with `--only`, read back in the web library, then the rest
- [ ] Any `0275` replace rows from Phase 2 run (`--dry-run`, then live)
- [ ] Keys of items merged into a collection a `data/*_members.csv` lists are appended to it, and each store fed by a
  collection that gained items is updated (`0150 ACTION=update` with its whole build list and `UV_CONSTRAINT`, then
  pushed) and queried once for a carried document
- [ ] After Zotero syncs: each cited key compared with its central copy's (title, year and DOI as well as the key);
  the outcome under decision 3
- [ ] Rerun the triage script: every carried row reads a hand `present`; no `merge` is left
- [ ] Only under decision 1's (b): a script that trashes the `keep` rows in the personal library through the Web API,
  its account path read from the key (`/keys/current`), never typed into code; listed by item key in `findings.md`

## Phase 4: The record

- [ ] `research/zotero_libraries.md`: a section on the personal library (counts, rules, what was carried, what stays,
  the linked files, the keys), and its `**Verified:**` line
- [ ] `CLAUDE.md` ("One Zotero library is the source", the triage file's description) and `scripts/README.md`
  (`0276`, the triage script) say the personal library is triaged, in place of "triaged separately (#295)"
- [ ] `0153` and `0275` left group-only; the PR says why (no personal item is fixed in place)
- [ ] `python3 data-raw/public_sweep.py` over the tree and the branch's commits, and a read of every added line of
  the tracked tables and `findings.md` for a title, collection name, account name or id (the sweep has no pattern for
  those)

## Validation

- [ ] Tests pass (no test covers the two scripts; their check is the group rows unchanged byte for byte)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: the group rows unchanged byte for byte (Phase 1); `--check` current after the final run; `0276
--dry-run` names every merge before the live run and the live run's lines are kept as a log; after the sync, no
`merge` verdict is left, every carried copy holds the files its row named, and every cited key resolves in group
4733734 to the same work (title, year, DOI) or is listed under decision 3; no title, collection name, account name or
id in a tracked file, by the sweep and by reading the added lines.
