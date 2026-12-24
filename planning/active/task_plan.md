# Task: Decide the rule for adding a watershed group to link's coho range (#506)

**If we do it:** a watershed group enters or leaves `link`'s coho range by a stated rule, and the upper Fraser groups are
settled on the records already judged. **If we never do:** `link` keeps modelling coho in the Bowron and Willow on a
doubtful entry and a compilation, and leaves out the Nazko and Francois Lake groups, where surveys recorded coho.

## Decided at the gate

The owner answered the four questions in #506's body on 2026-12-24 (the questions and their options as asked are in this
file at 69d97681):

1. **Which rule decides whether an upper Fraser group is in `link`'s coho range: (a).** A group comes in on surveys in
   two or more years, or on one survey confirmed by a photo, a genetic or an eDNA sample. A group already in stays. The
   Nazko comes in; the Bowron and Willow stay, with their weak records stated.
2. **Do the 2018 trapping records change the 2026-11-01 call on Francois Lake: (a), no.** It stays out until a photo, a
   genetic or eDNA sample, or a survey in another year confirms coho.
3. **If question 1 is (b), when does the Willow go out: (a), after the 2026 results.** It changes nothing, as question 1
   is (a).
4. **The rule's scope: (a), upper Fraser coho only.** Every other species and group keeps the calls already made.

So one cell changes: NAZR `co`, to present.

Asked again on 2026-12-24, after the review found that DFO's 1999 Nazko record is marked present beside a spawner count of 0:
does the Nazko still come in? **Yes: DFO's presence mark decides a year,** and the 0 is stated in the file and in link#669.

Mechanism, decided at the park:

- **The change to `link`'s table is proposed as an issue in `link`, not a pull request from here** (the issue's last task).
  The table moves an output token and needs `link`'s own checks.
- **`link`'s existing review is the starting point.** `link` already has a stated presence rule (one record dated 1950 or
  later), an overlay of its own cells and a tracker of reviewed ones. On 2026-11-01 the owner kept coho out of FRAN, STUR
  and CHES there, and out of STUL for a falls below its record. #506 does not mention this, so the write-up does.
- **CHES, STUR and STUL stay out under every option**: none has a survey behind it, and `link`'s tracker already says so.
- **No tuning run in this move.** A range change can move the coho rearing pick (findings), so the pick report is filed
  as its own waiting issue in Phase 3.

## Phase 1: Record the answers and restate where things stand

- [x] Read the owner's answers in #506's body (`### Answered at the plan gate`), write them under "Decided at the gate"
      with the date, and remove them from `## Open decisions` (the heading goes with the last one).
- [x] Re-read `link`'s current table at its `origin/main`, and stop if any of BOWR, WILL, NAZR, FRAN, CHES, STUR or STUL
      differs from the findings table: coho marked in BOWR and WILL only; no `co` overlay row for any of the seven (six have
      `ko` rows, which are not this move's); `CO` tracker rows, all `keep`, for CHES, FRAN, STUL and STUR only.
- [x] Check whether #505 has moved: a 2026 result in WILL, CHES or STUR is read before the rule is written.

## Phase 2: Write the rule into `research/coho_upper_fraser.md`

- [x] Add a short section, "The rule for link's coho range": the rule in one or two sentences, its scope, who decided it
      and when, and a table of the seven groups (in range now, what it rests on, in range under the rule, why).
- [x] Say beside it what `link` does today: one record since 1950 supports a mark, and an unmarked group with records was
      decided case by case (sites, dates, barriers); its check reads the Province's observations and `link`'s own, not
      NuSEDS, so it cannot see the Nazko counts; and the 2026-11-01 review's calls on CHES, FRAN, STUL
      and STUR.
- [x] Say what a group needs to change its answer later: what would confirm FRAN, and what a 2026 eDNA detection or a
      negative with a passed control would mean (a detection counts for a group; a negative at a few crossings does not
      show absence).
- [x] Revise the statements this supersedes: "What this means for link's coho range", its last line ("not decided here
      (#506)"), `In brief`'s last bullet, the `Verified` and `Issues` header, and `research/README.md`'s row. State the
      range as "to change by the issue filed in `link`", not as changed.
- [x] Apply the written rule to the seven groups, and to the four upper Fraser groups that stay in on surveys (BLAR, COTR,
      LCHL, NECR): it gives exactly the cells Phase 3 proposes, with FRAN named as an exception if question 2 is (b).
- [x] Check the file's quotes: `ONLY=research QUOTED=research/coho_upper_fraser.md LOG=<scratch>` on
      `scripts/0280-literature-verify.R` exits 0.
- [x] `NEWS.md` bullet, in the form the last research-only entries take.

## Phase 3: Propose the change in `link`

- [x] The answers change one cell, NAZR `co`, so the change is filed.
- [x] Push the branch first, so the research file can be linked at a commit.
- [x] Search `link`'s open issues and pull requests again for presence work, then file one issue there (link#669) holding: each cell
      to change and its new value; the rule, its scope and a link to the research file at a commit; and what `link` has
      to settle, which is the four points in the findings ("What a change means in `link`").
- [x] Tick #506's plan in its body, with the rule and a link to the `link` issue, and revise its "To file when reached"
      line to say what triggers it (`link`'s change released, then an evidence build that reads it).
- [x] If any cell changes: file the coho rearing pick report here as a waiting issue now (#520), naming what it waits on (the
      `link` change released, then an evidence build that reads it) and that it goes to the owner before any retune.
- [x] Not needed, by the answers: the Willow task for #505, and an issue on other species' records. #505 gained one task
      instead, reading any 2026 detection against the rule.

## Owed at the end (reported, done after merge)

- [ ] The coho rearing pick report, on #520, once `link`'s change is released and an evidence build
      reads it. Drop this item if no cell changes.

## Validation

- [x] Tests pass (2026-12-24: 78 jobs, 3,767 expectations, 0 failed, 5 skipped for data or a database not here)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the written rule, applied to the groups, gives the cells proposed; every group's
row in the rule table is read against the records table above it and against `link`'s tracker; the quotes by the `0280` run; the public text by the branch sweep; the `link` issue by reading each
cell it names back from `link`'s files.
