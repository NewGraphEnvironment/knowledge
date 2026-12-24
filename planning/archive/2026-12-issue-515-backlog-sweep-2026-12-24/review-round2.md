## Checklist read

- `code-check-python.md`: in full (9 headings).
- `code-check.md`: the prose of all 14 mechanisms, plus "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it"; 23 of 39 headings not read.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`", "A failed `git fetch` leaves the comparison you make next reading stale refs", "A skill's bash blocks run as separate calls, and its `$` + digits are replaced by its arguments"; 73 of 77 not read.
- `code-check-r.md`: "`load_all()` refuses an installed dependency below the `Imports:` floor, so measure old-against-new from a frozen worktree"; 136 of 137 not read.
- `code-check-spatial.md`: "FWA lookup area follows watershed codes, so side channels get the river's", "A relation between FWA watershed codes is not a place"; 101 of 103 not read.
- index, diff and changed files read from file (`planning/backlog.md` by the passages this branch edits, the open moves, the tracks, the singles and every line naming the v3 upload, not end to end).

## Clean

No issues found.

## Checked and holding

- Round 1's fix (batch 91's proof sentence, in `planning/backlog.md` and `planning/active/backlog_pass.py`): the live manifests read built 2026-12-04T22:59:28Z (catchment) and 2026-12-05T01:46:19Z (discharge), as the run record holds. `backlog_pass.py` on `origin/main`'s file still gives the branch's file byte for byte.
- The two digests: computed from the live manifests by wet 0.14.0's own rule, over the 43 monthly parts and the one BULK traits part, they equal the two in `data/segment_low_flow_run.csv`.
- The research-file check: 55 lines, two flagged, both for length, `research/field_gradient.md` and `research/grayling_rearing_tuned.md`. #329 and #427, both open, each name their file and say what becomes of it.
- Lanes, on a copy: `lanes` adds only `FREE` pairs with move 72 to the base file's output, no `UNKNOWN`, no new `CLASH`. `list` reads move 69 and move 72 open, with every open move's model cell a known word. `free` lists moves 66, 67, 69, 70, 71 and 72.
- The placed count: 13 singles (12 in the list, and #505 under its dated heading), 27 on tracks, 25 members and 5 umbrellas that are not members, #64 and #90 through batches 63 and 68, and #515, which is 73. Today's open list is the frozen list less #496.
- `data-raw/segment_low_flow_flag.R`: the five internal calls at the lines named and none elsewhere in tracked files outside `planning/`; it always writes the three tracked tables; it stops on another HYDAT release than the run record's and takes `HYDAT=`; it needs an fwapg database; its size classes break at 100 and 1,000 km² and read wet's upstream area.
- The five segments read 1,103 km² in the published BULK part. The river's own areas, 1,056 km² at one and 882 km² at four, are taken from wet's issue, not measured again.
- wet 0.14.0: its release date, the two exports, `wet_catalog(tree = "catchment")` reading the option first. Between the commit the last run used and that release, the station functions' files do not change, and the monthly and traits readers change no result (documentation, and the traits reader naming its default tree).
- The closed list's nine issues with the pull request that closed each; the waits of moves 44, 65 and 69; `knowledge/fdis/v3` uploaded 2026-12-23; PR #514 editing the four older places and `research/fdis_export.md`; the claimed branches changing none of batch 91's files.
- Not checked: a rerun of the low-flow script, and the database's missing `discharge.wet_load` (round 1 read it).
