# Plan review for #301 (2026-12-27)

Blockers raised: 0
Owner forks: 0

A `Plan` agent read the plan against the live issue, the reader of the Members table, link's tile contracts, the backlog
and this repo's rules. Each finding was checked before it was folded or declined.

- **G1, the waits-on cell was described and not given (Gap): folded.** Reproduced: the bare reference followed by `merged`
  reads; the same reference inside a sentence does not, and would stop the order when the row is reached.
- **G2, nothing said what happens to the row when the tiles issue is filed (Gap): folded.** Its number replaces the first
  cell.
- **G3, the tiles entry would keep "from link's habitat export" beside the new wording (Gap): folded.** The source is
  reworded.
- **A1, a new version of link's tile contract is not the only way (Assumption): folded.** Reproduced: link keeps a separate
  contract for its change tiles. The form is left to link.
- **Acc1, the read-back passes with a broken waits-on cell (Acceptance): folded.** Reproduced in the reader: once an answer
  is found, a later row that names no issue is skipped before its wait is read. The cell is now read on its own.
- **Acc2, "no new hit" had no baseline (Acceptance): folded.** The three known hits are written in.
- **S1, the heading "Decided at the gate" (Scope, minor): declined.** It is the plan format's fixed heading, and the line
  under it says that no one approved the plan in the pane.

No finding under Ordering. The reviewer found no owner's decision taken, and not filing the tiles issue yet right by this
repo's rule.

## Files the plan names

planning/backlog.md
research/review_grades.md
data-raw/public_sweep.py
.gitleaks.toml
