# Task: Backlog move 73: Duplicate central Zotero records, the groups no search store reads (#529)

**If we do it:** every group of central Zotero records that look like one work has been read and settled, so a citation
key names one record wherever our own documents allow it. **If we never do:** those keys go on naming whichever copy a
report happened to cite, some of them the copy without the file; no search store is affected.

Move 73 of `planning/backlog.md`: batch 92, issues #521 (67 groups with no verdict) and #482 (13 groups that still hold
more than one record, four of which can be settled here). One pull request.

## Decided at the gate

No plan gate ran in this pane. What follows was decided while planning, on 2026-12-25, as mechanism.

- **All 67 groups in one pull request.** By the citations in local checkouts, a floor, 32 groups have no cited copy, 29 have
  one and 6 have two or more, so most settle by reading two files. Nothing is split off.
- **Move 67's rules stand** (the owner's answers of 2026-12-24): a group whose copies our documents cite under two keys is
  left, and so is one whose records carry different EcoCat report ids. A copy no document cites still merges into a cited one
  of its group. A key in a bibliography file, a whole-library export, a data backup or a planning file, archived ones included,
  is not a citation.
- **The Richter and Kolmes group keeps `87KUWYF3`, and `4ICU2XDB` goes.** 77 evidence rows cite the kept key, no document cites
  the other, and the kept PDF reads as text (14,412 words; the other is a scan giving 352). No evidence row changes; one
  row of `data/habitat_modelling_members.csv` takes the kept key.
- **The inventory standard's group keeps `9CKC9KTU`**, whose key our reports cite; `PJKEP8P6` and `GGQI5PI7` go (all three hold
  the same PDF). This repository's two citations of the old key change: `research/kokanee_sockeye.md` and
  `vignettes/planning-method.Rmd`, with its `.bib` rewritten by script. The kept record is filed as a document under a
  committee's name, so it takes the fields `PJKEP8P6` holds, which match the PDF's title page: `itemType` report, `creators` (a
  JSON list) BC Fisheries Information Services Branch, `institution` Resources Inventory Committee, `date` 2001-04,
  `reportType` "Version 2.0" (a report has no version field). Its key does not change; the
  reports citing it print the corrected author at their next bibliography rebuild.
- **The Swales and Levings group keeps `YYK6JRBL`**, whose key our reports cite, and takes the PDF `WISRRBL2` from `DSV49VIG`.
  `DSV49VIG` and `JQ79N33U` go, `DSV49VIG`'s row first: until it has moved the PDF, the kept record holds none and the other row
  is refused. `DSV49VIG`'s two bare web links stay on it. Two members lists and three research files take the kept key.
- **`8YL29334` keeps the Fort St. James report** (its EcoCat id, and `peace` reads it). `ZBQX4NDZ` goes, and its note
  moves with the merge: `merge-items` moves any child the row names.
- **`TV74532E` merges into `JXHRU58C`**, the copy holding the saved page, by `patch` rows. The other three stay left: each is cited.
- **`3BQLPCSA` and `EMX8DUDZ` are kept in their groups.** Older `merge` and `keep` rows of the verdicts table look for their PDFs
  on those records and would fail, or upload a file again, were the PDFs moved.
- **A note or saved page only the copy to go holds is moved, never lost**: named on the `merge-items` row, or, beside `patch`
  rows, by a `relabel` row setting `parentItem`. Where the kept record holds its own saved page, the other stays on
  the trashed record.
- **`5F63ZQUX` is an unnamed lake's inventory, not Whittier Creek's.** Its title is set from its title page. `3H7AW369` holds
  the same lake PDF (`VWNBGD34`) beside the Whittier report; a `keep` row trashes that extra copy, so each report sits on its own
  record, one PDF each. `fraser` loses one repeated document.
- **`BD8JM2JR` and `GW7NM72E` are two papers, and `BD8JM2JR` holds the other's PDF** (found while planning). The verdict is
  `different`. Its own paper is looked for as an open copy and put in by a `replace` row; if there is none, the wrong file
  stays and `research/zotero_libraries.md` says so.
