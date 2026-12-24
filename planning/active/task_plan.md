# Task: Backlog move 66: the evidence gate's number words, replaced PDFs and CI tests, with the rows one run checks (#510)

**If we do it:** the evidence gate says when it reads an out-of-date PDF, verifies a range written from "zero", and runs
its PDF tests in CI, and the coho and chinook temperature rows that rest on reviews are read against the originals now
held, one of them as its abstract. **If we never do:** a quote can pass against a file since replaced, those rows stand
on restatements nobody checked, and `research/coho_spawning.md` keeps a review's return dates where the study gives
others.

Members (batch 84): #486, #498, #492, #493, #487. One pull request.

## Decided at the gate

Mechanism, decided while planning (2026-12-23); the issue leaves nothing for the owner.

- **Which PDF the gate read, by name, for every quote not found in a current file.** A quote in a current file of the item
  passes. Otherwise the first of these that applies is the status, and each fails: `pdf_out_of_date` (`syncState` 1 or 4,
  an older copy on disk); `pdf_not_downloaded` (1 or 4 and no copy, or no hash at a state the stub rule does not cover);
  `pdf_not_on_disk` (a hash, in sync, the file gone); `quote_not_found` (a current file was read); `no_pdf_in_group`
  (no PDF, or only a failed upload's stub). States are read as `R/zot_check_files.R` reads them. Not a warning: a pass
  against a replaced file proves nothing, and letting Zotero sync clears it. The review set the order.
- **CI: a second, small job in `R-CMD-check.yaml`, beside the call to the shared workflow.** It installs `poppler-utils`
  and runs `test-literature_verify.R` alone, failing on a skip. Copying the whole shared workflow here for one system
  library would leave this repo's check to be updated by hand. The pkgdown workflow runs a test the check skips the same way.
- **The seven quotes with a dropped hyphen before a letter stay as they are** (#498's third item; data rows 111, 194,
  195, 199, 200, 888, 1274). No number is affected, and putting a hyphen back before a letter cannot tell a compound
  from a broken word. The notes of 111 and 888 already say so; the other five get the sentence.
- **Data row 1305 keeps its quote** (#486): the executive summary prints the digits, and nothing is wrong with it.
- **A new row only where no row holds the original's value** (#492's rule; the review found the draft broke it). A relay
  that says what the original says stands, its note naming the original's page and figure. Expected new rows: Brett's
  coho lower lethal limit and chinook ultimate upper lethal limit (25.1 °C), which no row holds.
- **Brett's lower limit is taken at 10 °C acclimation**, the one the relays carry (Table XII, p. 323: coho 1.7, chinook
  0.8), with the other acclimations in the note. The text layer prints coho's as "I. 7": quote it by OCR if that reads it,
  else quote the summary's 6.4 °C at 23 °C acclimation (p. 306), the note giving the 10 °C figure.
- **The `none` row 672 stays in place**, since rows are cited by number, its note reworded.
- **Fraser et al. 1983's spawning places and time to death are not drafted as rows** (#493 mentions them and asks for
  nothing). The final report names them.

## Phase 1: The gate says which PDF it read, and reads "zero" (#486, #498)

- [ ] Before building: the backlog's members re-check for batch 84, as /planning-init step 4 gives it
- [ ] Copy the ignored OCR cache (`data/rag/ocr/`) from the main checkout, so runs do not OCR every scan again
- [ ] Baseline: one full run of the unchanged `scripts/0280-literature-verify.R`, `LOG=` in scratch, in the background
- [ ] Tests first, in `test-literature_verify.R`: helpers in `R/literature_verify.R` (base R only) that name each
      attachment row's state, and choose an item's status from all its files' states and whether a current one was read,
      by the order above; fixtures for every state, a missing `syncState`, and items with several PDFs in mixed states
- [ ] `0280`'s `resolve()` (which returns the owed and gone states beside its current files) and `check_row()` use them, for evidence, registry and research quotes alike;
      `.knw_zot_pdf_held()` and the abstract rows' `abstract_but_pdf_held` keep their behaviour
- [ ] `zero = 0` in `NUMBER_WORDS`; a draft row quoting Cope 2007 p. 43 ("zero to two percent", 0 to 2) verifies, and
      the same row with a minimum of 1 fails
- [ ] Prove "zero" by the table, not the logs, which cannot move on it: no row with a 0 value has "zero" in its quote (32
      and 13 rows, none in both, 2026-12-23), asked again of the final table. "non-zero" would verify a 0: the header says so
