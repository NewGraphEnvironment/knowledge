# Plan review for #537, 2026-12-27

Blockers raised: 0
Owner forks: 0

One `Plan` agent, reading the plan against the issue, its comments and the code. It found the mechanism sound: with the
planned entry the `tree` mode exits 0, and no case it planted with a secret reference passed under the allowance.

## Findings and verdicts

1. **Acceptance: "reports and exits 1" would pass with no allowance at all**, since the three existing lines already
   exit 1, and so would cases piled into one file. Folded: the scratch clone must first exit 0, each case starts from
   the untouched `.gitleaks.toml`, and passes only when the one hit is the planted line.
2. **Ordering: three checks could run with nothing to read.** A clone carries committed state only; `commits` reads
   past `origin/main`, and nothing was there yet; `tree` reads tracked files, and `planning/active/` was not yet
   tracked. Folded into the phase's order.
3. **Gap: the template check named no source, and asked for identical bytes where the issue asks for the same run.**
   Probed: of the repositories of ours flagged as templates, two hold a `.gitleaks.toml`; each holds the run on three
   lines and is byte-identical to this copy. Folded: the phase reads them from GitHub and checks the run. Their names
   stay out of this repository. Whether either one generates this file was not established.
4. **Gap: no listed mode reads the pull request's title or body before it exists.** Folded: the script's patterns are
   run over the drafted text before the pull request is opened.

The allowance itself, no test file, no README or `CLAUDE.md` change and `Bump: none` were judged to hold.

## Files the plan names

```
data-raw/public_sweep.py
.gitleaks.toml
```
