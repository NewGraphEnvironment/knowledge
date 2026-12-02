## Checklist read
code-check.md "Verification that reads its own output", "One fact derived twice", "A guard's scope, escape hatches, and remedies"; the knowledge CLAUDE.md drafting conventions (a note gives what its quote shows).

Mechanism: a note (or other column) asserts a reading of the OLD scan's OCR that the replacement quote no longer shows. All 42 changed rows were parsed from the CSV (old = 2e053c5c) and each note was compared with its new quote.

## Findings
- **[severity: fragile]** data/literature_evidence.csv data row 701 (file line 702) — note says "The OCR renders the depth '>=15' as 'zlS'", but the new quote reads "Sockeye salmon aS 21-101", so the note names the old misread. Say 'aS' (or drop the literal). Values 21-101 are consistent with the quote.
  **Rule:** code-check.md "One fact derived twice"
- **[severity: fragile]** data/literature_evidence.csv data row 705 (file line 706) — note says "The OCR renders the en dash as '~'", but the new quote is "15-100 cm/s (mean, 56 cm/s)" with plain hyphens. Row 704's quote does carry '~'. The note is stale for 705; drop that sentence.
  **Rule:** code-check.md "One fact derived twice"
- **[severity: fragile]** data/literature_evidence.csv data row 1181 (file line 1182) — note says "the elided cell is the sustained speed (1.04-3.23 m/s)", but the old quote's "..." elision is gone: the new quote "Coho salmon 01.04 1.04~3.23 3.23655 2.2" prints every cell (darting cell as '3.23655'). Rewrite the note to say the quote reads all cells and the OCR runs the darting range 3.23-6.55 into '3.23655'.
  **Rule:** code-check.md "One fact derived twice"

## Rows checked (42), verdict
142 ok; 143 ok; 162 ok; 630 ok (note's '17' matches quote); 631 ok; 635 ok; 636 ok; 688 ok ('244' matches); 692 ok ('7215.6'); 693 ok; 694 ok ('O18'); 695 ok ('O18'); 696 ok ('224'); 697 ok ('224'); 698 ok (qual, note says '230', quote '230'; values blank); 699 ok; 700 ok ('als'); **701 mismatch**; 702 ok ('zd'); 704 ok; **705 mismatch**; 711 ok; 712 ok; 713 ok; 714 ok; 715 ok ('72-81'); 716 ok ('77-339','55-668'); 718 ok; 719 ok ('9'); 915-919, 920, 921, 924 ok (notes say only that OCR runs ticks between coordinates; quotes still show that; 917's quote shows 0.5 1.0 and 0.0 0.0 only, accepted as garbled-tick case); 951 ok (species absent from quote, accepted); 954 ok; 955 ok; 1182 ok; **1181 mismatch**.
Quote/value/species consistency otherwise holds for every row independently (values appear in their quotes; species code agrees with the quote's row label except the accepted 951, 635/636 bracketed [8-12] which is an editorial bracket).
