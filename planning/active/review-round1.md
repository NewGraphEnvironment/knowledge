# Code check round 1: #507, the branch

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under Mechanisms, plus "Documentation Staleness" and "An assertion that
  matches an interpolated value cannot see the claim around it"; its other headings not read.
- `code-check-r.md`: "A `data-raw/` script must load the source tree, not the installed package"; its other headings not
  read.
- `code-check-shell.md` and `code-check-spatial.md`: no heading read; the diff holds no shell script and no spatial code.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** planning/backlog.md:1999 (same text in planning/active/backlog_pass.py, batch 87) — The batch
  lists the other clusters move 68 must read as "(the comparison's and the gradient-ladder run's)", and that list is
  short by one. #496's body also names `data-raw/grayling_use.R` line 173 ("so it belongs in the list of clusters to
  read"), added 2026-12-22 20:02 UTC, after the plan's baseline commit (20:00 UTC). The cluster is there on this branch:
  `grep -n makeCluster data-raw/grayling_use.R` gives line 173, with a `clusterExport()` by name on line 174. The sentence
  before it does say "the other clusters the issue names", so a session that opens #496 finds it; one that works from
  the batch takes the bracket as the whole set and leaves the grayling bootstrap unread. Adding the grayling bootstrap to
  the bracket, or dropping the bracket, settles it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** planning/backlog.md:2059-2060 (same text in planning/active/backlog_pass.py, batch 90) — "The
  2026 eDNA samples (#505) lie in none of the Bowron, Nazko, Francois Lake or Stuart groups; nothing says so of the
  Willow" says more than its source. #505, #506 and `research/coho_upper_fraser.md` (line 173, and the 2026 bullet after
  it) exclude BOWR, NAZR, FRAN, STUL, LTRE and MIDR. STUR, the Stuart River group, is not among them, nor is CHES, and
  both are rows of the table #506 decides on. So "Stuart groups" covers one group nothing was recorded for, and the
  Willow is not the only open one. A session on move 71 would tell the owner that no 2026 result can bear on STUR. Naming
  STUL alone, and saying nothing is recorded for the Willow, STUR or CHES, matches the source. planning/active/findings.md
  ("At the go") has "Stuart" beside LTRE and MIDR, where STUL is meant.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and holding

- The pass script, run on `origin/main`'s backlog file with the three stand-ins replaced, gives the committed file byte
  for byte. A second run on its own output refuses.
- Members, counts, gates, waits and Touches of batches 84 to 90 agree across the Moves table, the Order table, the batch
  sections, #510, #511, #512 and the plan. Every path in the new Touches lines exists.
- 83 frozen issues, each placed: 13 singles, 27 on tracks, 40 in moves, #64 and #90, and #507. 81 are open now, which is
  the 78 of the re-list and the three umbrellas. The six closures and their pull requests are as written.
- #499's counts, rerun on the raw export: 67 visits, 188 rows, 65,890 s of 33,044,725 s; area repeats in 59 of the 67,
  0.099 % of all area. No check compares a restored site table's effort with rebuilt passes: `0230` compares the passes
  with its own fresh roll-up, and `0240` compares only the set of visits.
- The 13 "zero" rows hold no 0 value; the eleven relayed temperature rows and the seven run-together quotes are as listed.
- 2,580 titled central records, with 22 DOIs on more than one (47 records). My own title-and-year normalisation gives 86
  pairs against the file's 82, a difference of method.
- The published run was scored on 14 workers. Each open pull request edits the files the unordered clashes name.
- The three searches of other repositories repeat as written.
- Private text in the added lines and the nine issue bodies: searched for home paths, host names and private-repository
  links or issue references; no home path, host name or private link found.
  planning/active/progress.md:32 holds one bare repository name, a kind already in tracked files on `origin/main`; not
  raised as a finding.
