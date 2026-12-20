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
- **Linked files are not files here.** 177 of the personal library's PDFs are linked files (`linkMode` 2) whose paths
  name a Windows drive (`D:\...\zotero\...\storage\...`); none resolves on m4, and Spotlight finds no copy of that
  folder there (2026-12-19). The script reads only stored files, as it does for the groups, so an item whose only PDF
  is linked reads as holding no file. Its summary prints how many linked files it passed over. Open decision 4 asks
  whether that drive is kept anywhere.
- **`0276` copies from the local database**, so a merge needs no read of the personal library through the Web API; the
  key reads and writes the personal library too (`/keys/current`, 2026-12-19), which only open decision 1's (b) uses.
- **A merged copy must keep the key a document cites.** Better BibTeX gives the group copy its own key; where it
  differs from the personal key a committed `.bib` cites, the report fails at its next bibliography rebuild
  (`CLAUDE.md`, reference management). Each carried copy's key is compared after the sync (Phase 3).
- **`0153` and `0275` stay group-only** unless Phase 2 leaves a personal item with several PDFs that must be fixed in
  place; then `0275` gains the personal library's address and that item's row, and nothing else.
- **Ids only in tracked files**: the personal items' titles and collection names stay in the terminal, as the group
  libraries' did (`CLAUDE.md`, "One discipline").

## Open decisions

1. **A personal item that is only reading (not cited by our work, not in a subject the central library collects):
   leave it in the personal library, or delete it there?**
   - (a) Recommended: leave it where it is. The triage records it as kept in the personal library; nothing in Zotero
     changes, and it stays yours to read and cite.
   - (b) delete it from the personal library once the merges are carried. The personal library then holds only what
     the central library also holds. The items go to Zotero's trash, which you can restore from until it is emptied
     (Zotero empties it after 30 days by default); after that the items and their files are gone.
   If not answered: the build leaves them where they are, as (a).
2. **Which of the 294 items the central library lacks are carried into it?**
   - (a) Recommended: those a committed document of ours cites (81 of the 190 that carry a key appear in a tracked
     `.bib` of a local checkout, 2026-12-19, to be confirmed by a code search across the organisation), those in the
     personal fisheries collections (4 unmatched in `fish_passage`), and reports on BC freshwater fish and their
     habitat; the rest is reading, under decision 1. The central library gains about 100 to 150 items.
   - (b) only those a committed document cites. The central library gains about 80 items; fisheries reports no report
     cites yet stay personal.
   - (c) every item that holds a file (125). The central library gains web clippings and general reading too.
   If not answered: the build carries (a)'s set.
3. **How the triage file names the personal library, which has no group id.**
   - (a) Recommended: the word `user` in the `group_id` column of `data/zotero_library_triage.csv` and
     `data/zotero_library_merges.csv`, its rows sorted after the groups. One file holds every library's verdicts,
     and every reader of the column must accept the word.
   - (b) a file of its own, `data/zotero_personal_triage.csv`, with the same columns but `group_id`. The group file and
     its readers stay as they are; the merge script reads two files.
   If not answered: the build uses the word `user`, as (a).
4. **177 personal PDFs are links to an old Windows drive (`D:\New_Graph\References\zotero\...`) that is not on m4. Is
   that folder kept anywhere?**
   - (a) Recommended: treat those files as gone. An item carried into the central library carries its record without
     that PDF, and a cited one with no PDF is listed for a PDF to be found later; nothing is deleted.
   - (b) a copy exists (say where); the build hashes those files, matches them as it does stored files, and carries
     the ones the central library lacks.
   If not answered: the files are treated as gone, as (a).

## Phase 1: The triage script reads the personal library

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" origin 313 313-backlog-move-28-personal-zotero-library --batch 40`
  (T from `soul_published_tree`); on a non-zero exit or any line but `FREE`, build nothing: write the line under
  `## Open decisions` and stop
- [ ] Read the owner's answers first, in #313's body, the last `### Answered at the plan gate` subsection: record them
  under "Decided at the gate" and take each out of `## Open decisions`
- [ ] `data-raw/zotero_library_triage.py`: read the user library (`libraries.type = 'user'`) beside the live groups,
  under decision 3's name; sort with the groups first; the personal library is never refused as missing or retired;
  the summary prints its line, the linked files passed over and its counts
- [ ] The docstring says what the personal rows are and how a verdict that leaves an item in place is written
  (decision 1)
- [ ] Run it: the 168 group rows come out unchanged (`git diff` shows only added rows), and `--check` reads current
- [ ] `findings.md`: the counts by match kind and `central_file`, against the probe of 2026-12-19 (868 items; 293 by
  bytes, 56 by DOI, 223 by title, 2 by prefix, 294 none)

## Phase 2: Verdicts for the personal rows

- [ ] Each matched row whose `central_file` is `part`, `other` or `none` (about 20): read its files against the
  central copy's, as #251 did (text, pages, words, shared 5-word runs): a same-document `present` (hand, reason
  `same document:`), a better copy (a `0275` replace row in `data/zotero_attachment_verdicts.csv`), or an upload row
  for `0276`
- [ ] The 11 several-PDF items of #126 (listed in #295): settled by the above where the central copy is the record;
  tick each in #295's body with its outcome; one that stays gets a #126 verdict kind (merge, keep one, split)
- [ ] The cited set: every unmatched key searched in the organisation's repositories (a local grep of every
  checkout's tracked files and `gh api search/code`), whole-key matches only; the list goes to `findings.md` by key
- [ ] The 294 unmatched rows decided under decisions 1 and 2: `merge` with a collection key, or the verdict for an
  item left where it is; every reason says which rule decided it
- [ ] If the reading of files and the verdicts outgrow one review, carry the cited items here and file the rest as
  its own issue naming move 28

## Phase 3: Carry the merges (Web API writes, with Al present)

- [ ] `scripts/0276-zotero-libraries-merge.py` reads the personal library's rows: its library from decision 3's
  name, the note on a copy naming the personal library and item key (no account name); stored files only
- [ ] `data/zotero_library_merges.csv`: a `copy` row per `merge` verdict, an `upload` row per `present` that needs a
  file; `--dry-run`, then the live run in the sitting
- [ ] Any `0275` replace rows from Phase 2 run (`0275 --dry-run`, then live)
- [ ] After Zotero syncs: each carried copy's citation key equals the personal key a document cites; a copy whose key
  differs is listed with the documents citing it, and goes under `## Open decisions`
- [ ] Rerun the triage script: every carried row reads a hand `present`; no `merge` is left
- [ ] Only under decision 1's (b): the reading items trashed in the personal library through the Web API, listed by
  key in `findings.md`

## Phase 4: The record

- [ ] `research/zotero_libraries.md`: a section on the personal library (counts, rules, what was carried, what stays,
  the linked files), and its `**Verified:**` line
- [ ] `CLAUDE.md` ("One Zotero library is the source", the triage file's description) and `scripts/README.md`
  (`0276`, the triage script) say the personal library is triaged, in place of "triaged separately (#295)"
- [ ] `0153` and `0275` left group-only, or `0275` given the personal address for the one case above; the PR says
  which
- [ ] `python3 data-raw/public_sweep.py` over the tree and the branch's commits

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: the group rows unchanged byte for byte (Phase 1); `--check` current after the final run; `0276
--dry-run` names every merge before the live run and the live run's lines are kept as a log; after the sync, no
`merge` verdict is left, every carried copy holds the files its row named, and every cited key resolves in group
4733734; the public sweep finds no title, collection name or account name in tracked files.
