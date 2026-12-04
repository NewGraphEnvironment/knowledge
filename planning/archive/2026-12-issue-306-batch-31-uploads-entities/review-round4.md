# Code-check round 4 (#306, batch 31)

## Checklist read

- `code-check-python.md`: read in full. Its `re.match` with `$` rule was checked against 0153:331. The `res` matched
  there is always built by an f-string (`auth-fail {st}`, `register-{st}`, `error <name>`, `s3-<code>`), so it never
  ends in a newline. The f-string rule does not apply: the f-strings in the diff keep their braces on one line, and
  the check runs under the system Python 3.9.6.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, with table rows and evidence blocks skipped. Outside
  Mechanisms I read "A preview flag is only safe if it previews", for 0270's dry run. I did not read the other 23
  H3s outside Mechanisms: none of them names a tool or shape this diff uses.
- `code-check-r.md`: 0 of its headings read. `code-check-shell.md`: 0. `code-check-spatial.md`: 0. The diff adds no
  R, shell or spatial code.

Checks run:
- `python3 data-raw/zotero_upload_check.py` under Python 3.9.6: 20 of 20 passed.
- A probe of my own in the session scratchpad, outside the repo, built on the check's fake. It changed nothing
  tracked. It ran two cases:
  - A 4xx at authorization whose body parses as JSON. `upload()` returns `error KeyError; attachment <key>
    UNSETTLED, left`: the attachment is left, the safe direction.
  - A trash PATCH whose connection drops after it was sent, during `clear_empty()`. `ensure()` reports
    `TRASH-FAIL <key>`: a failure, the safe direction.
- I read the `upload()` call sites:
  - 0275:107-114 refuses any result other than `uploaded`/`exists`. Its `stored()` (0275:132-143) refuses a
    same-named attachment with no md5.
  - 0276:158-163 refuses the same, then re-reads the item and requires the bytes' md5. Its `held()` (0276:129-135)
    refuses any md5-less imported attachment.
  - Neither parses the new suffixes, so neither needs a change.
- I read the appended row in `data/zotero_attachment_verdicts.csv`. It has 7 fields like every other row, it is
  appended rather than inserted (the diff removes no line), and the file ends in a newline.

## Round 3's fixes (commit 0984dbca)

- **Finding 1** (`clear_empty()` trashing an attachment that a file landed on): fixed.
  - `trash(key, empty_only=True)` (0153:237-238) refuses at its own GET any attachment that holds an md5.
  - Both callers pass `empty_only=True`: `upload()` at 0153:333 and `clear_empty()` at 0270:319.
  - The gap from that GET to the PATCH is covered by `If-Unmodified-Since-Version` (0153:239-241).
  - Case (t) covers the stored-PDF path. The upload path calls the same `clear_empty()`.
- **Finding 2** (an unresolved failure at authorization was treated as settled): fixed.
  - 0153:331 leaves the attachment for any failure at `authorize` or `register` other than a 4xx.
  - The stage is still `authorize` when an exception escapes `_send()` before 0153:272.
  - Cases (r) and (s) cover it.
- `upload()` maps `holds <our md5>` to `uploaded` (0153:334-335) and `holds <other>` to left (0153:336-337).
  Case (o) covers the first.

## Enumeration (each place, handled or not, file:line)

Each row below is a place in the current code where it infers server-side state from a response, an absent field,
a status code, a read or an exception, and then writes or skips a write on that inference. Line numbers are those of
the current files.

### `upload()`, scripts/0153-reports-to-zotero.py:283-338

