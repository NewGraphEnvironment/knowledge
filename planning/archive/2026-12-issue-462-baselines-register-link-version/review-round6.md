# Code-check round 6 (#462, resolution of the merges of main, 4c)

**Range:** 10103e82..7d6c8446 (merges b64d0773 and 7d6c8446)

## Checklist read

- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings; `|` table rows and evidence blocks
  skipped); no heading under "Rules that stand alone", "Security" or "Spreadsheets and PDFs" read (25 not read: the
  diff is a hand resolution of two NEWS.md conflicts and touches nothing they cover). Two applied here: "A fix lands
  in one of two callers that share a harness" (after merging main into a branch that changes an invariant, grep main's
  added lines for the invariant's old form; check 6 below) and "The probe is broken before the world is" (a positive
  control for a search whose expected answer is zero; check 3).
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`grep -c` prints
  the count AND exits 1 when it is zero", "A failed `git fetch` leaves the comparison you make next reading stale
  refs", "A verification command can be shadowed by a shell function or alias", "git pathspec excludes: use the long
  form", "`pipefail` fails `cmd | head -N | grep -q` on SIGPIPE" (6 read, each one my own commands relied on; about
  105 not read: the diff holds no shell).
- code-check-r.md, code-check-python.md, code-check-spatial.md: no heading read (the diff holds no R, Python or
  spatial code; the one R call below only reads NEWS.md).
- The global `CLAUDE.md`'s m4 note that the agent shell's `diff` runs through git: every file comparison below is
  `command cmp` or an md5, never `diff`.

`git fetch -q origin` first, then the remote asked directly rather than the tracking ref: `git ls-remote origin
refs/heads/main refs/heads/462-baselines-register-still-reads-proposed` reads `7f3f1c80` and `b64d0773`. So
`origin/main` is current, it is the second parent of 7d6c8446, and HEAD holds main's tip.
`git log -p --first-parent --remerge-diff 10103e82..7d6c8446 -- . ':(exclude)planning/'` shows a hand resolution in
`NEWS.md` only, in each merge, and the same shape both times: the conflict markers dropped, the `=======` line replaced
by a blank line, both sides kept, the branch's development section first. No other path carries a remerge diff.

## Checks

1. **Main's NEWS.md survives whole, in order.** `git show 7d6c8446:NEWS.md | tail -n +5` against
   `git show origin/main:NEWS.md`, compared with `command cmp`: `IDENTICAL`, 593 lines each. So HEAD's file is main's
   with exactly four lines prepended (the development heading, a blank, the #462 bullet, a blank), and every released
   section (`0.18.0`, `0.17.1`, `0.17.0`, `0.16.0`, ...) and bullet is main's byte for byte, under its heading, in
   main's order. Verdict: holds.
2. **The #462 bullet is unaltered.** `sed -n 3p` of `NEWS.md` at 7d6c8446 and at 10103e82, each piped to `md5`: both
   `960c60c4bef952f5b36d3c294b083200`; lines 1-3 together both `6827a148b8299b7b179f43fc6af2a615`. Verdict: holds.
3. **One development heading, no markers.** `git grep -n -E '^(<<<<<<<|=======|>>>>>>>)' 7d6c8446 -- .
   ':(exclude)planning/'`: no output, exit 1 (no hit, so no setext underline to read either). Positive control: the
   same command with `|# knowledge 0\.18\.0` added to the alternation prints `7d6c8446:NEWS.md:5:# knowledge 0.18.0`,
   exit 0, so the search can hit. `grep -c '^# knowledge (development version)$'` on HEAD's file: 1, at line 1; `grep -n 'development version'`: line 1
   only. Verdict: holds.
4. **The rest of main replayed clean.** `git diff 7d6c8446 origin/main --stat` lists 21 files: `NEWS.md`,
   `inst/method/baselines.csv`, `research/README.md`, `research/baseline_anchoring.md`, `research/field_gradient.md`,
   `research/grayling_habitat.md`, `research/grayling_rearing_tuned.md`, `research/habitat_literature.md`,
   `research/tuning/blocks/chinook_rearing.yml`, `research/tuning/chinook_rearing.md`, and the 11 files of
   `planning/archive/2026-12-issue-462-baselines-register-link-version/`; nothing else (DESCRIPTION reads `Version:
   0.18.0`, as main). The three-dot `git diff --stat origin/main...7d6c8446` lists the same 21 files with the same
   counts, mirrored. And the branch's own change to `inst/` and `research/` survived the merges unchanged: the +/- lines
   of `git diff a09e5268 10103e82 -- inst research` (a09e5268 the branch's first merge base) and of
   `git diff origin/main 7d6c8446 -- inst research` both hash to `310d4c0bc7e962f1ec0087745478a915`. Verdict: holds;
   the merges lost nothing of main's and nothing of the branch's.
5. **Structure and parsing.** `cat -A` of lines 1-25: each heading is followed by a blank line, the bullets run with no
   blank between them, and a blank line separates every section; the file ends in one newline. The heading is
   `# knowledge (development version)`, the exact form main's release commit 1a41cdf9 replaced with `# knowledge
   0.18.0`, so `/gh-pr-merge`'s release step will find it. `tools:::.build_news_db_from_package_NEWS_md()` on HEAD's
   file reads versions `0.18.0`, `0.17.1`, `0.17.0`, `0.16.0` in that order with no `NA` version; the development
   section is not read as a version, which is R's documented behaviour for a heading with no version and the same as
   before the merges. Verdict: holds.
6. **Main's added lines against the branch's invariant** (code-check.md, "A fix lands in one of two callers").
   The branch's invariant: the three values (grayling rearing 5.49 %, grayling spawning from 3 m, chinook rearing from
   0.5 m³/s) are `link`'s `default` from 0.107.0, not `proposed`. `git diff a09e5268 origin/main -- '*.md' '*.yml'
   '*.Rmd' 'inst/method/*' ':(exclude)planning/' | command grep '^+' | command grep -v '^+++' | command grep -n -iE
   'proposed|0\.28|3\.49|0\.0349|spawn.*(1\.5|2) m|from 3 m|0\.107|baselines'` (a09e5268 the branch's merge base before
   either merge) gives 9 lines, each read: 179, 185 and 196 are `research/chinook_stream_size.md` (out of the branch's
   scope, as round 5 recorded) and say the floor was taken in `link` 0.107.0 in place of 0.28, or use 0.28 as a class
   break; 302 is a CRCT literature row whose "proposed" is the source's; 492-496 and 732-735 (vignettes) say `link`'s
   `default` holds the three values from 0.107.0. None says a value is proposed or gives an earlier value as `link`'s
   now. Verdict: main brought in no line the branch's change should have reached.

## Findings

None.
