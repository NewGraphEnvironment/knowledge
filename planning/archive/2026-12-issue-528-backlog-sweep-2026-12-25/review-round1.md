## Checklist read

- code-check-python.md: in full (9 headings).
- code-check.md: the prose of all 14 headings under Mechanisms (tables and evidence blocks skipped), and "Documentation Staleness"; 24 headings not read.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`gh` CLI" (in part), "A failed `git fetch` leaves the comparison you make next reading stale refs", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`"; 73 not read.
- code-check-r.md: none of 138 read; the diff holds no R.
- code-check-spatial.md: none of 103 read; the diff holds no spatial code.

index, diff and changed files read from file

## Findings

- **[severity: bug]** planning/backlog.md:2147-2148 (the same text at planning/active/backlog_pass.py:93-94, planning/active/task_plan.md's umbrella draft, and the body of #529; #521's body says each of the three "could be merged") — "Three records in the ten are cited by no document and #521 merges them" is false for one of the three. `TV74532E`'s group (`JEUEPK29;JXHRU58C;TV74532E;WZ5J8RP8`) has no stored PDF on any record: one record holds an HTML file and the other three hold nothing. `do_merge_items()` in `scripts/0275-zotero-attachments-tidy.py` refuses a kept record with no stored PDF. I ran that function offline on the records' present attachments, with the network stubbed: all three possible kept records refuse `TV74532E`, while `GGQI5PI7` and `JQ79N33U` go through into a record of their group that holds the PDF. Batch 92 names this refusal, but only for 18 of the 67 groups. This group is one of the 13, so a session would plan a merge that fails at the live step, and "leave with that reason, or give `0275` a checked path" is not offered for it. Say that two of the three can be merged as the script stands, and that `TV74532E` needs the same choice as the 18.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** planning/backlog.md:2173-2174 (the same text at planning/active/backlog_pass.py, batch 93) — "The flow on those segments still rests on the old area until wet mends its flow tables ... and the research file says so" is true of one of the two flows only. `research/segment_low_flow.md` ("Which segments carry the area of a point further down the river") says the balance's flow is the flow at the polygon's outlet and that routed flow does not use this area. #527's body says "the water balance's flow", and wet#374 names the balance's flow and, for routed, only its runoff depth. The script reads both flows and the write-up's answer rests on routed flow. The batch tells the session to have the research file say this, so following it would write a false statement about routed flow over a correct one. Say "the water balance's flow".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/backlog.md:1176-1177 — "#520 then closes there" names #303 as the issue that may close #520, and #520's and #491's bodies say the same, but #303's own body does not mention #520, nor does its entry in the file's tracks paragraph (line 400). #303 is on a track, so it is started from its body: that session would run `0310` and `DEV=1 0320`, hand over the pick report without saying how much of a coho rearing move the Nazko range makes, and leave #520 open for move 65 to do again. The repo's `CLAUDE.md` puts such a pointer in the target issue's body. Add it to #303's body.
  - **Rule:** none

## Checked and holding

- Zotero counts, from a rerun of the listing script and its detail: 2,563 live records, 83 groups of 178, 16 in scope and all settled, 67 groups of 141 with no verdict; 18 of the 67 with no PDF, 7 with no attachment, 11 with a note; 39 verdict rows (23 merge, 13 left, 3 different); the 13 split ten, two and one; `5F63ZQUX` and `3H7AW369` both in `fraser`.
- "The rest wait on documents outside this repository": this repository's documents cite at most one key of each of the ten groups.
- Each closed-issue bullet: all 18 issues are closed as completed, and each named pull request merged and closes the issues listed; PR #522 leaves #482 open, as the file says.
- 59 issues open now, which is the frozen 57 plus #529 and #530; no pull request open; #429, #162 and #303 open.
- wet 0.15.0 and link 0.116.0 both released 2026-12-25; the catchment manifest built 2026-12-25 and the flows' 2026-12-05; the run record names the tree of 2026-12-04; link's release marks coho present in the Nazko; link's province-wide move is still waiting.
- Batch 93's five segments (one to 1,056 km², four to 882 km²) and the 0 km of changed outcome match the last run's log. That log lists 24 reach segments whose area moves, and the five that change size class are not the same five (the one at 1,056 km² stays in its class, and one 97 km above the Morice changes). The batch does not claim otherwise.
- The Touches lines of batches 92 and 93 against what the issues ask for; the move-order parser gives moves 73 and 74 free, one new clash between them, as named, and no unknown.
- Private text: the public sweep's tree and commits modes report no hits.
