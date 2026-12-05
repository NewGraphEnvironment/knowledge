# Code-check round 5 (#323, branch against origin/main, HEAD 9988e83f)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check-r.md: 3 headings read (`nzchar(NA)` is TRUE; Read-back shape must match write-back shape; A `data-raw/`
  script must load the source tree), chosen for the round-4 code change (blank strings and NA written through
  `write.csv(na = "")`); the rest not read.
- code-check-shell.md: none beyond the index (no shell changed since round 4).
- code-check-spatial.md: none beyond the index (no spatial code changed since round 4).
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); the other
  headings not read.

index, diff and changed files read from file

No repository file but this one was written. Nothing was run in the checkout: the tracked tables were read with R
from the scratchpad by absolute path (and the 43791f9f and 9988e83f copies extracted with `git show` into the
scratchpad), bcfishpass's `load_habitat_linear.sql` at the pin was read through `gh api`, and #361 and #76 through
`gh`. No database.

## Round 4's fixes

- **"116 common groups"** now points to the definition under "The spawning readings". Recomputed: the run's
  `groups_common_list` has 116 groups, the definition (spawning groups listed by each scored set's method file and
  marked by both presence tables) is the one the scorer applies. Holds.
- **NEWS "the 116 groups holding known spawning where ... can all draw"**: holds (124 groups where all four can draw,
  of which 116 hold known spawning). See finding 2 for another qualifier the same sentence drops.
- **The ceiling-of-1 sentence** is gone; its replacement is wrong in a new way (finding 1).
- **cwf river sentence**: "+0.036, SE 0.009" on the spawning lines, level on the FISS points (−0.0004, SE 0.0106).
  Holds; the cause is no longer asserted.
- **psf_fraser river sentence**: on river polygons, own groups, spawning lines, +0.0265 SE 0.0123 "better". Holds;
  the stream verdict now names its branch.
- **Overlay caveat**: bcfishpass 7bafb952 `load_habitat_linear.sql` lines 42-49 overlays `u.spawning_ch` on
  modelled `ch.spawning` (codes 3, 2, −1, −4, −5). Both overlay; holds.
- **Specification run-record sentence**: "counts of segments, length and known spawning by branch". The run holds
  segment totals (all, accessible, no fwapg MAD, negative gradient, width exactly 4), length and known spawning by
  branch, and the median stream segment. Holds on the reading where "by branch" qualifies length and known
  spawning; the segment counts are totals.
- **Scorer and rerun**: `scored <- rd %in% c("lines_all", "points_fiss")` blanks `vs_random`, `vs_default`,
  `frontier` and `reading_of_added` on the two PSF readings. Column-by-column comparison of 43791f9f's tables
  against 9988e83f's: `ch_spawn_scores.csv` changed only `vs_random` (1,368 rows, all PSF), `vs_default` (1,360 rows,
  all PSF; the other 8 PSF rows are `link_default`, already blank) and `frontier` (672 PSF ladder rows, to blank);
  `ch_spawn_nested.csv` only `reading_of_added` on its 10 PSF rows; `ch_spawn_by_group.csv` identical;
  `ch_spawn_run.csv` only `knowledge_head` (43791f9f, which holds the changed scorer, unchanged since), the round trip
  and the finish time. The known-habitat read's log changed only in its round trip; its outputs are unchanged.
  Holds.
- **Guarded blocks**: "### The spawning readings" and "### The spawning verdict rule" (82 lines) are byte-identical
  at 43cec8f2 and HEAD; 43cec8f2 is an ancestor of the scoring commit e2d9a80d.

## Enumeration: every claim in the candidate set, measured

Read with R at HEAD 9988e83f. Common = the 116 common groups; own = `example_psf_fraser`'s 53.

