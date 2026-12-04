# Code-check round 3 (#306, batch 31)

## Checklist read

- `code-check-python.md`: read in full. Its `re.match` with `$` rule was checked against 0153:326. The string matched
  there is built as `f"register-{st}"`, so it never ends in a newline.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, table rows and evidence blocks skipped. Under
  "Rules that stand alone" I read "A preview flag is only safe if it previews", because 0270 has a dry-run path. The
  other 24 H3s outside Mechanisms were not read: none of them names a tool or shape this diff uses.
- `code-check-r.md`: 0 of 136 headings read. `code-check-shell.md`: 0 of 77. `code-check-spatial.md`: 0 of 101.
  The diff adds no R, shell or spatial code: it changes Python scripts, one CSV row, prose and logs.

Checks run:
- `python3 data-raw/zotero_upload_check.py` under the system Python 3.9.6: 17 of 17 passed.
- A probe of my own in the session scratchpad, outside the repo. It imports the check's fake and changes nothing
  tracked. Its two cases are P1 and P2 below.
- I read the `upload()` calls in 0275 and 0276. Both refuse any result other than `uploaded` or `exists`. 0276 also
  re-reads the item and requires the bytes' md5 to be there.
- I read #334's body: it plans to count only live attachments that hold an `md5`.

## Mechanism

Every round so far has made the same assumption: that a state seen at one moment, or inferred from one response, is
the settled state, and that this one call path is the only thing that writes it. The code then makes an
irreversible write (a trash) or skips one on that belief. Two facts break the assumption:

- **More than one step writes an attachment's file state, and so does more than one actor.** Registration
  (step 4) writes it. So does authorization (step 2), through Zotero's dedup: when the bytes' md5 is already in
  storage, the server attaches the file and answers `{"exists": 1}`, and the code's own docstrings expect that
  path on reruns. Outside this process, the desktop client and the Connector write it, and so do other runs of
  0270, 0275 and 0276.
- **The state can change between the read that decided and the write that acts.** The Web API's
  `If-Unmodified-Since-Version` covers only the gap between `trash()`'s own GET and its PATCH. It does not cover
  the gap between a caller's earlier read and `trash()`'s GET. Nor does it cover a commit that lands after the
  PATCH.

Each instance so far has had this shape:
- Round 1: a missing `md5` read as "an upload of ours that failed", and a failed read read as "no file".
- Round 2: a successful read taken while a sent registration was still unresolved, read as "no file".
- This round: authorization, which can register a file, treated as a step that never does. And `trash()` reading
  the `md5` that has since appeared and trashing the attachment anyway.

The remedy that closes the whole class is to put the check on the write itself. `trash()` should refuse, at its own
read, any attachment that holds an `md5` when the caller means to trash an empty one; its version precondition
already covers the gap after that read. A step's failure should count as settled only when that step cannot have
written: a definite 4xx, or a step that writes nothing on the server (S3).

## Enumeration (each place, handled or not)

Each place below is one where the code infers server-side state from an absent field, a status code, a read or an
exception, and then writes or skips on that inference.

