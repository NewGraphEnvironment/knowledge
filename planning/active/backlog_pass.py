"""Apply the 2026-12-22 backlog pass (#507) to planning/backlog.md.

Usage: python3 planning/active/backlog_pass.py planning/backlog.md <out>
Each edit must match exactly once, or nothing is written. Umbrella cells #9066, #9067 and #9069
are stand-ins, replaced with the filed numbers at step 7.
"""
import re
import sys

src, dst = sys.argv[1], sys.argv[2]
t = open(src, encoding="utf-8").read()


def rep(old, new):
    global t
    n = t.count(old)
    if n != 1:
        sys.exit(f"REFUSE: {n} matches for: {old[:80]!r}")
    t = t.replace(old, new)


def after_row(pattern, new):
    """Insert new lines after the one table row the pattern matches (its state cell may have moved)."""
    global t
    m = re.findall(pattern, t, re.M)
    if len(m) != 1:
        sys.exit(f"REFUSE: {len(m)} rows match {pattern!r}")
    t = t.replace(m[0], m[0] + "\n" + new)


rep("\nHow to use this file:", """
**Verified:** 2026-12-22 against 83 open issues · **Produced by:** a read of the fifteen open issues the file did not
place (#477, #482, #483, #484, #486, #487, #492, #493, #495, #496, #498, #499, #500, #505, #506) and their comments
(none); each premise checked against `origin/main` 57105278 (`NUMBER_WORDS` in `scripts/0280-literature-verify.R` starts
at one; the two PDF tests of `tests/testthat/test-literature_verify.R` skip where `pdftotext` is missing;
`base_attachment_path()` returns the first profile a glob gives; `R/tune_score.R` hands its workers a function whose
namespace is the installed package's; `scripts/README.md` has no bullet for `data-raw/window_low_flow.R`; the group
library's Hooft 2015 title is in sentence case; the articles print whole-sentence habitat definitions in their tables);
a count of the central library's records from a snapshot of `zotero.sqlite` (2,580 titled records: 22 DOIs on more than
one record, 82 title-and-year pairs on more than one, some of them different works) · the six pull requests, one
per move open before this pass and not waiting (moves 54, 55, 60, 62, 63 and 64), so no new issue joins one of them ·
link's open work the retune waits on (still waiting there; searched `repo:NewGraphEnvironment/link is:open
province-wide`), link's on the coho range (none; searched `repo:NewGraphEnvironment/link is:open coho`) and chef's on
pkgdown articles (none; searched `repo:NewGraphEnvironment/chef is:open pkgdown`) · the research-file check, which
flagged three files, all carried: `research/field_gradient.md` by #329, `research/flow_requirements.md` by #467 (move
62) and `research/grayling_rearing_tuned.md` by #427 (the tuning-pages track); no new research issue · the pass's own
issue, #507 · moves 66 to 71; the single #277 joins move 69; #505 is a single, waiting on the lab; move 65 waits on
moves 68 and 69 as well; move 69 waits on #219's `knowledge/fdis/v3` upload, which the owner put first
(2026-12-22); #64 and #90, read ask by ask, stay open while #398, #414 and #426 to #429 carry what is left
of them; no closures · at the go (re-listed 2026-12-23, 78 open), six of the 83 had closed since the report (moves 54
and 60 merged, in PRs #508 and #480), and #509, filed since, is left for the next pass

How to use this file:""")

after_row(r"^\| - \[[ x]\] 65 \| #491 \|.*$", """\
| - [ ] 66 | #9066 | 84: the evidence gate's number words, replaced PDFs and CI tests, with the evidence rows and notes one run checks (5 issues) | open | AD | 55 | opus |
| - [ ] 67 | #9067 | 85, 86: the central Zotero library: one wrong document, items to file, a title and a profile lookup; duplicate records merged (5 issues) | open | W | — | opus |
| - [ ] 68 | #496 | 87: the scorer's parallel workers run the checkout's code (1 issue) | open | AF | — | opus |
| - [ ] 69 | #9069 | 88: FDIS hauls entered once per species, and unidentified-fish codes that hide brook trout and mountain whitefish (2 issues) | **waiting** on #219's `knowledge/fdis/v3` upload, which goes up first from the published build (the owner, 2026-12-22) and which #301's build runs | Y | — | opus |
| - [ ] 70 | #500 | 89: short habitat definitions in the article tables, through chef (1 issue) | open | R | 60 | opus |
| - [ ] 71 | #506 | 90: the rule for adding a watershed group to link's coho range (1 issue) | open | P | 54 | opus |""")

