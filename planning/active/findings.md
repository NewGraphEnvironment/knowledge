# Findings — Backlog move 21: the dormant Zotero libraries merged and retired (#273)

## Issue context

**If we do it:** one Zotero library answers for every key, the satellite group libraries are retired, and the personal library stops answering for the group's keys. **If we never do:** 51 merges and 27 files stay only in libraries nobody reads, and their deletion would lose them.

Backlog move 21 in `planning/backlog.md` (batch 30). Run `/planning-init 273`.

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 21, for the next `/backlog-sweep` to place in another move.

## 30. The dormant Zotero libraries merged, the personal library triaged

**Why here:** #251 is the rest of #13, split at move 10's gate (#179) after the single-library policy and the satellite verdicts landed. One sitting with Zotero and the Web API key carries the merges; the Web API writes need Al present.

**Touches:** `data/zotero_library_triage.csv`, `data-raw/zotero_library_triage.py`, `research/zotero_libraries.md`, `scripts/0270-habitat-collection-build.py`

**Decide at the gate:** whether a personal-library item that is only reading is `discard` or kept where it is; Al reviews the four `discard` verdicts and deletes each satellite group (the owner's, and irreversible).

| issue | title |
|---|---|
| #251 | Merge what the dormant Zotero libraries hold, triage the personal library, then retire the satellite groups |


### Member #251

Split from #13 at backlog move 10's gate (#179, 2026-11-21). #13's first piece recorded what the five satellite
group libraries hold against the central library (`data/zotero_library_triage.csv`, `research/zotero_libraries.md`);
this issue carries the rest, so the satellite libraries can be retired and the personal library stops answering for
the group's keys.

## Plan

1. **Carry out the 51 `merge` verdicts** in `data/zotero_library_triage.csv`: copy each item, with its PDF where it
   has one, into a collection of the central library through the Web API (0270's copy path), with a note of the group
   it came from; take the truncated title from its PDF where the verdict says so. Re-run
   `data-raw/zotero_library_triage.py` until every row reads `present` or `discard`.
   With them, for each `present` item holding a file the central library lacks (`central_file` `part`, `other` or
   `none`: 27 on 2026-11-21), attach the file to its central copy or judge the copy's own file the same document;
   retiring a library deletes its files.
2. **Al reviews the four `discard` verdicts** before anything is retired.
3. **Triage the personal library** the same way: about 280 items had no match by title or DOI on 2026-11-21 (#13's
   count by title alone was 290). The disposition may differ from the group libraries' (personal reading against the
   organisational record), so decide at this issue's gate whether a personal item that is only reading is `discard`
   or kept where it is. Record the verdicts beside the group libraries' (the script takes `groupID`s; the personal
   library has none, so it needs a column or a token for it).
