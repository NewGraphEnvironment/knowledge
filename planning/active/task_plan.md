# Task: 0153: attach the .xlsx and .docx files that already-filed reports are missing (#407)

If we do it: the EcoCat reports already filed in the group library gain the `.xlsx` workbooks (and any `.docx` or `.xlsm` file) that `0153` could not attach before #399, so the FPCI form spreadsheets that carry per-site "no fish captured" comments are there. If we never do: a filed report keeps only what its first run attached, because a re-run skips it.

## Problem

Until #399, `0153`'s `DOC_RE` read an `.xlsx` href as `.xls` and requested a name EcoCat does not serve (measured 2026-12-12 on the 219 reports the FISS manifests link to: 57 URLs, 56 `.xlsx` and one `.xls` with a mid-name extension, each answers 206 under its real name and 404 under the cut one). Every such file was a `fetch-fail` in the report's status line.

`sort_reports()` puts a report whose parent holds any stored file in `filed`, and the main loop never visits it, so a re-run of `0153` after #399 reaches only new reports and ones with no stored file. A report whose main PDF uploaded while its workbook failed is never revisited.

How many filed reports lack a file is not measured: #399's count is of the pages the manifests link to, not of what the library holds.

(Backlog move 45 carries this issue as its own one-issue umbrella; its entry is "64. Already-filed reports get their missing data files" in `planning/backlog.md`.)

## Decided at the gate

No plan gate in this pane: parked for the coordinator's plan gate (drafted 2026-12-13, then revised by the Plan review in `review-plan.md`). Decided in the draft, as mechanism:

