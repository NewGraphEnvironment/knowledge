# Code-check round 7 (#462, resolution of the merge of main, 4c)

**Range:** 57bf69a4..1ed82bb7 (merge 1ed82bb7, second parent origin/main 667ed900)

## Checklist read

- code-check-python.md: in full (the diff holds no Python; nothing applies).
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings; `|` table rows and evidence blocks
  skipped); no heading under "Rules that stand alone", "Security" or "Spreadsheets and PDFs" read (25 not read: the
  diff is a hand resolution of one NEWS.md conflict and touches nothing they cover). Two applied here: "A fix lands
  in one of two callers that share a harness" (grep main's added lines for the invariant's old form; check 6) and
  "The probe is broken before the world is" / "A guard that fails toward pass" (a positive control for a search
  whose expected answer is zero; check 3).
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "git pathspec
  excludes: use the long form", "A failed `git fetch` leaves the comparison you make next reading stale refs", "A
  verification command can be shadowed by a shell function or alias", "`grep -c` prints the count AND exits 1 when it
  is zero" (5 read, each one my own commands relied on; about 106 not read: the diff holds no shell).
- code-check-r.md, code-check-spatial.md: no heading read (the diff holds no R or spatial code; the one R call below
  only parses NEWS.md).
- index, diff and changed files read from file.

`git fetch -q origin` first, then the remote asked directly: `git ls-remote origin refs/heads/main` reads
`667ed900a0e5a8a93d0c0964227d6d87d39b2ca1`, which is HEAD's second parent; HEAD's first parent is
`57bf69a4bfa0c7a8a5282eaa20360dfc4f48a044`. `git merge-base 57bf69a4 origin/main` is `7f3f1c80`. The remerge diff
shows a hand resolution in `NEWS.md` only: the markers dropped, the `=======` line replaced by a blank line, both
sides kept, the branch's development section first. No other path carries a remerge diff.

## Checks

1. **Main's NEWS.md survives whole, in order.** `git show HEAD:NEWS.md | tail -n +5` against `git show
   origin/main:NEWS.md`, compared with `command cmp`: identical, 609 lines each. So HEAD's file is main's with four
   lines prepended (development heading, blank, the #462 bullet, blank). Verdict: holds.
2. **The #462 bullet is unaltered.** Line 3 at HEAD and at 57bf69a4, each to `md5`: both
   `960c60c4bef952f5b36d3c294b083200`; lines 1-3 both `6827a148b8299b7b179f43fc6af2a615`. Verdict: holds.
3. **One development heading, no markers.** `git grep -n -E '^(<<<<<<<|=======|>>>>>>>)( |$)' HEAD -- .
   ':(exclude)planning/'`: no output, rc 1. Positive control: adding `|^# knowledge 0\.20\.1` to the alternation
   prints `HEAD:NEWS.md:5:# knowledge 0.20.1`, rc 0. `development version` appears once, line 1. Headings run
   development, 0.20.1, 0.20.0, 0.19.0, 0.18.1, 0.18.0, 0.17.1 ...; `tools:::.build_news_db_from_package_NEWS_md()`
   reads 0.20.1 first with no `NA` version; the file ends in one newline; DESCRIPTION reads 0.20.1, as main. Verdict:
   holds.
4. **The rest of main replayed clean.** `git diff --stat origin/main HEAD` and the three-dot form both list 22 files,
   all the branch's own (NEWS.md, `inst/method/baselines.csv`, eight `research/` files and the 12 files of this
   archive). The +/- lines of `git diff 7f3f1c80 57bf69a4 -- inst research NEWS.md planning` and of `git diff
   origin/main HEAD` over the same paths both hash to `ce38f63334d462cfd53113a7b8264f15`, so the merged tree is
   main plus exactly the branch's own patch. `research/README.md` auto-merged: its branch-own lines hash the same on
   both sides (`c7142690...`), and main's new `segment_low_flow.md` row and amended `thermal_requirements.md` row are
   present. Verdict: holds.
5. **Main's added lines against the branch's invariant** (code-check.md, "A fix lands in one of two callers that share
   a harness"). Main changed 39 files outside `planning/` since 7f3f1c80. Its 1,887 added lines outside `planning/` and
   `scripts/logs/`, grepped for `proposed|baseline|0\.107|5\.49|3\.49|0\.0549|0\.0349|0\.28|0\.5 m|MAD|mean annual
   discharge|grayling|chinook rearing|spawn` (case-insensitive), give 21 hits, each read: all are chinook spawning
   flow windows and the September need in `data-raw/segment_low_flow_flag.R`, `research/segment_low_flow.md`,
   `research/window_low_flow.md` and `scripts/README.md`, a `py_require()` note in `research/pdf_reader.md`, the
   percent-of-MAD flow needs, and one "The issue proposed reading a dry year by basin size", which is about #448's
   method. Main's added CLAUDE.md, README.md, NEWS.md and `vignettes/planning-method.Rmd` lines, grepped for link,
   default, threshold, gradient, width and flow claims, say nothing about the three values. No line states one of the
   three as `proposed` or gives an earlier value as `link`'s current one. Main touched neither
   `inst/method/baselines.csv`, `tests/testthat/test-baselines-register.R` nor `research/chinook_stream_size.md` in
   the range. Verdict: main brought in no line the branch's change should have reached.
6. **Private text.** The resolution's lines and the merge commit message, searched for home paths, host names and
   private repository names: none.

Noted, not a finding: PR #461 (the `research/chinook_stream_size.md` re-verification the #462 bullet defers to) merged
on 2026-12-19 and sits inside the old merge base 7f3f1c80, so round 6 already read those lines (they say `link` 0.107.0
took the floor); this resolution does not touch them.

## Findings

None.
