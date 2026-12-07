# Code check round 2: backlog sweep #392 (branch `392-backlog-sweep-2026-12-06`, base origin/main 69c6ec71, head 0ac1048a)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 `## Mechanisms` H3s, table rows skipped (evidence blocks skimmed). None of the
  "Rules that stand alone" sections read in full: the diff is planning markdown only, and none applies.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read in full (all unread). The diff
  holds no R, shell or spatial code, so no heading names a tool, shape or pattern it uses.

## Checks run

- `backlog_moves.sh list`, `next` (prints `/planning-init #232`), `lanes`, and `unplaced` over every open issue
  (`gh issue list --state open`, 83 including the umbrellas #394 and #395), all read-only on the real file. `unplaced`
  prints only #392, the pass's own issue.
- `lanes`: the four new clashes (28–39, 28–40, 35–39, 36–40) each settled by a `waits on` edge in the Moves table;
  the edges the `**Verified:**` paragraph and the batch sections assert (8 on 38, 25 on 39, 28 on 39 and 40, 36 on 40,
  39 on 35) match the table, and none forms a cycle.
- Masking (round 1's fix b): every open issue named in the non-provenance text (prose, members, Order cells other than
  `tracking` and `gate`) of more than one unticked batch. The new issues (#318, #380, #381, #383 to #387, #391) each
  sit in their home batch only; #318's other mentions are all in ticked batch 47 or `**Verified:**` paragraphs. The
  six multi-batch hits (#64, #90, #372 to #375) are all in text this diff does not touch.
- Every Touches path in batches 56 to 60 exists on origin/main (`git cat-file -e`).
- Premises re-checked at origin/main: `R/fiss_nfc.R:67-68`, `R/fiss_visits.R:90-91`, `scripts/0250-fiss-evidence.R:300`
  and `:374`, `scripts/0225`'s uncommitted-input refusal (lines 60-61), `scripts/0310-evidence-build.R:423-428`,
  `data-raw/grayling_workbook_use.R:100,172`, `R/bcfishobs_match.R:38`, `data-raw/workbook_bcfishobs_class.R:48`,
  `scripts/0156-rag-dedup.R:29` against its line-120 message, `research/stream_temperature.md`'s header.
- Data: `data/fiss_site_species.csv` holds 120 fractional `n_caught`, all report 17042, RSC 30 / LNC 29 / LSU 29 /
  LKC 23 / NSC 9, summing 23,801.4; 52 "Trout Perch"/"Peamouth" rows. `data/fiss_evidence.csv` holds exactly three
  rows of report 17042 (17042:72, :77, :79), each GR, `n` 1 and `n_caught` 1, so round 1's fix (a) is now true in
  batch 56's clause, task_plan.md, review-plan.md and #391's body; no file in `planning/active/` or the backlog still
  says the table holds no row of the report (only review-round1.md quotes the old wording, as the finding).
- Issues read: #318, #380, #381, #383 to #387, #391, #394, #395, and fresh's open loader issue on bcfishobs. Each
  figure the new sections quote (1,962 s against 327 s; 448 of 4,759; 375,959 records, 2026-10-10; 2,953 of 25,579,
  11.5 %; 957 units; the three catalogue items and the 2023 citing report; the three scans, two in `species/coho`;
  1,079 prose words) matches its issue. #394's and #395's bodies match task_plan.md's drafts. #232 and #382 carry
  `in-flight`, as the plan's claim says.
- Singles: 13, as the placed count says. No stand-in umbrella number outside findings.md's provenance sentence.
- Private facts: none in the new text (no host, port, login, credential path, home path or private repo link).

## Clean

No issues found.

index, diff and changed files read from file
