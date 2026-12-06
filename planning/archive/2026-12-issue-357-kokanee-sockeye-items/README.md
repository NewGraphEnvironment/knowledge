## Outcome

Backlog move 33 (batch 47), knowledge#357, with #353 and #352 and half of #318. Ten duplicate items in the group Zotero library are merged into eight (five dropped by `merge-items` rows, five by `patch` rows where no copy holds a PDF), and the seven scanned kokanee and sockeye documents (five reports and two Fraser sockeye rearing-lake map sheets) are replaced by their OCR; `sockeye_kokanee` and `habitat_modelling` are updated and pushed. The kept item of each pair is the one whose key a committed document cites. What the cited-key search found changed the plan: both keys of the Gottesfeld and Rabnett pair and of the Pearce et al. 2019 pair are cited by other repositories' committed bibliographies, which the owner settled in the pane (merge, keep the newer key), and six issues name the key swap in the citing repositories. Five catalogue captures of the Stream Inventory Sample Sites record became three, so #318 stays open with a rewritten body; three other scans `habitat_modelling` skips are #385. What a code check of an all-data branch catches is claims: five rounds, two of them inside the previous round's fix, all about sentences copied from a plan or a search total into a record without re-deriving them from the artifact (a "cited nowhere" for a key a public report cites in text, search hits stated as citation counts, a store named wrongly).

## Measurement

`sockeye_kokanee`: 49 documents before, 56 after (8 added, 1 dropped). `habitat_modelling`: 505 before, 511 after (8 added, 2 dropped). OCR words per scan: 125 to 19,294; the two map sheets read their title block and lake names (125 and 175 words). `0275`: 73 rows, 0 not done after the live run. 135 of `habitat_modelling`'s 138 `ACTION=check` rows read `changed` from library edits before this move, 3 from this move's kept items. Wrong turns kept in `findings.md`: the plan's expectation that COSEWIC and Ericksen would keep the keyed item with a PDF was reversed by the key search (COSEWIC keeps the key Fraser reports cite; Ericksen the one a nutrient-loading report cites), and the issue's six catalogue captures were five items and one snapshot attachment.

## Evidence

`scripts/logs/rag/20261206_*` (the `0275` dry run, live run and no-op dry run; the `0270` dry run; each store's pull, update, push, check and query). Round files `review-round1.md` to `review-round5.md` and `review-verdict.md` in this directory.

## Owed

- Tick move 33 in `planning/backlog.md` and mark #357's member rows done by hand once the PR has merged (a commit of its own, as the earlier moves' ticks were)

Closed by: the pull request for branch 357-backlog-move-33-kokanee-and-sockeye-item
