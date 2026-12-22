# Code-check round 2, branch review (#465)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check-r.md`: by heading, none read in full this round. Round 1 walked `scripts/0280-literature-verify.R`'s
  code against the R headings that apply, and this round's brief excludes re-checking that code; all headings not read.
- `code-check-shell.md`: no headings read (no shell code in the diff); all not read.
- `code-check-spatial.md`: no headings read (no spatial code); all not read.
- `code-check.md`: the prose of the H3s under `## Mechanisms` from "A guard that fails toward pass" through "The probe
  is broken before the world is" (evidence blocks and table rows skipped); "Written data outlives the fix",
  "Serialization loses meaning silently" and "One fact derived twice" not read; of the rules that stand alone, none
  read past the index.
- Index, diff and changed files read from file.

What was walked this round (what round 1 did not cover):

- The planning records' claims against the logs: both stores' update, check and push logs (documents before and
  after, added, kept, Konecki left out, manifest md5s and byte sizes); the 20261222 `0280` logs against main's 20261221
  ones (registry log byte-identical; evidence rows 1-1304 byte-identical, row 1305 new and `verified_ocr` on PDF page
  85; research log 702 quotes in 20 files, its only differences the shifted line numbers of the edited coho files;
  status counts as `findings.md` states them; the four edited files' 134 quotes, 133 `verified_text` and 1
  `verified_ocr`; `coho_incubation.md`'s 43). Round 1's fixes changed no line count, so the committed research log's
  line numbers still match the files.
- The OCR of the PDF of `fraser_etal1983BigQualicum`, printed pp. 65-66: Table 33's caption names the 1958-1972 broods
  and the degree-day column starts at 1959, so `findings.md`'s caption and row 1305's "1959-1972 broods" agree; the
  167 days and the 1,036 degree-days share one calculation (round 1's fix (2) and (3) hold).
- The CLAUDE.md drafting bullet against the #444 body and the PDFs: the PDF of `sandercock1991LifeHistory` reads
  "smelts" 33 times in its text layer; the PDF of `donas_newman2010BulkleyRiver` loses the right edge of its lines;
  the PDF of `swales_levings1989RoleOffChannela` has a partly garbled text layer (seven quotes from it still verify as
  text, so "garbled" is partial, not wrong).
- `coho_rearing.md`'s and `coho_spawning.md`'s new and removed sentences, and data rows 534, 1036, 1117 and 1129 that
  the plan names; the two new issues the plan's last box names (both open, both name move 55, neither in main's
  backlog file).
- `scripts/README.md`'s two entries and NEWS's other claims (the timings, "replaces the stub-table recipe": no live
  document outside `planning/` still gives the recipe).
- A search of the branch's added lines for home paths, host names, credential files and private repository names
  found nothing outside what the repo's instructions allow in `planning/` and the `~`-relative store paths cred
  writes; the document names in the store logs already appear in main's earlier store logs.

## Findings

- **[severity: fragile]** `research/coho_rearing.md:189` — the new McMahon sentence sits between the lead-in at lines
  183-184 ("Sandercock, citing Cederholm and Scarlett 1981, and Tripp and McCart 1983 on fry outplants:") and the
  second of the two passages it introduces (the Tripp and McCart quote, line 191). The file's own form (line 8: "Each
  claim is a plain sentence followed by the passage that carries it") now reads the density-independent-mortality
  quote as the passage carrying McMahon's habitat-flow claim, which it does not, and the lead-in's second half is
  separated from its quote. Move the McMahon sentence after the Tripp and McCart quote.
  - **Rule:** none

- **[severity: fragile]** `research/coho_incubation.md:229` — the new gap bullet says "No document read gives coho
  degree-days to emergence". Its population has a member: Sandercock 1991, quoted at line 40 of the same file, gives
  1036 ± 138 °C-days for "incubation in gravel (spawning to emergence)". The clause after the colon explains Fraser
  et al.'s total (row 1305) but not that the one document giving it as to-emergence is Sandercock's relay of it, so
  the sentence contradicts the quote above it on its face. Say instead that no document read measures it, and that
  the one figure given as such, Sandercock's relay, runs in its original to fry migration past a counting site (data
  row 1305). (`thermal_requirements.md:82`'s "No source read gives degree-days to emergence for ... CO" predates the
  branch; the table row the branch added above it names the relay, so it reads correctly there.) This is not one of
  round 1's three fixes, though it sits in the same section as fix (3).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `CLAUDE.md:653-655` — "`ONLY=research` ... exits 1 only on a quote". Members of what exits 1
  in that mode: a failing quote; every research-file form failure `0280` defines (`file_missing`, `file_not_utf8`,
  `html_quote`, `text_outside_a_block`, `blockquote_text_outside_quote`, `code_in_quote`, `link_in_quote`,
  `stray_quote_mark`, `no_quotes_in_file`), since `res_pass` takes only `verified_text` and `verified_ocr`; and the
  three refusals, which the next sentence itself names. The point the sentence makes is that coverage no longer
  fails it; "exits 1 on the research file check alone (a quote or the file's form), never on coverage" says that
  without a false "only". The script's header comment ("exits 1 when a quote fails") is narrower in the same way.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Nothing else found: the store and gate counts in `findings.md` match the logs, the drafting bullet's examples hold
against their PDFs, and `coho_spawning.md`'s removed "Works not held" bullet leaves no coho file listing a not-held
work that bears on spawning.

index, diff and changed files read from file
