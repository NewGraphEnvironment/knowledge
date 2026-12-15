# Review round 1 (#411, `data-raw/public_sweep.py`)

## Checklist read
- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (guard that fails toward pass, fixture that cannot reach the failure mode, proxy is not the property, verification that reads its own output, a guard's scope/escape hatches/remedies, restore the bug and prove the guard fires, and the rest of that section); the other headings from the index only, not read in full.
- `code-check-shell.md`, `code-check-r.md`, `code-check-spatial.md`: index only; not read in full (this diff is Python and Markdown, and no heading's index line names a tool this diff uses).
- Index, diff and changed files read from file.

Probes run in a detached worktree copy (removed afterwards), nothing written to the checkout but this file:
- Imported the module with `python3 -I`, called `tree()` and `generated()`, `commits()`; compiled; ran `tree` and `commits` as scripts. `tree` exits 1 only on `planning/active/` plan notes and the harness (expected until archive); `generated()` reports the nine known generated hits; `github` and `history` bodies are untouched by the diff (they use `rx.search` on shared `RX`; module imports and compiles).
- Ran `planning/active/mutation_table.py` against the copy: 18 rows, each reporting exactly its planted hit, restored runs exit 0.
- Checked the #411 issue body and title against the compiled patterns: no hit.
- Reasoned through `finditer` with the lookbehind/lookahead `db` alternative and the `project_repo` pattern (`\b(?!et[-_]al[-_])...`): non-overlapping scan finds the same set of line-hit/no-hit verdicts as `search`; no pattern can match empty. For a file with no `ALLOWED` entry `allowed()` is always False (`ALLOWED.get(f, ())`), so the verdict is identical to the old `rx.search`.
- Allowance hiding: a project-repo match is only the last two words and the year, so its matched text is never in an allowed set and the token must equal the whole allowed URL or path exactly (a client prefix, a changed year, a `;`/`/`-joined prefix, or the same slug in another file all report; the harness covers three of these). Text allowances (`m1`, `63333`) allow every occurrence of that text in the named file by design.

## Findings

- **[severity: fragile]** `data-raw/public_sweep.py:ALLOW` (commits mode; the branch commit `c7afcfdf` message) — `python3 -I data-raw/public_sweep.py commits` (and so `all`) exits 1 on this branch: the Phase 1 commit message spells one db-class token and one host-class token (the allowed model identifier and the workbook value) while describing the allowances. Verified by running `commits` in the copy (2 hits, both in `c7afcfdf`). CLAUDE.md names the sweep's commit-message check as a pre-merge step, and `commits()` has only the per-commit `ALLOW` entry for an older commit, so the sweep this PR repairs fails on the PR's own text. The messages cannot be rewritten once pushed; either reword before the push or add an `ALLOW` pair for that sha and text (the tree allowances do not reach `commits()`/`github()`/`history()`, which still use `rx.search`).
  - **Rule:** none

- **[severity: fragile]** `CLAUDE.md:264-268` and `data-raw/README.md` (new paragraph) — the docs say an allowance is "never a whole file or pattern, so a new hit in an allowed file still shows". That holds for the slug and path allowances, but the `m1` allowances (three files) and the `63333` allowances (two tables) are text allowances: a later, different real use of that same text in the same file (for example `m1` as a host name in a comment of `test-tune_score.R`) does not show, and the code comment in the script says the same about matched text. The statement a maintainer will rely on is stronger than the code. Reword to say that a text allowance covers every occurrence of that text in its file, and a token allowance only that exact token.
  - **Rule:** none

## Not findings (checked)
- Self-exemption `SELF` is a whole-file skip (accepted tradeoff); `data-raw/*` and tests do not reference the old archive path (only archived text and backlog/CLAUDE.md, updated).
- `-I` isolated mode with a script path works; `git ls-files` relative paths unchanged from before.
- Dropping `crate` from `PRIVATE_REPOS`: the mutation row restoring it reports exactly the one public-package URL in `DESCRIPTION`, so the removal is what clears that hit.

index, diff and changed files read from file
