# Task: Backlog move 61: the evidence gate reads ranges across a line, files still to download and the thermal file (#489)

**If we do it:** the evidence gate reads a number range broken across a line as the page prints it, refuses an
abstract-only row whose paper is still downloading, and checks `research/thermal_requirements.md`'s quotes on every
run. **If we never do:** a number joined by a line break can pass the gate, as the one behind #442 did, an abstract
row can pass on a machine still downloading its PDF, and the thermal file's quotes can drift unchecked.

Members, all in batch 80: #475, #471, #459. None is more than one pull request's work, so nothing is split off.

## Decided at the gate

All mechanism, decided in the plan on 2026-12-21; the move's body leaves nothing for the owner.

- **#475's count is done** (2026-12-21, `findings.md`): of the 783 `text` rows, one quote exists only in the default
  output, data row 937 ("10 12.5 cm/s"; the page prints "10 - 12.5 cm/s"). One note carries a joined number as a fact,
  row 1027's, which stays move 55's. Row 1168's note quotes "1220%" on purpose and says what the page prints.
- **The default text stays the text read, and only the dropped hyphens are put back** from `pdftotext -bbox-layout`,
  which prints the same characters in the same order and keeps the hyphen. Reading the `-bbox-layout`, `-raw` or
  `-layout` text whole was declined: the first breaks 15 other quotes at superscripts and table columns.
- **A page that holds a split range and cannot be aligned fails closed**: its text is blanked and a message names the
  file and page, so no quote on it verifies. A page with no split range needs no repair and is left alone, aligned or
  not. Two readings with different page counts stop the gate, naming the file. None of the 204 cited PDFs has either
  today. (Settled by the Plan review.)
- **A dropped hyphen with a space before it counts too** ("10 -" / "12.5"), as does a soft hyphen at a line's end:
  both sit between two digits, which is what #475 asks for.
- **Only digit-hyphen-digit is restored** (superseded by code-check round 1: every hyphen that ends a line of text before
  a number is, since a lost minus sign makes a false number too; `findings.md`). Words keep the script's existing two readings. A unit before the hyphen
  ("49%-" / "58%", read as "49%58%") stays as it is: it makes no false number, and #475 asks for a hyphen between two
  digits. The function's header says so.
- **An attachment counts as a held PDF** when its file is on disk, or it has a hash, or its `syncState` is not 0 or 2
  (#471; a missing `syncState` counts as held, so the gate fails closed).
- **The matcher stays in the script.** Only the text reading and the attachment rule move to `R/literature_verify.R`,
  as internal functions: move 55 rearranges the script's check functions, so moving them here would collide with it.
- **The test page is written by the test**, a few lines of PDF by hand, not a committed binary. R's `pdf()` device
  cannot make it: it draws a hyphen as a minus sign, which `pdftotext` keeps.
- **The installed `link` stays at 0.78.1.** `0280` reads only its modelled and paused species, and move 55 decided the
  same. The other stale first-party packages are not read by this work.
- **Batch 80 is two phases, not one**: the code and its proof land before the table and the logs that depend on them.
  Between them the gate fails on row 937, inside one pull request.

## Phase 1: The range and the attachment rule (#475, #471)

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" origin 489 489-backlog-move-61-the-evidence-gate-reads --batch 80` (T from `soul_published_tree`)
- [x] Tests first, `tests/testthat/test-literature_verify.R`, failing before the functions exist:
  - on plain strings, so CI runs them with no `pdftotext`: "3-" / "6%" comes back as `3-6%`, "1.5-" / "2.5", "1994-" /
    "1996", the spaced "10 -" / "12.5" and a soft hyphen; a real "36%" on the same page is untouched; a hyphen the
    default text kept is not doubled, but a soft hyphen it kept does not count as one (the script's `clean()` deletes
    it, which would leave "3 6"); several ranges on one page; a chain "1-" / "2-" / "3"; a page with no range and an
    empty page; two pages keep their page breaks; a page with a split range whose characters differ is blanked with a
    message, one with no range is left alone, and a page-count mismatch stops, naming the file; HTML entities in the
    box output are decoded, `&amp;` last, tested on `&amp;lt;`
  - on a PDF the test writes (skipped where `pdftotext` is absent): the default output reads `36%`, asserted, so the
    test fails if poppler's behaviour changes and the fix is no longer needed, with a message saying so; the restored
    text reads `3-6%`. The shared workflow installs no `pdftotext`, so expect a skip in CI: the string tests carry it
  - the attachment rule, one row per state: hash; no hash at 0, 1, 2, 4 and NA; no hash but on disk
- [x] `R/literature_verify.R`: `.knw_pdf_text(file)` (default text, hyphens restored), `.knw_hyphen_restore(text, box)` (`.knw_range_restore()` until code-check round 1)
  (pure, on strings), `.knw_box_text(lines)`, `.knw_zot_pdf_held(hash, sync_state, on_disk)`. Header says why, in the
  style of `R/zot_check_files.R`, and names the attachment rule's blind spot: a row synced between an upload's item
  creation and its file's registration reads as a stub until the next sync. Base R only (`xml2` is in Suggests), and
  dashes as `\u` escapes, so the file stays ASCII. The prototype and its trap (a `-` inside a character class goes
  last) are in `findings.md`
- [x] `scripts/0280-literature-verify.R`: `pdf_pages()` takes the plain-text reading from `.knw_pdf_text()` (`-layout`
  and OCR unchanged); `group_pdfs` also selects `ia.syncState`; `pdf_items` uses `.knw_zot_pdf_held()`; the comment
  above `pdf_items`, the header's `text` and `abstract` lines and the "Pages of a PDF" comment say the new reading
- [x] Prove both guards on the script itself, before and after, with stubs in the scratchpad: `EVIDENCE=`,
  `REGISTRY=` a one-row stub, `QUOTED=` empty and `LOG=`. Such a run always exits 1 on coverage, so read the row's
  `status` in its log. A Bradford and Heinonen 2008 row quoting "of 36% are associated" is `verified_text` on `main`'s
  script and `quote_not_found` on this one, and "of 3-6% are associated" the reverse. For #471, a scratch copy of each
  script whose attachment query also returns a hashless row for one abstract row's item (`storage:` path, `linkMode` 1,
  no file): at `syncState` 1, `verified_abstract` on `main`'s and `abstract_but_pdf_held` on this one; at 2, still
  `verified_abstract` on both. Record them in `findings.md`

