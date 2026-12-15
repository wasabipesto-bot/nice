# PR 46 (smooth-ends), referee B: statement before reading the proof

Written after reading only the statement (PROOF.md lines 1-8), XII2 §0 and XII5 §0-§1 (definitions).

## Statement, with every quantifier

Let e ≥ 24, m = 2^e, b = m + 1, L = ⌈b/5⌉, E = ⌈m/10⌉. For every digit x with 1 ≤ x ≤ m − 1:
J(x) ≤ E − 1 and K(x) ≤ E − 1, where (XII2 §0, [C12])

- J(x) ≥ v iff the low v b-adic digits of x²/m² and the low v b-adic digits of −x³/m³ are 2v pairwise distinct values;
- K(x) ≥ u iff the square digits z₂+1 … u−3 after the point of (x/m)² and the cube digits z₃+1 … u−4 after the point
  of (x/m)³ (z₂, z₃ the numbers of leading zero digits) are pairwise distinct.

Both conditions are monotone, so "J(x) ≤ E − 1" is exactly "among square digits 0..E−1 and cube digits 0..E−1 (low)
there is a repeated value", and "K(x) ≤ E − 1" is exactly "among square digits z₂+1..E−3 and cube digits z₃+1..E−4
(high) there is a repeated value". For x = 0 only the low end matters (J(0) = 0); x = m: J(m) ≤ 1, K(m) = 2
(XII5 §0). Consequence: if n = [a]^u[c]^v is nice then u + v = L, u ≤ K(a), v ≤ J(c), so K(a) + J(c) ≥ L > 2E − 2,
contradiction. Hence no nice two-run number in base 2^e + 1, e ≥ 24.

Written for e ≥ 30; by computation for 24 ≤ e ≤ 29.

## What would refute it

A single digit x (any e ≥ 24) and one end with 2E distinct low digits, or distinct forced high digits up to u = E.
Equivalently any long end in a base 2^e + 1, e ≥ 24.

## Small exact tests

- My own exhaustive computation of both ends of every digit for every e from small (e = 4 …) through e = 22/23 and
  at e = 24 (and 25 if time): count and list the digits whose end is ≥ E. Inside the claim (e ≥ 24) there must be
  none; outside (e ≤ 23) the claim says nothing, but the data say whether the bound is "true but unproved" there or
  genuinely fails, and whether the failures are of the kind the proof's mechanism (classes x odd, x ≡ 2 mod 4)
  would have to exclude.
- Classes: 4 | x gives g ≥ 16, square period m/g ≤ m/16 < 2T − 1, so short trivially; check that this claim holds
  in the data (no long end with 4 | x).
- Compatibility with C12.14 / XII11: the long-end lines for smooth m in 1,001–10⁶ (checked: 46 lines with
  m = 2^i·3^j and end ≥ ⌈m/10⌉, all with j ≥ 1, at 24 bases; none with m a power of two).
- Validate my digit code against independent big-integer b-adic expansions at small e, and against the exact E
  lines of XII6 for a few bases (J/K values recorded there).

## Where a proof of this shape is weakest (prediction)

1. The quadratic (Gauss) sums modulo 2^e: unlike a prime modulus they vanish or double depending on the parity of
   the linear coefficient and on the 2-adic valuation of the quadratic coefficient; a bound |G| ≤ √(2m) or similar
   must be checked including frequencies with large 2-power gcd (small denominators). Degenerate cases (quadratic
   coefficient ≡ 0 modulo a large power of 2) are where uniformity can fail.
2. The reflection of XII14 §2 used primality of m/g (every nonzero residue invertible); here only odd residues are
   invertible, so the substitute condition (the "half shift") must be checked at every even denominator.
3. Uniformity in the class: the x = 2y class (g, d) = (4, 8) has a cube coefficient divisible by 8; its effective
   modulus is m/8, and constants that are fine for x odd may lose a factor 8 (or √8) there.
4. The threshold e ≥ 30: explicit constants (H(α), R(α) of XII5 at α ≈ 1/10, triangle weights) must close with a
   positive margin at e = 30; check the arithmetic exactly.
5. The computed part: whether the program checks both ends, both classes, the exact window sizes (E−3, E−4 high,
   E low), and leading zero offsets z₂, z₃.
