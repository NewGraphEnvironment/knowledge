# Findings — research/parameter_sets.md: fold into one topic statement under the research-file check's limits (#369)

## Issue context

`research/parameter_sets.md` is 5,125 prose words against the research-file check's 3,000 (`research_check.sh`, 2026-12-05). #276's rearing scores left it at 2,750; #323's chinook spawning sections (PR #362) took it past the limit.

The fold keeps the path, and every heading another file cites (`CLAUDE.md`, `NEWS.md`, `research/README.md`, `scripts/README.md` and the three `data-raw/parameter_sets_*.R` scripts name it, and `research/habitat_literature.md` cites its "Spawning" heading). It leads with what is now known for rearing and spawning together, and drops the sections stacked by the issue that added them; `research/README.md`'s row says what the file now covers. The next `/backlog-sweep` places it.

## The budget (measured 2026-12-06 at c8fd3ec6)

The check counts words on lines outside code fences that do not open with `|`. Of the file's 5,125:

| part | prose words |
|---|---|
| `### The verdict rule` (rearing; lines 106 to 143) | 500 |
| `### The spawning readings` (lines 237 to 290) | 804 |
| `### The spawning verdict rule` (lines 291 to 317) | 424 |
| frozen by the scripts' guards | 1,728 |
| everything else | 3,397 |
| budget for everything else (3,000 less the frozen) | 1,272 |

So the rest must lose about 2,100 words (62 %). Tables are free, so figures go into tables.

## What guards the file

- `data-raw/parameter_sets_score.R` (lines 66 to 85): `rule_block()` takes `### The verdict rule` to the next `##` or `###` heading, trailing blank lines trimmed; the oldest commit that holds that heading (`git log --follow -S`) must give the same block as now.
- `data-raw/parameter_sets_spawn_score.R` (lines 88 to 96): the same for `### The spawning readings` and `### The spawning verdict rule`, each heading required exactly once as a whole line, oldest commit by `git log -S`.
- Both scripts need the evidence or the database host, so neither runs on a fold; Phase 3 replicates the comparison.

## Cited by

`CLAUDE.md` (the path, line 226), `NEWS.md` (0.10.0, 0.9.x bullets), `research/README.md` (row), `scripts/README.md` (the verdict rule `research/parameter_sets.md` set first), `research/habitat_literature.md` (the path; "Spawning"), `data-raw/parameter_sets_read.R:23` ("The spawning readings"), the two score scripts above.

## Errors Encountered

| Error | Resolution |
|-------|------------|
