# Code check, round 1 (branch 394-backlog-move-38-workbook-catch-and-effor against d18f13c3)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check.md: every H3 under `## Mechanisms` read in prose (14); under "Rules that stand alone", Security and
  Spreadsheets none read in full (no heading names a tool or shape this diff uses beyond the mechanisms).
- code-check-r.md, read by heading (7): "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and
  `no` are"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "`summarise()` and
  `mutate()` evaluate in order, so a later argument sees the summarised column"; "Inside a dplyr verb, a column named
  like a local variable wins"; "Cross-function consistency for label/string normalization"; "`paste()` with a
  zero-length argument returns length ONE, not zero"; "`$` on a list partial-matches, so a longer sibling key answers
  for a missing one". The rest of its headings (about 120) not read.
- code-check-shell.md: no heading read (the diff has no shell).
- code-check-spatial.md: no heading read (the only spatial code, `gpkg_tab()`'s `st_read`/`st_as_binary` comparison,
  matches no index heading's trap).

Probes run: the two changed test files in a detached worktree of HEAD (38 and 51 passes, no failure or error); the
forms read for where an ambiguous pass comes from (203 electrofishing sites: 200 by seconds, 3 by length or area, none
from the per-row `ef_length_m` → `length_m` fallback); the forms read for seconds on rows with no method; the class
tables' `n_estimated` sums (24,109.42 in both); every branch log's `knowledge <sha>` stamp against the code that wrote
it. Worktree removed afterwards.

## Findings

- **[severity: fragile]** R/fiss_nfc.R:104-110 (with R/fiss_visits.R:66) — Step 2 rows whose `sampling_method` is
  blank are now read as no method's effort, where `knw_fiss_nfc()` used to count their seconds. Four sites record
  seconds only on blank-method rows: 19090:1 (lnth), 19092:2, 19092:3 and 19092:4 (unth). At BASE they read 473, 150,
  360 and 155 s; now `total_ef_secs` and `total_ef_len_m` are blank. Three of the 19092 sites are submitted no-fish
  sites, so `data/nfc.gpkg` loses the effort that the roxygen says rides along "so a reader can weigh a no-fish site".
  The fourth, 19092:1, is the same report's electrofishing site. Decision 2 drops "other methods' seconds"; a blank
  method is not another method, and nothing records a choice for it (findings.md counts the 14 rows, "no method 14",
  but no decision follows). The check script cannot see this: it filters `read_as` the same way (`read_as` NA dropped,
  fiss_effort_area_check.R:210,216), so its "equals the forms' reading" holds by construction. One case I first
  suspected is not affected: site 42639:27's blank-method rows carry `method_number` 2, the minnow trap's, so its new
  50 s is right. Either record blank as dropped (a line in the roxygen and the decision), or read a blank-method row
  whose method number matches no non-electrofishing method as electrofishing.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things" ; code-check.md "Verification
    that reads its own output"

- **[severity: fragile]** scripts/logs/fdis/20261213_workbook_bcfishobs_class.txt:1,
  scripts/logs/fdis/20261213_workbook_bcfishobs_class-bcfishobs_20261208.txt:1 and
  scripts/logs/fdis/20261213_fiss_effort_area.txt:1 — each tracked log names a knowledge commit that does not hold the
  code that wrote it. Both class logs stamp a37b25a2 but print the "Those units by whether the table holds a record..."
  block, which `data-raw/workbook_bcfishobs_class.R` gained only in cbd54992 (`git show a37b25a2:data-raw/workbook_bcfishobs_class.R`
  has no such block). The effort log stamps f9e99948 but prints 6a5c9b13's wording ("gains only its expected
  columns"; f9e99948's script printed the column names). The scripts stamp `git rev-parse HEAD` and do not check for
  uncommitted changes (data-raw/workbook_bcfishobs_class.R:95-96, data-raw/fiss_effort_area_check.R:100-102), so a run
  from a dirty tree gets a commit that looks right. The tables themselves still reproduce: a37b25a2's script already
  had the `n_estimated` join and the `TABLE` naming. The log text does not, and the research file and NEWS cite these
  logs. Either rerun both scripts from the committed HEAD and replace the logs, or make the stamp refuse a dirty tree
  (or append `-dirty`), as `vignette_method.R` and the #323 scripts already do.
  - **Rule:** code-check.md "Written data outlives the fix" ; code-check.md "A guard that fails toward pass"

Nothing else found. In particular:
- `.knw_fiss_pass_effort()` returns typed NA columns on zero rows (the boat columns in test 1).
- The required columns are read with `$` only after `check_names()`, and the optional ones with `[[`.
- `.knw_fiss_estimated()` and the `total_fish` branches agree, because an estimated site has no unestimated total.
- `to_code()` uses `incomparables = NA`.
- The class script's `n_estimated` join is held by its own sum guard.
- The `TABLE` regex refuses any other table.
- BASE 770dfe41 and d18f13c3 do not differ on any file the check reads.

index, diff and changed files read from file
