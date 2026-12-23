# Code check, round 3: enumeration (#463 branch)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 headings under Mechanisms (table rows skipped), "Documentation Staleness", "An
  ordered dispatch makes severity ordering load-bearing, and nothing enforces it", "A link to a repo-hosted artifact
  must be *tracked*, not merely present", "An assertion that matches an interpolated value cannot see the claim around
  it"; 21 headings not read.
- code-check-shell.md: "`gh` CLI", "On a fork, `main` may track upstream by design — comparing it answers nothing",
  "A list read page by page repeats an item when the list grows between pages", "`gh api` prints an HTTP error's body
  on stdout and exits 1, ignoring `--jq`"; 73 not read.
- code-check-r.md: 0 read, 136 not read (no R in the diff; its index was skimmed in part).
- code-check-spatial.md: 0 read, 101 not read.

index, diff and changed files read from file

## Findings

Neither finding touches the script, the README or the CLAUDE.md sentences: all their statements about behaviour
held when measured.

- **[severity: fragile]** planning/active/findings.md:35-36 lists #215 among the items where reading every match shows
  more than the sweep's one line, with task_plan.md Phase 2 giving the lines. Measured on the saved original body, its
  edit history, and its live comments, review comments and reviews: #215 has one match outside the exempt tracking
  form, the one the mode printed, and Phase 2 gives one line for it. The other nine items in that sentence do hold
  more than one. Drop #215 from the list.
  - **Rule:** none
- **[severity: fragile]** planning/active/review-plan.md:24-25 (item 10). This is round 1's second finding, applied in
  part: the findings.md sentence was cut, but item 10 still says a kind of detail is not in the plan, while
  task_plan.md Phase 2 (lines 63-70) and progress.md:99-100 carry locators into public items. Cut the first clause of
  item 10's "Folded" sentence and keep the second, which holds (no list of URLs and revision times is committed). This
  rests on reading "that detail" as round 1 did; the earlier draft it refers to is not in the branch history.
  - **Rule:** none

## Enumeration

### Mechanism

A sentence (or a guard token) is written from the case or the state in view when writing (one item, one prefix, one
draft), and is given a wider extent than was re-derived from its source: the code over all its inputs, the saved
artifact over all its members, or the committed tree as it ends up after later fixes and answers. So the set is every
sentence or token the branch wrote or changed that speaks for more than one case, each checked against its source.

### How measured

- H: the scratch harness on the committed script, 10/10; on origin/main's script, 2/10.
- M: mutation runner, 8 planted defects (the seven of Phase 1 and the dropped lookbehind), each turns a named case red.
- P: prefix enumeration, 9121 prefixes; of the 3169 that leave the branch stem its own word, 0 differ from the
  sentence.