rep("and on the provenance track's #162 landing | E | — | fable then opus |",
    "and on the provenance track's #162 landing | E | 68, 69 | fable then opus |")

after_row(r"^\| 83 \| #463 \|.*$", """\
| 84 | #9066 | the evidence gate's number words, replaced PDFs and CI tests, with the evidence rows and notes one run checks: #486, #498, #492, #493, #487 | 5 | — | likely | one full `0280` run, its logs committed, serves the gate's changes and every row read against its PDF |
| 85 | #9067 | the central Zotero library's wrong document, unfiled items, lower-case title and profile lookup: #477, #483, #484, #495 | 4 | none of the work's own; a person present for the live library writes and each store push, as batch 73 had | — | one sitting of group-library writes, one triage rerun and one push per store |
| 86 | #9067 | duplicate central records merged: #482 | 1 | which duplicates are merged: only those a cited key, a store or the triage meets, or every pair a reviewed list confirms; a person present, as batch 85 | — | the same triage rerun and store pushes as batch 85 |
| 87 | #496 | the scorer's parallel workers run the checkout's code: #496 | 1 | if a published run's installed version cannot be shown to hold the code it was meant to run: rescore it, or leave it to move 65 | — | met again while proving #474; the retune's scoring runs on these workers |
| 88 | #9069 | FDIS hauls entered once per species, unidentified-fish codes: #499, #277 | 2 | whether a haul entered once per species has its effort counted once, and whether its rows become one pass; whether "could be anything" blocks every fish species or a list; whether brook trout joins group `char`, which would also count it as char in the evidence tables; whether the bull trout rule holds for Dolly Varden too | — | both change what the evidence build reads, so one build carries both, and both are stated in `research/fdis_export.md` |
| 89 | #500 | short habitat definitions in the article tables, through chef: #500 | 1 | — | likely | the two articles that print the wide tables, after move 60's edits to one of them |
| 90 | #506 | the rule for adding a watershed group to link's coho range: #506 | 1 | which of the issue's three options, and whether the rule holds for upper Fraser coho only or for every species and group; whether the Willow is decided now or after the 2026 eDNA (#505) | — | the records it decides on are move 54's |""")

# tracks: what has landed since the last pass
rep("#462 in flight, its pull request (PR #469) naming link 0.107.0 on the register's three `proposed` rows)",
    "#462 done in PR #469, link 0.107.0 named on the register's three `proposed` rows)")
rep("after #462's pull request (which changes the chinook page only), and whichever",
    "#462's pull request (PR #469) having merged, and whichever")

# batch 46: two more moves its evidence build and runs carry
rep("(an\norder of preference: #474 expects no score to move). Members: #348, #349, #63, #148.",
    "(an\norder of preference: #474 expects no score to move). Two moves of the 2026-12-22 pass come before its runs: move 68\n"
    "(#496), so the parallel scoring runs the code of the checkout, and move 69 (#499, #277), whose changes to the FDIS\n"
    "effort and to the species-code table alter the evidence recipe, so this batch's evidence build carries them: it reads\n"
    "the corrected site table move 69 leaves, never the archived one, and its ledger's md5 for that table says so.\n"
    "Members: #348, #349, #63, #148.")

# batch 81's pointer to a single that now has a move
rep("and the gradient track's #322 and the single #277 add to\n`research/fdis_export.md` after this.",
    "and the gradient track's #322 and move 69 (#277, #499) add to\n`research/fdis_export.md` after this.")

