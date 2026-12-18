# PR 70 (unit-cutoff), referee A: before reading the proof (written 2026-12-18 05:33 UTC)

## Statement in my words

For every integer m ≥ 10¹⁶ (b = m + 1) and every digit x with 1 ≤ x < m and gcd(x, m) = 1: the low end J(x) and the
high end K(x) of [C12] (XII15 §1) are both < ⌈m/10⌉. Equivalently XII15 Theorem S(b) with threshold 2·10¹⁷ replaced
by 10¹⁶. Claimed consequences: (§5) XII16 Corollary 12 (no nice two-run number unless m heavy-smooth, m₆ ≤ 10,560)
from 10¹⁶; (§6) conditional on PRs 60, 64, 66, 68: no nice two-run number for every m ≥ 10¹⁶.

## What would refute it

A unit digit x at some m ≥ 10¹⁶ with a long end; or (for the proof) any ledger line that fails at m = 10¹⁶, a block
of L consecutive first indices with three gcd(m, l + nR) > L·m^(1/3), a digit outside 𝔈(m) passing the diagonal test.

## Small exact tests

- Three-divisor lemma: for G_i = gcd(m, l_i + c), i = 1..3, distinct l_i in a block of length L: G1·G2·G3 divides
  m·∏|l_i − l_j|? Brute force over m with many small primes, CRT constructions making three gcds large.
- Ledger: exact rationals / interval arithmetic for B₀, B₁ with full tails at m = 10¹⁶, all passes for g = 1.
- The three lists of the diagonal test vs 𝔈(m) (E1, E2, E3a, E3b).

## Expected weak points

- The first pass replaces Corollary D (one line, all off-line modes at √(d/m)^{1/2}-scale) by a per-block bound: the
  number of modes whose denominator is small could be more than two per block if gcds are not pairwise coprime-ish;
  the lemma must be about the actual G(l) = gcd(m, l + nR), and the "at most two exceed L·m^{1/3}" uses the product of
  three; check the Vandermonde factor is right (product of differences, up to L³) and the threshold exponent.
- Whether the sum over blocks with the two exceptional modes priced at 1 (or at their actual weight) is really what
  is paid; whether the line of Lemma D is still needed and its modes are handled by Lemma E.
- Uniformity: the claim is for all m ≥ 10¹⁶; the monotonicity argument (L1 at M₀ gives all larger m) must survive
  the new per-block cost.
- Final diagonal test: "a short denominator on the line forces large denominators off it": is this the
  divisibility of Lemma D(i) with the actual line, and does it hold for every off-line vector?
- Proposition 6 / Lemma T thresholds (10¹², 9) are fine below 10¹⁶ but the explicit collision |k| ≤ √(2m) + 487 must
  stay inside the window.
