# Review round 5 for #357 (2026-12-06)

## Checklist read

- code-check-python.md: in full (no Python changed in the diff; none of its rules applies).
- code-check.md: the mechanisms "One fact derived twice", "Verification that reads its own output", "A guard's scope, escape hatches, and remedies", "Serialization loses meaning silently" and "Written data outlives the fix", read from the index and the full-text headings.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: index only; no R, shell or spatial code changed.
- CLAUDE.md "One discipline: everything here is public" and feature-workflow.md "Public-repo text describes the package, and points nowhere private": applied to every tracked text the branch adds (review files and the 17 logs included).
- index, diff and changed files read from file

## The enumerated set (a), 97 units

Built by construction from `git diff da530db1...HEAD` and from `git log -p` of the round 1 to 4 fix commits, not from the earlier review files. origin/main has not moved past HEAD (`git fetch`, `HEAD..origin/main` empty).

| source | units |
|---|---|
| `data/zotero_attachment_verdicts.csv`, 20 new rows (`why` and `fields`) | 20 |
| `data/sockeye_kokanee_members.csv`, 4 changed note cells | 4 |
| `NEWS.md` bullet (one unit, nine claims), `scripts/README.md` 2 passages, `CLAUDE.md` sentence | 4 |
| findings.md: decision table 8, "Left separate" 1, "What each pair holds" 12, collections paragraph 1, scans table 7 and its 3 sentences, "What exploration found" bullets 6, "Phases 3 to 5, as run" bullets 9 | 47 |
| task_plan.md: "Decided at the gate" bullets and Answered bullets 16, phase checkboxes that state a fact 4 | 20 |
| progress.md, review-plan.md (claims about the plan, the resume block) | 2 |

Every sentence changed by the round 1 to 4 fixes is inside that set, and so is every quantifier (each, every, all, only, both, none, nowhere, no X) and number in it. Claims about GitHub issue state: #318's body (read now: it names the two merged captures, the three that stay and why, and RM99UAKK's 2023 citing report), #385 (exists, names move 33, its three keys and collections match the update log and `data/coho_members.csv`), #376 (open: rebuild `peace`), the six swap issues (one per citing repository: two Gottesfeld 2008, three Pearce, one moe2020StreamInventorya; all open), #357 open.

## Measured against the artifacts (b), the claims that hold

Probes, all read-only: Web API GETs (items, children with `includeTrashed`, `citationKey`, collections with their paths, relations, dates, abstracts, urls, tags) for all 20 verdict items, the five #318 catalogue items and the seven OCR attachments; the local database copy (`deletedItems`, the seven files under the storage folder); `rg -w` for every dropped and kept key over every checkout under the repos folder (Rmd, qmd, md, R, csv, yml and bib, classified text against bib) and over 22 shallow clones of the organisation's repositories that are not checked out here; `gh api search/code` and `search/issues`; the 17 logs; `pdftotext`, `pdfinfo` on the seven OCR files; `data/zotero_key_map.csv`; `gh repo list` for visibility.

- Key to item to type to date: every citation key in the verdict rows, decision table and members file equals the item's `citationKey` in the Web API.
- Ten dropped into eight kept, five by `merge-items` and five by `patch`; all ten are `deleted`, and in the local `deletedItems`; each kept item holds the union of collections and the `dc:replaces` its row says; the seven OCR attachments are live and the seven scans are `deleted`; md5s 9465ed5e, 01b2a69a, 64fd66a6, 4acf9edf, caac50a4, 58ac61fe agree with the attachments.
- Cited in text: `cosewic2017...` by the Fraser 2023 and 2025 reports and the template; the Gottesfeld 2008 key by two repositories (one on 8 lines); the Pearce dropped key by three (the Parsnip report is not checked out: found by code search and confirmed by clone); `moe2020StreamInventorya` by one; `moe2024StreamInventory` (RM99UAKK) by the Skeena 2023 report; the other dropped keys by no text, in any checkout or clone (they remain as `.bib` entries only). The kept Ericksen key is cited by one repository, the kept Site Card key by `research/field_gradient.md`.
- Store counts 49 to 56 and 505 to 511, 8 added each, the dropped attachments, three skipped scans, `changed` 2 and 138 (373 ok), both pushes "Manifest updated", `0270` dry run 35 members; the 138 changed items' dates fit "before this move" (only 26 items carry today's date); the push manifests' `head_sha` is a commit on the branch.
- The seven OCR files: words, pages and file types as the table and rows say; E26IZIB8 reads Sheet-3, Quesnel, Bowron, McKinley, Horsefly; DN8J55CI reads Sheet 2, Francois, Fraser, Nadina; the other three files of BMQQE8EM are a `.doc`, a `.zip` and an `.xls`.
- Key map: seven `fraser` harvest rows for the seven scan items, one `peace` row for A56NJA3Z's PDF, none for any attachment this move added.
- `do_merge_items` refuses a kept item with no stored PDF, as the README says; `0275` live 20 not done then none failed, no-op dry run 73 rows 0 not done, and each of the 20 rows' action matches its line in that log; `fields` is valid JSON in all rows; all rows have 7 fields; no CR, final newline present.
- (c) Public-repo discipline: no home path, host or machine name, credential path, port, or URL or `name#N` of a private repository in any added text or log. The only private-repository name in added text is a Zotero collection name (findings.md:31) that `scripts/README.md` already carried at the base commit (also in the round 1, 3 and 4 review files); the sibling checkout name in the resume block is a worktree directory, not a path. All 77 private repository names were matched against the added text and the 17 logs.
- (d) The 20 verdict rows parse and agree with `20261206_0275_357_noop.log` (73 rows, 0 not done).

