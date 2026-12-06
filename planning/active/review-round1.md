# Review round 1 for #357 (2026-12-06)

## Checklist read

- code-check-python.md: in full (index and full text; no Python changed in the diff, so nothing in it applies).
- code-check.md: the headings "One fact derived twice" (in full), and by heading name "Verification that reads its own output", "A guard's scope, escape hatches, and remedies", "Written data outlives the fix" and "Serialization loses meaning silently" applied from their index lines.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: index only; no R, shell or spatial code changed.
- feature-workflow.md (public-repo text) and the repo CLAUDE.md "One discipline: everything here is public": applied for finding 1.

Probes made: every verdict row parsed (73 rows, 7 columns, JSON valid); each of the 20 new rows read against `do_patch`, `do_replace`, `do_merge_items` and `main`; the live Zotero state read by Web API GET (items, collections, relations, children, md5, trash); the OCR files re-measured with `pdftotext` and `qpdf`; the logs read; GitHub code search and `gh repo view` for the dropped keys and the repository visibilities.

## Verified clean

- All 20 rows are valid for their action. `merge-items` rows keep an item holding a stored PDF (9Z6EGR6J, RBDH3LCK, IQ89I7BK, 6ZUC5LL6, MPCCFG2S). The `patch` values equal the server's own form (single `dc:replaces` as a string, lists in the server's order), and the noop log reads 73 rows, 0 not done. The seven `replace` rows name each item's own child scan (live state: new PDFs md5 9acadb43, 978a50c5, 7ba977c8, 3c29e821 and the others match the local files).
- 10 dropped into 8 kept: confirmed (6GXE6L6W, A56NJA3Z, MK6VKBZX, 8B9ZE8HK, XRGIV3UI, B4XUZZ6P, WZJXVVJL, XBVCXFAG, 9ST67T5H, PBJ87XTR; all `deleted` now). Kept items hold the unions of collections and the `dc:replaces` relations the table says.
- Word counts (1,727; 9,269; 2,859; 19,294; 125; 175; 14,806) and page counts reproduce from the local OCR files. Store counts 49 to 56 and 505 to 511 (8 added; 1 and 2 dropped) match the update logs, and each push log ends "Manifest updated".
- No tracked file outside `planning/archive/`, `scripts/logs/` and `planning/active/` names a dropped key or item key except the three notes in `data/sockeye_kokanee_members.csv` and the verdict rows. The key `cosewic2017COSEWICassessment` exists on BSV85PJ2 and `0270 --dry-run` finds all 35 members.
- "Cited nowhere" claims for `schell2003BriefOverviewa`, `ministryofenvironment2008Reconnaissance1a`, `moe2019StreamInventory` and the Coxson dropped key hold under GitHub code search; the Ericksen kept key is the one `nrp-nutrient-loading-2025` cites (search hits for the dropped spellings were the kept key matched loosely: the file text shows only `ericksen_etal2009Statuskokaneeb`).

## Findings

1. **[security]** `data/zotero_attachment_verdicts.csv:57` and `:62`, and `planning/active/findings.md:12`, `:13` and `:130`, name private repositories in a public repo; findings.md:130 does so in the `name#N` form and with a project-number and client slug. Checked with `gh repo view`: four of the six repositories named are PRIVATE (the Skeena-region report repo named at csv:57 and findings.md:13, :31 and :130; the nutrient-loading report repo named at csv:62 and findings.md:12; the FWCP fish-passage progress-update repo at findings.md:130, whose name carries a project number and the client's programme; the Peace 2023 proposal repo at findings.md:130). Only the two public repos are fine to name. The repo's rule is no links to private repositories and no client or project identifiers in tracked text, planning included since 2026-10-16; the feature-workflow rule says describe in words, and not even `owner/private-repo#N` as provenance. Fix: say "a report's committed bibliography" or "one report" in the verdict `why` text and the decision table, and drop the private `name#N` list in findings.md:130 (the issues themselves are the record). The collection name `wedzin_kwa_chinook` at findings.md:31 is a Zotero collection, already named in `scripts/README.md:189`, so it is not part of this finding.
   - **Rule:** none (CLAUDE.md "One discipline: everything here is public"; feature-workflow.md "Public-repo text describes the package, and points nowhere private")

2. **[bug: wrong claim]** `data/zotero_attachment_verdicts.csv:57`, `planning/active/findings.md:13` and `NEWS.md` (the new entry, "merged on the newer key") call the kept Gottesfeld and Rabnett key "the newer key". By the Web API the kept item ZVQW88AW (`gottesfeld_rabnett2007SkeenaFish`) has date 2007 and dateAdded 2022-11-09; the dropped MK6VKBZX (`...2008SkeenaFish`) has date 2008 and dateAdded 2026-02-11. Both year and add date make the dropped one the newer, so the sentence is false for this pair (it holds for the Pearce pair only by key format: both items were added 2024-01-19). Say what the choice was (the key more repositories cite; the one this repository's evidence rows cite) and drop "newer" from NEWS, which generalises it to "a pair whose both keys are cited ... is merged on the newer key".
   - **Rule:** code-check.md "One fact derived twice"

3. **[fragile: overclaim]** `NEWS.md` new entry, three sentences stated wider than the verdicts and findings show:
   - "each keeping the key a report cites": the Coxson kept key `coxson_etal2020Ecosystemimpact` is cited by no report (GitHub code search finds it only in this repository's member file), and the Site Card Field Guide kept key is cited by `research/field_gradient.md`, not a report.
   - "each citing repository has an issue naming the swap": findings.md:130 says repositories holding a dropped key only as a stale `.bib` entry were not filed (four named there), and the GitHub search finds `moe2020StreamInventorya` in one more report's `references.bib`. "Each repository whose committed text cites a dropped key" would be true; "each citing repository" is not.
   - "the other two differ by capture": TISWFWZ2 does (a different 2024 snapshot); RM99UAKK holds no snapshot and was left because a report cites its key (findings.md "Left separate"). Fix by naming each reason, or by "the other two stay".
   - **Rule:** code-check.md "One fact derived twice" (a quantifier checked against the producer of its set; see agent-operations "Treat `every`, `each`, `all N` ... as words to check")

4. **[fragile]** `planning/active/progress.md:13` and `:17` carry a home-relative checkout path (`~/Projects/repo/knowledge`) in the resume block, which is committed in a public repo whose CLAUDE.md says `planning/` carries no home paths from 2026-10-16. It is the parked baseline's resume text, not data; remove it at the archive step, or write the repo root as "the repository root". (Older archives hold the same string and are left as they were.)
   - **Rule:** none (CLAUDE.md "One discipline: everything here is public")

## Not findings (accepted per brief)

Issues filed in other repos and knowledge#385 are outside the diff; items trashed by `merge-items` keep their children `deleted = 0` (confirmed: e.g. 75GQ6DVS, CZJQVBTD read live under a trashed parent); older logs and `planning/archive/` untouched.

index, diff and changed files read from file
