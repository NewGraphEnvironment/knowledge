# Findings — Backlog move 25: coho life history, upper Fraser coho records (#309)

## Issue context

**If we do it:** coho life history reads as one quoted research file checked against its pages; the upper Fraser coho
records hold our eDNA beside the Province's, FDIS and NuSEDS, each record behind NAZR, FRAN and STUL is checked, and
the NuSEDS records the Pacific Salmon Foundation corrects are flagged. **If we never do:** coho questions are answered
from the PDFs each time, link's coho range waits for want of a check, and NuSEDS is taken at face value.

Backlog move 25 in `planning/backlog.md` (batches 35 and 36).

It waits on the moves its row in `planning/backlog.md` lists. The 2026-12-06 pass (#392) added move 39 (#395), which
OCRs three scans into `habitat_modelling` and `coho`, DFO's 1996 Fraser River coho report among them, so this move
quotes the `coho` store after it.

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and
files each other piece as its own issue naming move 25, for the next `/backlog-sweep` to place in another move.

### 35. Coho life history

**Touches:** a new `research/coho_life_history.md`, `scripts/0280-literature-verify.R`, `inst/NOTICE.md`,
`research/README.md`, `data/coho_additions.csv`. **Gate:** the topics, BC first; whether the missing PDFs are filed
first. Member: #287.

### 36. Upper Fraser coho records

**Touches:** `data-raw/coho_upper_fraser_records.R`, `research/coho_upper_fraser.md`, `inst/NOTICE.md`, and on a v2
set `R/nuseds_records.R`, `scripts/0340-nuseds-build.R`, `data/nuseds_README.md`, `data/nuseds_release.csv`,
`tests/testthat/test-nuseds.R`, `scripts/README.md`, `CLAUDE.md`; a new `data/cu_du_decoder.csv` if the decoder is
tracked. **Gate:** the Foundation's flags as a `v2` column, a separate table or `research/` only; whether to track the
CU-DU decoder with its NOTICE row; the eDNA verdict definitions. Members: #289, #285.

## Exploration (2026-12-15, at `main` ab51a1da)

- Every move move 25 waits on is done (backlog Moves table). Move 39 (PR #424) took `coho` from 53 to 55 documents
  and pushed it on 2026-12-15 (`scripts/logs/rag/20261215_0150_395_*_coho.log`).
- Members read free at the plan (`members_check.sh`: FREE #287, #289, #285). None of the three has comments.
- `0280`'s `QUOTED_DEFAULT` (`scripts/0280-literature-verify.R` line 76) lists the bull trout, grayling,
  `coho_upper_fraser.md` and `kokanee_sockeye.md` files; `inst/NOTICE.md`'s "Quotes from published sources" names the
  same set.
- Bull trout life history (#198, `planning/archive/2026-11-issue-198-bull-trout-life-history/`) was one PR for one
  issue: 170 quotes, 14 store queries with expectations written first, meaning audit 36, 7, 1 findings over three
  rounds, then folded into four files (2,095 to 2,919 words each). Grayling's is six files. So #287's "one research
  file" is written as topic files from the start (decided in the plan, mechanism).
- #285 names the log `20261127_upper_fraser_records.csv`; the file is `scripts/logs/coho/20261127_coho_upper_fraser_records.csv` (Plan review, A2). `knowledge/nuseds/v1` carries no conservation-unit column, so the decoder join needs a probe first (A1).
- `research/coho_upper_fraser.md` (2,081 words, #284) holds the 31 records and the four verdicts; #289 adds a fifth
  kind (the eDNA verdicts) and #285 the Foundation's flags beside its five NuSEDS populations.
- Our eDNA may be read into knowledge (the owner, 2026-11-27), open sources only; the store it comes from is private,
  so knowledge's tracked text names it in words only, and a script reads its path from the environment.
- This Mac has Zotero (`~/Zotero/zotero.sqlite`) and cred 0.17.0; the worktree has no `data/rag/`, so the build pulls
  `coho` from the bucket with a verified connect.

## Errors Encountered

| Error | Resolution |
|-------|------------|