- [ ] Prove the PDF states: the full run's three logs equal the baseline's in every column; and a scratch copy of the
      script, overriding `syncState` and `on_disk` (never moving a file of Zotero's), gives each of the three new statuses
      and exit 1 (`ONLY=research`), and passes a quote held by a second, current PDF
- [ ] The script's header, `R/literature_verify.R`'s opening comment and `scripts/README.md`'s `0280` bullet say the three
      new statuses

## Phase 2: The PDF tests run in CI (#498)

- [ ] Before building: the backlog's members re-check for batch 84, as /planning-init step 4 gives it
- [ ] The second job in `.github/workflows/R-CMD-check.yaml`: runner pinned as the shared one's, a timeout on the job and on its setup steps, read-only
      permissions, `poppler-utils`, R, `testthat` and `withr`; it sources `R/literature_verify.R` and runs the one test
      file, failing on no tests, a failure, an error or a skip
- [ ] The file's opening comment says why the job is here and not in the shared workflow
- [ ] Run the job's R step locally, once as it is and once with `pdftotext` off the path, which must fail
- [ ] Push the branch and run the workflow on it (`workflow_dispatch`), and read the job's log: the two PDF tests ran on
      the runner's older poppler. If that one keeps the hyphen, the test's assumption is what is wrong: report it and
      fix the assertion, never skip the test

## Phase 3: The evidence rows (#492, #487, #498)

- [ ] Before building: the backlog's members re-check for batch 84, as /planning-init step 4 gives it
- [ ] Read Brett 1952 on its pages (tables and figures as images, the text layer garbles some digits) for each claim of
      data rows 595, 599, 603, 610, 630, 634 and 646, and Konecki et al. 1995's abstract for 604-606 and 648. A
      first look finds Brett measured lethal and preferred temperatures of young fish, and none of egg mortality at
      14 °C, growth ceasing at 20.3 °C or spawning at 4.4 to 9.4 °C; confirm by reading, not by search
- [ ] Search the table for other rows whose quote or note relays either work without naming it in `cited_source`
- [ ] Append, never insert, the rows the rule above calls for, decided per row after reading. Codes follow `CLAUDE.md`'s
      settled conventions, not a sibling row; Brett's "spring" is chinook, said in the note
- [ ] Each relay row's note says what the original says: its page and figure, the row that holds it, or that Brett 1952
      does not report it. 630's 26.0 °C is another measure (half dead in 1,000 minutes at 20 °C acclimation) and not an
      error against 25.0; for 648's 27 °C the note says only that the abstract does not give it, the paper being unread
- [ ] Row 672's note reworded as what #38's search found then, naming the row that now holds the limit, so that "no quotable
      coho juvenile rearing lower limit" does not stand as true
- [ ] Rows 865 and 866: read Gottesfeld & Rabnett 2007 p. 7 again, then add to both notes, as another
      sentence of that page and not part of the row's quote, that its "9 out of the 13 years" at or under 1.1 m³/s is 8 at the gauge (08EE003, 1989 reads 1.1007), as `research/segment_low_flow.md` says
- [ ] The dropped-hyphen sentence in the notes of 194, 195, 199, 200 and 1274
- [ ] Check no edited row is pinned: the baselines register and the tuning blocks cite none of them (read 2026-12-23)
- [ ] An audit of meaning over every row added or changed, each against its page, before the commit
- [ ] A full `0280` run on the changed table, `LOG=` in scratch, exit 0, before the commit

## Phase 4: The research files (#493, #492)

- [ ] Before building: the backlog's members re-check for batch 84, as /planning-init step 4 gives it
- [ ] Read Fraser et al. 1983 printed p. 61 and Table 31 on the page images
- [ ] `research/coho_spawning.md`, "**Return.**": Fraser's dates for the Big Qualicum run, quoted by OCR; Sandercock's
      sentence kept only if it still earns its place (California's timing is its other half). The file stays at or under
      3,000 words (`wc -w`: 2,996 now), paid for by whole sentences cut; the "In brief" bullet that
      says BC adults usually enter in September and October changes with it, the dates given as one east Vancouver Island
      river's and not BC's; the "Verified" line follows
- [ ] `ONLY=research QUOTED=research/coho_spawning.md LOG=<scratch>` passes
- [ ] `research/thermal_requirements.md`: its header (date, issues, row count and ranges, "none dropped or changed"), the
      coho rearing lower cell's two sentences, the "OCR-garbled Bjornn & Reiser 1991 cells" bullet (coho 1.7, chinook 26.2),
      and the limits table where a value moves
- [ ] Search `research/` for other sentences resting on the changed rows (`coho_rearing.md` cites rows 646-654,
      `flow_requirements.md` rows 865 and 866)

## Phase 5: The sweep's modes, the run order and the closing run (#487)

- [ ] Before building: the backlog's members re-check for batch 84, as /planning-init step 4 gives it
- [ ] `data-raw/public_sweep.py`'s usage text and `CLAUDE.md`'s "One discipline" paragraph: what each mode reads, that
      no argument runs every mode but `history`, that `tree` and `commits` read local files and git, and that `github`,
      and so `all`, takes the minutes (time the two local ones now; the nine minutes is 2026-12-21's)
- [ ] `scripts/README.md`: a bullet for `data-raw/window_low_flow.R` (#227) beside `segment_low_flow_flag.R`'s
- [ ] `CLAUDE.md`'s evidence-gate section: the three new statuses, in a sentence
- [ ] The full `0280` run on the final tables, exit 0, its three logs committed, named by the day it runs;
      then the log `research/thermal_requirements.md` names, and `ONLY=research` on that file again
- [ ] `NEWS.md` bullet under a development heading; no version change

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] `python3 -I data-raw/public_sweep.py tree` and `commits` find nothing
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the gate's by the table query, the equal logs and the forced statuses; the CI job by its own log on the
branch; each row by its page and the closing run; the research files by the research log. The test suite runs as
separate processes at once, not one after another.
