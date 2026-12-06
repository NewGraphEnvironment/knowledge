## Outcome

Backlog move 32, three batches in one PR. #346: `knw_fiss_visits()` now reads workbook electrofishing effort from
every Step 2 row the new `knw_fiss_method()` (0250's method reading, moved into the package) reads as
electrofishing, counts each pass's seconds once, withholds a site's seconds where a pass records two, and keeps boat
electrofishing presence-only (the owner's gate answer). #333: 0250 writes `data/fiss_site_species.csv`, and
`knw_bcfishobs_match_workbook()` classes each workbook site × species against the bcfishobs records of its own EcoCat
report (same species, same day, within 100 m, the owner's choice from a sensitivity table) into
`data/fiss_bcfishobs_class.csv`; `knw_bcfishobs_match()` gained a `table` argument. #359:
`research/grayling_habitat.md` folded to one topic statement. Phases 1 and 2 were built before move 30 merged, on
the owner's word; Phase 3 after. Learned: the review's six rounds found nearly all their defects in prose restating a
number or a definition from the code or a log by hand, including twice inside the previous round's fix; and a count
quoted to the owner on method rows was labelled units (corrected in the plan and #345). Filed from the work: #381
(`knw_fiss_nfc()`'s same sum), #384 (class 3 on a fresh bcfishobs load), #386 (area from one pass), #387 (two species
labels unread).

## Measurement

- Effort read: over every Step 2 site, 1,249 read seconds for the first time, 2,277 read fewer, 179 lose them to a pass
  recording two seconds; the total, 3,194,871 s over 4,386 sites, equals a direct site × pass sum. In the evidence, 190
  rows over 182 sites newly score, all electrofishing. Grayling's backpack sites with an effort: 5 to 24.
- Classes (26,263 units): 12,422 match a record from an export collection, 10,204 only records from other collections,
  2,953 none (11.5 % of the matchable; 9.5 to 15 % across 0/±1 day and 50/100/250 m), 684 unmatchable; 0250's FDIS
  judgement agrees on 0.898. Of same-date records, 62 % sit at the workbook site's exact UTM and 97 % within 100 m.
- Fold: 4,040 to 2,665 prose words, tables byte-identical.

## Evidence

`scripts/logs/fdis/20261206_*` and `scripts/logs/habitat/20261206_grayling_workbook.txt`.

## Owed

- The evidence rebuild on the fixed effort read rides move 8's retune (batch 46): mark it in #177's body by hand once this PR merges.

Closed by: the pull request for branch 345-backlog-move-32-the-workbook-second-sour
