# Code check, round 2 (#463 branch)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 headings under Mechanisms (table rows skipped), "Documentation Staleness", "An
  assertion that matches an interpolated value cannot see the claim around it"; 23 headings not read.
- code-check-shell.md: "`gh` CLI", "A list read page by page repeats an item when the list grows between pages",
  "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`"; 74 not read.
- code-check-r.md: 0 read, 136 not read (no R in the diff).
- code-check-spatial.md: 0 read, 101 not read.

index, diff and changed files read from file

## What each token is computed from

| token | computed from | guarded code reads | result |
|---|---|---|---|
| `ALLOW_RENAME` | timeline event id, matched text | each pattern over the event's old and new title joined; REST items carry no `rename_id` | holds |
| `exempt()`, both arms | item URL, one matched text | each distinct match in title or body, per item or revision | holds; the tracking arm is the owner's accepted decision |
| commits `ALLOW` | commit sha, matched text | each distinct match in the message | holds |
| lookahead with lookbehind | the branch stem and year, and the two characters before them | every line, item, revision and message | hides no more than the branch stem and year; its description is finding 1 |

## Clauses over a population

| clause | members | result |
|---|---|---|
| "The other modes read no `ALLOWED`" | github, commits, history | holds (commits reads its own `ALLOW`) |
| "passes over the backlog sweep's branch name in every mode" | tree, github, commits, history, all, the generated count | holds: all read `RX` |
| "`github` accepts one retitle entry" | the one pair in `ALLOW_RENAME`; `all` runs the same function | holds |
| "the other modes one per distinct matched text in an item (in history, a revision)" | github, commits, history | holds, read as per pattern and per title or body |
| "with a word joined in front it is, and reports" / "with no word joined in front" | a word joined in front, by its last character and the joiner | fails for some members: finding 1 |

## Run and verified

- `tree` and `commits` exit 0 with no hits. The scratch harness passes 10 of 10. The unchanged script fails 8 of 10,
  and each planted defect, the dropped lookbehind included, turns at least one case red.
- The counts in the planning files that can be checked offline agree: the saved `history` run lists 33 items, 29 with
  a revision dated before 2026-11-01, and the planning-time `github` line counts add up.
- The saved `github` run predates the round 1 pattern change. The current patterns over the live issue and PR titles
  and bodies, conversation comments and review comments give 0 hits (reviews and retitle entries were not re-read).
- The merge gate's check for added pointers to private repositories reports none for `origin/main..HEAD`.

## Findings

- **[severity: fragile]** data-raw/public_sweep.py:33 and data-raw/README.md:27. This hits earlier-round changes (b),
  the pattern comment, and (c), the README sentence, both about the lookbehind of change (a). The comment says that
  with a word joined in front of the branch name it "is, and reports"; the README says the name passes "with no word
  joined in front". Measured on `RX["project_repo"]`, a hyphen or underscore join is silent when the word in front
  ends in a capital or a digit (the unchanged pattern reported the hyphen forms), when a lowercase word is joined by an
  underscore (no `\b` falls there, so the pattern never matched it, and the `_` arm of the lookbehind is never
  reached), and after any other joiner such as a full stop. Only a lowercase word joined by a hyphen reports. What is
  hidden is only the branch stem and year, so this is a wrong description rather than a leak. Fix the words, not the
  pattern (widening the lookbehind would report the issue-numbered branch names): say "with a lowercase word
  hyphenated in front it still reports" in both places. The CLAUDE.md sentence makes no such claim and holds.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
