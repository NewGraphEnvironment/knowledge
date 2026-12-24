# Review round 1 (#510)

## Checklist read
- code-check-python.md: in full.
- code-check.md: read by heading, tables skipped and the longest sections read in part (roughly their first 3,000 to
  5,000 characters): all 14 under "Mechanisms", plus "Documentation Staleness", "An ordered dispatch makes severity
  ordering load-bearing, and nothing enforces it", "An assertion that matches an interpolated value cannot see the
  claim around it" and "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong
  numbers"; the other headings by index line only.
- code-check-r.md: 11 headings read: "Tests that silently do not run", "testthat counts an uncaught error under
  `error`, not `failed`", "A `skip_if_not()` skips only its own `test_that()` block", "`nzchar(NA)` is TRUE",
  "`paste()` with a zero-length argument returns length ONE, not zero", "`match()` treats NA as a matchable VALUE",
  "`sort()` and `order()` collate by `LC_COLLATE`", "`expect_gt()` and friends take no `info` argument", "Copy a live
  SQLite database with its `-wal`", "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`",
  "`ifelse()` with an all-NA test returns a logical vector"; the others by index line only.
- code-check-shell.md: 1 heading read, "An Actions `run:` step with no `shell:` has no `pipefail`"; the others by index
  line only.
- code-check-spatial.md: none read; the diff uses no spatial tool.
- index, diff and changed files read from file

## Findings
- **[severity: fragile]** R/literature_verify.R:104-119 (`.knw_zot_pdf_state()`): a file in conflict reads as `current`,
  so a quote still passes against a copy the server has replaced, which is the case #498 closes. The states come from
  three inputs (`storageHash`, `syncState`, file on disk). `owed` covers `syncState` 1 and 4 only. Zotero's installed
  source defines a sixth state, 5 (`SYNC_STATE_IN_CONFLICT`, `storageLocal.js` line 10), and sets it (`zfs.js` line 574,
  and `webdav.js` line 788) when the local file and the server's both changed and their md5s differ. Run over every
  combination of hash (set, NA), `syncState` (0 to 5, NA) and on disk (yes, no), the helper returns `current` for 5 with
  the file on disk, `gone` for 5 with a hash and no file, and `to_download` for 5 with neither. So `0280` would print
  `verified_text` for a quote the server's file may not hold, while the script's header says a row passes only on "a PDF on
  disk that is Zotero's current one". Neither the tests nor the comment names 5 (nor 3, force upload, where `current` is
  right). No PDF of the group library is at 5 on this machine today, so nothing committed is wrong. The scope comes
  from `R/zot_check_files.R`, which reads 1 and 4 alone too.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** NEWS.md:3: "three relayed limits are not in Brett at all" undercounts. The branch's own notes
  say it of four rows citing Brett 1952: 595 (egg mortality at 14 °C, "does not report it"), 599 (growth ceasing above
  20.3 °C, "does not report it"), 610 (spawning at 4.4 to 9.4 °C, "does not report it") and 646 (thermal stress from
  16 °C, "Brett 1952 does not say it"). Those are all of the rows with such a note among the seven that cite Brett (595,
  599, 603, 610, 630, 634, 646); the other three are in his tables or explained against them. "Three" holds only for the
  Richter & Kolmes rows, which the sentence does not say.
  - **Rule:** code-check.md "One fact derived twice"
- **[severity: fragile]** scripts/README.md:650-652: the new `window_low_flow.R` bullet lists "the window mean, the lowest
  7-day mean and the lowest day of each year, and how far each falls below the gauge's 1981–2010 normal". The lowest day
  has no normal and no ratio. The script's header says the comparison is for "each year's window mean and 7-day minimum",
  and `data/window_low_flow_gauges.csv` holds `normal_mean`, `normal_min7` and ratios of the mean and `min7` only; `q_min`
  appears in the gauge-year table alone. A reader looking for the lowest day against normal will not find it.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** research/flow_requirements.md:7 (not in the diff, made false by it): the header says the evidence
  table was "last changed 2026-12-21: row 937's quote and note" and has 1,304 data rows. This branch changes the notes of
  rows 865 and 866 on 2026-12-23, both `instream_flow` rows the header counts among its 429, and takes the table to 1,310
  rows (it was already 1,307 at the merge-base, so the count was stale before). `planning/active/progress.md`, Phase 4,
  says no other sentence in `research/` rests on the changed rows.
  - **Rule:** code-check.md "Written data outlives the fix"
- **[severity: fragile]** data-raw/public_sweep.py:15: "Before a commit, run tree and commits" cannot cover the commit being
  made. `commits()` reads `git log origin/main..HEAD`, so the new message is not there until after the commit, and
  `tree()` reads `git ls-files`, so a new file not yet added is not read. A reader who follows the line and then pushes
  has never swept the last message, and this repo does not rewrite commit messages. After the commit and before the push
  is when both modes see everything.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and held
- State table, all 28 combinations of hash, `syncState` and on disk: apart from 5, each matches the comment, and every
  state but `stub` agrees with `.knw_zot_pdf_held()`. A hash with the file gone clears on a sync, as `scripts/README.md`
  says: Zotero marks a missing file for download (`storageLocal.js` lines 395-398).
- `test-literature_verify.R` run as the CI job runs it, outside the package: 12 tests, none failed, erred or skipped. The
  `pdf-tests` job passed on the branch's run at 6c055470; the shared check was still running when read.
- `ONLY=research` on `research/coho_spawning.md` (37 quotes) and `research/thermal_requirements.md` (7): all verified.
- Brett 1952, on page images of pp. 272, 304-306, 316 and 322: every figure in the notes of rows 595, 603, 610, 630, 634,
  646 and 1308-1310 matches. Rows 599 and 646, by a search of the text layer and the OCR: no growth-ceasing temperature
  for coho and no stress at 16 °C.
- Konecki et al. 1995's abstract gives 28.21, 29.13 and 29.23 °C. Fraser et al. 1983 pp. 60 and 63 give the three dates and
  the 106 days. Gottesfeld & Rabnett 2007 p. 7 prints "9 out of the 13 years", and `research/segment_low_flow.md` holds the
  8 and the 1.1007.
- The dropped-hyphen sentence in the notes of rows 194, 195, 199, 200 and 1274: read in `pdftotext -bbox-layout`'s lines
  (not on a page image), which keep the hyphen at the line's end.
- 300 of 1,310 rows are thermal; every temperature-limit cell has a value; no row pairs "zero" in its quote with a 0
  value. The committed logs hold no failing status.
- The baselines register cites none of the edited rows.
- Sweep modes: `tree` took 15 s and `commits` 0.2 s here, both with no hits (searched: database settings, key paths,
  password-manager references, hosts, private repositories, project names, internal references, local paths).
  `github` and `history` were not run.
