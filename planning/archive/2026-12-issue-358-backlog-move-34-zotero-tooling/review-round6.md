# Code-check round 6 of #358: enumeration of the check's case claims

## Checklist read

Read: `data-raw/zotero_upload_check.py` in full at HEAD 55a04879 (module docstring, `Fake` and its routes, every
case function, `CASES`, the runner); `scripts/0153-reports-to-zotero.py` lines 100-553 (`select_docs`, `api`,
`report_page`, `RID_RE`, `collection_reports`, `sort_reports`, `attach`, `trash`, `_stored_md5`, `_send`, `upload`,
`doc_name`, `live_children`, `file_report`, `__main__`) and its `DOC_RE`; `scripts/0270-habitat-collection-build.py`
lines 230-460 (`get_json`, `pdf_children`, `has_pdf`, `clear_empty`, `ensure`, `plain`, `crossref_item`) and its load
of 0153 (lines 56-58). Ran `python3 data-raw/zotero_upload_check.py`: **31 of 31 passed**. Ran two mutations in a
detached scratch worktree (removed after; the checkout was not touched): (1) 0153's `file_report` trashes each empty
attachment of a document's name before attaching, unconditionally, instead of after the upload lands: 31 of 31 still
pass; (2) 0270's `pdf_children` drops its `deleted` skip: 31 of 31 still pass. Rule index from
`ck4/index`; index, diff and changed files read from file.

## Enumeration

### (1) CASES entries (tag and label)

| tag | label | verdict | evidence |
|---|---|---|---|
| a | 4xx at file authorization | holds | `auth: 403` -> `_send` returns `auth-fail 403` (stage authorize, 4xx so settled) -> trash; asserts non-success, one attachment, deleted, "trashed" in status |
| b | S3 HTTPError | holds | `s3: http` -> `s3-403`, stage s3 -> trash; same four asserts |
| c | registration refused with a 4xx | holds | `register: 400` -> `register-400`, 4xx -> trash; same asserts |
| d | S3 URLError | holds | URLError escapes `_send` to `upload`'s except -> `error URLError`, stage s3 -> trash; same asserts |
| e | registration 412 after a landed try | holds | fake sets md5 and returns 412; read-back holds md5 -> `uploaded`; asserts `uploaded` and attachment live |
| f | an earlier empty attachment is cleared | holds | ensure uploads, re-reads, `clear_empty` trashes the empty one; asserts one live PDF with md5, empty deleted, step named; second item (stored + empty) cleared too |
| g | a trashed PDF is not present | holds | `has_pdf` False asserted (see note 1) |
| h | dry run writes nothing, names the trash | holds | `ensure(dry=True)` on both shapes; asserts `fake.writes` empty and both `would trash empty <key>` steps |
| i | a failed trash is TRASH-FAIL | holds | `patch: 500`: upload status carries `TRASH-FAIL`; ensure step `TRASH-FAIL <key>`; both asserted |
| j | CrossRef container-title entity | holds | `&amp;` decoded by `plain()`; asserted equal |
| k | an empty attachment of another name is kept | holds | `supplement.pdf` enters `empty` but matches no stored name; asserts live and no trash step |
| l | a recent empty attachment is kept | holds | `RECENT` < `EMPTY_AGE`, never enters `empty`; asserts live, no trash step |
| m | an empty attachment titled unlike its file is kept | holds | title != filename, never enters `empty`; same asserts |
| n | a failed read-back leaves the attachment | holds | first GET of the attachment is the read-back, served 500 -> `UNREAD, left`; asserts UNREAD and live |
| o | the trash refuses an attachment holding the bytes | holds | read-back sees no md5, trash's own read (GET 2) sees it -> `holds <md5>` -> `uploaded`; asserts `uploaded`, live |
| p | a 502 at registration leaves the attachment | holds | `register-502`, not 4xx -> UNSETTLED; asserts UNSETTLED and live |
| q | a dropped registration leaves the attachment | holds | fake raises at registration -> `error ConnectionResetError`, stage register -> UNSETTLED; asserted |
| r | a 502 at authorization leaves the attachment | holds | `auth-fail 502`, stage authorize -> UNSETTLED; asserted |
| s | a dropped authorization leaves the attachment | holds | raise at authorization, stage authorize -> UNSETTLED; asserted |
| t | an empty attachment a file lands on is kept | holds | `fill` lands md5 at the trash's own GET (the children listing is another route) -> `kept <key>: holds a file now`; asserts live and step |
| u | a parent whose only child is trashed is re-filed onto itself | holds | listing omits the trashed child -> not held -> refile onto the parent; asserts the only report item is the parent and both documents live with md5 |
| v | a parent holding a file is skipped | holds | live child with md5 -> filed; asserts no writes |
| w | a parent holding only an empty attachment is re-filed, the empty one trashed | holds | asserts one report item, empty deleted, both documents live with md5 |
| x | a report id on two parents writes nothing and is printed | holds | ambiguous; asserts no writes and a line naming 103 and both keys |
| y | 'EcoCat reportId NNNN; extent X' reads as filed | holds | `RID_RE` reads `reportId 104`; a miss would make 104 new and write, so "no writes" discriminates |
| z | a child carrying reportId text is not a parent | holds | listing skips children; 105 is new and gets its own report item; reading the child as a parent would give 0 report items for 105, failing `len(made) == 1` |
| aa | a file that landed since the listing is not attached again | holds | `after_listing` adds report_107.pdf after the listing; `live_children` holds it; asserts only `data_107.xls` created |
| ab | a listing over 100 items is read to its last page | holds | 300 rows; 1149's rows are 298-299 on the third page; a short read makes 1149 new and writes; asserts no writes |
| ac | a dry run prints the new, re-file and ambiguous sets with parent keys and writes nothing | holds | asserts no writes, `re-file 110 onto <key>`, a line with 111 and both keys, a line with `new` and 112 (the header line carries no 112) |
| ad | a '#' in a document's name is percent-encoded | holds | real `report_page` on a stubbed page; asserts exact URL with `%23`, no fragment, `doc_name` round trip |
| ae | a parent one listing misses gets no second parent | holds | `hide_once` empties the first listing; second listing finds the parent; asserts the only report item for 113 is the parent |

