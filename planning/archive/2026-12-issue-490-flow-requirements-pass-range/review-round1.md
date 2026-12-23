## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of the H3 sections under `## Mechanisms` (table rows skipped) and "Documentation Staleness"; the other headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" not read.
- `code-check-shell.md`: "`grep -c` prints the count AND exits 1 when it is zero"; the other 76 headings not read.
- `code-check-r.md`: none of the 136 headings read (the only R change is two numbers in a comment).
- `code-check-spatial.md`: none of the 101 headings read (the diff runs no spatial tool).

Index, diff and changed files read from file.

## Findings

- **[severity: bug]** research/flow_requirements.md:155-156 - The new sentence "a month that clears a need is shown to clear it in a normal year only" says that a modelled month clearing a need does show it for a normal year. It does not. The 30-year means still carry the model's own error, and this same section says (the "Directly comparable" bullet) that both sources read high at the gauge's segment. `segment_low_flow.md` gives 1.60 and 5.11 times the gauge's normal September. Its class table has a direct counterexample: against the 1 m3/s need, the balance as published puts only 22.6 km of the reach under in a normal September, but 84.9 km once scaled to the gauge, so tens of km that "clear" as modelled are not shown to clear even in a normal year. The old sentence's warning that a modelled clear is weak evidence went out with its superseded PCIC drought reason. Only the dry-year limit replaced it. A reader screening segments with the `monthly_mean` or percent-of-MAD rows would take a modelled clear as established. It should say the clear is of the modelled normal-year mean, with the model's error still in it.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** planning/active/progress.md:13 and :17 - Home path (kind only) in the parked resume block, in a file written after 2026-10-16. `data-raw/public_sweep.py tree` reports exactly these two `local_path` hits and exits 1. The archive step only moves the file to `planning/archive/`, which the sweep does not scan, so the path would stay tracked against the repo's "no home paths" rule unless it is edited out.
  - **Rule:** none

- **[severity: fragile]** planning/active/findings.md:52-53 - "Since the park only `research/README.md`'s `zotero_libraries.md` row moved among the plan's files" is false. Between the branch point (87d7d53) and the merged main (6bffe6fd), the `thermal_requirements.md` row of that file moved too (commit 62dda9aa). No plan phase edits that row, so the deliverables are unaffected, but the record is wrong.
  - **Rule:** none

Checked and holding, for the record: the pass counts against the 2020-11-16 `visits.csv` (62,892 rows, 53,018 visits, 47,270 single, 5,748 multi, 53 above 8, maximum 24; 39 of the 53 and 2,569 overall span more than one method number); the flow header's row accounting against `data/literature_evidence.csv` (1,304 rows, 429 flow-variable, 384 in 687-1070, 38 after, the seven earlier rows); the cut audit and re-verification figures are in the #44 and #412 archives; the `0280` rescale sentence against the script; prose word counts (3,026 to 2,861; export 2,980 to 2,980). No claim that all 429 rows were read for meaning. Private text by kind (home paths, host names, private repository names): only the home paths above.
