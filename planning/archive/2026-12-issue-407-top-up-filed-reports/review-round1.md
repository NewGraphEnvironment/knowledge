# Review round 1 (knowledge#407, `0153 --top-up`)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of the Mechanisms H3s ("A guard that fails toward pass", "A proxy is not the property", "Zero-length, empty, and unset are three different things", "A wrapper's exit is not the work", "Written data outlives the fix", "One fact derived twice" and the rest of the 14), read by heading; the remaining standalone and Security sections not read (none names a shape this diff uses).
- `code-check-shell.md`: read by heading: "A list read page by page repeats an item when the list grows between pages". The other headings were not read; the index names no shell tool this diff uses.
- `code-check-r.md`: not read (the diff touches no R). `code-check-spatial.md`: not read (no spatial code).

Also run: `python3 data-raw/zotero_upload_check.py` in the worktree: 44 of 44 pass. `ast.parse` of `scripts/0153-reports-to-zotero.py` under the system Python 3.9 parses. Nothing in the worktree was edited. The one run of the real-library dry-run log (`scripts/logs/zotero/20261214_0153_top_up_count.txt`, 51 lines when read, still in flight) was read only for shape.

## Findings

No finding is a defect that writes to the wrong parent, attaches a PDF, or re-attaches a held name. The skip and attach paths were traced (listing fast path, fresh `child_files`, `held`/`trashed`/`empty`, `held_md5`, probe, `attach`, `trash(empty_only=True)`) and agree with the README. The items below are what a live pass over the shared library can still get wrong.

- **[severity: fragile]** `scripts/0153-reports-to-zotero.py:735-746` (`probe_size`/`classify` at about lines 535-547 and 693-707) — every `HTTPError` from the Range probe returns `None`, and `classify` turns `None` into `dead` ("EcoCat does not serve it"). A 429, 502, 503 or 504 (or a 416 on a 0-byte file) is therefore reported and counted as `dead` and the file is not attached; only a non-HTTP failure reads `unreachable`. The `not attached` totals and the README's "second dry run whose missing set equals the live log's not-attached set" then treat a throttled or flapping EcoCat as a permanent absence, and the live pass does not retry it. The probe has no retry (the page read has one), and a long pass over many reports will hit transient 5xx.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things" (an error or not-evaluable state folded into the nearest definite value)

- **[severity: fragile]** `scripts/0153-reports-to-zotero.py:756-760` with `upload()` (about line 410-420) — a transient failure of the live attach (an S3 5xx, a 4xx at registration) makes `upload()` trash the empty attachment it created. The next `--top-up` reads that trashed child through `includeTrashed=1`, lists the name as `trashed-copy` and never re-attaches it, though the cause was this run's own failed upload and not an owner's choice. The decision (trashed copies are skipped and listed) is applied to the tool's own failure residue, so a retry of a transient failure is impossible without editing the library by hand (the first-filing `--reports` re-file path retries, because it reads live children only). At least the log's `trashed-copy` count cannot separate the two origins.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** `scripts/0153-reports-to-zotero.py:629-636` (`child_files`) — the trashed-copy guard rests on `/items/<parent>/children?includeTrashed=1` returning trashed children. The in-memory fake serves them on `includeTrashed=1` (`data-raw/zotero_upload_check.py`, `Fake.api`), and the code's own earlier note says today's `/children` read does not serve trashed ones by default; nothing in the offline check tests the real API's reading of the parameter. If the real endpoint ignores it on `/children`, `trashed` is always empty and every owner-trashed data file is re-attached in the live pass, against the owner's decision. The real-library dry run would show this as zero `trashed-copy` rows against a library known to hold trashed data files; at the time read the log had none and was not finished, so this is unconfirmed either way. Confirm against one parent with a known trashed attachment before the live pass.
  - **Rule:** code-check.md "A fixture that cannot reach the failure mode"

- **[severity: fragile]** `scripts/0153-reports-to-zotero.py:903-905` — `--top-up --codes COTR --reports FRAN:5` filters the ids by `not codes or c in codes`, finds `{}`, passes `None`, and `top_up` then visits and attaches to the whole of COTR. The narrowing flags combine to a wider run than either asked for, in a live pass over a shared library. Likewise `--codes FRAN,COTR --reports FRAN:5` silently drops COTR (`codes &= set(ids)`, line ~815), which is the narrower direction and less harmful. Both are argument-combination edges, not guarded by the checks (`ar` tests only the single-flag cases).
  - **Rule:** code-check.md "A guard that fails toward pass"

- **[severity: fragile]** `scripts/0153-reports-to-zotero.py:749-772` — `held_md5` is built once from the parent's children at read time and not updated as files land, so two missing documents on one page with identical bytes under two names are both attached (the second as `exists`), where the README says a file whose bytes the parent holds under another name is never attached. Rare; the cost is a duplicate-bytes attachment, not data loss.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** `scripts/0153-reports-to-zotero.py:544-547` — `probe_size` reads `Content-Range`'s total, else `Content-Length`. A 206 whose `Content-Range` is missing or ends in `/*` falls to `Content-Length`, which on a `bytes=0-0` 206 is `1`, so `classify` returns `tiny` and the file is never attached. EcoCat's reply was assumed from the observed 206-with-total; nothing guards the other shapes.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** `scripts/0153-reports-to-zotero.py:5-40` (module docstring) — still says the report page's documents are `pdf zip xls xlsx doc docx csv txt`, the data files are `xls xlsx zip csv doc docx`, and the INPUT/OUTPUT blocks name no `--top-up`; `.xlsm` and the top-up are in the code. `scripts/README.md` and `CLAUDE.md` are right. Stale prose only.
  - **Rule:** none

index, diff and changed files read from file
