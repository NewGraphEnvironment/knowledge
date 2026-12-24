# Review round 4 (#510): the merge of main

## Scope

`git log -p --first-parent --remerge-diff d30a1bcf..HEAD`: one merge commit, e983de36 (parents d30a1bcf, the
branch, and 8be82a1e, origin/main), merge base 2c213089. Read: the remerge diff of `NEWS.md` (the only conflicted
file), the top of `NEWS.md` at HEAD and at both parents, `scripts/README.md` at HEAD (lines 640-700 and 800-825)
with `git diff HEAD^1 HEAD` and `git diff HEAD^2 HEAD` on it and each side's diff from the merge base, and `DESCRIPTION`
at HEAD and both parents. Files that both sides changed since the merge base: only `NEWS.md` and `scripts/README.md`.
Every line number in this file was read at e983de36.

## Checklist read

Read from `~/Projects/repo/soul/conventions/`, after the first pass, at the coordinator's request, and the merge
re-checked against each:

- `code-check.md`, "One fact derived twice": whole section, its evidence table included.
- `code-check.md`, "Documentation Staleness": whole section.
- `code-check.md`, "A shared working tree, and what generators leave in it": whole section, its evidence table included.
- `code-check-shell.md`, "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's": whole section.
- The rest of `code-check.md` and `code-check-shell.md`: by their index lines in the loaded `CLAUDE.md` only.
- `code-check-r.md`, `code-check-python.md` and `code-check-spatial.md`: not read, because the merge resolved and
  auto-merged only `NEWS.md` and `scripts/README.md`, both prose; no R, Python or spatial code was merged by hand.

What the re-check covered:

- **Two-dot against three-dot.** Each side's own change was taken from the merge base (`git diff <base> HEAD^1`,
  `git diff <base> HEAD^2`, the three-dot question), and `git log <base>..HEAD^1 -- scripts/README.md` and
  `<base>..HEAD^2` named which side's commits touched the file (branch: e3887335, 6c055470, 1b0f77cf, ba136944; main:
  d3e25447). The two-dot `git diff HEAD^N HEAD` was used only for "what this merge brought in against parent N", which is
  the question two-dot answers. The `window_low_flow.R` bullet, which a two-dot reading could misattribute, was added on
  the branch by 6c055470 (#487, part of #510's scope; `README.md` of this archive line 9, review rounds 1 and 2), and
  main never held it (`git log -S` over all history finds only that commit).
- **One fact derived twice.** The facts this merge moved or relies on: the version (0.21.1 in `DESCRIPTION`, the top
  released `NEWS.md` heading and `CITATION.cff` lines 12 and 39, all from main); the #510 bullet's "data rows 1308 to
  1310", re-derived at e983de36 as file lines 1309 to 1311 of `data/literature_evidence.csv`, Brett 1952's three rows
  (main did not touch that file since the merge base); and this file's own line numbers, stamped with the commit above.
- **Documentation Staleness.** No copy of the old version 0.21.0 survives outside `NEWS.md` (`git grep '0\.21\.[0-9]'`
  at HEAD finds only gq's version in the #173 archive and `CITATION.cff`'s 0.21.1). Main changed no file the branch's
  prose describes besides `scripts/README.md`, whose two sides' sentences are in separate sections and both kept.
- **Shared working tree.** On branch `510-backlog-move-66-the-evidence-gate-s-numb` at e983de36 in its own worktree;
  `git status --short` shows only this untracked review file; no generator output, no staged file.

## Findings

None.

## Checks

| check | result |
|---|---|
| Conflict markers in the tree (`git grep` at HEAD and a working-tree grep for `<<<<<<< `, `>>>>>>> `, `=======` lines) | none |
| `NEWS.md` heading order | `# knowledge (development version)` (line 1), `# knowledge 0.21.1` (5), `# knowledge 0.21.0` (9), `# knowledge 0.20.6` (13) |
| Blank lines between sections | one blank line before each heading and after it; the resolution added the blank line between the #510 bullet and the 0.21.1 heading that the conflict lacked |
| `NEWS.md` lines 1-3 byte-identical to the branch parent's lines 1-3 (`cmp`) | identical |
| `NEWS.md` from line 5 to the end byte-identical to main's whole `NEWS.md` (`cmp`) | identical |
| Older sections (0.21.0 and below) the same on both parents | identical |
| #510 bullet appears once, under the development heading only; #496 bullet once, under 0.21.1 | yes (1 and 1) |
| Nothing of #510 under a released version | yes |
| `DESCRIPTION` Version at HEAD vs top released heading | 0.21.1 and 0.21.1 (branch parent had 0.21.0; main's bump taken) |
| `scripts/README.md`: main's hunk (`data-raw/tune_worker_history_check.R`, #496, in the checks list at lines 681-682) present | present, between `tune_score_nested_check.R` and `grade_edge_check.R`, list punctuation intact |
| `scripts/README.md`: branch's hunks (the `window_low_flow.R` bullet at 650-656 and the #498 `pdf_out_of_date` / `pdf_not_downloaded` / `pdf_not_on_disk` sentences in the 0280 section at 814-816) present | present, unchanged |
| `scripts/README.md` diff against each parent is exactly the other side's change | yes: against the branch parent only main's 2 lines; against main only the branch's 10 lines |
| Re-check against the four sections listed under "Checklist read" | no finding |
| Note on the brief | main's `scripts/README.md` change is a line in the data-raw checks list, not the 0320 description; it survives either way |
