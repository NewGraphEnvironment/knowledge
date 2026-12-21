"""Apply the 2026-12-21 backlog pass (#476) to planning/backlog.md.

Usage: python3 planning/active/backlog_pass.py planning/backlog.md <out>
Each edit must match exactly once, or nothing is written. Umbrella cells #9061, #9062 and #9065
are stand-ins, replaced with the filed numbers at step 7.
"""
import sys, re
src, dst = sys.argv[1], sys.argv[2]
t = open(src, encoding="utf-8").read()

def rep(old, new, count=1):
    global t
    n = t.count(old)
    if n != count:
        sys.exit(f"REFUSE: {n} matches for: {old[:80]!r}")
    t = t.replace(old, new)

verified = """**Verified:** 2026-12-21 against 76 open issues · **Produced by:** a read of the eleven open issues the file did not
place (#459, #462, #463, #464, #467, #470, #471, #474, #475, and #63 and #148, whose remainders move 8's gate left for
this pass on 2026-12-20, as move 8's merged pull request, PR #473, records) and their comments (one, #462's claim); each
premise checked against `origin/main` 7f3f1c80 (`scripts/0280-literature-verify.R` reads `text` quotes from
`pdftotext`'s default output, counts an item as holding a PDF by its `storageHash` alone, and lists no
`research/thermal_requirements.md` in `QUOTED_DEFAULT`; `research/fdis_export.md` gives the pass range as 2–8;
`.tune_glm_fe()` leaves a within-group constant column to `.lm.fit()`'s pivoting, whose tolerance its rounding noise can pass; `R/tuning_report.R` writes "nothing on
this page is applied in link" on every page; `inst/method/baselines.csv` holds three `proposed` rows); the public
sweep's GitHub mode was not rerun (#463's count is of 2026-12-18); link's open work the retune waits on (its backlog
move for province-wide builds at its new tokens, listed as waiting there; searched `repo:NewGraphEnvironment/link
is:open province-wide`) and cred's on PDF text and Zotero's download states (none; searched
`repo:NewGraphEnvironment/cred is:open syncState` and `pdftotext`) · the research-file check, which flagged three
files, all carried: `research/field_gradient.md` by #329, `research/flow_requirements.md` by #467 (move 62) and
`research/grayling_rearing_tuned.md` by #427 (the tuning-pages track); no new research issue · the pass's own issue,
#476 · moves 61 to 65; batch 46, left in no live move at move 8's gate, becomes move 65 with the remainders of #63 and
#148, waiting on link's builds and the provenance track's #162; move 49 waits on move 65, the promotion it inherited from
move 8; #462 and #464 stay their tracks' members; seven of the eleven moves open before this pass are claimed by parked
plans, so no new issue joins one; no closures

How to use this file:"""
rep("\nHow to use this file:", "\n" + verified)

rows = """| - [ ] 60 | #466 | 75: the articles after move 27: the Bayesian-practice bibliography's `link` version, check values in the outcomes article (2 issues) | open | R | 27 | opus |
| - [ ] 61 | #9061 | 80: the evidence gate reads ranges across a line, files still to download and the thermal file (3 issues) | open | AD | — | opus |
| - [ ] 62 | #9062 | 81: `research/flow_requirements.md` consolidated, `research/fdis_export.md`'s pass range (2 issues) | open | AE | — | sonnet |
| - [ ] 63 | #474 | 82: the fixed-effects fit drops a constant column by tolerance (1 issue) | open | AF | — | opus |
| - [ ] 64 | #463 | 83: the public sweep's GitHub hits (1 issue) | open | AB | — | sonnet |
| - [ ] 65 | #9065 | 46: the retune on link's current builds, with the exception and rainbow trout remainders (4 issues; left unplaced at move 8's gate) | **waiting** on link's province-wide builds at its current tokens (its minimal bundle on wet's filled discharge and its full `default` build) and on the provenance track's #162 landing | E | — | fable then opus |"""
rep("| - [ ] 60 | #466 | 75: the articles after move 27: the Bayesian-practice bibliography's `link` version, check values in the outcomes article (2 issues) | open | R | 27 | opus |", rows)