| # | Place | Inference | Status |
|---|---|---|---|
| 1 | 0153:301-308, `upload()` create POST | An exception or a non-`successful` body is read as "no attachment created", and the function returns `att-fail` without cleaning up | Not handled; behaviour unchanged by this diff. A dropped connection after the server created the attachment leaves an empty live child, and nothing reads it back. For a 0270 PDF, 0270 clears it later by shape. For 0153, it strands the report through `numChildren`, which #334 covers. Accepted. |
| 2 | 0153:261-268, `_send()` authorization, `exists: 1` | A response that says so is read as "the file is now attached" | Handled. |
| 3 | 0153:263-266 and 311-314, `upload()` -> `_send()`: authorization fails (5xx, an exception after send, or JSON without keys) | `stage == "authorize"` is read as "nothing can have registered", so after a read-back finds no md5 the attachment is trashed | **Not handled: Finding 2.** The exists path registers at authorization. A 502 or 504, or a connection dropped after send, leaves it unresolved, the same as round 2's registration case. |
| 4 | 0153:270-274, S3 step (HTTPError, URLError, timeout) | Read as "no file registered" | Handled. Registration has not been sent, and S3 alone attaches nothing, so trashing is safe. |
| 5 | 0153:275-278 with 326-327, registration answered 204 | Read as "uploaded" | Handled. |
| 6 | 0153:326-327, registration answered 4xx (400, 404, 409, 413, 412, or 429 after retries) | Read as settled, so the attachment is trashed unless it holds the bytes | Handled for 412. The 412 is decided from the current state, so the earlier try that landed has committed, and the read-back returns `uploaded` (case e). Accepted for the rest. One note: `api()` returns only the last of up to six tries. A run of 503, then 429 five times would be judged on the 429, not the unresolved 503. The Retry-After waits between tries make a commit after the read-back implausible, so this is not a finding. |
| 7 | 0153:326-327, registration answered non-4xx, or an exception | Read as unsettled, so the attachment is left | Handled (cases p and q). |
| 8 | 0153:317-325, `_stored_md5()` read fails | Read as unknown, so the attachment is left | Handled (case n). |
| 9 | 0153:318-319, read-back holds the bytes' md5 | Read as "uploaded" | Handled. |
| 10 | 0153:233-234, `trash()` item already `deleted` | Read as "trashed" | Handled. |
| 11 | 0153:235-236, `trash()` item holds `unless_md5` | Refuses | Handled for the bytes' md5. But `trash()` reads `md5` and ignores any value other than `unless_md5`, and `clear_empty()` passes none, so it trashes an item holding a file: **Finding 1**. |
| 12 | 0153:237-240, `trash()` PATCH at the version read | A 412 is read as "changed under us", so the trash fails | Handled. A commit between `trash()`'s GET and its PATCH bumps the version, the PATCH reads 412, and the result is `TRASH-FAIL`. |
| 13 | 0270:286-301, `pdf_children()` md5 absent | Read as "empty". The age gate, the title-equals-filename shape and the name match narrow it | Partly handled. The name match is a proxy for "the same document": an empty attachment has no md5, so its bytes cannot be compared. Round 1 accepted that narrowing. The age gate reads `dateAdded`, which for a desktop item is the client's add time, not its sync time, so an item first synced late passes the gate as soon as it arrives. That feeds Finding 1. |
| 14 | 0270:286, `children?limit=100`, no paging | Absent from page 1 is read as absent from the server | Not handled; the limit predates this diff. A stored PDF past child 100 reads as missing and is uploaded again. An empty attachment past it is kept, which errs on the safe side. Not a finding of this diff. |
| 15 | 0270:288 and 294-298, a `deleted` child or an unparseable `dateAdded` | The attachment is skipped, so kept | Handled; errs on the safe side. |
| 16 | 0270:386-389, stored PDF present | No upload; empty attachments cleared from the same read | Handled, apart from item 11. |
| 17 | 0270:409-412, `upload()` result not `uploaded`/`exists` | `PDF-FAIL`, and nothing is cleared | Handled. An UNREAD or UNSETTLED result is upper-case, so the run exits non-zero. |
| 18 | 0270:416-417, after an upload, the stored names are re-read but the **`empty` list from line 386 is reused** | The earlier "empty" is still taken as empty after a fetch and an upload, which can take minutes | **Not handled: Finding 1.** The stale list widens the window. |
| 19 | 0270:406-408 and 315-316, dry run | Names what it would trash and writes nothing | Handled (case h). |
| 20 | 0275:110-114 and 132-143; 0276:158-163 | Compare against `uploaded`/`exists`. 0275 refuses a same-named md5-less attachment on its next run; 0276 re-reads for the md5 | Handled. An attachment left UNSETTLED or UNREAD makes 0275 refuse on its next run, with "trash it and re-run". |
| 21 | 0153:189-196, `existing_report_ids()` `numChildren` | Any child is read as "filed" | Not handled; #334 covers it, out of scope. Note: 0153:295-297 says, and the 0153 bullet of `scripts/README.md` repeats, that "0270 clears" an attachment that was left. That never happens for 0153's EcoCat reports, which are not in any 0270 collection, nor for a non-PDF upload, which 0270 never clears. So for those, a left attachment is permanent until #334 is fixed. The NEWS bullet's "trashes it unless the file landed" also leaves out the cases where the attachment is left. Prose only; not raised as a finding. |

