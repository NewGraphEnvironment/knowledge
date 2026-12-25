# Plan review for #528, 2026-12-25

Blockers raised: 0
Owner forks: 0

A Plan agent read the plan, the script, the draft and the six issues against the tree, GitHub and the Zotero library. Each
finding was checked before it was folded.

1. **Gap, folded.** Batch 93 left out `scripts/README.md`, `research/README.md` and `inst/NOTICE.md`, which describe the script's wet
   version, its log and the areas it prints. Added, with the version guard's rise to 0.15.0. That makes moves 73 and 74 a
   `CLASH` on the first two, now named in the plan as no wait.
2. **Gap, folded.** `0275` refuses a merge into a record with no stored PDF. Recounted: 18 of the 67 groups hold no PDF on
   any record, 7 of them no attachment at all, and 11 hold a record with a note. Batch 92 and the umbrella say so, and the
   script joins the Touches line, with `research/README.md`.
3. **Gap, folded.** #303 also runs `0310` and `DEV=1 0320` on link's new minimal build, so it may answer #520 first. Named
   in batch 46 and in the edit to #520.
4. **Ordering, folded.** `/code-check` stood after the commit that deletes the checks' inputs. It now comes before it.
5. **Gap, folded.** The research issue's draft had no name, and the scan reads only `umbrella_*.md`. Named.
6. **Gap, folded.** #482's body named no move. It is a fifth body edit.
7. **Acceptance, folded.** #482 could be left open in a ticked batch again. The gate now recommends closing it with the left
   groups recorded, and says what the plan writes if it stays open.

Clean: #482 placed beside #521 and not closed; #527 open now; the models and grouping; the Zotero counts, releases,
manifests and dates; the closed list; the waits; the placed count; the script on a copy. Not read in full by the review: most of
the other 53 open issues, of which about 25 had their task lists or opening text read.

## Files the plan names

planning/backlog.md
data-raw/zotero_duplicate_groups.py
data/zotero_duplicate_groups.csv
data/zotero_attachment_verdicts.csv
data/zotero_library_triage.csv
data/zotero_library_merges.csv
data/zotero_key_map.csv
data/corpus_tags.csv
scripts/0275-zotero-attachments-tidy.py
research/zotero_libraries.md
research/README.md
scripts/README.md
CLAUDE.md
data-raw/segment_low_flow_flag.R
research/segment_low_flow.md
data/segment_low_flow_run.csv
data/segment_low_flow_reach.csv
data/segment_low_flow_gauges.csv
inst/NOTICE.md
research/fdis_export.md
