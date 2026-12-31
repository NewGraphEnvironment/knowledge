# Code-check round 3: branch 572-backlog-sweep-2026-12-31

## Checklist read

- code-check-python.md: in full
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped), and "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present"; 23 headings not read
- code-check-r.md: "Regenerated binaries churn git even when nothing changed" (most of it); 141 not read
- code-check-shell.md: "A failed `git fetch` leaves the comparison you make next reading stale refs", "An S3 multipart ETag depends on the uploader's part size, so try every size that gives its part count"; 77 not read
- code-check-spatial.md: no heading names anything this diff uses; 103 not read
- index, diff and changed files read from file

## Clean

No issues found.

## The mechanism behind the earlier findings

Each earlier finding was a present-tense sentence about the state of a text or a repository this file does not own (an issue body, `link`'s pull requests, `link`'s thresholds). It was read once and written as if that state would hold, and then this pass's own edits or another session moved it. The rule is code-check.md "Written data outlives the fix".

Every place it reaches, read again at 19:25 UTC on 2026-12-31:

| place | what it says of something else | verdict |
|---|---|---|
| backlog.md, Verified | `link`'s `default` at 13.49 % from 0.128.0, 10.49 % at 0.127.0; the register at 15 % | true at the tags; the register is unchanged on `main` |
| backlog.md, Verified | #429 and #162 open; `link`'s move claimed 2026-12-31; its last prerequisite merged that day; no builds yet | true: `link`'s Decisions name two merges to wait for, and both are in (17:13 and 19:15 UTC). Its own pre-run gate is a step of that move. The builds clause says when it was read |
| backlog.md, Verified | no `discharge.wet_load` in the database | not checked here; `link`'s move reloads that table, so this stops being true then, and the paragraph's date covers it |
| backlog.md, Verified | no move claimed, no pull request open; three research issues left for the next pass | true, and dated; #573, #574 and #575 are open and say the same |
| backlog.md, track lines | #139 closed 2026-12-31, `link`'s value carried by move 82; #564 done in PR #566 | true |
| backlog.md, Order row 101 | the register and #491's instructions "still name 15 %" | true of #491's paragraph. #491 now also carries this pass's dated line with the adopted value, and batch 101 says both. No harm |
| backlog.md, batch 101 | #491 has the 15 % paragraph with a dated line under it; #464 rewrites every page; the retune reads `link`'s `default` | true of both bodies and of the code |
| backlog.md, batch 102 | "Two more places carry the old address"; the note's published copy differs; the private file is refused | true: a search of the tree finds no other place outside records, and the addresses were read again |
| backlog.md, closure lines | #553, #554, #564, #139 | true |
| task_plan.md, "Decided at the gate" | "#568 takes two places its body does not name" | out of date since this pass edited #568, the same shape as round 2's clause. It is a decision recorded at the park, the next line names the two places, and nothing acts on it. No harm |
| task_plan.md, "Research issues" | no issue has the three files in its title | out of date since this pass filed them; the section is the draft from before the filing. No harm |
| task_plan.md, "Why 101", the ranked list, "The waits" | #491 names 15 %; `link`'s runs can start at any time | true, with the merge time given |
| findings.md, claims table | #491's body, `link`'s move, the flow load | true of the paragraph it names; the table is dated |
| #571 | the register proposes 0.15; #491 carries a dated line; #464 generates the same pages | true. Its opening ties the retune's start to the register, and its last paragraph says the retune reads `link`'s `default` |
| #568 | where the old address is; the note goes up with move 65 | true |
| #491 | the dated line on 0.1349, and #571 rewriting the paragraph | true. Its passage on cutthroat's 40 m³/s is out of date, and #573 lists it. "Waits on: moves 68 and 69" stands beside "have merged", as it did before this pass |
| #464 | #571's order line | true. Two older conditions in it (#462 landing, PR #457 merging) are met, which only frees it. Not this pass's text |
| #573 | `link` cleared the 40 m³/s limit in 0.129.0; #558, #491 and #301 still treat it as standing | true of all three bodies. A search of every open issue's body finds no fourth |
| #574 | the status line says the first entry is pending; 285 index rows | true |
| #575 | verified 2026-10-31; cred 0.17.0 installed | true on this machine |

A search of every open issue's body finds none but #491 and #571 that says 15 % is proposed for bull trout rearing, and none but #568 that names the old address.

## Also checked

- The script over `origin/main`'s file gives the committed file byte for byte (7 edits); a second run refuses with exit 1. `main` has not moved past the branch.
- Parser: moves 82 and 83 are free and tick on a copy; `umbrellacheck` prints nothing for 82, 83 or 65; `unplaced` over the 53 frozen numbers gives #572 alone; the new clashes are 44, 49 and 65 with 82, and 65 with 83. 56 issues are open: the 53 and the three filed.
- Every Touches path is tracked but the two marked new. The label check, its test and the page's table are where batch 101 says.
- Two public files gave the same bytes and ETag at both addresses, and one private file was refused at both.
- Private text: the public sweep's `tree` and `commits` modes. Nothing found.

Not checked: the absence of `discharge.wet_load`, a rebuild of the methodology bundle, and the pick distances, which rounds 1 and 2 each worked out.
