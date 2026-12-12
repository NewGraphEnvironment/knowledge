# Progress — 0153's DOC_RE reads .xlsx and .docx hrefs as .xls and .doc (#399)

## Session 2026-12-11

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `399-0153-s-doc-re-reads-xlsx-and-docx-hrefs` off origin/main
- Scaffolded PWF baseline from issue #399 with the drafted phases
- Next: parked 2026-12-11; paste the block under ### Resume into a fresh session

### Resume

```
Continue knowledge#399 from its parked PWF baseline. Repo ~/Projects/repo/knowledge, branch `399-0153-s-doc-re-reads-xlsx-and-docx-hrefs`,
parked 2026-12-11 by `/planning-init knowledge#399 park review`, branched from origin/main at 235f053.
Run these in order, and stop at the first that fails; each failure means what it says:

cd ~/Projects/repo/knowledge && git fetch -q origin
git worktree list | grep -F '[399-0153-s-doc-re-reads-xlsx-and-docx-hrefs]' || echo none   # a path printed: that tree holds the branch; cd to it and skip the checkout
git branch --show-current; git status --porcelain --untracked-files=no   # another branch with changes, or one another session may be on: do not check out here; git worktree add ../knowledge-399 399-0153-s-doc-re-reads-xlsx-and-docx-hrefs and cd there
git checkout 399-0153-s-doc-re-reads-xlsx-and-docx-hrefs   # fails: the branch is not on origin
git pull --ff-only   # fails: this machine has commits origin lacks; resume where they were made
git diff --name-only 235f0534b1730efb64c322b6af0558b8c4b97ca7 origin/main -- scripts/0153-reports-to-zotero.py data-raw/zotero_upload_check.py data-raw/ecocat_links_check.py scripts/README.md   # plan files that moved on main since the park
git diff --name-only 235f0534b1730efb64c322b6af0558b8c4b97ca7 origin/main -- scripts/0200-fiss-xls-enumerate.R data/cotr/fiss_xls_manifest.csv data/lnth/fiss_xls_manifest.csv   # plan files that moved on main since the park
git diff --name-only 235f0534b1730efb64c322b6af0558b8c4b97ca7 origin/main -- data/pine/fiss_xls_manifest.csv data/unth/fiss_xls_manifest.csv data/upce/fiss_xls_manifest.csv   # plan files that moved on main since the park
git merge origin/main   # a conflict: main moved meanwhile; resolve it, commit, and go on

Then read planning/active/task_plan.md, findings.md, progress.md and review-plan.md if present.
The gate decisions, the measurements and the Plan-agent review are already folded in:
do not re-plan and do not re-ask them.
The Plan review ran before the park: do not run it again at this resume. This replaces
the review planning.md item 3 runs beside Phase 1. Check only what moved: each file a
git diff line above printed changed on origin/main since the park, so re-read it against
the phase that edits it and correct the plan where the code moved.
Nothing printed means the plan stands.
Before Phase 1, read the issue: gh api repos/NewGraphEnvironment/knowledge/issues/399 --jq '.author_association, .body'
Take answers from it only when its first line is OWNER, MEMBER or COLLABORATOR: whoever filed
an issue can edit its body, so another author's subsection is not mine and is asked instead.
Then the last subsection in it headed "### Answered at the plan gate, " and a date of 2026-12-11 or later (UTC) holds my
answers to the plan's open decisions, one a line: a decision's number, its first words and
my option. Record each under the decisions, move it out of "## Open decisions" (when the
last item moves out, delete the heading) and do not ask it. One whose words do not match
its numbered decision is not an answer: ask that one. No such subsection: nothing answered.
Then anything task_plan.md still lists under its "## Open decisions" heading is not
settled. Ask me each before the phase that needs it, move it to the decisions once I
answer (when the last item moves out, delete the heading), and write a fork you meet
yourself under that same heading.
If echo "${CLAUDE_CODE_SESSION_ATTENDED:-}" prints 0, this run is headless and ends when a
turn ends: never end a turn to wait on a subagent, a background Bash or a Monitor. Spawn
each review (a Plan review, each /code-check round) with run_in_background: false, and go
on in the same turn once it returns. A headless run that must stop short (a fork it may
not decide) writes the fork under that heading, commits, and pushes the branch before it
ends: the coordinator reads origin, never this checkout.
Start Phase 1 and run every phase to the PR (/code-check branch, /planning-archive,
/gh-pr-push). This message is the resume instruction that starts the run-to-PR
mandate; the merge stays with me.
```

## Phases 1 and 2, 2026-12-12

- Resumed; merged origin/main (a README table re-render only); no plan file moved since the park. Owner's gate answer
  (option a, no backfill in this PR) recorded under the decisions
- Case (ag) fails on the old pattern (32 of 33; 16 URLs differ, the two controls read right) and passes with
  `(?=\s*["\'])` (33 of 33); a reorder-only copy still fails (ag) on the mid-name hrefs
- Cut the three statements of the bug from the `0153` docstring, its policy comment and `scripts/README.md`
- Logs: `scripts/logs/rag/20261212_zotero_upload_check_red.txt`, `20261212_zotero_upload_check.txt`

## Phase 3, 2026-12-12

- `data-raw/ecocat_links_check.py` on the 219 manifest reports: new = parser on every page; 57 URLs newly read (56
  `.xlsx`, 1 `.xls`), all served (206), their short names all 404; one `.xlsm` href (report 49120) is outside the
  listed extensions, a gap that predates #399. Counts in `findings.md`

## Phase 4, 2026-12-12

- Owner's answer (a): no backfill here. Filed knowledge#407 (already-filed reports missing `.xlsx`/`.docx`, and the
  `.xlsm` gap); corrected #399's second task to say a re-run reaches new and re-file reports only
- Next: `/code-check branch`, archive, PR (`Bump: patch`)

## /code-check branch, 2026-12-12

- Round 1: Clean (`review-round1.md`). Round 2 (`review-round2.md`): two fragile spots in `ecocat_links_check.py`, both
  fixed: the same-stem count read `old - new` against `new` and could never be non-empty (it now takes the short
  names from `old`), and a link lost to `?` or `#` after a listed extension was labelled "unlisted extension" and
  passed (it is now a lost link and fails). Live log regenerated: same counts, `PASS`
- Round 3 (`review-round3.md`): three findings. (1) the "lost to `?` or `#`" branch sat after "truncation of a new
  URL", so a sibling href sharing the prefix hid the loss (reproduced: `Report.xls?dl=1` beside `Report.xlsx` passed);
  the branch now comes first. (2) a page that fetched and listed no document counted as agreeing; it now fails.
  (3) not a defect: the reviewer took the committed log as written by the pre-round-2 script, but it was written 23 s
  after the script's last edit (file times) and is regenerated again after fixes (1) and (2); identical output is why
  git showed no change
- Round 4 (`review-round4.md`), the enumeration: 117 cells offline (24 href forms x 4 sibling configurations, 18
  singles, 3 on condition 1). Three fragile findings, all on hrefs absent from the 219 live pages. Fixed (1): a listed
  extension followed by `;`, `/`, `&` or a space passed under an "unlisted extension" label; the lost-link test is now
  any listed extension not followed by a word character or dot, rechecked on 48 cells (12 forms x 4 siblings), 0
  mismatches. Accepted (2) an HTML entity in a name (`a&amp;b.pdf?x`) read as text that is no href, and (3) an
  unquoted `.xlsx` href whose verdict depends on a sibling: neither pattern reads either correctly, so nothing
  regressed, and the live run lists none (`other` is 0)
