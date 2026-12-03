# Code-check round 4: terminal enumeration of the three fix commits

Base origin/main 490c089a, branch tip b8b36b03. Measured 2026-12-03 from 02:32 UTC.

## Checklist read

From `code-check.md`, `## Mechanisms`, I read the prose of every H3: "A guard that fails toward pass", "A fixture that
cannot reach the failure mode", "A proxy is not the property", "Verification that reads its own output", "A guard's
scope, escape hatches, and remedies", "A fix lands in one of two callers that share a harness", "Restore the bug and
prove the guard fires", "A shared working tree, and what generators leave in it", "A wrapper's exit is not the work",
"Zero-length, empty, and unset are three different things", "The probe is broken before the world is", "Written data
outlives the fix", "Serialization loses meaning silently", "One fact derived twice". I read the first one's evidence
table as well, and the other tables only where a heading pointed to them. Index, diff and changed files read from file.

## Findings

- **[severity: fragile]** planning/active/findings.md:19-20 and planning/active/task_plan.md:106-107: the duplicate
  search is described as "over all states" / "open or closed", but its parenthetical names only open issues: "#33, #64,
  #70, #320 and #322 name them (in their bodies) for other work". A grep of all 327 issue and PR bodies, every state,
  shows closed issues naming the four files too: #28, #52 (`habitat_weights`), #29 (`ip_models`), #194, #198
  (`bt_spawning`), #235, #317 (`field_gradient`), and PRs #30, #32, #37, #41, #43, #221, #297, #321. None of them
  re-verifies or folds a file, so the main clause holds. But a reader takes the parenthetical as the search's list of
  hits, and that list is incomplete. The fix: say "the open issues #33, #64, #70, #320 and #322 name them for other
  work" in both copies. backlog.md carries no copy.
  - **Rule:** `code-check.md`, "A guard's scope, escape hatches, and remedies" (a restatement names its population six
    ways; the member list is one).

No other finding: every other sentence below measured TRUE. No changed fact has a stale copy left in `planning/backlog.md`
or `planning/active/*.md` (review-round files excluded). The parser reads both files the same: `list`, `lanes` and
`unplaced` exit 0, and `lanes` is byte-identical to origin/main's copy. The added lines carry no private text.

## Enumeration

The set has 26 claims, from 18 `+` hunks in the four files.

