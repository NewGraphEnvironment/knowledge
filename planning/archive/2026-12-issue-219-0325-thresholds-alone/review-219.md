# Plan review for #219 (Plan agent, 2026-12-02, run in the background beside Phases 1-3)

Findings, each with what was done:

- **Ordering (high): run chinook before method.** Already so: the m4 script ran `vignette_chinook.R` then
  `vignette_method.R`, and the plan's order was corrected before Phase 3 ran (`bulk_segments.rds`, which method pins,
  comes back with content identical and the old bytes were kept).
- **Blocker unless clarified: never symlink `data/` whole.** Not done: only ignored files were linked
  (`data/fdis`, and each ignored file at the top of `data/tune` and `data/compare`, chosen by `git check-ignore`).
- **Gap: method needs the database and `../link`, `../wet`.** `PGSERVICE` was exported for the whole script; the
  worktree sits beside `link` and `wet`, so the defaults resolved; method ran and passed its own checks.
- **Chinook takes SCHEMA unchecked.** The old bundle's `meta$schema` is `fresh_default_minimal`, the value passed.
- **Acceptance: "only meta and thresholds differ" is unsound.** Right: `method.rds` has no thresholds slot, and its
  `settings` row 12 note differs (settings.csv changed after its last build). The comparison was run with
  `waldo::compare(ignore_attr = "spec")` slot by slot, and `bulk_*.rds` were compared by content. It also caught a
  difference the review did not predict: on m4's main-checkout evidence `fdis_sites.csv` is the archived
  `2de46c60`, while #231's bundle pinned `081ef5be` (with the site span), so the first rebuild dropped two columns
  from the examples. Rebuilt on #231's evidence copy (every other evidence md5 equal); final diff is meta and the
  settings note only.
- **Assumption: full 0325 needs the live load unchanged.** It was: full mode passed on m4 against the live load.
- **Gap: hold the records to the evidence ledger (flow load, tokens).** Done in both modes, with mutation checks.
- **Gap: thresholds.yaml's comment still says "the table comment".** Reworded.
- **Assumption: the walk md5 check refuses ONLY=thresholds after any walk edit.** Kept deliberately: the evidence's
  walks were made by that walk, so a tree whose walk differs no longer reproduces what the thresholds were scored on.
- **Gap (accepted): records are not tied to a real table under ONLY=thresholds.** Accepted: promotion holds every
  record to its table (`knw_tune_promote()`), and the full mode still checks it.
- **Ordering: `knowledge/fdis/v3` must be up before the thresholds upload.** The owed list already orders `0299`
  before `0325`; no guard added (out of scope).
- **Gap: no automated test of the ONLY=thresholds path.** Not added: the predicates are inline script code; the
  mutation checks in progress.md stand in. Named in the PR.
- **Ordering: `test-vignette-data.R` is red from fca3e3e5 until the bundles land.** True for two commits; the branch
  tip is green (2691 pass).
