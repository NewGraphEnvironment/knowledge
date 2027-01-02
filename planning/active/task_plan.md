# Task: research/large_rivers.md: consolidate under the length limit (#573)

**If we do it:** a reader finds where young fish are caught on large rivers in one short file that matches what `link`
draws now. **If we never do:** the file stays over the length limit and goes on saying `link` stops cutthroat rearing at
40 m³/s.

The file holds 4,050 prose words against a limit of 3,000. `link` has since cleared the cutthroat limit the file treats
as standing, and the same statement sits in `research/README.md`, three issue bodies and two scripts' comments.

## Decided at the gate

No plan was approved in the planning pane. These are mechanism choices, made by the planning session on 2027-01-02.

- **Neither script is rerun, and the 40 in both stays** (the issue): it is the edge the counts were made on.
  `data/large_river_use.csv` and the logs do not change.
- **Words come out of prose, not into tables.** The length check skips table rows, so moving sentences into a table would
  pass it and shorten nothing. The headings and the existing tables stay.
- **The limits are stated by every config that holds them**, not only the two the issue names. At `link` v0.130.0
  (findings.md, "Which configs hold each limit"): chinook's 100, coho's 40 and steelhead's 60 are open in `default_tuned`
  and the configs that extend it, and held by `default` and every other config; of those, only `default_mad` and
  `default_minimal_mad` size by flow, so only there do they act. Cutthroat's 40 is open in `default`, `default_tuned` and
  the configs that extend them, and still held by `bcfishpass`, `default_extrabreaks` and `default_rearbreaks`, which size
  by width.
- **Cutthroat gets no new recommendation.** The file left the decision to `link`; `link` has made it. The file says it is
  cleared, from which version, and what our records show, including that the test set for the first three species is not
  met by them.
- **The `CLAUDE.md` passage on the two builds also says what the rename breaks:** the plain names now hold newer builds,
  and `knw_parent_read()` refuses the renamed pair. Correcting the names alone would leave a reader running on the wrong
  build.
- **A number that no log prints stays as it is worded** (Plan review). The trace records where it was read, and the PR
  names each one, since the issue's first ask is met for them only that far. Nothing is rerun and nothing is dropped for
  lack of a log.
- **Cutthroat's wording** (Plan review). The table's limit column keeps 100, 40, 60, 40 and none, headed as the limit the
  counts were made against, never "open". The last column keeps its header, "do the records support having cleared the
  limit?", and cutthroat's cell under it reads exactly "on the Elk River, yes; hardly tested elsewhere" (the old cell's
  "contradicted" was about the limit, and under this header would say the reverse). Its recommendation opens "`link`
  cleared the limit in 0.129.0". Every "The map can say" sentence stays. The file says once that "limit" in it means the
  limit the counts were made against.
- **Left as they are:** the sentence in `data-raw/README.md` (the limits `link` "set", past tense, true), the bullet in
  `research/chinook_stream_size.md` (it discusses 100 m³/s and says nothing about whether it stands), "What changed since
  the first set" in `research/review_grades.md` (a dated account of the review set, which `link`'s tuned build draws), the
  released `NEWS.md` entries, and in #301 the members table and the recorded decision options, which are history.

## Phase 1: Trace every claim before cutting

- [ ] Write `planning/active/number_trace.md`: one row per claim of `research/large_rivers.md` as it stands, whether or
  not it holds a number (a caveat such as "the two reports are not independent" is a claim), with its species, river,
  population, value and source. A number, in figures or in words ("one river", "a third"), is traced to the place that
  prints it: the file and its line, CSV row key (`data/large_river_use.csv`) or evidence row
  (`data/literature_evidence.csv`), and the value read there; or a quoted document's page, or a `link` release. A sum, a
  share or a ratio is traced by its arithmetic. Qualifiers are part of the claim ("unregulated", "counted", "at least").
  (Plan reviews: a list of number tokens cannot see two values swapped, and a file name alone can be written without
  opening the file.)
