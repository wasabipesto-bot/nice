# PR 64 (`four-sixteenth`), referee B: before reading the proof (written 2026-12-18 ~05:35 UTC)

## Statement in my words

For every integer m ≥ 10¹⁶ (b = m + 1), every digit x with 1 ≤ x ≤ m − 1, gcd(x², m) = 4, and every sign
ε ∈ {+1, −1} such that x³ = 2mA + 8ε for an ODD integer A (equivalently x³ ≡ 2m + 8ε mod 4m), both ends satisfy
J(x) < m/16 + 100√m and K(x) < m/16 + 100√m, where J, K are the low/high ends of [C12] (XII2 §0), defined from
the b-adic and the after-the-point digits of x²/m² and x³/m³ (low: digits 0..v−1 of x²/m² and of −x³/m³ are 2v
distinct values; high: forced digits z₂+1..u−3 of (x/m)², z₃+1..u−4 of (x/m)³ distinct, K ≥ 7 by convention).
No condition on the odd part of m, on v₂(m) (≥ 2 forced by g = 4), or on 5 | m.

Remarks from the hypotheses (my own): 4 | m; if v₂(m) = 2 then v₂(x) ≥ 2, if v₂(m) ≥ 3 then v₂(x) = 1; x is a
unit modulo the odd part of m; x = m/2 + 2 (ε = +1) and x = m/2 − 2 (ε = −1) are ALWAYS in the class
(A = M² ± 3M + 3 with M = m/4, odd in both parities of M); further members come from nontrivial cube roots of
unity modulo the odd part of m (CRT). Also s = x² mod m satisfies s·x ≡ 8ε (mod m).

## What would refute it

One m ≥ 10¹⁶ and one class digit with an end ≥ m/16 + 100√m. Not computable directly (an end ~ m/16 costs
~ m/16 digit steps). Indirect refutation: the ratio (end − m/16)/√m growing with m at small m, or ends clearly
above m/16 at moderate m for some shape of m (many cube roots, v₂(m) large, 5 | m), which would make the claimed
uniform law implausible; or a step of the proof valid only for one shape.

## Small exact cases

- Exact J, K by long division (high) and b-adic division (low) from the definitions, for every class digit of
  every 4 | m up to ~10⁶, and for selected m up to ~4·10⁹ (4P, 8P, 2^e, 2^e·H, moduli with many cube roots,
  5 | m), compared with m/16 and m/16 + 100√m; is m/16 approached (sharpness)?
- Each gap lemma of the proof (equal cube digits at distance m/(2R); square–cube hits) at small m on exact digits.

## Where I expect a proof of this shape to be weakest

1. The Fourier step at the bar 1/16: XII15's ledger was done at 1/10 (from 10¹⁶) and 3/40 (from 10²⁰); 1/16 is
   lower, so the error budget is tighter; it is believable only because this class is degenerate (its small
   modes are on one line with small quadratic denominator) and the claim must use that structure explicitly.
2. Uniformity in the odd cofactor: the "bounded denominator R" must be an R | m (for a gap m/(2R) to be an
   integer) and the case list must cover every odd R the step allows, including R with 5 | R, R = 5 (gap m/10 >
   m/16!) and R = 7 (gap m/14 > m/16): these cannot be closed by a gap of m/(2R) inside a window of m/16.
3. Rounding/carry effects in the digits (the ±1 of square digits at the cut, the floor of b·z for cubes), at both
   ends and both signs; the √m allowance only at "eight boundary cases" must really be enough.
4. A finite table that must cover every m: the reduction from all m to finitely many cases (presumably in m/R
   modulo small numbers and fractional parts) is the place where a quantifier can be lost.
