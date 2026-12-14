## Outcome

`research/stream_temperature.md` was re-read against every source it describes: the Nechako and Skeena model code (the two Nechako repositories and the Skeena upstream at its newest commit), both rendered memos, the Zenodo records, the cited issues, wet 0.11.0, link 0.107.1, the evidence table, the group library's temperature collection and the `temperature` store. It is rewritten with an "as of" on each figure and a verdict-free statement of what each model contains (the owner's answer to decision 1), a new section on what wet now does for the same limits, and "New Graph" for the company. Wrong or unsupported claims found and fixed: the `y_mis` filter's mechanism (it trims the printed coefficient table, not predictions), the "30–60× the network size" figure (no network size stated; replaced by the computed correlation at 300 km), the WCT 570–600 figure (575–600; 570–600 is the Colorado River cutthroat row), the package list, "the three share one structure" (22 is a logistic curve), 306 stations (344), the evidence and Zotero counts. The README row was edited to match.

## Measurement

`research_check.sh` went from `FLAG age` (1,079 prose words, verified 2026-10-06) to `OK` (1,960 words, verified 2026-12-07). `/code-check branch` ran five reviewer rounds with 10, 5, 16, 6 and 5 findings, all fixed; rounds 3 and 4 each found a defect inside the previous round's fix (the same mechanism every time: a scope word written for one member of a set that the sentence covers), so it ended on round 5's enumeration of the file's 105 sentences and rows (85 with a number, date, reference or scope word) and 13 copies elsewhere in the branch. The review's wrong turns are in the round files: a Skeena share derived from `K` instead of the memo's `y_mis` row, a Weigert Creek sentence reworded three times and cut to a pointer, and two fixes that copied a suggested wording without the source's qualifier.

## Evidence

`planning/archive/2026-12-issue-383-stream-temperature-reverify/review-round*.md`, `review-verdict.md` and the claim table in `findings.md`.

Closed by: the pull request for branch 383-research-stream-temperature-md-re-verify
