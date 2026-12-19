# Code-check round 4 (#452): part (2), and the claims of the whole branch

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under `## Mechanisms` (tables and evidence skipped), "Documentation Staleness",
  "A link to a repo-hosted artifact", "An assertion that matches an interpolated value", "Percent-encode a URL". 21 of
  39 H3 not read.
- `code-check-r.md`: "A `pkg::` call in a test", "`ifelse()` with an all-NA test", "Copy a live SQLite database",
  "`dbConnect(SQLite(), path)` CREATES the file", "`expect_message(expr, regexp)` checks only the FIRST condition",
  "`paste()` with a zero-length argument", "A database driver's value", "`match()` treats NA", "testthat 3e
  `expect_message()` returns the condition", "Under `R CMD check`". 126 of 136 headings not read.
- `code-check-shell.md`: none (no shell code in the diff). 77 not read.
- `code-check-spatial.md`: none (no spatial code in the diff). 101 not read.

## Findings

- **[severity: fragile]** `data/zotero_attachment_verdicts.csv:144, 153, 157, 186`, `NEWS.md:3`,
  `planning/active/findings.md:61` -- "without `--deskew`, which redraws ... JPEG2000 pages at many times the size for
  the same words" is false for 4 of the 10. `249UTXZJ`, `7XEWUUG3`, `9N2VAH8Z` and `JUIGZDI4` hold no JPEG2000 image
  (`pdfimages -list`: JPEG, CCITT and JBIG2 only; no `JPXDecode` in the file). I OCRed all ten again with `--deskew` in
  a temporary directory. Against the files uploaded they came out at 2.1x, 9.3x, 6.4x and 2.9x for those four, and 6.8x
  to 11.9x for the other six. For `249UTXZJ` the words are not the same either: 264 with `--deskew`, 406 without. The
  totals in `findings.md` reproduce (104 MB of scans to 1,027 MB; 106 MB without; 224,516 against 224,837 words), so
  the choice stands and only its reason is wrong. Fix: in the four rows say that `--deskew` redraws the pages as
  lossless images at 2 to 9 times the size (and, for `249UTXZJ`, reads fewer words); in `NEWS.md` and `findings.md` say
  the ten together were about ten times the size, and name JPEG2000 for six of them only.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (an attribution widened to more instances)

- **[severity: fragile]** `planning/active/task_plan.md:5, 23-24, 78` and `planning/active/progress.md:8` -- sentences
  that do not match what landed. Line 5: a build "can drop a PDF with no line naming it" (cred names it in a warning
  after the run, which `findings.md` itself says). Lines 23-24: a linked file is out of scope "and the function's header
  says so" (the function lists linked files, and its header says one is named and passed). Line 78, ticked: the diff is
  "the 68 added documents' rows ... and nothing else changes" (67 rows, and `store_md5` changed on the other 255).
  `progress.md:8`: "paste the block under " ends there; the block it named is gone. Fix: correct or mark as superseded
  before the archive.
  - **Rule:** code-check.md "Documentation Staleness"

## Part (2): what was checked and holds

- 67 verdict rows: each old attachment is a child of the row's `item` with that citation key and is now trashed; each
  `file` is one live attachment of the item whose stored hash and file on disk both equal the local OCR; page counts
  equal the source's; every `why` word count equals `pdftotext`'s; every source has 0 words.
- `data/zotero_key_map.csv`: 67 rows added, 0 removed, kept rows differ only in `store_md5`. `data/corpus_tags.csv`: 67
  added, 0 removed, groups equal the key map's. 62 items had no other live PDF, 33 of them farmed; `DSMDURFR` alone has
  no report id.
- The bucket manifest reads 322 documents, 56,427 chunks and the md5 of the local store. The chunk CSV names the 67 new
  attachments, 18,598 chunks. None of the 67 items is in another store's build-line collections. No research file or
  evidence table cites any of their keys.
- The new `scripts/logs/rag/` files: no home path, host name, per-user temporary path or key file path found.
  `data-raw/public_sweep.py` `tree` and `commits`: no hits.
- `tests/testthat/test-zot_check_files.R`: 4 tests pass.

## Enumeration

Every sentence or claim the branch wrote or changed about what the guard, cred, Zotero or this run does or did.
**144 claims; 6 do not hold** (N4, P2, P5, P32, F20, G2). The other 138 hold, are plan-time or superseded statements,
or are marked as not re-checked.

Source key: code = the branch's R; cred = installed 0.17.0; Z = Zotero's own JavaScript; snap = a cred snapshot of
`zotero.sqlite` read today; log = `scripts/logs/rag/`.

### CLAUDE.md (7)

| id | claim | verdict |
|----|-------|---------|
| C1 | after a `0275`/`0270`/`0153` write, build once item and file have synced | true |
| C2 | a `replace` keeps the key, so an early build takes the old attachment silently | true |
| C3 | a synced row not downloaded, or older file at 1/4, stops build/update and is named | true (code) |
| C4 | a stub (no hash, 0 or 2) is named and passed | true (code, log) |
| C5 | `ALLOW_MISSING_FILES=TRUE` passes the rest | true |
| C6 | a hash is written only on download or upload, so it alone cannot tell a stub | true (Z) |
| C7 | `0270` to `0280` runs in one sitting once writes and files have synced | true |

