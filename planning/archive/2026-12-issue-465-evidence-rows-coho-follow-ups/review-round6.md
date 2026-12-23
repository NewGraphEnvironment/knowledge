## Checklist read

The merge commit aa21d42c (parents 5c68f530, the reviewed branch head, and 727f7526, origin/main at v0.20.6; merge
base 4354c71d) with its remerge diff, regenerated with
`git log -p --first-parent --remerge-diff 5c68f530..HEAD -- . ':(exclude)scripts/logs'` and byte-identical to the
caller's `remerge465.diff`; the fix commits 49b64f5b (renumber to data row 1307) and 1c8dc0a0 (full `0280` rerun, its
three logs, `thermal_requirements.md`'s header, the archive README's note). origin/main was re-fetched and is still
727f7526. Conventions applied: CLAUDE.md's "Append new rows; never insert" and data row N = file line N + 1;
code-check.md ("One fact derived twice", "Verification that reads its own output"); feature-workflow.md (public-repo
text).

## What was checked

1. **`data/literature_evidence.csv`.** No conflict markers. Against origin/main, HEAD differs at file line 1028 only,
   plus one appended line (file line 1308); line 1028 equals the branch's line byte for byte (main's line 1028 equals
   the merge base's, so only the branch edited it); line 1308 equals the branch's added line (its file line 1306).
   Parsed with Python's `csv`: 1,307 data rows, every row with its 20 fields; data row 1307 is
   CO / incubation / degree_days / `fraser_etal1983BigQualicum`; data rows 1305 and 1306 are main's two Cope 2007
   WCT rows. No CR bytes on either side.
2. **`data/coho_additions.csv`.** No markers. 29 data lines with 29 CRLF, no bare LF or CR, ending in CRLF (base 22,
   main 25, branch 26 lines, all CRLF). Every line of main's file and of the branch's is present at HEAD exactly once,
   no line at HEAD is in neither, and the first 22 lines equal the merge base's. Order: main's three #289 rows, then
   the branch's four; `0270` does not depend on the order.
3. **`NEWS.md` and the version files.** No markers. `git diff origin/main HEAD -- NEWS.md DESCRIPTION CITATION.cff`
   is only NEWS.md's four added lines: the `# knowledge (development version)` heading on line 1, the branch's one
   bullet (`ONLY=research` appears once in the file), and two blank lines, above `# knowledge 0.20.6` (line 5); every
   main section from 0.20.6 down is unchanged. DESCRIPTION and CITATION.cff are main's. The bullet's only change from
   the reviewed head is 1305 to 1307.
4. **No lost lines.** Files both sides changed since the merge base: CLAUDE.md, NEWS.md, scripts/README.md and the
   two CSVs. CLAUDE.md and scripts/README.md auto-merged: `git merge-file` of base, branch and main reproduces HEAD's
   bytes for each (rc 0). Every other file main changed has main's blob at HEAD; every other file the branch changed
   has the branch's blob at HEAD bar the four the fix commits changed (NEWS.md, the archive README,
   `research/coho_incubation.md`, `research/thermal_requirements.md`). The only files at HEAD differing from both
   parents' sets are the three new `20261223` logs.
