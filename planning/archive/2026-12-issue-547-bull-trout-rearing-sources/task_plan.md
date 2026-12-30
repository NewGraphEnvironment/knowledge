# Task: Bull trout rearing: read seven more sources on gradient, width and flow limits (#547)

If we do this, bull trout rearing's width and flow baselines, both placeholders now, may get a source, and the 15 % gradient
is tested against more studies. If we never do, they stay as #544 leaves them, which changes nothing published.

Today `inst/method/baselines.csv` holds gradient 15 % (`proposed`, grounded, rows 95, 190 and 1312), channel width 1.5 m and
mean annual discharge (MAD) 0.021 m³/s (both placeholders). `data/literature_evidence.csv` holds 1,332 rows.

## Decided at the gate

No plan gate in the planning session: parked for the coordinator's plan gate. Mechanism decided while planning (2026-12-29),
not put to the owner:

- **The pattern is #544's (PR #548)**, without its retune: no published rule, summary or score is touched here.
- **What gets a row.** A stated value or limit, a fitted effect (its sign and size), a tested null, or the range where bull
  trout were found, for gradient, stream width or flow. A temperature cut is named in a note and gets no row: #547 asks for
  three variables.
- **What gets filed.** Only a source that gives such a row. One read and found to give none is named in
  `research/habitat_literature.md` as read, with what it is; one not had is named there as not read.
- **All go to `habitat_modelling`** (`data/habitat_modelling_additions.csv`), as #544's three did, so one store is updated.
  None goes to `species/bull_trout`, which would make it three.
- **An abstract-only row uses the abstract CrossRef holds**, which `scripts/0270` takes itself. CrossRef has one for Ripley
  2005, Isaak 2022, Al-Chokhachy 2010 and Rodtka 2015, and none for Watson and Hillman 1997 (checked 2026-12-29), so
  Watson and Hillman get a row only if the paper is had. Without it the write-up says the paper was not had and its
  abstract could not be filed, not only that it was not read (review).
- **An item that holds a PDF takes no abstract row** (`scripts/0280` refuses one). So if only Isaak 2022's appendix is
  had, its rows quote the appendix, and what the abstract says of patch slope goes in a note (review).
- **How a row is coded** (review): a fitted effect or a tested null is `kind = qual` with no value or unit, its size in the
  quote and note and its `parameter` set, as rows 482, 1313, 1316 and 1318 are. A summer flow leaves `parameter` blank, as
  row 122 does. A row a baseline is to cite is bull trout, `rearing`, with the matching `parameter`.
- **A value a review relays** (Al-Chokhachy 2010 is partly one) gets a row only where it bears on a limit and no row holds it
  already, with `cited_source` filled. The review's own reach results get rows as any source's do (review).
- **A baseline's standing is the owner's to change, as its value is** (review): it prints on the public page, and the owner
  kept width and flow as placeholders in #544.
- **Isaak 2022 is not a second source for 15 %.** Its appendix takes the patches from the same Climate Shield network as
  Isaak 2015 (rows 95, 122). Its row says the cut is still in use; its fitted slope effect, if the paper is had, is new.
- **A width measured wetted stays wetted.** No conversion to a channel width is made to turn it into a baseline.
- **Rows are appended, never inserted**, and rows 98, 99, 106, 110, 116, 151 and 547, which cite one of these sources through
  a review, keep their numbers.
- **The search is bounded**: one pass per source over the routes listed in Phase 1. A source not had by then is recorded as
  not read, and no library request or purchase is made.

## Phase 1: Get the sources and read them

- [x] Read the owner's answers first, if #547's body has an `### Answered at the plan gate` subsection, and re-read the body
  and comments against this plan