rep("| - [ ] 49 | #414 | 68: one data bundle per key, a readiness test, example groups ranked from the data (1 issue) | open | E | 8, 27, 38, 44, 46 | fable then opus |",
    "| - [ ] 49 | #414 | 68: one data bundle per key, a readiness test, example groups ranked from the data (1 issue) | open | E | 8, 27, 38, 44, 46, 65 | fable then opus |")
rep("Move 8 waits on the\nowner's word and on link, so this move inherits those waits and may be among the last.",
    "Move 8 waits on the\nowner's word and on link, so this move inherits those waits and may be among the last; since the 2026-12-21 pass that promotion is move 65's, which this move waits on, since `scripts/0335-promote.R` reruns the chinook bundle script this move replaces.")
rep("#140 done in PR #283), speed", "#140 done in PR #283; #462 in flight, its pull request (PR #469) naming link 0.107.0 on the register's three `proposed` rows), speed")
rep("and move 44 waits on #429.", "and move 44 waits on #429. #464 (every page's status line says what link holds, from a source the generator can check) edits `R/tuning_report.R` and reruns every page, so it runs one at a time with the page members, after #462's pull request (which changes the chinook page only), and whichever of it and moves 44, 49 and 60 (each also editing `R/tuning_report.R`) merges second brings `main` in.")

# Order: batch 46's row, then new rows after 79
m = re.search(r"^\| 46 \| #177 \|.*$", t, re.M)
if not m: sys.exit("REFUSE: no batch 46 order row")
row46 = ("| 46 | #9065 | retunes on wet's discharge and link's full network, with the exception and rainbow trout remainders: "
         "#348, #349, #63, #148 (left unplaced at move 8's gate) | 4 | one candidate run or two, and whether #349's full-network "
         "run also reads wet's discharge; whether the published table moves to the full network; whether #219's "
         "`knowledge/fdis/v3` upload waits for this batch's evidence rebuild or goes up first from the published build; the "
         "near-a-river tie-break, put again on `research/exception_evidence.md`'s numbers before the promotion | — | each is "
         "a full regrade and a promotion: one evidence build carries #148's read, and one promotion carries #63's columns and "
         "both retunes' owed list |")
t = t[:m.start()] + row46 + t[m.end():]
m = re.search(r"^\| 79 \| #1 \|.*$", t, re.M)
if not m: sys.exit("REFUSE: no batch 79 order row")
neworder = """
| 80 | #9061 | the evidence gate reads ranges across a line, files still to download and the thermal file: #475, #471, #459 | 3 | — | likely | one `0280` run, its logs committed; #475's count reads every `text` row once |
| 81 | #9062 | `research/flow_requirements.md` consolidated, `research/fdis_export.md`'s pass range: #467, #470 | 2 | — | likely | one sonnet session over two research files no open move edits |
| 82 | #474 | the fixed-effects fit drops a constant column by tolerance: #474 | 1 | — | likely | one `DEV=1 0320` run shows no pick or score moves; best landed before the retune's runs |
| 83 | #463 | the public sweep's GitHub hits: #463 | 1 | for each real hit, an edit with its older revisions deleted in the web UI by the owner, or the item recreated and the original deleted | — | one run of the sweep's GitHub mode, read hit by hit |"""
t = t[:m.end()] + neworder + t[m.end():]

# batch 46 section
rep("""They join this move because each is a full regrade and a promotion, which
batches 13 and 23 ride: one regrade and one promotion carry all three.""", """They share one move because each is a full regrade and a promotion (batches 13 and 23, which
rode with them, merged in move 8).""")
rep("""so the move opens,
after moves 13 and 27, and the promotion""", """so the move opens
once its waits are met, and the promotion""")
rep("is merged and not yet uploaded, which changes", "has been live in the bucket since 2026-12-15, which changes")
rep("""now mean the move that will carry
#348 and #349""", """now mean move 65, which carries
#348 and #349""")
rep("- [ ] Carried by move 8, #177; not done there: left unplaced at its gate (2026-12-20), which the next `/backlog-sweep` places",
    "- [ ] Carried by move 65, #9065")
