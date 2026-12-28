# Issue #537: the public sweep's tree mode failed on three lines of `.gitleaks.toml`

## Outcome

`data-raw/public_sweep.py tree` passes again. The three hits were the secret scanner's own pattern for a value to pass
over, not secrets. `ALLOWED` holds one entry for `.gitleaks.toml`, whose text is the whole run of characters the
script's `token()` reads around the match, so a reference anywhere else in that file still reports. The plan review
found that the planned proof would have passed with no allowance at all, because the three existing lines already
exited 1: each planted case therefore starts from the untouched file, after the clone has exited 0, and counts only
when the one hit is the planted line.

## Measurement

- `tree` on the checkout: 3 hits and exit 1 before, no hits and exit 0 after.
- Scratch clone: the untouched file exited 0; each of 6 planted cases reported its 1 line and exited 1; with the entry
  removed, the 3 lines reported again; under a control allowance of the bare matched scheme, the planted new-line
  reference passed, so the cases can tell the two allowances apart.
- The shared template: the run is on 3 lines in each of the 2 template copies read.

Closed by: the pull request for branch 537-public-sweep-py-tree-fails-on-main-three
