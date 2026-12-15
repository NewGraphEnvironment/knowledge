# Plan review of #395 (move 39), 2026-12-14

Blockers raised: 0
Owner forks: 1

A Plan agent's read-only review of `task_plan.md` against the issues and the code. Each claim was probed before it was
folded in. "The `0275` rows will work as proposed."

| # | class | finding | probe | verdict |
|---|---|---|---|---|
| 1 | Acceptance | `0150` prints counts and dropped origins, no added list | read `0150-store.R` | folded: origin sets saved before, diffed after |
| 2 | Acceptance | one search per store proves neither that each scan is in, nor that it has text | a search returns top-k regardless | folded: chunk and word counts for all 20 |
| 3 | Acceptance | page and word counts miss a blank or sideways page | accepted on ocrmypdf's help text as quoted; not reproduced | folded: per-page `pdftotext` check |
| 4 | Ordering | a store pulled in Phase 1 and pushed hours later can overwrite a newer bucket copy | read `crd_store_push()`: only the manifest has an ETag guard | folded: pull again before each update |
| 5 | Ordering | logs are pushed before they are swept, and the sweep skips `scripts/logs/` | read the sweep: exempt; `tree` already reports db 1, host 33, private_repo 12, project_repo 5 | folded: read logs before any commit; baseline counts |
| 6 | Gap | a one-item `dc:replaces` written as a list never reads done | read `do_patch`: exact comparison; rows 111 and 113 use a string | folded |
| 7 | Gap | a failed `relabel` is still followed by trashing the old item | read the loop: it records the failure and goes on | folded: read the snapshot's parent back |
| 8 | Gap | under option (a) the existing `JXYDYBQF` row's `why` goes false; (b) and (c) lack the steps | row 65 says both other items stay | folded |
| 9 | Assumption | the expected counts can be exact | snapshot read with the write-ahead log: 514, 55, 209, 115 live PDFs | folded: `bull_trout_grayling` 208 to 209 |
| 10 | Gap | no `NEWS.md` entry, `0280` logs not committed, member notes to append to | read the plan | folded |
| - | Unverified | Zotero may rename an attachment file when its parent's title or date changes | not reproduced either way | folded as a check after the sync |

Owner decision: #318 only, already under `## Open decisions`. Under option (a) the issue's "one reference with one key"
is restated. The two printed years that move under #417 follow the issue's own instruction and are not an open choice.

Held on checking: the 20 scans (one live PDF each, 1,183 and 276 pages, no text); the four `CITATION.cff` values; only
the grayling scan is quoted; no other store list holds any of the 20; renaming a scan loses no report id, which the items
carry.

## Files the plan names

```
CLAUDE.md
NEWS.md
data/literature_evidence.csv
data/peace_members.csv
data/zotero_attachment_verdicts.csv
research/grayling_movements.md
scripts/README.md
scripts/0150-store.R
scripts/0153-reports-to-zotero.py
scripts/0275-zotero-attachments-tidy.py
scripts/0280-literature-verify.R
planning/archive/2026-10-issue-56-public-flip/public_sweep.py
```