- **The listing script's scope becomes every group.** It changes first, so its first run lists the 67 and its last lists none.
- **Six stores are updated and pushed**: `habitat_modelling`, `sockeye_kokanee`, `bull_trout`, `bull_trout_grayling`,
  `coho` and `fraser` (with the key map and corpus tags). In `peace` and `temperature` only a record's
  fields change, no document, so they are not. None of the 67 groups touches a store.

## Open decisions

1. **Does #482 close with this move?** Nine of its groups stay double: seven because our documents cite two or more of
   their keys, two because the copies carry different EcoCat report ids. About six groups of #521 stay double for the
   first reason too, about 15 works in all; #521 closes either way.
   - (a) Recommended: close it. The 15 or so stay listed with their reasons in the verdict table, and nothing
     tracks them as open work. The issue can be reopened.
   - (b) keep it open for the nine. It then waits on reports being rebuilt with one key, and says so in its body.
   If not answered: it closes, as (a).
2. **May the live Zotero changes and the six store uploads run with nobody at the keyboard?** The last move's did, by your answer.
   - (a) Recommended: yes. Up to about 70 duplicate records go to the Zotero trash after a dry run and a trial on one group;
     they can be restored until the trash is emptied. Files and notes moved to the kept records, and the few fields
     corrected, would have to be put back by hand from the logs. Each store's previous copy is kept 30 days.
   - (b) no, wait for me. The build stops after the dry run, and nothing in Zotero or the stores changes until you say go.
   If not answered: the build stops after the dry run, as (b).

## Phase 1: Batch 92, the listing script and the citations (no live write)

- [ ] Before building: the backlog's members re-check for batch 92, as /planning-init step 4 gives it
- [ ] `data-raw/zotero_duplicate_groups.py`: every group is in scope, its header and messages say so, and the count of groups a
      store reads stays in its output. A `--table` option reads another copy of the verdict table, for the proof below. Run it:
      exit 1, naming exactly the 67 groups; kept as the failing case
- [ ] Search the organisation for all the live groups' citation keys and item keys: each local checkout's fetched default
      branch, and a shallow clone of each repository with no checkout, several at a time. Which report cites which key is kept
      outside this repository. Read each hit's file, so a bibliography, an export or a backup is not counted
- [ ] Confirm the choices above against that search, `4ICU2XDB`, `JQ79N33U`, `GGQI5PI7`, `TV74532E` and `ZBQX4NDZ` above all: a
      citation found in a document changes the group to `left`. `4ICU2XDB`'s key stands in one archived planning file, seen while
      planning and not a citation

## Phase 2: Batch 92, every group read and its rows written (no live write)

- [ ] Read each of the 67 groups, file against file: bytes, then pages, words and title page where the bytes differ. One verdict
      each in `data/zotero_duplicate_groups.csv`, no titles. Read closely first: `2RTLND8G` (three volumes), `AER4JWWP` (three
      dated editions), `5MDDIF4S` against `KVBB5YHK` and `WIM9WILI`, `6Z2BZSRJ`, `BVARNETS` and `88WPEGW9`
- [ ] The six groups with two cited copies in local checkouts are left unless the search says otherwise: `62KS7YAA`, `9BRJUBXK`,
      `D35EH4DI`, `DBWURY3B`, `IL6EMSKR` and `KMHYEB7N`. Their uncited copies still merge
- [ ] The kept record is the cited one, then the one holding the better PDF, then the one with the fuller fields. An EcoCat id only
      the copy to go carries (`RMAV8BL9`) is added to the kept record's `extra` first
- [ ] Verdict rows already in the table are edited, not added beside: the four `left` rows of #482 become `merge` rows; `TV74532E`'s
      becomes a `merge` row with `JXHRU58C` and a `left` row of the other three. The script accepts a leftover `left` row, so check
      for one by hand. The eight other `left` rows and `3H7AW369;5F63ZQUX`'s reason ("share one file") are re-read and made true
- [ ] `0275` rows, appended as text: `merge-items`, or `patch` pairs where no copy holds a PDF (18 groups), after reading what only
      the copy to go holds. A `patch` row sends only what it says, so it carries the kept record's whole `relations` and
      `collections`, read from the server first (`9BRJUBXK` holds a link that would be lost). The notes (11 of the 67 groups, and `9P23NPKU`) and saved pages moved as decided
