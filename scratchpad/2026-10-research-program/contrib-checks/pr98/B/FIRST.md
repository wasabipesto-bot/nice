# PR 98 (phase-box), referee B: FIRST (written before reading the proof, 2026-12-19 ~05:50 UTC)

## Statement in my words
For every integer m = b - 1 >= M = 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), and every digit 1 <= x < m with
g = gcd(m, x^2) > 1, X = x^3: if J(x) >= ⌈m/10⌉ or K(x) >= ⌈m/10⌉ (J, K the [C12] ends), then there EXIST
integers Q, A, τ with Q·X = g·m·A + τ, gcd(A, Q) = 1, 1 <= Q <= 64, 1 <= |τ|/g <= 300.
Equivalently (β = X/(gm)): some 1 <= q <= 64 has 0 < ‖qβ‖ <= 300/m (reduction to lowest terms keeps the bound;
‖qβ‖ = 0 is impossible since m/d > 64). No upper bound on m.

## What would refute it
One (m, x) with m >= 16e6, 5 ∤ m, m ≢ 2 mod 4, g > 1, a long end, and ‖qβ‖ > 300/m for all q <= 64.
By C12.66 such a digit lies in branch (ii): Z | r·(l·x²/g + n) for a coprime (l, n), l <= 7, |n| <= 8, r <= 340.

## Small exact tests
- Exact ends J, K from the definitions (b-adic low digits, long division high digits), checked against my
  fast formula implementation at small m; then all branch-(ii)∧¬(i) digits at chosen m >= 16e6 (moduli not in
  pr96/CHECK-B: smooth Z of other shapes, rows (9,27) and (4,8)), exact ends.
- The per-alias weights on the exceptional line: for real (m, x) in (ii)∧¬(i) compute the true terms of the
  SL (6) expansion along k·(L, n) (and their Fejér factor at the actual linear phase), compare with the §2–§4
  allowances; count large aliases per block.
- Lemma checks: the determinant / separation statement on random small data.

## Where a proof of this shape is weakest (expectation)
- The exceptional line itself: the cost on the line is Σ_k √(gcd(k,r)/r)·x_{kN} y_{kL}; with r small (1..340)
  this is O(1) times the main term, so the argument must use phases (the linear phase ξ shift / the aliases
  ξ ∈ jR/m + ℤ/g), not absolute values. "One large alias per block" needs the separation of alias frequencies
  to be uniform in the block position and in the parity shift η of the Gauss expansion (r even).
- Finite table completeness against the proved caps; margin .00085 tiny.
- The diagonal g = d = 3, r = L = N = 1 (x² ≡ -3 or similar mod Z): sheared-tent lattice covolume.
