# Review round 4 of #411 (fresh reviewer)

## Checklist read

- `code-check-python.md`: in full (index lines and the python-specific headings; none of its headings bears on this diff beyond the `re.fullmatch`/`urllib` ones, which the script does not use).
- `code-check.md`: the prose of every H3 under `## Mechanisms` read (A guard that fails toward pass; A fixture that cannot reach the failure mode; A proxy is not the property; Verification that reads its own output; A guard's scope, escape hatches, and remedies; Restore the bug and prove the guard fires; A wrapper's exit is not the work; Zero-length, empty, and unset; One fact derived twice; the others skimmed, 14 headings read); the three of the "Rules that stand alone" that concern docs staleness read. Not read: the Security and Spreadsheets/PDF sections (about 12 headings, no pattern in this diff).
- `code-check-shell.md`: headings read for `git diff a..b`, `grep -c`, `cd` failure, `a && b || c`, `wait`, and the `gh api` exit rules (6 headings); about 150 other headings not read, as none names a pattern this diff uses.
- index, diff and changed files read from file.

## Enumeration

Method: built the sets from `git diff -M origin/main...HEAD` and from `git ls-files` (855 tracked files outside `planning/archive/` and `scripts/logs/`), ran the script in a throwaway `git worktree` (removed after) with `python3 -I`, and stubbed `gh` to fail for the `gh` cases. `github` and `history` were never run against GitHub except one accidental `all` launch (started by a loop with an empty mode argument; it only issued read-only `gh api` GETs and was stopped by task id).

### A. Sentences and comments this branch wrote or changed: 29

Script (14): docstring title (true); usage line (matches the mode tuple at `main()` and the README; true); the `ALLOWED` comment block, five sentences (matched text or whole token, `m.group(0) in ok or token(...) in ok`, line 100; "reported unless every one of its matches is allowed", `found` list, line 118 per pattern; prefix on a slug still reports, mutation-tested below; text allowance covers every occurrence, listed below; all true); `_FISS_DB` comment (column `fish_observation_point_id` holds `63333`, checked at csv line 6962; true); `m1` comment (model objects in the tune_score test, run-id strings in the parent_read test, a SQL alias/column in the resolution check; all 36 allowed matches listed and read; true); the two "column" comments (`pdf` and `url` columns exist in the headers; true); `SELF` comment (line 68: see finding 1); `token` docstring (true); the `crate` removal (`gh repo view` reads PUBLIC; true); the `main()` unknown-mode guard (exit 1; true).

CLAUDE.md (7, lines 264-271): "kept in the #56 archive until #411" (true as history); "planning/active/ for client slugs and local paths only" (`PARTIAL`; true); "a (file, text) pair in the script's `ALLOWED`" (true); "never a whole file or pattern" and "issue, PR and commit text have no allowances" (see finding 2); file name/URL covers one token (true); text allowance covers every occurrence (true); "anything else ... still shows" (true, mutation-tested).

