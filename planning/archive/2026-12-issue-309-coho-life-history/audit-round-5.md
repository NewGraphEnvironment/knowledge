Statements read: 6; findings: 3

Scope: the three sentences whose words round 4 changed (`git diff HEAD~1 HEAD -- research/`, matching round4.diff),
each split into the statements it makes and read against its source pages; and the three reflowed paragraphs, whose
word sequences I compared with `git show HEAD~1` token by token.

- research/coho_overwintering.md:246-247 [1] "the authors judge the four Waterfalls Creek sites good coho habitat and
  suggest the Barren Creek site is too" drops the season from both verdicts. Both are about winter only: "these sites
  provide good overwintering habitat for coho" (Waterfalls, PDF page 4) and "this site provides good overwintering
  habitat for coho" (Barren, PDF page 3), each resting on condition factor from the beginning to the end of winter.
  Without "overwintering", the bullet reads as a general habitat verdict. -> "by condition the authors judge the four
  Waterfalls Creek sites good overwintering habitat for coho and suggest the Barren Creek site is too, and ..."
- research/coho_overwintering.md:253-255 [7] "Decker and Irvine 2013 and the 2020 assessment repeat, citing Solazzi et
  al. 2000 for the second" names the source for the second sentence only. Both later documents also cite Peterson 1982
  for the first sentence, the pre-winter move: Decker and Irvine (text lines 625-627, PDF page 16) and Arbeider et al.
  2020 (text lines 2001-2003). COSEWIC 2002 cites no source for either sentence (text lines 601-607). Naming only one
  relay suggests the first sentence has no source. -> "... Decker and Irvine 2013 and the 2020 assessment repeat,
  citing Peterson 1982 for the first and Solazzi et al. 2000 for the second;"
- research/coho_overwintering.md:253-254 [1] "complex, slow water for overwinter survival" merges two kinds of
  habitat into one. COSEWIC 2002 (text lines 605-607), Decker and Irvine and Arbeider et al. all say "Structurally
  complex habitats (large organic debris and large substrate), and habitats with slow moving water are both
  necessary to ensure high overwinter survival of young coho". -> "(a pre-winter move into small tributaries and
  off-channel habitat; complex habitat and slow water, both needed for overwinter survival)"

Checked with no finding:
- coho_interior_fraser.md:96-98: "but tending toward its early part" matches DFO 1996's "tends to be skewed toward the
  earlier part of the run" (the hedge is kept). The surrounding claims also match: "the same period as the lower
  Fraser coho (late August to late December)" and "Native net catches between Hope and North Bend". All of it is on
  PDF page 10, the page the gate log gives. That page is printed p. 8: the offset is two (PDF pages 14-17 print
  12-15, and the contents list puts sections 3.1 and 3.2 at pp. 7-8), so the citation p. 8 is right.
- coho_overwintering.md:247-248: "Barren's winter habitat, absent in 2006/07, likely after dredging and low water, had
  greatly improved" matches the executive summary (PDF page 2). There the habitat at the Barren site "had greatly
  improved from no overwintering habitat that was noted in the previous years' study (06/07)", and the lack "was likely
  due to extensive dredging activity ... coupled with extremely low water levels". The hedge is kept and "pool" is
  gone.
- coho_overwintering.md:246-247: "suggest" for Barren ("suggests", PDF page 3) against "judge" for Waterfalls
  ("indicates", PDF page 4) is right. "Four" Waterfalls Creek sites is right (sites 1-4). "2007–2008 monitoring" is
  right (November 2007 to March 2008). Dropping "the same index sites again" leaves no wrong claim: the sentence had no
  antecedent once the 2010 bullet stopped naming index sites.
- coho_overwintering.md:253-255: Decker and Irvine 2013 (PDF page 16) and Arbeider et al. 2020 both repeat COSEWIC
  2002's two sentences almost word for word, and both cite Solazzi et al. 2000 for the second. DFO 2019 (text line 453)
  holds only the groundwater-ponds sentence, so it is rightly left out.
- Reflowed paragraphs: coho_incubation.md:205-207 (Holtby and Scrivener), coho_interior_fraser.md:128-130 (7% and 12%)
  and coho_overwintering.md:184-185 (Clearwater ponds) have the same words in the same order as at HEAD~1. Across all
  three files, the only token changes are the three sentences above.

## Verdicts (parent session)

All three accepted as worded; the Peterson 1982 citation confirmed in Decker and Irvine 2013 and Arbeider et al. 2020,
and its absence in COSEWIC 2002. The audit closes on `audit-enumeration.md`.
