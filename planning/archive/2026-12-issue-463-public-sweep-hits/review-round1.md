# Code check, round 1 (#463 branch)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 headings under Mechanisms (table rows skipped), "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it"; 22 headings not read.
- code-check-shell.md: "`gh` CLI", "A list read page by page repeats an item when the list grows between pages", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`"; 74 not read.
- code-check-r.md: 0 read, 136 not read (no R in the diff).
- code-check-spatial.md: 0 read, 101 not read.

index, diff and changed files read from file

## Exemption tokens: what each is computed from, and what it does not cover

| token | computed from | guarded code also reads | not covered |
|---|---|---|---|
| `ALLOW_RENAME` | timeline event id, matched text | pattern name, the event's old and new title joined, the field label | pattern name and which side of the retitle. Neither can change on a recorded event, so no gap. Checked live: issue 4 has one rename event, with that id. |
| `exempt()`, tracking pointer | URL contains `/pull/`, the matched full owner/name form | title or body, and the kind of text (body, comment, review, retitle entry, revision) | field, kind, position and count. Accepted by the owner. |
| `exempt()`, formula term | URL ends `/issues/20`, matched text | title or body | which occurrence: a later real use of the same text there is skipped. Recorded in review-plan.md item 12. Comments on that issue are not covered, as before. |
| commits `ALLOW` | commit sha, matched text | the whole message | occurrence count. Key unchanged by this diff. |
| project-name lookahead | the branch-name stem and year, read rightward only | every line, item, revision and message, `tree` included | whatever precedes the stem: finding 1. |

## Checked and holding

- `tree` and `commits` exit 0 with no hits.
- The scratch harness passes 10 of 10 on the script as committed. The unchanged script fails 8 of 10, and each of the seven planted defects turns at least one case red.
- The saved `history` run lists 33 items, 29 of them with a revision dated before 2026-11-01, as progress.md says. The saved `github` run reads no hits.
- All 12 edited items: the live body equals the `.new.md` text, the script's patterns find nothing in title or body beyond the tracking pointer exemption, line counts are unchanged, and no Markdown is broken. The renumbered cross-references on #4 match their targets by title, the description that replaced its third cross-reference matches the target issue, and the pull request described on #78 is one.

## Findings

- **[severity: fragile]** data-raw/public_sweep.py:34. The new exception is keyed only on what follows the stem. A name with any `<word>-` or `<word>_` in front of the branch-name stem and year is hidden, in every mode including `tree`, where no other exception reads this way. CLAUDE.md:321-323 and data-raw/README.md:25-27 say a measured false positive never exempts a whole pattern and that a prefix on an allowed name still shows; neither mentions this exception. review-plan.md records that only strings ending in the branch form are hidden, so it was seen, but it can be closed cheaply: put `(?<![a-z][-_])` in front of `backlog-sweep-20\d{2}\b` inside the lookahead. Tried on a copy: the harness still passes 10 of 10, the plain, number-prefixed and `origin/` branch forms stay quiet, and the word-prefixed form reports.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/review-plan.md:24-25 (item 10) says a kind of detail was kept out of the committed plan. planning/active/findings.md:39-40 and planning/active/progress.md:106-107 carry that kind (locators into public items), so the statement is not true of the branch. findings.md is already on origin; the progress.md lines are not committed yet and can still be cut back to the neutral count, or item 10 reworded to say what was actually kept out.
  - **Rule:** none