4. **Retire the five satellite group libraries**: Al deletes each group once its merges are done (a group deletion is
   the owner's, and cannot be undone).

### Personal-library items with several PDFs (from #126)

#126 settled the group library's items with several PDFs (backlog move 3, #172; its verdicts are `data/zotero_attachment_verdicts.csv`). These 11 personal-library items had several live PDFs on 2026-10-30 and wait on step 3's triage: many may not need fixing in place once their group copies are the record. Where one stays, give it a verdict of #126's kinds (merge, keep one, split).

- [ ] `parker_watershedrestorationprogramb_c_2000Fishpassage` (2 PDFs)
- [ ] `lahoz-monfort_etal2016Statisticalapproaches` (2)
- [ ] `SkeenaWatershedEcosystemValuationProjectPlan` (2; the group copy's second PDF was a separate 2006 report, now its own item)
- [ ] `thompson2013AssessingFish` (2; the group copy kept the 2017 version)
- [ ] `neufeld_etal2018Incorporatingasymmetric` (2)
- [ ] `davidbustardandassociatesltd_1999StreamInventory` (2)
- [ ] `StreamInventoryThautilRiverWatershed1996` (2)
- [ ] `yablonskiFINALREPORT` (2)
- [ ] `lewis_etal1998TritonEnvironmental` (5; the group copy is merged)
- [ ] `ministryofenvironment2001SiteCard` (3; the group copy is merged)
- [ ] `viveiros2010FishPassage` (2)

## The personal library's fish passage collection

Found 2026-11-18 (#234): the group library's `Fisheries/Fish Passage` collection (`ESNB4BQB`, 6 subcollections, about 125 items) holds the culvert-passage reports, and the personal library's `fisheries/fish_passage` (`YK5IUK37`, 33 items) is not yet triaged against it. `passage_limits` (#234) took the works it needed; the rest of the personal collection is this issue's.

Policy: `CLAUDE.md`, "One Zotero library is the source".





## The triage file as of the park (2026-11-28)

168 rows: 113 present (110 script, 3 hand), 51 merge, 4 discard. Merge reasons: 26 detection methods, 15 fish passage (one with a truncated title), 1 thermal tolerance, 2 evidence and decision-making, 7 single reports and papers (2 with no PDF). Item types of the merges: 43 journal articles, 3 books, 3 reports, 1 thesis, 1 document. The file was written 2026-11-21; `data/detection_additions.csv` last changed 2026-11-25 (#274), so some detection merges may now be held.

## Phase 1 measurements (2026-11-28, m1's Zotero)

- **Build machine.** m4's Zotero holds only two of the five satellite groups (2517476, 2796581), so the triage cannot
  run there; m1's holds all five and is synced (its `-wal` written the same day). Every Zotero read and Web API write
  of this issue runs on m1 from a detached worktree of the branch (`~/knw273/wt`); tracked results come back to m4
  and are committed there.
- **The triage re-run is unchanged** from 2026-11-21: 168 rows, 113 present, 51 merge, 4 discard, 58 unmatched, 27
  `present` rows holding a file the central library lacks. No merge row's `match_kind` moved off `none`.
- **No merge row is held under another title.** Each merge row's title was set against every live central title by
  word overlap (words over three letters): the highest overlaps were 0.60, 0.50 and 0.42, and the six highest pairs
  were read by eye (terminal only) and are different works. The 0.50 pair (2796596 `E2ATD4L3` against the central
  standalone `JXD9K6KJ`, titled only by its file name) was settled by the files' first pages: different documents.
- **Every stored file is on disk with its recorded md5**, over the 51 merges, the 4 discards and the 27 file-lacking
  `present` rows. One merge, 2796596 `QA4TGP6A`, holds an HTML snapshot (`text/html`) beside its PDF: the driver
  uploads it as an imported file with its own type, so its bytes land and the triage reads it as held.
- **What `item_json()` drops** (decision 3), counted per row: no satellite item has a child note or an annotation,
  over the merges and every `present` row. Over the merges, discards and file-lacking `present` rows: 35 item tags and
  37 relations, and 4 linked URLs; over all 113 `present` rows: 15 tags, 6 relations, 10 linked URLs. Across the five
  libraries the tags are `eDNA` on 43 items and about a dozen single subject tags; every relation (75) is
  `owl:sameAs` to items of a group our Zotero does not hold; all 13 linked attachments are URLs (`linkMode` 3), none a
  linked file. Al: carry nothing more.
- **`F9AFFPEF`'s two PDFs** are the same work in two versions: `XM2JJHNK` the accepted manuscript (24 pages, its
  title in the PDF metadata) and `39VGGQEZ` a line-numbered submitted version (25 pages). Verdict of #126's kinds:
  keep one, `XM2JJHNK`; its `files` cell names it.
- **Group ownership** (Web API `groups/<id>`): the key's account owns 2796581; another Zotero user owns 2517476 (two
  members), so it can only be left; the key cannot read 2769586, 2796596 or 4573988 (404).

## Phase 4 verdicts, measured before the driver was written (2026-11-28)

Each file-lacking `present` row's satellite files were set against its central copy's: `pdftotext` (the Word files
through `textutil`), pages, words, and two similarities over the words (share of 5-word shingles in common over the
smaller set; difflib ratio on the first 3,000 words). Titles read in the terminal only.

- **Same document (12 rows: the reason becomes `same document: ...`).** Identical text (shingles 1.00, ratio 1.00):
  2F4NB3UZ, W29RL3H5, JBW4EK3H, JCEI3V83, MX2FFKM8. The central copy holds all the satellite's text and more (a cover
  page or appendices): 4HXEUIMQ (4 pages against 3, ratio 0.93), 54NS8XRP (10 against 9), S5LSQKBR (81 against 68,
  shingles 0.99), V54XUDRH (shingles 0.95, 23 against 24). The `part` row 9D8YUVWD: its unheld PDF is a near copy of
  the held one (shingles 0.99). QVS9MZ3G and UKZVACL9 are satellite scans with no text layer (77 and 29 pages) whose
  central copies (Raleigh et al. 1986; Bjornn and Reiser 1991, cited by 98 evidence rows) have text: `tesseract` on
  three pages of each finds 99 % of its words in the central text (trigrams 0.98 and 0.87).
- **A better copy, by `0275 replace` (3 rows).** 6CL2BA7Q: the satellite holds the typeset paper (Evans et al. 2017,
  CJFAS, 16 pages); the central copy holds the "Just-IN" accepted manuscript (42 pages). LDN2VVDC: both items are dated
  1991, the third edition's date; the satellite holds the 1990 third edition (DTIC AD-A275 026, 353 pages), the central
  copy the 1986 printing (323 pages). No evidence row cites the key, and the key is in no members file. XILGZYL7: the
  Word file; the satellite's is the later revision (608 words against 536, every line of the central's plus a passage
  on photo timestamps).
