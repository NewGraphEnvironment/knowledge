# Task: Tune the habitat definitions and review them on a map (#301)

The tuned fish habitat definitions are drawn on the network link draws and shown on a review map, first for four
watershed groups: MORR, BULK, PINE and SETN. This is the umbrella. Its next piece is link's: the habitat GeoParquet for
those groups. No piece in this repo is free, so this move brings the umbrella's record up
to date and gives the piece after link's, the review map's tiles, its place in the order.

The pull request says `Relates to #301`. It never says it closes #301, whatever the resume block's check of the pull
request asks: #301 stays open for link's GeoParquet, the tiles, the review and the release.

## What exploration found (2026-12-27)

- **Nothing here can be built yet.** Of the members in this repo, all are closed but #303, the pick report, which waits on
  link's province-wide build, still to be made.
- **link's GeoParquet is ready to start.** It is open, no session has claimed it and no pull request is open in link. Its
  body has the grades' path and columns. The uploaded grades and link's published export of `default_tuned_parent` name the
  same build, so the grades need no rerun: the grades' manifest gives run `20261226_011920-2e8703f0` at link commit
  `ec033c70`, and the export was written at that commit on 2026-12-26.
- **#301's row for #302 is out of date.** It says "its pull request closes it"; #302 closed with PR #538.
- **The tiles would be passed over.** They are named only under "To file when reached". The order is read from the
  Members table, so once link's GeoParquet closes, the next row read would be the release stage's province-wide build. A
  row that names no issue, waiting on the GeoParquet, makes the table say "file this" at the right time.
- **link's tiles cannot carry the grades as they are.** link's current tile contract (its second version) has no column for
  a grade or a key's status, and cannot gain one in place. link already keeps a separate contract for its change tiles, so
  whether these are a new version or a contract of their own is link's to decide (the plan's review).

## Decided at the gate

No one approved this plan in the pane; these are mechanism choices made while drafting (2026-12-27).

- **link's GeoParquet is built in link, not from here.** It changes link's code, so it takes its own session, branch and
  review there. This move does not start it; its report names it as next.
- **The tiles issue is not filed yet.** This repo files a piece when it is reached, and the tiles read a file that does not
  exist. The row and its entry are written so that filing it is a copy.
- **No measurement, no code, no change to a published definition or grade.** The release is none (`Bump: none`).
- **Branch named for the work.** The generated name belongs to an earlier move of #301, merged with PR #538.

## Phase 1: The umbrella's record

- [x] Read #301's body again, and check whether link's GeoParquet has been claimed or closed since; if it has, the rows
      below say so
- [x] #301's Members row for #302: "closed 2026-12-27 by PR #538" (UTC, as the other rows) in place of "its pull request closes it"
- [x] #301's Members table, directly after the row for link's GeoParquet, a row of three cells (the review gave the exact
      form, since a sentence in the last cell cannot be read and would stop the order later):
      1. `to file: the review map's tiles`, with no issue number or link in it
      2. the piece, pointing to "To file when reached", and saying that the tiles issue's number replaces this row's first
         cell when it is filed, so no second row is added
      3. the full reference of link's GeoParquet issue (owner, repository and number) followed by `merged`, and nothing else
- [x] #301's "To file when reached", the tiles entry. Reword its source, "from link's habitat export once #302's grades are in
      it", to link's habitat GeoParquet, which carries #302's grades. Add what the issue must ask for: for each species and
      stage the grade, its status and what link draws of its rule (the owner's answer of 2026-12-26); that link's current
      tile contract has no column for them, and which form the new one takes is link's to decide; private, as the grades
      are; and the limits a reader needs beside the grades, by pointing at `research/review_grades.md`
- [x] Read the table back three ways: the next member is still link's GeoParquet; the new row reads as naming no issue,
      directly after it; and the new row's waits-on cell, read on its own by the same reader, gives link's GeoParquet issue
      merged. The first two pass with a broken cell, so the third is the check. Then compare the body before and after:
      only these three places moved
- [x] `planning/backlog.md`'s habitat-map track sentence: #302 closed with PR #538, and the tiles have a row in #301 that
      waits on link's GeoParquet. Merge `main` in first, since other moves edit the file

## Phase 2: Close out

- [x] `/code-check branch`, `python3 data-raw/public_sweep.py tree` and `commits`. Known
      hits: three in `.gitleaks.toml` (lines 28, 46 and 64) from `tree`, which backlog move 75 is for, and none from
      `commits`; anything else is new
- [x] Archive, then the pull request, with `Relates to #301` and `Bump: none`

## Validation

- [ ] Tests pass (no code changes, so not run here; the pull request's checks run the suite)
- [x] `/code-check` clean (once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

How each change is proved: the Members table is read back in order after the edit, with each row's wait; the body is
compared before and after; the backlog edit is one sentence, read in the diff.