### DESCRIPTION (1)

| id | claim | verdict |
|----|-------|---------|
| D1 | `RSQLite` in Suggests | true: the test uses it and skips without it; `.check_packages_used_in_tests` is empty |

### NEWS.md (9)

| id | claim | verdict |
|----|-------|---------|
| N1 | 67 textless PDFs OCRed and replaced | true (snap) |
| N2 | store updated and pushed, 322 (was 255), all `ok` | true (manifest, check log) |
| N3 | 62 items newly searchable; key map and tags gain rows | true |
| N4 | ten without `--deskew`, which redrew their JPEG2000 pages ten times larger for the same words | **false for 4** |
| N5 | `GRMM2EGV` gets no text and stays out | true |
| N6 | build or update stops on a PDF not downloaded | true |
| N7 | names every build-list PDF not on the machine before cred reads any | true (state 5 accepted) |
| N8 | stub passed; override; `ZOTERO_DIR` | true |
| N9 | hash only on download or upload, so the test reads `syncState` | true |

### scripts/README.md (10)

| id | claim | verdict |
|----|-------|---------|
| S1 | 67 of 68 OCRed and replaced by `0275` rows | true |
| S2 | the 68th is a vector map, labels as strokes, still skipped | true (no images, no words; update log) |
| S3 | build or update stops on a PDF not downloaded | true |
| S4 | names every current file not here, older copy included | true |
| S5 | stops if Zotero expects any | true |
| S6 | stub and linked file passed | true |
| S7 | override goes on without the rest | true (an older copy is read, as the message says) |
| S8 | does not cover an unsynced row or one synced before its upload finished | true |
| S9 | `ZOTERO_DIR` for check and cred | true |
| S10 | wait for `0270`'s writes; `0150` stops on a file not downloaded | true within S8 |

### scripts/0150-store.R (5)

| id | claim | verdict |
|----|-------|---------|
| H1 | build and update list, then stop on any Zotero expects | true |
| H2 | wait and rerun; override goes on without them | true |
| H3 | `ZOTERO_DIR`, read by check and cred | true |
| H4 | `store_rebuild_compare.R` listed them; #437 OCRed all but one, a vector map | true |
| H5 | "Before cred reads any file" | true |

### R/zot_check_files.R (20)

