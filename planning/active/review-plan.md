# Plan review of #463

Blockers raised: 2
Owner forks: 1

A `Plan` agent read the draft against the issue, the sweep, the earlier scrub records and the saved text of the flagged
items. Each finding was probed against the saved data before it was folded.

1. **Blocker: a fifth report repository on #417 (line 12) was missing from the item list.** Confirmed. Folded into
   Phase 2.
2. **Gap: decision 1 gave raw counts and left out what (a) leaves readable.** Confirmed (44 items raw, 28 real, about
   33 after the edits). Folded: the counts, and that (a) stops short of the instructions.
3. **Blocker: edit or recreate is the owner's, but sat under the gate's decisions.** Confirmed: move 83's gate in
   `planning/backlog.md` names it. Folded into decision 1; only the no-answer default stays under the gate heading.
4. **Gap: the rename allowance keyed on the URL would hide a later retitle.** Confirmed from the script. Folded:
   keyed on the event.
5. **Gap: "per item" loses revision times in `history()`.** Folded: de-duplicated per revision.
6. **Acceptance: stubbing `gh()` reaches one of the three changed functions.** Confirmed from the script. Folded.
7. **Acceptance: a clean `github` run does not prove the edits.** Folded: local pattern run and a line-level diff
   before each write.
8. **Gap: two lines on #75 name a repository bare.** Confirmed. Folded into Phase 2.
9. **Gap: recreating had no steps, and one option was not a real choice.** Folded: a conditional Phase 2 box; the
   "accept nothing" option is dropped.
10. **Scope: the committed file said what is still readable and where.** Folded: that detail is not in the plan, and
    the deletion list stays out of the repo.
11. **Assumption: `--jq .body > file` adds a newline.** Folded into the edit method.
12. **Assumption: issue 20 could show a new hit.** Probed: it holds two matches, both the formula term. Folded: the
    exemption covers every one.

The review also tested the lookahead: it hides only strings ending in the sweep branch's form.

## Files the plan names

data-raw/public_sweep.py
data-raw/README.md
CLAUDE.md
planning/backlog.md
