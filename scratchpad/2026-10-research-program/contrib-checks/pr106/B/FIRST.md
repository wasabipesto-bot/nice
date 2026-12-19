# PR 106, referee B: first notes (written before reading NOTES.md §§2–5 and verify.cpp; 2026-12-19 ~11:52 UTC)

## Statement (P), my words

For every (G, g, Q, T) in {(3,3,1,18), (4,4,1,24), (8,4,1,24), (9,9,4,27)}, every prime P with
16,000,000 < m = G·P < 10⁹ (b = m + 1, E = ⌈m/10⌉), and every integer x with 1 ≤ x < m,
gcd(x², m) = g and Q·x³ ≡ ±T (mod g·m) (either sign; no condition on A = (Qx³ ∓ T)/(gm)):
J(x) < E and K(x) < E, with J, K exactly as in [C12] (XII2 §0): J = largest v ≤ L − 1 with the low v
b-adic digits of x²/m² and −x³/m³ forming 2v distinct values; K = largest u ≤ L − 1 with the forced
digits (square digits z₂+1 … u−3, cube digits z₃+1 … u−4 after the point of (x/m)², (x/m)³) distinct,
K ≥ 7 by convention.

## Statement (H)

Assuming 104 §§1–4 (local), C12.37 (2^i), C12.64–C12.69: for 16,000,000 < m < 10⁹, 5 ∤ m, m ≢ 2 (4),
every 1 ≤ x < m with a long end is in the eleven classes. It is an implication; (P) is the
exhaustive input at the prime shapes 3P, 4P, 8P, 9P.

## What refutes (P)

One prime P in range, one x of the stated set with J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉.

## Small exact tests

- The witness lemma (§2): one equality square digit = cube digit at positions inside the forced
  windows implies the end is < E. Test: in small bases, all x, exact ends from the definitions
  versus every equality inside the windows (index conventions, leading zeros z₂, z₃, the k = 1 carry
  of the low square digits when b | x²).
- Completeness of the root sets: brute force over all x < m for moderate m against any list.
- Exact J, K for sample bases in the four families, 16·10⁶ < m < 10⁹.

## Where I expect weakness

- Off-by-one in the windows: J ≥ E means the first E low digits of each are distinct (positions
  0 … E − 1); K ≥ E means square digits z₂+1 … E − 3 and cube digits z₃+1 … E − 4. A witness
  placed at position E − 1 (low) or E − 2 (high) would be outside.
- Lifts: x ranges over residues mod m, the relation is mod g·m; roots mod P lift to G candidates
  mod m, of which some satisfy the relation mod gG and have gcd exactly g. A list built from
  "coprime" lifts or from x mod P only would miss digits.
- (H): whether 104's exceptional shapes in each residual row are exactly 3P, 4P/8P/2^i, 9P, and
  whether the relation delivered by C12.66–69 (with gcd(Q, A) = 1, a specific τ sign convention,
  possibly |τ| not T) is included in the relation of (P).
