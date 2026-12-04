# Code-check round 3, branch 281-grayling-read-the-fiss-workbook-records (base 15a08d58, head ee0c1a0e)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check-r.md, by heading: "`system2(stdout = TRUE)` warns on a non-zero exit…", "Inside a dplyr verb, a column
  named like a local variable wins", "Postgres row order is never fixed…", "Cross-function consistency for label/string
  normalization", "A database driver's value is not a base R type…", "`summarise()` and `mutate()` evaluate in
  order…", "`match()` treats NA as a matchable VALUE…", "A `data-raw/` script must load the source tree…" (8 read;
  the other ~150 headings not read: no tool, shape or pattern of theirs in the diff).
- code-check-shell.md, by heading: "Git plumbing calls whose default answers a different question", "git pathspec
  excludes: use the long form" (2 read; the rest not read).
- code-check-spatial.md, by heading: "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow
  is not edge type 1000 alone" (2 read; the rest not read).
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped).

## Mechanism

A sentence (or a hand-written list) names a population wider than the set the number behind it was measured on.
R1 and R2 were this: a stamp listing fewer inputs than the script reads; "315 in grayling's range" when 315 was the
sites on a segment; 1,100 caught set beside 1,544 measured. What is left in this round has the same shape. The
prose says "the workbooks" where the code measured an intermediate artifact. One such artifact is 0250's kept rows:
sites where a kept species was caught, and grayling rows only. The other is `knw_fiss_visits()`'s reading of
effort, which takes Step 2 rows coded exactly `EF`.

Two lists happen to agree here. 0250's `method_of()` maps both `EF` and the spelled-out `electrofishing` to the
method "electrofishing", but `knw_fiss_visits()` (R/fiss_visits.R:49) keeps only `sampling_method %in% "EF"`. They
agree only on the forms that code the method. The plan's gate notes recorded the reader's filter as a fact about
the record ("takes effort from `sampling_method == "EF"` only"), and the prose turned it into a fact about the
workbooks.

## Enumeration

Hand-written input lists against what the code reads:
- `grayling_workbook_use.R` `dirty` pathspecs (the script, `grayling_classes.R`, `R`, `thresholds.csv`,
  `fiss_evidence.csv`, `fiss_evidence_reconcile.csv`, `gr_use.csv`, the quoted Step 2 glob) against its reads:
  holds. The ignored evidence is held by md5 to `thresholds.csv`. The `data/tune` ledger is accepted. `inst/sql`
  reaches the run only as the walk md5 printed in the build line, which states itself. All 5 Step 2 forms are
  tracked, and the glob is the one 0310 reads.
- `grayling_use.R` `dirty` (+ `grayling_classes.R`) against its reads: holds (fish.rds and evidence md5-held,
  ledger accepted).
- The workbook script's INPUT header against its reads: holds (the classes helper is named in CLASSES, the ledger
  in "its evidence ledger names").
- `gr_label()` against 0250's `to_code()` over every Step 2 label: holds (to_code maps exactly `Arctic Grayling`,
  `GR`, `arctic grayling` and `Arctic grayling` to GR).
- 0250's `focal`/`staged` exclude only `presence_species`, so `knw_size_class()` still refuses any other group
  without breaks: holds. The buckets still partition (72,610 = 71,996 + 614).

Prose and data claims against the code, log and data:
- NEWS "388 grayling sites and 1,100 fish caught": holds. "Every other row is unchanged": holds
  (`fiss_evidence.csv` minus its `,GR,GR,` rows is byte-identical to origin/main). 1,544 by method (1,542 + 2 boat):
  holds. 300/315, 245, 10: hold. "none with an electrofishing effort": **fails** (F1). "The workbooks hold grayling
  presences without the visits that missed them": **fails** (F2).
- research 230-236: 388 / 1,100 / 23 reports / UPCE 308 / boat 236 / `RS`, `TN` code-only / 1,544 hold. "only 5
  sites were electrofished with a recorded effort, 4 of them with the fished area": **fails** (F1).
- research 238-243: 300 of 315 (riv sum 300; in range 315 = 315), 245 (90 + 155), 71 (386 - 315) with 64 on
  1350/1450, 10, eight at or under 3.49 % (2+1+4+0+1, upper-inclusive classes), all but one at or over 0.021 m³/s,
  every class holding a workbook site has `fdis_gr_caught` > 0: hold. "none with an electrofishing effort":
  **fails** (F1).
- research 244-246 "The workbooks record a site only where some fish was caught … presences without the visits that
  missed them": **fails** (F2).
- research 250-259 (dedupe = same date and zone, within 50 m, a matched species and length, as `in_fdis_sites`;
  placement at fwa_indexpoint's blue line and measure; edge, flow and width from the site's own line, as 0310 does
  with `v$linear_feature_id`; population steps = `.tune_base`/`.tune_population` minus the area and "blocked" rules
  the gate set aside): hold.
