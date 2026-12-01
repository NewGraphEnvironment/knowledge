# Plan review for #308 (park review, 2026-12-01)

Blockers raised: 1
Owner forks: 0

- Blocker: Phase 3 targeted `research/zotero_database.md`, which holds only the database-read measurements (0 mentions of 0275, 0280 or replace; probed). Folded: the note goes in `scripts/README.md`'s `0275` bullet and `0275`'s docstring.
- Gap: plain `text` fits few of the 42 rows (tables, figure OCR); `table` is the likely main outcome and `ocr` rows need their quote rewritten to the new OCR. Folded into the decisions and Phase 1.
- Assumption: `page` is the printed page, unchecked by 0280; kept. Folded.
- Scope: the three keys appear in no registry or research file 0280 reads; `0280` needs no change.
- Ordering: Phase 3 after Phase 2; new dated logs committed beside the old. Folded.
- Acceptance: statuses of the 42 and the value-in-quote check added. Folded.

## Files the plan names
data/literature_evidence.csv
scripts/0280-literature-verify.R
scripts/README.md
scripts/0275-zotero-attachments-tidy.py
scripts/logs/habitat/20261127_literature_verify.csv
R/literature.R
