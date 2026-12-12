# Plan review for #380 (Plan agent, 2026-12-07T02:10Z, spawned 02:08Z)

Blockers raised: 2
Owner forks: 0

Each finding was probed before it was folded (the case count, `collection_reports()`'s `url`/`extra` read, and the "Not attached" Extra line were read in the code). Verdicts:

| Finding | Verdict | What changed in `task_plan.md` |
|---|---|---|
| B1: case (w)'s proposed mutation ("failed upload made to succeed") already fails the old assertion, so it does not prove the new `s3-403` one | Confirmed: a succeeding upload trashes the empty attachment, which the existing assertion catches | The mutation is `{"s3": "url"}` (empty attachment left live, no 403); the assertion adds `0/2 attached` |
| B2: (af)'s standalone-note sub-case cannot fail on unfixed code (a real note has no `url` or `extra`) | Confirmed: the reader looks at `url` and `extra` only | Note sub-case dropped from the test; the code still skips notes to match the map, and the docstring says it is untested |
| Probe 1: unfixed code reads a lone standalone attachment as re-file (never filed), and a parent plus attachment as ambiguous | Accepted | (af) split into sub-cases A (lone attachment: no report item, children under the attachment) and B (parent holding a file plus attachment: `1 filed`, `0 ambiguous`, no writes) |
| Probe 2: `serve_trashed` reaches the `deleted` skip only if applied in the `/children` branch, not `children()`; assert the read returns the trashed child; add a live-PDF companion | Accepted | Case (g) rewritten as such |
| Probe 2 optional: the same unreached skip at `collection_reports()` line 72 | Declined as beyond the issue | Named under "Decided at the gate"; PR body names it as a candidate for a later issue |
| Probe 4: 33 of 33 is wrong; the case count is 32 | Confirmed (31 cases now) | Phase 3 says 32 of 32; the check's line-19 and lines 12-16 docstrings added to Phase 1 |
| Probe 4: the grep acceptance would miss "files all of them", "with ALL of the report's", "so we compact" | Accepted | Replaced by an enumerated grep with a named survivor list |
| G1: the default's description in the plan was inaccurate (one PDF only, `.txt` not a data file, the cap applies to data files, Extra written only for a new item) | Confirmed against `select_docs()` and `file_report` | The prose is specified from the code |
| G2: "one definition" is two implementations | Accepted | Worded "matches"; docstrings cross-reference |
| G3: a skipped standalone attachment is silent | Declined: no such item today, a new output line is beyond the issue | Recorded under "Decided at the gate" |
| O1: (af)'s red proof must precede the fix; a worktree holds committed state only | Accepted | Phase 1's last item: commit the check script first, red on the unmodified scripts, then Phase 2 |
| Acceptance: `py_compile` writes `__pycache__` | Accepted | `ast.parse` through `python3 -B` |
| Probe 5: owner forks | None | `Owner forks: 0` |

## Files the plan names
data-raw/zotero_upload_check.py
data-raw/store_key_map.R
scripts/0153-reports-to-zotero.py
scripts/0156-rag-dedup.R
scripts/0270-habitat-collection-build.py
scripts/README.md
CLAUDE.md
planning/backlog.md
