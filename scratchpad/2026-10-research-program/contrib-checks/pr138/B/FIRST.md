# PR 138 (mixed-list), referee B: first reading (statement only, before the proof)

## The statements, with every quantifier

Write m = 2^i·3^j, b = m + 1. `Given` = the six field types c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i
(verbatim as in `Lumen/DigitInputs.lean`, the same text as in `F12S/Remaining9.lean`/`Remaining10`).

- `c12_46`: Given → ∀ i j, 3 ≤ i → 3 ≤ j → 16,000,000 < m → m < 10¹⁶ → NoTwoRun(m + 1).
- `c12_46r`: the same with the extra hypothesis (i ≤ 10 ∨ m < 10⁹) (= the type of `Remaining10.c12_46r`).
- `c12_45r`: Given → ∀ i j, 3 ≤ i ≤ 10 → 3 ≤ j → 10¹⁶ ≤ m → NoTwoRun(m + 1) (= the type of `c12_45r`).

NoTwoRun(b): no n whose base-b digits are v ≥ 1 copies of c then u ≥ 1 copies of a ≠ c, a ≠ 0, with n nice.

## My own derivation of the reduction (from the six statements only)

Long digit x (1 ≤ x < m, an end ≥ ⌈m/10⌉). Adm m holds (5 ∤ m, i ≥ 2). If gcd(x, m) = 1: c12_64 gives the
alternatives, c12_65b (with the Lean-proved c12_65a for the square alternative) excludes each. Otherwise
g = gcd(m, x²) = 2^min(i,2a)·3^min(j,2c) (a = v₂x, c = v₃x) ∈ {4, 8 (only i = 3, a ≥ 2), 9, 16, …, 36, …};
below 10⁹ c12_67 → c12_68 → c12_69 give (g, Q, |τ|) ∈ ElevenT ∪ ResidT, above 10⁹ c12_63i gives ElevenT.
Only g ∈ {4, 8, 9} survive. Solving each class with y = x/2, x/4, x/3:
- (4,1,8): y³ ≡ ±1 (m/2) → x ≡ ±2 (mod m/3). (4,1,16): y odd, 2y³ ∓ 4 ≡ 0 (m) impossible.
- (4,2,16): A odd, y³ ≡ ±1 (m/4) → x ≡ ±2 (mod m/6). (4,1,24): 3 | y, contradiction with g = 4.
- (8,1,64) (i = 3, x = 4y): y³ ≡ ±1 (mod 3^j) → x ≡ ±4 (mod m/6).
- (9,1,27): x ≡ ±3 (mod m/3); (9,2,54): x ≡ ±3 (mod m/6); (9,1,54): y even, contradiction;
  (9,2,27), (9,3,27): 2 | m/3 resp. 3 | m/3 kills them; (9,4,27): parity.
So I expect: every long digit is (m/6)·r + d, d ∈ {±2, ±3} (± 4 only at i = 3), 0 ≤ r ≤ 6. The claim's list.

## What would refute it

(a) A class at 2^i·3^j whose solutions are not of that form (my derivation above wrong), or a g I missed.
(b) A candidate digit with an exact end ≥ ⌈m/10⌉ at some base in range (then the field statements or the
reduction would be false). (c) For the infinite row i ≤ 10, m ≥ 10¹⁶: a certificate that depends on j in a way
the proof does not handle (e.g. a repeat position that grows with j beyond the bar, or a period argument wrong).
(d) Field-type mismatch (range at 10⁹: c12_69 needs m < 10⁹, c12_63i m ≥ 10⁹).

## Small exact cases

- Brute force over all x in [1, m) for a few bases m = 2^i 3^j (above 16M, below ~3·10⁸): which x lie in a class of
  ElevenT ∪ ResidT with g = gcd(m, x²) (A = (Qx³ − τ)/(gm) integral, gcd(Q, A) = 1)? Compare with the list.
- For sample bases (the smallest, i ≤ 10, m < 10⁹, m near 10¹⁶) and several (i, j) with m ≥ 10¹⁶, i = 3…10, j up
  to ~80: compute exactly the b-adic low digits of x²/m², −x³/m³ and the fractional high digits of (x/m)², (x/m)³
  for each candidate until the first repeat (exact ends J, K certified by an early repeat).

## Where I expect it weakest

The uniformity in j for the eight exponents i = 3…10 (infinitely many bases); the r = 0/6 and small-r candidates
(x = d, x = m − d) at the low end; whether the Lean finite check covers every candidate (offsets, r ∈ range 7,
0 < x < m) at every one of the 591 bases.
