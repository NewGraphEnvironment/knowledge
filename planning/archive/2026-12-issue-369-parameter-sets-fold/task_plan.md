# Task: research/parameter_sets.md: fold into one topic statement under the research-file check's limits (#369)

`research/parameter_sets.md` is 5,125 prose words against the research-file check's 3,000 (`research_check.sh`, 2026-12-05). #276's rearing scores left it at 2,750; #323's chinook spawning sections (PR #362) took it past the limit.

The fold keeps the path, and every heading another file cites (`CLAUDE.md`, `NEWS.md`, `research/README.md`, `scripts/README.md` and the three `data-raw/parameter_sets_*.R` scripts name it, and `research/habitat_literature.md` cites its "Spawning" heading). It leads with what is now known for rearing and spawning together, and drops the sections stacked by the issue that added them; `research/README.md`'s row says what the file now covers. The next `/backlog-sweep` places it.

## Decided at the gate

No plan gate in this pane: parked for the coordinator's plan gate, drafted 2026-12-06 from the issue, which has no comments beyond the claim.

- **The three rule blocks stay byte-identical, in place** (a mechanism, decided here). `data-raw/parameter_sets_score.R` stops unless `### The verdict rule` reads as at the commit that first held it, and `data-raw/parameter_sets_spawn_score.R` stops unless `### The spawning readings` and `### The spawning verdict rule` do. A block runs from its heading to the next `##` or `###` heading. The three are 500, 804 and 424 prose words: 1,728 of the check's 3,000, so everything else must fit in 1,272 prose words (3,397 now). Table rows do not count (`research_check.sh` skips lines opening with `|`), so figures move into tables and the prose says what each shows.
  - Not chosen: moving the blocks to a file of their own. It would restart the pre-registration record the guards read, rewrite both scripts' `rule_file`, and the issue says the fold keeps the path.
