# PR 56 (nine-bridge), referee B: statement before reading the proof

Written after reading only PROOF.md lines 1-30 (statement and window definitions), plus XII2 §0 / XII5 §0 as
summarised in `pr46/B/FIRST.md`.

## Statement, with every quantifier

For every i with 21 ≤ i ≤ 57, m = 9·2^i, b = m + 1, E = ⌈.0888 m⌉ (= ⌈111m/1250⌉): for every digit x with
1 ≤ x ≤ m − 1, x ≠ m − 3: J(x) ≤ E − 1 and K(x) ≤ E − 1 (J the low end, K the high end of XII2 §0). Digits 0, m have
ends ≤ 2. Consequence claimed: base b has no nice two-run number (root [a]^u[c]^v, u + v = L = ⌈b/5⌉, a ≠ c,
u ≤ K(a), v ≤ J(c)).

Note: the consequence does NOT follow from the end bound alone when one of a, c is m − 3: then the other end is
≤ E − 1 and one needs K(m−3) ≥ L − E + 1 ≈ .1112 m (or J(m−3) ≥ that) to be excluded. So some bound for the ends
of m − 3 below about .111 m, or a separate exclusion of pairs containing m − 3, is needed. Find it.

## What would refute it

Any x ≠ m − 3, 1 ≤ x ≤ m − 1, at one of these 37 bases with J(x) ≥ E or K(x) ≥ E; or a long end of m − 3 of length
≥ L − (E − 1) combined with any partner; or a pair (a, c) with K(a) + J(c) ≥ L.

## Small exact tests

- Brute force: all digits, both ends, at bases 9·2^i + 1 for i = 1 … 16+ (outside the claim): list long ends
  (≥ ⌈.0888m⌉), and compare with the contribution's necessary list (§§1–3) at each i, wherever its hypotheses hold.
  Completeness = every long end found is in the list.
- The ends of m − 3 at every i tested: how long are they, and do they exceed .111m anywhere?
- Big-integer recomputation of the certificate (a repeated digit inside the window) for sampled candidates at
  i = 21, 30, 44, 57.

## Where a proof of this shape is weakest (prediction)

1. Completeness of the "necessary list": a case split by (g, d) (gcd of x with m, 2-part and 3-part) whose cases do
   not cover every digit (e.g. 3 | x with high 2-power, x ≡ 0 mod 9, digits with gcd(x, m) large); or a reflection
   step assuming invertibility modulo m/D where m/D carries a factor 3 or 9.
2. Non-uniformity: the list's size must be bounded independently of m for i up to 57 to be computable; a list
   indexed by something growing (e.g. a 2^i-sized progression) would not be.
3. The treatment of m − 3 (see note above).
4. The finite computation: the certificate must be a repeated digit inside the exact window (low: square p, cube
   k ∈ −E..−1 with the right offsets; high: square 2..E−3, cube 2..E−5 or as in XII5 Lemma 2), and the digit sets
   must be recomputed exactly.
