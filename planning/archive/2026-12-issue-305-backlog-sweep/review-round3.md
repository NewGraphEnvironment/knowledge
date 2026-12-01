# Code check, round 3: #305 backlog sweep (branch diff a7a0320c...4cfa934d)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped). No other
  heading applies: the diff is planning markdown only.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read (all unread); the diff holds no
  R, shell or spatial code.

## The mechanism

Confirmed (a), with a sharper form: **each batch's Touches line was written from its member issues' own words, not
from what the last PR of the same kind actually changed.** Every earlier miss (round 1's
`research/zotero_database.md`, round 2's `0275`/`0276` and #272's `research/grayling_life_history.md`) is a file the
work must change that no member issue names. The discriminating check is to take, for each new batch, the merged PR
that did the same kind of work (its "precedent") and diff its file list against the batch's Touches line, then read
the callers and docs of each file the batch edits. (b) was checked too: every claim about code in the new prose was
read against the code or the release it names (enumeration below); none failed this round.

## What was run

- `backlog_moves.sh list`, `next`, `free`, `lanes` on `planning/backlog.md`: rc 0; `next` is `/planning-init #272`,
  `free` is moves 20 and 24. `unplaced` over the live open list (79 issues) returns only #311 and #305 (accepted).
- Every backticked Touches path of batches 29 and 31 to 40 exists, or follows "a new".
- `lanes` re-run on a `git archive` copy with batch 40's Touches gaining `CLAUDE.md` and `scripts/README.md` (below).
- Precedent PRs' file lists: #298 (move 21, the satellite-library triage batch 40 was split from), #300 (move 12,
  the wording and method-bundle rebuild batch 39 follows), #288 (coho store, batches 33 and 35), #192 (WCT store).
- Public-text scan of every added line and the seven umbrella bodies: nothing.

## Enumeration: each place the mechanism reaches

