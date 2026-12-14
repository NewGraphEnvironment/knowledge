# Code-check round 4 of #382 (enumeration)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped), including
  "A guard's scope, escape hatches, and remedies" in full. The headings under `## Rules that stand alone`,
  `## Security` and `## Spreadsheets and PDFs` read by heading only (none names a tool or shape the diff adds beyond
  what round 3 read).
- code-check-r.md, code-check-shell.md, code-check-spatial.md: by heading only, from the index; the R headings on
  copying a live SQLite database with its `-wal`, read-back shape and `paste()` with a zero-length argument
  (store_key_map.R's empty `LISTED`) were the ones that name a shape in the diff; no shell or spatial code is added.
- index, diff and changed files read from file.

## Method

The candidate set is the 701 lines of `claims_added.txt` (688 added lines and 13 file headers). Each line stating a
checkable fact was checked against its artifact: the `scripts/logs/rag/20261207_*` logs, the merge-base and
per-commit copies of `data/zotero_key_map.csv`, `data/corpus_tags.csv` and the verdicts file, the code, the git log,
the local stores' md5s, `pdftotext`/`pdfinfo` on the Zotero storage files, 5-word shingles recomputed for the pairs
the records quote, GitHub (issue bodies and titles, the org's issue search, the public report repositories' contents
and commit history), and a read-only copy of `zotero.sqlite` with its `-wal` (and of the 2026-12-05 backup, opened
immutable). For each fact the diff changed, the tracked tree outside `planning/archive` and `scripts/logs` was
`git grep`ped for other copies.

## Findings

- **[bug]** planning/active/findings.md:193 and planning/active/task_plan.md:101-102 — "Each has a public report
  repository; none has a `CITATION.cff`" and "None of the five repositories carries a `CITATION.cff`, and the items'
  metadata was left as it was." Four of the five do: the 2021, 2022, 2023 and 2024 Peace report repositories
  (`fish_passage_parsnip_2021_reporting`, `fish_passage_peace_2022_reporting`, `..._2023_reporting`,
  `..._2024_reporting`, all public) each hold a `CITATION.cff` on `main`, added 2026-10-23 ("Add CITATION.cff so the
  report can be cited"), six weeks before this move; only the 2020 Parsnip repository has none. The false fact is the
  stated reason the "as carried out" note departs from the owner's decision 2(a) ("from its published PDF and
  CITATION.cff"). The departure is visible in the data: `CQXEXDQ8`'s title is "PEA-F22-F-3577-DCA Restoring Fish
  Passage in the Peace Region" and `K9GF8QAW`'s carries "- PEA-F23-F-3761-DCA", where the `CITATION.cff` titles are
  "Restoring Fish Passage in the Peace Region 2021" / "2022" (the reference convention keys a report by its public
  name, not its grant code). Whether to bring the four items' metadata to their `CITATION.cff` now, or record why
  not, is a decision; the record as written is wrong either way.
  - **Rule:** code-check.md, "The probe is broken before the world is" ("Fetch the authoritative copy of anything a
    claim rests on"; "Before believing an error, or an absence")

- **[fragile]** planning/active/findings.md:82-83 and planning/active/task_plan.md:55-57 — "`I2JGLSKW`'s key ... is
  not Better BibTeX's formula, so it was set by hand in Extra" and "whose key ... was set by hand in its Extra ...
  If it is kept, its `Citation Key:` line comes out of Extra". `I2JGLSKW` has no Extra field at all, in the current
  database copy and in the 2026-12-05 backup (fields: title, date, url, reportType, citationKey); the key sits in
  Zotero's native `citationKey` field. "Set by hand" is an inference that may hold (the verdict row's "hand-set key"
  says only that); "in Extra" does not. No data rests on it (the item was merged away), but the plan's "if kept"
  remedy (remove an Extra line) would have found nothing to remove.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" ("run the remedy yourself"; a
    justification "never measured" is a third state with no tell)

- **[fragile]** planning/active/task_plan.md — ticked boxes and Validation lines whose stated acceptance the run did
  not meet, with no "as run" note beside them (round 3 added notes to the Phase 2 boxes it found; these are the same
  class, one box over):
  - :143 (Phase 2 box) and :209-210 (Validation): "the `none` rows exactly the ones listed" / "only the listed `none`
    rows". The rerun's `none` rows gained `peace/FK5CABQ2.pdf`, which was not listed before the run
    (findings.md "Phase 2 after the merges" says so; the p2 map at `c5033e28` has three new `none` rows against the
    two listed).
  - :166-167 (Phase 4 box): "add a `data/peace_additions.csv` row for it, as decision 2(a) says" is ticked; no
    `peace_additions.csv` was written (task_plan.md:96-101's "as carried out" note, and the diff stat).
  - :173-175 (Phase 4 box): "the expected count is one document per live PDF of the members ... None without text".
    The build has 98 documents for 115 members each holding a live PDF (`0270` log: "pdf 115"); 17 members'
    PDFs were skipped as no text (peace_build.log, peace_compare.log). The outcome is recorded in findings.md and
    NEWS ("the 17 scans `peace` skips ... are #397"), not beside the box.
  - :42 (decision record): "report 58639's cited `hooft2014PrinceGeorge`". Phase 2's read, under the split this
    branch adopted (a `.bib` entry alone counts as uncited), found it "in three bibliographies and cited in no text,
    so 58639 has no cited copy" (findings.md:135); the Phase 2 box's note (:127-128) says so, the decision record
    does not.
  - :25-26 (decision record): "one `patch` row on the kept item (the union of collections and `dc:replaces` as a
    list ...)". Both rows written (`A3VR5X2P`, `THRY4WL3`) carry `dc:replaces` as a string, as move 33's single
    replace did (`42PRL6XM`); Zotero accepts either, but the record says otherwise.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (terminate by enumerating every claim;
    every copy of a changed fact); "Written data outlives the fix" (enumerate every artifact quoting a value that
    changed)

- **[fragile]** planning/active/task_plan.md:86-93 and data/zotero_attachment_verdicts.csv rows for `ENVRJ3DM` (x2),
  `F9V4WDAD` (x2) and `THRY4WL3` — the section is headed "Answered at the plan gate, 2026-12-06 (the owner, in #382's
  body)" and the cells say "the owner chose to keep the key current work cites in its text". #382's body records
  decision 1 as "keep the key current work cites, move the PDF onto it, file an issue in each repository citing a
  trashed key": no "in its text", no "whose text cites". The qualifier is this branch's `.bib`-versus-text split
  (findings.md:94-96), and it narrows who got a swap issue (repositories whose `.bib` alone holds a trashed key got
  none), so it is a mechanism decision attributed to the owner. Decision 2's restatement likewise adds "with the key
  Better BibTeX derives; a URL only where that report repository is public", absent from the body. Either the body
  is the short form of a fuller recorded answer (then cite that), or the qualifiers are the session's and should be
  said to be.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" ("Compression runs both ways ... treat
    any sentence that gained a quantifier ... as unsupported until the source is checked")

