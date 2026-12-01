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
