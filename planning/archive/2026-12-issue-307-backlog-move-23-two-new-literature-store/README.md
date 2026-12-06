## Outcome

Backlog move 23 carried #304 alone (decision A; #275, the beaver and floodplain stores, was left unplaced for the next
sweep). The group's existing `species/sockeye_kokanee` collection (`RFMHD7P5`, which #304 had thought absent) was
curated from 10 to 63 items through `data/sockeye_kokanee_{members,additions}.csv` and `0270`, built into a new
`sockeye_kokanee` store and added to `habitat_modelling`'s build list (decision C(b)). `research/kokanee_sockeye.md`
reviews how the two forms of O. nerka are told apart and offers link a kokanee presence rule in link's own fields
(decision D: one rule for what the literature settles, the two policy questions counted as variants for link's issue to
choose). What was learned: no source sets a number of records, sites or a lake area for calling kokanee present; the
juvenile forms cannot be separated without genetics or otolith chemistry; and the drafting error that five rounds of
`/code-check` kept finding was a sentence held true because the quote or count inside it was true, with the source's
hedge, scope or the column's actual meaning dropped. Two sentences found short twice were cut rather than reworded
again; `findings.md` ("Cut after two rewordings") lists them for the owner.

## Measurement

- `RFMHD7P5`: 10 to 63 items, 58 with a PDF (four abstract-only, Price et al. 2019 owed by hand).
- `sockeye_kokanee` store: 49 documents, 17,840 chunks; 7 scans have no text layer (OCR owed, #352).
- `habitat_modelling`: 465 to 505 documents, the 40 added all from `RFMHD7P5`, none dropped.
- Kokanee rule over link v0.95.1's 137 pending groups (`measures.csv` md5 234bf7d8, link's five stated counts
  reproduced first): 126 present, 11 undecided, 0 not supported; the `SK` variant adds 2, requiring a historical zone
  drops 72, link's "a lake record or two sites" marks 132, and its third alternative (that, less groups whose only lake
  records are in known sockeye lakes) marks 126 too, but not the same 126.
- `0280` full gate after the review: exit 0; 1,304 evidence rows, 117 registry quotes, 446 research quotes (26 in the
  new file).
- `/code-check branch`: 5 rounds, ended by enumeration (164, 89 and 34 claims in rounds 3 to 5); 22 findings fixed or
  cut, 5 of them inside an earlier round's fix.

## Evidence

`scripts/logs/rag/20261204_*sockeye_kokanee*`, `scripts/logs/rag/20261204_*habitat_modelling*`,
`scripts/logs/rag/20261204_query_kokanee_existing_stores*`, `scripts/logs/kokanee/20261204_*`,
`scripts/logs/habitat/20261205_literature_verify*`.

## Owed

- Write the rule, its counts and a pointer to `research/kokanee_sockeye.md` into the body of link's open kokanee
  issue (found from #304's "Relates to" line), and revise that issue's "Waits on" line, once this branch has merged.
- The hand-download list from Phase 2, if any: each confirmed work named with its URL, for the owner; a later
  `0270` run and `ACTION=update` take them in. Today that is Price et al. 2019, Conservation Letters,
  10.1111/conl.12669 (open access; refuses a script), for `JQT2A9EM`; it was not in `~/Downloads` on 2026-12-05.

Closed by: the pull request for branch 307-backlog-move-23-two-new-literature-store
