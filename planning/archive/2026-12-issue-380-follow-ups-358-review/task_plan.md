# Task: Follow-ups from #358's review: two stale headers, one definition held twice, two weak upload-check cases (#380)

If we do it: five small defects that knowledge#358's review found and left alone, because each was in place before the branch or was not one of its targets, are fixed. That is two headers that contradict their scripts' bodies, one definition held two ways, and two places where the upload check is weaker than it looks. If we never do: each one misleads a reader, or lets a regression pass the upload check, and none of them breaks a run today.

Found by #358's `/code-check` rounds (archive `planning/archive/2026-12-issue-358-backlog-move-34-zotero-tooling/review-round*.md`). Backlog move 40 (batch 59), its own umbrella; it lands before moves 36 and 28 rewrite or edit `0153` and `0156`.

## Decided at the gate

No plan gate in this pane (a reviewed park for a plan gate at the resume). Each decision below is a mechanism choice, decided in the plan and reported; none is a stored-data fork. The Plan review's findings are in `review-plan.md`; what it changed is marked (review).

- **The stale claim has more copies than the issue names.** Tracked files outside `planning/archive/` carry the "every document is filed" claim in `0153`'s line-6 summary, its `WHY ALL DOCUMENTS` docstring (including "so the record is complete"), `scripts/README.md` (the step-list line 19, the `0153` section, the "several documents" bullet near line 768) and `CLAUDE.md` line 329. All are made to say what the default attaches. `0156`'s `HOW:` paragraph says "so we compact by copying" beside the `OUTPUT` line: the same defect, fixed with it. The PR body names these extra locations.
- **What the default attaches (review, G1), read from `select_docs()`:** the data files (`xls xlsx zip csv doc docx`; a `.txt` document is not one) and one PDF, the main report (none when the page lists no PDF) (a name saying report or final and not appendix, attach, map, plate, figure, photo or overview; else the first such non-supporting PDF; else the first PDF). Every other PDF is skipped. `MAX_MB` (default 25) caps every file but the main report. The skipped documents are listed in the item's Extra only where `0153` creates the item; a re-file onto an existing parent writes no Extra. `--all-docs` attaches every document and skips nothing. The prose says exactly that, not "skips appendix PDFs".
- **"Parent" is matched, not defined once (review, G2).** `0153` holds it in Python (`collection_reports()` reads one collection and skips `deleted`, `parentItem`, now `attachment` and `note`) and `data-raw/store_key_map.R` in SQL (the whole library, attachments and notes left out). Two implementations tied by a docstring cross-reference in each; the docstring says "matches", not "defines". The map is not edited.
- **A standalone attachment is skipped silently** (review, G3). No new "ignored" print: none exists today (measured 2026-12-06 on the nine region collections), and a new output line is beyond the issue.
- **The `deleted` guard at `collection_reports()` (`0153` line 72) has the same unreached-skip weakness as (g)** (review, Probe 2). Covering it needs the fake's collection listing to serve trashed children as well, which changes case (u)'s and others' meaning. Declined as beyond the issue; named in the PR body as a candidate for a later issue.
- **(g) needs the fake to be able to return a trashed child.** The switch `serve_trashed` is applied only in the fake's `/items/<key>/children` branch, never in `children()`, which the collection listing, `live_docs` and `live_pdfs` also use. It is a guard against the real API changing (measured 2026-12-03 to omit trashed children), not a model of today's behaviour; the docstring says so. The default stays off, so the other cases are untouched.
- **A guard test is proved by restoring its defect, and the proof is the red run (review, B1, B2, O1).** Each new or changed case is run against a detached worktree holding the defect (the check script committed first, since a worktree has committed state only), and must fail there; results go in `findings.md`. (af) is written and run red on the current `0153` before Phase 2. Case (w)'s new assertion is proved by a failure that leaves an empty attachment live without a 403 (`{"s3": "url"}`), since making the 403 succeed already fails the old assertion.
- **The standalone-note sub-case is dropped from the new case (review, B2).** `collection_reports()` reads `url` and `extra` only and a real note has neither, so no realistic fixture can fail it. The code skips notes anyway, to match the map, and the docstring says that is not tested.
- **No NEWS bullet, no version.** The changes are to scripts, a data-raw check and docs; none is in the installed package's `R/`.