- T: `tree` and `commits` run now, both no hits.
- I: the 12 original and new bodies compared by line, and compared with the live bodies, titles and states.
- S: the saved `github` and `history` outputs, parsed.
- L: live read-only API reads (issue 4's timeline, issue 463's body, #215).
- G: git log and diffs, `git grep` over tracked files.

### Script, README, CLAUDE.md

| member | statement or token | measured | verdict |
|---|---|---|---|
| public_sweep.py:8-9 | tree: one line per pattern per file line | code | holds |
| public_sweep.py:9-10 | other modes: one per distinct matched text in an item (history: a revision) | H: a text in both title and body gives two lines, labelled; two patterns would too | holds read as per pattern and per title or body, as round 2 read it |
| public_sweep.py:10 | every one shows at once; then a count per pattern; exit 1 | H, M (first match), code | holds for non-overlapping matches |
| public_sweep.py:32-34 (changed twice before) | stem and year pass except just after a lower-case letter and a hyphen | P | holds |
| public_sweep.py:35, lookbehind (changed before) | hides only the branch stem and year | P, H, M | holds |
| public_sweep.py:146-147 | each distinct matched text, in first-appearance order | code | holds |
| public_sweep.py:151-160, `exempt` per match | two exceptions, tried on each match | H, M; as before, a longer repository name that starts with the tracking form and a hyphen is exempt in PR text too | holds; owner-accepted form, unchanged from main |
| public_sweep.py:161-162 | issue 4's earlier title trips; keyed on event and text | L: one rename event, that id, the match is in the old title only | holds |
| public_sweep.py:163, `ALLOW_RENAME` | event id and matched text | H, M: another event, another match and the body all still report | holds; covers either title of that one recorded event |
| public_sweep.py:181,191 | `rename_id` only on rename entries | code, H | holds |
| public_sweep.py:209, commits `ALLOW` per match | sha and matched text | H | holds |
| public_sweep.py:254, history | per distinct match per revision | H, M (no dedupe) | holds |
| README.md:28-29 (changed twice before) | `github` accepts one retitle entry, keyed on event and text | H, L | holds |
| README.md:29-30 (changed before) | branch name passes, with the one exception, in every mode | P, H, code (all modes read `RX`) | holds |
| CLAUDE.md:324-326 (changed before) | one retitle entry accepted; pattern passes over the branch name in every mode | H, P, L | holds |

### planning/active

| member | statement | measured | verdict |
|---|---|---|---|
| task_plan.md problem paragraph | real hits on 12 items | L (463), count | holds |
| task_plan.md "Decided at the gate" | lookahead; a slug beside the branch name still matches | H | holds |
| same | per-match reporting; "Today" one per pattern | dated 2026-12-21 record of the old script | holds as dated |
| same | every non-branch hit is reworded | decision 2 below it accepts one | holds as dated, superseded in the same section |
| task_plan.md answers | 1 (a), 2 (a), from the issue body | L: author OWNER, both lines present | holds |
| task_plan.md Phase 1 boxes | pattern, per-match, allowance, harness cases, both instruction sentences | H, M, G, harness read case by case | hold; "exemptions applied before de-duplicating" is after it in code, same result on every input |
| task_plan.md Phase 2 boxes | listed lines on 12 items | I: all as listed, plus those progress.md records | holds |
| task_plan.md Phase 3 boxes | three clean runs, one history run | S, T | holds (`github` output is from before the lookbehind; round 2 re-read live text) |
| findings.md issue context | quoted from the issue | L | holds |
| findings.md:30-33 | 30 lines: 2, 8, 19, 1; 17 branch lines; 13 on 12 items | arithmetic against the issue's lists | consistent; the run is not saved |
| findings.md:34 | mode prints one match per pattern per item | dated heading | holds as dated |
| findings.md:35-36 | more matches on 10 named items | I, L | **fails for #215** (finding 1); nine hold |
| findings.md:36-37 | branch-only items hold no other match | current `github` output clean | consistent |
| findings.md:38 | no pattern matches three lines | I | holds |
| findings.md:39-42 (changed before) | 149 lines, 44 items, 28, 26, about 33, a floor | arithmetic; S gives 33 after the edits | consistent; the planning run is not saved |
| findings.md:43-44 and errors table | LF-only; hundreds of REST calls; rate limit | I (no CR); calls follow from the code | holds |
| progress.md session 1 | parked 2026-12-21; block says 2026-12-22; branched at 87d7d53 | G: commit is 12-21 local, 12-22 UTC; merge base matches | holds |
| progress.md resume block | the instruction as given | G: home paths gone | record, not a claim of this branch's behaviour |
| progress.md session 2 | plan stands; main moved `CLAUDE.md` and backlog elsewhere | G: hunks miss the sweep paragraph and the move's row and section | holds |
| progress.md Phase 1 | 10 cases, 8 failed before, 10 pass, seven defects each red | H, M | holds |
| progress.md Phase 2 | 12 edited, titles and states unchanged, two more lines on #108, two cross-references on #4 | I, live read | holds |
| progress.md Phase 3 | three modes clean; 33 items, 29 before 2026-11-01 | T, S | holds; the run's 8 minutes not checked |
| review-plan.md counts and items 1, 3-8, 11, 12 | blockers 2, forks 1, each folding | G: task_plan.md at 567feec3 and now; backlog move 83 | holds |
| review-plan.md items 2, 9 | folded into the open decision and a conditional box | G: both present at 567feec3, removed on the answer | holds as a record of the park |
| review-plan.md:24-25 | item 10 | task_plan.md, progress.md | **finding 2** |
| review-plan.md last line and file list | lookahead hides only the branch form; files named | P; the file list matches the park plan | holds |
| review-round1.md, review-round2.md | verified results (tree, commits, harness, mutants, history counts, rename event, 12 bodies) | T, H, M, S, L, I | hold; their findings describe the state reviewed |

### Commit messages and copies elsewhere

| member | measured | verdict |
|---|---|---|
| the two baseline commits, the merge, the two round-fix commits | subjects only | holds |
| the Phase 1 commit body (pattern, per match, one retitle entry, resume note tightened) | H, G | holds |
| other tracked text on the sweep, outside planning/archive/, scripts/logs/ and the generated conventions | G: no other sentence says one match per pattern or names an allowance | nothing stale |
| planning/backlog.md move 83 and its section | dated at filing, open until the move is ticked | holds |

Private text: the planning files were searched for private repository references in the sweep's forms, client or
project slugs and home paths; none matched.