### (2) Module docstring "Cases:" entries

| entry | verdict | evidence |
|---|---|---|
| (a)-(d) | holds | each status non-success and the created attachment trashed, all asserted |
| (e) | holds | `uploaded`, created attachment live (the only one) |
| (f) | holds | exactly one live PDF attachment with md5 asserted |
| (g) | holds | see note 1 |
| (h) | holds | no writes; the attachment it would trash named for both shapes |
| (i) | holds | upper-case `TRASH-FAIL` asserted in `upload()` status and in `ensure()` steps |
| (j) | holds | |
| (k), (l), (m) | holds | each reaches the keep for the reason given (no name match; under EMPTY_AGE; title unlike file name) |
| (n) | holds | UNREAD asserted; the only attachment live |
| (o) | holds | the md5 lands between read-back (GET 1) and trash read (GET 2); `uploaded` asserted |
| (p), (q) | holds | UNSETTLED asserted for 5xx and dropped registration |
| (r), (s) | holds | same at authorization |
| (t) | holds | |
| (u) | holds | "with no new parent" asserted by `reports_filed == [par]` |
| (v) | holds | |
| (w) | **wrong (partly)** | "the empty one trashed **once the file of its name lands**": no assertion pins the condition; finding 1 |
| (x) | holds | |
| (y) | holds | |
| (z) | holds | |
| (aa) | holds | |
| (ab) | holds | |
| (ac) | holds | |
| (ae) | holds | |
| (ad) | holds | `#` encoded, `%20` kept (exact URL), `doc_name()` gives the name back, all asserted |

### (3) Docstring's description of the fake's routes and stubs

| claim | verdict | evidence |
|---|---|---|
| loads 0270 as a module, which loads 0153 as `m270.z` | holds | 0270 lines 56-58 |
| replaces `m270.z.api` and `m270.z.fetch` | holds | `install()` |
| stubs `urlopen`: S3 reaches the fake, any other URL raises | holds | `Fake.urlopen` raises on any URL but `S3` |
| `/items/<key>/children` and `/collections/<key>/items` omit trashed children | holds | `children()` and the listing filter `deleted` |
| the latter lists each parent followed by its live children, paged by `start` and `limit` | holds | listing builds `[it] + children(it)` and slices `start:start+limit` |
| `/collections/<key>/items/top`'s `meta.numChildren` counts trashed children | holds | the route counts every child; no script calls it today, it is there so a regression to `numChildren` fails (u) |
| an attachment holds an md5 only once its file is registered | holds | md5 set only at registration (204, landed-412) and by the test hooks `fill` and `readback: late` that stand for a late registration |
| `report_page()` returns two chosen documents, `fetch()` serves their bytes | holds | `select_docs` chooses both `report_<id>.pdf` and `data_<id>.xls`; `doc_bytes` > 512 bytes |
| "The re-filing cases (u)-(ac) run 0153's own `__main__` block … with `--reports`" | **wrong (set)** | (u)-(ac) each do; (ae) does too (`run_main` at line 574) and is listed with them; finding 2 |
| taken by `ast`, so the same cases run against any copy of 0153 | holds | `run_main` parses `z.__file__`, the 0153 that 0270 loaded |

Note 1 (not a finding): (g)'s claim holds against the API as the fake models it, but the fake's children route never
returns a trashed child, so 0270's own `deleted` skip in `pdf_children` is unreached (mutation 2 survives). The case
and the fake route predate this branch (unchanged from `origin/main`), and the docstring states the omission, so the
label does not overclaim.

## Findings

- **[severity: fragile]** data-raw/zotero_upload_check.py:47-49 — docstring entry (w) says the empty attachment is
  trashed "once the file of its name lands", but `case_w` (lines 463-473) asserts only the end state: the empty one is
  deleted and both documents are live with an md5. Mutation 1 (0153's `file_report` trashes each empty attachment of a
  document's name before attaching, whether or not the upload lands) passes 31 of 31, so the condition the entry
  names is not checked by any case. Either add a sub-case in which the upload of `report_102.pdf` fails (e.g.
  `Fake({"s3": "http"})`) and assert the empty attachment stays live, or cut "once the file of its name lands" from the
  entry (and the label stays as it is).
  - **Rule:** `code-check.md "Restore the bug and prove the guard fires"`
- **[severity: fragile]** data-raw/zotero_upload_check.py:19-20 — "The re-filing cases (u)-(ac) run 0153's own
  `__main__` block … with `--reports`" names a range that leaves out (ae), which also runs `run_main` with `--reports`
  (line 574) and sits in the same re-filing group of the Cases list. Write "(u)-(ac) and (ae)".
  - **Rule:** `code-check.md "Documentation Staleness"`
