# Code-check round 3 of #407 (read-only review of the branch diff)

## Checklist read

- `code-check-python.md`: in full (11,641 bytes).
- `code-check.md`: the prose of every H3 under `## Mechanisms` read (14 headings, table rows skipped; "A guard that fails toward pass", "A proxy is not the property", "A guard's scope, escape hatches, and remedies", "Zero-length, empty, and unset are three different things" and "One fact derived twice" read closely, the other nine skimmed by heading and first paragraph). The `## Rules that stand alone` and `## Security` sections were not read beyond their headings (about 30 headings), none of which names a shape this diff uses.
- `code-check-shell.md`: not read (no shell in the diff; about 180 KB, 0 headings read).
- `code-check-r.md`, `code-check-spatial.md`: skipped as instructed (no R, no spatial code).
- Ran `python3 data-raw/zotero_upload_check.py` (offline, in-memory fake): 49 of 49 pass. Compiled `scripts/0153-reports-to-zotero.py` under the system Python 3.9.6 (the f-strings at the top-up summary parse there).

## Findings

## Clean

No issues found in round 3. Reproduced nothing that writes to the wrong parent, duplicates a held file, re-attaches a trashed copy or trashes a non-empty attachment. Details of what was checked are in the Mechanism section; the caveats there are observations, none of them a defect that can fail or lose data on the planned live pass.

## Mechanism

**What produced rounds 1 and 2.** An attachment's (or a document's) state was inferred from one proxy field where several real states share that field value. R1: HTTP error class as "not served" (403/404/410, 416, 429/5xx are different states); `md5` absent as "no copy" (an empty failed-upload residue and a trashed copy that held a file are different states); `--codes`/`--reports` each as the visit set. R2: `md5` absent as "empty imported file" (a linked URL also has no md5). Same family as code-check.md "A proxy is not the property" (a field that is correlated with the property, not equivalent to it). The remedy each time was to name the state the code needs (held a file, imported kind, trashed-with-file, status class) and test that, not its usual correlate.

**Every read of each field in the diff, and whether it names the state it needs**

`md5`
- `collection_reports` (line 293) `held.add` on a live attachment with `md5`: "parent holds a stored file". Right property; trashed children are skipped by the `deleted` test above it. Covered.
- `collection_reports` `kids` (296-297) and `top_up` `listed` (773): names of live attachments with an md5, used only as an early-out; a stale or short listing falls through to the fresh `child_files` read, never to a wrong skip. Covered (fails toward the fresh read).
- `child_files` (502, 504): trashed with md5 = a trashed copy that held a file (`trashed`); live with md5 = `held`; live without md5 and imported kind = `empty`; trashed without md5 = failed-upload residue, dropped; live without md5 and a link = neither. Every combination of {deleted, md5, linkMode} has a branch. Covered.
- `attach` (349) `held_md5` by content for a live held file under another name; updated on `uploaded`/`exists` (353). Covered. Not covered, by design: bytes held only by a trashed copy under a different name (names compare for trashed, bytes only for live). Needs an owner who trashed a file and then a differently named EcoCat document with identical bytes; low.
- `trash(empty_only=True)` (373) re-reads md5 at the moment of the trash, so the cleanup acts on a fresh read, not the earlier `empty` read. Covered.
- `upload` / `_stored_md5` (pre-existing, unchanged): compared with the bytes' md5, settled-versus-unsettled already modelled.

`deleted`
- `collection_reports` (290): trashed items skipped for both parents and children. `child_files` (501): read with `includeTrashed=1`. `trash()` (371): already-trashed read as trashed. Covered.

`linkMode`
- Only `child_files` (506) reads it; restricted to `imported_file`/`imported_url`. A missing `linkMode` falls to "not empty", which is the safe direction (nothing trashed). `collection_reports` does not read it (a held file is `md5`, which a link cannot carry). Covered.

`filename` / `title`
- `collection_reports` 297 and `child_files` 500 both take the set of both fields, so a name is held when either carries it; `held` and `empty` and `trashed` all use that same set. Covered. Caveat: a hand-edited title equal to a missing file's name suppresses that file (conservative, never a wrong write).

**Every place a name is compared:** `top_up_report` 661 (`listed`, early-out), 669 (`held`), 676 (`trashed`), 697 (`empty`), `file_report` 538 and 565 (re-file path, live children only: unchanged semantics). All four use `doc_name()`, the one function that built the name the first filing used, so the two sides share a producer. Not covered, accepted: `urls` is a dict keyed by `doc_name()`, so two document URLs on one page that cut or unquote to the same name keep only the later one with no line printed (the first filing would have attached both under one name). Case and Unicode-normalisation differences between EcoCat's name and a stored name are not folded; the live md5 check (`held-as-`) is the backstop, the dry run cannot see it (accepted tradeoff already).

**Every HTTP status handled**
- `probe_size`: 206 reads Content-Range total (`*` or absent = -1), 200 reads Content-Length (absent = -1), 416 = 0, 403/404/410 = `None` (dead), anything else raises and `classify` reads `unreachable`. Covered, and `-1` goes to `ok`, where `attach()` re-checks the size after the download.
- Not distinguishable, noted: 403 is read as "not served" with no status in the log line (`dead`), so a throttle or WAF 403 on a document would print the same as a 404. The page fetch uses the same user agent, so a blanket block would fail the page read first, and a second dry run shows the same file again; nothing is written on that reading, so the cost is a missed file, not a wrong one.
- `api()` retries 429/503 with `Retry-After`; `child_files`, `trash`, `_stored_md5` treat any other non-200 as "unread" and fail safe (`children-read-fail`, `get-<n>`, `UNREAD, left`). Covered.
- `attach` -> `fetch` failures: `fetch-fail(<code>)`, never raises. Covered.

**One fact derived twice (code-check.md "One fact derived twice").** The extension list lives in `DOC_RE`, `DATA_EXT`, `ecocat_links_check.py`'s `LISTED` and `AFTER_EXT`, and the docs. They agree now (`.xlsm` in all four; README and docstring prose match). `data_docs()` derives the top-up's data files from `select_docs()` rather than a fourth copy, and the case list (aq) pins that on a page listing every extension. `OLD_RE` in the check script deliberately stays the pre-#399 pattern. No defect.

**Empty/unset states (code-check.md "Zero-length, empty, and unset").** Absent filename/title, absent md5, absent `linkMode`, an empty `urls`, an empty `ids` for a code (`COTR:` visits nothing) and `size == -1` each take a defined branch; none folds into a data-writing branch.

**Why I stopped here.** The three axes the mechanism reaches (field read, name comparison, status handled) were enumerated above from the code and from the 49-case fake, with no unhandled combination found. The residue named (urls dict collision, bytes of a trashed copy under another name, 403 versus 404 in the log) each produces a missed file or a duplicate-free skip, never a write to a wrong parent, a duplicate, or a trash of a held or linked attachment.

index, diff and changed files read from file
