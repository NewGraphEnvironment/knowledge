## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 sections under `## Mechanisms` (table rows skipped), plus "Documentation Staleness", "A stored value is not wrong just because the raw number looks wrong" and "A `"<>"` criterion counts a formula's `""` as filled"; the other 22 headings not read.
- `code-check-r.md`: "Regenerated binaries churn git even when nothing changed"; the other 141 headings not read.
- `code-check-spatial.md`: "FWA lookup area follows watershed codes, so side channels get the river's" and "A relation between FWA watershed codes is not a place"; the other 101 headings not read.
- `code-check-shell.md`: none of its 79 headings (the diff holds no shell code outside planning notes).

index, diff and changed files read from file

## Findings

- **[severity: bug]** research/segment_low_flow.md:122-123 — "on the balance as published four are clear and the one at 97 km is under it in a normal September" is false for the file's main reading of the balance as published.
  - In `data/flow_window/segment_low_flow.parquet`, the four segments at 52.9 to 54.9 km on `wet_balance` have `class_gauge_published = under_dry_only` (under 1 m³/s in a dry year). Only `class_size_published` is `clear` (September flow 2.93 m³/s).
  - The gauge reading is what the table row "balance, as published" (line 73) shows, and what the file leads with. The log agrees: at 50 to 60 km, `wet_balance` `gauge_published` is `d10.0 c0.0`, and `size_published` is `c10.0`.
  - A reader is told that 2.02 km are clear on the balance as published, while the table counts them under the need in a dry year.
  - The closing "The gauge readings use no size class" does not scope the sentence before it.
  - The other halves hold on both readings: all five are under in a normal September on routed flow and on the scaled balance, and the 97 km segment is under as published.
  - Fix: say the four are clear on the size-class reading, and under only in a dry September on the gauge's ratios.
  - `planning/active/progress.md` (the "Phase 2" bullet, "four of the five changed-class segments are clear") carries the same unscoped wording.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Everything else checked against its source holds:

- The four moved rows of the reach table, the run record, the log differences and the research table row.
- The rebuild of the earlier balance flow: it returns the 2026-12-26 km and change counts on all four balance readings, and moves only the two segments on the scaled readings.
- No size-class year changes on any of the five.
- The published September parts: `mainflow_tree` on the 24 balance rows only, the balance the default on none, and both sources' flows equal to the run's.
- The statements about `wet` against its write-up, depth report and issues (374, 387, 388).
- The script header, the README row and the NEWS bullet.
- The private-text check (home paths, host names, private repository names) found nothing.
