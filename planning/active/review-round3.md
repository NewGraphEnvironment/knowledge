## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 headings under Mechanisms; also "Documentation Staleness", "A preview flag is only safe if it previews", "Percent-encode a URL at construction, not at consumption", "Secrets in Committed Files" and "Test the cold/create path of idempotent code, not just the warm no-op". 19 read, 20 not.
- code-check-r.md: "Copy a live SQLite database with its `-wal`", "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write side effect". 2 read, 136 not.
- code-check-shell.md: "Paths", "A list read page by page repeats an item when the list grows between pages". 2 read, 75 not.
- code-check-spatial.md: none read, 103 not; the diff uses no spatial tool.

index, diff and changed files read from file

## Enumeration

### A. Every sentence and reason cell the branch wrote or changed

121 rows, from the added lines of the diff outside planning/ and scripts/logs/. A row covers one claim, or the claims of one cell. "Cited" means found in a document, or in this repository's evidence or research, by the saved search; which outside document cites which key is not given here.

| where | claim | measured against | verdict |
|---|---|---|---|
| NEWS.md:3 | 23 works held two or three times, now one record each | merge rows against local Zotero database, read through 0270's guarded copy: 24 records trashed, 23 kept live (one group of three) | holds |
| NEWS.md:3 | the Missinka record holds that report, not a lake inventory of the same project | AQQGPKSX's one live PDF, Q8TZJJG2: 70 pages, title page names the Missinka inventory; 9U26CVS5 is on J3VG32IZ, same client and consultant | holds |
| NEWS.md:3 | no citation key changed | 225 keys saved before the merges against the database now: 0 differ | holds |
| NEWS.md:3 | verdicts on 39 groups; the other 67 are #521 | 39 rows; the script's 83 groups now less 16 in scope = 67; issue #521 is open and says 67 | holds |
| NEWS.md:4 | 0270 reads the profile Zotero marks as default, where it took the first in the folder | both versions of `base_attachment_path()` read | holds |
| CLAUDE.md:235-237 | the table's content; the script exits 1 on a group with no verdict or a merge not carried out; `--detail` prints titles | script read; run: exit 0, 16 of 16 settled, 0 not carried out | holds |
| scripts/README.md:198-199 | what the script lists, its exit 1, `--detail` to the terminal only | script read | holds |
| scripts/README.md:707 | the base folder is read from the profile `profiles.ini` marks as default | code read | holds |
| research/README.md:11 | the groups 51 merged, 4 let go; the personal library 16 carried, 271 kept; the file covers the duplicates | triage table counted: 4 discard, 271 keep; 51 and 16 as before the branch; section present | holds |
| research/zotero_libraries.md:5-7 | what each issue in the header was | #477, #483, #484, #495, #482 against the verdict rows, merge rows and code | holds |
| research/zotero_libraries.md:10-11 | which script and table produced the duplicates | as committed | holds |
| research/zotero_libraries.md:20-21 | 597 held, 271 stay | triage table: 597 `present`, 271 `keep` of 868 | holds |
| research/zotero_libraries.md:18-19 (paragraph changed by round 1; this clause not) | "15 rows record that a satellite file need not be kept" | group rows whose reason starts `same document:`: 15 on origin/main, 16 on this branch | FALSE, finding 1 |
| research/zotero_libraries.md:96 | 595 and 273 on 2026-12-21, 597 and 271 since #477 | both versions of the table counted | holds |
| research/zotero_libraries.md:120 | what stays: 271 | counted; 123 + 146 + 2 = 271 | holds |
| research/zotero_libraries.md:123-125 | two more stayed; two others stayed until 2026-12-24, and both now read `present` | 8D6IEC4I and RZ4AH385 are `present` on AQQGPKSX by the PDF's md5 | holds |
| research/zotero_libraries.md:138-139 | why duplicates matter; what the script joins on | script's `groups()` read: DOI, title and year, PDF md5 | holds |
| research/zotero_libraries.md:140 | 106 groups of 225 records among 2,586 | saved snapshot: 106 and 225; 2,563 live now + 24 trashed - 1 new = 2,586 | holds |
| research/zotero_libraries.md:140-141 | in 39 a store reads a copy; the other 67 are #521 | as NEWS | holds |
| research/zotero_libraries.md:145 (merged, reworded by round 2) | 24 into 23, with their collections, and a file where the kept one lacked the document; another copy stayed behind | collections of every kept record hold the union; 4 files moved to 3 records; the 3 pairs of different bytes share 98.2 to 100 % of 5-word runs, the rest a cover page or a download footer | holds |
| research/zotero_libraries.md:146 (left) | 10 both keys cited, 2 different report ids, 1 note | 10 + 2 + 1 = 13 rows; ids 61991/62087 and 3535/2239/676; 8YL29334 and ZBQX4NDZ each hold a note. In 3 of the 10 a third or fourth record is not cited | holds, but see finding 3 |
| research/zotero_libraries.md:147 (different) | what the three groups are | PDFs opened: one shared file; 121 and 413 pages; ids 1888/1889 with one shared file | holds |
| research/zotero_libraries.md:149-150 | three of the 39 were different works | 3 `different` rows | holds |
| research/zotero_libraries.md:151-152 | where a report cites one copy that copy is kept; every repository searched; keys the same | saved search of the organisation and local checkouts: no record merged away has a citation in text; keys compared, 225 of 225. The search was read, not rerun | holds |
| research/zotero_libraries.md:153-154 | the report id moves, or 0153 files the report again | before and after ids read with 0153's `RID_RE`: every id on a trashed record is on its kept one (6 given); 0153 searches by that id | holds |
| research/zotero_libraries.md:155-156 | the table holds every verdict; the script exits 1 on a new group with no verdict | script read and run | holds |
| data-raw/zotero_duplicate_groups.py:5-12 | what it lists, and why a match is only a lead | code read; the three `different` rows | holds |
| data-raw/zotero_duplicate_groups.py:14-16 GROUPS | live central records, standalone attachments aside, chained joins | `main()` and `groups()` read | holds |
| data-raw/zotero_duplicate_groups.py:17-18 SCOPE | the build lines of scripts/README.md | `stores()` read | holds |
| data-raw/zotero_duplicate_groups.py:19-27 VERDICTS (changed by rounds 1 and 2) | the three verdicts; when a group is settled; when a merge is carried out | `left`, `todo` and `read_table()` read: each as written | holds |
| data-raw/zotero_duplicate_groups.py:29-33 INPUT, OUTPUT (changed by rounds 1 and 2) | inputs; exit 1 on either, 2 on a refused table; `--detail` prints titles | read; default run printed no title | holds |
| data-raw/zotero_duplicate_groups.py:42-140, function docstrings and comments (4) | store map, connected components, 0153's id reader, no Web API call on load | read | holds |
| scripts/0270-habitat-collection-build.py:147-149 docstring | default profile's folder, None where it sets none; none marked: the one folder set; refused where they differ | code read; cases ax to be | holds |
| scripts/0270-habitat-collection-build.py:153, :154 comments | an absent file reads as no section; an absolute Path replaces the folder | `configparser.read` and `os.path.join` behaviour; cases bd and be | holds |
| scripts/0275-zotero-attachments-tidy.py:298 comment (added by round 1) | a replacement on a record since merged away is done | row 184: 3UNU9UVQ and its original trashed; 5S9NHZV2 live on GQU3NN9Y | holds |
| data-raw/zotero_upload_check.py:6-8 docstring | the file also checks 0270's choice of profile | cases ax to be present | holds |
| data-raw/zotero_upload_check.py:109-115 docstring | what cases ax to be test | each case's call read against its sentence; 57 of 57 pass | holds |
| data-raw/zotero_upload_check.py:1118-1174, docstrings of `support()` and `reads()` | what each builds and asserts | read | holds |
| data/zotero_duplicate_groups.csv:2 | the same PDF, byte for byte; neither key is cited, and the kept record… | md5s equal; three authors on the record; no citation in text | holds |
| data/zotero_duplicate_groups.csv:3 | the same PDF, byte for byte; neither key is cited, and the kept record… | md5s equal; four authors; 6ZI6VRMI moved | holds |
| data/zotero_duplicate_groups.csv:4 | one paper (one DOI); the kept key is the cited one, and takes the only… | one DOI; MDM2R2T3 was the only PDF and is moved; kept key cited | holds |
| data/zotero_duplicate_groups.csv:5 | one report (title, authors and year); the kept key is cited and holds … | title, authors, year equal; one PDF, on the kept record; cited | holds |
| data/zotero_duplicate_groups.csv:6 | two EcoCat reports, 52094 (Whittier Creek) and 51903 (an unnamed lake)… | ids 52094 and 51903; share md5 9cc26af2, whose title page is the lake's | holds |
| data/zotero_duplicate_groups.csv:7 | one web page; the kept key is cited and holds the only files | one address; files only on the kept record; cited | holds |
| data/zotero_duplicate_groups.csv:8 | one paper (one DOI); the kept record holds the only PDF | one DOI; one PDF, on the kept record | holds |
| data/zotero_duplicate_groups.csv:9 | the same PDF, byte for byte; the kept key is the cited one; the report… | md5s equal; 3HK7KC49 and 5S9NHZV2 moved; cited | holds |
| data/zotero_duplicate_groups.csv:10 | one paper (one DOI) on three records; the kept key is the cited one an… | one DOI on three; kept PDF is the journal's (14 pages), the other 15 pages with a cover; cited | holds |
| data/zotero_duplicate_groups.csv:11 | our reports or this repository's evidence and research cite both keys … | saved search: every record's key is cited in a document or in this repository's evidence or research | holds |
| data/zotero_duplicate_groups.csv:12 | our reports or this repository's evidence and research cite both keys … | saved search: every record's key is cited in a document or in this repository's evidence or research | holds |
| data/zotero_duplicate_groups.csv:13 | the same PDF, byte for byte; neither key is cited, and the kept record… | md5s equal; id 3377 and the map on the kept record | holds |
| data/zotero_duplicate_groups.csv:14 | our reports or this repository's evidence and research cite both keys … | saved search: every record's key is cited in a document or in this repository's evidence or research | holds |
| data/zotero_duplicate_groups.csv:15 | one report filed in EcoCat twice (61991 and 62087), each with its own … | one PDF md5, two data files, ids 61991 and 62087 | holds |
| data/zotero_duplicate_groups.csv:16 | one letter, in two versions, filed in EcoCat three times (676, 2239 an… | three ids, two distinct files | holds |
| data/zotero_duplicate_groups.csv:17 | one paper (one DOI, the same saved page); the kept key is the cited on… | one DOI, one saved page by md5, no PDF; cited | holds |
| data/zotero_duplicate_groups.csv:18 | our reports or this repository's evidence and research cite both keys … | saved search: every record's key is cited in a document or in this repository's evidence or research | holds |
| data/zotero_duplicate_groups.csv:19 | the same PDF, byte for byte, but the record that would be trashed hold… | md5s equal; each record holds one note | holds |
| data/zotero_duplicate_groups.csv:20 | our reports or this repository's evidence and research cite both keys … | saved search: the others' keys are cited; GGQI5PI7's stands only in a bibliography file, in no document | FALSE for one record, finding 3 |
| data/zotero_duplicate_groups.csv:21 | the same PDF, byte for byte; neither key is cited, and the kept record… | md5s equal; title as on the PDF's first page | holds |
| data/zotero_duplicate_groups.csv:22 | the same PDF, byte for byte; neither key is cited, and the kept one is… | md5s equal; in data/habitat_modelling_members.csv | holds |
| data/zotero_duplicate_groups.csv:23 | one report; neither key is cited, and the kept PDF (146 pages) holds a… | 146 and 141 pages; every 5-word run of the other is in the kept PDF | holds |
| data/zotero_duplicate_groups.csv:24 | one dataset (one address); neither key is cited or holds a PDF, and th… | one address, no PDF on either, one note on the kept record | holds |
| data/zotero_duplicate_groups.csv:25 | the report (121 pages) and its site data (413 pages): two documents of… | 121 and 413 pages; report and field forms of one study | holds |
| data/zotero_duplicate_groups.csv:26 | our reports or this repository's evidence and research cite both keys … | saved search: the others' keys are cited; JQ79N33U's stands only in a bibliography file, in no document | FALSE for one record, finding 3 |
| data/zotero_duplicate_groups.csv:27 | one species summary; the kept record holds the only files | files only on the kept record | holds |
| data/zotero_duplicate_groups.csv:28 | our reports or this repository's evidence and research cite both keys … | saved search: every record's key is cited in a document or in this repository's evidence or research | holds |
| data/zotero_duplicate_groups.csv:29 | one report (title, authors and year); the kept key is the cited one; n… | title, authors, year equal; no PDF; cited | holds |
| data/zotero_duplicate_groups.csv:30 | the floodplain maps of two rivers, EcoCat reports 1888 and 1889, that … | ids 1888 and 1889; one shared statement file | holds |
| data/zotero_duplicate_groups.csv:31 | the same PDF and workbook, byte for byte; neither key is cited, and th… | PDF and workbook md5s equal; author and firm on the record | holds |
| data/zotero_duplicate_groups.csv:32 | our reports or this repository's evidence and research cite both keys … | saved search: every record's key is cited in a document or in this repository's evidence or research | holds |
| data/zotero_duplicate_groups.csv:33 | one guidebook: the address on the other record serves this edition (se… | title page reads second edition, version 2.1, August 1998, 79 pages; cited in data/literature_evidence.csv. The other record's address was not fetched | holds |
| data/zotero_duplicate_groups.csv:34 | our reports or this repository's evidence and research cite both keys … | saved search: the others' keys are cited; TV74532E's stands only in a bibliography file, in no document | FALSE for one record, finding 3 |
| data/zotero_duplicate_groups.csv:35 | one report, 71 pages; neither key is cited, and the kept PDF is the sc… | both 71 pages; 20,428 words of text against 0 | holds |
| data/zotero_duplicate_groups.csv:36 | our reports or this repository's evidence and research cite both keys … | saved search: every record's key is cited in a document or in this repository's evidence or research | holds |
| data/zotero_duplicate_groups.csv:37 | one paper (one DOI); the kept key is cited and holds the only PDF | one DOI; one PDF, on the kept record; cited | holds |
| data/zotero_duplicate_groups.csv:38 | one paper (one DOI), two downloads of the same 21 pages; the kept key … | one DOI; both 21 pages, 99.9 % of 5-word runs shared; cited | holds |
| data/zotero_duplicate_groups.csv:39 | one report (title, authors and year); the kept key is cited and holds … | title, authors, year equal; one PDF; cited | holds |
| data/zotero_duplicate_groups.csv:40 | the same PDF, byte for byte; neither key is cited, and the kept record… | md5s equal; title page March 1998; id 39339 | holds |
| data/zotero_attachment_verdicts.csv:211 (AQQGPKSX, split) | #477: a lake inventory, not the Missinka River report this record is; … | PDFs opened: 9U26CVS5 is the lake inventory; the river report is 70 pages; J3VG32IZ carries no report id | holds |
| data/zotero_attachment_verdicts.csv:212 (RNTR3EHK, patch) | #483: filed by subject, in species/chinook and not Fisheries itself… | collection RXNFPBPH is species/chinook; the record sits there alone | holds |
| data/zotero_attachment_verdicts.csv:213 (TEEK5HKA, patch) | #495: the place names capitalised, as the report's title page prints t… | the live title equals the row; title page prints the names capitalised | holds |
| data/zotero_attachment_verdicts.csv:214 (Z6PQNRMJ, patch) | #482: EcoCat report 15924's id was carried only by 25MBK2XE, merged in… | id 15924 was on 25MBK2XE only; now on the kept record | holds |
| data/zotero_attachment_verdicts.csv:215 (Z6PQNRMJ, merge-items) | #482: 25MBK2XE (macdonaldl_b_;leonef_n_;rowlandd_e_1995SalmonWatershed… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:216 (2D7KRWN3, patch) | #482: EcoCat report 14725's id was carried only by BG2EU9CJ, merged in… | id 14725 was on BG2EU9CJ only; now on the kept record | holds |
| data/zotero_attachment_verdicts.csv:217 (2D7KRWN3, merge-items) | #482: BG2EU9CJ (dwbforestryservicesltd__hooftt_aitkenb_2007FishPassage… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:218 (39748VG5, merge-items) | #482: AKH7L3Z3 (carr-harris_etal2015JuvenileSalmona): one paper (one D… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:219 (NCS2F8F8, merge-items) | #482: 3FBEEBF7 (hagen_etal2015Criticalhabitatsa): one report (title, a… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:220 (3LTG78IH, merge-items) | #482: SEGZMQ96 (speciesregistrycanada2020BullTrouta): one web page; th… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:221 (XT8HKKYW, merge-items) | #482: 3MDQERTJ (kuparinen_etal2012Increasingbiologicala): one paper (o… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:222 (GQU3NN9Y, patch) | #482: EcoCat report 2477's id was carried only by 3UNU9UVQ, merged int… | id 2477 was on 3UNU9UVQ only; now on the kept record. The `extra` note (changed by round 2) says 6 of 9 not attached: 9 less 3 held | holds |
| data/zotero_attachment_verdicts.csv:223 (GQU3NN9Y, merge-items) | #482: 3UNU9UVQ (rjaforestryltd_1997FishFish): the same PDF, byte for b… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:224 (NDTB37G6, merge-items) | #482: 3XFEFP3L (wang_etal2012ClimateWNAHigh): one paper (one DOI) on t… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:225 (NDTB37G6, merge-items) | #482: U37AMQK6 (wang_etal2012ClimateWNAHigha): one paper (one DOI) on … | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:226 (6SUFRMIP, merge-items) | #482: 9XTJQGVI (mcelligott1999Reconnaissance1): the same PDF, byte for… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:227 (XM35MVB6, patch) | #482: replaces 7ZZ434VW (finnegan_etal2005Controlschannela), whose col… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:228 (7ZZ434VW, patch) | #482: replaced by XM35MVB6 (its row above)… | trashed, and XM35MVB6 names it | holds |
| data/zotero_attachment_verdicts.csv:229 (ASZK9ARI, patch) | #482: EcoCat report 51883's id was carried only by QQBA6WDX, merged in… | id 51883 was on QQBA6WDX only; now on the kept record | holds |
| data/zotero_attachment_verdicts.csv:230 (ASZK9ARI, merge-items) | #482: QQBA6WDX (gordonmackinnon2007BCMoE): the same PDF, byte for byte… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:231 (BID734MC, merge-items) | #482: YAI969NG (lewisLiteratureReview): the same PDF, byte for byte; n… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:232 (C2QDHEWH, merge-items) | #482: PH4TJMKJ (walters_etal2008ReportSkeenaa): one report; neither ke… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:233 (SBKCKGTD, patch) | #482: replaces C5IDAFLR (pacificsalmonfoundation2025SpawnerAbundance),… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:234 (C5IDAFLR, patch) | #482: replaced by SBKCKGTD (its row above)… | trashed, and SBKCKGTD names it | holds |
| data/zotero_attachment_verdicts.csv:235 (VJJWKPSP, merge-items) | #482: DSZWGRV4 (bcspecies&ecosystemexplorer2020Salvelinusconfluentusb)… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:236 (H8IMD55M, patch) | #482: replaces VYPSAA94 (williamson_zimmerman2005Region7aa), whose col… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:237 (VYPSAA94, patch) | #482: replaced by H8IMD55M (its row above)… | trashed, and H8IMD55M names it | holds |
| data/zotero_attachment_verdicts.csv:238 (J4PZEYXB, patch) | #482: EcoCat report 13641's id was carried only by HJPQWCZG, merged in… | id 13641 was on HJPQWCZG only; now on the kept record | holds |
| data/zotero_attachment_verdicts.csv:239 (J4PZEYXB, merge-items) | #482: HJPQWCZG (macjedrzejczyk20082007Stream): the same PDF and workbo… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:240 (Z8QAMA2U, merge-items) | #482: IXYZ76XT (ministryofforests1998FishstreamIdentification): one gu… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:241 (ZHKFI5KG, merge-items) | #482: JGA3YU86 (Reconnaissance1_20000FishFishHabitatInventoryResamplin… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:242 (XHX7NSFF, merge-items) | #482: L7KHAN38 (roni_etal2002ReviewStream): one paper (one DOI); the k… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:243 (MM24QJI6, merge-items) | #482: PXERPTZG (sharpe_etal2019Estuaryhabitata): one paper (one DOI), … | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:244 (Y5IPZGTP, merge-items) | #482: UNG34SMQ (shrimpton_etal2012Geneticanalysis): one report (title,… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_attachment_verdicts.csv:245 (UVBMU94P, merge-items) | #482: ZE2H9F42 (zemlak_langston1995FishSpecies): the same PDF, byte fo… | as the group's reason above; end state read in the database: trash, parent of moved files, collections, `dc:replaces` | holds |
| data/zotero_library_triage.csv:76 (C885QIV2) | reason: the central copy holds the journal's PDF; the record with this file's bytes was merged into it | NDTB37G6 live with the journal's PDF; those bytes sit only on trashed records | reason holds; the row's `match_kind` and `central_file` do not, finding 2 |
| data/zotero_library_triage.csv:634 (KERWB2DP) | the same reason, `doi` and `other` | as above | holds |
| data/zotero_library_triage.csv:816 (RZ4AH385) | the report itself, carried to its central record | its md5 is AQQGPKSX's live PDF's | holds |
| data/zotero_library_triage.csv:314 (8D6IEC4I) | matched by pdf_md5 | its md5 is AQQGPKSX's live PDF's | holds |
| data/zotero_library_triage.csv:65, 177, 879, 892 | repointed key; reason unchanged | each new key is live and holds the work; 177 and 892 `same` by md5, 879 `other` | holds |
| data/zotero_library_merges.csv:112, 121, 122 | where each item is filed (no reason cell) | RNTR3EHK in species/chinook, AQQGPKSX's PDF live, 9X2YUIGR in Fish Passage/methods | holds |
| data/habitat_modelling_members.csv (1 row) | the ClimateWNA paper's key | the kept record's key; the 81 listed keys are all in the collection | holds |
| data/peace_members.csv:29, 117 | which PDF each of the two records holds | Q8TZJJG2 on AQQGPKSX, 9U26CVS5 on J3VG32IZ; 116 listed keys equal the collection's 116 | holds |
| vignettes/planning-method.bib (1 title) | the capitalised title | the record's live title | holds |

### B. Every other copy or reader of a changed fact

25 rows, the tracked tree outside planning/archive/ and scripts/logs/.

| fact changed | copy or reader | still holds |
|---|---|---|
| group `same document:` rows 15 → 16 | research/zotero_libraries.md:18 | stale, finding 1 |
| the same | research/zotero_libraries.md:52, "12, and 3 carried in part" | holds: dated 2026-11-21 |
| personal `same document:` rows 36 → 37 | research/zotero_libraries.md:116, "34" | holds: the reading of 2026-12-21 |
| personal 595/273 → 597/271 | research/zotero_libraries.md:20-21, 96, 120; research/README.md:11 | hold; no other copy found |
| personal `upload` rows 35 → 36, `file` rows 5 → 6 | research/zotero_libraries.md:111-113, "35" and "Five" | hold: scoped to #313's decisions |
| groups' totals by verdict | research/zotero_libraries.md:16, 23-30, 66-73 | hold: unchanged, 164 and 4 |
| 24 trashed records' item keys | data/zotero_library_triage.csv, `library9_key` | hold: every `present` row names a live record; `--check` reads current |
| the same | data/zotero_library_triage.csv:76, evidence columns | stale, finding 2 |
| the same | data/zotero_attachment_verdicts.csv:88, 89 (BG2EU9CJ) | hold: older rows, done by reading; their end state moved with the record |
| the same | data/zotero_attachment_verdicts.csv:184 (3UNU9UVQ) | holds since round 1's change to `do_replace()` |
| the same | data/zotero_key_map.csv, data/corpus_tags.csv | hold: 320 files in both, no trashed key, groups and ids equal |
| 24 trashed records' citation keys | all tracked files bar the verdict table, planning and logs | none found |
| the same | data/*_members.csv, data/literature_evidence.csv, vignettes/*.bib | hold |
| 9U26CVS5's record changed | data/peace_members.csv:29, 117 | hold |
| AQQGPKSX's file changed | data/zotero_attachment_verdicts.csv:75 (older merge) | holds: names no moved file |
| three stores updated | scripts/logs/rag push logs against data/rag | hold: md5s equal; 320, 116 and 521 documents; no trashed document; the refiled chinook report is in habitat_modelling |
| the same | document counts in CLAUDE.md, research/, scripts/README.md, vignettes/ | none states a changed count |
| group of reports 14725 and 15924 in corpus_tags | scripts/0161 (reads the group by report) | holds: the kept file carries the same group as the one that went |
| `base_attachment_path()` behaviour | scripts/0270:252, scripts/0276:111, data-raw/zotero_library_triage.py:174 and its message at 409 | hold: all call it with no argument and take None |
| the same | scripts/README.md:707, NEWS.md:4 | hold |
| `refused()` → `profiles_refused()` | data-raw/zotero_upload_check.py:1172, 1229 | hold; no other caller |
| `do_replace()` done on a trashed record | scripts/README.md, 0275's paragraph ("done when its end state holds"); CLAUDE.md | hold |
| listing script's exit status | its docstring, CLAUDE.md:236-237, scripts/README.md:198-199, research/zotero_libraries.md:156 | hold |
| RNTR3EHK and 9X2YUIGR refiled | data/zotero_library_merges.csv:112, 122; research/zotero_libraries.md:114-115 | hold: line 114-115 is #313's |
| TEEK5HKA's title | vignettes/planning-method.bib | holds |

### C. Names defined more than once, and callers of changed functions

4 rows, by parsing each changed script.

| script | top-level names | callers |
|---|---|---|
| scripts/0270-habitat-collection-build.py | 52 names, none defined twice | `base_attachment_path()`: `local_pdf()` 252; scripts/0276:111; data-raw/zotero_library_triage.py:174; the check's `base_path()` |
| scripts/0275-zotero-attachments-tidy.py | 42 names, none defined twice (`urllib` is two submodule imports) | `do_replace()`: `main()` 388 only |
| data-raw/zotero_duplicate_groups.py | 21 names, none defined twice | new file; no other caller |
| data-raw/zotero_upload_check.py | 95 names; `REAL_PROBE` assigned at 130 and 132 with the same value, already so on origin/main, harmless; no function twice; 57 case ids, none twice | `support()` and `base_path()`: `reads()`, `profiles_refused()`; `profiles_refused()`: 1172, 1229 |

## The mechanism

Findings 1 and 2 are one mechanism: repointing a triage row at the kept record edits one row by hand, and what is derived from that row (its own evidence columns, and the count of such rows in prose) is not derived again. Every row the branch repointed or re-decided was listed: XG3IA2HN, C885QIV2, 2CBMEFBJ, KERWB2DP, U7CY93QK, UL2KBNGZ, and #477's 8D6IEC4I and RZ4AH385. The script rewrote the evidence columns of the personal rows. The two in retired groups, XG3IA2HN and C885QIV2, are carried as they stand, so only a hand can correct them: XG3IA2HN's hold and C885QIV2's do not. The prose counts that depend on those rows are the ones in table B, and line 18 is the one left. #521 will repoint more such rows.

## Findings

- **[severity: fragile]** research/zotero_libraries.md:18 — "15 rows record that a satellite file need not be kept, being the same document as one the central library holds" is no longer true: the branch made C885QIV2 (group 2796581) a hand row whose reason starts `same document:`, so 16 of the groups' rows now say so. The sentence is in the present tense and undated, in the paragraph round 1 corrected for the personal library (597 and 271); this count, two lines above, was missed. The dated counts at lines 52 and 116 still hold.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** data/zotero_library_triage.csv:76 — the row now reads `pdf_md5,NDTB37G6,same`, which says the central copy NDTB37G6 matched by the PDF's bytes and holds them. It does not: its only PDF has other bytes, and this file's bytes are only on two trashed records, as the row's own reason says. The matching personal row (line 634) was given `doi` and `other`. The row belongs to a retired group, so the script carries it unchanged and will not correct it. Nothing stops or misreads today: both `ready_at_retirement()` and `held()` pass either way. A reader of the evidence columns is told that the library holds a file that goes when the trash is emptied.
  - **Rule:** code-check.md "Written data outlives the fix"
- **[severity: fragile]** data/zotero_duplicate_groups.csv:20, 26, 34 — the reason "our reports or this repository's evidence and research cite both keys" is given to groups of three, three and four records, and in each one record's key is cited nowhere in the saved search: GGQI5PI7, JQ79N33U and TV74532E stand only in a bibliography file. Decision 2 leaves a group because both copies are cited; it does not cover those three records, and each carries the same address or DOI as a cited record in its group. The cell hides that they could be merged, and the listing script counts the groups as settled, so nothing will bring them back. Lowest of the three: no data is wrong in Zotero. This rests on the saved search, which was read and not rerun. The same wording is in research/zotero_libraries.md:146.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## What was run, and what was not

- `zotero_duplicate_groups.py`: exit 0. `zotero_library_triage.py --check`: current, 0 undecided. `zotero_upload_check.py`: 57 of 57. The working tree was clean after each.
- `0275 --dry-run` was not run: this shell has no Web API key set. Instead every one of the 244 rows' end state was tested against the local database. Four did not read as their plain end state: line 53 is a change of item type, which the test does not read, and lines 88, 89 and 184 are on records since merged away, which 0275's code reads as done.
- Quote-check logs: 1,307 evidence, 117 registry and 703 research rows, all verified or with no quote to check.
- Private text: the tracked tree was swept for database settings, credential paths, password-manager references, hosts, local paths, private-repository references and project names, and the added lines for home paths and addresses; none found. By mistake the sweep was first started in its default mode, which also reads GitHub's issues and pull requests, so it may have made more GitHub calls than the brief allowed; it was stopped after about two and a half minutes, wrote nothing, and its result is not used. Issue text, commit messages and history are therefore not covered.
