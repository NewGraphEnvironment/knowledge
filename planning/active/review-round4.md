# Code-check round 4 of #354

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms` (table rows and evidence blocks skipped), and "Documentation Staleness"; 24 other headings not read (no code, config or security surface in the diff).
- `code-check-shell.md`: "`gh` CLI", "A list read page by page repeats an item when the list grows between pages"; 75 not read (the diff holds no shell).
- `code-check-r.md`: none; 136 not read (the diff changes no R; the R it cites was read on `origin/main` as a source, not reviewed).
- `code-check-spatial.md`: none; 101 not read (no spatial code).
- Index, diff and changed files read from file.

Sources: `origin/main` 3f725956 (fetched this round); the parser run on the branch file (`list`, `next`, `free`, `prwaits`, `lanes`) and on `main`'s file with `BACKLOG_ROOT`; `gh` reads of #177, #219 (body and its edit history), #301, #338, #339, #345, #348, #349, #357, #358, wet#279, wet#266, PRs #319 and #347, and open-issue and open-PR searches of cred and wet, all taken 2026-12-05 UTC.

## Enumeration

### 1. Round 3's failing claims, re-read from their sources

| round-3 finding | fix | source re-read | verdict |
|---|---|---|---|
| 1. cred and wet "none open" on the new batches' subjects | the `**Verified:**` paragraph, batch 46, `task_plan.md` and `findings.md` now name wet's issue on mean annual discharge on link's minimal network and its in-flight balance republish; #177's batch 46 gains the same sentence | wet#279 open, filed 2026-12-04T04:53Z, says knowledge "reads discharge from fwapg" on the minimal network; wet#266 open, label `in-flight`, branch `266-backlog-move-28-…` on wet's origin; cred's only open item is cred#78 (a vignette), no open PR | holds |
| 2. #219 "its two uploads wait on Al's word" | `planning/backlog.md:141`: thresholds `v1` uploaded 2026-12-04, `knowledge/fdis/v3` waits on Al's word | #219: the `PUBLISH=TRUE 0325` task ticked, "Uploaded 2026-12-04"; the v3 task unticked, "Blocked (2026-12-04) … Al to decide which" | holds |
| 3. #301's members row for #339 stale | #301's row now reads "Check that a fresh `PULL=TRUE` restore gives the `fdis_sites.csv` with #231's site span (`081ef5be…`), which the archive's batch of 2026-11-29 already stores" | #301 body as fetched; `data/archive_index.csv`'s batch `20261129T005822Z-df34a038` | holds against the archive; but see Finding 1 (#219 records the check as already run) |
| 4. batch 49 widened #338's claim to all three stores | `planning/backlog.md:884`-`:886`: "`fraser`'s and `pine`'s harvest-named documents join their Zotero items only through a 49-row hand map of key-named files to report ids, and `peace` is key-named" | #338's Problem bullets, word for word on scope; `data/zotero_key_map.csv` (49 rows, `file,zotero_key,report_id,…`, no harvest-named file); `scripts/0154-corpus-tag.R:88`-`:97` (the map joins key-named files to report ids) | holds against #338, its source; the sentence now names the map's direction, so it no longer contradicts the code |

### 2. Every sentence `bad46f56` wrote or changed, and the GitHub text

| place | claim | source | verdict |
|---|---|---|---|
| `planning/active/findings.md:20` | cred has nothing open on a snapshot or a store's item record | cred open issues and PRs: only cred#78 | holds |
| `planning/active/findings.md:20`-`:22` | wet has an open issue on mean annual discharge on link's minimal network, which takes this repo's tuning to read fwapg's discharge | wet#279 title and Problem | holds |
| `planning/active/findings.md:21` | wet's balance republish in flight, on batch 46's subject | wet#266 `in-flight`, its branch on origin; its batch republishes the segment tables | holds |
| `planning/active/findings.md:22` | found by code-check round 3; the report first said none | `review-round3.md` Finding 1; `backlog_draft.md` | holds |
| `planning/active/task_plan.md:98` | wet's issue: thresholds tuned on the discharge link classifies on | wet#279's title | holds |
| `planning/active/task_plan.md:98` | "which the evidence build does not" (read fwapg) | `scripts/0310-evidence-build.R:302`-`:311` reads `discharge.fwa_v1_segment_monthly` and calls `knw_link_flow()`; `R/link_flow.R:58`, `:129` default `q = "discharge.fwa_v1_segment_monthly"`; no `fwa_stream_networks_discharge` in `R/`, `0310` or `0320` | holds |
| `planning/active/task_plan.md:98` | the republish "changes the segment flows the evidence build reads" | wet#266's batch: one set of outputs and segment tables and one publish; the evidence reads wet's database load of those tables | holds once the new build is loaded (the instructions file's "The segment flows can change under a run" is that step); a warning, not a timing claim |
| `planning/backlog.md:77`-`:78` (`**Verified:**`) | wet's open work on batch 46's subject: the minimal-network discharge issue and the in-flight republish | as above | holds (not exhaustive: wet#232, a newer provincial pin, and wet#284, bundles on the blended build, are also open on wet's flows; the sentence quantifies over neither) |
| `planning/backlog.md:78` | cred's on the new batches' subjects: none open | cred#78 only | holds |
| `planning/backlog.md:141` | #219's code merged in PR #319 | PR #319 merged 2026-12-02T15:48Z | holds |
| `planning/backlog.md:141` | `knowledge/thresholds/v1` uploaded 2026-12-04 | #219's ticked task | holds |
| `planning/backlog.md:141` | `knowledge/fdis/v3` upload waits on Al's word | #219's Blocked note: Al to decide the source of six tables and the evidence receipt | holds |
| `planning/backlog.md:829`-`:832` (batch 46) | wet's open work, as in `task_plan.md:98` | as above | holds |
| `planning/backlog.md:884`-`:886` (batch 49) | as in table 1, row 4 | #338 | holds |
| #177, batch 46 "Why here" | the same wet sentence, word for word as batch 46 | #177 body (updated 2026-12-05T03:00Z) against `planning/backlog.md:829`-`:832` | holds |
| #301, members row #339 | the new row text | `data/archive_index.csv` | holds against the archive; Finding 1 |

### 3. Round 3's rows a round-3 fix could have moved, re-run on the current file

| row | re-run | verdict |
|---|---|---|
| `**Verified:**` paragraph (`planning/backlog.md:69`-`:82`): 88 issues, the 10 unplaced, the premises on `origin/main`, link's open work, the research-file check, the placements, #281 in PR #347, no closures, move 8's opening | text unchanged outside lines 77-78; premises re-read (`0310`, `R/link_flow.R`, `data/archive_index.csv`, `data/zotero_key_map.csv`); PR #347 merged 2026-12-04T17:29Z; `list` places #346, #348, #349, #318 as stated | holds, except "no closures", which Finding 1 bears on |
| Batch 46 (`planning/backlog.md:812`-`:838`) | `list`: row 8 `open`, batches 13, 23, 46, 6 issues, waits 12, 13, 19, 27, 32; `lanes`: CLASH 8 13 and CLASH 8 27 both ordered; Touches paths resolve (no UNKNOWN) | holds |
| Batch 49 (`planning/backlog.md:880`-`:897`) | row 34 waits on 23; CLASH 23 34 (`scripts/0150-store.R`), CLASH 11 34 (`scripts/0154-corpus-tag.R`) both ordered; Touches resolve | holds |
| Habitat-map track line (`planning/backlog.md:140`-`:143`) | #219 as in table 2; #339 against #219's body | Finding 1 |
| Parser over the whole file | `list` rc 0; `next` = #307; `free` = #307, #342; `prwaits` empty; `lanes` differs from `main`'s only by the six new pairs and the widened 8-27 round 3 listed; every CLASH a changed or new move takes part in is ordered by `waits on`. Three pairs are unordered (23-29, 23-30, 23-31, all `research/README.md`), identical on `main`'s file and covered by the row rule at `planning/backlog.md:156` | holds |
| Private references | `git diff 3f725956...HEAD` added lines grepped for host names, home paths, ports, service names and the worktree #219 names | none |

## Findings

- **[severity: fragile]** `planning/backlog.md:141`-`:142`, and the pass's GitHub text for #339 (#301's #339 row; #339's "Status at the 2026-12-04 backlog pass" paragraph) — All three present #339's restore check as the ask still open ("the restore check is the one ask still open"; "now a check that a fresh `PULL=TRUE` restore gives the `fdis_sites.csv` the methodology bundle pins").
  - #219's body has recorded the check as run since 2026-12-04T17:25Z (its edit history), hours before the pass's commit (2026-12-05T02:36Z) and its edit of #339 (02:43Z). Its Blocked note says that on a clean checkout of `main` at `15a08d58`, `0336 PULL=TRUE`, `PLACE=FALSE 0230` and `ONLY=passes 0240` ran clean, "and the restored `fdis_sites.csv` already reads `081ef5be…`".
  - `ONLY=passes 0240` writes only the pass and age CSVs (the instructions file), so the `fdis_sites.csv` that run read came from the `PULL=TRUE` restore. That is exactly the check #339 asks for, and it passed.
  - The pass read #339's status from `data/archive_index.csv` alone. The measurement sits in the other issue on the same track, the member row directly above #339's in #301. This is round 3's mechanism again: the claim was written from one source while the record that settles it was elsewhere.
  - Consequence: #339 reads as live work, and the "no closures" in the `**Verified:**` paragraph may be wrong. #339's own third task asks for the check after the v3 upload, "so the archive and the published set hold the same file". #219's decision already fixes v3 at `081ef5be…`, and #219's upload is blocked on a decision the owner has not made. So #339 either closes now, or stays open only to repeat a check that has passed. The owner should decide which. As written, the file and #301 have #339 waiting on a blocked upload for work already done.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Outside the diff, already reported in round 3: #219's body names a machine and a worktree on it (kind: host name). This pass did not write that text.
