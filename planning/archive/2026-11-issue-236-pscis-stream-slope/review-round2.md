# Code-check round 2, #235/#236 (PSCIS stream slope against link's gradient)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading (9 read): "`on.exit()` at a script's top level never fires"; "A `data-raw/` script must
  load the source tree, not the installed package"; "Postgres row order is never fixed unless the query fixes it, so a
  pick, a float sum and a presence check can each depend on it"; "`match()` treats NA as a matchable VALUE, so two
  unknowns join to each other"; "Inside a dplyr verb, a column named like a local variable wins"; "`system2(stdout =
  TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "Rscript reads a
  script as it runs, so never edit a script while a run of it is in flight"; "A database driver's value is not a base R
  type — and it fails twice"; "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are".
  The rest not read (about 125 headings).
- code-check-spatial.md, by heading (4 read): "FWA `upstream_route_measure` misses the next segment's start"; "FWA main
  flow is not edge type 1000 alone"; "A name is not a key: `GNIS_NAME` matches features all over BC"; "A Freshwater
  Atlas main stem's downstream end lies on the receiving river's centreline, not at the confluence". The rest not read
  (about 120 headings).
- code-check-shell.md, by heading (1 read): "Git plumbing calls whose default answers a different question". The rest
  not read (about 95 headings).
- code-check.md: the prose of all fourteen H3s under `## Mechanisms` (table rows and evidence blocks skipped); no
  standalone rule applied.

Round 1's fixes checked: (1) the funnel now counts negatives, zeros and kept slopes over the whole view, and
`stopifnot(fun$kept + fun$neg == prov$with_slope)` holds in the log (13,028 + 69 = 13,097); (2) the write-up and NEWS
now call published against full segment a draw, and every number in the paragraph matches the log (but see finding 2);
(3) `atlas_start` now tests any Atlas line on the blue line within 1 m of the break, and the log wording matches;
(4) the "two groups" wording matches the code: only the xref branch can put a crossing in two groups, since step 5
deletes every snap row for an xref'd crossing, and the `arrange()` then keeps the first group by code; (5) the 80
barriers are stated; (6) no service entry, host, home path or login in the tracked files under review (the `~/Projects/
repo/knowledge` paths in progress.md and the log follow the repo's precedent and the "under `~`" allowance).

Every other number in research/field_gradient.md, NEWS.md and research/README.md was checked against the log (and
research/minimal_network_tuning.md for 0.678/0.690) and agrees, including the table, the flips, the zero counts by
type and confirmation, the stream-order and distance classes, and the funnel.

## Findings

- **[severity: fragile]** research/field_gradient.md:94-96 — "Of the 10,000 crossings PSCIS calls a barrier or
  potential barrier, 80 sit at none of link's barrier rows" presents a count over one population as another's, the
  class round 1's fix (1) closed for the funnel. The script computes it (`bar`, data-raw/pscis_gradient_check.R:343-345)
  over `pl`, the 16,925 crossings placed in link's groups (with or without a slope), not over PSCIS's barriers; the
  log line (log:11) does not say "placed" either. The surrounding sentences in the same caveat use a third population
  (the 10,919 placed with a slope). Write "Of the 10,000 placed crossings PSCIS calls a barrier ...", and say the same
  in the log's wording. The same caveat's "names match at 1,148 of the 1,719 placed crossings" is over placed crossings
  with a kept slope (`nm_ok` on `pl_slope`), which the sentence only implies through the preceding clause.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** research/field_gradient.md:56-58 (and the table at 43-49) — the draw paragraph credits the
  published reading with "the higher log correlation (0.587 against 0.568) and the narrower ratio spread", and the full
  segment below with a median ratio of 0.95. `knw_gradient_agree()` (R/site_gradient.R:79-86) computes `log_r` and the
  ratio quantiles only over pairs where both values are above 0, and that subset differs by reading: on the stream
  branch 908 pairs are excluded against the parent above, 909 against the parent below, 1,094 against the full segment
  below and 1,140 against the full segment above (log:65-70). So the log r and ratio columns compare different sets of
  crossings (186 to 232 more dropped for the full segments, presumably flat short cut segments), while the rank r,
  absolute differences and "model higher" share are over all 10,583. The comparison the paragraph makes on those two
  statistics is not like-for-like, and the Specification (line 123) gives the excluded count for the parent above
  only, as if it held for every column. Either restrict the log/ratio comparison to pairs positive under every reading,
  or say the statistics are over each reading's own positive pairs and drop the log r and ratio spread from the
  comparative sentence. The Atlas comparison is unaffected in practice (907 against 908), and the "draw" conclusion
  rests on the all-pairs statistics either way.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** data-raw/pscis_gradient_check.R:89-91 — the provenance stamp's dirty check runs `git status
  --porcelain --untracked-files=no` on the script's own path, so an uncommitted, untracked copy of the script (its state
  before its first commit) reports clean and the log names a commit that does not contain the code that ran. The
  committed log is not affected (the script is unchanged since 11f6097, the commit the log names), but the guard fails
  toward pass for exactly the run it exists to mark. Drop `--untracked-files=no` for the script's path, or test
  `git ls-files --error-unmatch data-raw/pscis_gradient_check.R`.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check-shell.md "Git plumbing calls whose default answers a different question"

Not findings: the top-level `on.exit(DBI::dbDisconnect(conn))` (line 102) never fires under Rscript, but the process
exit closes the connection and drops the temporary tables, so nothing is lost. The 25 crossings at a line's mouth have
no segment below and fall out of the stream branch through `dn_edge %in% edge_stream`, consistent with the write-up's
"on both sides" definition.

index, diff and changed files read from file
