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

## Errors Encountered

| Error | Resolution |
|-------|------------|