- Funnel table: holds against the log. "edge types 1350, 1450 and 1100": holds. "takes a workbook's effort only from
  rows coded `EF`": holds (about the reader). One stream site within 50 m, same month, in gr_use's population:
  holds. 51 river-polygon sites under 0.2 m³/s (30 + 2 + 19): holds.
- research 40-42 "nearly all the grayling in the … workbooks are in large rivers": **fails** (F3).
- research 364-365 "none scorable": holds only for the reader as it is. "their large-river sites are presences with
  no absences beside them": **fails** (F2).
- scripts/README and 0250 header: `unmeasured`, `n_caught`, Step 3 lengths. Holds: all 388 rows `unmeasured`, with
  `n == n_caught`, and 346 carry lengths.
- `gr_use.csv` is byte-identical to origin/main. `gr_use_workbook.csv` matches the log's last block. The log is
  stamped 235d284 with no uncommitted changes, and the script is unchanged since.
- `grayling_workbook_use.R` header line 17 "The workbooks hold a site only where a kept species was caught":
  **fails** (F2).

## Findings

- **[severity: bug (claim the data contradicts)]** research/grayling_habitat.md:233-234, :239, :365; NEWS.md:3 ("none
  with an electrofishing effort").

  Where the prose holds: the 5 and 4 are what `knw_fiss_visits()` reads, and the tuning cannot score any of the 10
  stream sites. Where it fails: the sentences say the workbooks record no more effort than that, and they do.

  Measured from the tracked Step 2 forms:
  - 24 of the 25 grayling backpack-electrofishing sites record `ef_seconds` > 0. 19 of them do so under the
    spelled-out `sampling_method` `electrofishing`, with `ef_length_m` × `ef_width_m`. Example areas: 225×5, 100×6,
    150×5, 174×8.2 m².
  - All 234 boat-electrofishing sites with Step 2 rows record seconds, and also `ef_length_m` and `ef_width_m`.
  - Population site 58721:179 is the only LHAF electrofishing grayling site, so it is the log's "LHAF
    electrofishing 1". It records 1,936 s over 225 m × 5 m = 1,125 m², inside the 10-10,000 m² range. So
    "none with an electrofishing effort" is false for the 10: the record has the effort, and the reader skips it.

  Root cause, pre-existing and outside this diff: `R/fiss_visits.R:49` `step2[step2$sampling_method %in% "EF", ]`.
  Province-wide, 1,269 Step 2 sites carry seconds under `electrofishing` (and 1 under `Electrofishing`), against
  3,316 under `EF`. 0250's `method_of()` reads all of them as electrofishing, so 0310's `workbook_species.csv`
  scores none of them.

  A second pre-existing defect in the same function: `secs <- tapply(s2$ef_seconds, s2$site_key, sum)` sums over
  one row per species per pass. 17042:72 fished one pass of 327 s, and the function reads 1,962 s (6 species rows).
  The tuning reads only `area_m2`, but `fishing_time_s` is written to `workbook_sites.csv`.

  The diff should say "effort the tuning reads (Step 2 rows coded `EF`)" wherever it states these counts, and file
  the reader defect as an issue rather than state its output as the record.
  - **Rule:** code-check-r.md "Cross-function consistency for label/string normalization"

- **[severity: bug (claim the data contradicts)]** research/grayling_habitat.md:244-245 and :365; NEWS.md:3 ("The
  workbooks hold grayling presences without the visits that missed them"); data-raw/grayling_workbook_use.R:17-18
  ("The workbooks hold a site only where a kept species was caught").

  The workbooks do record sites that missed grayling, and sites with no fish. The 5 groups' Step 2 forms hold
  8,994 sites: 7,924 have no grayling row, and 1,214 are no-fish-caught only. `data/nfc.gpkg` is built from the
  workbooks' no-fish sites.

  What the code supports is narrower, and it is the gate's own wording (Decision 2): 0250's evidence keeps a site
  only where a kept species was caught, and this count takes its grayling rows only. Decision 2 (b) itself names
  the workbook absences ("every workbook site with fish, which 0250 does not keep today"). As written, the prose
  tells a reader the source cannot set a catch rate. In fact the source could; this table does not.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile (claim the log does not support)]** research/grayling_habitat.md:40-42 ("nearly all the
  grayling in the Province's fish data submission workbooks are in large rivers").

  The workbook grayling include the 1,544 FDIS-duplicate fish, which line 231 says are "in them" and which no
  script places. Of the 1,100 that were counted, 878 (80 %) are on river-polygon lines on a segment. At most about
  990 (90 %) are, if every off-segment fish is on one. And 85 of those 878 sit on river-polygon lines that read
  under 0.2 m³/s, which line 255 says need not be the river's size.

  Narrow the sentence to the counted 1,100 and to "most", or measure the 1,544.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

index, diff and changed files read from file
