## Checklist read
code-check-python.md read in full (11 of 11 rules). code-check.md: Mechanisms prose read for "A guard that fails toward pass", "A fixture that cannot reach the failure mode", "A proxy is not the property", "Verification that reads its own output", "One fact derived twice"; the other nine were not read (not used by this diff). code-check-r.md, code-check-shell.md, code-check-spatial.md: index lines only (a Python/regex diff touches none of their tools). Index, diff and changed files read from file.

Probes: `data-raw/ecocat_links_check.py` loaded as a module in a scratch directory; `m.fetch_page` and `m.range_status` replaced by stubs (one stub page serves all 219 manifest report ids; `main()`'s stdout and SystemExit captured); `m.z.fetch` is replaced by `main()` itself. The live site was not contacted and the working tree was not edited. (A scratch file first named `enum.py` shadowed the stdlib module, the checklist's own first Python trap; renamed.)

## Findings
- **[severity: fragile]** data-raw/ecocat_links_check.py:19, 143-145 (`QUERY_AFTER_EXT`) and docstring condition 2 — the lost-link test names two characters, `?` and `#`, after a listed extension. A listed extension followed by any other delimiter that a server reads as the end of the file name is labelled "truncation of an href with an unlisted extension" and the run PASSes. Cell: `a.pdf;jsessionid=1` (a path parameter, the usual Java servlet form, and EcoCat is a `.do` application): old read `a.pdf`, new reads nothing, label "unlisted extension", exit 0. The same holds for `a.pdf/download`, `a.pdf final.xlsm`, `a.pdf&dl=1`. The docstring's "an href whose extension is not listed" is false for these: their extension is `.pdf`. The one benign member of the class (`.xlsm`, `.csv.gz`, `.xlsx.bak`: the char after the listed extension is a word character or `.`) and the lost members are told apart only by whether the next char is `?` or `#`. With a sibling listed href that shares the prefix, even the printed "unlisted extension" line disappears (label becomes "truncation of a new URL", no output), so the only trace of the PASS is gone. The 219 live pages hold no such href (log: one unlisted line, the `.xlsm`), so no committed number is wrong. Fix: test "listed extension not followed by a word character or `.`" (`\.(?:...)(?![\w.])`) on the href the old URL was read from; this keeps `.xlsm`, `.csv.gz`, `.xlsx.bak` benign and fails every delimiter, and errs toward FAIL.
  - **Rule:** code-check.md "A guard that fails toward pass" (and "A proxy is not the property": two characters stand in for "the server drops the tail")
- **[severity: fragile]** data-raw/ecocat_links_check.py:141-152 — an entity in the name defeats every prefix test, so a lost link is labelled "text that is no href" and passes. `o` is read from the raw page (`a&amp;b.pdf`, encoded `a%26amp%3Bb.pdf`); `allh` holds the parser's unescaped hrefs (`a&b.pdf?x`, encoded `a%26b.pdf%3Fx`); `h.startswith(o)` is never true, so `a&amp;b.pdf?x` ends under "text that is no href" (cell F16, PASS; with `.xlsm` the same label, F15). It is the same mechanism as rounds 2 and 3, one encoding step earlier: the old URL is compared with a set built from a different reading of the page, not with the href it came from. Mitigations: the old URL read from an entity name is itself a wrong URL (404 under the old pattern too), so nothing a run attached is lost, and the 219 live pages show `other=0` (no entity name). It matters only if a committed text says an old URL "is no href" for such a page. Fix: classify `o` by finding the raw href it was read from (iterate `re.finditer` of `OLD_RE` with the attribute context, or unescape the raw page with `html.unescape` before `OLD_RE`), so the comparison is one href at a time.
  - **Rule:** code-check.md "One fact derived twice" (the same name read raw by one path and unescaped by the other)
