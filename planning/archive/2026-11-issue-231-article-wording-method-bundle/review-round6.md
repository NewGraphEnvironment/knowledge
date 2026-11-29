## Checklist read

From the shared conventions' code-check.md, the headings in its table of contents, with these weighed against the diff: "Verification that reads its own output", "One fact derived twice", "Written data outlives the fix", "Serialization loses meaning silently", "A proxy is not the property". The CLAUDE.md section "One discipline: everything here is public" was applied to the row text.

Scope: `git diff 8582e37d...HEAD` outside planning/ is 36 rows appended to data/archive_index.csv (batch 20261129T005822Z-df34a038).

## Clean

What was checked, and how:

1. **Every source_md5 matches its local file.** `tools::md5sum()` of all 35 rows that name a source agrees with the row. That covers the 7 grade tables. Their rows hold the record's `grades_md5`, and it matches the uncompressed table. It also covers the 7 records, 7 curves and 7 segments under data/tune and data/compare, and the 7 evidence files under data/fdis/derived and data/fdis/build. The MANIFEST row names no source, so it was checked by recomputing instead: `.knw_md5_text()` of the manifest built from the 7 evidence rows' md5s and file names gives `cf4f0020bcef6e5cbe2ce4792cbfbf21`, which is the batch's evidence id and the MANIFEST's md5.
2. **The 28 tune rows reuse earlier uploads, and the 8 evidence rows are new.**
   - Each tune row's object path has an earlier row. In the latest of those, version_id, object_md5, source_md5 and bytes all equal the new row's, so nothing was sent again.
   - The 8 evidence rows sit under one id, `cf4f0020…`. No earlier row carries that id, and none of their version_ids appears earlier.
   - The restore would choose this batch. I ran `.knw_archive_batch_rows()` on HEAD's index, with this checkout's records and its local curve and segments. For all 7 keys it picks batch 20261129T005822Z-df34a038, evidence `cf4f0020…`. It picks the same batch with no local files. The candidate batches (1103, 1113, 1120, 1129) hold identical tune object/md5 sets, so the `tail(cands, 1)` branch applies and the newest batch wins. The published-batch fallback (1113) is never reached.
   - `knw_archive_pull()` then restores the evidence rows with `evidence_id == cf4f…` and `key` NA. Those carry the new fdis_sites.csv md5 (`081ef5be…`).
   - data/fdis/derived holds no evidence_receipt.json, so the build correctly has no receipt row, as in the 7fa6 batch.
3. **No private facts.** The new rows hold only repo-relative `data/…` sources, the `archive/knowledge/…` object keys already used throughout the index, run and evidence ids, md5s, byte counts and S3 version ids. None names a host, a home path or a client.

No findings.
