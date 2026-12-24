# Task: Decide the rule for adding a watershed group to link's coho range (#506)

**If we do it:** a watershed group enters or leaves `link`'s coho range by a stated rule, and the upper Fraser groups are
settled on the records already judged. **If we never do:** `link` keeps modelling coho in the Bowron and Willow on a
doubtful entry and a compilation, and leaves out the Nazko and Francois Lake groups, where surveys recorded coho.

## Open decisions

1. **Which rule decides whether an upper Fraser group is in `link`'s coho range?** `link` marks the Bowron and Willow on one weak record each. It leaves out the Nazko, where DFO recorded coho in 1999 and counted 6 spawners in 2001; no inspection record was found behind either count.
   - (a) Recommended: a group comes in on surveys in two or more years, or on one survey confirmed by a photo, a genetic or an eDNA sample. A group already in stays. The Nazko comes in. The Bowron and Willow stay, with their weak records stated, and `link` goes on mapping about 3,000 km of coho rearing in the two. Undoing it takes one table edit and a model rerun.
   - (b) the same test decides who is in at all. The Nazko comes in, and the Bowron and Willow go out: at the next model run, maps and reports lose those 3,000 km of coho rearing. DFO calls coho in the Bowron unconfirmed, not absent. Undoing it takes one table edit and a model rerun.
   - (c) change nothing until a new survey or a tested eDNA sample. The Nazko stays out and the Bowron and Willow stay in.
   If not answered: the build stops after Phase 1 and changes no group, Francois Lake included.
2. **On 2026-11-01 you kept coho out of the Francois Lake group. Do the 2018 trapping records, now read, change that?** One crew trapped two fry and scooped up six more at one site, and named them coho in the field, with no photo or genetic sample.
   - (a) Recommended: no, keep it out until a photo, a genetic or eDNA sample, or a survey in another year confirms coho. Your reason then, that a single record could be a misidentification, still stands. Coho habitat stays off the maps there.
   - (b) yes, bring it in as a stated exception, whatever the answer to question 1. `link` starts mapping coho across the group, where it now maps about 2,700 km of chinook rearing, on that one site. Undoing it takes one table edit and a model rerun.
   If not answered: it stays out, as (a).
3. **If question 1 is (b), does the Willow go out now, or after our 2026 eDNA results?** Three 2025 samples there were untested. Whether any 2026 site lies in the group is not recorded.
   - (a) Recommended: after the 2026 results. Only the Bowron goes out now. If the results show no coho in the Willow, or no site lies there, the Willow goes out then.
   - (b) now, with the Bowron. A later detection would bring it back in.
   If not answered: it waits, as (a). It changes nothing unless question 1 is (b).
4. **Does the rule hold for upper Fraser coho only, or for every species and group?** Elsewhere one record since 1950 is enough to keep a mark, and you decided most of the unmarked salmon and steelhead groups on 2026-11-01 by their number of sites and dates.
   - (a) Recommended: upper Fraser coho only. Every other species and group keeps the calls already made.
   - (b) every species and group. Nothing else changes in this move: it reopens those calls, and the sources behind their records must be read first, so the build files that as its own issue.
   If not answered: upper Fraser coho only, as (a).

## Decided at the gate

No plan gate ran in this pane: the plan is parked for the coordinator's plan gate, and the questions above are the owner's.
Mechanism, decided here:

- **The change to `link`'s table is proposed as an issue in `link`, not a pull request from here** (the issue's last task).
  The table moves an output token and needs `link`'s own checks.
- **`link`'s existing review is the starting point.** `link` already has a stated presence rule (one record dated 1950 or
  later), an overlay of its own cells and a tracker of reviewed ones. On 2026-11-01 the owner kept coho out of FRAN, STUR
  and CHES there, and out of STUL for a falls below its record. #506 does not mention this, so the write-up does.
- **CHES, STUR and STUL stay out under every option**: none has a survey behind it, and `link`'s tracker already says so.
- **No tuning run in this move.** A range change can move the coho rearing pick (findings), so the pick report is filed
  as its own waiting issue in Phase 3.

