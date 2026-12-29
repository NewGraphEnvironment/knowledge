# Review round 4: closing the loop (#131)

Read at commit 5d83f858, over `git diff cf5d9a5f..HEAD`. The readings were being rescored meanwhile, so no score table was read. Neither `data-raw/` script was run.
Database probes were read only, with temporary tables.

## Checklist read

- `code-check.md`: 16 of 39 sections: the prose of the 14 under `## Mechanisms`, table rows skipped and lines cut at 520 characters, "Documentation Staleness" and "An assertion that matches
  an interpolated value cannot see the claim around it". 23 not read.
- `code-check-r.md`: 17 of 142, long lines cut: driver values, `::text`, row order, CTEs, `nzchar(NA)`, `system2()`, both `deparse()` sections, `$` partial matching, `match()` and NA, sorting,
  `information_schema`, `tempfile()`, `on.exit()`, durable hashes, `sprintf("%g")`, `Rscript` reading as it runs. 125 not read.
- `code-check-shell.md`: 2 of 79 (git plumbing defaults, in part; `git check-ignore`). 77 not read.
- `code-check-spatial.md`: 2 of 103 (codes are not a place; `upstream_route_measure`, in part). 101 not read.
- `code-check-python.md`: 0 of 11; no Python in the hunks.

## Findings

