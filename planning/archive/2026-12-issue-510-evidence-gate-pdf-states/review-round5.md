# Review round 5 (#510): the second merge of main

## Scope

- `git log -p --first-parent --remerge-diff a4daae38..HEAD`: one merge commit, `051c1dcb` (parents `a4daae38`, the
  branch, and `24b98f44`, which is `origin/main` at review time). The only remerge hunk is NEWS.md.
- The merge base is `8be82a1e`. Files both sides changed since then: `NEWS.md` (resolved by hand), and `CLAUDE.md` and
  `scripts/README.md` (merged by git). Read each side's diff from the base for those two files.
- `DESCRIPTION`, `CITATION.cff`, and `git diff --stat` of the merge against each parent.
- The three-dot diff `HEAD^2...HEAD` for NEWS.md, DESCRIPTION, CITATION.cff and `planning/active/`.
- `news_check.sh origin/main` (soul's published tree).

## Checklist read

- `code-check.md`, "One fact derived twice": read in full, the instance table included.
- `code-check.md`, "Documentation Staleness": read in full.
- `code-check.md`, "A shared working tree, and what generators leave in it": read in full, the instance table included.
- `code-check-shell.md`, "`git diff a..b` compares TIPS": read in full.
- The rest of `code-check.md` and `code-check-shell.md` by index line only.
- `code-check-r.md`, `-python` and `-spatial` were not read. The merge adds no R, Python or spatial code that either side
  did not already have, and its only hand edit is to a markdown file.

## Findings

None.

## Checks

| check | result |
|---|---|
| Conflict markers (`git grep` for `<<<<<<<`, `=======`, `>>>>>>>` at the start of a line) | none |
| NEWS.md heading order | `# knowledge (development version)` (line 1), then `0.21.2` (5), `0.21.1` (9), `0.21.0` (13) |
| NEWS.md: the #510 bullet stays under the development heading | yes; `#510` appears only on line 3 |
| NEWS.md lines 1–4 against the branch's (`HEAD^1`) lines 1–4 | byte-identical (`cmp`) |
| NEWS.md from line 5 to the end against main's (`HEAD^2`) whole file | byte-identical (`cmp`), so main's 0.21.2 section and every older section are unchanged, with one blank line before `# knowledge 0.21.2` and a single newline at the end |
| The branch's sections after its dev block against main's from `# knowledge 0.21.1` on | byte-identical, so the branch dropped nothing |
| Bullet count | 128 in the merge = 127 on each parent + the one bullet the other side added; none lost or duplicated |
| `HEAD^2...HEAD` (three-dot) on NEWS.md, DESCRIPTION, CITATION.cff, `planning/active/` | only NEWS.md, +4 lines (the dev block); the branch does not change the version files |
| DESCRIPTION `Version` / CITATION.cff `version` (both) / top released NEWS heading | 0.21.2 / 0.21.2 / 0.21.2; main's DESCRIPTION is 0.21.2 too |
| CLAUDE.md: both sides' changes survive in the merge | yes. The `+`/`-` lines of base→`HEAD^2` equal those of `HEAD^1`→merge, and base→`HEAD^1` equal `HEAD^2`→merge (md5 of the changed lines) |
| CLAUDE.md read together | the branch's two sentences (the sweep's modes, #487; the gate reading only Zotero's current file, #498) and main's two (`knowledge/fdis/v3` uploaded 2026-12-23; published under `v3/`, `v2` for the frozen analyses) cover separate subjects and do not contradict each other |
| scripts/README.md: both sides' changes survive in the merge | yes, by the same md5 comparison; main's `0299 PULL=TRUE` line, the branch's `window_low_flow.R` bullet (once) and its #498 sentences on `0280` |
| Stale copies of main's changed fact (Documentation Staleness): `not yet uploaded`, `newest published set`, `published under knowledge/fdis/v2`, outside `planning/archive/` and `scripts/logs/` | none; every current `fdis/v3` mention (CLAUDE.md:272 and :503, research/fdis_export.md, scripts/README.md) says it is published |
| `planning/active/` | holds only `.gitkeep`; both sides archived to different directories (`2026-12-issue-301-…`, `2026-12-issue-510-…`), with no overlap |
| `news_check.sh origin/main` | `NEWS_CHECK: ok` |
| `origin/main` = the merge's second parent | `24b98f44` both, so main has not moved since the merge |
| Working tree | clean |
