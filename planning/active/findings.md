# Findings — research/stream_temperature.md: re-verify against what it describes (#383)

## Issue context

**If we do it:** `research/stream_temperature.md` says what the stream-temperature network models do as of a current
date, so a reader can rely on it. **If we never do:** the file keeps a `**Verified:**` date of 2026-10-06 and the
research-file check flags it at every pass.

`research/stream_temperature.md` (1,079 prose words, under the length limit) was last verified on 2026-10-06, and the
research-file check flags it for age (`research_check.sh`, 2026-12-06). Re-read it against what it describes: the
model memos and code its header names, the issues in other repos it cites, and the group library's temperature
collection and the `temperature` store. Revise what has moved, say which version each figure is on, and give it a
current `**Verified:**` date; its `research/README.md` row says what it covers today. Its header names the company
as "NGE": write "New Graph", the public form. The next `/backlog-sweep` places it.

## First read (2026-12-06, while drafting the plan; none of it is a verdict yet)

Taken from `gh`, `git` and the checkouts on the planning machine. Phase 1 turns each line into a verdict.

- **Correction from the plan review (2026-12-06):** the sibling checkouts used above are behind their remotes (wet by
  314 commits, link by 713, the two Nechako repositories and the logger archive by 2), so every wet and link
  statement below that comes from a checkout is stale: wet's `origin/main` is 0.11.0, and Phase 1 re-reads all of it
  at `origin/main`.
- The file's header pins `fish-passage-22` `526d02c` and `fish-passage-22b` `1464c9d`. Both exist. Each repository is
  public now and two commits past its pin, 2026-11-01 (a bibliography change that drops local attachment paths) and
  2026-11-09 (a `.claude/settings.json` that keeps session links out); the remote's compare for each shows only those
  two files. The Skeena model is two private repositories: our fork (last push 2025-09-24, tip `c128f14`) and its
  upstream (last push 2026-06-16, three commits ahead of the fork, one adding a Stan file without the network term).
  The two rendered memos return 200 today; the Zenodo DOI redirects (302) and a check must follow it.
- The file's cited issues, by state today: wet's station-temperature issue (closed 2026-10-06), its PCIC
  channel-scale pilot (closed 2026-11-23); link's growing-season issue (open, last updated April 2026); this
  repository's DFO-layers issue, which the file's `#20` names (closed); the 22 repository's kriging issue (closed
  2024-07-11) and its warm-phase issue (open). wet's daily-fill issue (closed 2026-10-08) and link's
  literature-evidence issue (open) are not cited by the file. The first read took the file's `#20` for link's.
- wet (0.7.1 in the stale checkout; 0.11.0 at its remote, to be re-read) now has `wet_temp_daily()` (hydrometric stations, then small-stream loggers),
  `wet_temp_fill()` (open-loop air2stream plus a Kalman smoother and peer stations; held out at 999 station-years it
  gives 0.48 °C on 7-day gaps against 1.31 for air2stream alone) and `wet_temp_gsdd()`. Its research files include
  station water temperature, the fill, the network model and a Bayesian alignment. Open wet work: kriging on the
  network, the whole-station baseline on the logger pool.
- The file's "Fisheries/temperature holds 47 items": `data/temperature_members.csv` has 48 rows (49 lines with the
  header; the first read said 47) and `data/temperature_additions.csv` 15. The temperature evidence rows by variable today: temperature 217,
  degree_days 39, air_temperature 14 (of 1,304 rows).
- `research/thermal_requirements.md` is verified 2026-10-15 and names this file as its background; `research/README.md`
  line 23 is the row to edit.

## Errors Encountered

| Error | Resolution |
|-------|------------|
