## Outcome

The one free member of the habitat-map umbrella (#301): #219's last box, the `knowledge/fdis/v3` upload, run on the
owner's word of 2026-12-22 (v3 goes up first, from the published build, before #491's evidence rebuild). From a
detached worktree of `main` at `12f0bc2`, #219's recipe restored the published build from the run archive, rebuilt the
pass, age and species tables, wrote the set locally, read it, and then `PUBLISH=TRUE` uploaded the 16 tables, manifest
and receipt, and the bucket's FDIS README. The upload was checked against the local write's recorded sha256, bytes
and rows, never the manifest the publish rewrites, and by a credential-free pull. The text that called v3 unpublished
was brought up to date, and so were #219's, #491's, #512's, #277's and #301's bodies and the backlog. The plan-gate
answer moved link's PMTiles member to "closed with what it delivered", with the grade-bearing target-group tiles
added to #301's "To file when reached". Learned in review: a v3 `PULL=TRUE` writes CSVs rewritten from the Parquet,
whose bytes are not the evidence md5s the grade records pin, so the published evidence itself comes back only with
`0336 PULL=TRUE`; the text now says so. The branch review ran five rounds and ended on an enumeration of the 83
claims the branch made.

## Measurement

- Restore: every md5 equal to the published build's (`visits_link` `c746c582…`, `visits_species` `6a2e28f1…`,
  `walks` `2e0f0f41…`, `fdis_sites.csv` `081ef5be…`, `bcfishobs_fdis_match.csv` `e39563a1…`, `access_check.csv`
  `29371f22…`).
- The three species ledgers byte-identical to the 2026-12-05 run, `0294`'s 132 ambiguous placements included, so the
  live flow table had not moved what they read.
- All 16 tables' row counts equal the 2026-12-05 local write (from `fdis_sites` 51,587 to `fdis_age_codes` 126).
- Bucket against the record: 16 of 16 tables equal on sha256, bytes and rows; `recipe_id` `466aada7…` (2026-12-05's
  `857e6150…`, at another commit).
- A local `0299` write took about 11 minutes, most of it the receipt's table fingerprints.

## Evidence

`scripts/logs/habitat/20261223_*_build_ledger.csv`; `findings.md` here holds the per-table sha256, bytes and rows.

Closed by: the pull request for branch 301-tune-the-habitat-definitions-and-review
