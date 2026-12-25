Round 3 of the branch review, sentences 1 to 77 (`planning/backlog.md`). The other range is in `review-round3b.md`.

## Checklist read

- code-check-python.md: in full (9 headings).
- code-check.md: the prose of all 14 headings under Mechanisms (table rows skipped), and "Documentation Staleness"; 24 headings not read.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "A failed `git fetch` leaves the comparison you make next reading stale refs" (the last two paragraphs of its evidence not read), "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`"; 74 not read.
- code-check-r.md: none of 138 read; the diff holds no R.
- code-check-spatial.md: none of 103 read; the diff holds no spatial code.

This round's prepared folder was incomplete: its index was empty, and code-check.md and the R, shell and spatial files were
missing. The index and those files were read from round 2's folder, which matches round 1's byte for byte on the index and
code-check.md; the python file is this round's.

index, diff and changed files read from file (the index from round 2's folder)

## Findings

- **[severity: bug]** planning/backlog.md:2149 and 2153 (the same text in planning/active/backlog_pass.py:95 and 99, planning/active/task_plan.md:155-156, and #529's gate paragraph) — "the rest wait on documents outside this repository", and the gate's reason for closing #482, "what they wait on is outside this repository", are not true of all the groups left. `data/zotero_duplicate_groups.csv` gives the reason as "our reports **or this repository's** evidence and research", and `research/zotero_libraries.md:147` says the same. In two of the ten groups the only documents citing one of the two cited copies are in this repository, so changing the key here would settle the group with no outside document touched:
  - `9CKC9KTU;GGQI5PI7;PJKEP8P6`: `PJKEP8P6`'s key is cited by `vignettes/planning-method.Rmd:116` and `research/kokanee_sockeye.md:53`, and by no other repository; reports elsewhere cite `9CKC9KTU`'s. All three records hold the same PDF, byte for byte.
  - `DSV49VIG;JQ79N33U;YYK6JRBL`: `DSV49VIG`'s key is cited by `research/coho_rearing.md`, `coho_smolts.md` and `coho_overwintering.md`, and by no other repository; reports elsewhere cite `YYK6JRBL`'s.

  Three more of the 13 wait on no document at all: two hold different EcoCat report ids and one holds a note. A plan that takes the recommendation would close #482 believing nothing here can move those groups. Those two are also groups #521 already works in, for `GGQI5PI7` and `JQ79N33U`. "No other repository" is from a code search of the organisation, which reads default branches only. This is the round's mechanism again, one clause after the text rounds 1 and 2 changed; round 1 recorded the sentence as holding because this repository cites at most one key of each group, which shows an outside document cites the other, not that the group must wait on it. Suggested wording: "of the other groups, two can be settled by changing the key this repository cites (`PJKEP8P6`'s and `DSV49VIG`'s), the rest of the ten wait on documents in other repositories, and three stay for their report ids or a note", with the gate's reason cut to match.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/backlog.md:531 (the same text in planning/active/backlog_pass.py:65) — batch 92's gate reads "a person present for the live library writes and any store push, as batch 86 had". Batch 86 did not have one. Its row asked the question, and the owner answered it at #511's plan gate: "At the keyboard for the live library changes and the store uploads: (b) no, go ahead unattended" (the archived #511 `task_plan.md`, decision 3; its Phase 3 heading and its push task both read "decision 3: unattended"). The next plan would put the question to the owner with a precedent that is the opposite of what was decided, or hold the writes for someone to be there. Say that batch 86 ran unattended by the owner's answer, and ask whether that holds here.
  - **Rule:** code-check.md "Documentation Staleness"

## Enumeration

| n | verdict | source read |
|---|---|---|
| 1 | holds | open issues re-listed: 60, less #529, #530 and #531 filed since, is the 57 of the frozen set |
| 2 | holds | `data-raw/zotero_duplicate_groups.py` rerun: 83 groups of 178, 16 in scope and settled; `--detail` recounted: 67 groups of 141 with no verdict; #521 counts 67; the four issues have no comments |
| 3 | holds | `data/segment_low_flow_run.csv` (tree built 2026-12-04T22:59:28Z); the live catchment manifest (built 2026-12-25T08:20:51Z); wet v0.15.0 and link v0.116.0 release text, both published 2026-12-25 |
| 4 | holds | #482 body (three ticked tasks, 13 left); PR #522 body, "stays open for the 13 groups left unmerged" |
| 5 | holds | #429, #162 open; link's move 17 waiting in link's own backlog; moves 68, 69 ticked; move 11's row; the database whose `fresh_default_minimal` is run `20261102_203300-60ab009d` returns NULL for `discharge.wet_load` |
| 6 | holds | open pull requests: 0; the move-order parser lists no claimed move |
| 7 | holds | the named search rerun: wet#374 and its move wet#379 are the two on the subject; the other two hits (#214, #67) are not |
| 8 | holds | the research-file check rerun: six files flagged; #329 and #426 to #428 open with those titles |
| 9 | holds | the same run: `research/fdis_export.md` 3,472 words, flagged for words; #429 is westslope cutthroat; #530 is the issue filed |
| 10 | holds | #528, open |
| 11 | holds | planning/backlog.md Moves table, rows 73 and 74 |
| 12 | holds | the row of move 65; #491 members table; no closure in the pass |
| 13 | holds | #491 (five members, the same waits); link's backlog move 17; #162 open; moves 68 and 69 done |
| 14 | holds | #529 (two members); the parser reads it open, lane W, free |
| 15 | holds | #527; the parser reads it open, lane AG, free |
| 16 | holds | #491, "Batch 46" |
| 17 | holds | #491 members table (five) and its gate; batch 46's section |
| 18 | holds | #529; #482 body |
| 19 | wrong | the archived plan of #511 (`task_plan.md`, "Decided by the owner", decision 3; Phase 3 and the push task): batch 86 ran unattended. Finding 2 |
| 20 | holds | #527 |
| 21 | holds | `data/segment_low_flow_run.csv` against the live manifest; the last run took 23 s (its log's start and finish) |
| 22 | holds | #520; link v0.116.0 release text and link#669; `CLAUDE.md` on `0310` reading the installed link's `default` presence table; #520's fold table (92 to 93 groups, 1,211 visits with coho in both) |
| 23 | holds | #491 and #520, which say the same |
| 24 | holds | #520, "this issue closes with it" |
| 25 | holds | #303, first Proposed task: `0310` on the new minimal build, then `DEV=1 0320`; it sits on the habitat-map track in planning/backlog.md |
| 26 | holds | #303, third task, "Then close #520"; #491 and #520 agree |
| 27 | holds | Moves table: 68 done in PR #518, 69 in PR #525 |
| 28 | holds | #491 members table |
| 29 | no claim | heading |
| 30 | no claim | heading |
| 31 | holds | #529; Moves row 73; the parser ties the batch to the move |
| 32 | holds | #521 (created 2026-12-24, "Split from backlog move 67"); 67 groups of 141 recounted, no store in any of them |
| 33 | holds | #521 Plan; `0275` in full; `data-raw/zotero_library_triage.py` header (a hand `present` keeps its key, so it does need pointing); the listing script's SCOPE rule. 31 of the 67's records are named in the triage table |
| 34 | holds | `data/zotero_duplicate_groups.csv`, the `left` rows; the archived plan's decision 2; the third reason, a note, is in sentences 38 and 39 |
| 35 | holds | `--detail` recounted: 18 with no stored PDF (7 with no attachment at all) |
| 36 | holds | `0275` `do_merge_items()` refuses; `scripts/README.md` 789 to 791; `data/zotero_attachment_verdicts.csv`: `XM35MVB6`, `SBKCKGTD`, `H8IMD55M` merged by `patch` rows |
| 37 | holds | `0275` `do_patch()`: it compares the fields and writes them, and reads no attachment, note or citation |
| 38 | holds | `--detail` recounted: 11; `do_merge_items()` moves only the keys a row names, and its documentation names attachments alone |
| 39 | holds | `data/zotero_duplicate_groups.csv`: 13 `left` rows, ten for citations, two for report ids, one for a note; PR #522 body |
| 40 | holds | the csv rows of the three; a code search of the organisation finds no document citing any of the three keys |
| 41 | wrong | first half holds (`do_merge_items()`, `scripts/README.md`, `--detail`); "the rest wait on documents outside this repository" does not. Finding 1 |
| 42 | holds | `--detail`: no record of the 67 sits in a store's build collections; `5F63ZQUX` and `3H7AW369` do |
| 43 | holds | `--detail`: both in `fraser`; `scripts/README.md` build lines; `data/zotero_key_map.csv` is written from `fraser` |
| 44 | no claim | instruction; it matches #529 |
| 45 | wrong | the reason given with the recommendation, "what they wait on is outside this repository". Finding 1 |
| 46 | no claim | label |
| 47 | holds | #529 members table |
| 48 | holds | every named path exists; #529's Touches line is the same list; `0275` needs no edit for `patch` rows |
| 49 | no claim | heading |
| 50 | no claim | heading |
| 51 | holds | #527 names move 74; Moves row 74 |
| 52 | holds | #527; wet v0.15.0 release text; wet#373 |
| 53 | holds | #527; the log of 2026-12-25: the five at 1,103.4 km² read 1,056.0 (one) and 881.7 (four) on the tree. Other segments move by less, which the sentence does not deny |
| 54 | holds | `data-raw/segment_low_flow_flag.R`: `size_class(seg$area_km2)` from `log_area`; `wet_traits_part_digest` |
| 55 | holds | the script's `sql_below` block, its header note "SEGMENTS WET WILL MEND" and its 0.14.0 guard; the write-up's section; `scripts/README.md` 679 to 682, `research/README.md` 32, `inst/NOTICE.md` 78 |
| 56 | holds | batch 92's Touches line holds both files; the parser prints that one clash |
| 57 | holds | the log's last table: 0.000 km on both flows, published and scaled; the monthly flows' manifest is unchanged since 2026-12-05 |
| 58 | holds | wet#374, open, and wet v0.15.0's release text; `research/segment_low_flow.md` says routed flow does not use this area |
| 59 | holds | the script's `sep` table and the csv's header: `drainage_area_gross_km2` is HYDAT's, no segment area; the HYDAT release is pinned |
| 60 | holds | the script: `RemoteSha` required, `HYDAT=` held to the release, `fwapg.mainflow_tree_area` read from the database |
| 61 | holds | #527 body, "its own umbrella" |
| 62 | no claim | label |
| 63 | holds | #527 |
| 64 | holds | the script's OUTPUT block (three tracked tables and the log); the three descriptions; the log name follows its RUN line, its date the day expected |
| 65 | no claim | heading |
| 66 | no claim | label |
| 67 | holds | #520 and #491 |
| 68 | holds | #219 closed 2026-12-24T16:25Z; PR #514 merged, closes it |
| 69 | holds | all five closed 2026-12-24T17:50Z; PR #517 closes each |
| 70 | holds | #510, move 66's umbrella; PR #517 closes it |
| 71 | holds | all four closed 2026-12-25T00:35Z; PR #522 closes each |
| 72 | holds | #511, move 67's umbrella; PR #522 closes it |
| 73 | holds | both closed 2026-12-25T07:16Z; PR #525 closes each |
| 74 | holds | #512, move 69's umbrella; PR #525 closes it |
| 75 | holds | #500 closed 2026-12-24T18:32Z; PR #516 closes it; Moves row 70 |
| 76 | holds | #506 closed 2026-12-25T08:29Z; PR #523 closes it; Moves row 71 |
| 77 | holds | #509 closed 2026-12-25T01:46Z; PR #524 closes it; Moves row 72 |

77 sentences: 65 hold, 3 wrong (19, 41, 45), 9 make no claim.

Beside the table: `backlog_pass.py`, rerun on the file at e0c57f43 with 529, writes planning/backlog.md byte for byte. A `left`
group with a note could also be carried by naming the note in a row, which `0275`'s code allows and nothing documents or has
tried; no sentence denies it, so it is no finding.
