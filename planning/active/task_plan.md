# Task: Backlog move 25: coho life history, upper Fraser coho records (#309)

**If we do it:** coho life history reads as one quoted research file checked against its pages; the upper Fraser coho
records hold our eDNA beside the Province's, FDIS and NuSEDS, each record behind NAZR, FRAN and STUL is checked, and the
NuSEDS records the Pacific Salmon Foundation corrects are flagged. **If we never do:** coho questions are answered from
the PDFs each time, link's coho range waits for want of a check, and NuSEDS is taken at face value.

Batch 35: #287 (coho life history, quoted from the `coho` store). Batch 36: #289 (our eDNA as a fourth record set;
the records behind NAZR, FRAN and STUL checked) and #285 (the Pacific Salmon Foundation's NuSEDS corrections and their
CU-DU crosswalk). Every move this one waits on (13, 20, 22, 23, 24, 29, 30, 31, 32, 34, 39) is done; move 39 (#395)
OCRed DFO's 1996 Fraser River coho report and Donas & Newman 2007 into `coho`, which now holds 55 documents.

## Decided at the gate

No plan gate in this pane (2026-12-15): a coordinator dispatched this `park review`, so the owner's forks are under
`## Open decisions` and the build reads the owner's answers from #309's body first. The Plan review ran before the
baseline (`review-plan.md`); its corrections are folded in below. Mechanism, decided in the plan:

- **The move splits, by the backlog's rule** (`planning/backlog.md` header: "Split rather than take it all in one
  PR"). #287 alone was one PR's work for bull trout (#198: 170 quotes, three audit rounds); #289 and #285 are each a
  data job of their own. So this PR carries batch 35 unless the owner overrides the rule (decision 1).
- **A split is recorded the way moves 4, 7, 10 and 23 were**, never in the state cell, which `backlog_moves.sh tick`
  overwrites with the PR URL and whose tick would also mark every batch the batches cell names: on this branch, move
  25's batches cell becomes `35: coho life history (1 issue; batch 36 left unplaced at the gate, recorded in #309's
  body)`, batch 36's carry line stays unticked and reads `- [ ] Carried by move 25, #309; not done there: left unplaced
  at its gate (<date>), which the next /backlog-sweep places`, and #289 and #285 are not refiled (they are issues
  already); each of their bodies gains a line naming the split from move 25.
- **Several topic files, not one.** #287 asks for one research file and the backlog's Touches name
  `research/coho_life_history.md`, but bull trout's single file was later folded into four and grayling's is six: the
  research-file check flags a file over 3,000 words. Coho life history is written as `research/coho_<topic>.md` files
  from the start, each under that length, naming its siblings in one shared paragraph, as
  `research/bull_trout_redds.md` does; #287's body is edited to say so. The topics (decision 2) name the files.
- **The bull trout files are the model.** Header line (Verified · Produced by · Status), a paragraph on how claims are
  quoted, `## In brief`, question headings, a gaps section, "How the quotes are checked". Each claim a plain sentence
  then `"<passage>" (<citekey>, p. N)`, printed pages, where it was measured (BC drainage first), another study named
  when a source relays it; a number already in `data/literature_evidence.csv` cited by data row (row N is file line
  N + 1), not restated. Pointers out: `coho_upper_fraser.md` (records), `coho_rearing_tuned.md` (the tuned rule),
  `thermal_requirements.md` and `flow_requirements.md` (CO thresholds).
- **Store queries carry expectations written first**, 2 or 3 per topic, logged to
  `scripts/logs/rag/<date>_query_coho_287.log` with the hit, miss and partial totals in its header, as #198's were; a
  review the file leans on (Sandercock 1991 above all) is read directly, not only through the store.
