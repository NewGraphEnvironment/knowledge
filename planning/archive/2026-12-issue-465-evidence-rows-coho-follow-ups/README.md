# Backlog move 55: evidence rows, row 1027's note and the coho follow-ups (#465)

## Outcome

`scripts/0280-literature-verify.R` gained `ONLY=research`, which checks the research files' quotes alone and replaces
the stub-table recipe (#444). Data row 1027's note now gives the coefficient of variation its page prints, 3 to 6 %
(#442). Four coho works were filed into the group library's `species/coho` (Fraser, Perry and Lightly 1983, Brett 1952
and Pess et al. 2002 with their PDFs, Konecki et al. 1995 as its abstract), and the three with PDFs were added to the
`coho` and `habitat_modelling` stores, both pushed on the owner's word (the plan gate's answer (b)). Fraser et al.'s
Big Qualicum total became data row 1305. The main thing learned is what that total is: Sandercock 1991 relays it as
spawning to emergence, but Fraser et al. calculated it, with the 167 days, from the median spawning date to the median
date of fry migration past a counting fence, so the row is `incubation`, metric `unstated`, and fills no to-emergence
cell. The coho research files and `research/thermal_requirements.md` say so. The code check took four rounds, the
third finding defects inside the second's rewording and copies of fixed facts left elsewhere, and ended on an
enumeration of the 46 places that state the three changed facts. Follow-ups: #492 (evidence rows relaying Brett and
Konecki, now that the originals are held) and #493 (`coho_spawning.md`'s return timing against Fraser et al.).

## Measurement

- `ONLY=research` on one file: 8 s, exit 0, only the research log written; a broken quote exits 1 naming its line;
  an unknown `ONLY`, a missing `LOG` and an empty `QUOTED` each exit 1 and write nothing. A full run took 80 s to 2 min
  18 s on this machine, against about nine minutes when #444 was written.
- The full mode is unchanged: on the merged tree its registry log is byte-identical to main's same-day run, its
  evidence rows 1-1304 identical, and its 702 research quotes match one for one; row 1305 is new, `verified_ocr`.
- After the merge of main's 0.20.6 (2026-12-23), whose rows 1305 and 1306 are Cope 2007's, Fraser et al.'s row is data
  row 1307; this file and the other files of this archive keep the number it had when they were written. `0280` in full
  on that merge (`scripts/logs/habitat/20261223_literature_verify*.csv`): exit 0, 1,307 rows; rows 1-1304 identical to
  main's latest committed log (`20261221`) and to this branch's (`20261222`); rows 1305 and 1306 `verified_text` on PDF
  pages 3 and 50, as #466's archive recorded; row 1307 identical to this branch's row 1305 but for its number
  (`verified_ocr`, PDF page 85); registry log byte-identical to both; 703 research quotes, all verified.
- Fraser et al. 1983 (printed p. 65, Table 33 on p. 66): 1,036 ± 138 °C-days (1 S.D.), range 834 to 1,402, 0 °C base,
  1959-1972 broods; 1,118 before flow control and 1,004 after.
- Stores: `coho` 55 to 58 documents, `habitat_modelling` 514 to 518 (the fourth a fish-passage protocol whose PDF other
  work attached the same day); each pushed manifest md5 and bucket object size equal the local file's.
- Fraser's other relays: the flow relay and the smolt relay stand against the original; the return relay holds only
  the run's start and median (mean dates September 16, October 28 and December 30), hence #493.

## Evidence

`scripts/logs/habitat/20261222_literature_verify*`, `scripts/logs/rag/2026122*_465.log`; the proofs and comparisons
are in this directory's `findings.md`, and the four review rounds in `review-round*.md`.

Closed by: the pull request for branch 465-backlog-move-55-evidence-rows-row-1027-s