rep("""which no link bundle does yet (the 2026-12-11 comment on #348), and the move's
state names that too;""", """which link merged on 2026-12-15 (`default_minimal_mad`, on `default_mad`'s method table, every group on MAD, the
owner's choice at link's plan gate of 2026-12-14) and has not yet run province-wide, and the move's state names that too;""")
rep("""Gate: which method table #348's retune reads, since the fill reaches only the groups whose classification reads
discharge: `default`'s (every group on channel width) or `default_tuned`'s (every group on MAD); one candidate run or two,""",
    """Gate (the method table is settled, above): one candidate run or two,""")
old_touch = """network once #349's picks are in; whether #219's `knowledge/fdis/v3` upload waits for this batch's evidence rebuild, one of #219's two routes, or goes up first from the published build: every published threshold row names `knowledge/fdis/v3` as its evidence.

**Touches:** `R/link_flow.R`,"""
new_touch = """network once #349's picks are in; whether #219's `knowledge/fdis/v3` upload waits for this batch's evidence rebuild, one of #219's two routes, or goes up first from the published build: every published threshold row names `knowledge/fdis/v3` as its evidence.

Left unplaced at move 8's gate (2026-12-20); the 2026-12-21 pass places it as move 65 and adds the two remainders that
gate left, which travel with the retune's evidence build and promotion. #63: the thresholds table's `exception_evidence`
columns, which only a promotion may add (a new published version, and `inst/receipt/thresholds.yaml`'s statement that
every value is a pick or a count revised), and the per-species reading of the near-a-river exception on the retune's
run, chinook, coho, steelhead and bull trout first, with the tie-break (decision 2 of move 8's gate) put to the owner
again on `research/exception_evidence.md`'s numbers before the promotion. #148: on the retune's evidence build, the first
that carries rainbow trout and kokanee since link models them again, read which visits count as rainbow trout and which
as steelhead, and kokanee likewise, before a rule for either is published. The owed list both retune issues carry (move
8's cargo: link and fresh installed at the build's versions, the provenance track's #162 landed before the runs, the new
summary columns, the bundles, pages and parameter-set tables rebuilt, the archive row, and the exception and
Bayesian-practice records remeasured) is this move's checklist. It waits on link's province-wide builds at its current
tokens, which link's backlog lists as waiting (searched `repo:NewGraphEnvironment/link is:open province-wide`), and on
the provenance track's #162; move 63 (#474) is best landed before its runs, so the regrade runs on settled code (an
order of preference: #474 expects no score to move). Members: #348, #349, #63, #148.

**Touches:** `R/link_flow.R`,"""
rep(old_touch, new_touch)
rep("""`inst/method/settings.csv`, `research/tuning/`

### 47.""", """`inst/method/settings.csv`, `research/tuning/`, `R/thresholds_table.R`, `inst/receipt/thresholds.yaml`,
`research/exception_evidence.md`, `research/bayesian_alignment.md`, `vignettes/tuning-bayesian-practice.Rmd`,
`tests/testthat/test-tune_repick.R`, `tests/testthat/test-vignette-data.R`, `tests/testthat/test-thresholds_table.R`,
`vignettes/tuning-chinook-rearing.Rmd`, `vignettes/tuning-method.Rmd`, `vignettes/tuning-outcomes.Rmd`,
`vignettes/tuning-stream-splits.Rmd`, `README.md`, `research/habitat_thresholds_tuned.md`,
`research/rainbow_rearing_tuned.md`

### 47.""")