| id | claim | verdict |
|----|-------|---------|
| R1 | lists what a build or update would read that is not current here | true |
| R2 | after an upload a row can precede its file; a build leaves it out and names it only after the run | true (cred; #374 build log line 404) |
| R3 | `0150` calls it before cred reads | true |
| R4 | the rows are cred's: live PDF, any linkMode but 3, one library | true (cred) |
| R5 | a key on two live items: cred reads neither and warns | true (cred) |
| R6 | download owed is 1 or 4 | true (Z) |
| R7 | at 4 the old file is on disk and cred would read it | true |
| R8 | hashless 0/2 is a stub or linked file; waiting never clears it | true bar the window R10 names |
| R9 | a hash alone cannot tell stub from pending | true |
| R10 | unseen: unsynced row, and synced before upload finished | true |
| R11 | check new keys after a write | guidance |
| R12 | `library_id` is libraryID; nothing printed holds a machine directory | true |
| R13 | returns listed rows, `stub` marking the passed | true |
| R14 | `ifelse()` over no rows is logical, which `file.exists()` refuses | true (measured) |
| R15 | message: current file not on disk | true |
| R16 | message: no file Zotero would download, passed | true bar R10 |
| R17 | message: older file on disk | true |
| R18 | stop message | true |
| R19 | override message: absent not read, held kept, older read | true (cred update) |
| R20 | "(no file name)" | true |

### research/ (13)

| id | claim | verdict |
|----|-------|---------|
| RR | README row for `zotero_database.md` | true |
| Z0 | header date and #440 | true |
| Z1 | row before file; an hour once | true (#374) |
| Z2 | hash not taken from server metadata | true (Z: `fromJSON` skips `md5`) |
| Z3 | a first-download row has no hash | true |
| Z4 | 1 or 4 owed, 2 done | true (Z) |
| Z5 | a 404 ends at 2; never uploaded stays 0 | true (Z) |
| Z6 | 18 hashless stored rows, all at 2 | true (snap); cached JSON not re-read |
| Z7 | 2,202 live PDFs all hashed with a file | holds (counts attachments not trashed themselves, under trashed items too) |
| Z8 | "expects no file" is hashless and 0/2 | true |
| Z9 | replaced goes to 4 with the old file on disk; stops at 1 or 4 | true (Z) |
| Z10 | observed mid-run: hashless at 1, arrived at 2 | not re-observable; all 67 now 2 |
| Z11 | a row between item and file registration reads as a stub | follows from the rule |

### tests (9)

| id | claim | verdict |
|----|-------|---------|
| T1 | fixture holds only what the function reads | true |
| T2 | each row is one present/absent/out-of-scope way | true |
| T3 | column legend | true |
| T4 | parent-item comment | true |
| T5 | a committed log holds neither directory | true, asserted |
| T6 | "lists ... absent or behind, marks ... expected nowhere" | true |
| T7 | "a file Zotero owes stops the run" | true |
| T8 | "stubs alone are named and the run goes on" | true |
| T9 | "nothing absent says nothing" | true (reaches the no-rows case) |

### planning/active/task_plan.md (36)

| id | claim | verdict |
|----|-------|---------|
| P1 | 68 scans join, 62 reports searchable | forecast; 67 landed |
| P2 | a build can drop a PDF with no line naming it | **false** (finding 2) |
| P3 | two batches, one PR; `0150` on move 50's merged edit | true |
| P4 | function under `R/`, sourced; RSQLite in Suggests | true |
| P5 | `0280`'s rows, linked out of scope, header says so | **false** (finding 2) |
| P6 | no hash means stub | superseded; recorded in findings |
| P7 | override ships, `.knw_env_flag`, message says what is left out | true |
| P8 | scratch Zotero directory, relative paths in the log | true |
| P9 | OCR outputs kept, run once, repo-relative `file` | true |
| P10 | unsynced uploads unseen; Phase 2 confirms keys | true |
| P11 | a textless PDF goes in #437 | true (it is there) |
| P12 | owner's answer on hashless rows | superseded in wording; recorded |
| P13 | other stores only as named | true |
| P14 | members check read `FREE #440` | not re-checkable |
| P15 | 14 lists measured; cred ingests every live PDF | true |
| P16 | test lists only the first two absences | superseded |
| P17 | message and stop on a hashed row | superseded (wording, and state too) |
| P18 | three proof cases with logs | true (six) |
| P19 | docs brought to the code; cred's open issue said | docs true; the cred#81 note is not in the tree |
| P20 | development heading in NEWS | true |
| P21 | if all 68 succeed, 323 | conditional; holds |
| P22 | group storage checked | true per findings |
| P23 | branch pushed before the store | true (manifest `head_sha`) |
| P24 | pulled and compared md5 | true per findings, old md5 in the key map |
| P25 | OCR once, pages and words checked | true |
| P26 | rows, dry run, live, no-op | true (logs) |
| P27 | keys confirmed live and trashed | true (snap) |
| P28 | added origins equal the OCRed, 0 dropped | true |
| P29 | check clean | true |
| P30 | stores holding a replaced scan read | true: none |
| P31 | pushed after check | true |
| P32 | key-map diff is 68 rows and nothing else | **false** (finding 2) |
| P33 | quote check | true: no citations |
| P34 | skipped-scan mentions brought up to date | true |
| P35 | logs read for paths | true |
| P36 | move 28 waits because both write the verdicts file | not re-checked |

### planning/active/findings.md (28)

| id | claim | verdict |
|----|-------|---------|
| F1 | #440 as filed | quoted; corrected at F10 |
| F2 | #437 as filed | true |
| F3 | `0150` at plan time, 270 lines | true |
| F4 | move 50 merged 2026-12-16 | true |
| F5 | cred's skipped-PDF issue open, 0.17.0 | true |
| F6 | tools present | true |
| F7 | move 39's route and counts | true (its archive) |
| F8 | stale installs unused here | not re-checked |
| F9 | cred takes any linkMode but 3 | true |
| F10 | a build names a missing file after the run; an update warns or keeps | true (cred, log) |
| F11 | 0 absent across 14 lists | dated measurement, not re-run |
| F12 | hash rule, 18 stubs, answer's wording changed | true |
| F13 | `0280` reads hashless as not held | true |
| F14 | six proof logs; thirteen mutations caught | logs true; mutations not re-run |
| F15 | round 1's two changes | true |
| F16 | 323/296, 255, the 68, pages and bytes, no citations | true |
| F17 | storage unlimited; md5 matched | consistent with the key map |
| F18 | sweep before the branch | consistent with the tree now |
| F19 | OCR exits and pages | pages true; exits not re-checkable |
| F20 | `--deskew` redraws JPEG2000, so ten grew tenfold; totals | totals true, **cause false for 4** |
| F21 | those ten without `--deskew` | true |
| F22 | 79 to 116,961 words; 1.15 GB | true |
| F23 | 151 sparse pages looked at | count true; inspection not redone |
| F24 | the vector map | true |
| F25 | dry run 67, 142, 0 | true |
| F26 | live run and snapshot | true |
| F27 | update, check, push | true |
| F28 | key map and tags | true |

### planning/active/progress.md (6)

| id | claim | verdict |
|----|-------|---------|
| G1 | planned, branched, scaffolded | true |
| G2 | "paste the block under " | **truncated** (finding 2) |
| G3 | Phase 1: measured, function, five proofs, docs | true at `1b87fc58` |
| G4 | Phase 1 commit | true |
| G5 | Phase 2 summary | true |
| G6 | Phase 2 commits | true |
