# Code-check round 1: branch 572-backlog-sweep-2026-12-31

## Checklist read

- code-check-python.md: in full
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped), and "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present", "Percent-encode a URL at construction, not at consumption", "\"Public bucket\" ≠ listable: GetObject vs ListBucket"; 21 headings not read
- code-check-r.md: "Regenerated binaries churn git even when nothing changed", "A `data-raw/` script must load the source tree, not the installed package", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "`identical()` on two reader results tests the reader, not the file", "Copy a live SQLite database with its `-wal`"; 137 not read
- code-check-shell.md: "An S3 multipart ETag depends on the uploader's part size, so try every size that gives its part count", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`", "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "A failed `git fetch` leaves the comparison you make next reading stale refs", "`aws s3 cp` cannot tell a missing key from a missing bucket"; 74 not read
- code-check-spatial.md: no heading names anything this diff uses; 103 not read
- index, diff and changed files read from file

## Findings

- **[severity: fragile]** planning/backlog.md:355 (written by planning/active/backlog_edits.py:35) — "its runs start once link's update to the latest fresh has merged" stopped being a pending condition after the commit. NewGraphEnvironment/link PR #733 merged at 2026-12-31T19:15:32Z and closed link#730, about four minutes after a4abb58a; link PR #729, the other merge link#502's Decisions name, was in at 17:13Z. PR #733's body reports every persisted table identical, the outcome link#502 required before starting. So what is left before link's province-wide runs is link's own pre-run gate, and they can start at any time. A session reading this line would think there is still a merge to wait for. That matters twice here: #558's first question has to be answered before move 65's evidence build, and move 82 is "best done before the retune". Move 65 itself still waits (the builds are not made, and #162 is open), so its row stands. The same sentence is in planning/active/task_plan.md:47, :62 and :71, and planning/active/findings.md:47. Fix it in the script, then rerun the script over `origin/main`'s file.
  - **Rule:** code-check.md "Written data outlives the fix"
- **[severity: fragile]** planning/active/task_plan.md:121 (the draft of #573, filed with the same scope) — it names #558's last paragraph as the issue text that still treats cutthroat's 40 m³/s limit as standing, and gives it a checkbox. Two more open issues say the same. #491, under "An upper flow limit cannot be scored as the tuning stands", has cutthroat "at their 40 m³/s" and the catches "too few to clear the limit". #301, in "Cutthroat and bull trout on the large rivers", has the Elk River catches contradicting "`link`'s 40 m³/s limit". `link` holds 9999 for westslope cutthroat's `rear_mad_max` in `default` and `default_tuned` from v0.129.0 (40 at v0.128.0). A session that works #573 to its checkboxes leaves #491, the retune's own instructions, describing a limit `link` no longer has. Add both to #573's list, or correct them with this pass's other body edits.
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and found true

- The script over `origin/main`'s file gives the committed file byte for byte (7 edits); a second run refuses with exit 1.
- Parser: moves 82 and 83 are free, both tick on a copy, `umbrellacheck` prints nothing for either body, `unplaced` gives #572 alone from the 53 frozen numbers (#568, #571 and #572 on the base file), and the only new clashes are 44, 49 and 65 with 82, and 65 with 83.
- Every existing Touches path is tracked; the two new logs are marked as new. No other file reads the changed register row in a way that needs an edit: the bull trout spawning and chinook pages pin only the header or their own rows.
- `link`'s thresholds at v0.127.0, v0.128.0 and v0.129.2, for bull trout in `default` and `default_tuned`.
- The repick from 0.1349, rerun on a scratch copy: MAD 0.35 and 13.49 % on both tables, 56.5 (SE 75.5) and 69.3 (SE 73.7) behind; 65.3 from 10.49 %; 30.6 from 15 % (tracked log).
- The register's check and test, the block's digit rule, `START=register` being DEV only, and `research/habitat_literature.md` at 2,849 of 3,000 words.
- The old address: every tracked use outside logs and run records is named by batch 102, the two in the methodology bundle included. Four public files gave the same bytes and ETag at both addresses, and one private file was refused at both. The provenance note's published copy differs from the tracked one.
- The bundle's six local pins are all in the archive index. Its md5 list holds no script, so the figure and the build stamp are the only elements the address change itself moves.
- Issue and pull request states behind the four closure lines and the two track edits; the research-file check's eight flags.
- Private text: the public sweep's `tree` and `commits` modes, and a read of the added text for hosts, home paths, credentials, clients and private links. Nothing found.

Not checked: the absence of `discharge.wet_load` (no database answered from here), and a rebuild of the methodology bundle.
