## Outcome

The central Zotero library's wrong document is off its record, 23 works held twice or three times are on one record each,
and the three search stores that read them are updated and in the bucket. The Missinka River inventory's record holds that
report, and the lake inventory it held has a record of its own (#477). The one fish passage item and the one chinook
document that sat outside their subject collections are filed (#483); the planning-method article's Hooft reference prints
its place names in capitals (#495); and `0270` reads Zotero's default profile rather than the first one a folder listing
gives (#484). Of the 106 groups of duplicate records, the 39 a search store reads were read file against file and each has
its verdict in `data/zotero_duplicate_groups.csv`; the other 67 are #521 (#482).

What was learned: a shared DOI, title or file is a lead, not a verdict, since 3 of the 39 groups were different works. And a
fact with copies is not fixed until its copies are: the review's findings were nearly all a count, a note or a table row left
standing after the thing it described had moved, one of them in the paragraph a round had just corrected, and the loop ended on a
list of every claim and every copy rather than on a quiet round. Lint, not review, found that a new helper had taken an
older one's name in the upload check, whose case for a refused option had stopped running and still passed.

## Measurement

- Library: 2,586 live records to 2,563 (24 merged away, one new from the split). The 225 citation keys of the 106 groups read the
  same before and after.
- Groups in scope: 39, of which 23 merged, 13 left, 3 different works.
- Stores: `peace` 115 to 116 documents, `habitat_modelling` 521 to 521 (2 in, 2 out), `fraser` 322 to 320 (3 in, 5 out);
  every one that went was a merged copy. The key map and the corpus tags follow, 320 rows each, and five merged reports'
  EcoCat ids and watershed groups moved to the records kept.
- Quotes after the merges: all 1,307 evidence rows, 117 registry quotes and 703 research quotes verified.
- The upload check with `0153`'s guard removed: 57 of 57 passed as the branch had it, 56 of 57 once the helper was renamed.
- Finding who cites a key: about 230 repositories cloned shallow in about 10 minutes (2.6 GB), searched in about 3.
- Code-check: four rounds (5, 3, 3 and 0 findings), ended by the enumeration in `review-round3.md` and `review-round4.md`.
- Tests: 78 jobs, 3,774 expectations, 0 failed.

## Evidence

`scripts/logs/zotero/20261224_027*`, `scripts/logs/rag/20261224_*_511*`, `scripts/logs/habitat/20261224_literature_verify*`

Closed by: the pull request for branch 511-backlog-move-67-the-central-zotero-libra
