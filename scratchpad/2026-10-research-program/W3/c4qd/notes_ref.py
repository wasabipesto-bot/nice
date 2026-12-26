#!/usr/bin/env python3
"""Insert the referee's corrections into W3/C4-QD.md as dated notes (file handling only)."""
import sys
T = sys.argv[1]
path = sys.argv[2]
N = lambda s: f" [Note 2026-12-26 {T} UTC, after the referee (`W3/C4-QD-REFEREE.md`): {s}]"
text = open(path, encoding='utf-8').read()
edits = [
 # 1. (D1)
 ("parent, the new P-adic digit of η moves only the quotient a_k; for P prime and y a unit mod P it moves a_k\nbijectively (Hensel: the k-th digit of y² moves by 2y·Q^γ·t, of y³ by 3y²·Q^γ·t, t the new digit).",
  N("the hypothesis is \"P prime, P ∤ 6\"; as written the bijectivity is false at P = 2 (square step 2y·Q^γ·t) and P = 3 (cube step 3y²·Q^γ·t), the cases (D2), (D3) treat; referee §1.")),
 # 2. Lemma X2 tests
 ("2,266 / 2,535 / 2,609 samples with len(N) = s (the rest had len(N) = s − 1, outside the lemma).",
  N("at b = 57 the admissible j are only 1…4 (at b = 60, 1…5), so the samples there repeat at most five cases (sampling with replacement); only b = 141 (j up to 52,961) is a real test of Lemma X2; referee §1.")),
 # 3. Lemma PB degenerate case
 ("AM–GM. At b = 100, s ≥ 9.4: s·ln(4s²/b) ≥ 11.9 > ln b, and the left side increases with b. ∎",
  N("degenerate case: if some A_i is empty the product set is empty and \"pairwise disjoint\" need not hold; the bound ∏|A_i| ≤ (b/m)^m holds anyway (the product is 0); referee §1.")),
 # 4. no method: §0 item 4
 ("The prefix half (L4) has NO method: at least\n   3s/2 of its 2s labels have no free digit,",
  N("read \"no method in the record that reaches a positive proportion of the labels\": the record has top-digit methods (SL.3, `W2/P4T2-BAND-JOINT.md`; the WeylTop sums of LEAN610.6; C10.0/EX.12), which reach about (ln b)³/ln ln b labels or stop at a band of leading digits; referee §3. The same reading applies to \"no method\" throughout §§0, 5, 7, 8.")),
 # §0 item 5
 ("(three open lemmas, one with no method).",
  N("\"no method in the record that reaches a positive proportion of the labels\", referee §3.")),
 # §5
 ("sparse j give zeros in P^(3s)j² (repeats). I found no construction.",
  N("the record's top-digit methods (SL.3; the WeylTop sums of LEAN610.6; C10.0/EX.12) control the joint top digits of n², n³ but reach only about (ln b)³/ln ln b labels, not the ≈ 3s/2 that L4 needs; so: no method in the record that reaches a positive proportion of the labels; referee §3.")),
 # 5. literature sentence
 ("digits or digit sums, product conditions; none prescribes distinctness of a positive proportion of digits.",
  N("[from memory, not checked at a source]. In the record Mauduit–Rivat appears only in EX.12 (\"the double van der Corput method of Mauduit–Rivat and Drmota–Mauduit–Rivat along squares\", its referee's words, the papers marked \"not checked\"); Maynard's work on restricted digits does not appear in our files; referee §3.")),
 # §7 L4 row
 ("| open; **no method** |",
  " open; **no method**" + N("no method in the record that reaches a positive proportion of the labels; the nearest are SL.3 and the WeylTop sums, which reach about (ln b)³/ln ln b labels; referee §3.") + " |"),
 # §8 continuation bullet
 ("Five lemmas, three open (L2, L3, L4), and L4 has no method.",
  N("L4 has no method in the record that reaches a positive proportion of the labels (SL.3, LEAN610.6, EX.12 reach about (ln b)³/ln ln b labels); referee §3.")),
 # §8 closing bullet
 ("P ≥ 5 shows no repeat; one lemma lacks a method.",
  N("the line was NOT closed by a counting obstruction (a forced repeat empties P = 2 only); referee §4.")),
 # §8 recommendation: L2 not forbidden
 ("A proof of L2 alone would be a result in its own right (a P-adic tail law) but\n  serves no open statement of the program.",
  N("closing the (Q_S) line as a route to conjecture 4 does not forbid L2; the record should say so; referee §3.")),
 # §8 paragraph
 ("and a prefix count for which no\n  method is known (at least 3s/2 of the 2s prefix labels have no free digit, and distinctness is not a product\n  event). The line is closed.*",
  N("the wording for the record is the referee's (§4 of its report): \"a prefix count for which no method in the record reaches a positive proportion of the labels\", and \"The (Q_S) line is closed as a route to conjecture 4\"; the record must not state that (Q) or (Q_S) would refute conjecture 4, nor the literature sentence of §5 as checked.")),
]
for old, note in edits:
    assert text.count(old) == 1, old[:60]
    if old.startswith("| open; **no method** |"):
        text = text.replace(old, "|" + note, 1)
    else:
        text = text.replace(old, old + note, 1)
open(path, 'w', encoding='utf-8').write(text)
print("applied", len(edits))
