# Code-check round 3 of #377 (backlog sweep 2026-12-06)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped); none of the other headings read.
- `code-check-shell.md`: no heading read (the diff holds no shell code; the parser was run, not changed); all others not read.
- `code-check-r.md`: no heading read (no R in the diff); all others not read.
- `code-check-spatial.md`: no heading read (no spatial code); all others not read.

Index, diff and changed files read from file.

## What was checked (beyond rounds 1 and 2)

- Parser on the current file after `git fetch` (origin/main still 1d05bd41): `free` gives #345, #357, #358, #369;
  `lanes` for moves 35-37 prints only the seven pairs, all settled by `waits on` (34-36 through 35).
- Batch 55 against origin/main: the files naming `research/parameter_sets.md` are exactly CLAUDE.md, NEWS.md,
  `research/README.md`, `scripts/README.md`, `research/habitat_literature.md` (its "Spawning" cite) and the three
  `data-raw/parameter_sets_*.R` scripts (plus one historical log); the three `###` blocks exist and both extractors stop
  at the next level-2/3 heading. "No open move edits the file": no Touches line but batch 55's names it, and neither
  open PR (#379, #366) touches it.
- Batch 52's "move 33 (in flight)": #357 carries `in-flight`. Batch 53's Stuart & Chislett precedent: a `replace` row
  for `stuart_chislett1979AspectsLife` is on main. Batch 54 against #374's body: holds.
- Open PR #379 (move 34) edits `research/README.md`, CLAUDE.md and `scripts/README.md`, which batches 53-55 name in
  words under the line-edit rule; no hidden clash with a Touches path.
- #371's closed line: #177, #180, #232 carry no labels; the move umbrellas filed since (#345, #357, #358, #382) carry no
  `umbrella` label.
- Public text: no host, machine name, port, credential path or home path in the diff's added lines; the one mention of
  the skills repository (review-round1.md) matches how origin/main's CLAUDE.md already names it.

## Findings

- **[severity: fragile]** #382's body (filed), its second paragraph — the start instruction reads "Run
  `/planning-init <this issue>` once move 34 has merged", while the same paragraph, the Moves row (`waits on` 33, 34)
  and batch 52 say move 35 also waits on move 33 (#357, in flight), which writes the attachment verdicts table move 35's
  OCR and recorded merges write. Move 34's PR #379 is open and move 33 has no PR yet, so move 34 is likely to merge
  first; a session following the body's instruction would start move 35 while move 33 still holds the verdicts table,
  the clash `waits on` exists to prevent (`backlog_moves.sh free` would not offer it, but the body is what the session
  reads). The report in `planning/active/task_plan.md` (Ranked top three, item 3: "Move 35 once move 34 merges") carries
  the same omission. Fix: "once moves 33 and 34 have merged" in #382's body (and the report line).
  - **Rule:** none
