## Checklist read

- `code-check-python.md`: in full (9 headings).
- `code-check.md`: the prose of all 14 mechanisms, plus "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present" and ""Public bucket" ≠ listable: GetObject vs ListBucket"; 22 of 39 headings not read.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`", "A failed `git fetch` leaves the comparison you make next reading stale refs", "A skill's bash blocks run as separate calls, and its `$` + digits are replaced by its arguments"; 73 of 77 not read.
- `code-check-r.md`: "`load_all()` refuses an installed dependency below the `Imports:` floor, so measure old-against-new from a frozen worktree"; 136 of 137 not read.
- `code-check-spatial.md`: "FWA lookup area follows watershed codes, so side channels get the river's", "A relation between FWA watershed codes is not a place"; 101 of 103 not read.
- index, diff and changed files read from file (`planning/backlog.md` by the passages this branch edits, the move table, and every line a search found naming moves 65 to 72, their issues, the v3 upload, #239 or the low-flow script, not end to end).

## Clean

No issues found.

## The mechanism, and where it reaches

Round 1's defect: a fact restated away from its source, with the word that said what it was of (a date read, a date built) lost. Each sentence the branch writes or changes in `planning/backlog.md` was held to its source for that.

| place | claim | source read | verdict |
|---|---|---|---|
| Verified paragraph | 73 open; #509 the one unplaced, no comments | frozen list, the issue | holds |
| Verified paragraph | the only five calls into wet's internals | search of the R, Rmd, Python and SQL files outside `planning/` | holds (lines 106, 117, 121, 368, 372) |
| Verified paragraph | wet 0.14.0 of 2026-12-23 has the three replacements | release, `NAMESPACE`, `wet_catalog()` | holds |
| Verified paragraph | both manifests unchanged, built 2026-12-04 and 2026-12-05 | live manifests, `data/segment_low_flow_run.csv` | holds, dates are build dates |
| Verified paragraph | no `discharge.wet_load`, so #239 waits | #239's own condition | the condition holds; the database was not read this round |
| Verified paragraph | move 69 met; 44, 65 and 11 not | v3's manifest (200 without credentials, written 2026-12-23), #429 and #162 open, link's backlog move 17 still waiting | holds; move 11 is the owner's word, no source to read |
| Verified paragraph | five claimed moves, none changing #509's files | each branch's three-dot file list | holds |
| Verified paragraph | move 68 merged since the report, 72 still open | today's open list | holds: the frozen list less #496 |
| Verified paragraph | two open wet issues, both named in #509 | both searches run again, #373 and #374 there | holds; the searches find #373, #509 names both |
| Verified paragraph | two research files flagged, both carried | round 2's run | not run again |
| Move row 69 | v3 uploaded 2026-12-23 | manifest, #219 | holds |
| Move row 72, `## Order` row 91 | one issue, lane AG, provable while the trees stand | #509, manifests | holds; the condition is kept |
| Batch 88 | the upload went first from the published build, decided 2026-12-22, up 2026-12-23 | #219, #301 | holds; each date says what it is of |
| Batch 88 | #322 and PR #514 edit the same research file | #322's third task, PR #514's file list | holds |
| Batch 91 | filed 2026-12-22; three internals, five calls; two exported, the third an address | #509, the script, wet's release | holds |
| Batch 91 | proof sentence (changed after round 1) | live manifests, run record | holds: read date and build dates each named |
| Batch 91 | same digests, byte-identical tables, only commits and wet version change | the script's writer; wet 0.13.7 against 0.14.0 | holds by reading: the monthly reader's code is unchanged, the traits reader changes only how it names its default manifest, and the manifest address recorded is the same. Not rerun |
| Batch 91 | what the rerun needs; leave the tables if wet republishes | the script (it always writes them, and stops on another HYDAT release) | holds |
| Batch 91 | five segments high, four across 1,000 km², the balance's flow on the same area | published BULK part (1,103.4 km² at all five), #509, `size_class()`, published September flows (the balance's equal at all five) | holds; the river's own areas are wet's figures |
| Closed list | nine issues, their pull requests and moves | each issue and pull request | holds |

Copies elsewhere in `planning/backlog.md`:

- Move 69's wait: the older Verified paragraph of the 2026-12-22 pass is a dated record. The four places left to PR #514 are in its diff. The gate notes of merged moves 6 and 18 are history. No open move's text still makes move 69 wait.
- Move 68 done: move 65's row names it only as an order, which is met; batch 46's section says it comes before the runs, still true; batch 87's section is ticked.
- The closed issues: none is a member of an open move or listed as a single.

Issue bodies: #509 (batch, release, replacements, areas) and #512 (upload date, decision date, the order with #322 and PR #514, title without the waiting mark) agree with the file. #512 states the reason for the order in the past tense.

## Would a later session be misled?

Batch 88: no. Batch 91: no. One note for its build, not a defect: the four segments' wrong size class moves none of the published km. Each source's September flow there, published and scaled, gives the same class on the 1,000 km² ratios as on the 100 to 1,000 km² ones, and the balance's published flow scaled down to the river's own area gives the same class too. NewGraphEnvironment/wet#364 says the same (0 km of any class). The sentence `research/segment_low_flow.md` gains should say so, or a reader may doubt the table.

## Also checked

- `backlog_pass.py` run on `origin/main`'s file gives the branch's `planning/backlog.md` byte for byte.
- Private text in the added lines: searched for home paths, temp paths, local addresses and ports. None.
- Not checked: a rerun of the low-flow script, the lanes and model checks, the research-file check, and the placed count's split.
