## Outcome

`data-raw/segment_low_flow_flag.R` now reads and checks wet's published trees through the functions wet 0.14.0 exports
(`wet_catalog()`, `wet_catalog_verify()`, `wet_catalog_digest()`) in place of `wet:::`, and refuses an older wet. It
was rerun on wet v0.14.1: the gauge and reach tables came out byte-identical to the tracked ones, both digests were the
recorded ones, and the run record changed only in the knowledge commit and wet's version and commit. Its log gained a
block counting the reach segments whose upstream area wet reads further down the river, and
`research/segment_low_flow.md` states what that does and does not leave unchanged. Learned on the way: `lsof` cannot
show which R sessions have a package without compiled code loaded, so it cannot gate an install over one.

## Measurement

- 24 of the reach's 295 segments, 7.66 km, are on their own line with a lookup polygon coded below them, so wet reads
  their upstream area from further down the river.
- Five of the 24 are in another size class at the main-flow tree's area. With the size classes taken at the tree's
  areas, 0 km change outcome, on either flow source, published or scaled, so no published figure moves.
- Not measured: what the downstream polygon's balance flow on those segments does to the balance's km.
- On wet 0.14.1: 673 tests, 0 failed, 0 errors, 4 skipped.

## Evidence

`scripts/logs/flow_window/20261225_segment_low_flow_flag*`, beside the earlier `20261221_segment_low_flow_flag*`.

Closed by: the pull request for branch 509-segment-low-flow-flag-r-use-wet-s-export