| file:line | claim | verdict | measurement |
|---|---|---|---|
| findings.md:19-20 | Searching all states for the four files' names finds no issue that re-verifies or folds one; #33, #64, #70, #320 and #322 name them for other work | TRUE as worded; the list is incomplete (finding) | `gh api --paginate issues?state=all` gave 327 bodies, grepped with jq: the five open issues name them for other work (#33 l.11 "full write-up is", #64 l.11, #70 l.30, #320 l.1/12 and #322 l.5/7 add to `field_gradient.md`). The closed issues and PRs listed in the finding name them too. None re-verifies or folds |
| findings.md:30 | PR #325 is open, and #276 still carries `in-flight` | TRUE | `gh pr view 325`: OPEN, closes [276], head 0ddd7fb6. `gh issue view 276`: labels in-flight, track:publish, track:wedzin-webmap |
| findings.md:35 | `git grep Reconnaissance1a` on main finds nothing; no tracked file cites `…1a` | TRUE | `git grep -c Reconnaissance1a 490c089a` printed nothing (rc 1). The control `git grep -c Reconnaissance1` hits 7 files, so the search reads. A case-insensitive `…Reconnaissance1[a-z]*` finds no `1a` |
| findings.md:35-37 | The kept key is cited in `data-raw/sample_site_gradient_check.R`, `research/field_gradient.md` and #317's archive | TRUE (exactly those three) | `git grep -l ministryofenvironment2008Reconnaissance1 490c089a` lists those 3 paths. The other `Reconnaissance1` hits are other keys (`finsconsultingltd_2001…`, `skrconsultants2002…`) |
| findings.md:47-49 | link#132 (open) threads bcfishpass's user habitat classification into link's classification once a fresh change ships | TRUE | `gh issue view 132 --repo …/link`: OPEN, "Thread known_habitat through lnk_pipeline_classify once fresh#189 ships". Its body threads `user_habitat_classification.csv`. fresh#189 is OPEN |
| findings.md:49 | #323 reads that file onto link's segments itself (its step 2) | TRUE | #323 body, Proposed Solution step 2: "Read the known reaches onto link's segments and score each spawning set" |
| findings.md:73 | The stream-splits article's prose names neither network's cut tokens | TRUE | `git show 490c089a:vignettes/tuning-stream-splits.Rmd`: the only `cut-` is chunk line 99 (`token_cut == "cut-full-top"`). An awk pass outside the fences finds no `cut-` and no `token` |
| findings.md:89 | `research/fdis_export.md` is in moves 18 and 20 | TRUE | `backlog_moves.sh lanes`: `CLASH 18 20: research/fdis_export.md` is the only clash naming it |
| findings.md:89 | `CLAUDE.md` is in every open move but 18 | TRUE | `list` gives open moves 13, 18, 20, 22, 23, 25, 26, 27, 28 (8 and 11 are `waiting`). In `lanes`, CLAUDE.md is in every pair among 13, 20, 22, 23, 25, 26, 27, 28. `18 x` is FREE or clashes on fdis_export only. 8 and 11 carry no CLAUDE.md (FREE with 13) |
| findings.md:89 | so #322 follows move 20 and runs beside no open move | TRUE | #322's body edits CLAUDE.md (l.1, l.8), `site_gradient_check.R` and `fdis_export.md` (l.7), so it clashes with every open move. The live #70 row for #322 waits `#272 merged` |
| findings.md:150 | Before the rewrite, `members` printed every row but the hand-added #322 row as `?`, and `next` answered `TOFILE 1` | TRUE | #70's revision of 2026-12-02T17:25:31Z, from GraphQL `userContentEdits`, run through `umbrella.sh` with a `gh` shim serving it: members gave `? 1`…`? —` (8 rows) then `knowledge#322`; next gave `TOFILE 1` |
| findings.md:151 | Each row's piece is kept from the live body except where the shape adds to it | TRUE | The old and live tables, row by row: #235, #317, #320, the FISS harvest (2b→2c), row 3 and #71 are identical. #322 gains the fdis_export clause, row 4 gains "; waits on …" and row 5 gains ", after 1 to 4", as the shape drafts |
| review-plan.md:20-22 | The table is rewritten member-first, the waits are put in the tool's grammar, and each piece is kept except where the shape adds to it | TRUE | As above. The live header is `issue \| order \| piece \| waits on`, and the live `next` gives `NEXT …#320`. The correction note is accepted |
| review-plan.md:25 | PR #325 had opened at 00:59 UTC | TRUE | createdAt `2026-12-03T00:59:22Z` |
| task_plan.md:33-34 | Before the rewrite, it read every row of #70 but the hand-added #322 row as `?` | TRUE | the shim run above |
| task_plan.md:34 | `next` stopped at `TOFILE 1`, never offering #320 or #322 | TRUE | the shim run gave `TOFILE 1` and no NEXT line |
| task_plan.md:34-35 | The columns swap, and the waits move into the grammar (`#272 merged`; fresh waits as `<owner/repo#N> merged`) | TRUE | live rows: #322 `#272 merged`, rows 3 and 4 `NewGraphEnvironment/fresh#257 merged`, the rest `-`. `next` reads them without refusing |
| task_plan.md:35-36 | A wait the grammar cannot read moves into its row's piece | TRUE | the old waits on row 4 ("…fresh#257's lidar sampling and coverage flag") and row 5 ("1 to 4") now sit in their pieces |
| task_plan.md:36-37 | #322's row takes 2b, with a clause on its fdis_export fold, and the FISS-harvest row becomes 2c | TRUE | live rows 10 and 11 of the body |
| task_plan.md:75-76 | The gradient lane parenthetical and "runs beside no open move" | TRUE | the same text as findings.md:89, measured above |
| task_plan.md:86-87 | Every other open move waits on move 20 (its `waits on` cell names move 20) | TRUE | `list`, the waits-on column: 13 (…20…), 18 (17, 20), 22 (20, 24), 23 (20, 22), 25, 26, 27 and 28 each include 20. The waiting moves 8 (12, 19, 27) and 11 (10) are not `open` |
| task_plan.md:87 | #322 waits on move 20's fdis_export fold | TRUE | live #70 row: "its FDIS block edits `research/fdis_export.md`, which move 20 folds \| #272 merged" |
| task_plan.md:100 | Move 20 comes first; every other open move waits on it (moves 8 and 11 wait on Al's word) | TRUE | `list`: 8 and 11 are `**waiting** on Al's word…`. `next` and `free` print only `/planning-init #272` |
| task_plan.md:101-102 | Once move 20 merges, moves 18 and 22 can run at once: they clash on nothing, and `free` on a copy with move 20 ticked names both | TRUE | `lanes`: `FREE 18 22`. `tick '#272' <pr> copy` gave `TICKED move 20`, then `free copy` printed `/planning-init #270` and `/planning-init #306` |
| task_plan.md:106-107 | No issue, open or closed, re-verifies or folds any of the four files; #33, #64, #70, #320 and #322 name them in their bodies for other work | TRUE as worded; the list is incomplete (finding) | as findings.md:19-20. All five hits are in bodies |
| task_plan.md:137-138 | #276 is finished on its branch (tip 0ddd7fb6), in PR #325, which opened 2026-12-03 during this plan; it still carries `in-flight` | TRUE | `git ls-remote`: the branch is at 0ddd7fb6, which is the PR head. createdAt 2026-12-03T00:59Z, 7 minutes before the baseline 24d0011f (01:06Z), whose text already holds the plan review. The label is present |
| backlog.md:48 | The stream-splits article's prose names neither network's cut tokens | TRUE | as findings.md:73 |
| backlog.md:108-109 | The gradient-track parenthetical, "follows move 20" and "runs beside no open move" | TRUE | as findings.md:89 |

### Stale copies

Grepped `planning/backlog.md` and `planning/active/{findings,progress,review-plan,task_plan}.md` for the old wordings
and their paraphrases: `word for word`, `no PR`, `PR open`, `PR is open`, `never runs beside`, `hold it`, `finds only`,
`no hit`, `names any of the four`, `chains through`, `one move at a time`, `every row as`, `No open \`link\``,
`through \`CLAUDE.md\` or`, `names neither`. The only hits are review-plan.md:21 and :25, which are the accepted
in-place correction notes. The new wordings (`#325`, `TOFILE`, `hand-added`, `every open move`, `runs beside`) appear
only at the enumerated lines, the accepted Resume block, and findings.md:241, which agrees. task_plan.md:135 says #132
reads every row as `?`, and that is TRUE: `umbrella.sh members knowledge#132` prints `? 1`…`? —`, and `next` gives
`TOFILE 1`.

### Parser

- `backlog_moves.sh list`: rc 0, 28 rows.
- `lanes`: rc 0, 55 lines, byte-identical (`cmp`) to `BACKLOG_ROOT=<worktree> lanes <origin/main copy>`.
- `unplaced`, fed the 85 open issues: rc 0. It prints #329, #328, #327, #326 and #324, the research issues deliberately
  not placed and the pass's own issue. origin/main's copy also printed #323, #322, #320, #318, #315 and #311, which the
  pass placed.

### Private text

The fix diff's `+` lines hold no hosts, machine names, ports, home paths, private repos or client identifiers. A grep for home paths, machine names, private repository names, ports and service-file entries found
nothing, and a positive control fires. The fix diff file matches `git diff 6025244b..HEAD` with the review records
excluded.
