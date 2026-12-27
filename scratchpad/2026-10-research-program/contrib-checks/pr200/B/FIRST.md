# PR 200, referee B: the statement before the proof

(Order: the coordinator's points and NOTES §0–§1 were read before this file; the proof of §2 and the Lean bodies
after it.)

**Claim (`band_separate`).** For all naturals b ≥ 2, g ≥ 1, w, s, l, u, and R = b^g, U = b^u, W = b^w, with
b^s·b^l ∣ (R^42 W)², V := (R^42 W)²/(b^s b^l), and all integers Q > 0, C, r, j with R^42 W = U·Q, R^730 ∣ Q,
0 < C < R^700, |r| ≤ R, |j| ≤ R, rU + jV ≠ 0, and (V ≤ U R^10 or r ≠ 0): R^42 W does not divide C(rU + jV).

**What would refute it:** one tuple of integers meeting every hypothesis with R^42 W ∣ C(rU + jV). The general
lemma (`separate`, V arbitrary with V ≤ UR^28 or UR^28 ∣ V) is refuted the same way.
**Weak places expected:** (1) whether every V that reaches `separateAG` in the consumer really is such a
scale, or ≤ U·R^10 (a reading of the outside package, not Lean); (2) the long case: divisibility of C(r − t) by
R^730 with t ≡ 0 mod R^28, and how the 27th power is fitted into the margin 730 − 700; (3) the r = 0 branch;
(4) the family application: every use of q < p⁹ in Z12.15.
**Small exact cases:** none at the true exponents for a counterexample search (R^730), but every inequality and
divisibility is exact big-integer arithmetic at any small R, so the theorem and mutants of it (guard removed,
coefficient cap raised, the second comparison moved from 28 to 24) can be tested on constructed data at the
endpoints.