| where | claim | verdict |
|---|---|---|
| header Verified | spawning 2026-12-05; readings and rule committed at 43cec8f2 before any score | holds |
| header Produced by | the two scripts, six tables, two logs, minimal build `20261102_203300-60ab009d` | holds (files exist; run `link_run`) |
| header | a new minimal build stales the spawning tables | holds (run names the build) |
| Status | `default` draws known spawning on stream lines far better than random | holds on both scored readings, both group sets (+0.752 SE 0.020, +0.586 SE 0.033 common; +0.810, +0.729 own) |
| Status | there fptwg and cwf score worse than it | holds (common, both scored readings; the only set they are scored on) |
| Status | some rules of the spawning grid score better | holds (common 17 lines, 99 FISS; own 47, 83) |
| lead-in | `CH_spawn` is `no_response` in the published run | holds (`data/tune/CH_spawn_summary.csv`) |
| lead-in | ccira none; 3 % cwf, psf_fraser; 4 % fptwg, testing; 4.49 % newgraph, `default` | holds (`ch_sets.csv`) |
| lead-in | `default` read at 193cb8aa | holds (`ch_sets.csv` link row `sha`) |
| lead-in | width over 4 m or river polygon; MAD over 0.46 or order ≥ 8 | holds for the sets (every set: cw min 4, mad min 0.46, max 9999); `default`'s width test is ≥ 4, stated under the readings and rendering check |
| lead-in | 1,893 reaches marked spawning in 125 groups, 22 not spawning | holds (`ch_spawn_presence.csv`; 999 + 852 + 32 + 5 + 5 rows) |
| readings (guarded) | 9 MAD floors 0.1-1 incl. 0.46, 5 width floors 1-4, 12 gradients, 168 | holds (108 MAD + 60 width rules) |
| readings (guarded) | two thirds of the known length on river polygons; PSF points 32 | holds (4,401.2 of 6,508.4 km; 32) |
| readings (guarded) | ≥ 84 reads cwf, fptwg, newgraph; psf_fraser ≥ 20; testing 7 | holds (`ch_sets.csv` `spawn_why_not_scored`, round 4) |
| What came back, bold | `default` draws almost all the known spawning lines on stream lines, on under a fifth of the reachable length | holds (0.935 / 0.184 common; 0.959 / 0.149 own; 0.925 even counting inaccessible known lines) |
| What came back | 116 common groups, defined under the readings | holds |
| What came back | 1,432 of 1,531 km (0.935) on 23,644 of 128,778 km (0.184), +0.752 SE 0.020, far better than random | holds |
| What came back | on stream lines fptwg and cwf worse; 17 of 168 better on the lines, 99 on the FISS points | holds (common) |
| score meaning | the score is capture less footprint; random length scores about 0 | holds |
| score meaning | "the closer a rule comes to drawing only the segments that hold known spawning, the higher it scores" | **wrong** (finding 1) |
| score meaning | the score cannot say a rule draws habitat where chinook never spawn | holds (22 not-spawning reaches against 1,893) |
| stream table | 6 rows x 9 values; cwf MAD in 55 groups; fptwg 4 % | holds to the printed decimals (recomputed every cell) |
| stream table caption | a negative difference is worse than `default` | holds for every negative difference the table prints (all four are "worse") |
| The sets | newgraph = `default` but for 87 km exactly 4 m wide; 0.27 km known, no FISS point; better by a sliver | holds (87.0 km; 0.274 km; FISS +0.0007 SE 0.0001 also "better"; river rows identical) |
| The sets | fptwg worse; its stricter gradient gives up more known spawning than length | holds (lines and FISS) |
| The sets | 1,270 km at 4 to 4.49 %, 1.56 times the background, SE 0.47 | holds (nested row 1) |
| The sets | cwf "differs from `default` in two ways at once" | **wrong by one** (finding 3) |
| ladder table | 17 (17, 0) / 62 / 89; 99 (83, 16) / 21 / 48; 28 (18, 10) / 14 / 126; 0 / 168 / 0 | holds (common, each row 168) |
| ladder | `mad>=0.46` at ≥ 20 % draws 0.909 of the FISS points against 0.770, on less length | holds (0.9094 at 0.2, 0.25, 0.3; footprint 0.163 < 0.184) |
| ladder | 4.49 → 30 % adds 0.032 of length and 0.045 of known spawning | holds (0.0316; 0.0455) |
| ladder | frontier 65 rules on the lines; no single best | holds (common, stream, lines_all) |
| river | every rule 0.90-0.97 of the length, 0.98-0.999 of 4,352 km, +0.03 to +0.08 | holds (common lines: 0.897-0.967, 0.980-0.9987, 4,351.8 km, +0.031-+0.083) |
| river | cwf ahead of `default` on the spawning lines (+0.036 SE 0.009), level on the FISS points | holds |
| river | the ladder makes 12 distinct readings on river polygons | holds (12 distinct capture/footprint pairs in every cell) |
| psf_fraser | own 53 groups, MAD on fwapg in all, 3 %; stream 0.848 on 0.075 (+0.773 SE 0.029) against 0.959 on 0.149 (+0.810); worse by 0.037 SE 0.019 | holds (psf_fraser is MAD in all 68 listed groups) |
| psf_fraser | on river polygons ahead on the spawning lines (+0.026 SE 0.012) | holds |
| not spawning | 29.5 km on stream lines; `default` 3.4, cwf 1.0; all 21.3 km on river polygons drawn by every rule | holds (21.335 min = max, both group sets, both scored readings) |
| caveats | both bcfishpass and link overlay the file; the overlay is left out | holds (bcfishpass SQL above; link's stage 2) |
| caveats | 22 reaches marked not spawning; nothing marks where people looked and found none | holds on the reading that a not-spawning mark is not a survey-effort record |
| caveats | 4,401 of 6,508 km on river polygons after merging | holds |
| caveats | PSF and FISS provenance; link's access gates every rule; median 278 m accessible stream segment in the 125 groups; width on order ≥ 2 | holds (code: every rule `& acc`; run `stream_segment_median_m` over stream & acc) |
| Specification | `known_spawning_read.R` reads at the pin, records link's copies, stops unless as planned, writes known and presence | holds (uhc md5 compared; presence compared group by group, 14 disagree, logged) |
| Specification | `.set_rule_in(stage = "spawn")`; `.ks_default_spawn_sql()` held to a pinned md5 | holds |
| Specification | scorer refusals; scores every rule, group set, branch and reading; by_group rows with anything drawn plus totals; run contents | holds (2,736 = 172 x 8 + 170 x 8; run: see round 4's fixes above) |
| NEWS | the scripts and what each writes; the score definition; set before any score | holds |
| NEWS | "the 116 groups holding known spawning where cwf, fptwg, newgraph and `default` can all draw" | holds |
| NEWS | "`default` draws 0.935 of the known spawning lines on stream lines on 0.184 of their length" | **qualifier dropped** (finding 2) |
| NEWS | far better than random; fptwg and cwf worse; 17 of 168 better on the lines (99 FISS) | holds (common) |
| NEWS | aggregates under NOTICE's unsettled terms, now #361; #76 deleted | holds (#361 open, "Settle the redistribution terms of the files NOTICE lists as unsettled"; #76 answers 410) |
| CLAUDE.md | sets, `default` by fresh, 168 exception-free ladder rules; which script writes which table; aggregates only; on the database's host | holds |
| CLAUDE.md | `0325`, `0330`, `knw_thresholds_table()` never read it; promotion stales rearing, a new minimal build stales spawning | holds (their `list.files()` are non-recursive) |
| CLAUDE.md | unsettled terms are #361; #76 held them and was deleted | holds; no other live doc still points at #76 (historical NEWS entries aside) |
| inst/NOTICE.md | #361 replaces #76 in both places | holds |
| inst/NOTICE.md | `ch_spawn_*.csv` hold "chinook spawning km and counts by group and source, never the reaches" of the known-habitat file; most chinook length is PSF's lines | the PSF share holds (6,553.8 of 6,631.3 km as filed); the content description is incomplete (finding 4) |

## Findings

- **[severity: fragile]** research/parameter_sets.md:330 (score meaning): "the closer a rule comes to drawing only
  the segments that hold known spawning, the higher it scores". The file's own table contradicts it.
  - `example_cwf` puts more of its drawn length on known spawning than `default`: 1,261 km of known spawning in
    14,470 km drawn (ratio 7.33) against 1,432 in 23,644 (ratio 5.09). It scores lower: +0.711 against +0.752.
  - The ladder rule nearest to "only" is `mad>=1|g<=0.03` (ratio 10.37, the highest of the 168, common, stream,
    lines). It scores +0.695 against the ladder's best +0.775.
  - The score is capture minus footprint, so it rewards drawing more of the known spawning as much as it punishes
    extra length. Drawing a segment raises it only where the segment's known cover beats the branch's rate. That
    rate is 1.2 % of length on stream lines and 19 % on river polygons, so even segments that hold some known
    spawning can lower the score.
  - This is the round-4 replacement for the ceiling-of-1 sentence, so the paragraph has now been wrong twice. Cut
    it back to what "The spawning readings" already says ("0 is no better than drawing the same length at random;
    higher is better"). If more is kept, say the score rises with the share of known spawning drawn and falls with
    the share of length drawn.
  - **Rule:** code-check.md "A proxy is not the property" (a sentence describing a result is a claim about the
    criterion: compute it)
- **[severity: fragile]** NEWS.md:3: "`default` draws 0.935 of the known spawning lines on stream lines on 0.184 of
  their length". Both shares are of the accessible branch: capture is over accessible known spawning (`tot` and
  every rule are `& acc`) and footprint over accessible stream length. The research file says so ("1,531 km of
  known spawning on accessible stream lines", "23,644 of their 128,778 km"); NEWS drops it twice.
  - Read as written, the capture is 1,432.4 of 1,549.1 km (17.8 km of known stream lines in the common groups are
    inaccessible) = **0.925**, not 0.935.
  - "0.184 of their length" read as all stream-line length is far smaller than 0.184: only 680,327 of 2,441,211
    segments read are accessible.
  - The sentence before it defines the score on "reachable stream length" but "known spawning" without
    "reachable". Fix: "0.935 of the reachable known spawning lines on stream lines on 0.184 of their reachable
    length".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a restatement that drops a condition
    of its source)
- **[severity: fragile]** research/parameter_sets.md:351-352: "`example_cwf` ... differs from `default` in two ways
  at once, a 3 % gradient everywhere and fwapg's MAD in place of width in 55 of the groups". There are three.
  - cwf also applies bcfishpass's strict width test (> 4 m) in its 61 channel-width groups. That is the same
    difference that, alone, separates `example_newgraph` from `default` in the bullet's first sentence (87 km;
    +0.0005, "better").
  - The third difference is tiny, but the sentence counts the differences and then says the scoring does not part
    "the two". Fix: "in two main ways (and in the strict width test that also separates `example_newgraph`)", or
    drop the count.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a count claim checked against its
    members)
