# Code-check round 5 (closing): knowledge#301, round-4 fix ab20368a, head ab20368a

## Checklist read
code-check.md "Documentation Staleness" and "A guard's scope, escape hatches, and remedies" (full text), the round-4 file in full; index, diff and changed files read from file.

## Sources used
- `git show --stat ab20368a`, the fix diff, HEAD = ab20368a (nothing after it; `HEAD..origin/main` empty after fetch).
- Bucket, unsigned GET 2026-12-23: `knowledge/fdis/v3/manifest.json` (16 `files`, rows per table). I also read `knowledge/fdis/v3/receipt.json` by unsigned GET (public prefix, outside the brief's named URL; disclosed): `result.parts` lists the same 16 parquet files.
- `planning/archive/2026-12-issue-365-fdis-v3-from-restored-build/findings.md` L58-64: the 2026-12-05 local write's 16 row counts.
- `git show --remerge-diff dc589b4e` (empty: no conflict resolution), its parents (second 12f0bc26), `12f0bc26:DESCRIPTION` (0.20.5).
- gh GraphQL `userContentEdits` for #512 and #277: the last two revisions of each body, word-diffed.

## 1. The three wrong members of round 4, re-checked

| # | file:line | new text | checked against | verdict |
|---|---|---|---|---|
| F1 (was A6) | NEWS.md:3 s2 | "Its 16 tables carry a manifest and a provenance receipt, and each table's rows match the earlier local write." | manifest: 16 files; receipt `result.parts`: the same 16; manifest rows equal #365 findings L60-64 on all 16 (51,587 … 126) | holds |
| F2 (was C14) | planning/backlog.md:640 | "…join `knowledge/fdis/v3`, which no upload had published yet (#219 owed it; uploaded 2026-12-23), or wait for a v4" | bucket upload 2026-12-23; move 18 is ticked (carried, PR #247), so the past tense reads as its record | holds |
| F3 (was B23) | planning/active/progress.md:89 | "Merged origin/main (0.20.5) with no conflict." | dc589b4e's second parent 12f0bc26, Version 0.20.5; remerge-diff empty | holds (the wrong "the rest wording" clause is cut, not reworded) |

## 2. Every sentence the fix diff wrote or changed

| # | where | sentence | verdict |
|---|---|---|---|
| D1 | NEWS.md:3 | "Its 16 tables carry a manifest and a provenance receipt" | holds (F1) |
| D2 | NEWS.md:3 | "and each table's rows match the earlier local write" | holds (F1) |
| D3 | backlog.md:640 | "which no upload had published yet (#219 owed it; uploaded 2026-12-23)" | holds (F2) |
| D4 | progress.md:89 | "Merged origin/main (0.20.5) with no conflict." | holds (F3) |
| D5 | commit message | NEWS no longer says all 16 were rebuilt from the archive; a backlog record no longer says v3 is unpublished; progress cuts its account of what moved on main | holds (each matches its hunk) |

`planning/active/review-round4.md` (added, 168 lines) is round 4's record; grepped for home paths, host labels, service names and ports: none.

## 3. Scope of the fix commit

| # | check | verdict |
|---|---|---|
| S1 | `--stat`: NEWS.md (1 line), progress.md (3 lines to 1), backlog.md (1 line), review-round4.md (new). NEWS's other four sentences (A5, A7-A9) and its heading (A10) are byte-unchanged; no other file of the 80 held members moved | holds: the 80 stand as round 4 read them |

## 4. Issue-body edits (17:10Z revisions against the 15:2xZ ones)

| # | issue | edited sentence | verdict |
|---|---|---|---|
| I1 | #512 | "Move 69 of `planning/backlog.md`, **waiting** on #219's `knowledge/fdis/v3` upload, which went up first from the published build (decided 2026-12-22; uploaded 2026-12-23, so this wait is met)" | the edited words hold, but the same sentence still opens "**waiting** on" the upload: see Findings |
| I2 | #277 | "That move waited on #219's `knowledge/fdis/v3` upload, done 2026-12-23." | holds |
| I3 | both | nothing else changed: the word diff shows only these edits and a trailing blank line | holds |

## Findings

- **[severity: fragile]** issue #512 body, paragraph 2, first sentence — the edit adds "so this wait is met" but keeps "**waiting** on #219's `knowledge/fdis/v3` upload" in the same sentence, so the sentence states the move is waiting on something it then says is done; the fix changed only the clause round 4 quoted. One wording that holds: "Move 69 of `planning/backlog.md`. It waited on #219's `knowledge/fdis/v3` upload, which went up first … (decided 2026-12-22; uploaded 2026-12-23)". If the bold status word is the backlog machinery's, like the title's "(waiting)", this falls under the accepted exception and is not a finding.
  - **Rule:** code-check.md, "Documentation Staleness"

## Counts

| part | members | hold | findings |
|---|---|---|---|
| 1. round-4 wrong members re-checked | 3 | 3 | 0 |
| 2. sentences the fix wrote or changed | 5 | 5 | 0 |
| 3. fix commit scope | 1 | 1 | 0 |
| 4. issue-body edits | 3 | 2 | 1 (I1) |
| total | 12 | 11 | 1 |

No private fact found in the fix diff, the round-4 file or the two edited bodies.
