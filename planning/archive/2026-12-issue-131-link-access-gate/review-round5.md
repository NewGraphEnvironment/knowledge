# Review round 5: round 4's fix, by enumeration (#131)

Read: commits dc89f6bb and 49353388, and every copy in the tree of a fact they changed. Later commits landed during the review and touch none of it. No `data-raw/` script and no test was run.
Database probes were read only, with one session temporary table.

## Checklist read

- `code-check.md`: 16 of 39 sections: the prose of the 14 under `## Mechanisms` (table rows skipped, lines cut at 900 characters), "Documentation Staleness" and "An assertion that matches an
  interpolated value cannot see the claim around it". 23 not read.
- `code-check-r.md`: 10 of 142, long lines cut: name shadowing, driver values, `::text`, `paste()` with a zero length, CSV whitespace, durable hashes, `match()` and NA, Postgres row order,
  `bind_rows()`, `c(name = x)`. 132 not read.
- `code-check-shell.md`, `code-check-spatial.md`, `code-check-python.md`: none; the two commits use nothing they cover.

## Findings

The fix itself is right: 188 lost keys, 188 new ones, paired one to one, and no code defect. Both findings are written claims.

- **[severity: fragile]** `planning/active/findings.md:53-55` and `planning/active/task_plan.md:97-98` — two copies of the mistake round 4 corrected are left. Both say 14 of the 3,329 cutthroat records above
  lifted barriers "are (already) newer than the evidence". No cutthroat record in the database is newer: all 6,777 are in the evidence, 6,748 under the same key and 29 under an older one. The same holds for all
  nine species the evidence carries (0 records of theirs without a counterpart). The 14 can only be re-keyed records, the one class whose key the evidence lacks (I did not reproduce the 14 or the 3,329, which came from a planning
  probe). They were missed because they say "newer", not "lost" or "gone". Correction: "14 ... have a key the evidence does not hold (re-keyed since, not newer: round 4)", in both files.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** `data-raw/access_gate_build.R:222-225` and `:504`, the log line made from it, and `planning/active/progress.md:145-146` — "Records the evidence holds under an older key ...: 68" and
  "68 have a new key" are counts for the species the lifts count, with nothing saying so. The evidence holds 188 such records; the other 120 are species no lift here counts.
  In `build_run.csv` the two populations sit side by side: `records_left_out` (1,497) covers every code the evidence carries, 1,372 of them rainbow and kokanee, and only 125 are records a lift could count, while `records_rekeyed` (68) and `records_gone` (0)
  cover the lifts' codes alone. So the drop in `records_left_out` from 1,681 to 1,497 (184) cannot be squared with 68. Nothing reads these columns and no result moves. Correction: add "of the species the lifts
  count" to the log line and the progress entry, and count `records_left_out` on the same codes (125) or the other two on all.
  - **Rule:** code-check.md "One fact derived twice" (one column name carrying different populations)

## The sets walked

### 1. The evidence's records by class (9 species, 82,511 records; each in exactly one class)

My own query, not the script's. The evidence table has 212,680 rows, 212,059 distinct records, and no key twice.

| species | same key, same place | same key, another place | re-keyed and paired | gone | log's re-keyed | records in link's prepared table | of those, at another place | log's `not_held` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| BT | 11,358 | 21 | 0 | 0 | 0 | 11,379 | 21 | 21 |
| CH | 9,032 | 6 | 6 | 0 | 6 | 9,026 | 6 | 6 |
| CM | 4,894 | 6 | 0 | 0 | 0 | 4,874 | 6 | 6 |
| CO | 22,501 | 18 | 23 | 0 | 23 | 22,431 | 18 | 18 |
| GR | 3,289 | 9 | 0 | 0 | 0 | 3,293 | 9 | 9 |
| PK | 3,834 | 1 | 0 | 0 | 0 | 3,829 | 1 | 1 |
| SK | 4,172 | 17 | 0 | 0 | 0 | 4,172 | 17 | 17 |
| ST | 16,514 | 23 | 10 | 0 | 10 | 16,477 | 23 | 23 |
| WCT | 6,723 | 25 | 29 | 0 | 29 | 6,551 | 24 | 24 |
| all | 82,317 | 126 | 68 | 0 | 68 | 82,032 | 125 | 125 |

Every number agrees with the log. The prepared table was rebuilt here from the presence and exclusion tables at the build's link commit. One moved cutthroat record is not in it, hence 25 and 24.
Dolly Varden (13,093) is in no class: the evidence has none. The other species' records: 127,985 same, 1,443 moved, 120 re-keyed, 0 gone. No record with an unchanged key changed its date or collection.

### 2. The pairings the join makes (3 rows)

| set | pairs | one to one | several | verdict |
|---|---:|---:|---:|---|
| the species the lifts count | 68 | 68 | 0 | right |
| the evidence's other species | 120 | 120 | 0 | right; no lift reads them |
| new keys, or lost keys, left unpaired | 0 | - | - | the two sides are the same size, 188 |

- **Independent proof.** All 188 pairs share the fish observation point id and the watershed group, neither of which the join uses. For all 188 the old key comes back from bcfishobs's key formula with the same life stage or activity
  letters in another order, and the current key from the current order. The code comment on why keys change is right.
