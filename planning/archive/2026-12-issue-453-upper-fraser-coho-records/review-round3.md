# Review round 3: enumeration (#453)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md` (39 headings): the prose of all 14 under Mechanisms, plus "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it" and "Secrets in Committed Files"; 22 not read.
- `code-check-r.md` (136 headings): "Read-back shape must match write-back shape", "A `data-raw/` script must load the source tree, not the installed package", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`paste()` with a zero-length argument returns length ONE, not zero", "Inside a dplyr verb, a column named like a local variable wins", "`summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "A database driver's value is not a base R type — and it fails twice", "Tests that silently do not run", "R's default curl user-agent fails on canada.ca, and the error names HTTP/2, not the agent"; "A `skip_if_not()` skips only its own `test_that()` block" in part. 123 not read, the Postgres row-order section among them (its output was cut off).
- `code-check-shell.md` (77 headings): "`curl -o` without `-L` saves the redirect page as the download"; 76 not read (the diff holds no shell script).
- `code-check-spatial.md` (101 headings): "A name is not a key: `GNIS_NAME` matches features all over BC", "A relation between FWA watershed codes is not a place", "FWA lookup area follows watershed codes, so side channels get the river's"; 98 not read.
- index, diff and changed files read from file

Private text: the added lines were searched for home and temporary paths, host addresses and ports, credentials, email addresses and network names; nothing found.

## Enumeration

**The mechanism.** A sentence, a table cell or a `reason` is written from the rule in general (what the script usually does, what the class name suggests) and is not held to each record it covers. The exceptions are the records that arrive by a named special case, by a fallback arm, or by a later step. It reaches three places: prose about a class, the `why` vocabulary, and the catch-all arm of a `case_when()`.

How the claims were tested: the changes table was rebuilt from a copy of the script and came out byte for byte the same; the one-series rule was simulated from the pinned collation script over all 77 series lost to it (624 records) and predicted moved or removed for each with no mismatch; the special cases were read record by record.

### Table 1: sentences the diff wrote or changed, and copies of a changed fact

"col1" is the Foundation's collation script at the pinned commit; "log" is `20261222_nuseds_psf_compare.txt`; "coho log" is `20261222_coho_upper_fraser_records.*`.

| # | file:line | claim | held to | verdict |
|---|---|---|---|---|
| 1 | research/nuseds_psf.md:13 | the Foundation changed no count in DFO's own fields | recomputed; the 24 that differ were all updated by DFO later | true |
| 2 | nuseds_psf.md:13–14 | merged or summed result in `max_estimate`, 56 records | recomputed: all 56 are own plus or replaced by the other series' number | true |
| 3 | nuseds_psf.md:15–16 | 420,021 of the five species, 104,529 absent | log | true |
| 4 | nuseds_psf.md:15–16 | 102,123 "belong to a series with no number in any year" | our release: 166 of them, in 8 series, do have one | **false** (F2) |
| 5 | nuseds_psf.md:17 | 397 removed, a reason for each | CSV | true |
| 6 | nuseds_psf.md:17–18 | "It moved 4,901" | same file :94–96: 656 are probably DFO's own | **false** (F1) |
| 7 | nuseds_psf.md:18 | 3,820 fill a blank unit | all 3,820 blank in ours, filled in theirs, no other move | true |
| 8 | nuseds_psf.md:19 | 8,514 of 8,658 Fraser coho the same | log | true |
| 9 | nuseds_psf.md:20–21 | 856 numberless absent records say present, Nechako 2004 among them | recomputed | true |
| 10 | nuseds_psf.md:25–29 | releases, record counts, "to 2024", DOI | dataset record and file | true |
| 11 | nuseds_psf.md:31–33 | DFO's dates settle it only for later records | `created_dtt`, `updated_dtt` | true |
| 12 | nuseds_psf.md:31 | the portal no longer lists the older release | not fetched | cannot check |
| 13 | nuseds_psf.md:35–36 | matched on `act_id`; what is compared | script | true |
| 14 | nuseds_psf.md:40–50 | the nine classes' counts and meanings | log; "in the older release" is said for no number | true |
| 15 | nuseds_psf.md:52–53 | pink judged by half; nine only in theirs, Lang Creek | recomputed | true |
| 16 | nuseds_psf.md:57–63 | the species table | log | true |
| 17 | nuseds_psf.md:69 | 5,921 rows, one each | CSV: 567+56+4,901+397 | true |
| 18 | nuseds_psf.md:74 | a blank unit is filled "from where the site lies" | col1 ~1848–1859 overrides that for some | **false for some** (F7) |
| 19 | nuseds_psf.md:75–76 | 351, 231, 56 and 36 | CSV; 36 = 31 + 5 | true |
| 20 | nuseds_psf.md:76 | "The shorter is merged or summed into the other" | 4 series, 145 records, go the other way | **false** (F3) |
| 21 | nuseds_psf.md:77–78 | dropped on conflict if one estimate, or two named chinook series | simulation: 22 such series; both named ones found | true |
| 22 | nuseds_psf.md:78–79 | reason given "when its series is gone" | the 56 changed keep their series; 36 given by name | **false** (F4) |
| 23 | nuseds_psf.md:80 | two places: 127 moved, 7 removed | CSV | true |
| 24 | nuseds_psf.md:80 | "It is kept at one" | 28 populations still sit at two or more places | **false in general** (F5) |
| 25 | nuseds_psf.md:82–84 | 315,898 to 315,501; steps 368, 20, 9 | col1 comments at 2904, 3682, 4182, 4480; the CSV's lines | true |
| 26 | nuseds_psf.md:84–86 | duplicates and two chinook entries dropped earlier; ours has one each | col1; no duplicate in ours | true |
| 27 | nuseds_psf.md:88–90 | 30 removed records differ; Kingcome 1998, 12,850 and 3,150 | recomputed | true |
| 28 | nuseds_psf.md:92 | 1,223 unknown | 656 + 567 | true |
| 29 | nuseds_psf.md:94–96 | 656: unit only, 15 waters; the code stops on a disagreement | recomputed; col1 ~2885–2894; none of the populations named for a unit change | true |
| 30 | nuseds_psf.md:97–100 | 339 of 2025, 228 in 94 series; Colvin Creek | recomputed | true |
| 31 | nuseds_psf.md:104–105 | Fraser coho: 127, 1, 6, 10; 69 fill a blank | log | true |
| 32 | nuseds_psf.md:109–115 | the five populations and ratings | both datasets | true |
| 33 | nuseds_psf.md:119–123 | the crosswalk's source, date, join key | bytes at the pinned commit | true |
| 34 | nuseds_psf.md:129–131, 133 | chinook, chum, coho, sockeye join counts | recomputed | true |
| 35 | nuseds_psf.md:132 | 33,093 pink records join to one designatable unit | 253 of them join a unit with none | **false** (F6) |
| 36 | nuseds_psf.md:135 | every coho record with a unit joins to exactly one; 294 of 2,082 name none | recomputed; all 45 coho units have one | true |
| 37 | nuseds_psf.md:136–137 | 18 units span several; chum, pink, river sockeye | log, recomputed | true |
| 38 | nuseds_psf.md:138 | join by record, because of pink | both datasets | true |
| 39 | nuseds_psf.md:139 | "carries each unit's COSEWIC status" | 65 of 431 units have one | **false** (F8) |
| 40 | nuseds_psf.md:140–143 | `CO-48` is Middle Fraser; COSEWIC kept one unit | crosswalk row; `coho_interior_fraser.md` | true |
| 41 | nuseds_psf.md:147–150 | limits | col1 inputs not in its repository | true |
| 42 | NEWS.md:4 | no count changed; most left out never had a number | rows 1 and 14 | true |
| 43 | NEWS.md:4 | "5,921 records it removed, moved or changed or that are absent for no stated reason" | as row 6 | **false** (F1) |
| 44 | NEWS.md:3 | 21 samples, none detected, two controls, Ocock Lake doubtful, range unchanged | coho log; row 63 | true |
| 45 | CLAUDE.md:282–283 | "each record the … cleaned NuSEDS removed, moved or changed" | as row 6 | **false** (F1) |
| 46 | CLAUDE.md:283–286 | the crosswalk, its join, absence is not doubt | rows 9, 33, 38 | true |
| 47 | research/README.md:15 | "what it removed, moved and changed and why where its code says" | as row 6 | **false** (F1) |
| 48 | research/README.md:15 | "how each species joins" | as row 35 for pink | follows F6 |
| 49 | research/README.md:39 | the coho row: 2 negatives, 19 untested, "a doubtful 2004 entry and a compilation" | coho log and the file's table | true |
| 50 | scripts/README.md:644–647 | 300 MB, ignored folder, pinned | 300,313,230 bytes; `.gitignore`; script | true |
| 51 | data-raw/README.md:50–55 | the two scripts, four sources, database or none | both scripts | true |
| 52 | inst/NOTICE.md:42–46 | which script writes which records | scripts | true |
| 53 | inst/NOTICE.md:50–54 | dataset, authors, date, CC BY 4.0 | the dataset's record | true |
| 54 | inst/NOTICE.md:54–55 | "quality rating of the records that differ" | the CSV has none; the ratings are of unchanged records | **false** (F9) |
| 55 | inst/NOTICE.md:57–59 | decoder unmodified, Apache 2.0 text beside it | bytes compared | true |
| 56 | inst/NOTICE.md:105–109, 147–148 | our eDNA rows; EcoCat 57613 and 59215 | coho log; the file | true |
| 57 | nuseds_psf_compare.R:3–13 | inputs, pins | script, bytes | true |
| 58 | nuseds_psf_compare.R:15–26 | the class definitions | script body; no number says "in that release" | true |
| 59 | nuseds_psf_compare.R:28–35 | the step check and what is written | script body, CSV | true |
| 60 | nuseds_psf_compare.R:86 | the `unit_filled` reason | as row 18 | **false for some** (F7) |
| 61 | coho_upper_fraser_records.R:3–6, 17–38, 44–55 | four sets, the eDNA rule, the counts it holds | script body, coho log | true |
| 62 | coho_upper_fraser_records.R:26–29 | what the published report and the lab table hold | the table is private | cannot check |
| 63 | coho_upper_fraser.md:3–9 | 52 records, dates, issues | coho log | true |
| 64 | coho_upper_fraser.md:15–18 | 14 survey records, all at or below the Nechako, none in the Stuart system | the record table | true |
| 65 | coho_upper_fraser.md:19–21 | two records above the Nechako, neither a survey | the record table | true |
| 66 | coho_upper_fraser.md:22–24 | 21 samples, 2 controls, 19 and 14 untested | coho log | true |
| 67 | coho_upper_fraser.md:25 | range takes in two groups "on compilations alone" | BOWR's one record is "doubtful" (:126, :191) | **false** (F10) |
| 68 | coho_upper_fraser.md:26–27 | NAZR and FRAN are out and have surveys | the record table | true |
| 69 | coho_upper_fraser.md:31–33, 43, 45–53 | the sets, 14/13/3/1, the eDNA rule | recounted; coho log | true |
| 70 | coho_upper_fraser.md:51 | our 2025 report's wording and caution | not held here | cannot check |
| 71 | coho_upper_fraser.md:73–76 | the 2007 strategy's quote and page | not opened; `0280` holds the words | cannot check |
| 72 | coho_upper_fraser.md:80, 115, 124 | the 31 records; the Ocock Lake verdict; the Swift and Stuart entries | the record table | true |
| 73 | coho_upper_fraser.md:131–137 | the FRAN fry | findings.md | true |
| 74 | coho_upper_fraser.md:138–141 | the Nazko counts; where was looked | NuSEDS records; findings.md | true |
| 75 | coho_upper_fraser.md:141–143 | the 1996 inventory's years | not in findings.md | cannot check |
| 76 | coho_upper_fraser.md:144–148 | Ocock Lake's report and layer | findings.md | true |
| 77 | coho_upper_fraser.md:149–153 | Kuzkwa and Kazchek; eleven inventories | findings.md | true |
| 78 | coho_upper_fraser.md:158–173 | the eDNA table, dates, 19 places, the two negatives, no sample in the six groups | coho log | true |
| 79 | coho_upper_fraser.md:174–175 | the 2026 samples | not held here | cannot check |
| 80 | coho_upper_fraser.md:179–184 | the Foundation's reading and ratings | both datasets | true |
| 81 | coho_upper_fraser.md:191–192, 197, 199–201 | BOWR, FRAN, STUL, STUR, LTRE, MIDR | the record table; :70 | true |
| 82 | coho_upper_fraser.md:194–195 | the Nazko population; "370 of 371 stream lines" | NuSEDS for the first; no database here for the second | true / cannot check |
| 83 | coho_upper_fraser.md:203–205 | the eDNA moves neither reading | coho log | true |
| 84 | coho_upper_fraser.md:209–218 | the gaps, "three" and "three more" | recounted in the record table | true |

84 rows: 14 false, one more follows a false one, 7 that cannot be checked here (one of them in part), the rest true.

### Table 2: every (action, reason, source) group of `data/nuseds_psf_changes.csv`

29 groups, 5,921 records. The source is the cited line of the collation script.

| # | action, reason (short), line | n | property tested | exceptions |
|---|---|---|---|---|
| 1 | absent, unknown | 567 | no line states a removal; the row counts leave no room | 0 |
| 2 | changed, one series per unit, 2953 | 56 | estimate takes in the other series' number | 0; the series itself remains (F4) |
| 3 | moved, blank unit filled, 2896 | 3,820 | blank in ours, filled in theirs, nothing else moved | 0 for the action; the "how" fails for some (F7) |
| 4 | moved, other run of the river, 4434 | 1 | 45165 to 45164, 1999 | 0 |
| 5 | moved, place under two ids, 1353 | 8 | all to 2618 | 0 |
| 6 | moved, two places, 3202 | 24 | 47277 at 142 to 2464 | 0 |
| 7 | moved, two places, 3742 | 1 | the script's named record | 0 |
| 8 | moved, two places, 3910 | 5 | 285 to 2463 | 0 |
| 9 | moved, two places, 3974 | 30 | 2746 to 261 | 0 |
| 10 | moved, two places, 4067 | 65 | the named population and places | 0 |
| 11 | moved, two places with repeats, 3862 | 2 | 46892 to 2466 | 0 |
| 12 | moved, name does not match, 4025 | 1 | 44577 to 44599 | 0 |
| 13 | moved, to 1994, 4396 | 10 | 1985–1994, to 45153 at 2212 | 0 |
| 14 | moved, to 1994, later removed, 4275 | 10 | 1985–1994 | 0 |
| 15 | moved, merged then moved, 2953 | 6 | population and place both change | 0 |
| 16 | moved, one series per unit, 2953 | 231 | simulated | 0 |
| 17 | moved, one series per unit, 3102 | 31 | chinook 3334, by name | 0 |
| 18 | moved, unknown | 656 | unit alone differs; no line states it | 0 |
| 19 | removed, one estimate conflicts, 3212 | 2 | 47278 at 142: 2001 conflicts, 1999 is empty | 0 |
| 20 | removed, one estimate conflicts, 3945 | 1 | 214 against 212 | 0 |
| 21 | removed, empty year, 3277 | 10 | empty, and the kept series has that year | 0 |
| 22 | removed, empty year, 3834 | 2 | 46892 at 2466, 2004 and 2005 | 0 |
| 23 | removed, two places, repeats, 3862 | 7 | 3 equal, 3 empty in both, 2006 repeats 46891 as the script notes | 0 |
| 24 | removed, repeats another population, 4151 | 5 | equal to 47189 at 129 | 0 |
| 25 | removed, repeats at another place, 3883 | 5 | equal to 46891 at 290 | 0 |
| 26 | removed, replaced, 4398 | 7 | each year is in the series moved in | 0 |
| 27 | removed, to 1994, later removed, 4275 | 2 | 1995 and 1996 | 0 |
| 28 | removed, one series per unit, 2953 | 351 | simulated | 0 |
| 29 | removed, one series per unit, 3102 | 5 | chinook 3334, by name | 0 |

## Findings

- **[severity: bug]** data-raw/nuseds_psf_compare.R:352 — (F6) The join's catch-all arm calls a unit "one designatable unit" when the crosswalk gives it none. `PKO-2` (East Howe Sound-Burrard Inlet) has a blank `du_number` and the comment "No corresponding DU", so `distinct(dec, u, du_number)` holds one row for it and it falls through to `TRUE`. 253 pink records of 13 populations are counted that way. research/nuseds_psf.md:132 therefore publishes 33,093 where 32,840 join to one, and has no column for the 253; the log's record and population tables carry the same error. No record of the other four species is affected.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things" ; code-check.md "A proxy is not the property"
- **[severity: bug]** research/nuseds_psf.md:17 — (F1) "It moved 4,901" makes the Foundation the mover of all of them, but :94–96 says 656 are probably DFO's own changes between the releases. The number that can be laid to the Foundation is 4,245. Copies: NEWS.md:4 ("the 5,921 records it removed, moved or changed"), CLAUDE.md:282–283 ("removed, moved or changed") and research/README.md:15 ("what it removed, moved and changed"). Both the In brief bullet and the CLAUDE.md sentence were changed by earlier rounds.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: bug]** research/nuseds_psf.md:15 — (F2) 102,123 absent records "belong to a series with no number in any year" is true only of the older release. In the release we publish, 166 of them, in 8 series, do have a number: chum Atnarko (65), Mosquito Creek (63) and Spiller (1); chinook Taaltz (7); sockeye Taaltz (7); odd-year pink Canoe Creek (8), Babine Section 1–3 (11) and Taaltz (4). The class table (:48) and the script header say "in the older release"; the brief does not. The class rule was changed by earlier rounds.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: bug]** research/nuseds_psf.md:76 — (F3) "The shorter is merged or summed into the other" is false for four series the script reverses by name, 145 moved records: chum 47928 (43) into 47925 (8), coho 41342 (46) into 41343 (18), chinook 40023 (37) into 40024 (35) and chinook 3306 (19) into 3320 (2). In each the longer one went into the shorter. The sentence was changed by earlier rounds.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** research/nuseds_psf.md:78 — (F4) "We gave this reason to a record when its series is gone and another of its unit is at the same place" does not describe all the records counted in the bullet. The 56 changed records keep their series and got the reason because their estimate takes in another's; the 36 of chinook 3334 got it by name; and where our unit is blank the script matched on species. Changed by earlier rounds.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** research/nuseds_psf.md:80 — (F5) "A population recorded at two places … It is kept at one" reads as a rule. It holds for the six populations the script names. 28 populations still sit at two or more places in the Foundation's set (chinook 46891 at two, coho 46582 at seven), and the script says of some that it leaves the data as is.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: bug]** research/nuseds_psf.md:139 — (F8) "The crosswalk carries each unit's COSEWIC status as of early 2023": 65 of its 431 units have one (chinook 34, sockeye 26, coho 5, chum and pink none). A reader who joins on it gets a blank for most units and may read it as not at risk or not assessed.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things"
- **[severity: fragile]** data-raw/nuseds_psf_compare.R:86 — (F7) The `unit_filled` reason, written on 3,820 rows of `data/nuseds_psf_changes.csv` and repeated at research/nuseds_psf.md:74, says a blank unit is filled from the census sites or "from where the site lies". For coho 7776 at Jenny Bay West Creek (4 records) the script overrides the unit the site lies in, on the population's name. Chum 7769 (8), sockeye 46279 (12) and sockeye 3438 (7) lie outside the unit they were given and were reached by a buffer. 359 records of 21 populations had their unit chosen among overlapping ones by name or timing.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** inst/NOTICE.md:54 — (F9) The attribution says these files carry the "quality rating of the records that differ". `data/nuseds_psf_changes.csv` has no rating; the ratings carried are in the two research files and the log, for upper Fraser coho records that are the same in both sets. So the notice misstates what was taken under CC BY 4.0.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** research/coho_upper_fraser.md:25 — (F10) "takes in two groups on compilations alone": the file's own verdict on BOWR's only record is doubtful (:126, :191), not compilation; only WILL rests on one. research/README.md:39 has it right.
  - **Rule:** code-check.md "One fact derived twice"
