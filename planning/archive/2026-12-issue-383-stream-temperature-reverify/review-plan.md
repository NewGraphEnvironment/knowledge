# Plan review for #383 (research/stream_temperature.md: re-verify against what it describes)

Blockers raised: 2
Owner forks: 1

A Plan-agent review run 2026-12-06 before the baseline, read-only, against the issue, the file, the sibling checkouts
and the remotes. Each finding below was probed (by the reviewer, and the Blockers and the miscounts again by me)
before it was folded or declined.

## Blocker

- **B1. Every sibling checkout is behind its remote** (wet by 314 commits, link by 713, `fish-passage-22` and
  `fish-passage-22b` and the logger archive by 2). wet's `origin/main` is 0.11.0 (the first read took 0.7.1, and
  its fill's validation has been rerun at 1,005 station-years). Probed: held (wet's DESCRIPTION at the remote reads
  0.11.0). Folded: Phase 1 opens with a fetch of each and a read at `origin/main`, and re-takes every figure the
  first read took from a checkout; the gate notes list what wet added since (per-segment air temperature, Upper
  Bulkley loggers, catchment traits per segment).
- **B2. The Skeena model is two private repositories**, and the first read used the fork, which is three commits
  behind its upstream; one of the three is model code (a Stan file without the network term). Probed: held (the
  upstream's pushes and commits read through `gh api`). Folded: the gate notes and `findings.md` say so; Phase 1
  reads the upstream tip and names the commit the file rests on.

## Gap

- **G1 to G10, G12, G13.** Claims in the file with no box checking them: the `fish-passage-22` row and 22b's site and
  week counts; the shared initial temperature, open-loop `eTemp` and `ePrediction`; the GSDD rules; the validation
  claim, against wet's parity check with the Skeena model; the computed "30–60×", "0.9–0.95 at 300 km" and "half the
  variance" (the reviewer's recomputation: 0.9–0.95 holds only under an exponential in `3d/range`, the implied SDs
  hold at 1.43 and 1.16 °C); the packages, manual-step and reuse lists; the Zenodo records (the file's 24 sites
  against wet's two records); the DFO layers and the thermalscape; link's configs, whose README now names a
  temperature dependency; wet's own pointer back to this file. Folded: one Phase 1 box each (probed: the file's
  sentences exist as quoted).
- **G11. The file's `#20` is this repository's closed DFO-layers issue, not link's evidence issue.** Probed: held
  (the issue is closed and titled for the DFO layers). Folded: the issue-state box lists the file's real citations.
- **G14. The members file has 48 rows, not 47.** Probed: held (49 lines with the header). Folded into the Zotero box,
  with `thermal_requirements.md`'s 46 and the 2026-10-15 store log's 52 to be told apart; the store manifest is read
  through `cred`, and unreadable is a verdict.

## Assumption

- **A1. Wording of verdicts on the models (an owner fork).** An archived plan in wet for its own network-model file
  records that public text about these models follows the owner's rules (one team, offer and need, the models cited
  by their public memos without a verdict), waiting for the owner's word. This file carries verdicts ("overstates",
  "thrown away", "cheapest improvement", "Validation: none"). Written under `## Open decisions` in `task_plan.md`;
  the plan states the sources' contents without the adjectives meanwhile and asks before Phase 2 rewrites those four
  passages.
- **A2, A3.** The move's number and batch are consistent (move 41, the section headed `### 60.`); the contradictory
  clause about editing a neighbour is rewritten: no neighbour is edited, a wrong one is reported in the PR.

## Ordering and scope

- **O1.** The consumers grep (this repository and wet's files) moves to Phase 1, before the rewrite. Folded.
- **S1.** Scope holds: the file, one README row, the PWF. Four other open moves list `research/README.md`; Phase 3
  checks the one-row edit against `origin/main`.

## Public-repo rules

- **P1.** Visibility probed: `fish-passage-22`, `fish-passage-22b`, wet, link, the logger archive and the 2025
  reporting repository are public; both Skeena model repositories are private.
- **P2. The private repository's name stands in the file's table cell, header and Zotero bullet.** The two memo URLs
  carry the name publicly and stay; the cell and prose name it by what it is. Folded (Phase 2, Phase 3's grep).
- **P3. "NGE" also stands in the `research/README.md` row.** Folded into Phase 2 and the Phase 3 grep. "New Graph"
  is the issue's own instruction.
- **P4. The plan's notes name no other repository's issue by number.** Held (grep of the planning notes); a sentence
  now says the claim table cites by description.

## Acceptance

- **AC1 to AC5.** The checks are mechanical but their pass conditions were loose: the research check's exact line
  (today `FLAG age`, then a line ending `OK`), the NGE grep extended to the README row, a command for private names
  and home paths (grep plus soul's `private_refs.sh`), a pass condition for each cross-reference (the issue's state,
  a final 200 after redirects), and a grep that every figure taken from wet or a model carries an "as of". Folded
  into Phase 3. AC6: the validation block is boilerplate for a prose-only change, accepted.

## Files the plan names

research/stream_temperature.md
research/README.md
research/thermal_requirements.md
data/literature_evidence.csv
data/temperature_members.csv
data/temperature_additions.csv
scripts/README.md