- **[severity: bug]** `research/access_gate.md:175-176` (also `data-raw/access_gate_build.R:207` and `:218`, the log line made from it, `records_gone` in `build_run.csv`, and
  `planning/active/progress.md`'s round 3 entry) — "The database has since lost 29 cutthroat records the evidence holds". It has lost none. This sits inside round 3's fix, and repeats that round's own wrong word.
  All 68 "gone" records (29 WCT, 23 CO, 10 ST, 6 CH) are in the database under a new key, paired one to one with the only 68 records of these nine species the evidence lacks:
  same species, line, measure and date, and the same `fish_observation_point_id`. For each of the 68, the old key comes back from bcfishobs's own key formula when the life stage or activity code lists the same
  letters in another order (`P,J` for `J,P`). The key hashes those lists as they come, so a reload can write one record under another key.
  The page's sentence before it is wrong for the same reason: "holds it at the same place (53 of 6,551 cutthroat records do not ...)". Of the 53, at most 25 sit at another place; the other 28 or more are held at the same place under another key.
  Bull trout's 21 are right (all moved). Correction: "matched by key and place (53 of 6,551 cutthroat records are not, 21 of 11,379 bull trout ones ...). None is missing from the database: 29 cutthroat
  records have a new key there, and 25 cutthroat and 21 bull trout ones sit at another place. No lift counts any of these." Call the class "re-keyed" in the comment, the log line and the column.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: fragile]** `data-raw/access_gate_build.R:220-224` with `:197-201` — the delete drops records that the database and the evidence both hold.
  The header says "only records both hold are counted"; the test is the key, so the 68 re-keyed records are deleted as if the evidence had never seen them. A lift then rests on fewer surveys than the build's did, and
  `lifted_independent` can become `lifted_own_only`, which the lifted-or-not comparison does not see. The new count reports this as the database's loss, so a reader has no cue that the script did it.
  **No committed result moves**, checked for the 68 and the 126 moved ones together: at the 21 `lifted_own_only` cutthroat visits, no barrier resting on one survey has a dropped record above it (the
  barriers that do have 214 or more other records). For bull trout, chinook's pooled salmon rule and steelhead, the lifted barriers with a dropped record above and fewer than 60 others (22, 2 and 2) have no visit
  above them; grayling's 3 have 60 or more. Another reload could change that. Fix: match on species, line, measure, date and FDIS collection where the key does not match (68 of 68 pair up on the first four),
  not on `fish_observation_point_id`, which kept its value for only 34,861 of the 82,443 records whose key did not change. If the kept visits stay as they are, `wct_gate.csv` and the
  readings' `ran_on` do not change, so the scores being made now stand.
  - **Rule:** code-check.md "A proxy is not the property"

## The sets walked

Beyond reading: `test-access_gate.R` passes (585 expectations) and `test-link_lifts.R` passes (17, with the database). The documented example runs as its comments say. `ran_on` recomputed equals all four committed smoke
files. In a scratch clone, an edit to each newly listed file shows in its script's clean-tree list. The rebuild left `wct_gate.csv` and `totals.csv` unchanged.

### 1. The hunks (21 rows; `NEWS.md` has none)

| # | hunk | verdict |
|---:|---|---|
| 1 | `R/access_gate.R` example's `species` | right; the example runs |
| 2 | `R/access_gate.R` `chk_subset` and the stop on an unread species | right: a species not read, and a list with no `species`, both stop |
| 3 | `R/link_lifts.R` "is not looked up" | right |
| 4 | `R/link_lifts.R` `@return` | right: six elements, as returned |
| 5 | `R/link_lifts.R` SQL comment | right; no change of query |
| 6 | `R/link_lifts.R` returns `species` | right: the vector the query was given |
| 7 | `access_gate_build.R` `INPUT` | right: the summary names the ledger |
| 8 | `access_gate_build.R` clean-tree list | right; the quoted pattern reaches git and matches the summaries |
| 9 | `access_gate_build.R` the lost-record query, comment and log line | **findings 1 and 2.** The classes themselves are sound, below |
| 10 | `access_gate_build.R` `gone` in the returned list | right |
| 11 | `access_gate_build.R` `records_gone`, `records_moved` | sums right (68 and 126); the first is misnamed: **finding 1** |
| 12 | `access_gate_tune.R` `INPUT` | right |
| 13 | `access_gate_tune.R` clean-tree list | right |
| 14 | `access_gate_tune.R` `ran_on` and its comment | right: both threshold tables, R and mgcv are in the hash, and the comment claims no more |
| 15 | `man/knw_access_gate.Rd` | matches the roxygen |
| 16 | `man/knw_link_lifts.Rd`, `pts` | matches |
| 17 | `man/knw_link_lifts.Rd`, value | matches |
| 18 | `research/access_gate.md` "has since lost" | **finding 1** |
| 19 | `test-access_gate.R` the fixture's `species` | right |
| 20 | `test-access_gate.R` the refusal test | right; it matches the message's own words, "not read for BT" |
| 21 | `test-link_lifts.R` `species` returned | right |

The query's classes, over the evidence's 82,511 records of the nine species (one row per key, no missing line or measure on either side; every member is in exactly one class, and none in neither):

| species | evidence | not under that key ("gone") | of those, in the database under a new key | moved | same key and place |
|---|---:|---:|---:|---:|---:|
| BT | 11,379 | 0 | 0 | 21 | 11,358 |
| CH | 9,044 | 6 | 6 | 6 | 9,032 |
| CM | 4,900 | 0 | 0 | 6 | 4,894 |
| CO | 22,542 | 23 | 23 | 18 | 22,501 |
| GR | 3,298 | 0 | 0 | 9 | 3,289 |
| PK | 3,835 | 0 | 0 | 1 | 3,834 |
| SK | 4,189 | 0 | 0 | 17 | 4,172 |
| ST | 16,547 | 10 | 10 | 23 | 16,514 |
| WCT | 6,777 | 29 | 29 | 25 | 6,723 |
| all | 82,511 | 68 | 68 | 126 | 82,317 |

Of the 126 moved, 38 moved by exactly 1 m on their own line and 88 are on another line. The evidence has no Dolly Varden, so that code is in no class, as the page says.

### 2. The earlier findings (38 rows)

| # | round | finding | fixed now? | new defect from the fix |
|---:|---|---|---|---|
| 1 | 1 | a visit at a barrier's foot could be `open` on its own record | yes, `access_measure` | none left |
| 2 | 1 | the match table neither checked nor recorded | yes, md5 stop and column | none |
| 3 | 1 | a stale smoke pass was accepted | yes, `ran_on` | none left |
| 4 | 1 | the gate not held to its evidence | yes, against `build_run.csv` | none |
| 5 | 1 | the published-lift comparison could miss both ways | yes, exact metre, or the other metre at a half | none |
| 6 | 1b | 18 for 21 bull trout records | yes, 21 | none; the sentence's cutthroat half is finding 1 |
| 7 | 1b | "the 30 % limit is not supported" | yes | none |
| 8 | 1b | access agreement left a class out | yes; no visit disagrees now | none |
| 9 | 1b | "most of those records are these visits" | yes, 585 of 589; "include" in the roxygen | none |
| 10 | 1b | NEWS: another survey's records | yes | none |
| 11 | 1b | "every species' counts" | yes, "each tuned species'" | none |
| 12 | 1b | "toward" in the second row | yes | none |
| 13 | 1b | what `lifts.csv` holds | yes, header and section comment | none |
| 14 | 1b | `CLAUDE.md`, a split "it" | yes | none |
| 15 | 1b | "the two species that live above barriers" | yes | none |
| 16 | 1b | "a barrier no other survey has fished" | yes | none |
| 17 | 1b | a wrong record lets neighbours in, for which species | yes | none |
| 18 | 1b | what the planning probe had shown | yes, marked as added later | none |
| 19 | 1b | "differ in the visits alone" | yes | none |
| 20 | 1b | "a record carries the FDIS collection" | yes, "a record from FDIS" | none |
| 21 | 2 | barriers with no watershed codes were missed | yes, in both lookups | none |
| 22 | 2 | `ran_on` hashed one file | yes, all of `R/` and the call | none left |
| 23 | 2 | nothing recorded the commit the scores were made at | yes, `WCT_rear_scored.csv`; `head0` is taken at the start | none |
| 24 | 2b | "the published ones and stay" | yes | none left |
| 25 | 2b | the comment on what a smoke pass stands for | yes | none left |
| 26 | 2b | "no barrier would lie below it" | yes, "that barrier" | none |
| 27 | 2b | the match table's md5 said to be in the summary | yes | none |
| 28 | 2b | `INPUT` without `build_run.csv` | yes | none |
| 29 | 3 | a species `lifts` was not read for came back `open` | yes, it stops | none |
| 30 | 3 | the records held one way only | in part: counted and recorded | **yes: findings 1 and 2.** The finding's own premise, that the records are not in the database, was wrong |
| 31 | 3 | clean-tree lists left out tables that results use | yes | none |
| 32 | 3b | "these should read the water below" | yes, names the visits at a foot | none |
| 33 | 3b | "every" visit above a falls | yes, in the page and NEWS | none |
| 34 | 3b | barriers "which lie below a visit only on its own line" | yes, cut | none |
| 35 | 3b | a promotion's date given as the run's | yes, cut | none |
| 36 | 3b | `ran_on`'s comment claimed more than its hash | yes, both changed | none |
| 37 | 3b | both `INPUT` lists short of the ledger | yes | none |
| 38 | 3b | "cannot be placed against a barrier" | yes | none |

### 3. Members the later commits add to round 3's sets (20 rows)

| # | set | added member | verdict |
|---:|---|---|---|
| 1 | routes to `keep` | `lifts$species` | read only to stop; no catch reaches it |
| 2 | routes to `keep` | the visit's own record, deleted because re-keyed or moved | cannot open anything: a lift resting on it alone is not made, and the comparison with the published lifts stops the run |
| 3 | routes to `keep` | another survey's record, deleted the same way | can only turn `lifted_independent` into `lifted_own_only`: **finding 2**; no visit today |
| 4 | build inputs | `bcfishobs.observations`, now read a second time for the count | read from the live table, while the lifts use the build's prepared copy; the two differ by link's exclusions and presence filter, which the text does not claim to count |
| 5 | build inputs | `data/fdis_species_codes.csv` | now in the clean-tree list |
| 6 | build inputs | `data/fdis_repeat_surveys.csv` | in the list, and its md5 recorded |
| 7 | build inputs | every key's summary | in the list |
| 8 | build inputs | the evidence ledger | named, not in the list; its link commit is recorded and held to a version, its `fish.rds` md5 to the file |
| 9 | tune inputs | link's two threshold tables | in `ran_on`, by value |
| 10 | tune inputs | R's version | in `ran_on` |
| 11 | tune inputs | mgcv's version | in `ran_on` |
| 12 | tune inputs | `inst/method/` checks and settings | in the list; read from the checkout |
| 13 | tune inputs | `totals.csv` and the published summary, tune and groups tables | in the list |
| 14 | stops | `lifts` lacks `species` | cannot pass; tested |
| 15 | stops | a species not in `lifts$species` | cannot pass; tested |
| 16 | stops | the build's clean-tree list, longer | fires on each added file |
| 17 | stops | the tune's clean-tree list, longer | fires on each added file |
| 18 | stops | the smoke and score refusals on a wider `ran_on` | a change of R, mgcv or either threshold table now refuses |
| 19 | columns | `records_gone` | a count of re-keyed records, not lost ones: **finding 1**; nothing reads it |
| 20 | columns | `records_moved` | right; nothing reads it |

index, diff and changed files read from file
