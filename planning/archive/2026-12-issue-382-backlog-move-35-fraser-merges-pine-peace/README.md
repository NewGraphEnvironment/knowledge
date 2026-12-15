## Outcome

Backlog move 35 (#382: #372, #373, #375, #376). `fraser` dropped the 11 key-named copies whose text is their
harvest-named twin's and was pushed; 36 twice-filed copies of EcoCat reports (and the FWCP 2017 grayling synthesis)
were merged into 29 kept items in the group library through `data/zotero_attachment_verdicts.csv`, `0275`'s
`merge-items` now moving the dropped copy's named attachments first (51630's only PDF, three other documents of a
report); the key map and corpus tags were rerun, leaving no `fraser` document ambiguous; `pine` and `peace` were
rebuilt through cred from collections of their own and left the key map, which covers `fraser` alone. Report 7296
proved to be four works and was not merged. The owner's decision 2(a), to file New Graph's five reports as new items,
met five items already in the group library: they were used, each with its repository's published PDF where one is
published, and aligning four of them with their `CITATION.cff` is #417. Wrong turns kept in `findings.md`: the plan's
reads of 7296 (three works), of the report repositories (no `CITATION.cff`, read from stale local checkouts) and of
`I2JGLSKW`'s key (Extra) were each corrected by a later read; the first live `0275` run refused 51630's row, whose
own PDF the pre-move check counted only in a dry run, and wrote nothing until the fix. A six-round code check found
no code defect after that; its findings were all claims in the records, one fact written in several places and
revised in one (the mechanism round 3 named), ended by an enumeration of every added prose line.

## Measurement

- `fraser`: 283 to 272 documents, 22,883 to 22,132 chunks, 0 orphaned embeddings; bucket md5 `1ea95f22`.
- Merges: 36 copies trashed into 29 kept items, 3 attachments moved; `0275` 115 rows, 0 not done.
- Key map: 10 ambiguous `fraser` rows to 0; `0153 --from-store` 0 ambiguous in every extent.
- `bull_trout_grayling` and `habitat_modelling` updated, byte-identical to the bucket (no push); their checks read
  `ok` or `changed` (109 of 208, 140 of 511 `changed`, 2 from this move), since an update records no newer item
  version.
- `pine`: 5 documents (2 textless before), 2,285 chunks, all `ok`, md5 `17285479`.
- `peace`: 117 documents (19 textless) to 98 (none), 14,908 chunks, all `ok`, md5 `adb6539b`; the 17 textless scans
  cred skips are #397; of 100 document pairs, 89 are the same attachment (5-word shingle overlap median 0.90, the
  reader's difference).

## Evidence

`scripts/logs/rag/20261207_*`

## Owed

- Tick move 35 and batches 52 and 53 in `planning/backlog.md`, with the PR link.
- Mark #374 (move 36) unblocked by hand once this PR merges: its body's "Blocked by" task ticked.

Closed by: the pull request for branch 382-backlog-move-35-fraser-s-twice-filed-rep
