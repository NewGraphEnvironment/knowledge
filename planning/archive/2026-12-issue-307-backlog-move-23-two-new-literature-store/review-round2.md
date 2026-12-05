# Code check, round 2 (#307 carrying #304)

## Checklist read

- code-check-python.md: in full. The diff has no Python, so nothing applies.
- code-check.md: the opening prose of all fourteen H3s under `## Mechanisms`, without the `|` table rows. Read in full: "A proxy is not the property", "A guard's scope, escape hatches, and remedies", "Written data outlives the fix" and "Documentation Staleness". About 25 stand-alone headings were not read, because none of their tools or shapes is in the diff.
- code-check-r.md: index lines only. I opened no section, because the script's R shapes (`curl_fetch_disk` status, md5 pin, `ifelse` on non-NA logicals, radix sort) were read in round 1 and have not changed. About 155 headings were not read.
- code-check-shell.md: none read (about 110 headings). The diff has no shell code.
- code-check-spatial.md: none read (about 120 headings). The diff has no spatial code.

How this round was checked:

- `git show 4381bdd0` and the current `research/kokanee_sockeye.md` and `data-raw/kokanee_presence_rules.R`, read from file.
- I recomputed from link's `measures.csv` at v0.95.1 (md5 matches the pin):
  - the 8 groups in the 91 with no lake record;
  - the 11 undecided and their columns;
  - the ten groups with sockeye-lake records and nothing above a barrier, and the five of them present;
  - ADMS and DRIR's `SK` rows;
  - the 11 `SK`-only groups;
  - MIDR, OSPK, PARA, LHAF, LPCE and TABR.
- I read link v0.95.1's `R/lnk_presence_measures.R` (`pm_lake`, `known_sockeye_lake`, `n_ko_no_lake`, `in_hist_zone`) and `R/lnk_barriers_unify.R` (falls and user-definite use `all_species_arr`).
- I read the Nelson 1968 p. 1, Wood et al. 2008 p. 1 and Wilson 2021 p. 3 passages on their PDFs.
- I read `scripts/logs/rag/20261204_query_sockeye_kokanee.log`.

## Findings

- **[severity: bug]** research/kokanee_sockeye.md:104. The reworded sentence says a query of this collection's store "for a minimum lake size or number of records returned only the document below" (Holtby and Ciruna 2007). The log does not show that.
  - `scripts/logs/rag/20261204_query_sockeye_kokanee.log` Q3 returned 10 rows from five documents:
    - the reconnaissance standard, 3 rows;
    - Shortreed et al. 2001, 4 rows;
    - Holtby and Ciruna 2007, 1 row;
    - McCart 1970, 1 row;
    - Nelson 1968, 1 row.
  - The reconnaissance standard's p. 73 row is itself a "minimum" (one overnight net).
  - What the log supports is that no hit other than Holtby and Ciruna states a threshold for a population. The sentence as written states a search result the log contradicts.
  - **Inside round 1's fix:** yes (finding 3, the search behind "no source found")
  - **Rule:** none
- **[severity: fragile]** data-raw/kokanee_presence_rules.R:100. The comment still reads `# also lake-resident SK records above a barrier`.
  - Round 1's finding 1 named this exact line ("The comment at script line 100 makes the same claim").
  - The fix corrected the log label (line 127) and the research file, but not this comment.
  - `sk_above` (line 99) tests only `sk$n_above_barrier > 0`. The file has no lake test for `SK` (`rearing_lake_ha`, and so `n_ko_no_lake`, are KO only in link's `pm_lake`). DRIR, one of the two groups the variant adds, has no `SK` lake record.
  - The script now contradicts its own log line and the research file it feeds.
  - **Inside round 1's fix:** yes (finding 1, fixed in two of its three places)
  - **Rule:** code-check.md "A proxy is not the property"

## Checked and clean (round 1's other fixes)

- **Finding 2, link's lake-above-barrier alternative:**
  - The table row now names it as the nearest the file comes.
  - "8 of the 91 groups in that row have no lake record" holds: CANO, FINL, INGR, KHOR, LOMI, OSPK, PARA, TOOD.
  - "a lake above that barrier" matches `pm_lake`: any lake upstream of the KO barrier below the record.
- **Finding 4, barriers:** "a falls blocks every species, so a barrier that blocks one blocks the other" holds. Falls and user-definite barriers both get `all_species_arr` at v0.95.1, and KO and SK share 0.15.
- **Finding 5, Wilson:** "the native kokanee of the reservoir diverged from the Thutade Lake population" matches wilson2021 p. 3 ("native Williston Reservoir Kokanee diverged from the Thutade Lake population").
- **Finding 6, Wood et al.:** "set out the hypothesis" matches p. 1 ("The 'recurrent evolution' (RE) hypothesis claims ..."). The paragraph's lead, "not two lineages", is consistent with the same abstract's "polyphyletic lineages". Nelson's "supports ... hypothesis" matches his p. 1.
- **Finding 7, the ten groups:** "the ten groups with records in known sockeye lakes and none above any barrier" is the script's line-73 set. BOWR, CLAY, FRAN, FRCN and HORS are those of the ten present by `lake_other`.
- **Finding 8, unresolved lakes:** the added clause matches `coalesce(lw.sockeye, ls.sockeye, false)`.
- **Finding 1, the `SK` variant (research file):**
  - The In brief, the table label and line 159 now say the variant has no lake test.
  - DRIR's `SK` row has `n_lake_records` 0.
  - ADMS and DRIR are the two added, and the 11 `SK`-only groups (ATNA … UNTH) match.
- **Other counts:**
  - the undecided are as listed: all have `n_above_barrier` 0, so line 138's "no lake record and no record above a barrier" holds for the six;
  - 117/91/82;
  - drops 72;
  - MIDR (2 of 2 lake records in sockeye lakes), and OSPK and PARA (1 site each);
  - LHAF, LPCE and TABR (no lake record, nothing above a barrier, 2 or more sites).
  - The committed log was written at the fix commit's time and carries the fixed labels.
- **The other changed files** (CLAUDE.md, inst/NOTICE.md, research/README.md, scripts/README.md, the `QUOTED_DEFAULT` line, planning/backlog.md): nothing new beyond round 1's check.

index, diff and changed files read from file