rep("\n\n## Singles\n", """
### 84. The evidence gate's number words, replaced PDFs and CI tests, with the rows one run checks

- [ ] Carried by move 66, #9066

#486 (filed 2026-12-21 from move 60): `0280`'s number words start at one, so a quote that writes "zero to two percent"
cannot verify a 0; add zero, after checking that none of the 13 rows whose quote holds the word then verifies a 0 it
does not mean (none has a 0 for its value, read 2026-12-22, so the logs before and after are the proof). #498 (filed 2026-12-22 from move 61): a `text` or `ocr` row whose PDF was replaced on another machine
verifies against the old file with no sign, and one whose file has not arrived reads as an item with no PDF; say both,
as `R/zot_check_files.R` does for a store build; run the two PDF tests in CI, where `pdftotext` is missing (the
shared check workflow this repo calls sends a package that needs a system library to a workflow of its own, so the change
is here); and settle the seven quotes
that carry two words run together. #492 (filed 2026-12-21 from move 55): eleven coho and chinook temperature rows relay
Brett 1952 or Konecki et al. 1995 through reviews; read each against the original, now held (Konecki as its abstract),
and append a row where the relay says something else. #493 (same source): `research/coho_spawning.md` gives the Big
Qualicum return as a review's "September/October", where the study has half the run in by late October and its end in
late December; the file stands at 2,996 of 3,000 prose words, so what is added is paid for by a cut. #487 (filed
2026-12-21 from move 58): the notes of data rows 865 and 866 do not say that the source's count of years at or under
1.1 m³/s differs from the gauge record's; with two small documentation gaps, the public sweep's modes and their cost,
and the run order's missing bullet for `data-raw/window_low_flow.R`. The shared cost is one full `0280` run after every
row and rule has changed, its logs committed. It waits on move 55, whose pull request (PR #504) adds the research-only
mode #493 runs. Move 64 edits the public sweep: a shared file, so whichever merges second brings `main` in. The instructions file's lines on the sweep are
named here in words. Members: #486, #498, #492, #493, #487.

**Touches:** `scripts/0280-literature-verify.R`, `R/literature_verify.R`, `tests/testthat/test-literature_verify.R`,
`data/literature_evidence.csv`, `research/coho_spawning.md`, `research/thermal_requirements.md`,
`data-raw/public_sweep.py`, `scripts/README.md`, `.github/workflows/R-CMD-check.yaml`

### 85. The central Zotero library: a wrong document, items to file, a title and a profile lookup

- [ ] Carried by move 67, #9067

#477 (filed 2026-12-21 from move 28): the central record of the 1999 Missinka River inventory holds another document of
the same project, an unnamed lake's inventory; split that file onto its own record, put the report on its record from
the personal library, and update and push `peace`. #483 (same source): the personal library's fish passage methods and
monitoring items have central copies outside the collections of their subject, and one chinook recovery document sits in
the parent collection; file each, then update and push `habitat_modelling`. #484 (same source): `base_attachment_path()`
reads whichever Zotero profile a glob returns first; read the one Zotero marks as default, or refuse where two disagree.
#495 (filed 2026-12-21 from move 59): the Hooft 2015 title is stored with its place names in lower case, so the
planning-method article prints them so; correct the item against its title page and rewrite that article's bibliography
alone. The shared cost is one sitting of writes to the group library: both batches' writes first,
then one sync, one rerun of the library triage and one push per store, `peace` and `habitat_modelling` alone if batch 86
is split off. Gate: none of the work's own; a person present for the live writes and each push, as batch 73 had.
Members: #477, #483, #484, #495.

**Touches:** `data/zotero_attachment_verdicts.csv`, `data/zotero_library_merges.csv`, `data/zotero_library_triage.csv`,
`data/peace_members.csv`, `scripts/0270-habitat-collection-build.py`, `vignettes/planning-method.bib`,
`research/zotero_libraries.md`

### 86. Duplicate central Zotero records merged

- [ ] Carried by move 67, #9067

#482 (filed 2026-12-21 from move 28): the central library holds more than one record of the same work in many places, so
a citation key can name the record without the PDF. Counted for this pass (2026-12-22): 22 DOIs and 82 title-and-year
pairs sit on more than one record, the two lists overlapping and some pairs being different works. List them, keep the
record that carries the cited key and the file, search the organisation's repositories for both keys before either is
trashed, merge, then rerun the triage and update each store that held a trashed key, with that key's row in its members
list. Its library writes come before batch 85's sync, so one triage rerun and one push per store serve both. If the confirmed list is more than one pull request's work, the plan carries the first
piece and files the rest. Gate: whether only the duplicates a cited key, a store or the triage meets are merged, or
every pair the reviewed list confirms; a person present, as batch 85. Members: #482.

**Touches:** `data/zotero_attachment_verdicts.csv`, `data/zotero_library_triage.csv`, `data/zotero_key_map.csv`,
`research/zotero_libraries.md`, and, named here in words, the members list of each store that held a trashed key

### 87. The scorer's parallel workers run the checkout's code

- [ ] Carried by move 68, #496

#496 (filed 2026-12-22 while planning move 63): `.tune_score_wsg()`'s socket workers resolve the scorer's
helper functions from the installed package, not the checkout, so a parallel run from a branch can mix the two versions
and reports no difference; move 63 had to install its branch into a library of its own to prove #474. Make the workers run
the loaded code, or stop when the two differ, with a test that fails on the present code; read the other clusters the
issue names for the same thing; and say which past checks relied on one, rerunning any whose installed version cannot be
shown to hold the code it tested. Those clusters are read, and edited
only if one fails; the published run was itself scored on 14 workers, so it is one of the runs to account for. An edit
above a line `research/bayesian_alignment.md` cites moves that citation, which its check refuses. Move 63 edits the same three files (PR #502): whichever merges second brings `main` in.
The retune (move 65) waits on this move, since its scoring runs on these workers. Gate: if
a published run's installed version cannot be shown, whether it is rescored or left to move 65. The move is its own
umbrella: one issue, no umbrella filed. Members: #496.

**Touches:** `R/tune_score.R`, `tests/testthat/test-tune_score.R`, `research/bayesian_alignment.md`,
`data-raw/tune_score_nested_check.R`

### 88. FDIS hauls entered once per species, and unidentified-fish codes

- [ ] Carried by move 69, #9069

#499 (filed 2026-12-22 from move 62): 67 visits hold rows that share a method and a fishing time and carry one species
each, which reads as one haul entered once per species, so their summed fishing time (by 65,890 s of 33,044,725,
0.2 %) and fished area may be too high. Area is what the tuning reads: measured for this pass, it repeats on the same rows
in 59 of the 67 visits, about 0.1 % of all area fished. Read the 67, decide whether they are one haul, and if so how the load and `knw_fdis_passes()` treat them. #277
(a single until this pass, its order now met, moves 29, 32, 38, 43 and 52 having merged): an unidentified-fish code
blocks an absence only for the species knowledge tunes, so a catch of "fish" counts as an absence of brook trout or
mountain whitefish. Both change what the evidence build reads and both are stated in `research/fdis_export.md`, so one
build, move 65's, carries both, and that move waits on this one. As #277 is proposed it moves no tuned score; brook trout
joining `char` would. A visit's effort and the species it blocks sit in the placed site table, which a full rerun of the
load does not reproduce (the provenance track's #246), so the plan says how a change reaches that table without moving a
placement, and where the corrected table is kept for move 65. The methodology bundle pins the species-code table's md5, and its script refuses any
site table but the published build's, so the bundle is rebuilt with the published site table in place, before a corrected one takes
that path. It waits on #219's `knowledge/fdis/v3` upload, which the
owner put first, from the published build (2026-12-22): that build reruns the load's pass tables beside the restored site
table, so a change merged before it would publish old effort beside new passes with no check to catch it. The gradient track's #322 adds to that research file: whichever merges second
brings `main` in. Gate: whether such a haul's effort is counted
once, and whether its rows become one pass or stay as they are; whether "could be anything" blocks every fish species or a list; whether brook trout joins group `char`, which
would hide bull trout absences and count brook trout as char in the FDIS and workbook evidence tables; whether the bull
trout rule holds for Dolly Varden too. Members: #499, #277.

**Touches:** `scripts/0230-fdis-load.R`, `R/fdis_passes.R`, `tests/testthat/test-fdis_passes.R`,
`data/fdis_species_codes.csv`, `R/fdis_species.R`, `tests/testthat/test-fdis_species.R`, `research/fdis_export.md`,
`inst/vignette-data/method.rds`, and, if brook trout joins `char`, `data/fdis_evidence.csv`, `data/fdis_maturity_check.csv`, `data/fdis_summary_ch_bt.csv` and
`data/fiss_evidence.csv`

### 89. Short habitat definitions in the article tables, through chef

- [ ] Carried by move 70, #500

#500 (filed 2026-12-22): the outcomes article's results table and the methodology article's table of picks print each
habitat definition as a sentence in a narrow column, so a row runs to many lines; give the tables a short form with a
line saying how to read it, build them with chef's `chf_kable()` and a minimum width on the definition columns, and the
methodology article's settings table with `chf_lt()` so a reader can filter it, each page looked at in desktop and phone
width. chef's tables were built for bookdown reports, so check them in a pkgdown article first; anything chef lacks is
an issue there. chef becomes a suggested package, installed from GitHub. The other articles' tables are left as they
are. It followed move 60, whose pull request (PR #480, merged 2026-12-22) edited the outcomes article. Move 65 edits both articles' inline checks: whichever merges second brings `main` in.
The move is its own umbrella: one issue, no umbrella filed. Members: #500.

**Touches:** `vignettes/tuning-outcomes.Rmd`, `vignettes/tuning-method.Rmd`, `DESCRIPTION`

### 90. The rule for adding a watershed group to link's coho range

- [ ] Carried by move 71, #506

#506 (filed 2026-12-22, split from #289 in move 54): link models coho in the Bowron and Willow groups on a doubtful
entry and a compilation, and leaves out the Nazko and Francois Lake groups, where surveys recorded coho. Put the issue's
three options to the owner, say whether the rule holds beyond upper Fraser coho, write the rule into
`research/coho_upper_fraser.md`, and propose the change to link's `default` presence table in link. The records are
judged in move 54's pull request (PR #508, merged 2026-12-23), so it followed that move. None of the 2026 eDNA samples (#505) lies in the
BOWR, NAZR, FRAN or STUL groups; nothing is recorded for WILL, CHES or STUR, so a 2026 result could bear on those. Three
of the 2025 samples lie in WILL, all untested. After a range change, the coho rearing pick report goes to
the owner before any retune; that is filed when reached. The move is its own umbrella: one issue, no umbrella filed.
Gate: which option, the rule's scope, and whether the Willow is decided now or after #505. Members: #506.

**Touches:** `research/coho_upper_fraser.md`

### Singles, tracks and closures, 2026-12-22

- #505: rerun the upper Fraser coho records with the 2026 eDNA results; waits on the lab's results with the
  amplification control reported for each well; it reruns the script and write-up of move 54, merged in PR #508
  (model: opus)

## Singles
""")

