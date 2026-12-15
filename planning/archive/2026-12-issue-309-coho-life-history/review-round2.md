# /code-check round 2 (branch, #309)

## Checklist read

- code-check-python.md: in full (the diff has no Python).
- code-check-r.md: index lines of all 136 headings; none read in full (the only R change is one vector in
  `QUOTED_DEFAULT`, unchanged since round 1, which read "Regenerated binaries churn git even when nothing changed").
- code-check-shell.md: 0 of 77 read in full; the diff has no shell.
- code-check-spatial.md: 0 of 101 read in full; the diff has no spatial code.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped).
- index, diff and changed files read from file.

What was checked against sources this round:

- The three read-and-not-quoted bullets of `research/coho_overwintering.md` that round 5 reworded, against the PDF
  texts. All three hold. Donas and Newman 2008 (PDF pp. 2-4): the four Waterfalls Creek sites "provide good
  overwintering habitat for coho" ("indicates"), Barren "suggests" the same, and Barren's habitat "had greatly improved
  from no overwintering habitat" in 06/07, "likely due to" dredging "coupled with extremely low water levels".
  COSEWIC 2002 (PDF p. 19): the pre-winter move into small tributaries and off-channel habitat, and complex habitat
  and slow water "both necessary" for overwinter survival, uncited there. Decker and Irvine 2013 (text lines 627-636)
  and Arbeider et al. 2020 (lines 2001-2012) repeat both, citing Peterson 1982 and Solazzi et al. 2000. Schweigert et
  al. 2017 (PDF pp. 38-39): the pre-winter move citing Peterson 1982, and Sumas Lake drained in 1924.
- The NEWS entry. The six file names are right. 245 quotes: the research log's coho rows are 47 + 44 + 43 + 37 + 37 +
  37. All 43 quoted citation keys are in the `coho` store's document list. The issue titles match: #285 (NuSEDS
  corrections), #287 (coho life history), #289 (our eDNA, upper Fraser records) and #309 (move 25). The
  "(development version)" heading follows the repo's earlier NEWS.
- Round 1's fixes:
  - The smolts gaps bullet holds against Swales and Levings p. 232 ("the main study pond"). No other interior smolt
    trap record is read: Donas and Saimoto 1999 only mention Toboggan Creek smolt enumeration projects.
  - `habitat_literature.md`'s new list holds.
  - A copy of `zotero.sqlite` (taken outside the repo and since deleted) confirms the not-held claims. The group
    library has no Brett 1952 (only Brett 1971), no Konecki item, and no 2002 item with Pess as first author (its two
    2002 Pess items are Roni et al. 2002).

## Findings

- **[severity: bug]** planning/active/task_plan.md:110-111, planning/active/progress.md:35 and #287's body (Plan,
  third box) — the record says round 1 had 120 findings ("five rounds (120, 41, 16, 3 and 3 findings)"). Round 1's own
  files list 130. `audit-round-1-a.md` opens "Statements read: 101 ...; findings: 44" and has 44 finding bullets (28
  for spawning, 16 for incubation); 1-b lists 47 and 1-c 39. The 120 traces to commit dca6bc20's "34 findings folded"
  for 1-a. Either ten of 1-a's findings were not folded, and the record should say which and why, or the count is
  wrong. Round 1 of `/code-check` repeated the number without checking it. Rounds 2 to 5 match their files (21+11+9,
  8+8, 3 plus one style note, 3).
  - **Rule:** none

- **[severity: bug]** planning/active/task_plan.md:113-114 (inside round 1's fix) — "the closing enumeration ...
  lists all 245 quotes ..., not each statement's verdict, which the round files hold". The round files do not hold
  each statement's verdict. The three round-1 files list only their findings (44, 47 and 39 bullets) beside a count
  of statements read (101, 106, 108), so the 185 statements with no finding are recorded only as a number. Only
  2-c, 3-b, 4 and 5 add a "Checked with no finding" list, and those lists are partial. The fix swapped one false
  record claim for another. Suggested: "...not each statement's verdict: the round files hold each round's findings
  and the number of statements it read".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** planning/active/findings.md:116-117 (inside round 1's fix) — "Pess et al. 2002, never searched,
  bears on none". A work that was never searched for, and that the library does not hold, has not been read, so
  nothing supports saying it bears on no topic. The Pess et al. 2002 on #284's gap list is most likely the Snohomish
  River paper relating coho spawner abundance to landscape and land use. That is my identification, not checked
  against a held item. That paper bears on where coho spawn, `coho_spawning.md`'s topic. #287's ticked Plan box says
  the missing works are listed under each file's gaps, and this is the one work from its own not-held list that no
  gaps section names. Suggested: name it in `coho_spawning.md`'s "Works not held" as not searched, or reword
  findings.md (and the box) to "not searched, so placed in no file's gaps".
  - **Rule:** none

- **[severity: fragile]** research/coho_{spawning,incubation,rearing,overwintering,smolts,interior_fraser}.md, the
  shared method paragraph (inside round 1's fix) — "every claim says where it was measured, BC first, or that the
  source does not say". This is still a universal claim, and it does not hold for every claim. At
  `coho_incubation.md:66`, "Hatch to emergence also turns on temperature, and less on oxygen:" (Sandercock p. 414, a
  review's general statement) names no place and does not say that the source names none. Suggested: "each claim that
  rests on a measurement says where it was made, BC first, or that the source does not say", or add the place clause
  at the exceptions.
  - **Rule:** none

- **[severity: fragile]** planning/active/progress.md:39-40 and planning/active/audit-enumeration.md:7-8, 17 —
  "one quote matching two PDF pages including its own". The gate's research log has two `several_pages` rows among
  the coho quotes: COSEWIC 2002 p. 6 (PDF 6;35) and Schweigert et al. p. iii (PDF 3;8). The enumeration names only
  COSEWIC's; Schweigert's is covered only by the roman-page note. The COSEWIC table row also has five cells under a
  four-column header (`| -29;0 | 0 | 0 |`).
  - **Rule:** none

## Triage (parent session)

All five fixed: round 1 of the meaning audit had 130 findings (44, 47, 39), corrected in the plan, progress, the
enumeration and #287's body; the plan says the round files hold findings and statement counts, not verdicts; Pess et
al. 2002 is said to be named in no gaps section, in findings.md and #287's body; the method sentence reads "every
measured claim says where, BC first, or that the source does not say"; the enumeration and progress name both
two-page matches, and the COSEWIC row has four cells. All five sat in text round 1's fixes wrote (round 3 corrected this triage's count of three).
