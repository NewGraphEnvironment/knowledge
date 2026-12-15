# Review round 3 (#411, `data-raw/public_sweep.py`)

## Checklist read
- `code-check-python.md`: in full.
- `code-check.md`: the prose of "A guard that fails toward pass", "A guard's scope, escape hatches, and remedies" and "One fact derived twice" read in full; the other Mechanisms H3s from their openings and the index only (not in full).
- `code-check-shell.md`: headings read by index; none names a pattern a Python-and-Markdown diff uses, so none read in full.
- Index, diff and changed files read from file.

Probes ran in a detached worktree of HEAD under the scratchpad (the checkout was not touched). `github` mode ran read-only through `gh`; it had not returned when this file was written (it makes one timeline call per issue and passed 120 s), so nothing below depends on its result. The plan's `github` behaviour was probed offline instead, with `gh()` replaced by a stub returning one PR body.

## Mechanism

One fact, "what the sweep is allowed to ignore and what it covers", is stated in several places that each have their own copy and that agree only by convention:

- the exemption sets: `ALLOWED` (read by `tree()` only), `ALLOW` (read by `commits()` only), two inline special cases in `github()` and two in `history()`, plus `EXEMPT_PREFIX`, `EXEMPT_FILE`, `EXEMPT_PATTERN`, `PARTIAL`, `SELF`;
- the mode set: the usage line, the tuple in `main()`, the four dispatch `if`s, the README sentence and the CLAUDE.md sentence;
- the prose describing coverage: the script's comments, CLAUDE.md, `data-raw/README.md`, the plan.

Rounds 1 to 3 are three faces of it: a commit message spelled a token that `tree()` allows but `commits()` does not (two exemption lists); the docs said an allowance never hides a new hit while the code's text allowances do (prose copy vs code); an unnamed mode fell through the dispatch (the mode list in `main` was not the dispatch). Each fix edited the copy it was shown. What remains above its source of truth is the same shape one channel over: the `tree`-only exemption list, described in the docs as if it served every channel (finding 3), the plan's PR body, which is one of the channels `github` reads (finding 1), and a count word in a comment (finding 2).

## Enumeration

(a) Exit paths and modes. Modes: 5 (`tree`, `github`, `commits`, `all`, `history`); the usage line, `main()`'s tuple and the dispatch agree on all 5 (`all` = tree + github + commits; `history` is outside `all`). Probed on the worktree:
- `tree`: hits, exit 1; no hits, exit 0 (outside `planning/active/` it reports 0 lines; inside it, the plan notes and harness, 19 project-repo lines in 3 files and the 2 resume-block local-path lines; the 9 generated-convention matches print as host 3, internal-ref 5, local-path 1 and do not fail). Bad input (`-h`, `trees`): exit 1 with the message on stderr, nothing run. An extra argument is ignored.
- `commits`: `origin/main..HEAD`, 0 hits, exit 0 (no commit message on the branch carries a flagged text). A missing `origin/main` raises (`check=True`), a traceback with exit 1.
- `github`: a failing `gh` exits 1 through `sys.exit(str)` before any hit prints; a missing `gh` raises, exit 1. Both fail toward "not clean". It does not read `ALLOWED` or `ALLOW` (finding 1, 3).
- `history`: unchanged apart from the shared pattern list; same failure shape as `github`.
- `all`: tree + github + commits; the generated-conventions line prints for `tree` and `all` only.
Every non-hit failure path ends in a non-zero exit, so none reads as clean; the exit code 1 is shared between "hits found" and "crashed or refused", which fails toward not-clean and is not reported.

(b) Sentences written or changed: CLAUDE.md 255-272 (6 changed or added sentences), `data-raw/README.md` (1 paragraph, 5 sentences), `planning/backlog.md` (1 line), the script's docstring (2 lines), the `ALLOWED` block comment and its 5 per-group comments, the `SELF` comment, the `main()` message. Checked against the code and the tree: the `ALLOWED` per-group comments hold (`m1` is a model object in test-tune_score.R, a run-id fixture in test-parent_read.R, a column alias in the segment-flow check; the two `pdf` values and three `url` values are in the named columns; `63333` sits in the `fish_observation_point_id` column of both class tables); the CLAUDE.md "planning/active/ for client slugs and local paths only" matches `PARTIAL`; "retitles" and "every earlier revision" match `github()` and `history()`. Fail: 3 sentences (findings 2, 3, 4).

(c) `ALLOWED`: 8 file names, all 8 in `git ls-files`; 10 allowance strings (3 `m1`, 5 slugs or paths, 2 `63333`), each matches at least once (`m1`: 25, 5 and 6 matches; slugs 1 each; `63333` 1 in each table; 43 allowed matches in all) and each covered line is the thing its comment says. With the allowances in place no file outside `planning/active/` reports (checked: 0 lines). None is stale; none covers a match its comment does not describe (a text allowance covers every occurrence by design, and every occurrence in the three `m1` files was read as a model object, fixture or alias).

## Findings

- **[severity: fragile]** `planning/active/task_plan.md:57` (and `findings.md`'s mutation table, which the box says to carry) — Phase 3 commits to recording the table "in the PR body". The table's rows spell the allowed slugs, the planted `m4` token and the `63333` case, and `github()` reads PR bodies with `rx.search` and no allowance (only the R&D tracking cross-reference and issue 20 are special-cased). Reproduced with a stubbed `gh()` returning one PR body holding those words: it reports db, host and project-repo hits. So the default mode (`all`), the pre-merge check CLAUDE.md names, would exit 1 on this PR's own body: round 1's commit-message finding one channel over (`ALLOWED` is a `tree` list; `ALLOW` is a `commits` list; neither reaches a PR body). Write the PR body by row label and counts without the tokens (the archive README is exempt and can carry the table), or accept the hit knowingly.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `data-raw/public_sweep.py:68` — the comment says the script "is the scan's one whole-file exemption". The code has others: `EXEMPT_FILE` (line 41, one tracked table skipped whole) and the `EXEMPT_PREFIX` directories (`planning/archive/`, `scripts/logs/`). A quantifier ("one") the code contradicts, in a comment whose job is to tell a reviewer where the scan is blind; `task_plan.md:43` repeats it. The accurate claim is that it is the one whole-file self-exemption, or the one code file skipped whole.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (an exemption list's extent stated wrongly)

- **[severity: fragile]** `CLAUDE.md:267-271` and `data-raw/README.md:23-25` — both say "a measured false positive is allowed as a (file, text) pair in `ALLOWED`" with no channel named, directly after describing `github`, `commits` and `history`. `ALLOWED` is read only by `tree()`; a false positive in an issue body, a comment or a commit message is allowed only by editing `ALLOW` (commits) or the inline special cases in `github()` and `history()`, none of which takes a file. A maintainer who follows the sentence for a body hit adds an `ALLOWED` row and the sweep still exits 1. Say "in a tracked file" (or "`tree`").
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `data-raw/README.md:21-22` — "`github`, `commits`, `history` and `all` read issue and PR text, a branch's commit messages and earlier revisions through `gh`". `commits` reads `git log`, not `gh`; and `all` does not run `history` (the script's docstring says history is separate, and `main()` dispatches it alone), so a reader of this sentence running `all` before a flip believes earlier revisions were swept. CLAUDE.md's own wording ("with `history` every earlier revision") is right.
  - **Rule:** none
