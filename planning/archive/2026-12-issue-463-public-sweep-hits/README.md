## Outcome

`data-raw/public_sweep.py`'s GitHub modes now report every distinct match in an item rather than the first per pattern,
the project-name pattern passes over the backlog sweep's own branch name, and one retitle entry, which cannot be
edited, is accepted by its timeline event and matched text. Descriptions were tightened on 12 issues and pull requests.
Reporting every match was the lesson: with one match per pattern, an item's second match shows only after its first is
edited, and each run costs some hundreds of API calls.

## Measurement

- The `github` mode exited 1 with 30 lines when the plan was drawn (2026-12-21), 17 of them the branch name. On the
  final code it exits 0 with no hits (2026-12-22, about 8 minutes a run).
- A scratch harness of 10 cases fails 8 on the old script and passes 10 on the new one; 8 reintroduced defects each turn
  a case red.
- Review: three rounds. Round 2 found a wrong sentence inside round 1's fix, so round 3 enumerated 46 members and cut
  two planning sentences.

Closed by: the pull request for branch 463-older-issue-and-pr-text-trips-the-public