| place | verdict |
|---|---|
| Batch 29 (#272 edit) Touches | Misses `data-raw/bayesian_alignment_check.R` (its `n_quotes` holds `bayesian_alignment.md` to 23 quotes, which #263's fold may change) and `tests/testthat/test-tune_repick.R` (pins #267's table); #272's own Plan names both. No hidden clash: the test is on move 8, which waits on 27, which waits on 20; the check script is on no other move. Predates this pass; not reported. |
| Batch 31 Touches | Holds. `ensure()` and `crossref_item()` are called only inside `0270`; `data-raw/zotero_library_triage.py` imports `0270` for `db()` only and `0276` for `db`, `get_json`, `group_copy`, `item_json`, none of which #286 or #278 change. |
| Batch 32 Touches | Holds for the copy (`0150`, `zotero_copy_check.R`, `research/zotero_database.md`, `scripts/README.md`, `CLAUDE.md` are every file naming `0150`'s copy or its `-wal` warning). `data/zotero_key_map.csv` is read by `0154` and `0156` by `file`; extending its rows needs neither changed, so the conditional clash with move 11 (`0154`) holds only if #14's "or replace it" is taken. Not reported. |
| Batch 33 Touches | Holds against #288 and #192. If `research/kokanee_sockeye.md` is quoted, `0280`'s `QUOTED_DEFAULT` and `inst/NOTICE.md` join it; both are on moves 25 and 26 only, which wait on 23. |
| Batch 34 Touches | Holds: the 42 failures are all `literature_evidence.csv` rows (`ocr`), the IP-registry and research logs fail none; nothing pins the CSV's md5. |
| Batch 35 Touches | Holds; filing missing PDFs may add `data/coho_members.csv`, on no other move. |
| Batch 36 Touches | Holds: `coho_upper_fraser_records.R` writes only to a log; the v2 files are listed. |
| Batch 37 Touches | Holds (all new files, `research/README.md`, `inst/NOTICE.md`). |
| Batch 38 Touches | Holds: the navbar test and `_pkgdown.yml` are the only article lists; the pkgdown workflow lists none. |
| Batch 39 Touches | **Misses `research/bayesian_alignment.md`** (finding 2). |
| Batch 40 Touches | **Misses `CLAUDE.md` and `scripts/README.md`**, and `0275`/`0153` (finding 1). |
| Umbrella bodies #306 to #310, #312, #313 | Each body's Touches matches its file section; #313 carries finding 1's miss, #312 finding 2's. |

Claims about code in the new prose, each read against the code or release named:

| claim | verdict |
|---|---|
| `0150` checks 0.5.0 before build or update, nothing before push (`:37`, `:509`) | holds (`0150-store.R:193-202`, `:279-286`) |
| cred 0.12.0 ships the WAL-aware read with an exported guarded copy; 0.13.0 the item record and `crd_store_check()` | holds (cred NEWS: `crd_zot_snapshot()`, #53) |
| no code reads `crd_search()`'s columns by position (0.13.0 adds four) | holds: `0150` prints the frame whole |
| `0270` sets `publicationTitle` as deposited | holds (`:402`) |
| `0275` and `0276` compare `upload()`'s return to `"uploaded"`/`"exists"` | holds (round 2) |
| 42 `quote_not_found`, all `ocr`; `0280` exits 1 on any failure | holds (`20261127_literature_verify.csv`; `0280:806-807`) |
| `0280`'s `QUOTED_DEFAULT` holds the bull trout and grayling files | holds (`0280:75`) |
| #81 closed as done | open on GitHub, closed by this PR per the owner's yes (`progress.md`); accepted |
| #223 closed 2026-11-21 | holds |

## Findings

- **[severity: fragile]** `planning/backlog.md:624-625` (batch 40's Touches) and #313's body: the line omits
  `CLAUDE.md` and `scripts/README.md`, which the work must revise, and this hides four lane clashes. #295 puts the
  personal library's items in `data/zotero_library_triage.csv` and carries its merges through `0276`, so
  `CLAUDE.md:153` ("each item of the five satellite group libraries"), `CLAUDE.md:315` ("The personal library is
  triaged separately (#295)") and `scripts/README.md:607` ("`0276` empties the five satellite group libraries") all
  go stale. The precedent, PR #298 (move 21, the batch #295 was split from), edited exactly those `CLAUDE.md` lines
  and `scripts/README.md`, though batch 30's Touches named neither. On a copy with the two paths added, `lanes` turns
  `FREE` into `CLASH` for 28 against 13, 20, 23, 25 and 27; only 20 is ordered (28 waits on 22, which waits on 20).
  So moves 23 and 28 both read `free` as soon as move 22 merges, and both edit `CLAUDE.md` and `scripts/README.md`
  in parallel; 25, 27 and 13 likewise. The same read finds `0275` (it carries out `zotero_attachment_verdicts.csv`,
  whose 11 personal several-PDF rows #295 settles, and addresses only `groups/` items, `0275:57`) and `0153`
  (`BASE` is `groups/{GROUP}`, `0153:39`) missing; both are on move 22, so those two hide no clash. Add the paths to
  the Touches line and #313's body, and let `lanes` set the waits.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `planning/backlog.md:611-613` (batch 39's Touches) and #312's body: the line omits
  `research/bayesian_alignment.md`, whose "The steps" and "The settings" tables carry `pipeline.csv`'s step labels
  and `settings.csv`'s keys with their descriptions. #299 rewrites those labels ("settings labels included"). PR #300,
  the same kind of change (move 12), edited 25 lines of that file to follow its label changes ("Candidate rules" to
  "Candidate habitat definitions"). `data-raw/bayesian_alignment_check.R` holds only each row's first and last cell
  (`check_table()`, `:249-258`), so labels left stale pass the check silently. No hidden clash (move 27 waits on
  move 20, which holds the file), but a session planning #312 from its body has no pointer to it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

index, diff and changed files read from file
