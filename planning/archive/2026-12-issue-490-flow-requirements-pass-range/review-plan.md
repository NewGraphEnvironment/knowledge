# Plan review for #490 (batch 81), 2026-12-21

Blockers raised: 2
Owner forks: 1

A `Plan` agent's read of the drafted plan against the issues, the two files and the citing files. Verdicts are the
planning session's.

## Blockers

- **B1, the guard compared against `HEAD`**, so it passed vacuously after any commit. Folded: the base is the branch
  point, for the guard and the sentence enumeration.
- **B2, a superseded statement missed** in "Comparing a need with #42's monthly flows" (the dry-year sentence).
  Checked against `modelled_discharge.md`, "These are normal-year flows": holds. Folded with the replacement sentence
  and the retitle.

## Gaps

- **G1, the first word cut broke the plan's own rule** (that sentence has a date and an issue). The #431 review added it
  so that no fold date would read as a re-read. Folded as a named exception: no such date is on the line.
- **G2, the export budget is tight and had no meaning check.** Folded: enumeration for that file too, "(pass range)",
  and a stop at 3,000 with a report rather than a squeeze.
- **G3, "two audit rounds" contradicts the three** listed below it (the #44 archive has three). Folded.
- **G4, "what was read for meaning" needed exact wording.** Folded, with the #412 archive pointer.
- **G5, the pre-build command could not be run as written** (`soul_published_tree` is a sourced shell function).
  Folded. The reviewer's example of a past failure in `planning/backlog.md` was not found and is not relied on.
- **G6, the new pointer was not on the header.** Folded, dated as the earlier pointer is.

## Assumption

- **A1, `findings.md` was wrong** that `2–8` appears once: `scripts/0230-fdis-load.R` lines 8–9 have `2-8` and `8x`.
  Checked: holds. Corrected.

## Scope

- **S1, owner fork: the script header's old range.** Written under `## Open decisions`. The reviewer recommended a
  separate issue; the plan recommends fixing it here, as two comment numbers with no open pull request on the file.

## Acceptance

- **C1, nothing checked #470 or the 2,980 bound.** Folded.
- **C2, "no added number" was too strict** for a multiset diff. Folded.
- **C3, the public sweep check had no pass mark.** Folded: it exits 0.

## Files the plan names

```
research/flow_requirements.md
research/fdis_export.md
research/README.md
research/segment_low_flow.md
research/modelled_discharge.md
research/window_low_flow.md
scripts/0230-fdis-load.R
data-raw/public_sweep.py
planning/archive/2026-10-issue-44-flow-requirements
planning/archive/2026-12-issue-412-flow-requirements-reverify
```
