# Task: Backlog move 39: habitat_modelling and peace scans OCRed, the catalogue captures merged, the Peace reports' items from their citation files (#395)

**If we do it:** three scanned reports join `habitat_modelling` (and two of them `coho`), and 17 join `peace`, as text,
and the Stream Inventory Sample Sites catalogue page is one reference with one key, and the group items of our four Peace
fish-passage reports carry the title, authors and date their report repositories publish. **If we never do:** every build
of those stores skips the 20 scans as "no text", and the catalogue page keeps three items and three keys.

One batch (58 in `planning/backlog.md`): #385, #318, #397, #417. One sitting with Zotero synced and the Web API key, a
person present; one pull request.

## Decided at the gate

No plan gate in this pane (parked for the coordinator's plan gate). These are mechanism choices made while planning,
2026-12-14, by Claude:

- **A fourth store, `bull_trout_grayling`, is updated too.** The 1997 grayling scan (#385's third) is filed in the
  `grayling` collection (`GELFSUTU`), which is in the build list of `habitat_modelling` and of `bull_trout_grayling`
  (`scripts/README.md`). The issue names only `habitat_modelling`, `coho` and `peace`.
- **That scan is quoted, so `0280` follows its replacement.** `data/literature_evidence.csv` data rows 1201, 1268 and
  1269 and seven quotes in `research/grayling_movements.md` are `ocr` quotes of it (all verified on 2026-12-06). The
  issue does not say this.
- **OCR files** go to `data/rag/pdf/ocr395/<item key>_ocr.pdf` (ignored), made with `ocrmypdf --deskew --language eng`,
  as moves 33 and 35 did.
- **The build pulls each store from the bucket into its own `data/rag/` first.** The main checkout's local
  `habitat_modelling`, `peace` and `bull_trout_grayling` files differ from the bucket's manifest (md5s in `findings.md`).
- **#417 changes title, creators and date only**, as the issue says. Citation keys and `url` stay. Two printed years
  move: the 2023 report's from 2024 to 2025 and the 2024 report's from 2025 to 2026, while their keys keep 2024 and 2025.
- **No code changes are expected:** `0275`'s existing `replace`, `patch` and `relabel` actions cover every row.

## Phase 1: Read, record and pull

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 395 395-backlog-move-39-habitat-modelling-and-pe --batch 58`
      (`T` from `soul_published_tree`); on a non-zero exit or any line but `FREE`, build nothing and write the line under
      `## Open decisions`
- [ ] Read the owner's answer on #318 in this issue's body (`### Answered at the plan gate`); without one, Phases 2 and 4
      to 6 go on and the #318 rows wait
- [ ] Re-read through the Web API each of the 20 scan items' live PDFs and the items #318 and #417 touch, and compare
      with `findings.md`'s tables; an item that moved since 2026-12-14 is reconciled before its row is written
- [ ] `0275 --dry-run` on the table as it stands: 115 rows, 0 not done (measured 2026-12-14)
- [ ] Pull `habitat_modelling`, `coho`, `bull_trout_grayling` and `peace` into this worktree's real `data/rag/`
      (`ACTION=query VERIFY=TRUE`); record each one's document count and md5, and whether it holds the grayling scan as a
      textless document
- [ ] From each pulled store, read-only, save the set of `documents.origin` to the scratch directory: `0150` prints no
      list of added documents, so the added ones are the difference of two sets (review)
- [ ] Record the public sweep's `tree` counts before any change (measured 2026-12-14: db 1, host 33, private_repo 12,
      project_repo 5, and local_path 2, both from the resume block in `progress.md`); its exit status is no gate, only a
      rise is (review)
- [ ] Copy the main checkout's `data/rag/ocr/` cache (keyed by PDF md5) into the worktree, so `0280` re-OCRs only what
      changed

## Phase 2: OCR the 20 scans (#385, #397)

- [ ] Before building: the member re-check of Phase 1, run again
- [ ] For each of the 20 (1,459 pages): check the local file's md5 against the server's, then `ocrmypdf --deskew
      --language eng` into `data/rag/pdf/ocr395/`. `PARA__146.pdf` (363 pages, 112 MB) is one qpdf reports as damaged:
      check its output page by page count and a sample of pages
- [ ] For each output: page count equals the source's, `pdftotext` word count, the title page read, file size. A scan
      whose output has no usable text or loses pages gets no row and is named under `## Open decisions`
- [ ] `pdftotext` each output page by page and look at every page with no or nearly no words: ocrmypdf keeps a page whose
      OCR timed out, and `--deskew` does not turn a sideways page, and neither shows in a page or document count (review)

## Phase 3: Verdict rows and one `0275` run (all four issues)

- [ ] Before building: the member re-check of Phase 1, run again
- [ ] 20 `replace` rows in `data/zotero_attachment_verdicts.csv`, each `why` starting with its issue number and carrying
      the word count, in the form of the #357 rows
- [ ] #417: read each repository's `CITATION.cff` on its default branch again; one `patch` row per item (`title`,
      `creators` as Zotero creator objects, `date` = `date-released`); values as read on 2026-12-14 are in `findings.md`
