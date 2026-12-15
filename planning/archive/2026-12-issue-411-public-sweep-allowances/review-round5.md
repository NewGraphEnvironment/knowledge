# Review round 5 (#411, the PUBLIC_NOW filter and the history rewrite)

## Checklist read

Index, diff and changed files read from the checklist directory; `code-check-python.md` read in full (no rule in it applies: the change is a list filter and two harness edits; the script's name does not shadow a stdlib module, no `re.match`/`$`, no f-string line breaks). The `code-check.md` mechanisms that apply were read as prose: "One fact derived twice", "A guard that fails toward pass", "Verification that reads its own output", "Restore the bug and prove the guard fires". Everything below was run in a detached worktree of HEAD (eaddc299), removed afterwards; the checkout was not modified.

## Checks

1. **The rewrite changed nothing else.**
   - `git diff backup-411 HEAD` shows exactly two files: `data-raw/public_sweep.py` (+4/-1: the list line back to the original's text, plus the comment, `PUBLIC_NOW = ("crate",)` and the filter line) and the archive's `mutation_table.py` (2 lines: the 'crate put back' case now sets `PUBLIC_NOW = ()`; the planted line `# m4 63333` no longer carries a private name).
   - Pairing the nine commits above 658cfa8c by order (`git log --format=%T` of both ranges), tree to tree: every pair differs by the identical script patch (the `+/-` lines hash the same in all nine); pairs 1 and 2 differ only in the script; pairs 3 to 9 also differ in the harness, which sat at `planning/active/mutation_table.py` until the archive commit (pair 9) and at the archive path in it. No other file differs in any pair.
   - Commit messages: the concatenated message bodies of both ranges have the same md5; author and dates of the heads match (07:18:16, 07:17:31, 07:17:05).
   - The list line, as built in the rewritten history, is byte-identical to the original at `planning/archive/2026-10-issue-56-public-flip/public_sweep.py` (`git diff` of that file against `data-raw/public_sweep.py` shows only the comment, the filter, and the #411 changes).
2. **`PRIVATE_REPOS` as built is exactly the old list minus `crate`.** Imported the module in the copy and exec'd the original's assignment: old list 12 names, new list 11, `old minus crate == new` including order, no empty element, none contains `|`. The regex text is unchanged (same f-string, same `\b` anchors). Probed each of the 12 old names against `NewGraphEnvironment/<name> x`, `<name>#12`, `NewGraphEnvironment/<name>x` and `Xx <name>#3` under the old and new patterns: the only differing results are the three `crate` strings, now not matched. No name is a prefix of another in the list, so the prefix case does not arise. The filter compares whole names, so it cannot drop a longer name that merely starts with `crate`.
3. **Sentences saying `crate` left the list.** Outside `planning/archive/2026-10-*`: the archive README ("`crate` left the private-repository list, which also covers the `github`, `commits` and `history` modes"), `task_plan.md` ("so it leaves the sweep's private list", "`crate` is removed from the pattern"), `progress.md` ("`crate` left the private list"), `findings.md` (triage row "drop `crate` from `PRIVATE_REPOS`"; mutation row "crate put back into `PRIVATE_REPOS`") and `data-raw/README.md`/`CLAUDE.md` (which do not name it). All remain true of the code: the name is out of the pattern all four modes build, and putting it back is the `PUBLIC_NOW = ()` mutation. None describes the mechanism as editing the list line, so none is contradicted. (`findings.md` line 24 is a dated measurement record and `task_plan.md` a plan; both read correctly with the filter.)
4. **Runs in the copy.**
   - `python3 -I data-raw/public_sweep.py tree`: exit 0, `-- no hits` (plus the reported-not-failed line: host 3, internal_ref 5, local_path 1 in CLAUDE.md's generated conventions).
   - `python3 -I data-raw/public_sweep.py commits`: exit 0, `-- no hits`.
   - `mutation_table.py` (one run, 61 s): exit 0; baseline exit 0 with 0 hits; every one of the 18 cases reports `ok` with the same exit, hit count and files as the table in `findings.md` (23, 5, 5, 1 each for the seven single-hit allowances, and so on), and each exits 0 with the allowance restored; the mistyped mode refuses; the line-added-to-script case is `not reported` as accepted.
   - 'crate put back': exit 1, 1 hit, `DESCRIPTION` (expected files and count), restore exit 0. For the right reason: with `PUBLIC_NOW = ()` on the real tree the sweep also reports the other 11 lines naming the package (`DESCRIPTION:78`, `R/evidence_receipt.R:67`, `R/grade_receipt.R:101`, ...), so the case's single hit is just what the scratch repo holds, and restoring `PUBLIC_NOW` clears it.

## Findings

- **[severity: fragile]** CLAUDE.md:264 — "the #56 public sweep, `data-raw/public_sweep.py` (kept in the #56 archive until #411)" reads as if the script were still in the archive; the file is at `data-raw/public_sweep.py` and is no longer in `planning/archive/2026-10-issue-56-public-flip/` (the archive README and ~40 archived plans still cite the old path, which `task_plan.md` leaves as written). Not caused by the rewrite (identical in `backup-411`); once #411 merges the parenthesis is wrong.
  - **Rule:** none (documentation staleness, `code-check.md` "Documentation Staleness")

No issue found in the rewrite itself, the filter, the harness edits or the sentences about `crate`.

index, diff and changed files read from file
