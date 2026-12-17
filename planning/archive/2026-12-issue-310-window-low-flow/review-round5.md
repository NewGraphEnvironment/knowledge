## Checklist read

code-check.md `## Mechanisms`: "A guard that fails toward pass", "A fixture that cannot reach the failure mode",
"A proxy is not the property", "Verification that reads its own output", "A shared working tree, and what generators
leave in it", "One fact derived twice" and "A guard's scope, escape hatches, and remedies" read in full; the other seven
Mechanisms H3s by their index line only (the changes under review are a merge resolution and prose, no code). No
code-check-r/-shell/-python/-spatial heading names a pattern these changes use. Diff read with git.

## Scope

Outside `planning/`, since the reviewed sha 8b5d5ee9: 4e966bce (planning only) and the merge 562a9fa1 of origin/main
(600f73f5, v0.15.1, #430). Plus the archive README `planning/archive/2026-12-issue-310-window-low-flow/README.md`.

## (a) NEWS.md

`git diff origin/main 562a9fa1 -- NEWS.md` adds exactly the `# knowledge (development version)` heading and the branch's
one bullet above `# knowledge 0.15.1`; main's 0.15.1 entry and everything below it are untouched, and no heading or
bullet is duplicated (headings in order: development, 0.15.1, 0.15.0, 0.14.1).

## (b) Files both sides edited

Merge base 93e2be56. Files changed on both sides since it, outside `planning/`: `CLAUDE.md`, `NEWS.md`,
`research/README.md`. For every file the branch changed (13, the three above included), the +/- lines of
`git diff <base> 8b5d5ee9` equal those of `git diff origin/main 562a9fa1` (hashed per file): the merge carried the
branch's changes whole and dropped none of main's.
- `CLAUDE.md`: main's two additions (the PDF reader hold, the sanitized store log sentence) are present; the branch's
  `window_low_flow_*` entry sits between `ch_mad_use.csv` and `gr_use.csv`, away from main's edits.
- `research/README.md`: main's `pdf_reader.md` row and the branch's `window_low_flow.md` row each appear once.

## (c) Main's changes against the branch's claims

Main changed `CITATION.cff`, `DESCRIPTION` (0.15.1), `R/run_ledger.R`, `data-raw/store_key_map.R`,
`research/pdf_reader.md`, `scripts/0150-store.R`, `scripts/README.md`, `scripts/uv_constraints.txt`,
`tests/testthat/test-run_ledger.R` and store logs. None is named by `research/window_low_flow.md`,
`data-raw/window_low_flow.R`, the NEWS bullet or the CLAUDE.md entry (grep), and none touches
`data/life_history_timing.csv`, wet or HYDAT. The issues the text cites resolve: #448 (low flow on segments, open),
#227, #310.

## Archive README

Every figure checked against its source:
- 46 to 84 %, 42 to 68 %, the 15 BULK and MORR windows, 24 to 34 % against 62 to 76 %, 44 to 58 % against 63 to 77 %:
  `research/window_low_flow.md` lines 11-16.
- 208 gauges, 189 with approved flow, 62,000 window-years, 1,109 of 2,551: log lines 14, 18, 25 (2,551 - 1,442),
  `data/window_low_flow_run.csv`, the CSVs' row counts.
- Buck Creek 08EE013 chinook spawning recomputed: `findings.md` "Hand recomputation" table matches the committed row
  of `data/window_low_flow_gauges.csv` (0.912822, 0.430015, 64.47/31.56, 33.87/15.67, 71.91/33.25).
- HYDAT 2026-10-19, wet 0.13.1 at 3600344, run at cd140b5: run record and log lines 2-3; cd140b5 is
  `data-raw/window_low_flow.R`'s last commit.
- Byte-identical reruns: research header, `findings.md` line 59, `progress.md` line 80, `review-enumeration.md` row 2.

Privacy: no home path, host name, service name, credential or private repo in the README or any archive file (grep);
`python3 -I data-raw/public_sweep.py tree` and `commits` both report no hits (the merge and archive commit messages
included).

## Clean

No issues found.
