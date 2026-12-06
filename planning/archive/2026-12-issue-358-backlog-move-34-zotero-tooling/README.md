## Outcome

Backlog move 34 (#358), two batches in one PR. Batch 48: `0280` reads Zotero through cred's `crd_zot_snapshot()`, as
`0150` does (#337), so `0270`'s `db()` is the one guard of the repo's own left, and the copy check and
`research/zotero_database.md` say so; `0153` sorts each targeted report, by its report id in either form the library
uses, into filed, re-file, ambiguous and new from one listing of its collection (live children only, so a trashed
upload no longer reads as filed), re-files onto the parent already filed instead of creating a second, lists the
collection twice before filing anything new, and percent-encodes an EcoCat document's URL, whose `#` had made report
59949's only document a 404 and left it filed with no file (#334). Batch 49: `data-raw/store_key_map.R` replaces the
49-row hand map with `data/zotero_key_map.csv`, one row for each of the 405 documents of `fraser`, `pine` and `peace`,
joined to its Zotero item where one is found and naming the store copy it describes (`store_md5`); `0154` reads
`origin_kind` from the file name and report ids from the map, and `0156` drops only the copies the map finds to be
the same text as their harvest-named twin, per the owner's decision 1 (#338). Learned: one EcoCat report id sits on
two or more parents 29 times in the group library; a report id shared by two store documents is not a duplicate (2
of 18 such pairs in `fraser` are other documents of the report); and the review's recurring mechanism was an
identifier or a typical member standing in for the whole it names (a listing page, "every", a file name). Follow-ups,
each naming move 34: #372 (the duplicate parents), #373 (the `fraser` dedup run and push), #374, #375, #376 (one
store rebuild each).

## Measurement

- `0280` from `origin/main` and from the branch on one Zotero state (both files' mtimes unchanged): its three logs
  byte-identical, `1304 rows | none_row 60 | verified_abstract 7 | verified_ocr 117 | verified_table 337 |
  verified_text 783`, 68 s. The copy check passes with cred's guards and `0270`'s.
- The Web API's `/collections/<key>/items` lists children with `parentItem` and `md5` and omits trashed ones
  (`AHE9BFQQ`: `numChildren` 2, one live child), so one listing per collection replaces `numChildren`.
- Upload check 31 of 31; against `main`'s `0153`, 23 of 31 (the eight new-behaviour cases fail); each new guard
  removed in a scratch copy fails its case.
- Live dry run on `fraser`: no new report, FRAN 59949 to re-file onto `B69BRMZQ`, 8 ambiguous where the plan predicted
  20. The 20 were library-wide; 8 have both parents in their own extent's collection, which is what `0153` reads (a
  prediction corrected by measurement, not a defect). 59949 then landed on `B69BRMZQ` (643,439-byte PDF, md5
  `41b40417…`), no second parent.
- The map: `fraser` 245 by report id, 10 ambiguous, 27 by attachment key, 1 listed; `peace` 112 by attachment key, 5
  none; `pine` 5 listed. Of the 49 hand rows, 20 gain a report id, 9 are reproduced and 20 name no store document.
  Twins: 11 same text (≥ 0.999 shingle overlap both ways), 2 different (≤ 0.005), 5 with no text on either side.
  `corpus_tags.csv` changes on exactly the 27 predicted rows; `0156 DRY_RUN=1` on `fraser` drops the 11.
- `devtools::test()`: 2847 passed, 0 failed, 4 skipped. `/code-check`: 7 rounds, ended on an enumeration (every
  changed sentence, every join, the upload check's labels), `review-verdict.md`.

## Evidence

`scripts/logs/rag/20261206_*` (the copy check, the upload check and its red run against `main`'s `0153`, the live
dry run and FRAN 59949's re-file, the map's run).

Closed by: the pull request for branch 358-backlog-move-34-zotero-tooling-after-mov
