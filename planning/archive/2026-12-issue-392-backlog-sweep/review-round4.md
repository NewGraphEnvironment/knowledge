# Code-check round 4: #392 (backlog sweep, second 2026-12-06 pass)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: read by heading. The diff touches only planning markdown
  (no R, shell, Python or spatial code), so no heading in these three names a tool, shape or pattern the diff uses; none
  read in full (all headings not read).
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), read closest for "One fact derived
  twice", "A guard's scope, escape hatches, and remedies" (its compression and enumeration paragraphs) and "Written data
  outlives the fix" (enumerate every artifact quoting a changed fact, issue bodies included). Rules that stand alone,
  Security and Spreadsheets: headings only, none applies.

## Method

- `git fetch`; origin/main is 69c6ec71, the base the Verified paragraph names.
- Issues read with `gh issue view --json` (body and comments): #394, #395, #318, #380, #381, #383 to #387, #391, and the
  waiting issues #177, #309, #313, #374, plus #277, #322, #329, #382, #369.
- Parser, read-only: `list` (rc 0), `next` (`/planning-init #232`), `lanes`, `unplaced` over the 11 numbers (empty: all
  placed).
- Data and code on origin/main: `data/fiss_site_species.csv`, `data/fiss_bcfishobs_class.csv`, `data/fiss_evidence.csv`,
  `data/upce/fiss_sites_upce_all.csv`, `R/fiss_nfc.R`, `R/fiss_visits.R`, `R/bcfishobs_match*.R`, `scripts/0225`,
  `0250`, `0310`, `0156`, `0153`, `data-raw/workbook_bcfishobs_class.R`, `data-raw/grayling_workbook_use.R`,
  `research/stream_temperature.md`; every path on the new Touches lines exists at origin/main; `research_check.sh` with
  `RESEARCH_NOW=2026-12-06`.

## Enumeration: each fact stated in more than one place