- [ ] #318: grep the repositories for the three keys again (code search and the checkouts, confirming a negative that
      matters by reading the file), then write the rows the owner's answer needs. For option (a): a `relabel` row moving
      `ZDMAEWK7` to `RM99UAKK` (`{"parentItem": "RM99UAKK"}`), then a `patch` row on `RM99UAKK` (`collections`,
      `relations`), then a `patch` row trashing `TISWFWZ2`, in that order; write a single `dc:replaces` as a string, not a
      list, or `0275` never reads the row as done; and rewrite the `why` of the existing `JXYDYBQF` row, which says the
      other two items stay. Under (b) or (c), every snapshot moves to the kept item by the same kind of rows, the
      existing `JXYDYBQF` row is rewritten or checked (it sets `collections` and `dc:replaces` whole, so a stale one
      would undo a new merge or restore old values), and each report whose cited key is trashed gets a swap issue
- [ ] `0275 --dry-run`, then live, then a no-op dry run (every row `done`); the three outputs under `scripts/logs/rag/`.
      Before the first commit that holds any log, and before every push of the branch, read and grep the new logs for
      host names and home paths: the sweep skips `scripts/logs/` (review). No `why` cell names a report repository
- [ ] Read back through the Web API: each new attachment's md5, each old one trashed, the four report items' title,
      creators and date, every kept item's citation key unchanged; for #318, each moved snapshot's `parentItem` is the
      kept item and it is not trashed (`0275` runs the next row after a failed one, so a failed move would still be
      followed by the trashing)
- [ ] Wait for Zotero to sync, and confirm from a snapshot and on disk that the 20 new attachments' files are there, and
      that the four report items' attachment filenames are unchanged (a rename would change a store document's origin)
- [ ] Where #318 ends as two items (option (a)), restate "one reference with one key" in this issue's body and #318's

## Phase 4: Re-verify the quoted grayling scan

- [ ] Before building: the member re-check of Phase 1, run again
- [ ] Run `scripts/0280-literature-verify.R` over the committed tables; compare its status counts with the 2026-12-06
      logs
- [ ] Re-quote any of the ten quotes that no longer verifies to what the new file prints, in place (same data row, never
      inserted), reading the page; a value that would change is not edited but written under `## Open decisions`. Update
      `research/grayling_movements.md`'s header if it changes
- [ ] Commit the run's three logs under `scripts/logs/habitat/`

## Phase 5: Update the four stores and push

- [ ] Before building: the member re-check of Phase 1, run again
- [ ] Commit and push the branch first (the manifest records its branch and head); confirm the embedder answers
- [ ] Just before each store's update, pull it again (`ACTION=query VERIFY=TRUE`) and compare its md5 with Phase 1's:
      a push uploads the store file over whatever the bucket holds, so an update must start from today's copy (review)
