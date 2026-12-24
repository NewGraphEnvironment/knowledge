# Code-check round 4 (#500)

## Checklist read

- code-check-python.md: in full (nothing in the diff is Python).
- code-check.md: the prose of all 14 H3 under "Mechanisms", without the table rows; and, under "Rules that stand alone",
  "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present" and "An assertion
  that matches an interpolated value cannot see the claim around it". The other 22 headings not read.
- code-check-r.md, 21 headings read, 116 not: "Moving prose into a code chunk hides it from tools that scan the document",
  "A `data-raw/` script must load the source tree, not the installed package", "`lintr` also resolves against the installed
  package, not the source tree", "Tests that silently do not run", "A duplicate knitr chunk label fails the build, and
  reading the diff will not find it", "`R CMD build` ships every top-level directory not in `.Rbuildignore`", "`R CMD build`
  ships the `.git` FILE when you build from a worktree", "Cross-function consistency for label/string normalization",
  "`nzchar(NA)` is TRUE", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "A library call
  that dispatches on a global option is not a pure function", "Two repos pinning the same remote at different tags is an
  unsolvable install", "`vapply(..., USE.NAMES = FALSE)` strips ALL dimnames", "`kable()` with no `format` writes a pipe
  table", "`deparse()` re-encodes non-ASCII", "`expect_false(identical(x, y))` cannot fail", "Long non-ASCII text makes base
  R extraction crawl", "A `pkg::` call in a test passes `devtools::test()`", "`ifelse()` with an all-NA test", "Numeric
  routines that err at their edge, and `round()`", "knitr and pandoc rewrite a caption".
- code-check-shell.md (77 headings) and code-check-spatial.md (103): none read; the diff has no shell or spatial code.
- index, diff and changed files read from file

## Enumeration

Sentences joined by one fact are one item, and a planning checkbox is one item unless its parts have different verdicts.
"Measured again" means in this round, on the saved builds: the copy built for "before" equals `main` at 2c213089 and the
copy built for "now" equals the branch's last commit, file for file. A number after "line" is the file's own.

### NEWS.md