## Phase 2: Row 937, the thermal file, one full run (#475, #459)

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" origin 489 489-backlog-move-61-the-evidence-gate-reads --batch 80` (T from `soul_published_tree`)
- [x] `data/literature_evidence.csv` data row 937 (file line 938): the quote reads "between 10 - 12.5 cm/s", and the
  note drops "the text layer drops the dash". Its values (10 to 12.5 cm/s) and page (61) are right. Edit that one line
  only, and show `git diff --stat` as one line changed
- [x] `QUOTED_DEFAULT` gains `research/thermal_requirements.md` (#459)
- [x] `git fetch`; if move 55 or 60 has merged, merge `origin/main` before the run below
- [x] Before the run, every edit to a file the gate reads: `research/thermal_requirements.md`'s header says the gate now
  checks its passages on every run, naming the log to come. The research log records line numbers, so an edit after the
  run makes it wrong. Its `Verified` date stays, since the file is not re-read whole
- [x] One full `Rscript scripts/0280-literature-verify.R`, exit 0, its three dated logs committed. Needs the OCR cache:
  copy `data/rag/ocr/*.txt` (ignored) from the main checkout. The evidence and registry logs are byte-identical to
  `main`'s newest (row 937 stays `verified_text`, p. 76; 2026-12-15's now, move 60's 2026-12-20 ones once it merges).
  The research log, compared without its `line` column, holds the 695 quotes of the unmodified script plus the thermal
  file's 7: 702 in 20 files (`main`'s 2026-12-15 log has 691 in 18, from before `research/segment_low_flow.md` joined)
- [x] Docs the gate does not read: `CLAUDE.md`'s paragraph on what `0280` proves gains the text reading in one sentence,
  and its abstract line the still-downloading case; `scripts/README.md`'s `0280` bullet the same;
  `research/README.md`'s row for the thermal file; `inst/NOTICE.md`'s quotes section names the thermal file and
  `research/segment_low_flow.md`, which it already omits; `research/zotero_database.md`'s "An attachment row can be
  there before its file" says `0280` follows the rule too
- [x] `NEWS.md` bullet under a development heading; no version change

## Owed at the end (reported, done after merge)

- [ ] File an issue: a `text` or `ocr` row whose PDF was replaced elsewhere (`syncState` 4) still verifies against the
  old file on disk, and one whose file has not arrived reads `no_pdf_in_group`. Not part of #471, which is about
  abstract rows

## Validation

- [x] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: #475 by the string and PDF tests, the two Bradford quotes through the script, and row 937
against its page image; #471 by the state table and the scratch run; #459 by the thermal file's 7 rows in the committed
research log. The full run's evidence and registry logs are compared byte for byte with `main`'s. `lintr` per file against `main`. The pull
request body carries `Closes #489`, `Closes #475`, `Closes #471`, `Closes #459` and `Bump: patch`.