data-raw/README.md (6, lines 20-28): what the script checks (true, "list not class" is CLAUDE.md's); the five modes and what each reads (true: `tree` = `git ls-files`, `github` = `gh api`, `commits` = `git log origin/main..HEAD`, `all` = tree+github+commits, `history` outside `all`); unknown mode exits 1 (true); prints a line per hit, exit 1 on any (true); allowance forms (true); "The other modes read no `ALLOWED`" (true: `ALLOWED` is read only in `allowed()`, called only from `tree()`).

planning/backlog.md (1, line 1418): `Touches:` now `data-raw/public_sweep.py` (true).

Failing members of A: 3 sentences (findings 1 and 2).

### B. Other places that restate a fact A changed: 14 hits, 0 above their source of truth that this branch is responsible for

`grep` over the 855 files for `public_sweep`, `public sweep`, `ALLOWED`, `allowance`, `issue-56-public-flip`, "archived public sweep": the `allowance` hits outside the sweep text (NEWS, R/, vignettes, research, inst/) all mean the near-river allowance and are unrelated. Sweep-related hits: `CLAUDE.md:264-270` (A), `data-raw/README.md:20-27` (A), `planning/backlog.md:155` and `:1405` ("the archived public sweep's `tree` scan reports 51 hits" and "the archived public sweep"; dated records of that pass, true as history), `planning/backlog.md:229` and `:341` (the move table's gate "whether the sweep stays in the archive or moves": a dated gate, answered by this issue; reads as the pass's record), `planning/backlog.md:1418` (A). No CI workflow, test, `.Rbuildignore` entry or `NEWS.md` names the old path; `.Rbuildignore` keeps `data-raw` out of the tarball. No test lists `data-raw/` contents. Old path in `planning/archive/` (about 40 files) is left, per the plan.

### C. Mode by outcome: exit status

| mode | hit | no hit | bad input | failing `gh`/`git` |
|---|---|---|---|---|
| tree | 1 (21 hits in `planning/active/` plus the 0 outside; expected) | 0 (measured with `planning/active/` removed in the copy: `-- no hits`) | n/a | `git ls-files` outside a repo: traceback, 1 |
| commits | 1 (by construction) | 0 (measured on this branch's 8 commits: `-- no hits`) | n/a | no `origin/main`: `CalledProcessError`, exit 1 (measured in a scratch repo) |
| github | 1 | 0 | n/a | `gh` stub failing: message, exit 1 (measured) |
| all | 1 | 0 | n/a | `gh` stub failing: exit 1 before tree hits print (measured) |
| history | 1 | 0 | n/a | `sys.exit(msg)`, 1 (read, same code path as github) |
| unknown, `""`, `-h` | | | exit 1 with message (measured for `bogus`; `""` and `-h` fall in the same `not in` test) | |

Nothing differs between modes in a way the docs deny. 52 to 0: the old script on a copy of `origin/main` reports db 2, host 33, private_repo 12, project_repo 5 (= 52); the new script reports `no hits` on the same tree.

### D. Issue, PR and commit text channel

- `python3 -I data-raw/public_sweep.py commits` in the copy: `-- no hits`, exit 0 (8 commits, 71 message lines).
- Patterns applied to the body of issue #411 (978 bytes as the API returns it) and to `task_plan.md` lines 57 and 69 (the lines that describe the PR body): 0 matches in each.
- The plan's line 57 states the PR body is described in words that spell none of the allowed tokens; its own text is clean under every pattern.

### Breaking the allowances

Mutations run in the copy, each restored after: slug prefixed inside the URL path (reports, project_repo); a prefix attached to the URL's scheme (reports); an allowed URL followed by `?client=<slug>` (reports); an allowed URL followed by a space and a real slug (reports); `salmo_scoping_2015.pdf/<local path>` (reports local_path and project_repo); `m4` and `m1 m4` added in an allowed `m1` file (reports); `63333:5432` and `host = "localhost" 63333` and a `password = "` on a `63333` line in the class table (each reports db). No mutation survived. What a text allowance hides is exactly what the docs say (every `m1`, every `63333` in its file). Allowed-match census over the whole tree: 25 + 5 + 6 `m1` matches, 2 + 1 + 2 slug matches, 2 `63333` matches; all read, none a host or port.

## Findings

- **[severity: fragile]** CLAUDE.md:268-269 — The new sentence says "issue, PR and commit text have no allowances". The code has them: `commits()` has `ALLOW` (`data-raw/public_sweep.py:177`), and `github()` and `history()` exempt the R&D tracking pointer and issue 20's `m1` (`:166-169`, `:234-235`). The README's wording ("The other modes read no `ALLOWED`") is the true one. A reader who trusts CLAUDE.md would think a hit there cannot be accepted, or would not look for the accepted ones. Say "read no `ALLOWED`" as the README does. The same sentence's "never a whole file or pattern" is a policy for new allowances, but the script still has `EXEMPT_FILE` (`:41`), `EXEMPT_PATTERN` (the `.csv` host class) and `SELF` (`:69`), and the clause reads as a description of the script; "for a new allowance" would make it true.
  - **Rule:** code-check.md, "One fact derived twice"

- **[severity: fragile]** data-raw/public_sweep.py:68 — "the tree scan skips it whole (as it skips the files above)". The files immediately above are the `ALLOWED` files, which the scan does not skip whole (it reads them and hides only the listed tokens); the whole-file skips are `EXEMPT_FILE` and the exempt prefixes, defined 25 lines earlier (`:38-41`). Read in place, the comment says the allowed files are skipped, which is the one thing the allowances are not. Name them: "(as `EXEMPT_FILE` and `EXEMPT_PREFIX` do)". Round 3 fixed the "one whole-file exemption" wording and left this phrase.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies"

Nothing else wrong: the allowance logic, the exit statuses, the mode dispatch and the docs' mode descriptions check out against the code; the commit-message channel and issue #411's body are clean.
