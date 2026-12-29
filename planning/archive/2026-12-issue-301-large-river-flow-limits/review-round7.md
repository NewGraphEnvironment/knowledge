# Review round 7: the merge of `origin/main` (3209ccff) and the sentence that follows it (b1f2d349)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under "Mechanisms" (tables and evidence blocks skipped), and "Documentation
  Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present" and "Secrets in Committed Files". The
  other 22 headings were not read.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", its opening. The other 78
  were not read: the diff holds no shell.
- `code-check-r.md`: none of its 142 sections read; the diff holds no R.
- `code-check-spatial.md`: none of its 103 sections read; the diff holds no spatial code.

index, diff and changed files read from file

## Clean

No issues found.

## What was checked and held

- **The new sentence** (research/review_grades.md:133-134). `large_rivers.md`, read whole, says what the records show for each
  of the three species: chinook on 61 of 172 visits above the limit, coho on 95 of 224, steelhead on none of 177, which it says
  settles nothing, with two reports for the Bulkley and Morice. The sentence claims no result, so it does not overstate
  steelhead's. The link is to a tracked file in the same directory.
- **The rest of that bullet.** "Electrofishing samples a river's margins" and the chinook clause agree with
  `chinook_stream_size.md` ("On `rear_mad_max`" and "Margins, not channels") and with `large_rivers.md` ("What this is not").
  `chinook_stream_size.md` sends readers to the same page for the same three species.
- **The page against the other page.** Both say no fish record set the limits, that they were 100, 40 and 60 m³/s, and that
  `link` has cleared them. The 165 km added on the Bulkley is the length `large_rivers.md` gives below the Morice's mouth.
- **Other places that say the reading is pending.** None. Tracked files outside `planning/archive/` and `scripts/logs/` were
  searched for the issue number, for large rivers, main stems and margins, for the limits by value and by parameter name, and
  for "being read", "pending", "owed", "awaits" and "waits on". Every hit on the issue number names the finished page or its
  scripts. `planning/backlog.md` line 417 lists the issue as waiting on nothing, beside the page's name, which is right while
  its pull request is open.
- **NEWS.md, by command.** Its non-blank lines are the two parents' less one copy of the merge base's: none lost, none
  extra. The base's whole file follows the development section byte for byte. No heading repeats among the 118, and the 117
  versions run in descending order. No tracked file holds a conflict marker.
- **What the second commit changes.** That one sentence and nothing else. This is the first fix to it, and it answers round
  6's finding.
- **Private text.** The added lines and both commit messages were searched for paths, hosts and credentials: none.

Noted, not a finding: the archive's own `README.md`, under "Owed", still has `review_grades.md` taking this result after both
pull requests merge. The second commit already links it there, so what is left of that item is `link`'s map text.

The test suite was not run. The repository's public-text sweep was started and stopped before it finished, to spare the
machine, so it gives no result here.