- **The meaning audit is per statement, against its page, in rounds until a round finds nothing** (#198: 36, 7, 1).
  Its rounds and `/code-check`'s together will pass the bound of about five agents per task (#198 used 11): the build
  says so and reports the count.

## Open decisions

1. **Does this PR carry only batch 35, as the backlog's split rule says?** The rule splits a move that is more than one PR; #287 alone was one PR's work for bull trout, and #289 and #285 are each a data job of their own.
   - (a) **Recommended:** batch 35 (#287) only; #289 and #285 left unplaced for the next sweep to fold into another move
   - (b) override the rule: both batches in this PR, three issues and two kinds of review in one diff, with this plan reviewed again before Phases 7 and 8 are built
2. **Which topics does coho life history cover, BC first?** Each topic or pair becomes one `research/coho_<topic>.md` file, in place of the one `research/coho_life_history.md` the issue and backlog name.
   - (a) **Recommended:** #287's six: spawning time and site choice; incubation and emergence; fry and juvenile rearing by season; overwintering; smolt age and migration; the interior Fraser stock against coastal coho
   - (b) a narrower set, named in the answer
3. **Are the missing PDFs filed before the drafting?** Not held: Bisson et al. 1988, Beechie et al. 1994, Holtby 1988, Bramblett et al. 2002, Swales et al. 1986, Brakensiek & Hankin 2007, and Peterson 1982 and Bradford & Irvine 2000 (abstract only); not yet searched: Brett 1952, Konecki et al. 1995, Pess et al. 2002. Filing Holtby 1988's or Brakensiek & Hankin's PDF makes `0280` refuse evidence rows 1137, 1138 and 1141, which quote their abstracts, until those rows are re-quoted from the papers and audited.
   - (a) **Recommended:** draft from the 55 documents `coho` holds now and list the missing works under each file's gaps
   - (b) file those with an open copy first (member rows' `pdf` cells for the six held without a file, the two abstract-only additions rows' `pdf` cells, new additions rows for the rest), update and push every store built from their collections, and re-quote and audit the evidence rows their PDFs unlock, then draft
4. **Only if decision 1 is (b): where do the Foundation's NuSEDS flags go?** The records stay as DFO wrote them in every case.
   - (a) **Recommended:** `research/` only, in a new `research/nuseds_corrections.md`, with the flag list as a log under `scripts/logs/`
   - (b) a separate tracked table beside `knowledge/nuseds/v1`
   - (c) a column of a new published version, `v2` (the `R/nuseds_records.R`, `scripts/0340-nuseds-build.R`, `data/nuseds_release.csv`, `data/nuseds_README.md`, `scripts/README.md` and `CLAUDE.md` changes a new version brings)
5. **Only if decision 1 is (b): is the Foundation's CU-DU decoder tracked?**
   - (a) **Recommended:** read at run time from its pinned commit over HTTPS, nothing tracked
   - (b) a tracked copy, `data/cu_du_decoder.csv`, with its row in `inst/NOTICE.md`
6. **Only if decision 1 is (b): the eDNA verdicts, as #289 drafts them?** A detection is 4 or more droplets.
   - (a) **Recommended:** detection; negative only where the lab's amplification control passed; untested where no control was reported or it failed
   - (b) another definition, given in the answer

## Phase 1: The coho store, and the missing PDFs where filed (batch 35)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 309 <branch> --batch 35` (T from
  `soul_published_tree`); on a non-zero exit or any line but `FREE`, build nothing of this batch: write the line
  under `## Open decisions` and stop
- [ ] Read the owner's answers in #309's body (its last `### Answered at the plan gate`), record them under
  "Decided at the gate", and take them out of `## Open decisions` (the heading goes with the last one)
- [ ] Bring `data/rag/coho.duckdb` into the worktree with `cred::crd_store_connect("coho")`, verified against the
  bucket manifest: md5 `03b9f0427fd1b889bbfbc377845cfe1c`, 55 documents (move 39's push of 2026-12-15)
- [ ] Only under decision 3 (b): search each missing work for an open copy (author and institution pages,
  "<title> pdf"); set the `pdf` cell of the six member rows held without a file (`data/coho_members.csv`) and of the
  two abstract-only additions rows (`data/coho_additions.csv`), add additions rows for the rest after searching the
  group for a copy; check each DOI row's built title and creators against its PDF; `0270 --dry-run` then live
  (`--collection coho --parent 9U54XAND`)
- [ ] Only under decision 3 (b), once Zotero has synced: find each changed item's collections through a guarded copy of
  `zotero.sqlite` (not the live file) and, for every store built from them (`coho` and `habitat_modelling` at least),
  `0150 ACTION=update` with the store's whole build list (`scripts/README.md`), `ACTION=check` (`changed` on the 13 kept
  `coho` documents is move 39's, expected), `ACTION=push CONFIRM=TRUE`, each push's result read before a verified
  connect; re-quote evidence rows 1137, 1138 and 1141 from the papers and audit them per row, as CLAUDE.md's drafting
  section says
- [ ] List the store's documents with their citation keys, resolved inside group 4733734, into `findings.md`; the
  works still not held go to the gaps

## Phase 2: Store read with expectations first

- [ ] For each topic (decision 2): write what we expect the documents to say, then run 2 or 3 queries, logging both
  to `scripts/logs/rag/<date>_query_coho_287.log`, with the hit, miss and partial totals in its header
- [ ] Read Sandercock 1991 and the Interior Fraser assessments directly for the topics they cover

## Phase 3: Draft the topic files

- [ ] Read soul's `writing.md` in full first
- [ ] Write `research/coho_<topic>.md` for each topic (decision 2), on the bull trout model above, BC first
- [ ] Run `QUOTED=research/coho_<topic>.md LOG=<scratch> Rscript scripts/0280-literature-verify.R` on each file as it
  lands, every quote `verified_text` or `verified_ocr` before the next file
- [ ] `bash "$T/skills/_shared/research_check.sh" research/coho_*.md` reads `OK` for each (under 3,000 words, a
  Verified date); a file that runs over is split

## Phase 4: Wired into the gate and the indexes

- [ ] Add the files to `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R`
- [ ] Name them in `inst/NOTICE.md`'s "Quotes from published sources" row and give each a row in
  `research/README.md`, beside the bull trout and grayling rows
- [ ] Run `0280` in full: it exits 0; its evidence log and `_ip_registry` log `cmp` equal to the committed
  `scripts/logs/habitat/20261214_literature_verify.csv` (1,304 rows) and its `_ip_registry.csv` (117 rows), unless
  decision 3 (b) re-quoted rows 1137, 1138 and 1141, which are then the only rows that differ; the research log keeps its
  446 rows and adds the new ones

## Phase 5: Meaning audit, per statement

- [ ] Round 1: reviewer agents (unnamed, each a share of the files) read every statement against its page and write
  findings to `planning/active/audit-round-1.md`, checking for each: the sentence says no more than its passage;
  region, life stage and form; every ellipsis re-read in context; the printed page against the PDF page `0280` logs
  (the Sandercock scan starts at printed page 397); every number written outside a quote, and every data-row citation
  (a CO row on that topic); the original read where both it and a review relaying it are held
- [ ] Fold each accepted finding, re-run `0280`; further rounds over the fixes and the statements they touch, until a
  round finds nothing; the closing enumeration lists every statement with its verdict

## Phase 6: NuSEDS beside the Foundation's corrections (batch 36, only under decision 1 b)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 309 <branch> --batch 36`; on a non-zero
  exit or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions` and stop
- [ ] This plan reviewed again for Phases 6 and 7 before either is built
- [ ] Probe first: `knowledge/nuseds/v1` carries no conservation-unit column, so find what joins a NuSEDS population
  to the decoder (DFO's CU table) before the join is planned
- [ ] Read `spawner-surveys/code/1_nuseds_collation.rmd` at a pinned commit of the Foundation's population-indicators
  code; a `data-raw/` script lists each fix and exclusion by NuSEDS key with its reason, and joins the list to the
  published `knowledge/nuseds/v1` read over HTTPS; counts by area and species, Fraser coho apart
- [ ] The decoder's licence and columns read, joined by conservation unit (decision 5)
- [ ] The result written where decision 4 says (under 4 c, the v2 files it names, with `tests/testthat/test-nuseds.R`);
  the flags on the five upper Fraser coho populations (`nuseds:1812`, `2487`, `287`, `44756`, `45985` in
  `scripts/logs/coho/20261127_coho_upper_fraser_records.csv`) beside each verdict in `research/coho_upper_fraser.md`;
  `inst/NOTICE.md` rows for anything tracked from the Foundation

## Phase 7: Our eDNA and the three groups' records (batch 36, only under decision 1 b)

- [ ] Our eDNA as a fourth record set in `data-raw/coho_upper_fraser_records.R`, read from our capture store's open
  results through a path given in the environment (no private repository named in code, log or prose; the run log
  grepped for the path before it is committed), restricted sources left out; one row per site and coho test with
  droplets, the detection call, the amplification control where reported and the rainbow result as context; assert the
  2025 counts (21 Fraser sites, 0 detected)
- [ ] Verdicts by decision 6 in the script and `research/coho_upper_fraser.md`'s definitions
- [ ] FRAN (collections 233885 and 245547), NAZR (the 1999 and 2001 Nazko counts) and STUL (the 1976 Ocock Lake
  report; Kuzkwa River and Kazchek Creek): each looked for and read, its verdict revised or its gap recorded
- [ ] Place a Fraser-coded point on a segment with no `localcode` by its position on the river, and count the
  records that moves
- [ ] `research/coho_upper_fraser.md` revised: the eDNA records in the table, the checked records' verdicts, and what
  changes for each group in question
- [ ] File "#289's rerun on the 2026 lab results" as its own issue naming move 25 (it waits on the lab)

## Phase 8: Backlog and umbrella

- [ ] Under decision 1 (a): move 25's batches cell and batch 36's carry line in `planning/backlog.md` as "Decided at
  the gate" says; #309's body records batch 36 left unplaced; #289's and #285's bodies each name the split from move
  25; #287's body says its deliverable is the `coho_<topic>.md` files and has its boxes ticked
- [ ] Under decision 1 (b): the three issues' bodies ticked, and the follow-up issue Phase 7 filed named in #309's body
- [ ] The PR body closes #287 and #309 (and under 1 b, #289 and #285), outside any code span

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] `public_sweep.py` (`planning/archive/2026-10-issue-56-public-flip/`) clean on the branch's tree and commits
- [ ] Every committed log scrubbed of temp and home paths (`grep -nE '/tmp/|/private/|/Users/'` on the branch's new
  logs reads nothing)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: `0280` exits 0 with the new files in `QUOTED` and its evidence and registry logs `cmp`
equal to the committed ones (Phase 4); the meaning audit converges to a round with no finding and ends on a
statement-by-verdict list; `research_check.sh` reads `OK` for each new file; the store query log holds each
expectation before its result and its totals in the header. Under batch 36: the records script's assertions (2025 eDNA
counts, record count) hold and its log reruns byte-identical on the same inputs; `test-nuseds.R` passes where a `v2`
is built.
