# PR 124, referee B: first reading (statement only, before the proof)

Statement (`LemmaC.lean`, `lemmaC`): for natural r, T ≥ 1, an integer a with gcd(a, r) = 1 (Bézout), reals θ, β, γ
with θ − a/r ∈ ℤ, and an integer z,

  |Σ_{k = 1−T}^{T−1} (T − |k|)/T² · e(θ·(z+k)(z+k−1)/2 + β(z+k) + γ)| ≤ ρ(T, r),

ρ = √r/T if T ≤ r, 1/√r + r√r/(4T²) if T > r; e(x) = exp(2πix) (`WeylTop.ee`).

Refutation: any (r, a, T, z, β, γ, n) with the average strictly above ρ. γ only rotates the sum; z is absorbed in
β (θ·C(z+k,2) = θC(z,2) + θzk + θC(k,2)), so the maximum over β at z = 0 is the worst case for each (r, a, T); but
z is still varied (negative, large) to test the formula as written.

Small exact cases: r = 1 (θ integral, the sum is a Fejér kernel at β: max 1 at β ∈ ℤ, bound 1 + 1/(4T²)
for T > 1, and √1/1 = 1 at T = 1: attained); T = 1 (single term 1 ≤ √r); T = r and T = r + 1 (branch change);
r even (C(k,2)·a/r is not periodic mod r when r is even, only mod 2r: the place a naive proof breaks).

Expected weak point of a proof of this shape: the passage from θ to a/r (integrality of C(x,2) for negative x),
and for even r the period of the phase; for the bound itself, the long branch is sharp (the exact quantity is
√r·E/T² with E = Σ_u n_u²), so the margin there is only (s − r/2)²/(rT²)·√r.