- **[severity: fragile]** data-raw/ecocat_links_check.py:141-152 and condition 1 — an unquoted `.xlsx`/`.docx` href (`<a href=/pub/.../a.xlsx>`) gives a verdict that depends on a sibling: alone it ends UNCLASSIFIED and FAILs (F13 S0), beside a quoted sibling that shares the `a.xls` prefix it ends "truncation of a new URL" or "unlisted extension" and PASSes (F13 SL/SU, F38, F40). new does not read it and neither did old (old read the truncated `a.xls`), so nothing regressed, and `other=219` ("predates #399") is printed in every variant; but the same page content yields opposite verdicts by sibling, which is the round-2/3 defect again. The unquoted `.pdf` form is correct everywhere (LOST LINK, F12, F39). Not on the live pages (log `other=0`). The safe direction is FAIL in all variants: treat a parser URL that new does not read as a failure whatever the sibling, i.e. test `par - new` before the prefix branches.
  - **Rule:** code-check.md "A guard that fails toward pass"

No other cell is wrong in the PASS direction. Every `?`/`#` loss (F04, F05, F06, F20, F24 + SQ, F31 uppercase, F32 absolute URL, F33 relative, F36 two losses, F37 unquoted) FAILs under all four sibling configurations, including the round-3 shape (F27, F28). The branch ORDER now matters only among labels that all PASS (below).