Places: V = the new Verified paragraph; M = Moves row; O = Order row; S = batch section (incl. Touches, carry line);
U = umbrella body (#394/#395); I = member or waiting issue body; T = track prose / Singles line.

| fact | copies | source | verdict |
|---|---|---|---|
| open issues at the pass: 81 | V | `gh issue list --state open` now 83, less #394 and #395 filed after | agrees |
| 9 unplaced issues: #318, #380, #381, #383-#387, #391 | V | `unplaced` before; count 9 | agrees (#383 "filed during moves 32 to 34" is temporal: created 17:43Z, while move 32 was open; batch 60 says "filed by the first 2026-12-06 pass", which the paragraph above V also says; both true) |
| move 38 = batches 56, 57, umbrella #394, 5 issues | M, O (56, 57 tracking), S carry lines, U | #394 tables: #381 #386 #387 #391 + #384 | agrees |
| move 39 = batch 58, #395, 2 issues (#385, #318) | M, O, S, U, batch 47's line | #395 table | agrees |
| move 40 = batch 59, #380, 1 issue, own umbrella | M, O, S | #380 | agrees |
| move 41 = batch 60, #383, 1 issue, own umbrella | M, O, S, V (research check) | #383 | agrees |
| batch 56 count 4, 57 count 1, 58 count 2, 59 and 60 count 1 | O, M totals | issue tables | agrees |
| run order `0220`, (commit), `0225`, `0250`, class script | O 56, S 56, U batch 56 | `0225` header line 18 (refuses uncommitted inputs), line 31 (after 0220, committed); `0250` reads `fiss_sites_<wsg>_all.csv` from 0220 | agrees |
| batch 57 after batch 56, same sitting/class script | O 57, S 57, U batch 57 | — | agrees |
| move 8 waits on move 38 (#386 changes evidence recipe) | V, M 8, S 46 (l. 888), S 56, U #394 | `0310:423-428` reads `knw_fiss_visits()` on `data/fiss_evidence.csv` | agrees in backlog and #394; **#177's body disagrees** (finding 1) |
| #391's estimates do not reach `fiss_evidence.csv` | V, S 56, U, I #391 | 120 fractional rows, all report 17042, sum 23,801; `0250:300` `!is.na(species_group)`; evidence holds 17042:72/77/79 GR n_caught 1 | agrees |
| 120 fractional rows, all 17042 | V, S 56, I #391 | counted on origin/main | agrees |
| 52 "Trout Perch"/"Peamouth" rows, unmatchable | V, S 56, I #387 | 50 + 2 in `fiss_site_species.csv`; 52 class rows `unmatchable` / "species not in bcfishobs" | agrees |
| site 17042:72: 1,962 s for one pass of 327 s | S 56, I #381 | `data/upce/fiss_sites_upce_all.csv` total_ef_secs 1962 | agrees |
| 448 of 4,759 EF sites multi-pass | S 56, I #386 | #386 measurement | agrees |
| `knw_fiss_nfc()` sums over every Step 2 row | V, S 56, I #381 | `R/fiss_nfc.R:67-68` | agrees |
| `knw_fiss_visits()` area/length from first pass | V, S 56, I #386 | `R/fiss_visits.R:86-91` | agrees |
| matcher `table` arg; `TABLE=`; fixed output path | V, S 57, I #384 | `R/bcfishobs_match.R:38`, `_workbook.R:52`, class script lines 48, 51 | agrees |
| 2,953 of 25,579 (11.5 %); 957 units; 375,959 records | S 57, I #384 | #384 (2953/25579 = 11.54 %) | agrees |
| fresh loader's bcfishobs stage open fix | V, S 57, U batch 57 | fresh issue on `load.sh --bcfishobs` open; cred: none on subject | agrees |
| gates 56 (estimate kept how; per method or EF; length sum or longest) | O 56, S 56, U | — | agrees (O and U omit the label-list and whole-number-estimate details: omission) |
| gates 57, 58 | O, S, U | #318 table (keys, snapshots) | agrees |
| Touches 56, 57, 58 | S, U | paths exist on origin/main | agrees (U omits logs and the instructions-file line: omission) |
| move 39 waits on 35; moves 35, 28 write verdicts | M 39, S 58, U #395 | `lanes`: CLASH 35/39, 28/39 on `data/zotero_attachment_verdicts.csv`; #382 labelled `in-flight` | agrees |
| move 25 waits on 39 | V, M 25, S 58 | #385's DFO 1996 coho scan in `species/coho` | agrees (#309 body lists no waits at all, as before) |
| move 28 waits on 39 and 40 | V, M 28, S 58, S 59 | CLASH 28/39, 28/40 (`0153`) | agrees (#313 body defers to the backlog's cell) |
| move 36 waits on 40 | V, M 36, S 54 (l. 1045), S 59 | CLASH 36/40 (`0156`, `0153`) | agrees in backlog; **#374's "Blocked by" list disagrees** (finding 2) |
| #322/#277 order with move 38 on `research/fdis_export.md` | S 56, T (l. 204), Singles #277 (l. 1202) | `lanes` cannot see it (prose) | agrees in backlog; **#277's and #322's bodies still say move 32** (finding 3) |
| research check: six files, three by #211 (batch 20), #329, #369, #383 | V | `research_check.sh`: six FLAG lines; batch 20 row carries #211 | agrees |
| stream_temperature: 1,079 words, verified 2026-10-06, "NGE" in header | V, S 60, I #383 | file on origin/main | agrees |
| lanes Y (38), W (39, 40), Z (41) | M | `lanes`: 38 and 41 clash with nothing; 39 and 40 clash only with W moves | agrees |
| models 38 opus, 39-41 sonnet | M | stated once in the backlog | n/a |
| move 36 rewrites the scripts move 40 fixes | O 59, S 59 | S 59: move 36 rewrites `0153`, `0156`; #380's last two fixes are in `data-raw/zotero_upload_check.py` | **O 59 overstates** (finding 4) |

## Findings

- **[severity: bug]** GitHub issue #177 body (move 8's umbrella), against planning/backlog.md:147 and :888 — the backlog
  (Moves row 8, batch 46's added sentence, the Verified paragraph) and #394's batch 56 "Why here" all say move 8's
  evidence rebuild waits on move 38 and carries #386. #177's body still reads "It waits on moves 12, 13, 19 and 27" and
  its batch 46 task names only #346's effort fix as what the evidence build carries. A session planning move 8 from its
  umbrella reads no edge to move 38 and can run the `0310` evidence build before #386's area fix lands, the recipe change
  the pass's own decision 1 ordered. The repo's rule puts a dependency in the waiting issue's body; the move-32 edge was
  written there, this one was not.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** GitHub issue #374 body, against planning/backlog.md:175 and :1045 — the backlog now says move 36
  waits on move 40 (#380 fixes `0153` and `0156` first), but #374's plan still lists "Blocked by #372 ... and #373" only.
  Its explicit blocker list is now incomplete.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** GitHub issues #277 and #322 bodies, against planning/backlog.md:204 and :1202 — the backlog
  rewrote both orders from move 32 (merged) to move 38 ("one after the other with move 38 and #322"; "as #322 and move 38
  now do"), and batch 56 says each runs one after the other with this move. Both bodies' "Order (backlog pass #332)"
  lines still say they run one after the other with move 32 (#345), which has merged, so neither body names the open move
  that now edits `research/fdis_export.md` beside them.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** planning/backlog.md:283 — Order row 59's "why here" says "five small fixes to the Zotero and
  store scripts that move 36 rewrites next". Batch 59's section (l. 1152 on) says move 36 rewrites `0153` and `0156`;
  two of the five fixes are cases in `data-raw/zotero_upload_check.py`, which tests `0270` and which move 36 does not
  touch. The summary claims more than the section, rather than omitting a detail.
  - **Rule:** none

No private fact found: the diff names no host, port, home path, credential path or private repository; the bcfishobs
record count names no database.

index, diff and changed files read from file
