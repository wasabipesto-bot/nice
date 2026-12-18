# Referee C, chain at 10⁹: before reading the proofs

## Statements (own words)

- **two-lifts (88).** For every integer m ≥ 10⁹ and every x with 1 ≤ x < m, gcd(x, m) = 1: J(x) < ⌈m/10⌉ and
  K(x) < ⌈m/10⌉. No condition on the factorisation of m (so it also covers 5 | m and m ≡ 2 mod 4). For x near ±1
  (x = ±1 + j·m/H, 2 ≤ H ≤ 24) it invokes unit-arcs (84), whose size condition is m ≥ 2048(H² + 2)²; H = 1 is
  Lemma T; near ±2 its own §4.
- **spaced-lifts (90).** For every m ≥ 10⁹ with 5 ∤ m, m ≢ 2 (mod 4), and every x, 1 ≤ x < m, with
  g = gcd(m, x²) > 1 and an end ≥ ⌈m/10⌉: Q·x³ = g·m·A + τ, gcd(A, Q) = 1, (g, Q, |τ|/g) among eleven triples.
- **Synthesis.** For 10⁹ ≤ m < 9·10¹² with 5 ∤ m, m ≢ 2 (mod 4) these two give the hypothesis of C12.59; with
  C12.59, C12.55 and Proposition V: no nice two-run number for any m ≥ 10⁹.

## What would refute

- A unit x at some m ≥ 10⁹ with J or K ≥ ⌈m/10⌉ (exact digit computation).
- A non-unit outside the eleven classes with a long end at an admissible m ≥ 10⁹.
- A ledger case of either contribution whose ratio is ≥ 1 in exact arithmetic (with tails), or a size condition
  (84 at H ≤ 24: 2048·(24² + 2)² = 684,204,032 < 10⁹) that fails at m = 10⁹ or at the h actually used.

## Small exact tests

- Units near ±1, ±2 modulo m/h, x³ ≡ small, at real moduli 10⁹–10¹⁰; non-units of (4,1,6)-type adjacent rows.
- The Fourier transform of the tent B, the shift-independence identity on small grids.

## Where weakest

- The ledger of 88 (author's worst ratio .989, the earlier referee .984): a cost formula whose tail is
  underestimated, or a phase case left out of the 354.
- The legitimacy of testing both lifts: (1) needs every summand with a positive tent to be a forbidden collision;
  boundary zones of Lemma A/B at both ends; the use of B(z) with z taken mod 1.
- The handoff to 84 (which H, which j; gcd(j, H) = 1 reduction) and the "near ±2" closure.
- In 90, the dependence of the first pass on e₋, e₊ (the gcd of m with q²X), and the g = 4 rows near the bar.
