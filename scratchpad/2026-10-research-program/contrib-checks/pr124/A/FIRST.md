# PR 124, referee A: before reading the proofs (2026-12-20 14:17 UTC)

Statement (XII15 §3 Lemma C as written): for every real θ whose class mod 1 is a/r in lowest terms (r ≥ 1; so
θ = a/r + n, n ∈ ℤ, gcd(a, r) = 1, a any integer, r = 1 allowed with any a), every real β, γ, every integer
centre k₀ and every integer T ≥ 1:
|Σ_{|κ|<T} (T − |κ|)/T² · e(θ·C(k₀+κ, 2) + β(k₀+κ) + γ)| ≤ √r/T if r ≥ T, and ≤ 1/√r + r^{3/2}/(4T²) if r < T;
in both cases ≤ 1/√r + √r/T. C(k, 2) = k(k − 1)/2 for every integer k (also negative).

Refutation would be: one (r, a, T, β, γ, k₀) with the average above the bound (B's numerical job). In Lean the
risks are not truth but statement drift: a different weight (T − |κ|)/T vs /T², a sum over [0, 2T) instead of
(−T, T), θ·x(x+1)/2 instead of x(x−1)/2, a coprimality notion weaker than gcd = 1 (e.g. Nat-coprime of a
truncated a), branch boundary at T = r on the wrong side, a hidden hypothesis (r prime, r odd, T ≤ r, 0 ≤ a < r,
k₀ ≥ 0), or `rho` using natural division. The weakest point of a proof of this shape: the long range T > r,
where the paper loses nothing between the Gauss expansion and Σ_{r|κ} w_T(κ); a Cauchy–Schwarz route must
recover exactly r·E ≤ T² + r²/4 with E = Σ n_u².

Small exact checks (by hand): r = 1: E = T², bound 1 + 1/(4T²) ≥ 1, trivial. T = r: E = T, bound √r/T = 1/√r.
T = r + 1: E = T + 2·1 … rE = (r+1)² + r²/4 − (1 − r/2)² = r² + 3r, E = r + 3 = T + 2: correct (n_0 = 2, others 1).
