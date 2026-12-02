## Outcome

`0280` exits 0 again: all 1,304 evidence rows verify against the PDFs the group library holds. The 42 `ocr` rows citing Bjornn and Reiser 1991, Hubert et al. 1985 and Ford et al. 1995 (whose scans #217 replaced with OCRed copies) were re-quoted against the replacements, changing only `quote` and `quote_source` (table 27, text 12, ocr 3) and, to keep each note true to its quote, the notes of nine rows. The replacements' text layer garbles table cells, so most quotes print what that layer holds. Row 698 (summer chinook depth `>=30`, printed as `230` in the replacement) became a `qual` row with no value, the owner's answer at the plan gate. The `0275` bullet in `scripts/README.md` and the docstring of its `replace` action now say a `replace` of a scan any evidence row quotes is followed by a `0280` run, because the OCR text is keyed to the PDF's md5.

## Measurement

Before: 42 of 1,304 rows `quote_not_found` (2026-11-27 log). After: 0 failing (`verified_ocr` 117, `verified_table` 337, `verified_text` 783, `none_row` 60, `verified_abstract` 7). Code-check ran three rounds: the notes left describing the old OCR misreads were the one recurring defect (4 rows in round 1, 3 more in round 3, whose enumeration walked all 42).

## Evidence

`scripts/logs/habitat/20261127_literature_verify*` (failing) and `scripts/logs/habitat/20261201_literature_verify*` (passing).

Closed by: the pull request for branch 308-backlog-move-24-the-evidence-gate-passes