1. line 1: heading: development version. Evidence: `git log -p` of NEWS.md: main's last such heading had the same words, `# knowledge (development version)`. TRUE
2. line 3: Both tables print each definition in a short form, such as "≥ 0.35 m³/s, ≤ 10.5 %", with a paragraph under the table saying how to read it (#500). Evidence: `.knw_rule_short()` run on `method.rds`: that is bull trout rearing's whole tuned definition; the paragraph follows both tables on the built pages. TRUE
3. line 3: A definition used to run to many short lines: on a desktop page the outcomes rows stand 509 px where they stood 821 px. Evidence: measured again on the two built sites at 1,300 px: 821 and 509. TRUE
4. line 3: The table of settings can be filtered by any column and downloaded. Evidence: seven columns, seven filter buttons, a CSV button (saved browser run, buttons listed again). TRUE
5. line 3: All three are built with `chef`, now a suggested package. Evidence: three `chef::` calls in the two articles; `DESCRIPTION` Suggests. TRUE

### CLAUDE.md

6. line 40-41: The outcomes article's table and the methodology article's tables of close calls and of settings are `chef`'s. Evidence: grep of `vignettes/`: those three calls and no other. TRUE
7. line 41-42: A table prints a definition through `.knw_rule_short()`, a file of its own because the research pages pin `R/tuning_report.R`. Evidence: both tables of definitions do; three pages carry the md5. Scope is the `chef` tables just named: the chinook and stream-splits tables word their own. TRUE
8. line 42-44: A paragraph under the table, not a footnote as the shared rule below has it, says how to read it: on a phone a footnote as wide as the table is cut off. Evidence: the shared rule is at line 3570; probe page at 390 px: note 776 px wide, visible block 366 px. TRUE
9. line 44-46: Pass `scroll = FALSE` and `row.names = FALSE` (a `vapply()` column is named, a row-name column shifts `col_width_min` by one). Evidence: drew a table both ways: without it the minimum lands on the row-name column. TRUE
10. line 46: A `chf_lt()` cell is drawn in the browser, so it needs `<code>`, not a backtick. Evidence: the article passes `code_html()` and the built page shows code; the page's static text has no setting rows. TRUE

### DESCRIPTION

11. line 51: `chef (>= 0.4.3)` in Suggests. Evidence: used by both articles; 0.4.3 installed. TRUE
12. line 64: `lt (>= 1.0)` in Suggests. Evidence: used by the methodology article; 1.0 installed, from CRAN. TRUE
13. line 81: `NewGraphEnvironment/chef` in Remotes. Evidence: chef is not on CRAN. TRUE

### R/rule_short.R, comments

14. line 1-2: A rule in the short form the articles' tables print, such as ">= 2 m wide, <= 25 %; or ...", written with the signs. Evidence: bull trout spawning's tuned rule prints so. TRUE
15. line 2-3: Each article says under its table how to read it. Evidence: both do. TRUE
16. line 3-4: A number is held to its unit and its sign by a no-break space, so a narrow column cannot part them. Evidence: every number in the 32 printed cells has one on both sides; none split on the branch's pages. TRUE
17. line 4-5: Three significant figures and km at 1,000 m, as the articles' sentences print them (`.knw_rule_words()` does neither). Evidence: 0.1049 and D1000 through each: 10.5 % and 1 km; `.knw_rule_words()` prints 10.49 % and 1,000 m; `rule_words()` uses `signif(, 3)` and km. TRUE
18. line 5-6: A file of its own because the research pages pin `R/tuning_report.R`'s md5. Evidence: three pages under `research/tuning/`. TRUE

### tests/testthat/test-rule_short.R

19. line 1: the short form the articles' tables print; `nb()` writes the no-break space. Evidence: `nb()` replaces `_` by U+00A0. TRUE
20. line 4: a definition sized by width or by flow reads as its size and its slope. Evidence: both cases tested; file run, 11 expectations pass. TRUE
21. line 9: a slope limit keeps three significant figures, as the articles' prose prints it. Evidence: `rule_words()` in the methodology article. TRUE
22. line 13: a river allowance repeats the slope limit and gives the river's flow and distance. Evidence: both cases. TRUE
23. line 16: kilometres from 1,000 m, as the articles' sentences have them. Evidence: `if (d >= 1000)` in both functions. TRUE
24. line 21: anything but one rule of the tuning grid stops. Evidence: four calls, four errors. TRUE
25. line 22: the comparison's chinook rule, whose wetland allowance the short form has no words for. Evidence: the string equals `rule_default_compare` for chinook rearing in `method.rds`. TRUE
26. line 30: every definition the articles' tables print has a short form. Evidence: the five columns it pools are the five the tables read. TRUE
27. line 37: two different rules never read the same. Evidence: unique short forms equal unique rules. TRUE

### vignettes/tuning-outcomes.Rmd

28. line 21: comment: the type size of chef's tables, in px. Evidence: `chf_font()` reads `chef.font_web`; cells compute to 13 px. TRUE
29. line 116: comment: definitions sized by flow and by width, and some with an "or". Evidence: the `stopifnot()` below it, and the 14 rules. TRUE
30. line 119: comment: `vapply()` names the values, and chef would count a row-name column as column 1. Evidence: drawn both ways. TRUE
31. line 121: caption: Each tuned habitat definition beside `link`'s at version 0.78.1. Evidence: `link_version` of the seven tuned rows; caption unchanged from the page before. TRUE
32. line 124-125: A stream counts if it is at least the size given first and no steeper than the slope limit after it. Evidence: rule grammar: size `>=`, slope `<=`. TRUE
33. line 125: A size in metres is the channel's width, and a size in m³/s is the stream's average flow over the year. Evidence: `width` and `mad` (mean annual discharge). TRUE
34. line 125-127: After "or", a smaller stream also counts if no steeper than the limit and a river of at least the flow given lies downstream within the distance. Evidence: `Q<flow>@D<metres>`; same meaning as `rule_words()`. TRUE
35. line 129-130: "Beat `link`'s on groups left out": ... Evidence: text equal to the former footnote, character for character once tags and quote marks are normalised. TRUE
36. line 130-132: "Grade": ... Evidence: as above. TRUE
37. line 132-134: For chinook rearing the km under `link`'s also count lines through wetlands within 1 km of a large river, an allowance none of the candidates carries. Evidence: as above; `rule_default_compare` has the wetland part at D1000 and the grid's grammar has none. TRUE

### vignettes/tuning-method.Rmd

38. line 31: comment: the type size of chef's tables, in px. Evidence: 13 px on the picks and the settings cells. TRUE
39. line 397: comment: definitions sized by flow and by width, and some with an "or". Evidence: the `stopifnot()`, and the 18 rules. TRUE
40. line 400: comment: `vapply()` names the values, chef would count a row-name column as column 1. Evidence: as in the outcomes article. TRUE
41. line 410-411: caption: `link`'s habitat definition and the one chosen at each width of close call, for each species and stage tuned. Evidence: same text on both built pages; six rows, the six keys in `picks`. TRUE
42. line 414-415: A stream counts if ... Evidence: same words as the outcomes article, same check. TRUE
43. line 415: A size in metres ..., a size in m³/s ... Evidence: as above. TRUE
44. line 415-417: After "or" ... Evidence: as above. TRUE
45. line 568: The table can be filtered by any column. Evidence: seven filters on seven columns. TRUE
46. line 568-569: and its source holds every row. Evidence: 70 rows in `inst/method/settings.csv`, the bundle's 70 labels. TRUE
47. line 575: comment: lt draws the table in the browser, where pandoc never reads it, so code is written as HTML. Evidence: setting column through `code_html()` and `lt_html()`; code shows on the page. TRUE
48. line 575-576: comment: the issue is plain text: with links there, the column's filter lists their HTML (chef#115). Evidence: probe page's filter opened again: `<a href=...>` text; branch page's lists "#112" ...; the issue is open. TRUE
49. line 579: caption: The settings, from inst/method/settings.csv. Evidence: unchanged; drawn as lt's title. TRUE

### planning/active/findings.md, from "The probe"

50. line 35: heading: chef in a pkgdown article (2026-12-23). Evidence: file dates of the probe builds. TRUE
51. line 37-38: Both articles built with pkgdown 2.2.0 from a scratch copy of `main` (2c213089), as they are and through `chef` 0.4.3 (lt 1.0, kableExtra 1.4.1), measured in headless Chrome. Evidence: installed versions; the scratch copy's `R/`, `vignettes/`, `inst/` and `DESCRIPTION` equal 2c213089's. TRUE
52. line 38-39: 13 px type, no scroll box and 200 px minimum columns. Evidence: the probe's patch script. TRUE
53. line 39: Heights include caption, header and note. Evidence: whole-table heights in the two saved logs, measured again. TRUE
54. line 43: outcomes, 1,300 px: 1,055 and 797. Evidence: measured again: same. TRUE
55. line 44: outcomes, 390 px: 3,492 and 860. Evidence: same. TRUE
56. line 45: picks, 1,300 px: 1,167 and 584. Evidence: same. TRUE
57. line 46: picks, 390 px: 3,879 and 632. Evidence: same. TRUE
58. line 47: settings, 1,300 px: 5,351 (70 rows) and 645 (10 of 70). Evidence: same. TRUE
59. line 48: settings, 390 px: 10,631 (70 rows) and 1,913 (10 of 70). Evidence: same. TRUE
60. line 50-51: 809 px wide in a 776 px column, so it scrolls 33 px and cuts "grade"; the picks table is 777 px. Evidence: scrollWidth 809 and 777 of 776; the picture cuts the header at "grad". TRUE
61. line 52: pkgdown's stylesheet sets `main table { display: block; overflow: auto }`. Evidence: read in the built site's stylesheet. TRUE
62. line 52-53: The page never scrolls sideways, but a caption or footnote takes the table's full scrolling width, so on a phone it is cut off. Evidence: page width 390 of 390; caption and note 776 px in a 366 px block. TRUE
63. line 54: A number and its unit split across lines until joined. Evidence: the probe's phone picture splits a slope limit from its %. TRUE
64. line 55: `chf_lt()` works inside the closed `<details>`: its script had set the table up before the fold was opened. Evidence: 10 rows in the table with the fold still closed. TRUE
65. line 55-56: Filter icons, the download button and the pager drew. Evidence: buttons listed on the probe page. TRUE
66. line 56: Its first column shrinks to 71 px on a phone. Evidence: the probe's saved log. TRUE
67. line 57: The three `research/tuning/` pages pin `R/tuning_report.R`, where `.knw_rule_words()` lives. Evidence: three pages; function at line 82. TRUE
68. line 58: Rendered with `rmarkdown::render()`, both articles build. Evidence: both files exist and open. TRUE
69. line 58-59: The settings page carries lt's icons as unencoded SVG in a self-contained file, the case an open `chef` issue describes as grey squares. Evidence: five such URLs in the file; chef#111, open since 2026-12-22. TRUE
70. line 61-62: Body rows at 1,300 px: outcomes 821 and 509, picks 966 and 414. Evidence: measured again: same. TRUE
71. line 62-63: With no-break spaces and 180 px minimums, 509 px and 776 of 776; 185 px scrolls 3 px. Evidence: swept the minimum on the built page: 180 gives 776, 185 gives 779, rows 509. TRUE
72. line 63-64: The issue column's filter opened whole inside the table's block, and its checklist listed `<a href=...>` tags as text. Evidence: opened again: box inside the table on all four sides, text as said. TRUE
73. line 66: heading: The branch's pages (2026-12-23). Evidence: build log date. TRUE
74. line 68: Built by pkgdown from the branch and measured in headless Chrome, beside the "before" build of `main`. Evidence: the built copy's `R/`, `vignettes/`, `inst/`, `DESCRIPTION` and `NEWS.md` equal the branch's last commit. TRUE
75. line 72: outcomes 1,300: 821, 509, 664, 0. Evidence: measured again: same. TRUE
76. line 73: outcomes 390: 3,161, 587, 761, 370. Evidence: same (736 of 366). TRUE
77. line 74: picks 1,300: 966, 414, 569, 0. Evidence: same. TRUE
78. line 75: picks 390: not measured, 453, 632, 387. Evidence: same (753 of 366); the missing one is 3,606. TRUE
79. line 76: settings 1,300: 70 rows, 481, 645, 0. Evidence: same. TRUE
80. line 77: settings 390: 70 rows, 812, 996, 180. Evidence: same (546 of 366). TRUE
81. line 79: The picks minimum is 195 px: at 200 px it was 1 px too wide, and Chrome drew a scrollbar under it. Evidence: swept: 195 gives 776, 200 gives 777 and 15 px less inner height. TRUE
82. line 80-81: All 14 and 18 definitions say what the sentence in the same cell said, and every other cell is unchanged. Evidence: the comparison script run again: 14, 18, other body cells equal; headers compared here, equal. TRUE
83. line 82: The text and attribute comparison shows only the three tables, their notes and the sentence above the settings fold. Evidence: both pages compared again with tables taken out: only the reading paragraph, the moved note and that sentence. The comparison's other lines are the stylesheet links the tables bring. TRUE
84. line 83: The settings' 20 issue links became plain text, and one link to the settings file came in. Evidence: 20 settings with an issue, 0 links left in the table, one `settings.csv` link. TRUE
85. line 84: The settings table's filters, pager and CSV work. Evidence: saved browser run at both widths. TRUE
86. line 84-85: The checklist and the CSV carry a cell's HTML, not its words (chef#115), so the CSV's setting column holds `<code>` tags. Evidence: saved CSV; the issue is open and says so. TRUE
87. line 85-86: With one row left a filter's box is cut off at the table's bottom, because pkgdown makes the table a scrolling block (chef#116). Evidence: saved run: box bottom 564, table bottom 332; the issue is open. TRUE
88. line 87: As installed vignettes, both articles number their captions. Evidence: opened both renders: Table 1; Tables 1 to 4 and Figure 1. TRUE
89. line 88: `chf_kable()` never sets `row.names`, so a data frame with a named column needs `row.names = FALSE`. Evidence: its source, and a table drawn both ways. TRUE
90. line 90-93: Errors Encountered, a table with no row. Evidence: nothing to check. INTENT

### planning/active/progress.md, without the fenced block

91. line 5: Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate. Evidence: commit 1aa6acad, "(parked)". TRUE
92. line 6: Created branch off origin/main. Evidence: merge-base is 2c213089, main's tip. TRUE
93. line 7: Scaffolded PWF baseline from issue #500 with the drafted phases. Evidence: 1aa6acad. TRUE
94. line 8: Next: the plan gate passed; the build goes on in this session. Evidence: 781c2d34. TRUE
95. line 82: built on 2026-12-24 by the plan session: PLAN-GATE pass ... sha=2c213089... Evidence: 781c2d34, 02:41 UTC on the 24th; the SHA is the merge-base. TRUE
96. line 86: The short form and its test (failing first: no function), `chef` and `lt` in Suggests. Evidence: 6e0912ea; the test file run on `main`'s package: every block errors for want of the function. TRUE
97. line 86-87: The "before" pages are the probe's build of `main` at 2c213089, the commit this branch starts from. Evidence: files equal, as at findings.md 37. TRUE
98. line 91: Both articles' tables through `chef`, the reading paragraph under each table of definitions, the guards (ef4f0c1f). Evidence: that commit's diff; "tables" are the plan's three. TRUE
99. line 92: Filed chef#115 and chef#116. Evidence: both open, filed 2026-12-24 02:52 UTC. TRUE
100. line 96: Pages measured, looked at and compared; `CLAUDE.md` and `NEWS.md` (910abdbc). Evidence: saved logs and pictures; that commit touches those two files. TRUE
101. line 97: The change to the shared rule on table footnotes is proposed at its source. Evidence: found there, open, filed 2026-12-24 02:55 UTC. TRUE
102. line 98: 3,769 expectations, 0 failed, 4 skipped; `check_pkgdown()` clean. Evidence: the saved suite and check logs. TRUE
103. line 99: `R CMD check` OK, with no error, warning or note; no new lint. Evidence: saved log: Status: OK, run before the last commit's re-split of one caption string. lintr run again on `main` and the last commit: 7 to 4 and 10 to 8, 0 and 0 on the new files, no lint `main` lacks. TRUE

### planning/active/task_plan.md, without the lines taken from the issue (1 to 7)

104. line 11: No plan gate in this pane; these are mechanism, decided on 2026-12-23 with the reason for each. Evidence: dates of the commits; a reason follows each. TRUE
105. line 13: `chef` is ready, so nothing waits on it. Evidence: 0.4.3 is public and installed. TRUE
106. line 13-14: A scratch pkgdown build of both articles with `chef` 0.4.3 drew all three tables. Evidence: the probe's site, opened. TRUE
107. line 14: The issue's prerequisite, the pull request for #480, merged 2026-12-22. Evidence: #480 is itself the pull request, for #454, #455 and #466; the date is right. **FALSE**
108. line 15-16: The short form lives once, as `.knw_rule_short()` in `R/rule_short.R` with its own test, and both articles call it by `knowledge:::`. Evidence: grep. TRUE
109. line 16-17: Not in `R/tuning_report.R`: the generated pages pin that file's md5, so an edit there stales all of them. Evidence: all three pages pin it. TRUE
110. line 17-19: `rule_words()` leaves the outcomes article, where only the table used it, and stays in the methodology article, whose opening prose reads it. Evidence: on `main` two uses, both in the table; one use left in the methodology article, line 190. TRUE
111. line 20-21: Three significant figures, as the table and the prose print today, each number joined to its unit, since the probe split "5.49" from "%". Evidence: `rule_words()` on `main`; the probe's phone picture. TRUE
112. line 22-23: The reading line is a paragraph, not a footnote, and the outcomes table's note moves there with it. Evidence: built page. TRUE
113. line 23-24: pkgdown makes every table its own sideways-scrolling block, so on a phone a caption or footnote as wide as the table is cut off. Evidence: stylesheet and picture. TRUE
114. line 24: the probe's note needed 776 px of a 366 px screen. Evidence: the screen was 390 px; 366 px is the table's visible block. **FALSE**
115. line 25-26: No scroll box: the web default is a 500 px high box, which would hide rows of a seven-row table; pkgdown's block already scrolls sideways. Evidence: `scroll_box_height = "500px"`; the table is 664 px. TRUE
116. line 27: 13 px type through `chef.font_web` in each setup chunk (chef's web default is 11 px). Evidence: `chf_font()`'s source. TRUE
117. line 27-29: The outcomes table has that size now; the picks and settings tables print at the page's own larger size, so it is a change. Evidence: before page: 13 px, 16 px, 16 px. TRUE
118. line 30-31: Only the three tables the issue names change; the others are left as they are. Evidence: the methodology article's other two keep their heights, 574 and 205 px. TRUE
119. line 32-33: The icons can show as grey squares in the installed copy, a defect already filed in `chef`; the published site is not self-contained and shows them. Evidence: chef#111; icons drawn in the site's pictures. TRUE
120. line 33: No workaround here. Evidence: no such code in the diff. TRUE
121. line 34: Part of the settings leaves the static page. Evidence: the page's text without scripts: "inherited" 10 times before, 2 after. TRUE
122. line 34-35: `chf_lt()` draws its rows in the browser, so the site search and a reader without JavaScript no longer see each setting's source, whether it was tested, or its issue. Evidence: true of a reader without JavaScript. The site search never held them: pkgdown 2.2.0 indexes paragraphs, list items and captions, not table cells, and its index of the page has "inherited" 2 times before and 2 after. **FALSE**
123. line 35-36: Its name, value and unit stay, in each step's "Code and settings" fold. Evidence: all 70 labels found outside the tables; `detail()` prints value and unit. TRUE
124. line 36-37: The issue asks for the filterable table; the paragraph above it links the CSV, which holds every row. Evidence: issue text; line 568-569. TRUE
125. line 38: The issue column prints plain numbers, not links, for now. Evidence: 0 links in the built table. TRUE
126. line 38-40: 10 distinct values, so its filter is a checklist, and with links it lists the raw text. Evidence: 9 numbers and the blank; chef's help: a checklist at 10 values or fewer; probe page opened again. TRUE
127. line 40-41: The gap is filed in `chef`. Evidence: chef#115. TRUE
128. line 40-41: the links return when it shows a cell's text there. Evidence: a later step. INTENT
129. line 41: Each step's fold keeps its own link to its open work. Evidence: the one step with open work, step 7 (#70), keeps it; the other ten have none. TRUE
130. line 45-46: Build the two articles from `origin/main` before any edit, into a scratch folder; install the package first: pkgdown reads the installed bundle. Evidence: the "before" library and site. TRUE
131. line 46: about 11 s an article. Evidence: the saved logs: 11.4 s and 10.6 s, each for one run that built both articles. **FALSE**
132. line 47-50: The test's cases, and `Q3@D1000` reading "1 km" where `.knw_rule_words()` prints "1,000 m". Evidence: each case is in the test file; both functions run. TRUE
133. line 51-52: `.knw_rule_short(rule)`, one string in, one out, parsed with the same pattern as `.knw_rule_words()`. Evidence: the two regular expressions are the same. TRUE
134. line 52: Bull trout spawning reads "≥ 2 m wide, ≤ 25 %; or ...". Evidence: printed. TRUE
135. line 53: Non-ASCII characters are `\u` escapes, as R CMD check asks. Evidence: `tools:::.check_package_ASCII_code()` names no file. TRUE
136. line 54: `DESCRIPTION`: `chef`, `lt`, Remotes. Evidence: diff. TRUE
137. line 58-59: Outcomes table: columns 2 and 3, `scroll = FALSE`, 180 px (200 px scrolled 33 px, 180 px with no-break spaces none). Evidence: chunk; 809 and 776 of 776. TRUE
138. line 59-61: Keep `align`, pass `row.names = FALSE`: without it chef prints a row-name column, counts it as column 1, and the widths land one column to the left. Evidence: drawn both ways. TRUE
139. line 62-64: Under it the reading paragraph, then the notes on "beat", "grade" and chinook's km, unchanged. Evidence: text equal. TRUE
140. line 65-66: A `stopifnot()` for the reading line; remove the orphaned `rule_words()`. Evidence: diff. TRUE
141. line 70-72: Picks table: columns 2, 4 and 6, 195 px (200 px was 1 px too wide, which drew a scrollbar); the same paragraph and guard. Evidence: chunk; swept again. TRUE
142. line 73-75: Settings table through `chf_lt()`, same fold and row order, left aligned, first column frozen, a floor for a phone (71 px in the probe) with `lt_css()`, which chef documents piping. Evidence: chunk; the `order()` line is unchanged; chef's help says lt functions can be piped. TRUE
143. line 75-76: The setting column takes `code_html()`, which escapes and turns backticks into code, and `lt_html()`; the issue column is plain text. Evidence: helper read; chunk. TRUE
144. line 76-77: `issue()` writes a markdown link, which lt would print as typed: leave it to the prose. Evidence: helper read; a markdown link given to `chf_lt()` shows as typed in the browser. TRUE
145. line 78: File the checklist gap: a column shown as HTML lists its raw HTML. Evidence: chef#115. TRUE
146. line 79: The paragraph above the fold says the table can be filtered and links the CSV. Evidence: line 568-569. TRUE
147. line 83-84: Install the branch into a second library: with the "before" library `.knw_rule_short()` is not found. Evidence: looked up in both: absent, present. TRUE
148. line 85-88: Bounds at 1,300 px: outcomes 520 px or less (821, 509 in the probe, 431 not reached), picks 430 or less (966, 414), scroll 0 and at most 1 px. Evidence: 509, 414, 0, 0. TRUE
149. line 89-90: Every short definition beside the sentence in its cell, 14 and 18. Evidence: comparison run again. TRUE
150. line 91: Look at a picture of each changed table at both widths. Evidence: the six saved pictures; two opened here. TRUE
151. line 92-94: Use the settings table; `main table` has `overflow: auto`; the box when one or two rows are left; the labels; the CSV. Evidence: saved browser runs hold each. TRUE
152. line 94: A defect in `chef` is filed there and reported, not patched here. Evidence: chef#115 and chef#116; no patch in the diff. TRUE
153. line 95: Render both as installed vignettes: captions numbered, tables drawn. Evidence: both renders opened. TRUE
154. line 96-97: Compare text and attributes: only the three tables and the sentences named above differ. Evidence: compared again. TRUE
155. line 101-104: What `CLAUDE.md` says: chef's tables, the short form, the paragraph and why, the overridden shared rule, `<code>` in a `chf_lt()` cell. Evidence: all five are in lines 40-46. TRUE
156. line 104: Written above the marker; the shared rule itself is proposed for change at its source. Evidence: lines 40-46 above the marker at 1,009; proposal found, open. TRUE
157. line 105-106: `NEWS.md`: a development heading in the form the last one took, and a bullet; `Bump: patch` for the pull request's body. Evidence: heading and bullet there; the bump line is still to come. TRUE
158. line 106: An open pull request also edits `NEWS.md`. Evidence: #514 does. TRUE
159. line 106-107: whichever merges second brings `main` in. Evidence: a later step. INTENT
160. line 108-109: lintr with a 120-character limit (the repo has no `.lintr`), no new lint on the new files or the two articles; the tests, `R CMD check`, `check_pkgdown()`. Evidence: as at progress.md 98 and 99; no `.lintr`. TRUE
161. line 111: The pull request's pkgdown run installs `chef`; it is read to its end before the report. Evidence: no pull request yet. INTENT
162. line 115: Tests pass. Evidence: saved suite log; the new file run again. TRUE
163. line 116: `/code-check` clean. Evidence: open box. INTENT
164. line 117: PWF checkboxes match landed work. Evidence: open box. INTENT
165. line 118: `/planning-archive` on completion. Evidence: open box. INTENT
166. line 120-121: How each change is proved. Evidence: tests, measurements, pictures and comparison exist; the pull request's runs are still to come. TRUE

### planning/active/review-plan.md

167. line 1: title: Plan review for #500, 2026-12-23. Evidence: 1aa6acad holds it, dated so. TRUE
168. line 3-4: Blockers raised: 0; Owner forks: 0. Evidence: the table has neither. TRUE
169. line 6: A `Plan` agent read the draft plan against the issue, both articles, the tests and chef's source at 0.4.3. Evidence: the agent's own report is not in the evidence given. UNCHECKABLE
170. line 6-7: Each finding was checked before it was folded. Evidence: the order of the two is not recorded. UNCHECKABLE
171. line 11: Gap 1. Evidence: `vapply()` names its result; both tables on `main` pass `row.names = FALSE`; folded in Phases 2 and 3. TRUE
172. line 12: Gap 2. Evidence: probe page's filter opened again; folded. TRUE
173. line 13: Gap 3. Evidence: `issue()` writes markdown, `esc()` only escapes, `code_html()` makes code; folded. TRUE
174. line 14: Gap 4. Evidence: the rule is at line 3570 of `CLAUDE.md`, below the marker; folded. TRUE
175. line 15: Gap 5. Evidence: `main`'s `NEWS.md` opens on 0.21.0; folded. TRUE
176. line 16: Gap 6. Evidence: `lt_css` is exported; chef's help; folded. TRUE
177. line 17: Ordering 1. Evidence: the "before" library lacks the function; folded. TRUE
178. line 18: Assumption 1. Evidence: 70 of 70 labels in the folds; folded. TRUE
179. line 19: Assumption 2. Evidence: on `main` both are `knitr::kable()` with no size, 16 px on the page; folded. TRUE
180. line 20: Assumption 3. Evidence: no such file; folded. TRUE
181. line 21: Scope 1: planned, the other tables stay, as the backlog says. Evidence: planning/backlog.md, batch 89: "The other articles' tables are left as they are"; the methodology article's own two others stay too. TRUE
182. line 21: named in the pull request. Evidence: no pull request yet. INTENT
183. line 22: Acceptance 1. Evidence: 821 and 509; 520 in Phase 4. TRUE
184. line 23: Acceptance 2. Evidence: 390 of 390 before and after, and the same width at 1,300 px; folded. TRUE
185. line 24: Acceptance 3. Evidence: the guard pools every rule with `any()`; folded. TRUE
186. line 25: Acceptance 4. Evidence: `d >= 1000` in one, "1,000 m" in the other; folded. TRUE
187. line 27-42: Files the plan names, 14. Evidence: every path exists on the branch. TRUE

187 sentences enumerated, 173 true, 4 false, 8 intent, 2 uncheckable


## Copies elsewhere of a fact these sentences changed

- planning/backlog.md, batch 89 (line 2036 on): says both tables print each definition as a sentence in a narrow column.
  True of `main`, and an open move; the sweep closes it when #500 does. It calls #480 the pull request, rightly.
- The issue's body, and its copy at the top of findings.md: the state before, dated 2026-12-22, with "71-row" for the
  settings table (its header included). It says "Start after #480 merges".
- `CLAUDE.md` from line 3570, the shared rule that a table's note goes in a kableExtra footnote: overridden for these
  tables by line 42; the change is proposed at its source.
- `CLAUDE.md` line 36, on what an HTML kable's caption, header and cells take: still true of the two `chf_kable()` tables,
  and line 46 gives the exception.
- vignettes/tuning-outcomes.Rmd line 74, a comment naming "the table note's 'within 1 km'": the note is now a paragraph
  under the table, with the same words.
- The kableExtra footnotes in vignettes/tuning-chinook-rearing.Rmd (242, 368) and vignettes/tuning-stream-splits.Rmd (612):
  their own tables, not in this change.
- `.knw_rule_words()` in R/tuning_report.R and `rule_words()` in the methodology article: two other wordings of a rule, both
  still used.
- planning/active/review-round1.md to review-round3.md repeat the heights, widths and counts; those agree. None repeats a
  sentence found false here.
- No README, research page, script or other test states a fact these sentences changed.

## Findings

- **[severity: fragile]** planning/active/task_plan.md:34 — "the site search and a reader without JavaScript no longer see
  each setting's source, whether it was tested, or its issue" is false for the site search. pkgdown 2.2.0 indexes a page's
  paragraphs, list items and captions, never its table cells, so the search did not hold those columns before the change
  either: its index of the article has "inherited" 2 times in both builds, while the page itself had it 10 times before.
  Only the table's caption left the index. The decision so records a cost the change does not have. "a reader without
  JavaScript no longer sees" would do.
  - **Rule:** none
- **[severity: fragile]** planning/active/task_plan.md:46 — "about 11 s an article" is false: the saved logs time one run
  that built both articles, 11.4 s for `main` and 10.6 s for the probe. "About 11 s for the two" would do.
  - **Rule:** none
- **[severity: fragile]** planning/active/task_plan.md:24 — "the probe's note needed 776 px of a 366 px screen" is false: the
  screen was 390 px wide, as findings.md's table says, and 366 px is the table's visible block. "776 px in a 366 px block"
  would do.
  - **Rule:** none
- **[severity: fragile]** planning/active/task_plan.md:14 — "the pull request for #480" is false: #480 is the pull request
  itself, for #454, #455 and #466. "The issue's prerequisite, pull request #480, merged 2026-12-22" would do.
  - **Rule:** none

All four are in the plan file; none is in the package, the articles, NEWS.md or `CLAUDE.md`.

## The diff as code

Nothing broken found. The short form's pattern refuses what it cannot read, and every rule the tables print passes it. Both
`chf_kable()` calls set `row.names`, `scroll` and widths on the right columns. `code_html()` escapes the setting labels
before `lt_html()` shows them. No setting's issue is NA, so the plain "#91" text needs no NA branch. No chunk label repeats.
The added lines were searched for home paths, network addresses, credentials, host names and mail addresses: none found.
Private repository names were not searched for.