# older Touches lines, widened to what their open pull requests edit
rep("**Touches:** `research/flow_requirements.md`, `research/fdis_export.md`\n",
    "**Touches:** `research/flow_requirements.md`, `research/fdis_export.md`, `scripts/0230-fdis-load.R`\n")
rep("**Touches:** `R/tune_score.R`, `tests/testthat/test-tune_score.R`\n",
    "**Touches:** `R/tune_score.R`, `tests/testthat/test-tune_score.R`, `research/bayesian_alignment.md`,\n"
    "`vignettes/tuning-bayesian-practice.Rmd`\n")

# #277 leaves the singles for batch 88
m = re.findall(r"^- #277: the code table's.*?(?=^- #)", t, re.M | re.S)
if len(m) != 1:
    sys.exit(f"REFUSE: {len(m)} singles bullets for #277")
t = t.replace(m[0], "")

# closed between the report and the go (2026-12-23)
t = t.rstrip("\n") + """
- #285, #289: closed since the 2026-12-22 report, done in PR #508 (move 54)
- #453: closed since the 2026-12-22 report, move 54's umbrella, done in PR #508
- #454, #455: closed since the 2026-12-22 report, done in PR #480 (move 60)
- #466: closed since the 2026-12-22 report, move 60's umbrella, done in PR #480
"""

open(dst, "w", encoding="utf-8").write(t)
print("WROTE", dst)
