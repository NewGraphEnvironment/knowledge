# #411: the public sweep's tree scan reads clean again

## Outcome

Every hit the #56 sweep's `tree` scan reported on `main` was read at its line and is a false positive: `m1` as a model object, a
run-id fixture and a column alias in two tests and a check script; five file names and canada.ca page slugs in three literature
additions tables; one record id in the workbook class tables; and references to the `crate` package, which is public. Nothing was
removed from a tracked file and no history is rewritten. The script moved from the #56 archive to `data-raw/public_sweep.py` (the
owner's choice at the plan gate: a tracked tool path outside the package tarball, `CLAUDE.md` pointing at it, no second copy in
the archive to drift). `crate` left the private-repository list, which also covers the `github`, `commits` and `history` modes
(they read the same list; none was run against GitHub here). The tree scan now takes every match on a line and reports the line
unless each match is an allowance for that file: ten (file, text) pairs, a file-name or URL allowance covering that one whole token
and a text allowance (the `m1` code identifiers, the record id) every occurrence of that text in its file. The plan's gate said the
allowances were never whole-file or whole-pattern exemptions; review made the docs say exactly what each kind covers. Learned: main
moved while the issue was parked (a dated copy of the class table added a tenth pair), a mutation table is the proof an allowance
hides only what it names, and the other modes read no allowances, so the PR body and commit messages must not spell an allowed token.
`/code-check` ran five rounds; each of the first three found a defect in text the branch itself wrote (a commit message that tripped
`commits` mode, docs overstating what a text allowance hides, an unknown mode reading as a clean sweep, then wording about which mode
reads what), and a claim enumeration (29 sentences and comments plus every restatement in 855 tracked files) ended it. The push-time private-reference scan then refused the edited private-name list line (an edited line counts as added), so the list line stayed byte-identical to the archived original and three added lines (`PUBLIC_NOW`) filter `crate` out of it, folded into the unpushed commits by a tree filter; round 5 read that rewrite (the trees differ from the pre-rewrite ones only by that change and the harness's two edits) and found one stale sentence in `CLAUDE.md`, fixed.

## Measurement

The tree scan on the merged tree before the change: 52 hits in 18 files (db 2, host 33, private_repo 12, project_repo 5), exit 1;
after: 0 hits outside `planning/active/` and exit 0 (the nine hits in `CLAUDE.md`'s generated conventions are reported, not failed,
and are fixed at their source in the skills repository). The mutation table, 19 cases in a scratch `git init` of the files the
allowances name (`mutation_table.py` and its output in `findings.md`): each of ten allowances deleted brings back exactly its
hits (23, 5, 5 and seven of 1), a second token on an allowed `m1` line, a client-style prefix on an allowed slug, a changed year,
`m1` in a file off the list, an allowed slug or the record id in a file off the list, and `crate` put back all report exactly the
planted hit, and each exits 0 again with it restored; a mistyped mode refuses; a line added to the script itself is not reported,
the accepted whole-file exemption of the scan (not a pass). The Plan review's reproduction: unmodified, the script reports 17 lines
against itself at `data-raw/`.

## Evidence

`mutation_table.py` and `findings.md` ("Verification: the mutation table") and `review-round*.md` and `review-verdict.md` in this directory.

## Owed

- Report to the owner that the generated conventions' nine hits remain, fixed in the skills repository; nothing is filed from here

Closed by: the pull request for branch 411-triage-public-sweep-py-tree-hits-in-trac