- [ ] `0275` rows for `9CKC9KTU`'s fields, `5F63ZQUX`'s title, `3H7AW369`'s extra PDF and, where an open copy is found,
      `BD8JM2JR`'s own paper
- [ ] Triage table: a hand row, and any row of a retired library (`ADU8MC5Q`, `LLNEE3EQ`), naming a record to go is pointed at the
      kept one. A `script` row matched by, or reading `same` through, the bytes of a stored file being trashed, saved pages
      included, and by none on the kept record, becomes a hand `present` opening `same document:` (watch `CTZWH3RL`,
      `Y94PT2WG`, `9HNITKP6`, `C7Z6PS28`). `data/zotero_library_merges.csv` names no record of these groups and needs no change
- [ ] `0275 --dry-run` on the new rows, then on the whole table: every new row prints the change intended, every older row still
      reads done. No kept record is trashed by another row
- [ ] Commit. If decision 2 is (b) or unanswered, push the branch and stop here

## Phase 3: The live library writes

- [ ] Members re-check again; no other branch has changed the verdict, merges or triage tables since the dry run
- [ ] `0275` live on one group with a note, read back from the server (note, collections, `dc:replaces`), then on the rest. Logs in
      `scripts/logs/zotero/`
- [ ] Dry-run the whole verdicts table, not only the new rows: every row, old and new, reads done
- [ ] After Zotero syncs, records and files: every kept record has the citation key it had, `9CKC9KTU` included after its type
      changed, and the listing script exits 0
- [ ] Rerun `data-raw/zotero_library_triage.py`: 0 undecided, 0 `present` items not held, no new warning, and `--check` passes

## Phase 4: The cited keys, the evidence gate and the stores

- [ ] The kept keys in `research/coho_rearing.md`, `coho_smolts.md`, `coho_overwintering.md`, `kokanee_sockeye.md`,
      `data/coho_members.csv`, `data/bull_trout_members.csv`, `data/habitat_modelling_members.csv` and
      `vignettes/planning-method.Rmd`; then a search for every trashed key in tracked files outside the archives and logs
- [ ] `data-raw/vignette_bib.R`, committing `vignettes/planning-method.bib` alone; render the article and read the reference
- [ ] `0280` in full before any push, with the OCR cache copied in first: every quote verified
- [ ] Each of the six stores: pull the bucket's copy, `0150 ACTION=update` with its whole build list, and read every added
      and dropped document against the merges. Expected: `2QPHC2RX` replaced by `68IUJWG7` in `habitat_modelling` and
      `sockeye_kokanee`, `RTU4TMRG` dropped from `habitat_modelling`, `VWNBGD34` dropped from `fraser`, and no document changed in
      `coho`, `bull_trout` and `bull_trout_grayling`, where only the Swales and Levings PDF's record changes
- [ ] Query each store for its merged work: it comes back once, under the kept key
- [ ] `0150 ACTION=push CONFIRM=TRUE` once per store, reading each result; then `ACTION=check`: every document reads `ok` or,
      for a record this move edited, `changed`; none reads trashed, missing or gone
- [ ] `data-raw/store_key_map.R` and `0154` for `fraser`: each table loses the `VWNBGD34` row; the key map's `store_md5`
      changes on its other 319 rows, and nothing else does

## Phase 5: The record

- [ ] `research/zotero_libraries.md`: the counts over all 106 groups, the wrong file and wrong title found, and what stays
      double; its row in `research/README.md`
- [ ] `CLAUDE.md` and `scripts/README.md` where they say the script or the table covers only groups a store reads; `NEWS.md`
- [ ] The public sweep on the tree and the branch's commit messages
- [ ] Tick the plan boxes in #521 and #482. The pull request closes #529 and #521, and #482 by decision 1 (else its body says
      what it waits on)

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the script by exit 1 on the 67 before the verdicts, exit 0 after the merges, and exit 1 again through
`--table` on a copy without the `2RTLND8G;3A5VXPLL;9JVGFBKQ` row (a merged group's row would prove nothing: the group is gone); the merges by a dry run of the whole table in which every row reads done, and by the
citation keys of all the groups' records read before and after; the re-keyed quotes by `0280`; the stores by the drops and adds
read against the merges, a query each and `ACTION=check`; the article by its rendered reference.
