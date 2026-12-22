# Code-check round 1, branch review (#465)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check-r.md`, by heading: "Read-back shape must match write-back shape", "`on.exit()` at a script's top level
  never fires", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "CSV whitespace: `trim_ws` and
  `strip.white` do not do what the name suggests", "Rscript reads a script as it runs, so never edit a script while a
  run of it is in flight"; 133 headings not read.
- `code-check-shell.md`: no headings read (the diff has no shell code); 77 not read.
- `code-check-spatial.md`: no headings read (no spatial code); 101 not read.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (tables skipped); of the rest, "Documentation
  Staleness" and "A preview flag is only safe if it previews" from the index lines; 25 not read in full.
- Index, diff and changed files read from file.

What was walked: `scripts/0280-literature-verify.R` in full around every changed block (the refusals before
`load_all()`, every object the research section and the research-only exit read against where it is now defined, the
full mode's write and exit order against main's); row 1305 against the OCR of the PDF of
`fraser_etal1983BigQualicum` (printed pp. 36, 65, 66, 67; Table 33's printed page is 66, its OCR reads the rotated
number upside down); row 1027 against the PDF of `bradford_heinonen2008LowFlows` p. 171 (the text layer reads "36%",
the joined range main's #489 describes); Konecki's abstract from CrossRef; the PDFs of
`pess_etal2002Landscapecharacteristics`, `brett1952TemperatureTolerance` and `sandercock1991LifeHistory` for the
sentences written about them; `thermal_requirements.md`'s counts (297 rows with those four variables, every one inside
the listed ranges, all 297 passing in the 20261222 log); the four files' prose words (2,913, 2,988, 2,996, 2,608, all
at or under 3,000); `data/coho_additions.csv` (CRLF on all 26 lines, parses to 25 rows of 23 columns); the store
update logs. A search of the branch's added lines for home paths, host names, credential files and private
repository names found nothing outside what the repo's instructions allow in `planning/` and the `~`-relative store
paths cred's logs write.

## Findings

- **[severity: fragile]** `NEWS.md:3` — "Four coho works join the group library's `species/coho` and the `coho` and
  `habitat_modelling` stores: ... and Konecki et al. 1995 as its abstract." Konecki et al. 1995 joined neither store:
  all four store-update logs this branch commits (both stores, 20261221 and 20261222) list `konecki_etal1995Criticalthermal`
  among the members left out, "(no live PDF)", and both stores went from 55 to 58 and 514 to 518 documents with three of
  the four works (plus a fifth document in `habitat_modelling`). The published changelog states a count of store
  members that the stores do not hold. Say three of the works join the stores and Konecki joins `species/coho` only.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `research/coho_incubation.md:37` — the branch removed "from spawning to emergence" from this
  sentence but kept "Fraser et al. 1983 measured the time in the gravel and the heat it took", and the 167-day quote
  under it ("eggs and alevins were in the gravel ... 167 days", Sandercock p. 414) stays without comment. On printed
  p. 65 of the PDF of `fraser_etal1983BigQualicum`, the 167 days (range 149 to 188) is the same calculation as the
  1,036 degree-days: "The incubation period of coho was calculated as for chum, from median spawning date ... until the
  median date of fry migration past hub 290. Coho eggs incubated from December to May for an average of 167 days ...
  and A.T.U.'s averaged 1,036°C-days". So by the branch's own reading (row 1305's note, line 44: "That is not
  emergence"), Fraser did not measure the time in the gravel either; the sentence and the relayed day count still
  state it, and the quote gate cannot see it because the words are verbatim. Either say the 167 days runs over the same
  window (spawning to fry migration past the fence), or drop "the time in the gravel" from line 37. (The "In brief"
  bullet at line 20, "stayed in the gravel from December to May", rests on the same relay and is not on this branch.)
  - **Rule:** code-check.md "A proxy is not the property"

No defect found in `scripts/0280-literature-verify.R`: every object the research section and the research-only exit
read (`ev`, `reg`, `group_items`, `group_pdfs`, `resolve`, `check_row`, `quote_row`, `pdf_pages`, `quoted`) is defined
outside the full-run blocks; the three refusals run before `pkgload::load_all()` and write nothing; the full mode
defines, writes and reports in the same order as before.