- **Upload (12 `none` rows).** The central copy holds no file. Two hold two PDFs of identical text and size (6NXW4DAQ,
  JR4N7733): one each is carried, the merges file saying why.

## Placements (2026-11-28)

`statistics/detection` holds 30 items and `Fisheries/methods/eDNA` 147; the detection merges go to the first, as #216
collects them. `Fisheries/Fish Passage` itself holds two reports; its `references` subcollection (89) holds the passage
literature, so the fish-passage merges go there. The two Kootenay reports were placed by the place names on their
first pages (Columbia; Elk, Fernie).

## The RETIRED guards, proved (2026-11-29, m1)

A harness (`retired_proof.py`, in the session's scratch space) loads the triage script, drops group 2517476 from
`db()`'s temporary copy of the database (never Zotero's files), sets `RETIRED`, writes a test copy of the triage
file and runs `--check`:

| case | result |
|---|---|
| listed retired, absent from the database | passes: its rows carried, the file current, "group 2517476: retired <date>" |
| listed retired, still in the database | refused |
| listed retired, absent, one row a hand `merge` | refused (not ready) |
| not listed, absent | refused, as before |
| listed retired, absent, a carried row's central key dead | passes with a warning naming the row |
| nothing listed, all present | unchanged: "ready to retire" |

The first run failed on the summary's sort: carried rows held `group_id` as text, live rows as an int; the carried
rows are now cast.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| A waiter on m1 for habitat_modelling2 to leave the database called `/opt/homebrew/bin/sqlite3`, which m1 does not have: every probe failed, read as "not yet", and the loop ran to its one-hour cap | Read the database through Python's sqlite3 (or the PATH's `sqlite3`); gate a waiter on a positive line its probe prints, and make a failed probe print something the loop stops on |
| `TypeError: '<' not supported between instances of 'int' and 'str'` in the triage summary with a group carried | Carried rows' `group_id` cast to int, as the live rows hold it |
| `0276` live: `upload of IHEYY9RK to CBDKDPST: auth-fail 500` (server 500 at the file authorization; the attachment item was already made) | The driver's refusal held; trashed the empty attachment and re-ran the row (`exists`) |
| Editing `task_plan.md` by `s.index("## Open decisions")` matched the heading's mention inside a paragraph and cut the decisions list | Restored from HEAD; anchor a heading edit on `\n## Heading\n` and assert it occurs once |
