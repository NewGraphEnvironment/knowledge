# Code-check round 2 (#323, branch against origin/main 3f725956)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check-r.md: 10 headings read (`system2(stdout = TRUE)` warns on a non-zero exit; `on.exit()` at a script's top
  level never fires; A `data-raw/` script must load the source tree; `match()` treats NA as a matchable VALUE; Postgres
  row order is never fixed; `ifelse()` with an all-NA test; `paste()` with a zero-length argument; A range total taken
  as the difference of two large running totals; `identical()` on two reader results; `tryCatch()` nests its
  handlers); 126 not read.
- code-check-shell.md: 1 heading read (Git plumbing calls whose default answers a different question); 76 not read.
- code-check-spatial.md: 2 headings read (FWA `upstream_route_measure` misses the next segment's start; A point on a
  polygon edge); 99 not read.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped); the other headings not read.

## What each token covers

Probes (scratch only, no database): `.ks_default_spawn_sql()` on link `193cb8aa`'s `configs/default` (from the link
checkout by `git archive` into the scratchpad) under the installed fresh 0.57.1 gives md5 `30a95253…`, the pinned
value, and every column it names is qualified `s.`, so it cannot bind to a column of the scorer's joined
`fwa_waterbodies` or `fwa_stream_networks_discharge`. Both guarded headings have one pickaxe hit (`43cec8f2`), and
`block()` on that commit and on HEAD's file returns identical blocks (and the `## Spawning` lead-in is identical too).

| token | computed from | what the guarded code reads | not covered (outside the accepted tradeoffs) |
|---|---|---|---|
| `.ks_default_spawn_md5` | fresh's compiled cw text from link's `parameters_habitat_thresholds.csv` and `rules.yaml` at `link_sha`, with `spawn_gradient_min = 0` hard-coded | the same text, run in the database; link's method file and CH thresholds row from the same archive | link's `parameters_fresh.csv` (where link's own call takes `spawn_gradient_min`) is not read; its CH row is 0 at `193cb8aa` and the archive is addressed by sha, so nothing moves. None |
| `.ks_uhc_md5` | the bytes of the downloaded known-habitat file | the same file (measures, keys, sources, flags) | none |
| first-committed check | the two H3 blocks at their oldest pickaxe commit against the working file | the blocks' method | none beyond the accepted lead-in and constants |
| dirty-tree check | `git status --porcelain` over `R`, `DESCRIPTION`, `NAMESPACE`, the rule file, the scorer, three input CSVs | `load_all()` (R/, DESCRIPTION, NAMESPACE), the three CSVs, the scorer; `knw_build_record()` reads `inst/sql/ch_dist_profile.sql` for the walk md5, which goes only into the log line | none that reaches a table |

Round 1's fixes checked: #2 (river ranges hold over every rule on the common groups), #3 (1,270 km, 1.56, SE 0.47),
#4 (wording), #5 (buffered log, `_refused` name via `options(error=)`), #6 (each reason now tied to its direction;
`def_only`/`ng_only` match the design), #7 (md5 inside `.ks_uhc_read()`), #8 (no private references in the changed
files). #1 was reworded but the rewrite carries the defect one reading over, and its NEWS half was fixed in NEWS only
(below).

## Findings

- **[severity: bug]** research/parameter_sets.md:325-327 (the paragraph after "What came back for spawning"'s bold
  sentence), the **Status** line at :17-20, and NEWS.md:3 say every grid rule that scores better than `default` sizes
  streams by MAD. The paragraph extends it explicitly to the FISS points: "The grid rules that score better than
  `default` by the rule set beforehand all size streams by wet's MAD: a few, by a little, on the spawning lines, and
  most MAD rules, by more, on the FISS spawning points." By `ch_spawn_scores.csv` (common, stream, `points_fiss`),
  **16 width rules also score better than `default`** (e.g. `width>=4|g<=0.2` +0.133, SE 0.030; `width>=3|g<=0.09`
  +0.065, SE 0.031; all at gradients of 5.49 % or more), beside 83 MAD rules. On river polygons (common, `lines_all`)
  10 width rules score better too. The claim holds only on stream lines, `lines_all` (17 better, all MAD). The Status
  line's "though most MAD rules do not" is likewise true only there (on the FISS points 83 of 108 MAD rules score
  better). Round 1's fix #1 rewrote the MAD claim into one that is false on the second reading.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/parameter_sets.md:17-20 (Status: "the sets trail it a little") and :321-322 (the bold
  opening of "What came back for spawning": "…on stream lines…, and the bcfishpass sets trail it a little"). On stream
  lines in the common groups `example_newgraph` scores **better** than `default` by the verdict rule (+0.0005, SE
  0.0002, `vs_default` "better" on `lines_all` and on `points_fiss`), as the file's own bullet says. Round 1 flagged
  this sentence in NEWS, and NEWS was fixed ("the other sets trail it a little"); the two copies in the research file
  were not. On river polygons `example_cwf` (+0.036, SE 0.009) and `example_fptwg` (+0.0046, SE 0.0008) also score
  better than `default`, so the Status line, which names no branch, is wrong there for three of four sets.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** NEWS.md:3: "`example_newgraph` is `default` but for streams exactly 4 m wide" names no group
  set. The research file scopes it ("87 km in these groups", the 116 common groups). Over the 125 groups the scorer
  reads, the rendering check counted 3,999 disagreements of which 3,840 are `group_presence_or_method`
  (`ch_spawn_run.csv` `render_group`): groups link models where bcfishpass's presence table or the set's method file
  leaves chinook out (the run lists CHIR, HOLB, KUMR, TAHR and UNUR among bcfishpass-absent spawning groups that link
  models). The NEWS sentence sits beside the common-group figures, but read alone it is false.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Checked and clean, so not reported: every other number in "What came back for spawning", the header and NEWS against
the tracked tables (116 and 53 groups; 1,432 of 1,531 km and 23,644 of 128,778 km, 0.935/0.184/+0.752 SE 0.020; the
six-row table to its printed decimals; 87 km and 0.27 km with no FISS point; 1,270 km, 1.56, SE 0.47; 55 MAD groups for
`example_cwf`, 53 all-MAD for `example_psf_fraser`; 17/62/89 and 17/54/37 of 108; 83 of 108 on FISS; 0.909 against
0.770 on less length; +0.032 and +0.045; 65 frontier rules with no ties among the ladder's stream readings; river
0.90-0.97, 0.98-0.999, +0.03 to +0.08 and 4,352 km on the common groups; 12 river readings; +0.036 SE 0.009;
0.848/0.075/+0.773 SE 0.029 against 0.959/0.149/+0.810 and -0.037 SE 0.019; 29.5, 3.4, 1.0 and 21.3 km; 4,401 of 6,508
km; 278 m; 1,893/125/22; 32 PSF points); `ch_spawn_by_group.csv` sums against `ch_spawn_scores.csv` for `default`
(23,644.4 km, 1,432.39 km, 204 points; totals 128,777.6, 1,531.29, 265); the only rows with bootstrap NAs are the
reported `points_psf` reading; the scorer's readings, branches, group sets, bootstrap, verdicts and frontier against
the two committed blocks; the rendering reasons' directions; the buffered logs and `_refused` handler in both scripts;
`.ks_union`, `.ks_overlap`, `.ks_point_seg` and `.ks_branch` against their tests and uses; the changed files for host,
path, port, service or client references (none).

index, diff and changed files read from file
