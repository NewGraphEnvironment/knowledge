## Outcome

`scripts/0150-store.R` now stops a store build or update on a PDF whose current file has not downloaded
(`R/zot_check_files.R`, #440), and `fraser`'s scanned reports are in the store (#437): 67 replaced by OCRs in the group
library, the store updated and pushed. What had to be learned first: Zotero writes an attachment's hash only when the
file is downloaded or uploaded, so "no hash" does not mean a failed upload, and the plan's stub rule would have passed
the very row the check is for. The check reads `syncState` instead (`research/zotero_database.md`, "An attachment row can
be there before its file"). The installed cred does name a skipped missing file, in a warning after the run, so #440's
"nothing named the gap" was wrong. `0280` still reads a hashless row as a stub (#471).

## Measurement

- Build lists on 2026-12-18: 0 absent files across 14 stores; 2,202 live group PDFs, all hashed and on disk. A row
  still waiting for its file was seen live on 2026-12-19: no hash, `syncState` 1.
- `fraser`: 255 documents to 322, 37,829 chunks to 56,427, `ACTION=check` 322 `ok`, bucket md5 `3436cf01` to
  `1c833ec1`. 62 items gained their first searchable document, 33 of them farmed. No other store's build list takes in
  any of them.
- OCR: 68 scans, 5,069 pages. `--deskew` gave 10 outputs over twice their scans' size (1,027 MB, 224,516 words);
  without it the same 10 were 106 MB with 224,837 words, so those 10 are uploaded without it. One vector map
  (`GRMM2EGV`) gets no text either way and stays out.
- Wrong turns: the first size explanation (JPEG2000, about ten times) held for only six of the ten; the first version of
  the check passed a replaced file whose old copy was still on disk (code-check round 1).

## Evidence

`scripts/logs/rag/20261218_0150_440_guard_*` (the check's six cases), `scripts/logs/rag/*_0275_437_*`,
`scripts/logs/rag/20261219_0150_437_*`, `scripts/logs/rag/20261219_*437*.txt`.

## Owed

- Tick move 53 and batches 72 and 73 in `planning/backlog.md`, with the PR link
- Mark the member rows of #440 and #437 done by hand once the PR has merged

Closed by: the pull request for branch 452-backlog-move-53-a-build-checks-an-upload