## Phase 1: Record the answers and restate where things stand

- [ ] Read the owner's answers in #506's body (`### Answered at the plan gate`), write them under "Decided at the gate"
      with the date, and remove them from `## Open decisions` (the heading goes with the last one).
- [ ] Re-read `link`'s current table at its `origin/main`, and stop if any of BOWR, WILL, NAZR, FRAN, CHES, STUR or STUL
      differs from the findings table: coho marked in BOWR and WILL only; no `co` overlay row for any of the seven (six have
      `ko` rows, which are not this move's); `CO` tracker rows, all `keep`, for CHES, FRAN, STUL and STUR only.
- [ ] Check whether #505 has moved: a 2026 result in WILL, CHES or STUR is read before the rule is written.

## Phase 2: Write the rule into `research/coho_upper_fraser.md`

- [ ] Add a short section, "The rule for link's coho range": the rule in one or two sentences, its scope, who decided it
      and when, and a table of the seven groups (in range now, what it rests on, in range under the rule, why).
- [ ] Say beside it what `link` does today: one record since 1950 supports a mark, and an unmarked group with records was
      decided case by case (sites, dates, barriers); its check reads the Province's observations and `link`'s own, not
      NuSEDS, so it cannot see the Nazko counts; and the 2026-11-01 review's calls on CHES, FRAN, STUL
      and STUR.
- [ ] Say what a group needs to change its answer later: what would confirm FRAN, and what a 2026 eDNA detection or a
      negative with a passed control would mean (a detection counts for a group; a negative at a few crossings does not
      show absence).
- [ ] Revise the statements this supersedes: "What this means for link's coho range", its last line ("not decided here
      (#506)"), `In brief`'s last bullet, the `Verified` and `Issues` header, and `research/README.md`'s row. State the
      range as "to change by the issue filed in `link`", not as changed.
- [ ] Apply the written rule to the seven groups, and to the four upper Fraser groups that stay in on surveys (BLAR, COTR,
      LCHL, NECR): it gives exactly the cells Phase 3 proposes, with FRAN named as an exception if question 2 is (b).
- [ ] Check the file's quotes: `ONLY=research QUOTED=research/coho_upper_fraser.md LOG=<scratch>` on
      `scripts/0280-literature-verify.R` exits 0.
- [ ] `NEWS.md` bullet, in the form the last research-only entries take.

## Phase 3: Propose the change in `link`

- [ ] If the answers change no cell (question 1 (c) and question 2 (a)), file no range change, and say so in the pull
      request. The last three tasks still apply where their answer was given.
- [ ] Push the branch first, so the research file can be linked at a commit.
- [ ] Search `link`'s open issues and pull requests again for presence work, then file one issue there holding: each cell
      to change and its new value; the rule, its scope and a link to the research file at a commit; and what `link` has
      to settle, which is the four points in the findings ("What a change means in `link`").
- [ ] Tick #506's plan in its body, with the rule and a link to the `link` issue, and revise its "To file when reached"
      line to say what triggers it (`link`'s change released, then an evidence build that reads it).
- [ ] If any cell changes: file the coho rearing pick report here as a waiting issue now, naming what it waits on (the
      `link` change released, then an evidence build that reads it) and that it goes to the owner before any retune.
- [ ] If question 1 is (b) and question 3 is (a): add a task to #505's body to settle the Willow when the 2026 results are
      in, with what each result means for it.
- [ ] If question 4 is (b): file the reading of the other species' and groups' records as its own issue.

## Owed at the end (reported, done after merge)

- [ ] The coho rearing pick report, on the issue Phase 3 files, once `link`'s change is released and an evidence build
      reads it. Drop this item if no cell changes.

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the written rule, applied to the groups, gives the cells proposed; every group's
row in the rule table is read against the records table above it and against `link`'s tracker; the quotes by the `0280` run; the public text by the branch sweep; the `link` issue by reading each
cell it names back from `link`'s files.