- **No value is re-measured.** The fold restates what the tracked tables in `data/tune/parameter_sets/` hold; the `**Verified:**` dates (rearing 2026-12-02, spawning 2026-12-05) stay, and the Phase 3 check ties each kept number to its table.
- **Headings other files cite stay exactly:** `## Spawning` (`research/habitat_literature.md`), `## The readings` and `### The verdict rule` (`data-raw/parameter_sets_score.R:4`), `### The spawning readings` and `### The spawning verdict rule` (`data-raw/parameter_sets_spawn_score.R:5`). The rearing guard matches `^### The verdict rule` as a prefix and takes the first hit, so no other heading may start with that text; the spawning guard needs each of its two headings once, as a whole line. A block ends at the next line opening `## ` or `### `, so the heading after each block is exactly `##` or `###` (a `####` or a bold line would not end it and the text after would join the frozen block).
- **The new outline** (the plan review's, 2026-12-06): `## Short answer`; `## The sets`; `## The readings` (a short `### What is scored`, then the frozen `### The verdict rule`); `## What came back` (rearing; this heading is what ends the frozen block); `## Spawning` (a short preface, the frozen `### The spawning readings`, the frozen `### The spawning verdict rule`, then a `###` results heading); `## Caveats`; `## Specification` (short). Rearing results go after the rule, never inside `## The readings` below it.
- **Build by splicing, not retyping.** The new file takes each frozen block's lines from git (`git show <first commit>:<path>`, the first commits being `6464baa6` for the rearing rule, in `bcfishpass_parameter_sets.md` there, and `43cec8f2` for the two spawning blocks), so no byte of a block (−, ³, ≥, ≤, trailing spaces, wraps) is typed again. The run tables name those SHAs (`verdict_rule_commit`), so they stay the first commits.
- **A caveat that limits a claim is kept.** The cut goes to what a frozen block or another section already says (the specification, which the scripts' headers carry; the spawning caveats the frozen readings repeat; "What this is not", which the caveat on the segment predicate repeats) and to prose a table shows. Nothing moves into table rows to get under the check, which skips them: a row holds a figure, and the sentence beside it says what it shows. If a caveat that limits a claim cannot fit in 1,272 words, the build stops there and the fork goes under `## Open decisions`.
- **NEWS** (mechanism, #359's precedent): `NEWS.md` opens at the released `# knowledge 0.11.0`, so the bullet goes under a new `# knowledge (development version)` heading, which the release bookkeeping renames. It is one line beyond the move's declared files, as #359's was.
- **The `**Verified:**` dates stay** (the fold reads the tables again and re-measures nothing); the age check passes until 2027-01-31 on them.

## Phase 1: Fold the file

- [x] Before editing, record in `findings.md` the three blocks' first-commit SHAs and a sha256 of each block, the check's count (5,125) and the numeric tokens of the old file (the blobs stay in git)
- [x] Rewrite the lead as one statement of rearing and spawning together: `**Verified:**` and `**Produced by:**` lines kept and shortened, the status, then a short answer that walks plain-language through what link does now, what was asked, how it was judged and what came back, with the rearing table and one spawning table beside it, and one or two sentences on the principle behind each score (held-out deviance on groups the fit never saw; spawning score as capture minus footprint)
- [x] Fold "The sets", "What is scored" and "What came back" (the control, each set against the tuned rules, the nested selection, `example_psf_fraser` on its own groups, channel width against MAD, where the sets and the tuned rule agree) into the `## The sets`/`## The readings` sections as tables, each with a sentence on what it shows; drop what only restates a table
- [x] Fold "What came back for spawning" and its caveats into `## Spawning`: the frozen readings and rule stay as they are; results as the scores table, the ladder table and a few sentences
- [x] Merge the rearing and spawning caveats into one `## Caveats`, and cut `## Specification` to the scripts, what each writes and what each refuses
- [x] Build the new file on the outline above, splicing the three blocks from git; each is followed by exactly a `##` or `###` heading, and no other heading starts with `### The verdict rule` or equals the two spawning headings
- [x] Budget (the review's, about 1,230 of 1,272): header 110, short answer 250, the sets 70, what is scored 80, rearing results 150, spawning preface 80, spawning results 250, caveats 150, specification 90; heading lines count
- [x] Keep the rows and wording `research/habitat_literature.md` (lines 122 to 129) quotes: 0.935, 0.184, 0.752, the ladder rows 0.761 (`mad>=0.46|g<=0.0449`) and 0.775 (`mad>=0.46|g<=0.3`), and "the 116 common groups"

## Phase 2: Pointers

- [x] `research/README.md`'s row for `parameter_sets.md` says what the file covers now (rearing and spawning, the sets, the verdict rules, the results), as the other folded files' rows do
- [x] `NEWS.md`: a `# knowledge (development version)` heading with one bullet, as #359's: the file reads as one topic statement under the research-file check's limits (#369); the earlier bullets that name the file (0.10.0, 0.7.0) and `scripts/logs/habitat/` stay as written
- [x] Every other file naming the file or a heading still resolves: `CLAUDE.md:226`, `scripts/README.md:596`, `research/habitat_literature.md:122,125` ("Spawning", the 116 groups), `data-raw/parameter_sets_read.R:23` ("The spawning readings"), `data-raw/parameter_sets_score.R:4` ("The readings", "The verdict rule"), `data-raw/parameter_sets_spawn_score.R:5`; edit one only if its description no longer holds

## Phase 3: Verify

- [x] `research_check.sh research/parameter_sets.md` prints `OK` (at most 3,000 words, no issue-headed section, a date in the last 60 days), and `research_check.sh --added origin/main research/parameter_sets.md` prints nothing, both on the committed file
- [x] Each frozen block is byte-identical to its first commit, by the scripts' own functions: take `rule_block()` and `block()` out of the two scripts verbatim (`sed -n` by line range), evaluate them in `Rscript` on `git show <first commit>:<path>` and on the new file, with the oldest-commit search (`git log --follow -S` for the rearing rule, `-S` for the spawning pair), the `[1]` hit for `### The verdict rule` and the exactly-once test for the two spawning headings; and show that one flipped byte in each block makes it fail (the scripts themselves need the evidence or the database host)
- [x] Every number the kept prose and tables state is read again from its table: `data/tune/parameter_sets/` (`ch_rear_{scores,by_group,agree,cw_mad,run}`, `ch_sets`, `ch_set_methods`, `ch_spawn_{scores,by_group,known,nested,presence,run}`) and the published `data/tune/CH_rear_{summary,tune,honest}.csv` (6,149 rules, 1222.2, 1322.677, the 102-rule region, 0.095 of 200)
- [x] A numeric-token diff of the old and new file: each number in the new prose and tables is in the old file or recomputed on purpose, so a figure copied into the wrong row shows
- [x] Every quantifier ("every", "each", "none", "all") and every causal clause ("because", "so", "known spawning lies on segments steeper than 4.49 %") the new text keeps is listed in `findings.md` with the table that holds it and a verdict
- [x] What the frozen blocks promise ("every reading is reported", each set's score, the region on each seed, per-fold sums, the cross-tabs) still points at a table in the file or at a CSV that exists
- [x] `grep` each cited heading and the file's path in the files above
- [x] `/code-check branch` (six rounds, ended by enumeration), then `/planning-archive` and `/gh-pr-push` (`Bump: patch`)

## Validation

- [x] Tests pass (no test covers the file; the three measurements of Phase 3 stand in)
- [x] `/code-check` clean (once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

The change is prose and a README row: no test covers it, so the proof is Phase 3's three measurements (the word count, the blocks' identity, the numbers against the tables).
