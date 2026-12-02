## Checklist read
code-check.md (mechanisms: proxy vs property, verification that reads its own output, written data outlives the fix), code-check-r.md (CSV reads, `$` partial matching), code-check-python.md (docstring-only edit, nothing executable changed).

Method: parsed base and branch data/literature_evidence.csv with a CSV parser (1304 rows each); diffed every column. Changes are confined to quote and quote_source, plus row 698 (kind/bound/value_min/unit/note) and the notes of rows 712, 714, 715, 718. No other field moved. Checked every value_min/value_max of the changed rows against its quote, the run log (20261201_literature_verify.csv: 1304 rows, no failing status; every changed row is verified_text/table/ocr), and R/literature.R validation (a qual row must carry no value: row 698 has blank value_min/value_max/bound/unit, so it passes).

## Clean
- Every value in the re-quoted rows appears in its quote (rows 915-921 appear only as tick-label digits, already accepted).
- Notes on 712, 714, 715, 718 match their quotes. Row 715's note states that the replacement prints 72-81 and that the scan's 78-81 is kept; it says so openly and the row's value (8-10 cm/s) is unaffected.
- scripts/README.md and the 0275 docstring match 0280's behaviour (OCR cache keyed to the PDF md5; a replaced scan needs a 0280 re-run).