sections = """
### 80. The evidence gate reads ranges across a line, files still to download and the thermal file

- [ ] Carried by move 61, #9061

#475 (filed 2026-12-20 while planning move 55): `0280` reads a `text` quote against `pdftotext`'s default output, which
drops a hyphen at a line's end and joins what follows, so Bradford and Heinonen 2008's "3-" and "6%" read as "36%", the
joined number behind #442; count first how many rows quote or note a number found only in the default output, reading
each against its page, then keep a line-end hyphen that sits between two digits, with a test page that breaks a range
across a line. #471 (filed 2026-12-19): `0280` counts an item as holding a PDF only where an attachment row carries a
`storageHash`, so a row synced from another machine's upload, its file not yet arrived, reads as a failed upload's stub,
and the gate passes an abstract-only row it should refuse; read such a row as `R/zot_check_files.R` does, a stub only at
`syncState` 0 or 2, and change the comment above `pdf_items`. #459 (filed 2026-12-18 from move 51): add
`research/thermal_requirements.md` to `QUOTED_DEFAULT`. The shared cost is one full `0280` run, its logs committed.
Move 55 edits the same script (a research-only mode) and move 60 runs it; neither needs this move's code, so this move
starts now, and whichever merges second brings `main` in; move 55's plan compares its full `0280` run with the
2026-12-15 logs, so whichever of the two lands second compares with the logs on `main` then. The testable helper goes
in a file under `R/`, since a test cannot reach a function defined only in the script. A row #475's count finds wrong is corrected against its PDF;
data row 1027's note stays move 55's. The instructions file's lines on the gate's PDF text change with it, named here in
words. Members: #475, #471, #459.

**Touches:** `scripts/0280-literature-verify.R`, a new `R/literature_verify.R`, a new
`tests/testthat/test-literature_verify.R`, `data/literature_evidence.csv`, and, named here in words, a test page that
breaks a range across a line

### 81. `research/flow_requirements.md` consolidated, `research/fdis_export.md`'s pass range

- [ ] Carried by move 62, #9062

#467 (filed 2026-12-19 by the 2026-12-18 pass's research-file check): `research/flow_requirements.md` holds 3,026 prose
words, over the research-file limit since move 26's pointers to the gauge table (PR #450); consolidate it, revising each
statement in place, deleting what a later finding superseded and keeping each measurement's date and issues on its
header line. #470 (filed 2026-12-19): `research/fdis_export.md` gives the FDIS export's multi-pass visits as 2 to 8
passes, while 53 visits have more, up to 24, since a pass is one method × haul row; change the range and the weight, and
add the sentence the issue gives, paid for by a cut in the same file, which stands at 2,980 prose words against the
3,000 limit. One sonnet session and one pull request serve both; no open move edits either file,
though move 58's plan reads the flow needs (#448), and the gradient track's #322 and the single #277 add to
`research/fdis_export.md` after this. The flow file's row of the research README says what it covers today, a line
edit named here in words. Members: #467, #470.

**Touches:** `research/flow_requirements.md`, `research/fdis_export.md`

### 82. The fixed-effects fit drops a constant column by tolerance

- [ ] Carried by move 63, #474

#474 (filed 2026-12-20 from move 8, measuring #203's fallback guard): `.tune_glm_fe()` leaves a column constant within groups to
`.lm.fit()`'s pivoting, which drops it only where its projection is zero to the tolerance, as it is for dyadic values;
otherwise the column is kept with a coefficient of rounding noise, and the dense fit's fallback is not taken. Compare the projected column's norm with the
original's (a relative tolerance), with a test on a non-dyadic per-group constant, and check on a `DEV=1 0320` run that
no key's pick or score moves. It is best landed before the retune's runs (move 65), so the regrade runs on settled code. The move is its own
umbrella: one issue, no umbrella filed. Members: #474.

**Touches:** `R/tune_score.R`, `tests/testthat/test-tune_score.R`

### 83. The public sweep's GitHub hits

- [ ] Carried by move 64, #463

#463 (filed 2026-12-18): the public sweep's GitHub mode exits 1 on older issue and pull request text, its real hits (a
private repository, a report repository's project name, the report template's name, a machine name) among 15 false
positives, every one naming the backlog sweep's own branch, which the project-name pattern matches. Read each real hit
against the instructions file's rule; tighten the pattern, or allow the branch name in GitHub text. Gate: for each real
hit, whether the body is edited and its older revisions deleted in the web UI (the owner's hand, since the API cannot),
or the item recreated and the original deleted; both change public text, and a deletion cannot be undone; a recreated open issue the backlog places (one hit is an open
member of move 11) is renumbered in this file too. Move 48
triaged the tree's hits (PR #434); this is the GitHub half. The move is its own umbrella: one issue, no umbrella filed.
Members: #463.

**Touches:** `data-raw/public_sweep.py`

"""
rep("\n\n## Singles\n", "\n" + sections + "\n## Singles\n")
open(dst, "w", encoding="utf-8").write(t)
print("DRAFT written")
