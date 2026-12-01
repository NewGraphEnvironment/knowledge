# Task: Backlog move 24: the evidence gate passes again (#308)

Backlog move 24 (batch 34, issue #282): `0280` has exited 1 on every run since 2026-11-26. #217 replaced the scans of
Bjornn and Reiser 1991, Hubert et al. 1985 and Ford et al. 1995 with OCRed copies (`*_ocr.pdf`) and trashed the
originals. The 42 evidence rows with `quote_source` `ocr` that cite them were quoted against an OCR of the original
scans, `0280` now OCRs the replacement with `--force-ocr`, the text differs, and all 42 fail `quote_not_found` (32
Bjornn and Reiser, 8 Hubert et al., 2 Ford et al.; `scripts/logs/habitat/20261127_literature_verify.csv`). If this is
done, `0280` exits 0 and every row's quote is proved against the PDF the group library now holds.

## Decided at the gate

No plan gate in this pane: parked for the coordinator's plan gate (the dispatch lease names this session). Drafted from
the issue, its comments (none ask for anything) and a read of the code and the 2026-11-27 log.

- The replacements carry a text layer, but the plan review (probed 2026-12-01) found plain `text` fits few of the 42 rows: most quote table cells or figure OCR noise. Each row is a three-way choice, `table` (checked against `pdftotext -layout`, the likely main outcome for the Bjornn and Reiser rows), `text`, or `ocr` re-quoted to what the replacement's OCR prints (Hubert's suitability-curve rows 915-921 and 924 likely stay `ocr`).
- Only the `quote_source` and `quote` columns of the 42 rows may change; every value, `page` and `note` is kept (`page` is the printed page and 0280 does not check it), no row is inserted or removed (data row N is file line N + 1). A rewritten `quote` still states every `value_min` and `value_max` (`value_not_in_quote` otherwise).
- The note on the replace procedure goes in `scripts/README.md`'s `0275` bullet and the `replace` action of `scripts/0275-zotero-attachments-tidy.py`, not `research/zotero_database.md`, which holds only the database-read measurements (the review found the plan's first target wrong); the `0280` bullet says an `ocr` row is keyed to its PDF's md5.
- Out of scope: `0280` itself (the three keys are in no registry or research file it reads, so nothing else trips).

## Open decisions

1. **Row 698 (summer chinook depth, `value_min` 30 cm, Bjornn and Reiser Table 4.5).** The replacement prints the
   cell as `230` (the scan's `>=30`), in its text layer and in its OCR alike, so no quote the replacement holds
   states 30 and `0280` reads `value_not_in_quote`; it is the one of the 42 left failing. Options: (a) set the row's
   `kind` to none-valued by blanking `value_min` and keeping the quote as a `qual` row (recommended: the quote
   then proves what the PDF prints, the note keeps the `>=30` reading); (b) delete the row; (c) leave the gate red
   on this row until a clean scan is held. Each changes a stored value, so it is the owner's.

## Phase 1: Re-quote the 42 rows

- [x] List the 42 failing data rows from `scripts/logs/habitat/20261127_literature_verify.csv` (`status == quote_not_found`) into `findings.md`, by key; confirm the live items each hold one PDF (`check_row` passes on the first file of any)
- [x] Iterate against the replacements' OCR sidecars (copy from the main checkout's `data/rag/ocr/`, md5 prefixes 13b15c65, 3af6c0ba, 65dcf580, dated 2026-11-26) and `pdftotext` / `pdftotext -layout`, so the first `0280` run need not re-OCR the 358-page Ford
- [x] Per row choose `table`, `text` or `ocr`; where the passage differs from the replacement's OCR, correct `quote` to what it prints (about 37 rows do), never a value, page or note
- [x] Check each new match lands on the right PDF page (rows 162, 704, 705, 713 and 716 matched loosely in the probe) against the printed `page`
- [x] Confirm the diff touches only `quote_source` and `quote` on these rows

## Phase 2: Run the gate

- [ ] `Rscript scripts/0280-literature-verify.R` from the repo root; exits 0, all 42 `verified_text`, `verified_table` or `verified_ocr` (no `quote_fragment_too_short` or `value_not_in_quote`); allow for the first run's OCR time
- [x] Commit the new dated logs with the rows; the earlier failing logs stay as the record
- [x] If any of the 42 still fails, record it in `findings.md` and fix its row first

## Phase 3: Note the replace procedure (after Phase 2, to record what the run showed)

- [x] `scripts/README.md` `0275` bullet and the docstring of `0275`'s `replace` action: a `replace` of a scan any evidence row quotes is followed by a `0280` run, since a re-run writes other bytes and the OCR text moves with the md5; the `0280` bullet says an `ocr` row is keyed to its PDF's md5

## Validation

- [ ] `0280` exits 0 and its logs are committed
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification of the change: the gate's own run is the proof (each row's quote found in the replacement PDF), and the
diff of `data/literature_evidence.csv` shows only `quote_source` / `quote` cells on the 42 rows.
