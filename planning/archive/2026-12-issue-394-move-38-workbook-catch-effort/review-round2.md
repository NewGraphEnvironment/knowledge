# Code check, round 2 (branch 394-backlog-move-38-workbook-catch-and-effor against d18f13c3)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check.md: every H3 under `## Mechanisms` read in prose (14), table rows skipped. Rules that stand alone, Security
  and Spreadsheets: none read in full (no heading names a tool or shape this diff uses beyond the mechanisms).
- code-check-r.md, read by heading (8): "Cross-function consistency for label/string normalization"; "`match()` treats NA
  as a matchable VALUE, so two unknowns join to each other"; "`summarise()` and `mutate()` evaluate in order, so a later
  argument sees the summarised column"; "Inside a dplyr verb, a column named like a local variable wins";
  "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never
  fires"; "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are"; "`tolerance` in
  testthat is RELATIVE, so it pins a published figure far more loosely than it looks"; "CSV whitespace: `trim_ws` and
  `strip.white` do not do what the name suggests". The rest (about 120 headings) not read.
- code-check-shell.md: no heading read (no shell in the diff).
- code-check-spatial.md: no heading read (the only spatial code is the check script's `st_read`/`st_as_binary`
  comparison, which no index heading's trap matches).

Probes (all outside the repository's files, the last in a detached worktree since removed):
- every electrofishing and boat-electrofishing pass in the five groups' Step 2 forms: of the 203 + 1 sites an ambiguous
  pass leaves without effort, none is ambiguous only because one row of a pass falls back from `ef_length_m` to
  `length_m` while another does not (the per-row pick in `.knw_fiss_pass_effort()`);
- no `haul_pass` in the forms is non-numeric or fractional, so `num(haul_pass)` merges no two passes;
- `data/fiss_site_species.csv` read with the class script's `col_types`: `n_estimated` guesses numeric (its rows sit at
  306 to 651, inside readr's guess), sum 24,109.42, no parse problems;
- the two class logs and the effort log stamp e04555bd, which holds the code that wrote them;
- an untracked `R/zz_probe.R` in a detached worktree: `git status --porcelain --untracked-files=no -- R data-raw` prints
  nothing, and `pkgload::load_all()` defines its function.

## Findings

- **[severity: fragile]** data-raw/workbook_bcfishobs_class.R:95-96 and data-raw/fiss_effort_area_check.R:104 — round
  1's dirty-tree stamp passes `--untracked-files=no`, so a new, untracked file under `R/` reads as clean while
  `pkgload::load_all()` (no `Collate` field in DESCRIPTION) sources it with the rest. Measured in a detached worktree:
  an untracked `R/zz_probe.R` leaves the status empty and its function is defined after `load_all()`. A log then
  stamps a commit that does not hold all the code that ran, the defect round 1's second finding was about, through the
  fix's own escape hatch. The path list already scopes the status to code, so the untracked exclusion buys nothing
  there: drop `--untracked-files=no` (or pass `--untracked-files=all`) for `R` and the script itself, and in the check
  script name `data-raw/fiss_effort_area_check.R` rather than the whole `data-raw` directory, so a scratch file beside
  it is not read as a change to the code it runs. No tracked log is wrong today: the worktree has no untracked file
  under `R/` and the three logs stamp e04555bd, which holds their code.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Nothing else found. In particular:
- `.knw_fiss_pass_effort()`'s per-pass ambiguity and sums agree with the check script's forms reading, and the
  per-row `ef_length_m` → `length_m` pick makes no pass ambiguous in today's forms (probe above).
- `knw_fiss_nfc()` reads `nfc` from `total_counted`, which keeps every count, so withholding estimates from
  `total_fish` cannot flip a no-fish flag; `.knw_fiss_estimated()` and the `total_fish` branches agree.
- `to_code()`'s `labels_fold_unread` row is a real regression guard: it compares `to_code()` with a fold written out on
  its own path, and would fire if `to_code()` lost the fold.
- The class script's `fd_un` join reads one UTM per site (0250 takes UTM from the site), and its Date comparison is
  Date to Date.
- The class script's `n_estimated` join is held by its sum guard, and the check script holds the written table to the
  forms' 24,109.42 independently.
- The blank-method decision is now stated in `knw_fiss_nfc()`'s roxygen, the check script and research/fdis_export.md,
  and the check script lists the four sites it empties.

index, diff and changed files read from file
