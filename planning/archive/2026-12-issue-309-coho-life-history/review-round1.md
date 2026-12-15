# /code-check round 1 (branch, #309)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: "Regenerated binaries churn git even when nothing changed" (the branch commits regenerated logs) and the index line of every other heading; 135 of 136 headings not read in full (the diff's only R change is one vector in `QUOTED_DEFAULT`).
- code-check-shell.md: 0 of 77 read in full; the diff has no shell.
- code-check-spatial.md: 0 of 101 read in full; the diff has no spatial code.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped), and "Documentation Staleness".
- soul `writing.md`: "State each claim by the code's definition" and "Check that each guard covers the set its sentence names"; the repo CLAUDE.md's drafting-rows section and its `research/` and QUOTED descriptions.
- index, diff and changed files read from file.

What was checked mechanically: every data-row citation in the six files against `data/literature_evidence.csv` (each is a CO row on the stated topic; the spawning-habitat and fall-length lists cover every valued CO row of their kind); every cited printed page against the gate log's PDF page (each document has one offset, the roman pages ii and iii map to PDF 2 and 3, and the two several-page matches include the document's offset); every quote with an ellipsis (fragments in order, gaps from 0 to 56 characters, none stitching distant passages); every `research/*.md` pointer in the six files resolves; the 15-query totals in the query log; the 245 new research-log rows (691 against 446) and the byte-identical evidence and registry logs; no home or temp path in the new logs; #309's, #289's, #285's and #287's bodies against Phase 8's ticked box. A sample of statements was read against the per-page texts (interior Fraser migration and timing, the 7 % sample's attribution, the Louis Creek and DFO 1996 dates, the Cedar River distances, the Lusardi enclosures, the Parkinson lakes, the Bradford latitude passage, the Donas and Saimoto smolt sentence, round 5's three fixes). All held except the first finding below.

## Findings

- **[severity: bug]** research/coho_smolts.md:231 — "The only interior trap record read here is the Coldwater ponds'" makes the smolt trap record several ponds. Swales and Levings trapped smolts out of one pond only: "trapped as they migrated out of pond C1 over the period April 18- June 23,1986" (printed p. 239). Round 1 flagged exactly this widening in the In brief ("from ponds ... widens one trap to several ponds"), and the brief (line 25) and the section (line 127) were fixed to "the main study pond"; the gaps bullet is a third copy of the same fact and kept the plural. Suggested: "the only interior smolt trap record read here is the Coldwater main study pond's (1986)".
  - **Rule:** none

- **[severity: bug]** planning/active/findings.md:116-119 — "Not held (decision 3 a, the gaps sections list them): ... not searched: Brett 1952, Konecki et al. 1995, Pess et al. 2002." No gaps section of the six files names Pess et al. 2002 (grep of `research/coho_*.md` for "Pess" finds only the held `pess_etal2011InfluencesBody`), and the group library holds no Pess 2002 item (a copy of `zotero.sqlite` lists eleven Pess items, none of 2002). So either the list is wrong or a work found to bear on a topic was dropped from that file's gaps. Brett 1952 and Konecki et al. 1995 are listed, in `coho_rearing.md`'s gaps.
  - **Rule:** none

- **[severity: fragile]** planning/active/task_plan.md:42, 109-110 and 163-164 — the plan states the meaning audit runs "in rounds until a round finds nothing" and that "the closing enumeration lists every statement with its verdict", and the Phase 5 box is ticked; "How each change is proved" repeats it ("converges to a round with no finding and ends on a statement-by-verdict list"). What landed differs on both counts: round 5 found 3 (rounds 120, 41, 16, 3, 3), its three rewordings were applied as the auditor worded them and closed with no further round over them, and `audit-enumeration.md` enumerates the 245 quotes by document with their page offsets, not the 315 statements with verdicts. I read two of round 5's three rewordings against the Donas and Newman 2008 pages and they hold, so this is about the record, not the prose: either run one more round over round 5's lines (three sentences) or reword the plan's rule, box and proof line to what was done (a closing enumeration of quotes and pages, round 5's fixes checked by the parent). progress.md also has no Phase 5 entry and no entry for the full `0280` run, though both boxes are ticked.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/habitat_literature.md:16-18 (not in the diff) — the evidence table's index of where each variable's write-up lives names "the bull trout and grayling life history files (`bull_trout_forms.md` and `grayling_forms.md` with their siblings), `coho_upper_fraser.md` and the species' `*_tuned.md` files". The branch adds CO timing and life-history write-ups that this list now omits; NOTICE and `research/README.md` were updated, this copy was not.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** research/coho_{spawning,incubation,rearing,overwintering,smolts,interior_fraser}.md, the shared method paragraph (spawning.md:8-10 and its copies) — "every claim says where it was measured: a BC drainage first, then Washington, Oregon, California or Alaska" names a closed list of places, but `coho_incubation.md:220` (Semko 1954, Kamchatka) and `coho_smolts.md:87` (Gribanov 1948, Kamchatkan coho) place claims outside it, and several claims say instead that the source names no place or a laboratory. The claims themselves are placed correctly; the rule sentence describing them is narrower than the files. Suggested: "...then Washington, Oregon, California, Alaska or elsewhere, or says the source does not name a place."
  - **Rule:** none

## Triage (parent session)

1. Fixed: `coho_smolts.md`'s gaps bullet names the main study pond and 1986.
2. Fixed: findings.md says the gaps list only the works bearing on each topic; Pess et al. 2002 bears on none.
3. Fixed by rewording the plan to what landed (Phase 5's box and the proof line), with progress entries for Phase 5 and
   the full gate; the third round-5 wording is for round 2 to check against its page.
4. Fixed: `habitat_literature.md` names the coho life history files.
5. Fixed: the shared method paragraph says BC first, or that the source does not say, in all six files.
Also added: a NEWS entry under a development heading.
