## Checklist read

- code-check.md: "Written data outlives the fix" (full section), and the index's Mechanisms headings ("One fact derived twice", "Verification that reads its own output", "A guard's scope, escape hatches, and remedies")
- index: Code Check — R, Code Check — Shell headings (none bear on a one-line prose change)
- diff read from git (`git show 8d26490e -- scripts/README.md`)

## Clean

What was checked, with the evidence for each:

- **New value.** `data/fiss_evidence_reconcile.csv` line 11 at HEAD: `site_gradient_vs_fwa_median_ratio,0.25-4,1.008,TRUE,17 sites with both gradients above 0`. That matches the sentence's "1.008 over 17 sites".
- **Old value.** `git show 15a08d58:data/...` shows line 11 as `0.925 ... 16 sites`, and so do 5c763223 (#34) and b9643ba2 (#248). The value changed only in 24234cf3 (#281, 2026-12-04), so "0.925 over 16 before #281" and the date 2026-12-04 both hold. 24234cf3's only change to 0250's logic is keeping GR as a presence species, and its commit message records exactly this move (16 → 17). The extra site therefore comes from GR's evidence rows (`grad_sites` filters `site_attr` on `site_key %in% evidence$site_visit`), which supports "with grayling's sites".
- **The sentence's other claims against 0250's code (lines 394-398, 444-448).** The median ratio is of `gradient_pct / fwa_gradient_pct` over sites where both are > 0. It passes within 0.25–4, or when NA with fewer than 5 sites. It is computed over all sites at once, not per workbook, so "taken over all sites together" and the "one workbook typed in percent … would pass" caveat still hold.
- **No other copy of the old figure.** No other copy of 0.925 is in tracked files outside `planning/`: a grep over the .md, .R and .Rmd files finds none, and finds 1.008 only in an unrelated test coordinate.
- **Markdown.** The line is a continuation of an indented list item (two-space indent) and stays valid. Its non-ASCII characters (en dash, apostrophe) match the text around it.
- **Nothing private.** The line adds no host, path, client or private-repo reference: only figures, a date and a public issue number.
