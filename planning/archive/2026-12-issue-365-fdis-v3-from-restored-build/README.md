## Outcome

`knowledge/fdis/v3` can now be published from the published evidence build as the run archive restores it, with no
evidence rebuild. The run archive keeps `0310`'s `bcfishobs_fdis_match.csv` and `access_check.csv` in the evidence
build's folder outside its MANIFEST, held to the build's ledger, and the published build's two were stored once
(`0336 EVIDENCE_ONLY=TRUE`). `0299` names a build from before evidence receipts by its visit tables' md5s, only where
every published grade record names that build, and holds v3 to those tables on both evidence paths. `0294` and `0296`
read the natural-barrier schema from the evidence build itself. #219's recipe now reaches `0299`'s local write; the
upload stays #219's, on Al's word.

What was learned:
- The published build is the minimal network's: ledger `-derived_minimal`, run `20261102_203300-60ab009d`. The issue
  first named #145's full-build ledger.
- A restore takes the newest of the batches holding the records (`cf4f0020…`), not the promoted batch, so anything
  added to a build has to go where a restore looks.
- Every finding in five review rounds had one cause: a property of the evidence build read from something beside it
  (the records, a literal, the settle log, a link run) rather than from the build. Round 3 enumerated the places the
  branch makes such a claim (20 after its fix), and round 4 found all of them held.

## Measurement

- The bcfishobs counts per species and match class (50 classes; 212,680 rows, 212,059 records) equal every one of the
  12 evidence ledgers since 2026-10-17. They catch a truncated table, not another build's copy. The link run on
  `access_check` and, from #160, a receipt's bytes do tell builds apart.
- The published build's two tables were written 0.6 s after its `visits_link` (2026-11-03T08:32:26.48Z to 27.10Z, in
  0310's order), and are identical in `derived` and `derived_minimal`. That is what ties them to the build.
- The recipe on the restored build, at 20:16 to 20:19Z on 2026-12-05, wrote all 16 v3 tables through
  `knw_publish()`'s column check:
  - fdis_sites 51,587; visits_link 45,529; walks 775,488; bcfishobs_fdis_match 212,680; access_check 2,193
  - bt_use_visits 29,399; ch_mad_visits and ch_rule_visits 24,908; ch_rule_walks 439,509
  - findings.md has the rest.
- With the two tables restored rather than copied in, the run gave byte-identical tables. So did the reruns after
  review rounds 1 and 2. The receipt names the evidence as `version_id` `c746c582…;6a2e28f1…;2e0f0f41…`.
- The restore into a scratch tree holding only the 7 grade records gave both tables back at `e39563a1…` and
  `29371f22…` (20:20 to 20:23Z).

## Evidence

`scripts/logs/habitat/20261205_*_build_ledger.csv` (0290, 0294, 0296 on the restored build); `data/archive_index.csv`
batch `20261205T202007Z-67dff62b`; `review-plan.md`, `review-round*.md`, `review-verdict.md` in this directory.

## Owed

- The `knowledge/fdis/v3` upload, `PUBLISH=TRUE 0299`, stays #219's box, on Al's word.

Closed by: the pull request for branch 365-0299-publishes-knowledge-fdis-v3-from-th
