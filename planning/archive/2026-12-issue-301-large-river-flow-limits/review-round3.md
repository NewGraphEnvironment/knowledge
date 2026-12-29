# Code-check round 3 (#549)

Reviewed: the whole branch at db538766, every sentence it wrote in the published files, and `data-raw/large_river_records.R`
closely (first round to run it). 2026-12-28.

## Checklist read

- `code-check-python.md`: 0 of 11 read (no Python in the diff).
- `code-check-r.md`: 6 opened ("A database driver's value is not a base R type — and it fails twice", "`match()` treats NA as a
  matchable VALUE, so two unknowns join to each other", "Postgres row order is never fixed unless the query fixes it, so a pick, a
  float sum and a presence check can each depend on it", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`paste()` with
  a zero-length argument returns length ONE, not zero", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
  `tryCatch(error =)` around it never fires"), the openings only, and part of that output was cut before I saw it; the rest by
  index line at most.
- `code-check-shell.md`: 0 read past the index (no shell in the diff).
- `code-check-spatial.md`: 2 read in full or nearly ("FWA main flow is not edge type 1000 alone", "A relation between FWA watershed
  codes is not a place") and the opening of "A name is not a key: `GNIS_NAME` matches features all over BC"; the rest not read.
- `code-check.md`: the prose of "A guard that fails toward pass", "A fixture that cannot reach the failure mode", "A proxy is not
  the property", "Verification that reads its own output", "A guard's scope, escape hatches, and remedies" and "One fact derived
  twice", each up to 45 lines with long lines cut; the other mechanisms by title only.

index, diff and changed files read from file, in part: the index's first 400 lines (Python and most of R); the two scripts, the
records log, `research/large_rivers.md`, `findings.md` and the other text files' diffs from the checkout, the use log without its
counts table (read from the CSV); rounds 1 and 1b only in part.

## The mechanism

A label is read as the thing it stands for, and a statement true of some members is written of the set. Earlier rounds met the second
half ("the rest", "every visit", "both species"). The first half had not been checked for the provincial records: a row counted as
"young steelhead on the Morice" is a row whose code, stage and snapped line say so, which is not a fish found rearing there. The script
never reads the columns that would tell, `source` and `gazetted_name`.

Candidate set: about 119 sentences, bullets and table notes (104 in `research/large_rivers.md`, 6 in `NEWS.md`, 1 in
`research/README.md`, 3 in `data-raw/README.md`, 1 in `CLAUDE.md`, 2 in `inst/NOTICE.md`, 1 in `research/chinook_stream_size.md`, 1 or 2 in
`planning/backlog.md`; counted by a split on sentence ends, so approximate). All walked, each asked "of which set is this said, and
what does the row behind it record?". Findings 1 to 5 are what came out.

## Findings

- **[severity: bug]** research/large_rivers.md:132-137 and data-raw/large_river_records.R:50-53, 76-88 — the eleven steelhead fry
  records on the Morice are fish that were stocked, not fish found there. All 11 have a `source` of "Releases Database: release_id …"
  (32653 to 32663) in `bcfishobs.observations`, at one point 194 m above the mouth. The page counts them among the records that "name a
  young stage" beside survey records, with no word that they are releases, so a reader takes them as provincial evidence of steelhead
  rearing on the Morice. Without them, 7 of 233 records above the limits name a young stage, none a steelhead on either river. The
  steelhead verdict stands, since it rests on the two reports. #549's body, edited 2026-12-28 19:06 UTC, before the branch's last
  commit, now carries this as an unticked task; the branch does not do it. Fix: drop release records in the script (and log how many),
  rerun it, and rewrite the paragraph; `findings.md` "Exploration" repeats the count. These are the only release records of the four
  species on the two lines. The paragraph was changed in round 1.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** research/large_rivers.md:132-137 — records are said to be "on the Bulkley" because the point was snapped to its
  line, and at least 29 of the 244 name a tributary as their water body (`gazetted_name`): 15 of the 103 steelhead records and 9
  others Toboggan Creek, 5 others Seymour Creek (by species: chinook 2, coho 12, steelhead 15). They include one of the "six coho fry
  records (2007 to 2012) on the Bulkley", the 2007 one, whose water body is Seymour Creek. (My count stopped the Bulkley at 164.8 km and
  reached 242 of the 244.) So "244 … records", "six coho fry records … on the Bulkley" and "the 103 there" count
  fish recorded on creeks near their mouths. Fix: in the script, keep records whose own water body is the river, or count the others
  apart, and say so on the page. The paragraph was changed in round 1.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** NEWS.md:3 — "only one of those groups caught steelhead at any river size". The groups last named are "the same
  watershed groups" of the chinook and coho comparisons, and of coho's 24 groups four caught steelhead (Cowichan, Fraser Canyon, Lower
  Fraser and Lower Iskut, `COWN`, `FRCN`, `LFRA`, `LISR`). It is true of the 13 groups holding the 177 steelhead visits, as the page
  says. Fix: "only one of the 13 watershed groups those visits lie in". NEWS's entry was changed in round 1.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: bug]** research/large_rivers.md:89, "Most of the visits are in two groups" — "The Iskut River in the Lower Iskut holds 83 of
  the visits for each species". Steelhead, a column of this section's first table, has 78 there (the page's own steelhead section says
  so). True of chinook and coho. Fix: "for both chinook and coho". The paragraph's other sentence was changed in round 1, this one was
  not.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: bug]** data-raw/README.md:67-69 — the first script is said to write "the catch rate above each limit against below it,
  with stream-bootstrap intervals". There are three limits, and steelhead's has counts only, no ratio and no interval. Fix: "and, for
  chinook and coho, …".
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** data-raw/large_river_records.R:51-53 — steelhead are read under the code `ST` alone, and the table also codes
  them `SST` (summer-run) and `WST` (winter-run). Six `SST` records of 1999 lie on the Bulkley, 188 to 218 km up, above the Morice's
  mouth. The log's row for steelhead on the Bulkley at or below the limit, 5 with no stage, should be 11. No sentence on the page moves,
  because none is above a limit and none names a stage; a rerun on a later load could miss one that is. Fix: read the three codes as
  steelhead.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** data-raw/large_river_records.R:8 — "Both rivers cross the limits". The Morice crosses none: its 67 to 98 m3/s
  lie wholly below chinook's 100 and wholly above coho's 40 and steelhead's 60, as the script's own log and the page say. The Bulkley
  crosses all three.
  - **Rule:** none