- [x] Get each source, or record that it could not be had. Routes, one pass each: the publisher, institution and author
  pages, ResearchGate in a browser, theses the paper came from (Ripley's), EcoCat and the provincial library
  catalogue (Parkinson and Haas 1996, Fisheries Project Report 51), Oregon's fish research site and the workshop
  proceedings (Ziller 1992), and the Internet Archive for pages that refuse scripts. DOIs: 10.1139/f05-150 (Ripley),
  10.1002/eap.2594 (Isaak 2022), 10.1577/1548-8675(1997)017<0237:FATDAA>2.3.CO;2 (Watson and Hillman),
  10.1577/M09-034.1 (Al-Chokhachy), 10.1139/cjfas-2014-0175 (Rodtka)
- [x] Read each one whole, figures and tables included, before calling it for or against a value (#544's lesson), and record in
  findings.md per source: the routes tried, the day and the result of each (so "not read" can be checked; review), how it was
  had, what it measured (which bull trout, which width, which gradient, how many
  sites), each statement on gradient, width or flow with its page, and "gives a row" or "gives none"
- [x] Read rows 98, 99, 110, 116 and 151 against the originals where had (Ziller; Watson and Hillman), and row 106's and
  547's citation of them. Correct a wrong field or note in place, and each copy of the fact: rows 151 and 547 are
  also named in `research/bull_trout_migration.md` and row 547's 15 to 16 °C in `research/thermal_requirements.md` (review)
- [x] (None did) Ask the owner, as a lettered question under `## Open decisions`, when a source (review):
  - gives a channel width or MAD limit, whether it would move 1.5 m or 0.021 m³/s or equals it and would change its standing;
  - states a rearing gradient limit other than 15 %, shows occupancy or density at or near zero below 15 %, or shows bull
    trout regularly above it.

  The question gives the source's number, says whether a width is the wetted stream or the channel, and what each answer
  changes. Leave that baseline row's value and standing alone until it is answered, and go on with every step that does not
  need the answer. Anything else for or against goes in the register's note

## Phase 2: File the sources and add the rows

- [x] Put each PDF in the ignored `data/rag/pdf/habitat_modelling/` (this worktree starts without `data/rag/`), then add one
  line per source to file in `data/habitat_modelling_additions.csv` (`why` opening `#547:`), checking CrossRef's
  title and creators against the title page (`override` where wrong). Isaak 2022: one PDF, the paper with Appendix S3
  after it, or the appendix alone if the paper is not had, its pages cited `S3-1` on, as row 487 cites Isaak 2015's.
  A proceedings chapter (Ziller) or a thesis (Ripley's) needs columns this file lacks (`bookTitle`, `pages`, `university`,
  `thesisType`; `data/temperature_additions.csv` has them): add them, empty on the rows held, and read the created item
  back, since `0270` drops a field with no column silently (review)
- [x] `scripts/0270` with `--dry-run`, then live; both logs under `scripts/logs/rag/`, named for the day and #547,
  each read for a home path before it is committed (review). Wait until Zotero has synced the items and their files
- [x] Append the evidence rows (from row 1333), each with a verbatim quote, by a script that edits cells and writes last,
  and compare the file before and after so only the intended lines differ. An abstract-only row carries no page and its
  note opens "Abstract only"
- [x] Revise the notes the new reading outdates: row 486, and 482's list of fitted effects. Rows the bull trout page pins (95,
  98, 105, 107, 124, 190) are changed in Phase 3's commit instead, because the suite fails between a change to one and the
  page made again (review)
- [x] `scripts/0280` over the whole table, with the OCR cache copied in first; its three logs committed under
  `scripts/logs/habitat/`
- [x] Every new or changed row read again for meaning, not only its quote, against its PDF (an abstract row against the
  stored abstract), with a verdict per row in a findings.md table (review)

## Phase 3: The register and the write-up

- [x] `inst/method/baselines.csv`, bull trout's three rearing rows: revise the notes with what the new rows say for and
  against, and the sources where a new row bears on the value. A value or a standing changes only on the owner's answer
- [x] `tests/testthat/test-baselines-register.R` passes as it is. Change it only if a row's standing or source form needs a
  case it lacks, and then restore the bug to show the new case fails
- [x] `research/habitat_literature.md`: "Bull trout rearing's baselines" (table, gradient, size, rows checked) and "Bull
  trout: what the literature does and does not give", revised in place rather than added to, since #553 shortens this
  file next; the sources read and giving nothing, and those not read, named in one or two sentences; header date, issue
  and row count
- [x] The other places the new rows reach: `research/habitat_weights.md` (its list of papers that tested reach gradient, and
  its sentence near the top on when the notes of rows 482 and 486 were last revised),
  the row counts in `research/flow_requirements.md` and `research/thermal_requirements.md`, `research/README.md`'s row,
  and `research/baseline_anchoring.md` only if a baseline value changes
- [x] One commit (review): row 124's search note and any correction to another pinned row; the register;
  `research/tuning/blocks/bull_trout_rearing.yml` (its prior and "left open" read against the new rows, the changed rows'
  md5s, its "read against its PDF" date, #547 in `issues`); and the page from `KEYS=BT_rear Rscript
  data-raw/tuning_reports.R`, which prints and pins them
- [x] `scripts/0280` once more, since rows changed here and the research files it quotes from may have

## Phase 4: Store, checks and close

- [x] Pull the `habitat_modelling` store (`ACTION=query VERIFY=TRUE`), then update it from its whole build list in
  `scripts/README.md`; compare the document list before and after (only the filed sources added, none dropped); push, and
  read the push's result. Logs under `scripts/logs/rag/`, written with `LOG=`. An abstract-only item has no PDF and joins no store
- [x] Query the updated store once per filed source, to show each is found
- [x] Before the pull request, bring in `main`. If #351 merged first, append after its rows, correct every row number this
  branch wrote (search the notes, the register and `research/` for the old ones: no test sees a wrong number in a note),
  run `scripts/0280` over the merged table and commit its logs, then the register's test and the page again. If #464
  merged first, generate the page again (review)
- [x] NEWS bullet under a new development heading (the file opens on a release now); `Bump: patch` in the pull request body
- [x] #139's member row for #544 names #547 as the seven sources left: say what they gave

## Owed at the end (reported, done after merge)

- [ ] Add what #547 found for and against 15 % to the open proposal that `link` take 15 %, once the owner agrees to the wording
- [ ] Edit the sentence in #553's body that says it comes after #547, and its word count: `research/habitat_literature.md` is longer now

## Validation

- [x] Tests pass (the suite split into parallel processes), `lintr::lint_package()` adds none
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

How each change is proved: each row by its passage in the PDF, read whole, with `scripts/0280` passing; the register by its
test; the page by a fresh run equal to the committed one, byte for byte; the store by its document list before and after;
each research sentence by the row it cites. No file under `data/tune/` or `data/compare/` differs from `main`.