## Not flagged (benign label changes, documented here so they are not re-found)
- A benign unlisted-extension href (`.xlsm`, `.csv.gz`, `.pdf.bak`, `.xlsx.bak`, `a.pdf%20(1).xlsm`, text outside any href) with a listed sibling sharing the old URL as prefix is labelled "truncation of a new URL" and prints nothing instead of "unlisted extension"; F29 `a.xlsm` + `a.xlsx` is the plausible real shape. All still PASS (the accepted tradeoff). The log's "1 truncation of an href whose extension is not listed" is still exact on the live pages: the log's 57 short names are 57 distinct old URLs and 57 are labelled truncation of a new URL, so the 58th is the `.xlsm` alone.
- `a.xls?dl=1` beside `a.xls` (F04+SE) and `a.pdf;jsessionid=1` beside `a.pdf` (F09+SE): old URL is read by new from the sibling, so no old-absent URL exists and the run PASSes; the href that new misses points at the same file, so no document is lost.
- `a.pdf%3Fdl` (F20) and a name holding `?` encoded: FAIL as a lost link; safe direction, contrived.
- Unquoted `.pdf` and a quote-spanning read both FAIL (LOST LINK or `ends` mismatch), correctly.
- Same-stem pair `a.xls` + `a.xlsx` (F22): PASS, no old-absent URL (old's `a.xls` is read by new); the short is counted as "a document on the page" in condition 4.

## Enumeration
117 cells, each run offline on a stub page (a control `zzcontrol.pdf` href plus the cell's hrefs), all from `main()`'s captured stdout and exit status.

Part A, 24 href forms x 4 sibling configurations = 96 cells. Siblings: S0 none; SL a quoted listed href `<o>_2.pdf` (o = the old URL read from the form); SU a quoted unlisted href `<o>.bak`; SQ a quoted sibling `<o>?z=1` (itself a lost link, so FAIL is expected whenever o is a listed-ending URL). Labels: TRUNC = "truncation of a new URL", UNL = "truncation of an href with an unlisted extension" (printed), TXT = "text that is no href", LOST = LOST LINK line, UNCL = UNCLASSIFIED.

| form (stem a, B = /pub/acat/documents/r123/) | S0 | SL | SU | SQ | right? |
|---|---|---|---|---|---|
| F01 `a.pdf` | PASS | PASS | PASS | PASS | yes (new reads it) |
| F02 `a.xlsx` | PASS TRUNC | PASS TRUNC | PASS TRUNC | FAIL LOST(q) | yes |
| F03 `a.docx` | PASS TRUNC | PASS TRUNC | PASS TRUNC | FAIL LOST(q) | yes |
| F04 `a.xls?dl=1` | FAIL LOST(q) | FAIL | FAIL | FAIL | yes |
| F05 `a.xlsx?dl=1` | FAIL LOST(q) | FAIL | FAIL | FAIL | yes |
| F06 `a.pdf#p2` | FAIL LOST(q) | FAIL | FAIL | FAIL | yes |
| F07 `a.xlsm` | PASS UNL | PASS TRUNC | PASS UNL | FAIL LOST(q) | yes (accepted); label hidden by SL |
| F08 `a.csv.gz` | PASS UNL | PASS TRUNC | PASS UNL | FAIL | yes (benign); label hidden by SL |
| F09 `a.pdf;jsessionid=1` | PASS UNL | PASS TRUNC | PASS UNL | FAIL | **no, finding 1** |
| F10 `a.pdf&dl=1` | PASS UNL | PASS TRUNC | PASS UNL | FAIL | finding 1 (class) |
| F11 `a.xls_old.xlsm` | PASS UNL | PASS TRUNC | PASS UNL | FAIL | yes |
| F12 unquoted `a.pdf` | FAIL LOST | FAIL | FAIL | FAIL | yes |
| F13 unquoted `a.xlsx` | FAIL UNCL | PASS TRUNC | PASS UNL | FAIL | **inconsistent, finding 3** |
| F14 `a&amp;b.pdf` | PASS (other=438) | PASS (876) | PASS | PASS | yes (predates, listed) |
| F15 `a&amp;b.xlsm` | PASS TXT | PASS TRUNC | PASS TXT | PASS TXT | label wrong, benign |
| F16 `a&amp;b.pdf?x` | PASS TXT | PASS TRUNC | PASS TXT | PASS TXT | **no, finding 2** |
| F17 plain text `a.pdf` | PASS TXT | PASS TRUNC | PASS UNL | FAIL | yes (label shifts with sibling) |
| F18 script `a.xlsm` | PASS TXT | PASS TRUNC | PASS UNL | FAIL | yes (label shifts) |
| F19 single-quoted `a.xlsx` | PASS TRUNC | PASS | PASS | FAIL | yes |
| F20 `a.pdf%3Fdl` | FAIL LOST(q) | FAIL | FAIL | FAIL | safe direction |
| F21 `a.xlsx.bak` | PASS UNL | PASS TRUNC | PASS UNL | FAIL | yes (benign) |
| F22 pair `a.xls` + `a.xlsx` | PASS | PASS | PASS | PASS | yes |
| F23 `a.pdf%20(1).xlsm` | PASS UNL | PASS TRUNC | PASS UNL | FAIL | yes (benign) |
| F24 `a.pdf?x.pdf` (ends in listed) | PASS TRUNC | PASS | PASS | FAIL | yes (new reads it whole) |

Part B, 18 further cells (page = control + the listed hrefs), run singly: F04+`a.xls` (PASS, same file), F09+`a.pdf` (PASS, same file), `a.pdf final.xlsm` (PASS UNL, finding 1), `a.pdf/download` (PASS UNL, finding 1), `a.xls?dl=1`+`a.xlsx` (FAIL LOST(q), round-3 shape), `a.xls?dl=1`+`a.xlsm` (FAIL), `a.xlsm`+`a.xlsx` (PASS TRUNC), entity `a&amp;b.xls?x`+`a&amp;b.xlsx` (PASS TRUNC, finding 2), `A.PDF?x` (FAIL), absolute-URL `a.pdf?x` (FAIL), `../`-relative `a.pdf?x` (FAIL), `a.pdf ` trailing space (PASS), `a.xlsx` + newline before the quote (PASS TRUNC), `a.pdf?x` + `a.pdf#y` (FAIL), unquoted `a.pdf?x` (FAIL), unquoted `a.xlsx` + `a.xlsx.zip` (PASS TRUNC, finding 3), unquoted `a.pdf` + `a.pdf.zip` (FAIL LOST), unquoted `a.xlsx` + `a.xlsx_2.pdf` (PASS TRUNC, finding 3).

Part C, 3 cells on condition 1: unquoted `a.pdf` whose lazy match spans to a later quote (FAIL, `ends=438` and LOST), unquoted `a.pdf` + newline (FAIL LOST), pair `a.xls`+`a.xlsx` (PASS, short counted as a document on the page).

Tally: 117 cells; a lost link (old read a URL that served and new does not) ends PASS in 1 class (finding 1: listed extension + `;`/`/`/`&`/space), a lost link ends PASS under a wrong label in 1 class (finding 2, name holds an entity, itself a 404 read), and 1 class changes verdict with the sibling (finding 3). Every cell holding `?` or `#` after a listed extension FAILs. Offline stubs only; the live pages were not re-fetched, and no committed log number is contradicted.