## Checked and holding

- **The records script, run.** On a database holding an earlier flow load (built 2026-10-24) it gave the committed log line for line,
  but for the commit and the load it names. So the two loads agree on each river's range, and "No limit falls inside either river's
  range near a record" holds on both. The river, segment, duplicate and life-stage guards read right.
- **The page's numbers.** Rivers and groups with a catch (9 and 8, 15 and 13), the tables, the intervals, 19 of 39 and 44 of 90 on 6
  and 12 rivers, lengths, ages, the regulated and no-area counts and the one visit on the Morice above 40 m3/s agree with the CSV, the
  logs or a recount. I recounted, with Python's standard library, the three populations (10,217, 8,136 and 7,312 visits; 1,041, 1,904
  and 246 catches), the groups above each limit (14, 24, 13), and that no unregulated visit above a limit is off a river polygon.
- **The ages.** No visit above a limit carries an adult code; the rows not counted are blank or "Unknown" (chinook 46 and 4, coho 56
  and 9).
- **The seven quotes,** read again in their pages: the claims made from them hold, with the Telkwa to Walcott stretch, the rough coho
  estimates, two-thirds in tributaries and the inferred Bulkley coho all in the source. The first report also has chinook in the
  Morice's side channels, which the page does not deny.
- **The answer's new sentence** ("on 9 and 15 rivers") is right.
- `CLAUDE.md`, `inst/NOTICE.md`, `research/README.md`, `research/chinook_stream_size.md` and the backlog's sentence hold.
- `data-raw/large_river_use.R` was read; its fit was not probed again, as round 2 did.
- Private text: the repository's sweep has no hits in its `tree` and `commits` modes (home paths, hosts, ports, logins, client names).