- **[fragile]** planning/active/findings.md:66-67 (Exploration) — "Copies with the same PDF md5: ... 14725 (three),
  ..., 59227, ..., 214." 214's third copy `HGLU4WNZ` holds a different document (`QLBT5RLP`, md5 `3fa82c09`, 25,663
  words, against `f15ebd11` on the other two), which findings.md's own Phase 2 read records ("Different documents of
  one report: 214"); and 59227's three copies all share `d1bb9442` but only 14725 is marked "(three)". Round 3's fix
  gave the 7296 bullet a correction note; this bullet, two lines up, has none.
  - **Rule:** code-check.md, "Written data outlives the fix"

No code defect found. `0275`'s docstring (lines 34-40, 50-51) now matches `do_merge_items`: the `done` test
(other trashed, collections and `dc:replaces` on `item`, nothing left to move), the pre- and post-move PDF checks,
and the three printed lists. No home path, host or machine label, client identifier or private repository name in
the added lines (the logs write home as `~`; the `M4MDENDH` key and the FWCP project codes, already in main's
tracked data, are accepted; the private swap-issue repository is named only in words).

## Enumeration

Verdicts: H holds, F does not hold (above), U unverified (no artifact here either way).

| file | candidate lines | checkable facts | checked | verdict |
|---|---|---|---|---|
| CLAUDE.md | 12 | 9 | 9 | H (fraser the one non-cred store, per the bucket manifest round 3 read and the push logs; pine/peace collections under Fisheries; four of five New Graph items hold their repository's PDF; `changed` until rebuild) |
| NEWS.md | 2 | 12 | 12 | H (36 into 29; 283 to 272; no fraser `ambiguous`; 0153 0 ambiguous; pine 5, peace 98, none without text; key map fraser alone; three swap issues found by org issue search; #397's title) |
| data-raw/README.md | 3 | 3 | 3 | H |
| data-raw/store_key_map.R | 12 | 8 | 8 | H (`stores`, empty `LISTED`, fraser/0.pdf dropped as a twin, #374/#375/#376 titles) |
| data/peace_members.csv | 116 | 115 rows + 8 notes | all | H (every old peace file named once, each translated through the merges and `A56NJA3Z` -> `JSDILMU2` to its row's key, the five `none` rows to the New Graph items; 115 members in `TU9SEDAI`; uploads and replace per 0270 and 0275 logs) |
| data/pine_members.csv | 6 | 5 | 5 | H (old pine listed rows; `WVTFGPUT` merged into `DWW6U2TF`; Tredger OCR 48 pp, 5,632 words) |
| data/zotero_attachment_verdicts.csv | 42 | 42 rows, ~150 phrases | all | H (kept/dropped citation keys, deletions, report ids in Extra or url, 20 md5 pairs, no-PDF copies, named and moved attachments' parents, collection phrases, two shingle-1.0 pairs recomputed, Extra patches, patch relations; "1 word from pdftotext" matches the file's earlier rows' counter, though `wc -w` reads 0) |
| planning/active/findings.md | 186 | ~120 | ~105 | F x3 (lines 82-83, 193, 66-67); U: the 1,067-entry bibliography, the Jaccard 0.7 title search, the site prints' 3 and 83 pages, citation dates in other repositories; rest H (7296's four titles and 1.4/1.0 % shingles, 214's 25,663/1,432 words, 52264/52313 0.25-0.47 %, the kept-items list = verdicts, cred-built stores holding a copy, 109/208 and 140/511 `changed`, update 0 added 0 dropped and local md5s = bucket `23594d79`/`5f0e1741`, map rerun diff (11 gone, 10 ambiguous joined, 6 harvest moved, 3 new `none`), corpus 11 rows, compare log numbers (89 of 100, median 0.903, 0.66-0.87, 0.92), 117 docs/115 items, 139-page PDF dated August 30, 2020, swap issues) |
| planning/active/progress.md | 45 | ~30 | ~28 | H; U: `members_check.sh` output and the verified reconnect (no log); whole-file dry run 115 rows all `done` with 27 replace rows incl. the two new |
| planning/active/task_plan.md | 194 | ~90 | ~85 | F (lines 25-26, 42, 55-57, 86-93, 101-102, 143, 166-167, 173-175, 209-210); rest H or plan text with an "as run" note beside it |
| scripts/0150-store.R | 8 | 5 | 5 | H (`TU9SEDAI`; fraser's origins all outside `storage/`) |
| scripts/0275-zotero-attachments-tidy.py | 47 | 12 | 12 | H (docstring and comments against the code paths) |
| scripts/README.md | 15 | 10 | 10 | H (`M4MDENDH`, `TU9SEDAI`, five reports, the 0275 paragraph) |
| headers | 13 | 0 | - | - |
| **total** | **701** | **~470** | **~450** | **5 findings (1 bug, 4 fragile); no code defect** |

Copies of changed facts elsewhere in the tracked tree (`git grep` for "fraser, pine", "pine and peace", "three
stores", `peace.duckdb`, `pine.duckdb`, key-named, `zotero_key_map`, `store_key_map`, `STORE=peace|pine`, and
`git grep -w` for 15 of the trashed keys, the ones a committed document plausibly cites; round 3 grepped all 36): only `data/pine/context_pine.md` (a dated draft
pointing at `peace`, which still holds those reports) and `planning/backlog.md` (the move's own entry, ticked after
the merge); no trashed key is cited outside the verdicts and planning. H.

## Triage (the session, 2026-12-07)

- `CITATION.cff`: confirmed on GitHub for the four Peace repositories (the plan's read had used local checkouts
  behind origin). The false sentences fixed in task_plan.md and findings.md; aligning the four items' metadata with
  their `CITATION.cff` is the owner's call, recorded as open decision 3 in task_plan.md, not acted on.
- `I2JGLSKW`'s key: the records now say its `citationKey` field, not Extra.
- The plan's ticked boxes and Validation lines named (`none` rows, the additions file, the document count, the
  58639 citation, `dc:replaces` as a list) carry "as run" notes.
- Decision 1 and 2: the owner's lines quoted as written in #382's body, and the "in its text" reading stated as this
  plan's; the five verdict `why` cells say "read here as cited in a document's text" (an unrelated row's quoting, churned by
  the rewrite, restored).
- findings.md's Exploration md5 list corrected (214's third copy, 59227's three).
