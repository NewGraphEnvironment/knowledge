## Outcome

Backlog move 21 (#273) carried #251 for the five satellite Zotero group libraries; the personal library's triage was
split off as #295. `scripts/0276-zotero-libraries-merge.py` copied the 51 `merge` verdicts into the central library by
library and item key, with every stored file and its content type, no tags and a note naming where each came from, and
uploaded the files 12 central copies lacked; `0275` replaced three central files with better copies and set one merged
record from its PDF; 15 rows record a satellite file judged the same document as the central copy's. The triage then
read every group ready; Al deleted the one group Al's account owned, three were already off the account and their
local copies were removed, and the collaborator's shared group (2517476) is kept, by Al's decision at the retirement.
`statistics`, `temperature` and `habitat_modelling` were updated and pushed. The branch review took five rounds, three
of them finding a defect inside the previous fix, all in how the triage script decides a row is "held" (a frozen
column read as a live property); it ended on a 57-row enumeration. The durable statement is
`research/zotero_libraries.md`.

## Measurement

- Triage, 2026-11-28 before the merges: 168 rows, 113 present, 51 merge, 4 discard, 27 file-lacking `present` rows;
  unchanged from 2026-11-21. After: 164 present, 4 discard, 0 not held; every group ready, then four retired.
- Live `0276` (2026-11-29, 00:05-00:09 UTC): 63 rows, 62 clean; one upload hit a server 500 at file authorization, was
  refused by the driver's empty-attachment guard, cleared and re-run. A second full run copied and uploaded nothing.
- File comparison (Phase 4): 12 same document (5 identical text; 4 where the central copy held the satellite's text and
  more; 1 near copy; 2 textless scans whose OCR matched 99 % of words), 3 better copies, 12 uploads.
- Stores: statistics 38 -> 68 documents, temperature 54 -> 55, habitat_modelling 463 -> 465, none dropped; each
  manifest md5 matches its local file; a hybrid query on each returns a merged document.
- No satellite item had a child note or an annotation (counted over all 168), so decision 3 carried nothing more.
- Wrong turns kept in `findings.md`: an edit that cut the plan's decisions list; a waiter on m1 whose probe called a
  binary m1 lacks, so it read "not yet" for an hour; an f-string that parses only on Python 3.12.

## Evidence

`findings.md` and `progress.md` here; `review-round*.md` (round 5 holds the enumeration table); the live run's log
stayed on the run machine, untracked.

Closed by: PR for #273 (closes #251)
