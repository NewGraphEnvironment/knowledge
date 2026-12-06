# Findings — Backlog move 30: research files folded, the last PR (#344)

## Issue context

Backlog move 30, batch 43: #264 (`research/bull_trout_life_history.md`) and #292 (`research/grayling_life_history.md`),
the last of #272's three PRs. Every quote that stays stays verbatim and the prose around it shortens; the quote check
(`scripts/0280-literature-verify.R`, through `QUOTED`) is rerun. `research/bull_trout_life_history.md` cites
`research/habitat_literature.md` by its heading "Bull trout: what the literature does and does not give". Each
`research/README.md` row says what its folded file now covers. Waited on moves 29 (#343, PR #364) and 31 (#342, PR #356): both merged.

## Measured 2026-12-05 (before any edit)

The research-file check's prose rule: words on lines outside ``` fences that do not open with `|`. Quote words are
those inside a passage `"…" (key, p. N)` as `0280` parses it.

| file | prose words | words inside quotes (not the cost: see below) | quoted passages | citation keys |
|---|---|---|---|---|
| `research/bull_trout_life_history.md` | 8,745 | 4,072 | 170 | 23 |
| `research/grayling_life_history.md` | 12,690 | 5,962 | 245 | 24 |

So the quotes alone are over the 3,000 limit: the issues' premise (shorten the prose, keep every quote, end under the
limit) does not hold for one file each. See `## Open decisions` in `task_plan.md`.

Per section (prose words / words inside quotes):

| bull trout section | prose | quote |
|---|---|---|
| (head) and In brief | 692 | 0 |
| What are the forms, and do they mix? | 1,530 | 886 |
| When do they migrate and spawn? | 1,616 | 962 |
| Where do they build redds? | 1,205 | 624 |
| How long do the eggs stay in the gravel? | 414 | 212 |
| Where do young bull trout live, and when do they leave? | 1,701 | 934 |
| How cold? | 282 | 24 |
| How are the forms split across BC, and which units are listed? | 820 | 430 |
| What the documents read here do not settle | 359 | 0 |
| How the quotes are checked | 126 | 0 |

| grayling section | prose | quote |
|---|---|---|
| (head) and In brief | 771 | 0 |
| What are the forms, and do they mix? | 1,393 | 657 |
| When do they migrate? | 1,318 | 700 |
| When and where do they spawn? | 2,845 | 1,436 |
| How long do the eggs stay in the gravel? | 296 | 154 |
| Where do fry live, and do they drift? | 1,826 | 998 |
| Where do juveniles and adults spend the summer? | 2,092 | 1,147 |
| Where do they spend the winter? | 801 | 400 |
| What limits them? | 744 | 449 |
| What the documents read here do not settle | 525 | 21 |
| How the quotes are checked | 79 | 0 |

## What the check counts, and the split map (plan review, 2026-12-05)

The check counts the whole `> "…" (key, p. N)` line, `>` mark and citation included, so the cost of the quotes is
the words on quote lines, not inside the quotation marks: 4,754 (170 lines) for bull trout, 6,944 (244 lines) for
grayling, about 28 words a passage. Counted with `awk` over lines starting `>` outside fences. Neither file has an
issue-headed heading (`sections=0`); issue numbers sit only in the `**Issues:**` line. The check always exits 0 and
only prompts a re-filed issue.

Recommended split under (a), by quote-line words (prose words of each section in the tables above):

| new file | sections | quote-line words |
|---|---|---|
| bull trout forms and units | forms; units split across BC | 1,006 + 526 = 1,532 |
| bull trout migration, spawning, eggs | migrate and spawn; redds; eggs | 1,116 + 720 + 248 = 2,084 |
| bull trout juveniles and cold | juveniles; cold | 1,106 + 32 = 1,138 |
| grayling forms, migration, eggs | forms; migrate; eggs | 773 + 818 + 187 = 1,778 |
| grayling spawning | spawning | 1,693 |
| grayling fry and winter | fry; winter | 1,145 + 487 = 1,632 |
| grayling summer and limits | summer; limits | 1,320 + 521 = 1,841 |

Two bull trout files cannot carry the prose (2,670 and 2,084 quote-line words leave under 1,000 each, and the head,
"Not settled" and "How the quotes are checked" repeat in each); three grayling files cannot either (spawning's 1,693
quote-line words and its 2,845 prose words would have to fall to about 1,000 to share a file). Each new file needs a
`**Verified:**` line or the check flags it `undated`.

## Citers found 2026-12-05 (outside `planning/archive/`)

- `research/habitat_literature.md:17` and `:153` name `bull_trout_life_history.md` (and `:17` the grayling file)
- `research/bt_spawning.md:32` names `bull_trout_life_history.md`
- `research/grayling_habitat.md:6`, `:20`, `:308`, `:314` name `grayling_life_history.md`
- `research/README.md` rows at lines 19 and 35
- `scripts/0280-literature-verify.R:75` `QUOTED_DEFAULT` lists both files
- `NEWS.md:73` mentions #140's grayling evidence (not this file's path as a citation)
- `research/bull_trout_life_history.md:305` cites the habitat-literature heading, which exists in `research/habitat_literature.md`

## What was built (2026-12-06, owner's answer (a): every quote whole)

The check counts the whole `> "…"` line; the quotes alone are 4,754 and 6,969 words, so one file each is impossible.
Sections were assigned whole where they fit and the grayling spawning section was cut where its sites and homing begin.
No passage was trimmed or dropped: the 170 and 245 quote lines of the originals are the quote lines of the new files
(a multiset comparison of the lines, none missing, none added). Prose around the quotes is the original's, with a short
`In brief` per file drawn from the original's bullets, the `Not settled` bullets assigned to the file that holds their
topic, and one cross-section pointer (an "above" that now points to a sibling file) reworded.

| new file | sections of the original | words by `research_check.sh` |
|---|---|---|
| `bull_trout_forms.md` (the old file, `git mv`) | forms; units | 2,919 |
| `bull_trout_migration.md` | migrate and spawn; cold | 2,436 |
| `bull_trout_redds.md` | redds; eggs | 2,073 |
| `bull_trout_juveniles.md` | juveniles | 2,134 |
| `grayling_forms.md` (the old file, `git mv`) | forms; limits | 2,809 |
| `grayling_movements.md` | migrate; winter | 2,760 |
| `grayling_spawning.md` | spawning, from timing to the other rivers' fry | 2,593 |
| `grayling_spawning_sites.md` | spawning, from why streams differ to age at spawning; eggs | 1,773 |
| `grayling_fry.md` | fry | 2,362 |
| `grayling_summer.md` | summer | 2,574 |

Before: `words=8745 sections=0 verified=2026-11-16` and `words=12690 sections=0 verified=2026-11-26`, both `FLAG words`.
After: every file `OK`, `sections=0`. Citers changed: `research/habitat_literature.md` (two places), `research/bt_spawning.md`,
`research/grayling_habitat.md` (four places), `research/README.md` and `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R`.
`bull_trout_redds.md` carries the sentence naming `research/habitat_literature.md`'s heading.

## Errors Encountered

| Error | Resolution |
|-------|------------|
