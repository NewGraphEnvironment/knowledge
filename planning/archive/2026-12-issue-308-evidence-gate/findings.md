# Findings — Backlog move 24: the evidence gate passes again (#308)

## Issue context

Backlog move 24 (batch 34), issue #282: #217 replaced the scans of Bjornn and Reiser 1991, Hubert et al. 1985 and
Ford et al. 1995 with OCRed copies and trashed the originals. 42 evidence rows quoted with `ocr` against the original
scans fail `quote_not_found` in `0280`, so it exits 1 on every run (32 Bjornn and Reiser, 8 Hubert et al., 2 Ford et
al., on the 2026-11-27 log). Proposed: re-quote each against the replacement (`text` where its text layer carries the
passage, else `ocr`), rerun `0280`, and note in `research/zotero_database.md` that a `replace` of a quoted scan is
followed by a `0280` run.

## Probes at the plan

- The replacements have a text layer: `pdftotext` characters 147,803 (Bjornn and Reiser, 29 pages), 71,531 (Hubert),
  624,745 (Ford); 156 rows in the table are `ocr`, 114 of them pass.

## Result of the re-quote (2026-12-01)

- Final source of the 42 rows: table 27, text 12 (plain `text`: Ford 954/955, Bjornn 162, 635/636, 704, 705 and Hubert Fig. 1 coordinates 915-919), ocr 3 (Hubert Fig. 3, rows 920/921, and Bjornn 714).
- The replacements' text layer is itself garbled in cells (`224` and `230` for a depth column, `3-122` for 30-122): quotes were corrected to what the text layer prints, or, where tesseract's sidecar reads a cell better (714, 920/921), `ocr`. A bracketed `[8-12]` insert stands for the fused `812` in 635/636.
- Gate run 2026-12-01: 1304 rows, 1 failing: row 698, `value_not_in_quote` (the replacement prints the depth `>=30` as `230`). Everything else, registry, research files and grids passes. See Open decisions in `task_plan.md`.
- Only `quote` and `quote_source` changed, on 42 rows; no row inserted or removed.
- Printed page against PDF page: the extracts' PDF pages run printed 84 -> 2, 91 -> 5, 94/95 -> 7, 113 -> 16, 114 -> 17, 129 -> 24; the matches land on those.

- Final gate run 2026-12-01 after row 698 became `qual`: 0 failing of 1304.
