## Outcome

`scripts/0325-publish.R` now describes the run it publishes and can publish the thresholds set alone (#219, member 1
of #301). Every row of both sets carries `link_tokens`, link's build in its own output tokens read from the grade
records (`cut-min acc-v5 grad-seg q-fwapg` for the minimal network the published run `20261103_0838` was tuned on).
`config` stays `default`, defined as the link bundle whose parameter names the values use (Al's choice at the plan
gate, 2026-12-01). The notes and descriptions name the network, link run and tuning run from the same records.
`ONLY=thresholds` holds each thresholds row to its key's tracked grade record instead of the ignored grade table, and
reads no database, so `knowledge/thresholds/v1` can be uploaded from any clean checkout. Both modes hold the records
to the evidence ledger's flow load and tokens, and each record's tuning run to its summary's. `data/thresholds.csv`
gained the column, so the chinook and methodology bundles were rebuilt on m4 (the published build's host).

What was learned: the review rounds found three cases of one mechanism (a fact about the published values read from
another artifact or a wider key set than the values themselves): the ledger's tokens parsed with an assumed line
shape, the tuning run taken from the records while the values come from the summaries, and the grade set's run
taken over withheld keys. Round 4 enumerated all 33 published values against their sources. The bundle rebuild
turned up a host-state pitfall: m4's main checkout holds the archived `fdis_sites.csv` (`2de46c60`), while #231's
bundle had pinned the copy with the site span (`081ef5be`, only in m4's `knowledge-231` worktree). A rebuild from
the main checkout silently dropped two example columns; the slot-by-slot comparison caught it.

## Measurement

- `ONLY=thresholds` with the database unreachable reproduces `data/thresholds.csv` byte for byte once the new last
  column is stripped; `data/thresholds_groups.csv` is unchanged.
- Full mode on m4 (the round 3 commit): 43 threshold rows, 250 group rows, grades for 5 keys (CO and WCT withheld),
  13,841,252 segment rows, and the same `data/thresholds*.csv` md5s as the branch. The note, provenance and receipt
  all name tuning run `20261103_0838`.
- Bundles against their previous versions: `chinook_rearing.rds` differs only in its thresholds slot and `meta`;
  `method.rds` only in `meta` and settings row 12's note (changed in `settings.csv` after its last build). The
  first method rebuild also differed in two example-site columns, traced to the `fdis_sites.csv` above and rebuilt.
- `devtools::test()`: 0 fail, 2698 pass. Articles rendered on main and the branch: the text differs only in the
  methodology article's build line.
- Mutation checks of each new refusal (a record's rule, acc token, flow load or tuning run changed, a record removed,
  `ONLY=both`): each refuses.

## Owed

- Mark the first three Proposed boxes in #219's body done by hand once this PR lands; the umbrella row (#301)
      needs no change.
- `PUBLISH=TRUE 0299` → `knowledge/fdis/v3`, on the database host, by the recipe in #219's body (`0336
      PULL=TRUE`, `PLACE=FALSE 0230`, `ONLY=passes 0240`), then tell the private detection package's issue.
- `PUBLISH=TRUE ONLY=thresholds Rscript scripts/0325-publish.R` → `knowledge/thresholds/v1`, checked against its
      manifest once it lands (any clean checkout with AWS credentials).

Before the `0299` upload, settle which `fdis_sites.csv` v3 carries. #219's recipe keeps the archived `2de46c60`, but
since #231 the methodology bundle pins `081ef5be`, which has the site span (`upstream_route_measure`,
`flag_span_capped`).

Closed by: the pull request for branch 219-0325-names-the-minimal-network-and-can-p