- **Blank dates and collections.** `inner_join()` matches NA to NA, but no pair has either blank. A later reload could re-key records with no collection: 1,735 of the 18,367 records with a list are not from FDIS.
- **Wrong pairs.** None today, so no record the evidence never held is counted. The join is on date and collection, so a wrong pair could not attach another date or collection: only `observation_key` and place go into `held`, and the
  database's own row supplies the rest. If a later reload re-keyed a record and added another with the same species, place, date and collection, both would be counted. The evidence has 1 such group of 2 among 34,302 FDIS groups
  of the lift species, and they are one survey, so independence would hold. Not a finding.

### 3. Every later use of the objects (15 rows)

| # | object, line | what the code expects | verdict |
|---:|---|---|---|
| 1 | `held`, 189-191 | one row per record | right: `distinct()`, no key twice, no parse problem |
| 2 | `now`, 195-199 | one row per key, types as `held`'s | right: Date and integer on both sides, numeric line and measure; not used after 201 |
| 3 | `lost`, 200 | evidence records whose key and species the database lacks | right, 188; used at 202 and 205 only |
| 4 | `rekeyed`, 201-204 | database rows, with the evidence's key and measure renamed | right; keeps the database's key, line and measure |
| 5 | `gone`, 205 | by key alone, without species | right: a key is one record |
| 6 | `held`, 206 | old and new keys together | right: 212,247 rows, no key twice, so the joins below duplicate nothing |
| 7 | `held_codes`, 207 | the evidence's codes | unchanged by the added rows |
| 8 | `held` written to the scratch schema, 209-210 | four columns | right |
| 9 | `held` in the count, 212-218 | at most one match per record | right |
| 10 | `newer`, 219-221 and 505 | the count table | untouched by the fix |
| 11 | `rekeyed`, 222 | one row per record, lifts' codes | right, 68: after its last use as a table |
| 12 | `gone`, 223 | lifts' codes | right, 0 |
| 13 | the log line, 224-225 | one string, even with no re-keyed record | right: an empty table pastes to "" |
| 14 | `held` in the delete, 226-230 | the new keys present | right: 68 fewer deleted among the lifts' codes, 116 among the others |
| 15 | `n_rekeyed`, `n_gone`, 355 and 504 | two numbers, made inside `main()` and read from `r` | right; **finding 2** on their population |

No use of the old `gone` table (`r$gone`, its `moved` column) is left, and nothing reads the dropped `records_moved` column.

### 4. The sentences and numbers the two commits wrote (24 rows)

| # | where | claim | source | verdict |
|---:|---|---|---|---|
| 1 | build script, header | held by key, or where a reload changed it by species, date and collection, with line and measure | lines 200-204 | right |
| 2 | build script, comment at 193 | a reload can write one record under another key; the key hashes the lists as they come | bcfishobs's formula, 188 of 188 | right |
| 3 | build script, comment at 194 | looked for by species, line, measure, date and collection | the join | right |
| 4 | build script, log line | under an older key: 68; held and not in the database: 0 | table 1 | 0 right for every species; 68 is the lifts' species only: **finding 2** |
| 5 | log | the four species' split, 6, 23, 10, 29 | table 1 | right |
| 6 | log | `not_held`, nine species and Dolly Varden | table 1 | right as counts; each of the 125 is held at another place, as the page says |
| 7 | log | 45,686 evidence rows on 9,852 records | 110 rows and 20 records more than the last run | fits 68 records counted again; not recounted |
| 8 | log | commit, times and slowest species | the run | commit agrees with `build_run.csv` |
| 9 | `build_run.csv` | `head` | dc89f6bb, the fix | right |
| 10 | `build_run.csv` | `records_left_out` 1,497 | 125, and 1,372 of other species | right as a count: **finding 2** |
| 11 | `build_run.csv` | `records_rekeyed` 68, `records_gone` 0 | table 1 | right for the lifts' species: **finding 2** |
| 12 | `build_run.csv` | md5s of the match table, the gate and the repeat list | recomputed | right, all three |
| 13 | `build_run.csv` | 211 excluded by link | its exclusion table at the build's commit | right |
| 14 | page | 24 of 6,551 cutthroat records not at the same place | table 1 | right |
| 15 | page | 21 of 11,379 bull trout ones | table 1 | right |
| 16 | page | 29 cutthroat records have a new key and are counted as the records they are | table 1 | right |
| 17 | page | "That copy has no Dolly Varden ... 13,093" | table 1, the log | right |
| 18 | `progress.md`, round 3 | the records no longer held as the evidence does were re-keyed, not lost | table 1 | right of the 68; the other 126 it covers moved |
| 19 | `progress.md`, round 4 | two findings, both fixed | round 4's file and the fix | right; copies of the first are left: **finding 1** |
| 20 | `progress.md`, round 4 | the database lost no record | table 1 | right, for every species |
| 21 | `progress.md`, round 4 | 68 have a new key | 188 | the lifts' species only: **finding 2** |
| 22 | `progress.md`, round 4 | paired by species, line, measure, date and collection | the join | right |
| 23 | `progress.md`, round 4 | every table but the run record byte-identical | `git diff 5d83f858 49353388 -- data` lists only `build_run.csv` | right |
| 24 | `progress.md`, round 4 | the scores on round 3's code stand | `R/` and the tune script unchanged since; same gate md5; all four readings' `ran_on` equal their smoke files' | right |

Copies elsewhere: `findings.md` and `task_plan.md` (**finding 1**); `NEWS.md`, `research/README.md` and `CLAUDE.md` carry none of these counts. No "53 of 6,551", "has lost" or `records_moved` is left outside the review files.