- [ ] A number that no log or table prints (the review found steelhead at 3 of 32 places, the 10 fish on the side channel
  near the Duncan, the 11 salvage records in the pond and the one salvage filed twice; look for more) is marked so in the
  trace, with where it was read: look in `planning/archive/2026-12-issue-301-large-river-flow-limits/` and
  `planning/archive/2026-12-issue-301-cutthroat-bull-trout-large-rivers/`. It stays in the file as worded.
- [ ] Read `link`'s limits again at its newest tag (read at v0.130.0 at planning) and note any config that moved.

## Phase 2: Consolidate `research/large_rivers.md`

- [ ] Correct the limits. State the configs and versions once, in "Where the limits come from" (allow about 220 words):
  which hold each of the four, from findings.md's table, and the releases that cleared them (0.120.0 and 0.129.0).
  Elsewhere one short clause, so the answer's text and "What we recommend" do not say cutthroat's limit still stands. The
  table and cutthroat's cell and bullet read as "Decided at the gate" gives them. "What was counted" says "any of the four
  species with a limit": reword it as the limits the counts were made against.
- [ ] The `**Issues:**` line names the `link` issue that cleared three limits; add the one that cleared cutthroat's (its
  number is in #301's members table, the row that says "decide cutthroat's 40 m³/s").
- [ ] Keep what counts against clearing cutthroat's limit (Plan review, Blocker): our records do not meet the test for
  supporting the clearing; read to the letter they meet the test for speaking against clearing it (39 visits in 4 groups
  that hold cutthroat caught none); and why we do not read it so (19 of the 39 are on the Elk, where a third of visits caught them). Only the
  sentences arguing for a decision now made go.
- [ ] Cut to under 3,000 prose words, aiming about 2,900. That is about a quarter of the file, so it comes mostly from
  saying each thing once. First the repeats: the answer's paragraphs beside the table and the sections (283 words, toward
  150), "What we recommend" beside the findings (keep every "The map can say" sentence, shortened), the two accounts of how
  the counts were read, and sentences that retell a table beside them. Then rewording everywhere. Section aims, now → aim,
  which give way to content: header 361 → 240, limits' origin 133 → 220, counted 168 → 140, visits 447 → 340, steelhead
  188 → 140, Bulkley and Morice 454 → 310, Elk 686 → 500, bull trout 652 → 440, recommendations 344 → 200, limits
  617 → 530. "Limits" is mostly said nowhere else (regulated rivers, the Kettle's 203 visits, placement, the two flow
  loads, Elko Dam, the visits with no area or an unidentified fish): reword it, lose no claim. Only if the file is still
  over 3,000 after that may a claim go, and only one that changes nothing a reader understands, never one this phase says to
  keep; each is named in the trace and in the PR with why.
- [ ] Keep what `link` repeats from this file (its review map's notes and `research/habitat_baselines.md`, both read at
  v0.130.0): chinook and coho are caught above their limits; our electrofishing neither supports nor opposes steelhead, and
  two reports describe it in the Bulkley and Morice; young cutthroat on the Elk at 45 to 55 m³/s, at four places, one the
  pond above Elko Dam; 9 of 28 visits, 5 of 21 in the pond, 4 of 7 at three places, 19 of 20 fish 109 mm or shorter; the
  other 71 visits (51 and 11 in groups that rarely or never caught cutthroat, 9 on the Kootenay); 693 regulated visits;
  bull trout in their first year on the Elk, with reports putting most young in smaller streams.
- [ ] Keep the paragraph on what a retune cannot score, which #491 points at.
- [ ] Update the `**Verified:**` line to the date of this read, saying what was re-read and that no script was rerun.
- [ ] Prove it:
  - prose words under 3,000 by the research-file length check (lines outside fences that do not start `|`);
  - every claim in Phase 1's trace is marked kept (and where), or removed (a duplicate of which line, superseded by
    what, or why it changes nothing), in the trace itself;
  - no line still states a limit as standing:
    `git grep -nE 'still holds|not cleared|Whether to open|0\.121\.0|outside the review map|species with a limit' -- research/large_rivers.md research/README.md CLAUDE.md data-raw/large_river_use.R data-raw/large_river_records.R`
    finds nothing about an upper limit, and every line of the file that says "limit" has been read;
  - a script over the number tokens of the old file and the new lists every token that is new and every token whose count
    fell, and each is explained by a row of the trace;
  - `ONLY=research QUOTED=research/large_rivers.md LOG=<scratch> Rscript scripts/0280-literature-verify.R` exits 0 with 14
    quotes, all `verified_text`, as before the edit. A quote that is removed is named with why, and a paired quote keeps
    its other half (side-channel juveniles with main-stem adults; the Morice coho estimate with "rough" and the
    tributaries).