| # | Place | Inference, and what the code does | Verdict |
|---|---|---|---|
| U1 | 306-312: create POST | An exception, or a body with no `successful`, is read as "no attachment created", so the function returns `att-fail` and cleans nothing. | Not handled. Accepted as out of scope: the create step is unchanged, and a connection dropped after the server created the attachment leaves an empty child that nothing reads back. |
| U2 | 315-318: `_send()` raises | The exception becomes `res`, and `stage[0]` keeps the last step that was entered. | Handled. |
| U3 | 319-320: `uploaded` / `exists` | The server's own answer is taken as success: a 204 to the registration, or `exists: 1` at authorization, where the server attaches a deduplicated file. | Handled. |
| U4 | 321-323: the read-back holds the bytes' md5 | Taken as `uploaded`. | Handled (case e). |
| U5 | 329-330: the read-back failed | The state is unknown, so the attachment is left: `UNREAD, left`. | Handled (case n). |
| U6 | 331-332: a failure at `authorize` or `register` other than a 4xx | Unsettled, because either step can attach a file, so the attachment is left: `UNSETTLED, left`. A non-JSON 2xx (`auth-fail 200`) and a JSON body missing keys (`error KeyError`) take this branch too, which is conservative. | Handled (cases p, q, r and s, plus this round's probe). |
| U7 | 333: a settled failure (at the S3 step, or a 4xx) with no md5, or another md5, at the read-back | The code does not trust the read-back: `trash(empty_only=True)` re-reads before it writes, and the PATCH carries the version from that read. | Handled (cases a to d, and o). |
| U8 | 334-335: the trash's read holds the bytes' md5 | Taken as `uploaded`. | Handled (case o). |
| U9 | 336-337: the trash's read holds another md5 | The attachment is left. | Handled. |
| U10 | 338: the trash fails | Reported as `TRASH-FAIL <key> (<why>)`, a non-success that every caller refuses. | Handled (case i). |
| U11 | After the trash's PATCH | Nothing of ours can still commit a file, because U7 runs only when the step that failed could not have written. No outside writer holds a file for an attachment this process made seconds before. | Handled by construction. |

### `_send()`, scripts/0153-reports-to-zotero.py:259-280

| # | Place | Inference, and what the code does | Verdict |
|---|---|---|---|
| S1 | 263-268: the authorization body is not JSON | Returns `auth-fail <st>`, and `upload()` classifies it by the status. | Handled. |
| S2 | 266-271: the body is JSON but not a dict, or lacks keys | The exception raised escapes with the stage still `authorize`, so U6 leaves the attachment. | Handled, conservatively. |
| S3 | 269-270: `exists: 1` | Taken as "the file is attached". | Handled. |
| S4 | 272-276: the S3 step (an HTTPError, or any exception with the stage at `s3`) | Taken as settled. S3 alone attaches nothing, and the registration has not been sent. | Handled (cases b and d). |
| S5 | 277-280: the registration (a 204, a status, or an exception with the stage at `register`) | Each goes to U3, U6 or U7. | Handled. |
| S6 | `api()` judges a retried call on its last response | — | Accepted as pre-existing. |

### `_stored_md5()`, scripts/0153-reports-to-zotero.py:247-256

| # | Place | Inference, and what the code does | Verdict |
|---|---|---|---|
| M1 | 252-253: the read is not a 200 | Returns `(False, None)`, which is "unknown", never "no file". | Handled. |
| M2 | 255-256: an exception (a dropped connection, bad JSON, a missing key) | The same, `(False, None)`. | Handled. |
| M3 | 254: no md5 | Means only "no file at this read". `upload()` never writes on it alone: U6 leaves the attachment, and U7 re-reads in `trash()`. | Handled. |

### `trash()`, scripts/0153-reports-to-zotero.py:221-244

| # | Place | Inference, and what the code does | Verdict |
|---|---|---|---|
| T1 | 231-233: the GET is not a 200 | Returns `get-<st>` and writes nothing. | Handled. |
| T2 | 235-236: the item is already `deleted` | Returns `trashed`. | Handled. |
| T3 | 237-238: `empty_only`, and the item holds an md5 | Refuses with `holds <md5>`. The check sits on the write itself. | Handled (cases o and t). |
| T4 | 239-242: PATCH at the version read | A commit after the GET bumps the version, so the PATCH reads 412 (`patch-412`) and the trash fails, the safe direction. | Handled. This rests on a registration bumping the attachment's version, which the Web API does because `md5` and `mtime` are item fields. No log in this branch measures it, and the window it covers is the milliseconds between one GET and one PATCH. |
| T5 | 243-244: an exception, including one after the PATCH was sent | Returns the exception's name, and the callers report `TRASH-FAIL`, the safe direction. | Handled (this round's probe). |