5. **Renumbering.** `git grep` over every tracked file outside `planning/archive/`, `scripts/logs/` and `data/` for
   1305, 1306, 1307 and their comma forms: the live hits are `research/coho_incubation.md` lines 45 and 230 (1307,
   Fraser et al.), `research/thermal_requirements.md` lines 8 and 10 (1,307 rows; 1307 Fraser et al.), NEWS.md line 3
   (1307, Fraser et al.), and the Cope rows in NEWS.md line 16 and `research/westslope_cutthroat_rearing_tuned.md`
   line 17 (1305 and 1306, which are Cope's at HEAD); `research/coho_overwintering.md`'s 1305 and 1306 are Peterson
   1982's page numbers. No live 1305 or 1306 names Fraser et al. Every live mention of Fraser et al. 1983 or Big
   Qualicum was read: `coho_rearing.md` and `coho_spawning.md` cite no row number for it, and
   `thermal_requirements.md`'s table row (line 80) refers to it as "the row above". The `data/` hits for the numbers
   are unrelated record ids (`fiss_bcfishobs_class*.csv`, a GeoPackage). The table has 297 rows with `variable`
   `temperature`, `air_temperature`, `degree_days` or `fish_length` (296 on main, 297 on the branch), and every one
   lies in the header's ranges (before 511, 511-674, 1071-1102, 1103-1136, 1137-1145, 1151, 1307), none outside.
   Rows 1-1304 are byte-identical across HEAD, main and the branch bar the branch's line 1028, so no other research
   citation moved. `test-tuning-report.R` (228 passed) and `test-baselines-register.R` (31 passed, 3 skipped), the
   two tests that read the evidence table, run with `NOT_CRAN=true` on a `git archive` copy of HEAD: 0 failed,
   0 errors.
6. **The new logs.** `20261223_literature_verify.csv`: 1,307 rows, header equal to both earlier logs; rows 1-1304
   identical, as parsed rows and as raw lines, to `20261221` (main's newest committed log) and `20261222` (the
   branch's); rows 1305 and 1306 Cope 2007, `verified_text`, PDF pages 3 and 50, matching #466's archive
   (`2026-12-issue-466-articles-after-move-27/README.md` line 29); row 1307 equals the `20261222` log's row 1305 in
   every field but `data_row` (`verified_ocr`, `64474.pdf`, page 85); each row's key and variable match the table's
   row. Statuses: 785 `verified_text`, 337 `verified_table`, 118 `verified_ocr`, 7 `verified_abstract`, 60 `none_row`,
   nothing else; of the 297 thermal rows, 279 verified and 18 `none_row`, as the 296 before them read. The registry
   log is byte-identical (`cmp`) to both earlier ones. The research log has 703 quotes, 673 `verified_text` and 30
   `verified_ocr`; the one more than `20261222`'s 702 is main's `research/coho_upper_fraser.md` (6 quotes against 5,
   its lines renumbered by main's edit), and `thermal_requirements.md`'s seven quotes all verify. Every claim of the
   README's new bullet and of `thermal_requirements.md`'s header holds against these files; the README's "exit 0"
   cannot be read from the artifacts, and the complete logs with no failing status are consistent with it.
7. **Semantic conflicts.** Main's CLAUDE.md edits (the checks register, the outcomes bullet, NuSEDS/PSF, `0220`'s
   fixed date) and scripts/README.md edits (`0220`, `nuseds_psf_compare.R`) sit in other sections from the branch's
   (the drafting notes and `ONLY=research` recipe; the `0280` lines); the merged sections read correctly. Main did not
   change `scripts/0280-literature-verify.R`, `R/literature_verify.R` or its tests. The branch's new drafting note
   ("Decker and Irvine 2013's habitat sentences are COSEWIC 2002's word for word") does not touch main's quote of
   Decker and Irvine 2013 in `coho_upper_fraser.md`, which is a distribution sentence in conservation-unit terms.
   Stores: main's #453 updated and pushed `coho` and `habitat_modelling` at 18:43Z on 2026-12-22, after this branch's
   17:07Z push; its update log reads "kept: 58 ... added: 3" (habitat_modelling "kept: 518 ... added: 3"), so the
   bucket copies hold this branch's three documents as well as #453's. No live text states either store's document
   count.
8. **Private text.** The remerge diff, the fix commits' diffs (logs included) and the three commit messages carry no
   home path, user name, host, port, service name, login or private repository name (grep for each).

Observations outside this merge, not defects of it: `research/flow_requirements.md` (main's, #490) says the table has
"1,304 data rows" and `research/habitat_literature.md` was verified "against the 1,304 rows"; both are main's dated
statements, already behind main's own 1,306 rows, and neither counts a row this branch added. The archive README's
Evidence line still says "the four review rounds", written before rounds 5 and 6.

## Findings

none
