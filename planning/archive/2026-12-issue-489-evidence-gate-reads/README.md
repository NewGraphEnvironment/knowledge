# The evidence gate reads a page as it prints (#489: #475, #471, #459)

## Outcome

`scripts/0280-literature-verify.R` passed a quote with a false number and failed the true one where a page breaks a
range across a line, because `pdftotext`'s default output drops a hyphen that ends a line ("3-" and "6%" read "36%").
`R/literature_verify.R` now puts the hyphen back where a number starts the next line, from the `-bbox-layout` output of
the same page. The gate also refuses an abstract-only row whose paper is still to download on the machine (#471), and
checks `research/thermal_requirements.md`'s quotes on every run (#459). One evidence quote had rested on a dropped
hyphen before a number: data row 937, corrected, its values unchanged. What was learned: the class was wider than the
issue's word "range". The first rule, a hyphen between two digits, still lost a minus sign ("-40" read as "40"), and
the first widening then took axis ticks for minus signs; the full gate run caught that, not the tests.

## Measurement

- 1,519 hyphens go back in 152 of the 204 PDFs the quotes cite; no page fails to align. Under the first rule, 1,143 in
  130.
- The gate reads 1,304 evidence rows, 117 registry quotes and 702 research quotes (695 before, the thermal file's 7
  gained). The evidence and registry logs are byte-identical to 2026-12-15's, so no verdict moved.
- A full run takes about 2 min against 80 s before, the cost of reading each PDF twice.
- Wrong turns, in `findings.md`: reading `-bbox-layout` in place of the default broke 16 quotes; any hyphen before a
  number, alone on its line or not, broke data rows 763 to 765.
- Seven evidence quotes still carry a word joined over a dropped hyphen ("fourthorder"); no number is touched, and they
  stay (`findings.md`).

## Evidence

`scripts/logs/habitat/20261221_literature_verify*`

## Owed

- File an issue: a `text` or `ocr` row whose PDF was replaced elsewhere (`syncState` 4) still verifies against the
  old file on disk, and one whose file has not arrived reads `no_pdf_in_group`. Not part of #471, which is about
  abstract rows

Closed by: the pull request for branch 489-backlog-move-61-the-evidence-gate-reads
