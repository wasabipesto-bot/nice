# PR 54 referee B: before reading the proof

Written after reading only the proposal line and the first lines of §1 (the digit-window definitions).

## Statement in my words

For every integer i ≥ 58, with m = 9·2^i and b = m + 1, there is no n whose base-b expansion is
[a]^u [c]^v (a ≠ 0 the leading digit, u, v ≥ 1, u + v = L = ⌈b/5⌉; a = c allowed or not, it makes no difference to
the argument since a one-run number is a special case) such that the base-b digits of n² and n³ together are each
digit 0..m exactly once.

Definitions used (XII2 §0 [C12], as in `pr46/B/truth.py`): J(x) = low end of digit x = largest v ≤ L − 1 with the
v low digits of x²/m² and of −x³/m³ (b-adic) 2v distinct values; K(x) = high end (forced square digits after the
leading zeros +1 .. u − 3, cube +1 .. u − 4 distinct). A nice two-run n needs v ≤ J(c), u ≤ K(a), so
J(c) + K(a) ≥ L. With E = ⌈.0888 m⌉, 2E < L, so at least one of the two ends must reach L/2 > E.

## What would refute it

A nice two-run number in some base 9·2^i + 1, i ≥ 58 (not searchable). Locally: a pair (a, c) with
J(c) + K(a) ≥ L that the argument does not exclude; or a digit class with g = gcd(x², m) ≤ 11 whose ends are long
in a way the proof does not foresee.

## Small exact cases

- Real bases 9·2^i + 1 for i ≤ 14 or so: every digit's exact J and K by my own C program; which digits have ends
  ≥ E; check they are in the classes allowed (g ∈ {1, 4, 9}: gcd(x, 6) = 1; x ≡ 2 mod 4 prime to 3; x odd multiple
  of 3), and whether long ends occur only at odd multiples of three as the text says (that is only claimed for large i).
- Exact search for nice two-run numbers at small bases of the row by the J/K filter followed by full verification.
- The finite lists (28, 19, 8 pairs (q, |t|) at d = 1, 8, 9) and the residue sets of Local.lean / Half.lean.

## Where I expect weakness

- g = 9 (x = 3y, y odd): the square modulus m/9 = 2^i; the d = gcd(x³, m) = 27 ∧ m = 9 (only 9 | m): cube
  denominators with an odd part 9 that is not a square of the modulus — this is where a "half-integer centre" and a
  "stride fixing the odd part" should appear.
- The step "both digits are odd multiples of three, then run digits agree mod 512, contradiction with the digit
  sum": the end lengths of such digits must be controlled two-sidedly (J(c) + K(a) ≥ L with each < something).
- Uniformity: constants absorbed with a margin that depends on i; the threshold i ≥ 58 must be the binding place.
- The even-q estimate and rational cube exceptions (finite tables computed in floating point?).
