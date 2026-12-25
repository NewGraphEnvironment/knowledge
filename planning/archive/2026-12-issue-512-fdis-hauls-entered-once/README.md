## Outcome

The FDIS load now counts a haul once where a crew entered it once per species (#499), and a fish recorded only as a species
group blocks the absence of more species (#277). The hauls are named in a tracked list, `data/fdis_split_hauls.csv`, read group
by group, because equal fishing times do not tell a split haul from a real series of passes. The load gained a way to take up such
a change without moving a visit (`PLACE=KEEP`) and a way to rebuild what was published (`HAULS=recorded`). The corrected build
sits beside the published one, which is unchanged, as are the published tables and habitat definitions; the retune (#491) takes it
up, and its body holds the recipe. What is known stands in `research/fdis_export.md`, "Hauls entered once per species". The review
found two directory guards that compared spellings, which could have let the corrected build write over the published one.

## Measurement

- 152 groups of rows look like split hauls: 95 read as one haul, 37 as passes, 20 as unsure and left as recorded.
- Joining the 95 takes 192 rows, 147,341 s of 32.4 million and 32,102 m² of 48.7 million off 82 of 51,587 visits. Visit
  `151746_1_1` falls from 21,491 s to 10,919 s.
- 56 of the tuning's 29,334 stream-branch visits have their effort corrected, and one leaves for too small a fished area. No
  catch, placement or tuned species' presence or absence moves.
- The decision to leave a no-fish row beside a row with fish as recorded was asked as about 20 visits; counted, it is 62.
- A wrong turn: the first check of the build read 875 changed areas where 66 were real, because one side had been through a CSV.
- The review took five rounds: 7, 3, 4, 2 and 4 findings. After the first round one was in code, a count
  printed in the list script's log, and the rest were sentences. It ended on an enumeration of 195 claims.

## Evidence

- `scripts/logs/fdis/20261224_fdis_split_hauls*`, the groups and their readings
- `scripts/logs/fdis/20261225_fdis_hauls_check*`, the corrected build against the published one, with every md5

## Owed

- Tell the reader that keeps its own overlay of the code table that the overlay can go

Closed by: the pull request for branch 512-backlog-move-69-fdis-hauls-entered-once