- **[severity: fragile]** inst/NOTICE.md:109-112. The new sentence describes the bcfishpass content of
  `data/tune/parameter_sets/ch_spawn_*.csv` only as aggregates of the known-habitat file, "chinook spawning km and
  counts by group and source".
  - `ch_spawn_presence.csv` also carries `bcfishpass_ch`, a per-group copy of the chinook column of a third
    bcfishpass file, `data/wsg_species_presence.csv`, read at the pin by `known_spawning_read.R:77`.
    `ch_spawn_run.csv`'s `groups_bcfishpass_absent` derives from it too.
  - That file is neither the known-habitat file nor in `parameters/`, which the bullet's earlier sentence covers.
    The files fall under the bullet's glob, so they stay listed as unsettled. But the description of what they hold
    from bcfishpass leaves this source out, and CLAUDE.md asks NOTICE to list each source with its files.
  - Fix: add "and bcfishpass's species-presence flags (`data/wsg_species_presence.csv`) by group".
  - **Rule:** code-check.md "One fact derived twice" (a mask applied by name: list the sources the files actually
    hold)

The code changed since round 4 is otherwise clean. The blanking runs after every verdict and frontier assignment
and before the rows are stored. `scored` is set inside each reading's loop before the nested loop reads it. Blank
strings and NA both reach the CSVs as empty fields (`write.csv(na = "")`). The log prints only the two scored
readings, so it carries no PSF verdict. The changed files carry no host, home path, port, service or client
reference.
