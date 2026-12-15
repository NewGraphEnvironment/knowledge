# Review round 2 (#411, `data-raw/public_sweep.py`)

## Checklist read
- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms`, read; the other headings from the index only.
- `code-check-shell.md`: headings read by index; the ones naming a pattern this diff uses (`git diff a..b`, `$?` capture, `grep -c`) do not apply to a Python-and-Markdown diff, so none read in full.
- Index, diff and changed files read from file.

Probes, all in a detached worktree copy (removed afterwards; the checkout was not touched):
- `python3 -I data-raw/public_sweep.py tree`: exit 1, hits only in `planning/active/` plan notes and the harness (expected until archive), none anywhere else; the generated-conventions line is reported, not failed.
- `commits`: exit 0, "no hits", over all six branch commits, including the round 1 fix commit.
- With `ALLOWED` emptied, the tree reports 40 hits in exactly the 8 allowed files and nowhere else; with it as committed, 0 outside `planning/active/`. So no allowance is stale and none hides a hit in another file.
- The mutation harness: 18 rows, each reporting exactly its planted hit, restored runs exit 0 (the last row is the accepted self-exemption).
- Round 1's two findings: the commit-message trip is gone (`commits` clean); the wording fix in CLAUDE.md, `data-raw/README.md` and the script comment now says a file name or URL allowance covers one token and a text allowance every occurrence in its file, which is what `allowed()` does. The CLAUDE.md edit and README edit introduced no new claim that disagrees with the code (modes `tree|github|commits|all|history`, usage line, exit 1 on any hit, what is scanned, `planning/active/` held to two classes, the marker cut, the `.csv` host exemption all checked against the code).

## Findings

- **[severity: fragile]** `data-raw/public_sweep.py:main` (unchanged logic, now a tracked tool) — an unrecognised mode argument (a typo such as `trees`) matches no branch, so the script prints "-- no hits" and exits 0. A guard that reads clean when it ran nothing. The usage line names the modes, but nothing refuses a name outside them. Pre-existing in the moved script, not introduced by this diff; low severity.
  - **Rule:** code-check.md, "A guard that fails toward pass"

No other issues found.
