## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 sections under `## Mechanisms`, plus "Documentation Staleness"; the other headings not read.
- `code-check-r.md`: "Regenerated binaries churn git even when nothing changed"; the other 141 headings not read (the diff's only R change is a comment).
- `code-check-spatial.md`: "FWA lookup area follows watershed codes, so side channels get the river's" and "A relation between FWA watershed codes is not a place"; the other 101 headings not read.
- `code-check-shell.md`: none of its 79 headings (the diff holds no shell code outside planning notes).

index, diff and changed files read from file

## Clean

No issues found.

What was checked, against its source:

- The sentence round 1 changed, on how the five changed-class segments read on the balance as published, and its copy in `progress.md`: both match the run's per-segment table on the gauge and the size-class readings.
- Class per segment recomputed for all four balance readings: it matches the parquet, no size-class reading changes class between the old and new size class of the five, and the earlier balance flow rebuilt from the 2026-12-25 areas gives the 2026-12-26 km, segment counts and change count of 10 back, moving two segments (0.887 km) on the scaled readings only.
- The unchanged sections of `research/segment_low_flow.md` against the new log and reach table: none is made false by the rerun.
- The published September parts: `area_source` reads `mainflow_tree` on the 24 balance rows and on no routed row, the balance is the default on none of the 24, and both sources' flows equal the run's.
- The statements about `wet` against its write-up, NEWS and depth report at v0.17.3 and issues 374, 387, 388 and 392.
- The log against the 2026-12-26 one, the run record, the four moved rows, the README row, the NEWS bullet and the script header.
- Private text (home paths, host names, private repository names): nothing found.
