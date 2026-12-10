# C10D notes (2026-12-10 06:10 UTC)

**Proved.** Part I: W_d for every d ≥ 1 and every M ≥ 1, (a, e, c, f) = (6, 2, 16, 6), (31, 10, 74, 26),
(129, 42, 403, 134) at d = 2, 3, 4; e_d = (2/3)(4^{d−1} − 1), f_d = (d − 1)e_d + 2d. Part II: Theorem S_P (interval) and
Corollary S_P (0 ≤ n < m, w = length of P(m), m ≥ (dH)²) for prime powers b ≥ B₀(d) = e^{151.38}, e^{946.23},
e^{5650.73}. At d = 3, P = X³ it is NX verbatim with D 228 (was 1874); kill criterion passes.

**Departures.**
- Small-M case of W_d uses Dirichlet (Q ≤ 2^{a_d}δ^{−e_d}) instead of Q = 1: f_d smaller than SKETCH by e_d
  (g = 2e + f: 10/46/218 against 12/56/260). SKETCH also omits the ε ≤ η/16 branch (never binding).
- (S) is 2ℓM^d ≥ b^{w−κ₀}, so κ₀ = 1 for every P on [0, m); ℓ costs only b^{a′} in Q.
- τ₁ = (2a′ + κ₀ + 2)/(3g) kept inside Y and c₁ (needed for large a′); c₁ rises 0.37 at d = 3, W_low still falls 6×.
- κ₀ ≤ g instead of ≤ 10 (κ₀ now sits inside K₂).
- Corollary adds a′ ≤ log₂ b. Integer-valued ℚ[X]: remark only, not claimed.

**Doubtful points, most doubtful first.**
1. The audit claim that S3/SP/NX use the constants 78/232/240/711/714/1197 nowhere beyond the replaced lines (re-read once).
2. S3 §8.4 redone for D ≥ 60 (was implicitly D ≥ 1874); checked numerically [§8], worst ratio 0.718.
3. E_small margin is thin at d = 2 (0.049 in the exponent at b = B₀(2)).
4. The Corollary's analytic bounds (II.7) rely on g ≤ ln b/15 from (K); grid-checked.
5. m₀(P) = (dH)² lemma (exhaustively tested, d ≤ 5).