- **One mode of `0153`, not a new script.** `--top-up` visits the *filed* set (one parent holding a stored file), which `sort_reports()` sets aside today. For each report it reads the EcoCat page, applies `select_docs()`, keeps the data files only (`DATA_EXT`, the extension scope being decision 3), drops every name a live attachment holding a stored file already carries, and attaches the rest with `attach()`, so size cap, tiny-file and fetch-fail handling are a first filing's. `--dry-run` with it is the count and writes nothing.
- **The target set is the library, not a store.** `ids_from_store()` reads only `CODE__<id>.pdf` origins, which is about 260 of the 405 documents in `fraser`, `peace` and `pine` and almost none of `peace`'s; the issue is about reports already filed. So `--top-up` takes its reports from `collection_reports()` for each collection `COLLECTIONS` names (every parent carrying one report id), needs neither `--from-store` nor `--reports`, and takes `--codes` to narrow. A parent carrying two or more report ids is printed and counted apart, never topped up, so one report's workbook cannot land on another's parent. Reports that read `new` in a collection (filed under another group, or in a subcollection) are counted and printed, not filed.
- **Data files only; no PDF is attached by a top-up**, and `--all-docs` with `--top-up` is refused. A filed report's PDFs were chosen at its first filing, and `0275` and the twice-filed merges trashed some on purpose. The attachments are spreadsheets and documents, which no store ingests (`0150` reads only `application/pdf`).
- **A name is held by name or by bytes.** `live_children()` also keeps each held attachment's `md5`; after the fetch and before `upload()`, a file whose md5 a live attachment of the parent already holds under another name is skipped as `held-as-<name>` (as `0276`'s `held()` does), so a copy a merge uploaded under a satellite's name is not doubled. The dry run cannot see bytes, so its "missing" counts names, and the live log's `held-as-` lines say how many were already there.
- **Size is probed, not downloaded, in the dry run.** A `bytes=0-0` Range request (EcoCat answers 206) reads the total from `Content-Range`: a file over `MAX_MB` is counted apart and never downloaded by a live top-up either, and the count reports the added storage. A document the probe cannot reach (404) is counted as dead.
- **Pages are read politely and once.** A pause between pages, one retry, one fetch per report id even when two collections carry it, and the ids of every page that failed printed, so `--reports` re-runs only them. A page that cannot be read, or lists no documents, is counted apart, never as a report with nothing missing.
- **A trashed copy is read, not assumed.** The children read also takes trashed children (`includeTrashed`), and the dry run counts apart the missing names that have a trashed copy (decision 4 says what the live pass does with them).
- **The dry run takes held names from the collection listing** (it already returns each live child's filename, title and md5); the live pass reads the parent's children again just before attaching, as a re-file does.
- **The count and the live pass write logs** under `scripts/logs/zotero/` (a new directory, tracked): `<date>_0153_top_up_count.txt` and `<date>_0153_top_up_live.txt`.
- **The check after the live pass** is that a second dry run's missing set equals the set the live log reports as not attached (`skip-<n>MB`, `tiny/failed`, `fetch-fail`, `held-as-`), each named in the log; it is not "nothing missing".

## Open decisions

1. Does the live pass run in this move, or wait? It writes to the shared group library.
   a. Run it in this move, after the count and a dry run have been read, in a sitting with the owner's word (recommended: the count says how many files and how many bytes it adds, and the owner reads that first).
   b. Stop at the count and the dry run; the live pass waits for a later word, and #407 stays open.
2. Does `.xlsm` join the extensions `0153` reads? Report 49120 lists `Lethal_fish_sampling_FJ12-77784_1444087387028_4086859039.xlsm`, which `DOC_RE` does not match today. The count lists every extension the pages carry that `DOC_RE` does not read, so the answer can rest on it.
   a. Yes: add it to `DOC_RE` and `DATA_EXT`, and to `data-raw/ecocat_links_check.py`'s `LISTED` and `AFTER_EXT` (recommended: a macro-enabled workbook is the same data file; EcoCat serves it under its own name).
   b. No: leave it out, say so in `scripts/README.md`.
3. Which data files does the top-up add? The issue names `.xlsx` and `.docx`; `DATA_EXT` also holds `xls zip csv doc`, which read correctly before #399 and are missing from a filed report only when skipped (over `MAX_MB`, under 512 bytes, a dead link).
   a. Every `DATA_EXT` extension, the size probe keeping over-cap files out (recommended: one rule for what a report's data files are, and the count shows how many of each).
   b. Only `.xlsx`, `.docx` and a mid-name `.xls`, the files #399 freed.
4. What does the live pass do with a data file whose name has a trashed copy? A failed upload trashes its attachment (`upload()`), and an owner may have trashed one on purpose; the two look alike.
   a. Skip them and list them in the log, so nothing trashed on purpose returns (recommended: the count says how many there are; they are attached by hand or by a later word).
   b. Attach them again like any other missing name.

## Phase 1: tests first, on the fake of the group library

`data-raw/zotero_upload_check.py` holds the fake and the cases. Its `report_page` is stubbed to two documents and `Fake.fetch` always serves a body over 512 bytes, so first extend it: a per-report document table, per-URL responses (tiny, 404, a size above `z.MAX_MB`, a Range total), a page that raises, and a way to catch `SystemExit`. Then add cases that fail until Phase 2 lands.

- [ ] The fake's extensions above, and the case list in its docstring updated per case
- [ ] A filed report whose page lists a workbook its parent lacks: the workbook is attached to the existing parent, no new item, the PDF untouched
- [ ] A name a live attachment with a stored file already carries (by filename or by title) is not attached again; a trashed attachment of that name does not count as held and is counted apart
- [ ] A file whose md5 a live attachment holds under another name is skipped as `held-as-<name>`
- [ ] A live empty attachment of a missing file's name is trashed once the file lands (the re-file's rule, `empty_only`)
- [ ] A PDF the page lists that the parent lacks is not attached; `--all-docs --top-up` exits
- [ ] A file over `MAX_MB` (by the probe), a document under 512 bytes and one EcoCat does not serve are not attached, show in the status line, and are not downloaded in full when over the cap
- [ ] A parent carrying two report ids, an ambiguous report, a `new` report and a re-file report are skipped and printed, and a top-up files no new item
- [ ] A page that fails or lists no documents is counted apart and its id printed; a report id read from two collections is fetched once
- [ ] `--dry-run` writes nothing (the fake records no POST, PATCH or upload) and prints per collection the reports visited, with documents listed, held, missing, trashed-copy, over-cap and dead counts
- [ ] The count agrees with `select_docs()` on a page listing every extension, `.xlsm` in or out as decision 2 says
- [ ] `--top-up` with no `--from-store` and no `--reports` visits the collections; `--codes` narrows; the `filed N report(s)` line means reports topped up

## Phase 2: the `--top-up` mode in `scripts/0153-reports-to-zotero.py`

- [ ] One function returns a report's missing data files from its page and the parent's children (names, md5s, trashed names), shared by the dry run and the live pass, whose pre-attach read is `file_report`'s existing re-file read
- [ ] `live_children()` keeps md5s and, on request, trashed names; the main block's argument checks, the pause, the retry, the page cache and the printed failed ids
- [ ] Decision 2 (`.xlsm` in `DOC_RE` and `DATA_EXT`, and `ecocat_links_check.py`'s new-pattern lists `LISTED` and `AFTER_EXT`) and decision 3 (the extension set), as decided
- [ ] The Phase 1 cases pass; `data-raw/zotero_upload_check.py` and `data-raw/ecocat_links_check.py` still pass their earlier cases
- [ ] `/code-check` on the diff

## Phase 3: the count

- [ ] `python3 scripts/0153-reports-to-zotero.py --top-up --dry-run` over the nine collections, read-only (the key only reads), network
- [ ] The log is written to `scripts/logs/zotero/` and committed: reports visited, reports with at least one missing data file, files missing by extension, bytes they add, over-cap, dead and tiny, missing names with a trashed copy, reports skipped (`new`, ambiguous, several ids), pages that failed or list nothing (with ids), and every extension the pages carry that `DOC_RE` does not read
- [ ] The result goes to the issue body and, in words, to the owner at the live pass's gate (the number the issue lacks: how many filed reports lack a file)

## Phase 4: the live pass (only on the owner's word, decision 1)

- [ ] A dry run on the live library the same day, read against the count
- [ ] `--top-up` live, one collection first, then the rest; the log is written to `scripts/logs/zotero/` and committed, naming each file not attached and why; any attachment the pass leaves `UNSETTLED` or `UNREAD` is listed (`0276` refuses an item holding one)
- [ ] A second dry run's missing set equals the live log's not-attached set, each named
- [ ] No store action: spreadsheets and documents are not ingested, so move 36's rebuild counts the same documents whichever lands first

## Phase 5: the docs

- [ ] `scripts/README.md`'s `0153` section (what `--top-up` does and does not; the extension lists if `.xlsm` joins) and `CLAUDE.md`'s lines on what `0153` attaches; moves 25 to 28, 35 and 36 also edit these two files, so whichever merges second merges `main` in
- [ ] `0153`'s header docstring and policy comment (the filed set, the dry-run output, INPUT, the extension lists), and the docstrings of `data-raw/zotero_upload_check.py` and `data-raw/ecocat_links_check.py`
- [ ] `planning/backlog.md` move 45 and batch 64: the checkbox and the state cell
- [ ] The issue body edited to say what ran and what it found

## Owed at the end (reported, done after merge)

- [ ] If decision 1 is "wait": run Phase 4 in a later sitting and mark #407 done by hand once the second dry run's missing set equals the live log's not-attached set

## Validation

- [ ] Tests pass (`python3 data-raw/zotero_upload_check.py`, `python3 data-raw/ecocat_links_check.py` with network)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the fake's cases (Phase 1) fail before Phase 2 and pass after; the count (Phase 3) is read from the live library by the dry run, which writes nothing; the live pass (Phase 4) is proved by a second dry run whose missing set is exactly the files the log names as not attached.
