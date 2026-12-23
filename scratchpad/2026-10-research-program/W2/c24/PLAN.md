# C24: the one angle and its criterion (fixed before the angle was worked out)

Written 2026-12-23 15:07 UTC, before any of the angle's arguments were written down.

**Angle (mine).** Conjecture 2 has three readings: R-lit, the pinned Lean text (cost ≤ b^((1/2−ε)L+o(L)), not
output-sensitive); R-sub, the output-sensitive form with the o(L) slack on the whole bound,
(b^((1/2−ε)L) + Z_b)·b^(o(L)); R-poly, the output-sensitive form with only a polynomial factor on the output,
b^((1/2−ε)L+o(L)) + b^(O(1))·Z_b. `DAN12/C2/ASSESSMENT.md` §1.1 calls "b^((1/2−ε)L) plus output" a reading with
content without fixing which. The angle: decide, for each reading, what the conditional count of `EX/CONDITIONAL.md`
(and the outside paper's §8 (1) upper bound) does to it at large admissible prime powers.

**Criterion (fixed now).**
- Success: for each of the three readings, either (a) a complete proof that H1, H2, H3 settle it (true or false) at
  large admissible prime powers, or (b) a complete proof that, under H1, H2, H3, it is equivalent at those bases to a
  named statement that does not mention ε.
- Failure: some reading admits neither (a) nor (b) after one pass; then I report the reading and where it stopped.
- No computation decides it; the only computation is a check of the size lemma for |I_b| and |A_b| that the proofs use.
