# Code-check round 5 (#177, move 8): terminal check at da406c74

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (evidence blocks and table rows skipped). Not read: the
  14 headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" (no shape in round 4's fixes).
- `code-check-r.md`: "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`", "`ifelse()` with an
  all-NA test returns a logical vector, whatever `yes` and `no` are", "`nzchar(NA)` is TRUE — non-empty checks
  silently pass NA" (its closing paragraph on comparisons with `NA`), "`paste()` with a zero-length argument returns
  length ONE, not zero" (4 read; the rest not, no shape in round 4's fixes, which add a named-vector subset, an
  `all()` over a comparison and an `if` inside `stop()`).
- `code-check-shell.md`: none read (round 4's fixes contain no shell).
- `code-check-spatial.md`: none read (no spatial code in round 4's fixes).

Index, diff and changed files read from file.

## Clean

No issues found.

Round 4's fixes, checked against the code they describe:

- `data-raw/parameter_sets_score.R:269-276`: `only_nested` is TRUE exactly when `summary` is the one failing guard and
  the control's `seeds` and `boot` agree with the published summary to 1e-3, so the failing part is `honest`, the one
  quantity #203 changes (the other ten guards and the seed and bootstrap reads come from the population, fold map and
  main scoring, which #203 leaves alone; a dense fallback under the prior now stops inside the scorer rather than
  moving a number). The note is withheld in every other case.
- `data-raw/chinook_window_tune.R:215-221`: the branch is entered when any of `honest`, `seeds`, `boot` differs; the
  note prints only when `seeds` and `boot` agree, so only when `honest` alone differs. Exact. The preceding stop
  already holds the main table, pick, recommended rule and region to the published run.
- `R/tune_run.R:57-61` and `man/knw_tune_run.Rd`: the field list now matches `spec` at `R/tune_run.R:237-239`
  (`fit`, `prior_sd`, `seed`, `folds`, `d_floor`, `extra`, `evidence`, `grad`, `cols`, `src`, `nested`); the Rd
  matches the roxygen.
- `scripts/README.md:657-661`: matches `data-raw/exception_evidence_check.R:93` (held where
  `unseen_level_visits == 0`, otherwise the `say()` line at `:88-92` reports the relative difference beside the count)
  and `data/tune/exception/exception_evidence.csv` (WCT the one key with a visit, 1).
- `research/bayesian_alignment.md:295,296,312`: `R/tune_run.R:323` is `d$U <- as.integer(d$present)`, `:320` the
  range and blocked filter (with the `barrier_dnstr_` filter on `:321`), `:294` the grade gate.

Considered and not a finding: in both scripts the new condition reads `NA` (and the `if` errors with "missing value
where TRUE/FALSE needed" in place of the refusal) if the control's `seeds` count is `NA`. That needs a seed with no
recommended rule while the main scoring reproduces the published run, whose `seeds_same_rec` is 4 (no `NA`) and whose
seeds the control reruns on the same constants; in `parameter_sets_score.R` any other failing guard short-circuits the
`&&` first. Not reachable on the published run, and the script stops either way.

## Enumeration

46 items (round 4's set, `planning/active/review-round4.md`), plus 6 new members created by da406c74: 52.

Re-verified because a round-4 fix touched their source:

| # | item | verdict |
|---|---|---|
| 1 | `R/tune_run.R:57-61` cache roxygen field list | holds (evidence now named; matches `spec`) |
| 2 | `R/tune_run.R:61-62` "a cache whose record lacks grad, cols, src or nested is rescored" (moved one line) | holds |
| 7 | three `R/tune_run.R` citations in `research/bayesian_alignment.md` (now 323, 320, 294) | holds (lines read) |
| 8 | `data-raw/parameter_sets_score.R` refusal message | holds (note only when `honest` alone differs) |
| 9 | `data-raw/parameter_sets_score.R:352` "the nested selection moved" (was :348) | holds (reached only when every guard passed; with the main scoring reproduced, a per-fold `honest` difference is #203's) |
| 10 | `data-raw/chinook_window_tune.R` refusal message | holds |
| 11 | NEWS.md:4 "refuse and say why" | holds (they say why in the case #203 causes) |
| 45 | `scripts/README.md:657-661` exception check line | holds |

New members from da406c74:

| # | item | verdict |
|---|---|---|
| 47 | `parameter_sets_score.R:270-271` comment (only the nested sum can differ because of #203; the other checks and seeds/boot read the main scoring) | holds (`folds` and `population` read the fold map and population rather than the scoring, which #203 also leaves alone) |
| 48 | `chinook_window_tune.R:218` comment | holds |
| 49 | `scripts/README.md` "(the others are reported beside their count)" | holds (`exception_evidence_check.R:88-92`) |
| 50 | `planning/active/findings.md:244-247` round-4 entry | holds against the commit |
| 51 | the commit message's four claims | hold |
| 52 | the other copies of "held to `dev_curve` where no unseen-level visit": the script header `:11-14` and `research/exception_evidence.md:42` | hold (round 4's 34 and the header read again) |

`R/tune_run.R` line citations elsewhere: only `planning/active/findings.md:132` and `task_plan.md:199,260`, records of
the plan at the commit they were written; not reader-facing.

The remaining 38 items stand as round 4 verified them: round 4 read them at b37acb4e, and the only later change,
da406c74, touches none of their sources.
