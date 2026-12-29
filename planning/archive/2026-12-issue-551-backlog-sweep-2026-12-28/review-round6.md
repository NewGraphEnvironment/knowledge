# Code-check round 6 (#551): the round-5 fix delta, and every copy of who reloads and when the owner answers

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: all 39 H3 headings read; the prose of all 14 H3s under `## Mechanisms` read in full (table rows and evidence
  blocks skipped); none of the 25 headings outside it read past the heading.
- `code-check-shell.md`: all 79 headings read; two rules read in full ("`git diff a..b` compares TIPS; a change on `a` shows up as
  the branch's", "A failed `git fetch` leaves the comparison you make next reading stale refs"); 77 not read past the heading.
- `code-check-r.md`: all 142 headings read; none read past the heading (the delta holds no R).
- `code-check-spatial.md`: all 103 headings read; none read past the heading (the delta holds no spatial code).
- index, diff and changed files read from file.

What was run: `planning/active/backlog_edits.py` applied to `origin/main`'s `planning/backlog.md` (origin/main 109999ac, confirmed
against GitHub's `main` after the fetch) reports 10 edits, rc 0, and the result is byte-identical (`cmp`) to the branch's
`planning/backlog.md`. #491's flow-reload paragraph is byte-identical to the backlog's batch 46 paragraph, and every other paragraph
of batch 46 is in #491's body bar the "Carried by" line. The backlog parser was run on copies of the file at a39c0a58 and at HEAD
(the checkout's file untouched, `cmp` after): `list` 79 rows, `lanes` 15 lines and `unplaced` (the 57 open issues on stdin:
#554, #553, #551) are identical before and after. Move 65 still lists `waiting` on link's province-wide builds and #162, moves 78
and 79 `open`. Private-text check over the delta's added lines and the four bodies: no home paths, host or machine names, ports,
credential files or private repository references found.

## Copies

"Who reloads, and when the owner's answer comes", every copy in `planning/backlog.md`, the four bodies, and the planning files the
delta touched:

| where | text (kind) | verdict |
|---|---|---|
| `planning/backlog.md:573`, order row 97 (`backlog_edits.py:65`) | "one rerun; the database's reload is link's own issue's, which move 65 checks" (new, F1) | consistent with batch 46 and batch 97 |
| `planning/backlog.md:1231-1238`, batch 46 (`backlog_edits.py`, same text) | link's move reloads first; this batch checks what it left and loads whole where a check fails; keeping the 2026-10-24 load whole or as link's side copy is the owner's to decide on link's issue, "before its reload and before any load of this batch's" (new, F2) | consistent; the added clause covers a database link's reload never reached, where this batch's whole load would drop the old table |
| #491 body, batch 46 section (lines 84-94) | generated from the file; byte-identical paragraph | consistent |
| `planning/backlog.md:1191`, batch 46 | "floors tuned before its upload and reload are rerun after it" (passive) | consistent |
| `planning/backlog.md:2333-2347`, batch 97 | the low-flow script needs no reload; "the reload is link's own issue's, the retune checking what it left on the database it runs on (batch 46)" | consistent |
| `planning/backlog.md:2405`, singles | #239 waits until a database holding a build is reloaded by wet 0.4.36 or later (no reloader named) | consistent |
| #348 Problem, third bullet | "the database's flow load is reloaded before `0310` runs on it" (passive) | consistent |
| #348 Proposed, task 1 | "Reload the flow load (by \"The flow reload\" below), then rebuild the evidence" (changed) | consistent through its pointer: the section's checks decide whether this batch loads, and its owner gate holds; round 5 found an extra reload after link's harmless |
| #348 "The flow reload", tasks 1-3 | check what link#687 left; load whole where a check fails; the owner decides on link#687 "before its reload and before any load here"; what stops until the promotion (changed) | consistent with batch 46 ("here" in #348 = "this batch's") |
| #541 "What changed", last sentence | on a database holding the published grades' load, read #348's steps and link#687 first | consistent (points at both copies that hold the gate) |
| #541 Proposed, task 1 | "The reload is NewGraphEnvironment/link#687's, before link's province-wide builds read wet; on the database the retune runs on, the retune checks what it left and loads whole where a check fails (#348 ...; backlog batch 46)" | consistent; it states no owner gate itself and points at the section that does |
| #541 Proposed, task 3 | the low-flow script "needs no reload"; "The retune (#348) rebuilds the evidence on the reloaded flow" | consistent |
| link#687 Proposed, tasks 1-2 | drop and reload before the next build with `discharge_source: wet`; copy the old annual pick to a side table before the drop | consistent: link reloads |
| link#687 "From knowledge", bullets 1-2 | after the reload `0326` refuses and `0325` will not publish; "for the owner, before the drop on the database holding knowledge's published build": kept whole, renamed aside, is the owner's; knowledge's retune checks and loads only where a check fails | consistent with "before its reload"; the knowledge-side clause needs no copy there, since it is one decision asked once |
| #554 body (filed 2026-12-28 from the pass) | "The database's flow is reloaded before the next retune (#348)" (passive) | consistent |
| `planning/active/task_plan.md:20-22`, "Decided at the gate" | "#541's database reload goes to the retune (move 65) ... #541 says the retune already reloads the flow" | **not consistent**: F1 below |
| `planning/active/task_plan.md:23-28` | link's move reloads first; move 65 checks; the old table left to link's issue and the owner | consistent |
| `planning/active/task_plan.md:38-45`, open decision 1 | (a) rename aside before link's reload / (b) link's side copy; if unanswered (b); the new line on link's side table name under (a) | consistent with link#687 (its tasks copy the pick to a side table; link's archived backlog pass words it "a side table that names it") |
| `planning/active/task_plan.md:189-200`, the ticked body-edit task | the round-4 note added by this delta says the rename wording below was cut back and the reload is link#687's | consistent as a marked record |

The new clause and the parser: move 65 waits on link's province-wide builds, which come after link#687's reload, and link#687 puts
the owner's question before that drop, so the answer is due before move 65 frees in the ordinary order. On a database link's reload
never reached, the same single question on link#687 governs, so the clause adds no wait the Moves row would need to name. The parser
reads none of the changed prose: its three outputs are unchanged.

## Findings

- **[severity: fragile]** `planning/active/task_plan.md:20-22` (a "Decided at the gate" bullet) — "#541's database reload goes to
  the retune (move 65), not to move 78. #541 says the retune already reloads the flow" is a copy of the reload fact round 4 cut back:
  #541's first task now gives the reload to link#687, with the retune only checking and loading where a check fails. The bullets at
  23-28 refine it but do not say it is superseded, and round 5's sweep of `task_plan.md` (which listed 190-197 as a superseded record)
  did not list this one. "Decided at the gate" is the section the archive and the PR report are written from, so the bullet can be
  carried out as a live decision. Remedy: mark it the way the delta marked the ticked task at 189 (the reload is link#687's; move 65
  checks what it left), or reword its first sentence to "#541's database step goes to the retune (move 65), not to move 78".
  - **Rule:** code-check.md "Written data outlives the fix"