## Phase 1: the upload check first (red where the defect is real)
- [x] `data-raw/zotero_upload_check.py`: the fake gains `serve_trashed` (default off), applied only in the `/items/<key>/children` branch, which then also returns children marked `deleted`. The docstring's description of the fake (lines 12-16, "omit trashed children") says the default follows the measured API and the switch stands in for that changing
- [x] Case (g): set `serve_trashed`; assert the children read returns the trashed PDF (so the pass cannot be vacuous), that `has_pdf` is false for it, and, beside a live stored PDF, that `has_pdf` is true; its docstring line says it now reaches the `deleted` skip
- [x] Case (w), failed-upload sub-case: also assert `s3-403` and `0/2 attached` are in the output, so a failure of any other kind (an empty attachment left live with no upload tried) fails the case
- [x] New case (af), registered once (32 cases): (A) a report whose only top-level item carrying its id is a standalone attachment (`collections` set, `url` with the report id) is filed as a new report item and nothing is attached under the attachment; (B) a real parent holding a stored file plus a standalone attachment carrying the same id reads `1 filed`, `0 ambiguous` in the header line and writes nothing. Added to the docstring's case list and to its line-19 list of cases that run `0153`'s `__main__`, and to `CASES`
- [x] Commit the check script, then run it red on the unmodified `0153` and `0270` for (af) (A: no report item, children under the attachment; B: `1 ambiguous`), and in a detached worktree with the defect restored for (g) (the `deleted` skip removed) and (w) (`{"s3": "url"}` in place of the 403); results in `findings.md`

## Phase 2: the definition and the headers
- [x] `scripts/0153-reports-to-zotero.py` `collection_reports()`: a top-level `attachment` or `note` is not a parent; the docstring says so and that `data-raw/store_key_map.R` holds a matching definition in SQL. Re-run (af) green, and (af) red again with the filter removed
- [x] `scripts/0153-reports-to-zotero.py` summary line, `WHY ALL DOCUMENTS` heading and body: say what the default attaches (above), what it skips and where the skipped are listed, and that `--all-docs` attaches every document; "so the record is complete" goes
- [x] `scripts/README.md` (step-list line 19, the `0153` section, the "several documents" bullet) and `CLAUDE.md`'s "An EcoCat report is several documents": the same, in each file's own wording, read against `select_docs()`
- [x] `scripts/0156-rag-dedup.R`: the `OUTPUT` line and the `HOW:` paragraph say the store is deduped and reindexed and is not compacted, and point at the "NOT COMPACTED" note

## Phase 3: verify
- [x] `python3 data-raw/zotero_upload_check.py` passes 32 of 32, run from the repo root
- [x] `Rscript -e 'invisible(parse("scripts/0156-rag-dedup.R"))'` and `python3 -B -c 'import ast,sys; ast.parse(open("scripts/0153-reports-to-zotero.py").read())'` pass (no `__pycache__`)
- [x] An enumerated grep, tracked files outside `planning/archive/` and `scripts/logs/`, for `all documents|every document|files all of them|all of the report|record is complete|compact` (case-insensitive): each hit is either rewritten or on the expected list of survivors (`0156`'s "NOT COMPACTED" note and its `message`, `0150-store.R`'s and `CLAUDE.md`'s cred 0.8.1 compacting update, `scripts/README.md`'s harvest line 771 and its 0150 line, the `--all-docs` help string, `planning/backlog.md`'s history), each named in `findings.md`
- [x] `/code-check branch`, three rounds as the floor (four ran; `planning/active/review-round1.md` to `review-round4.md`)

## Validation

- [x] Tests pass
- [x] `/code-check` clean (once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion; the PR body carries `Closes #380`, then tick move 40 in `planning/backlog.md`