## Findings

- **[severity: fragile]** `scripts/0270-habitat-collection-build.py:310-317` (`clear_empty()`) with
  `scripts/0153-reports-to-zotero.py:228-240` (`trash()`), and 0270:416-417.
  - **What happens:** an attachment that `pdf_children()` listed as empty, and that has its file by the time it is
    trashed, is trashed anyway. `clear_empty()` calls `trash(k)` with no `unless_md5`. `trash()` re-reads the item,
    sees the `md5`, ignores it, and PATCHes `deleted: 1` at the new version, so the version precondition does not
    stop it.
  - **The window:** in the stored-PDF path (0270:389), it is the gap between the listing and each trash. In the
    upload path (0270:416-417), it is wider: the `empty` list is the one read at line 386, before `find_pdf()` (up to
    a 180 s fetch) and the upload, and only the stored names are re-read.
  - **Who completes a file during it:** the desktop client or the Connector uploading a pending file once it is back
    online. Its `dateAdded` is the client's add time, so the one-hour gate does not hold it. Or an attachment
    `upload()` left UNSETTLED whose registration commits late.
  - **Reproduced** offline on the check's fake (probe P1): an empty attachment named as the stored PDF gains an md5
    at `trash()`'s GET; `ensure()` returns `trashed empty <key>` and the item is `deleted` while it holds the md5.
  - **Why it matters:** the README's "never ... an upload still in flight" rests on the age gate alone. When the
    trashed file is not the same bytes as the stored PDF of that name, emptying the trash loses it.
  - **Fix:** have `trash()` refuse an item holding any `md5` when the caller is clearing an empty attachment (for
    example `unless_md5="*"`, meaning any). That puts the check on the write, so the stale list stops mattering.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** `scripts/0153-reports-to-zotero.py:257-268, 310-331` (`_send()` and `upload()`).
  - **What happens:** round 2's fix treats a failure as unsettled only when `stage[0] == "register"`. Authorization
    can also register a file. When the bytes' md5 is already in Zotero's storage, the server attaches it to the
    attachment and answers `{"exists": 1}`. The docstrings of 0153 ("Zotero's S3 layer dedups attachments by md5,
    so re-runs are cheap") and 0270 ("the upload of the same bytes is deduplicated by md5") expect that path on
    reruns.
  - **When it goes wrong:** an authorization answered with a gateway 502 or 504, or by a connection dropped after
    the request was sent, leaves that write unresolved. With `stage == "authorize"`, a read-back that precedes the
    commit takes the trash branch. If `trash()`'s own read also precedes it, the commit lands on an attachment that
    is already in the trash. A commit between `trash()`'s GET and its PATCH is caught by the version precondition.
  - **Reproduced** offline (probe P2): authorization raises `ConnectionResetError` and the md5 is committed after
    the PATCH; `upload()` returns `error ConnectionResetError; attachment <key> trashed` and the attachment ends
    `deleted` and holding the md5.
  - **What it costs:**
    - In 0270, a rerun uploads again, which is cheap.
    - In 0153, the report's only file sits in the trash and the report reads as filed (#334's stranding).
    - In 0276, the merge raises on the failure. A rerun uploads again, and the trashed copy goes when the trash is
      emptied.
  - **How rare:** this is narrow, as round 2's case was, and it is the same case one step earlier. Case (a) uses a
    plain 500, which the fake never commits, so it cannot reach this.
  - **Fix:** treat a failure at authorization other than a definite 4xx the way the registration step is treated,
    leaving the attachment. Note that this changes cases (a) and (i), which expect a 500 at authorization to be
    trashed. Alternatively, key UNSETTLED on "a request that can attach a file was sent and not refused with a 4xx",
    which takes in both steps.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things"

index, diff and changed files read from file
