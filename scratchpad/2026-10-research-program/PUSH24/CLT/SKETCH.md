# CLT for D(n): sketch (written 2026-12-12 05:22 UTC, before the proof)

## Claim to prove

For b ≥ 2^100, b mod 5 ≠ 1, n uniform in I_b, D(n) = number of distinct digit values of n², n³:

  sup_x |P(D(n) ≤ μ_b + x σ_b) − Φ(x)| ≤ C · (ln b)^(2/3) · b^(−1/6)          (Kolmogorov, explicit C ≈ 200)

with μ_b = b(1 − (1 − 1/b)^b), σ_b² = exact occupancy variance (b balls, b boxes) = b e⁻¹(1 − 2e⁻¹) + O(1);
plus convergence of every fixed-order moment of (D − μ_b)/σ_b to the Gaussian one.

## Route

1. **Model (proved here, no citation needed for the CLT itself).** The number of occupied boxes when g balls
   go into b boxes has generating polynomial A_g(x) = Σ_m S(g,m)(b)_m x^m with A_{g+1} = x(1−x)^(b+1)·
   (A_g (1−x)^(−b))′; Rolle ⇒ all zeros real, simple, ≤ 0 ⇒ the count is 1 + a sum of independent
   Bernoullis. Then: Bennett mgf bound ⇒ E Z^(2k) ≤ e√(2k)(2k)^k; a direct Taylor/log estimate ⇒
   |φ_mod(u) − e^(−u²/2)| ≤ 0.2|u|³σ⁻¹e^(−0.4u²) for |u| ≤ σ/2.
2. **Transfer (from the audited Lean `binom_moment`).** With K = j ≥ max(e²q, ρ ln b): per fibre
   |ΔE (N)_k| ≤ 5e^k b^(k−ρ) for all k ≤ q; Stirling numbers + Σ_r C(i,r)B_r = B_(i+1) ⇒ central moments;
   Taylor of e^(iuZ) to order q (q even) ⇒ |φ_R(u) − φ_mod(u)| ≤ (|u|/Ω)(…)2^(−q) on |u| ≤ Ω when
   q ≈ 4e²Ω², ρ ≈ 0.81q.
3. **Esseen smoothing** on R (the non-exceptional fibres): Kolmogorov(Z_R, Φ) ≤ (6.3·2^(−q) + 0.7/σ)/π + 3.05/Ω.
4. **Edge and exceptional roots.** D_mid ≤ D ≤ D_mid + η, η = b − g = O(λ) (Lean `distinct_vs_missing`);
   #(I_b ∖ R) ≤ (2/b + b^(−σ))#I_b (Lean `card_partial_le`, `card_I_ge`, `card_excE_le`, `card_block_fibres`).
   Shift and rescale cost O(η/√b).

## What would kill it (the edge)

λ = (161j + 53ρ + σ + 3)(ℓ + 1) and j ≳ ρ ln b ≳ q ln b ≳ Ω² ln b, so η ≈ 6λ ≈ 3·10⁴ Ω² (ln b)². The edge
term η/σ_b must be o(1): this forces Ω ≪ b^(1/4)/ln b, and the smoothing term 1/Ω then limits the rate. The
trade-off 1/Ω + Ω²(ln b)²/√b gives b^(−1/6)(ln b)^(2/3). **The route dies if** the moment transfer needs
j (hence the edge) of order ≥ √b for Ω → ∞ — it does not: the edge is deterministic, ≤ η = O(Ω² log² b), and
centring by μ_b (not fibre-dependent) suffices because the shift is ≤ η = o(√b). A second kill: the Lean
moment lemma being weaker than the paper's E2 — checked: `binom_moment` needs only K ≤ j and its error is
better (5e^k b^(k−ρ) instead of 8e^(2k) b^(k−ρ)).
