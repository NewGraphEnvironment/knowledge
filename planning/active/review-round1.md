## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the header, the prose of all 14 headings under `## Mechanisms` (their `|` table rows skipped), and three standalone rules, "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it" and "A link to a repo-hosted artifact must be *tracked*, not merely present". The other standalone, Security and Spreadsheet and PDF headings were read as headings only (22 of 39 not read in full).
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "A failed `git fetch` leaves the comparison you make next reading stale refs", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`", for the commands in the resume block. 74 of 77 not read in full.
- `code-check-spatial.md`: "A relation between FWA watershed codes is not a place". 102 of 103 not read in full: the diff runs no spatial code.
- `code-check-r.md`: none of its 138 sections read in full: the diff holds no R.
- index, diff and changed files read from file

## Findings

- **[severity: bug]** research/coho_upper_fraser.md:229 — "it never flagged NAZR" is false as written. `link`'s presence check did flag NAZR: its tracker (`wsg_species_presence_review.csv` at `origin/main`) holds a NAZR row for KO, flag `absent_recorded`, 10 records, decided `add` on 2026-12-12, and the overlay holds the matching NAZR `ko` row. What is true is that it never flagged NAZR for coho. The sentence tells a reader the group was never looked at, and the first row they open in `link` contradicts it. Fix: "it never flagged NAZR for coho".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/coho_upper_fraser.md:192 — "A survey is a record judged so above" gives the rule a unit that breaks its own table. The rule counts survey years, but the records table judges records, and one NuSEDS record covers several years. NAZR has exactly one record judged survey (`nuseds:44756`, 1999–2001), so by this definition it holds one survey, unconfirmed, and would stay out like FRAN; the table brings it in on "surveys in two years". BLAR has the same shape (`nuseds:45985`, one record, 1996–2001). That record also covers 2001, when no coho were seen, and the sentence does not say such a year is not counted. This is the one definition the rule rests on, and the owner's answer does not contain it. Fix: say a survey year is a year in which a record judged survey above has coho present, so one record can hold several, and a year with none seen does not count.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** research/coho_upper_fraser.md:175 (unchanged line, made wrong by the new line 199) — it says none of our 2025 eDNA samples lies in BOWR, NAZR, FRAN, STUL, LTRE or MIDR, "the groups whose records are in question below". The new section below names "The seven groups in question" as BOWR, WILL, NAZR, FRAN, CHES, STUR and STUL. Read together, the file says no sample lies in the groups in question, but three lie in WILL (its own table, line 167). Line 177's "those six groups" for the 2026 sites carries the same set, so it also gives no answer for WILL, CHES and STUR, which the new "What would change an answer" section discusses. Fix: drop the "in question below" clause, or name WILL as the exception and say whether any 2026 site lies in WILL, CHES or STUR is not recorded.
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and found right

- **The seven groups.** Each row's records were read in the 52-record log, and each "in range now" in `link`'s copy and overlay at `origin/main` (0.115.1, 94bc8293): coho marked in BOWR and WILL only, no `co` overlay row for any of the seven, and `CO` tracker rows, all `keep`, for CHES, FRAN, STUR and STUL only.
- **"The four other groups in the range with records here".** The log's groups with coho records are BLAR, BOWR, CHES, COTR, FRAN, LCHL, NECR, STUL, STUR and WILL, plus NAZR by river. Those marked in `link`, less BOWR and WILL, are BLAR (overlay), COTR, LCHL and NECR. Their years hold: 1996 and 1999; 1996, 2001 and 2014; 1984 and 1996; 1978 and 2010.
- **Places, read from the Freshwater Atlas.** 370 of 371 Nazko River lines lie in NAZR. The West Road's main stem lies in BLAR to 151.24 km and in EUCL above it (its lowest 0.2 km is in COTR).
- **`link` today.** One record from 1950 on, releases and exclusions out; the reasons for CHES, FRAN and STUR, and for STUL; the check reads the Province's observations and `link`'s own table, not NuSEDS.
- **The owner's answers.** Test, no removal, FRAN out and upper Fraser coho only are written as answered in questions 1, 2 and 4. The one addition is the definition in the second finding. The eDNA case the answers leave open is sent back to the owner, not decided.
- **link#669.** One cell; `present_unsupported` follows from the check's code; two-record lift bar for CO; a stream and a measure are required columns; a presence cell moves `acc`; #502 is the province-wide builds; 826.2 km of chinook rearing in NAZR re-read from the build. Its link is to a pushed commit and its anchor matches the heading.
- **knowledge#520.** Re-derived with the tuning's own population code on the evidence: 6,184 visits, 1,211 with coho, 92 groups as published; 6,235, 1,211 and 93 with NAZR in, 51 of them in NAZR and none with coho.
- **Planning files.** The coho rearing and spawning km for BOWR and WILL, the chinook rearing km for all four groups, the visit counts (FRAN's 628 scored visits and the two range rows that include FRAN by arithmetic only), and the 50 / 17 / 10 / 23 split re-read and right.
- **The live bodies of link#669, #505, #506 and #520** match the copies reviewed.
- **Private text.** The repository's own sweep over the tree and the branch's commit messages, and a separate search of the added lines for host names, local paths, database settings and credentials, found nothing.

Not checked: the fold assignment, that no natural barrier lies below FRAN's record (`link`'s tracker names none), and the `0280` quote run.