- [ ] `0150 ACTION=update` with each store's whole build list from `scripts/README.md`, one at a time: `coho`
      (`ZPUIT73I`), `bull_trout_grayling` (`VHWEK6RE,GELFSUTU`), `peace` (`TU9SEDAI`), `habitat_modelling` (its 12 keys)
- [ ] Reconcile each update with the scans: the added documents are the origin set after minus the one saved before,
      written to the update's log; expected `habitat_modelling` 511 to 514, `coho` 53 to 55, `peace` 98 to 115,
      `bull_trout_grayling` 208 to 209 (the live PDFs of each build list, counted 2026-12-14). Name every other document
      added or dropped, and explain any other count, before pushing
- [ ] Query each updated store's `chunks` for every new origin and record chunk and word counts for all 20 scans (the two
      coho scans in both of their stores, the grayling scan in both of its): each has text, not just a row (review)
- [ ] `0150 ACTION=push CONFIRM=TRUE` for each, reading each push's result before any verified connect
- [ ] `0150 ACTION=check` on each; the four patched report items in `peace` are expected to read `changed` (an update
      records no newer item version)
- [ ] Logs of the updates, pushes, checks and queries under `scripts/logs/rag/`

## Phase 6: Records

- [ ] Before building: the member re-check of Phase 1, run again
- [ ] `data/peace_members.csv`: append each replaced scan's new attachment to its `source` note, keeping the old name,
      which says which harvest document the member came from; any members file holding a
      merged key (none holds the three catalogue keys as of 2026-12-14)
- [ ] `scripts/README.md`: one sentence that these scans are OCRed and in the stores; grep `scripts/README.md`,
      `CLAUDE.md` and `research/` for a sentence the update makes false
- [ ] `NEWS.md`: a bullet under the development heading, and `Bump: patch` in the PR body
- [ ] Run `planning/archive/2026-10-issue-56-public-flip/public_sweep.py` (`tree` and `commits`) and read the new logs
      for host names and home paths before committing them; `tree` counts no higher than Phase 1's

## Owed at the end (reported, done after merge)

- [ ] Tick move 39 and batch 58 in `planning/backlog.md`, with the PR link
- [ ] Mark the four member rows of #395 done by hand once the PR has merged

## Validation

- [ ] Tests pass (`devtools::test()`; the baselines and tuning-report tests read `data/literature_evidence.csv`)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion, then `/gh-pr-push` with `Closes #395`, `Closes #385`, `Closes #397`,
      `Closes #417`, and `Closes #318` only when the owner's answer leaves nothing of it open

Each change is proved by its own evidence: an OCR by its page count, word count and title page; a Zotero write by the
no-op dry run and a read back; the quotes by `0280`; a store update by its added and dropped documents, its counts, the new
documents' chunks and `ACTION=check`.

## Open decisions

1. #318: how many references is the *Stream Inventory Sample Sites* catalogue page, and which key stays? Today: `JXYDYBQF` (`moe2020StreamInventory`, a 2020 snapshot, cited in the text of the Parsnip 2021 and Peace 2022 reports), `RM99UAKK` (`moe2024StreamInventory`, no snapshot, cited in the Skeena 2023 report), `TISWFWZ2` (`moe2024StreamInventorya`, a snapshot taken the same day as `RM99UAKK` was accessed, 2024-11-07, cited in no report's text).
   (a) Recommended: two references, one per year captured. Keep `JXYDYBQF` as it is; merge `TISWFWZ2` into `RM99UAKK`, which takes its snapshot. No report's citation breaks and no snapshot is lost, but two items remain, not the issue's one.
   (b) One reference on `moe2020StreamInventory`: both 2024 items merge into `JXYDYBQF`. The Skeena 2023 report must swap its key at its next bibliography rebuild.
   (c) One reference on `moe2024StreamInventory`: the other two merge into `RM99UAKK`. The Parsnip 2021 and Peace 2022 reports must each swap their key at their next rebuild.