### `pdf_children()`, scripts/0270-habitat-collection-build.py:274-302

| # | Place | Inference, and what the code does | Verdict |
|---|---|---|---|
| P1 | 286: the listing is not a 200 | `get_json` raises, the member's handler reports `ERROR`, and nothing is written. | Handled. |
| P2 | 286: one page of 100 | — | Accepted as pre-existing. |
| P3 | 288: a trashed child | Omitted by the listing, and skipped again on `deleted`. | Handled (case g). |
| P4 | 291-293: an md5 is present | Taken as "stored". | Handled. |
| P5 | 294-298: `dateAdded` cannot be parsed | The attachment is skipped, so kept. | Handled; errs safe. |
| P6 | 299-301: no md5, plus the shape and age gates | Only nominates a candidate. The write decision is re-made by T3 at the trash's own read. | Handled (cases k, l, m and t). |

One residual sits inside the accepted name-and-shape tradeoff, not in this diff's scope:
- **The case.** A desktop or Connector attachment whose file upload is still pending more than an hour after
  `dateAdded`, titled with its file name and named like a PDF the item already stores, is trashed. Its file then
  arrives after the PATCH.
- **What it costs.** The file goes into a trashed item, which can be restored from the trash. The item still holds a
  stored PDF of that name.

### `clear_empty()`, scripts/0270-habitat-collection-build.py:310-322

| # | Place | Inference, and what the code does | Verdict |
|---|---|---|---|
| C1 | 314: match by name | On the stored path, `names` comes from the same read as `empty`. After an upload it is a fresh read, taken at 0270:422. | Handled. |
| C2 | 315-316: dry run | Names what it would trash and writes nothing. | Handled (case h). |
| C3 | 319-321: the result of `trash(empty_only=True)` | A file that has landed gives `kept <k>: holds a file now`, which is lower case and so not a failure. Any other failure gives `TRASH-FAIL`, which fails the run. | Handled (cases i and t). |

### `ensure()`, scripts/0270-habitat-collection-build.py:375-423

| # | Place | Inference, and what the code does | Verdict |
|---|---|---|---|
| E1 | 380-390: the collection PATCH at the version read | — | Pre-existing and unchanged. |
| E2 | 391-394: a stored PDF is present | Nothing is uploaded, and empty attachments of its name are cleared through C3. | Handled (case f, second half). |
| E3 | 395-398: no PDF is found | Nothing is cleared. | Handled. |
| E4 | 411-413: dry run | — | Handled (case h). |
| E5 | 414-417: `upload()` fails (including `UNSETTLED` and `UNREAD`) | Recorded as `PDF-FAIL`, which is upper case and fails the run. Nothing is cleared. | Handled. |
| E6 | 419-422: after a success | The names are re-read. The stale `empty` list is safe because each key is re-checked at T3. The attachment just created cannot be in `empty`, because it was listed before the upload made it. | Handled (case f). If the re-read at 0270:422 fails after an upload that landed, the member reports `ERROR` while the PDF is stored. That is the safe direction, and the next run clears the empty attachment. |

Nothing in this set is unhandled within the diff's scope. The rows not handled (U1, S6, P2) are the tradeoffs the
brief accepts. The residual under P6 sits inside the name-match tradeoff, and anything it trashes can be restored.

## Clean

index, diff and changed files read from file
