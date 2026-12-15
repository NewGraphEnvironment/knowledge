# Plan review for #411 (a Plan agent, read against the code on 2026-12-15)

Blockers raised: 1
Owner forks: 0

Each finding was reproduced before it was folded in: the scan, the prefix hiding and the token match were rerun here; the 7-hit
figure for the plan files is the reviewer's measurement in a scratch copy.

- **Blocker, folded:** Phase 3's "exits 0 on the branch" cannot pass while the plan files sit in `planning/active/`, which the sweep still
  holds to the project-repo class, and the plan files spell the allowed slugs. Phase 3 now runs the scan before archiving and expects exactly
  those lines, then again after `/planning-archive` and requires exit 0.
- **Gap, folded (reproduced):** an allowance keyed on the matched text lets a prefixed slug through, since the project-repo pattern matches only
  the last two words and the year (`<client>-` plus the sturgeon slug still matched the allowed text). The allowance is now (file, whole
  delimited token); the mutation table gains a prefixed slug and a changed-year case.
- **Gap, folded:** the script reports 17 lines against itself at `data-raw/`, so its self-exemption is whole-file. The plan now says so,
  accepts it, and the table states it as accepted rather than as a pass.
- **Ordering / Scope, folded:** the #56 archive's README says "`public_sweep.py` here" and about 40 archived files cite the old path: left as
  they were. The plan's "archive README" meant this issue's own; it now says so. Boxes added for `planning/backlog.md`'s `**Touches:**` line
  and a `data-raw/README.md` entry.
- **Assumption, folded:** dropping `crate` also reaches the `github`, `commits` and `history` modes, which share the pattern list; it is public,
  so harmless, and now said. The host hits are not in the additions tables (the class is exempt for `.csv`); now said in `findings.md`.
- **Acceptance, folded:** the `m1`-in-an-unlisted-file mutation uses a non-`.csv` path.
- **Confirmed, no finding:** the 51 hits and their per-file counts; every verdict (`m1` identifiers, public third-party report names and
  canada.ca slugs, a data value for `63333`); `crate` public and the ten kept names private; the generated-conventions count of nine, reported not
  failed; the plan's script change exits 0 in a scratch copy; an `m4` added to an allowed `m1` file reports; `data-raw/` already holds Python
  tools and is in `.Rbuildignore`; no test or workflow refers to the script.

## Files the plan names

planning/archive/2026-10-issue-56-public-flip/public_sweep.py
CLAUDE.md
planning/backlog.md
data-raw/README.md
data-raw/public_sweep.py
data-raw/segment_flow_resolution_check.R
tests/testthat/test-tune_score.R
tests/testthat/test-parent_read.R
data/bull_trout_additions.csv
data/coho_additions.csv
data/sturgeon_additions.csv
data/fiss_bcfishobs_class.csv
DESCRIPTION
.Rbuildignore