## Findings

1. **[fragile]** `planning/active/findings.md:37`: "The dropped copies' collections that sit in a cred-built store's list: only MK6VKBZX's DQP29KU7 (`habitat_modelling`); the COSEWIC drop (6GXE6L6W) leaves `species/sockeye_kokanee` and `habitat_modelling` ...". The "only" is contradicted by the next clause and by the table above it: 6GXE6L6W's collection RFMHD7P5 (`species/sockeye_kokanee`) is in the build lists of both stores (`scripts/README.md`: `RFMHD7P5` in `habitat_modelling`'s list and the sole input of `sockeye_kokanee`), so two dropped copies' collections sit in a list, not one. The conclusion drawn (the two stores to update) is right; the quantifier is not.
   - **Rule:** code-check.md "One fact derived twice"

2. **[fragile]** `planning/active/findings.md:127` (and the plan line it was written from, `planning/active/task_plan.md:62`): "'kokanee spawning in the Nechako lakes' returns the Cluculz (BMQQE8EM) and Endako reports". The first query's rows (`scripts/logs/rag/20261206_0150_357_sockeye_kokanee_query.log`) hold one Endako-titled report (U8EU23NN, "Lake Origin of Endako River Kokanee Spawners") and one Fraser and Burns lakes comparison (UGGV6DIG), both in the store before this move; neither Endako report the move OCR'd (RRFVNTDV, 66P9S2H6) is among them. Only BMQQE8EM of the three named is a replaced scan, so the sentence reads as two retrieved reports where the log shows one that is Endako-titled and one that is an OCR result. The three query logs also carry no query text, so each result cannot be tied to its sentence from the logs alone. Fix: "returns the Cluculz report (BMQQE8EM) and the Endako lake-origin report", and name the three queries in the findings or the log.
   - **Rule:** code-check.md "Verification that reads its own output"

3. **[fragile]** `planning/active/findings.md:28`: "JPYFPKLT (references/Fish Passage)". The collection's path is Fisheries/Fish Passage/references (parent `Fish Passage`, child `references`); every other path in the same table is written parent first (`kootenay_lake/nutrient_restoration_program`). Reversed, the name points at a different collection.
   - **Rule:** code-check.md "One fact derived twice"

4. **[fragile]** `data/zotero_attachment_verdicts.csv:55` to `:59` and `planning/active/findings.md:9-14`: the Ericksen row records what the kept item does not carry (the abstract), but the five `merge-items` rows and the Pearce row are silent on the fields the dropped item holds and the kept item lacks, which `merge-items` and the `patch` route also leave behind. Measured (Web API, 2026-12-06): 6GXE6L6W holds an ISBN, an OCLC number in `extra`, a place and a url that BSV85PJ2 lacks; 8B9ZE8HK a different source url and `extra`; MK6VKBZX a different url (the Skeena salmon data page); A56NJA3Z `extra` "EcoCat reportId 58749; extent PINE" and the tags `EcoCat harvest` and `PINE`, the only record on the kept item's side of the EcoCat report id the key map joins by (`data/zotero_key_map.csv:340`); the Pearce dropped item a different title. The items are in the trash and recoverable, so nothing is lost for good, but the same class round 3 recorded for one abstract is unrecorded for these. Fix: one clause in each affected row's `why` ("not carried: ISBN, OCLC, place, url") or a sentence in findings.md that the `merge-items` route carries collections and `dc:replaces` only.
   - **Rule:** code-check.md "Written data outlives the fix"

5. **[fragile]** `planning/active/task_plan.md:69`: "[x] `NEWS.md`: add a development-version heading above 0.10.2". After the merge of origin/main, the release below the new heading is 0.10.3 (`NEWS.md:5`), so the ticked line names a version the file no longer has under it. Plan text, copied from the park without re-reading NEWS.md.
   - **Rule:** code-check.md "One fact derived twice"

## Not findings (checked and left)

- Items trashed by `merge-items` keep their children at `deleted = 0` (accepted); the owner's choices of kept key are chat decisions, not checkable here; the first no-op dry run (two rows not done) has no log of its own.
- `findings.md:106-110` ("What exploration found") says the seven scans and the dropped keys appear nowhere else in tracked files: dated 2026-12-05 against origin/main 366c9b8d, and since then the key map landed on main and names them (stated in the "Phases 3 to 5" harvest bullet).
- "Cited nowhere" for dropped keys that survive as `.bib` entries only (and in `data/zotero_key_map.csv` for A56NJA3Z): read as "cited in no text", the convention rounds 2 and 4 settled.
- The Gottesfeld row's "newer key" with the dropped item being the later by date: stated with its parenthesis and the owner's choice is not checkable.
- The private repository name inside the round 1, 3 and 4 review files and findings.md:31 is a Zotero collection name already public at the base commit.

index, diff and changed files read from file