## Phase 3: The places that agree with it

- [ ] `research/README.md`: the file's row agrees with the file.
- [ ] `CLAUDE.md`: the line on `data/large_river_use.csv` names the limits as the ones the counts were made against, not as
  `default`'s now.
- [ ] `data-raw/large_river_use.R`: the header, the comment above `limits`, the comment on upper-inclusive classes and the
  label the log prints (`large_is`). Comments and one string only; the file still parses.
- [ ] `data-raw/large_river_records.R`: the header. The file still parses.
- [ ] `CLAUDE.md`, "The provincial minimal build …": name them `fresh_default_minimal_20261102` and
  `fresh_default_20261103` (renamed 2027-01-01), and say the plain names now hold newer `link` builds. Leave the sentence
  about the older database's `fresh_default_minimal` with no segments as it is. Add, in two or three sentences (Plan
  reviews, each checked against the code): `scripts/0300`, `0310`, `0320` and `0330` take `SCHEMA` (`0310` also
  `PARENT_MINIMAL`), and their defaults are plain names; some other scripts write a plain name in their code
  (`git grep -nE '<- "fresh_default|FROM fresh_default' -- data-raw 'scripts/*.R'`, and
  `data-raw/database_receipts.R`); `data-raw/minimal_network_check.R` with `STORED=TRUE` reads the names the ledgers give
  and checks no run, so on the November evidence it reads the new builds with no error; and `knw_parent_read()` refuses
  the renamed pair (`R/parent_read.R`).

## Phase 4: The code check, then the three issue bodies

The bodies come after the check, which may change the file's wording (Plan review).

- [ ] `/code-check branch` clean. Give the reader `git show origin/main:research/large_rivers.md` beside the new file, to
  compare claim by claim, qualifiers included, and to check for errors of meaning against the sources.

Then each body: fetch it fresh, change the paragraph named and nothing else, write it with `gh issue edit --body-file`,
read it back and diff against the fetched copy.

- [ ] #558: the paragraph that opens "A cutthroat rearing rule tuned here would still meet" (not the last one, which is
  "Relates to ..."; the issue's wording slips here). It says `link` 0.129.0 cleared the limit from `default` and
  `default_tuned`, so a rule tuned here no longer meets it there; `bcfishpass`, `default_extrabreaks` and
  `default_rearbreaks` keep 40 and size by width, so there it draws nothing.
- [ ] #491: in "An upper flow limit cannot be scored as the tuning stands", the cutthroat sentences only: the limit was
  cleared in 0.129.0, and the 9 of 99 stays. What the tuning cannot score stays.
- [ ] #301: "Cutthroat and bull trout on the large rivers" no longer says the Elk "contradicts `link`'s 40 m³/s limit" as
  a present fact: the limit was cleared in 0.129.0. In the paragraph that opens "Until 2026-12-28", `link` becomes `link`'s
  tuned build, since `default` still holds those three.

## Validation

- [ ] Tests pass (`devtools::test()`).
- [ ] `data-raw/public_sweep.py tree` and `commits` find nothing new.
- [ ] PWF checkboxes match landed work.
- [ ] `/planning-archive` on completion.

The issue's five asks, and what proves each:

| ask | proof |
|---|---|
| under 3,000 words, every number traceable | Phase 2's length check, claim-by-claim trace and token comparison. The PR lists the numbers no log prints and says this ask is met for them only in part |
| cutthroat's limit as `link` holds it, with the version; the other three by config | Phase 1's re-read and Phase 2's first box |
| quotes pass the gate, the README row agrees | Phase 2's gate run, Phase 3's first box |
| `CLAUDE.md`'s line and the two scripts agree; both builds named as now | Phase 3 |
| #558, #491 and #301 corrected | Phase 4's read-back |
