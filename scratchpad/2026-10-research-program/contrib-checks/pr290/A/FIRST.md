# PR 290, referee A: FIRST (written from C4.37 TRANSFER.md §§1-2.4 and the assignment alone, before any contributed proof)

## Display (2) as recorded

Quantifiers (TRANSFER.md §1, "Transfer" and "At step T ≤ i ≤ d put"): fix real c, γ with 0 < c < 1/4, γ > 0,
100γ < min(c, 1 − 4c); fix an integer T (example T = ⌈100/γ⌉). For every integer base b ≥ b₀(c, γ) ("b sufficiently
large"), every integer d with T ≤ d ≤ b/10, every real N ≥ b^((1−c+6γ)d), every shift 0 ≤ ξ < 1 and every integer step
T ≤ i ≤ d, with

- m = ⌊ci⌋, r = i − m, R_* = b^r, β = R_*/N, D = ⌈b^(m+γi)⌉,
- I = [1/2, 3/4) cut into M = ⌈|I|·b^(m+3γi)⌉ = ⌈b^(m+3γi)/4⌉ equal half-open intervals J of length w = (1/4)/M
  (so w ≍ b^(−m−3γi)),
- the grid t = (j + ξ)/N, j integer, t ∈ I; z(t) = R_*(t², t³) mod 1; S_J(k) = mean over the grid points of J of
  e(k·z(t)) = e(R_*(u t² + v t³)) for k = (u, v); Pr(J) = (grid points in J)/(grid points in I),

  Σ_J Pr(J) Σ_{k ∈ Z², 0 < |k|∞ ≤ 2D} |S_J(k)|² ≪ b^(−10γi).

The implied constant may depend on c and γ (§1: "Constants may depend on c, γ"), and on nothing else: it is uniform
in b ≥ b₀, i, d, N, ξ (and Z, which (2) does not involve). b₀ also depends on c, γ only. (2) does not use z_* ≥ 3b/4.
d enters only through N ≥ b^((1−c+6γ)d) ≥ b^((1−c+6γ)i) and i ≤ d ≤ b/10.

## What a Lean statement must contain to be (2)

1. The left side exactly: weights = share of the grid points of I (not 1/M), means normalised by each J's own count,
   the phase R_*(ut² + vt³) with e(x) = exp(2πix), R = b^(i−⌊ci⌋) (not b^i, not the cube root), the closed max-norm
   square of radius 2D without the origin, D the ceiling of the real power b^(m+γi), M the ceiling of b^(m+3γi)/4,
   w = 1/(4M), the grid with step 1/N and shift ξ.
2. Hypotheses no stronger than the record's range: any c, γ meeting the record's condition (c < 1/4 and c > 0
   included), i ≥ ⌈100/γ⌉ (or a T depending on c, γ only), i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d) real, ξ ∈ [0, 1).
   A threshold b₀(c, γ) is allowed by the record; its absence is a strengthening to be verified.
3. A right side C·b^(−10γi) with C depending on c, γ only (C = 1 claimed: a strengthening).

## Where a formal statement could fall short / what would refute the claim

- The argument order of `mass` (intervals, R, N, ξ, width, frequency set): R_* in the place of the number of intervals.
- ⌊ci⌋ as a natural floor (fine for c ≥ 0); i − ⌊ci⌋ as natural subtraction (no truncation since c < 1, check);
  natural b/10 (for integer d, d ≤ ⌊b/10⌋ ⇔ d ≤ b/10: no loss).
- Constant one at every b ≥ 2: the room must come from γi ≥ 100 (G = b^(γi) ≥ 2^100); the three terms carry
  constants ~10^11 times 4D and a log factor d(M) ~ log₂ b^i; absorbing d(M) into a power of G needs i ≤ b or similar.
  At small b with γi ≥ 100 the margin is G^k for some k, which can be checked exactly.
- The exponent bookkeeping: with X = b^m, G = b^(γi) the record's conditions give R_* = b^(i−m) ≥ b^((1−c)i) and the
  three terms ~ X³G^?/R etc.; a scale condition like X³G^36 ≤ R must follow from 100γ < 1 − 4c and m ≤ ci; check that
  4m + 36γi ≤ i follows (4ci + 36γi ≤ i ⇔ 36γ ≤ 1 − 4c, implied by 100γ < 1 − 4c).
- R_* ≤ N must follow from N ≥ b^((1−c+6γ)d) with i − ⌊ci⌋ ≤ (1−c)i + 1 (needs 6γd ≥ 1: from γi ≥ 100).
- Empty intervals or grids (Nw small) would make the weights/means degenerate: the hypotheses must give Nw ≥ 2.
- Small exact tests possible: only on the majorant (rational/integer arithmetic at X, G, R given), not on grids at
  the record's sizes (R_* ≥ 2^(100·36)).
