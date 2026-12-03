# Code check, round 2: backlog pass #324

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (all fourteen; table rows skipped). No heading under
  "Rules that stand alone", "Security" or "Spreadsheets and PDFs" names a tool or shape this diff uses (markdown only),
  so none was read (25 headings not read).
- code-check-shell.md, code-check-r.md, code-check-spatial.md: no heading names a tool, shape or pattern this diff
  uses (no shell, R or spatial code changes), so none was read (all headings not read).

## What was run

- `backlog_moves.sh list`, `next`, `lanes`, `free` on the branch's `planning/backlog.md`: all rc 0, every row parses;
  `next` and `free` both give `/planning-init #272`. `lanes` on the branch is byte-identical (`cmp`) to `lanes` on
  `origin/main`'s copy. On a copy with move 20 ticked, `free` names #270 (move 18, lane I) and #306 (move 22, lane M)
  and `next` names #270: round 1's rewritten Lanes paragraph and top-three item 2's "`next` names it first" hold.
- `unplaced` over the 85 open issues prints #324 and #326-#329 only. The findings' frozen set (81) equals its placed
  list (81 distinct numbers); each category's members were found where the placed count says (Order rows for the 32
  batched, the Singles list for the 13, the Tracks paragraph for the 24).
- Live GitHub: #70's table is member-first and `umbrella.sh` lists #235, #317, #320, #322, #71 with `NEXT #320`;
  #139 lists #323 after #281 with `NEXT #280`; #312 carries `(batches 38, 39 and 41)` and a `## 41.` section whose
  Touches and gate match the backlog. #326-#329's live bodies equal findings.md's four drafts exactly. None of the six
  placed issues has a comment; #320, #322 carry `track:gradient`, #323 `track:baselines`; #219, #272, #276 carry
  `in-flight` and no other move umbrella does. PR #319 says "Relates to #219"; PR #316 closed #282; PR #321 wrote the
  two files #320 edits.
- Premises against `origin/main` 490c089a: `sample_site_gradient_check.R` lines 465, 467, 471 are `length_class`,
  `past_segment_top`, `coverage` as cited; the article's line 368 and line 99 are as cited, and no `cut-` token
  appears outside line 99's chunk (round 1's fix (a) holds); `vignette_cut_points.R` line 118 carries `link_run` and
  `token_cut`; `habitat_literature.md` reads `**Verified:** 2026-09-30`; `CH,spawn,S,no_response`; no
  `parameter_sets` path on `main`, eleven on 0ddd7fb6.
- Private-text scan of every added line: only the accepted `~/Projects/repo/knowledge` resume block.

## Findings

- **[severity: fragile]** planning/active/findings.md:29 (Premises, #323) and planning/active/task_plan.md:134 ("Also
  noticed"): both say #276 has "no PR open". PR #325, "Score bcfishpass's example parameter sets on chinook rearing
  (#276)", head `0ddd7fb6` (the very tip both sentences cite), was opened 2026-12-03T00:59:22Z, before the baseline
  commit 24d0011f (01:06Z) and an hour before the build filed #326-#329 (02:00Z); it is open now. So the sentence was
  false when committed, and step 5's re-list at the go did not catch it. The owner decides on this report, and its
  "#323 waits on its merge" and "releasing the label is ... the next session's" read differently once a PR exists.
  The backlog's own text ("#276 (in flight)") is still true.
  - **Rule:** code-check.md "The probe is broken before the world is"

- **[severity: fragile]** planning/active/task_plan.md:84 (top three, item 1): "every other open move waits on it
  through `CLAUDE.md` or `research/README.md`". Move 18 (batch 27) names neither: its Touches are `scripts/0230…`,
  `R/fdis_passes.R`, `scripts/0220…`, `scripts/0250…`, `research/fdis_export.md`, and `lanes` prints
  `CLASH 18 20: research/fdis_export.md` only. The quantifier fails for the one move the same report then says frees
  at move 20's merge. Round 1's fix (b) rewrote the Lanes paragraph and left this sentence with the same framing.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/backlog.md:107-109 (also planning/active/task_plan.md:72-74 and
  planning/active/findings.md:85, edit 5): "#322, which also edits `data-raw/site_gradient_check.R`, `CLAUDE.md` and
  `research/fdis_export.md` (moves 18 and 20 hold it), so it follows move 20 and never runs beside move 18". #322's
  body does edit `CLAUDE.md` (its "Two link facts for `CLAUDE.md`" item), and `CLAUDE.md` is on the Touches of open
  moves 13, 20, 22, 23, 25, 26, 27 and 28 (`lanes` clashes every pair of them on it). The sentence lists `CLAUDE.md`
  among the files and then names only 18 and 20 as holders, so a reader schedules #322 right after move 20 beside
  move 22, which the same report recommends taking at that moment and which edits `CLAUDE.md`. Either "it" means
  `fdis_export.md` alone and the `CLAUDE.md` holders are missing, or it means the list and "moves 18 and 20" is wrong.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/findings.md:34 (Premises, #318): "`git grep Reconnaissance1` on `main`
  finds only the kept key `ministryofenvironment2008Reconnaissance1`". On `origin/main` that grep also hits
  `finsconsultingltd_2001Reconnaissance1` and `skrconsultants2002Reconnaissance1` (`data/zotero_attachment_verdicts.csv`,
  `scripts/0275-zotero-attachments-tidy.py`, a rag log, #172's archive). The premise that matters, no tracked file
  cites `…1a` (`git grep Reconnaissance1a` is empty), holds; the "only" does not.
  - **Rule:** none

No parser breakage, no leak, and no inconsistency between `planning/backlog.md` and the live bodies of #312, #139,
#70 or #326-#329.

index, diff and changed files read from file
