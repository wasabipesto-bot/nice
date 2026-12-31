# PR 312, referee B: first reading (written before the contributed argument; statement only read; 17:53 UTC 2026-12-31 by `date -u`)

Sources read for this note: `paired-heads/TRANSFER.md` §§1 to 4 whole, EXPERIMENTS.md C4.37, the "Statement"
section of `high-lags/NOTES.md` (lines 1 to 41), and nothing else of the contribution.

## 1. What the sixth paragraph of §3 states

Context: display (6), (1/|I|)∫_I∫|A(t,z)|² dz dt = Σ_k |F̂(k)|² · (1/|I|)∫_I |H^(−1)Σ_{h<H} e(hβ k·P′(t))|² dt,
with P(t) = (t², t³), so k·P′(t) = 2ut + 3vt² for k = (u, v). The record's F is f convolved with F_D⊗F_D, so
|k|∞ < D; H = ⌊b^(−γi)/β⌋, β = R_*/N.

Sixth paragraph: for EACH k with K′ = |k|∞ > b^(m/3) (strict; implicitly K′ ≤ D), with a = b^(−γi):
- the set of t ∈ I where |(k·P′)′(t)| = |2u + 6vt| < aK′ has length O(a) (absolute constant; 2u + 6vt is either
  ≫ K′ on I or linear with slope 6v, |v| ≍ K′);
- on the ≤ 2 remaining intervals change variables x = βk·P′(t); dx/dt ≥ aβK′; the range has length O(βK′); the
  periodic function H^(−2)|Σ_{h<H} e(hx)|² has integral 1/H over each period;
- hence each normalised INTEGRAL average (1/|I|)∫_I |p_k(t)|² dt is O(a + (1 + βK′)/(aβK′H)), and this is
  O(b^(−γi)) using Hβ ≥ b^(−γi)/2 (so 1/(aβK′H) ≤ 2b^(2γi)/K′ < 2b^(2γi−m/3)) and m ≥ 100γi − 1 (so that last
  term is ≤ b^(−γi) for large b), and 1/(aH) ≤ b^(γi)·β/(b^(−γi) − β) ≪ b^(−3γi) (β ≤ b^(−5γi)).
- Implied constants: absolute (or depending on c, γ only through "b sufficiently large"); asserted for b large.
  It bounds an INTEGRAL over t with Lebesgue measure; no sample appears. Lower bound used: Hβ ≥ b^(−γi)/2. Size of
  frequency used: K′ > b^(m/3). Then Σ|F̂|² ≤ 4 sums it over k.

## 2. My own derivation for the sample mean ρ

ρ = m_W^(−1) Σ_{j∈W} |H^(−1) Σ_{h<H} e(h f_j)|², f_j = βP(t_j), P(t) = 2ut + 3vt².
Lag expansion: |Σ_{h<H} e(hx)|² = H + 2Σ_{ℓ=1}^{H−1}(H − ℓ)cos(2πℓx). So
ρ = 1/H + (2/(H² m_W)) Σ_{ℓ=1}^{H−1} (H − ℓ) Re S_ℓ, S_ℓ = Σ_{j∈W} e(ℓβ P(t_j)).
At lag ℓ, with T = ℓβ and x = j (consecutive integers), the phase φ(x) = T·P((x + ξ)/N) has
φ′(x) = T(2u + 6vt)/N, φ″ = 6Tv/N² (constant). |2u + 6vt| ≤ 2K + 4.5K ≤ 8K on I, so 16TK ≤ N gives |φ′| ≤ 1/2:
the derivative never reaches a nonzero integer, and only 0 can be near it.
- First-derivative estimate (Kusmin–Landau): needs φ′ monotone and in [a + δ, a + 1 − δ]. If |v| is small
  against |u| (say 10|v| < K, so K = |u|), |2u + 6vt| ≥ 2K − 4.5K/10 ≥ 1.55K, φ′ keeps the sign of u, δ ≥ TK/N
  (≤ 1/2), and |S| ≤ 2/(πδ) ≤ 2N/(πTK) ≤ 26N/√(TK) as soon as TK ≥ 1/(13π)² (otherwise trivial).
- Second-derivative estimate: if 10|v| ≥ K, μ = |φ″| = 6T|v|/N² ≥ 0.6·TK/N² (≥ TK/(4N²)). The ordinary van der
  Corput form M√μ + 1/√μ is useless here (M ≈ N/4 gives √(TK)); what is needed is the version where the range of φ′
  has diameter ≤ 1 (here φ′ ⊂ [−1/2, 1/2]): |S| ≪ 1/√μ ≈ N/√(TK). A stationary point inside I is then harmless.
- Either way |S_ℓ| ≤ C·N/√(ℓβK) with N ≤ 8 m_W when N ≥ 8 (m_W ≥ N/4 − 1 ≥ N/8), so |S_ℓ| ≤ 8C m_W/√(ℓβK).
- Summing: ρ ≤ 1/H + (2/H)(8C/√(βK)) Σ_{ℓ<H} ℓ^(−1/2) ≤ 1/H + 32C/√(HβK) (Σ_{ℓ=1}^{H−1} ℓ^(−1/2) ≤ 2√H).
  With C = 26 (13/√μ, μ = TK/(4N²)) this is 1/H + 832/√(HβK), the claimed constant.
- Why a step condition is unavoidable on a sample: the sample sees ℓβP only at spacing 1/N; if the derivative
  per step φ′ is near a nonzero integer, the sum does not cancel. Example: v = 0, u = 1, ξ = 0, β = N/2: hβP(t_j)
  = h·j is an integer at every sample point, ρ = 1 while the integral average is ≈ 1/H. So some HβK ≲ N is needed
  (the integral version has no such condition).

## 3. Hypotheses without which it must fail; degenerate cases (predictions to test)

- K > 0: if u = v = 0, ρ = 1; Lean's 832/0 = 0 then says ρ ≤ 1/H: false for H ≥ 2. Required.
- β > 0 (T > 0): mathematically |Σ e(−x)| = |Σ e(x)|, so with |β| the bound holds; but √(HβK) = 0 in Lean for
  β < 0 and the stated bound becomes 1/H: false. So negative β FAILS as written, holds with |β|.
- Step condition: alias example above violates it (HβK = N/2·8 ≫ N/16) and the claim fails; with 16 replaced by 8,
  |φ′| ≤ 1 can touch ±1 only at an endpoint; I expect failures only once the factor lets |φ′| reach 1 on I
  (|2u + 6vt| ≤ 6.5K, so factor ≥ 13·… : expect room down to about 13/2 or below for (u,v) shapes that do not
  reach 6.5K; the constant 208 is far from sharp, so breaking `estimate` needs near-alias).
- N ≥ 8: I predict it is stronger than needed (for 4 ≤ N < 8 every window has ≥ 1 point ≥ N/8; below 4 m_W ≤ 1).
- Degenerate: H = 1: ρ = 1 ≤ 1 + 832/√(βK) trivially. K = 1, v = 0 (linear: strip case), u = 0 (K = |v|, curved),
  10|v| = K exactly (curved side), stationary point t0 = −u/(3v) ∈ [1/2, 3/4) (forces |u|/|v| ∈ [1.5, 2.25), so
  10|v| > K: curved side), u or v negative (sign of φ′ either way), ξ ≠ 0 and non-integral N (only the window
  moves), N = 8 (m_W = 2), TK ≤ 1 (bound ≥ 208 m_W: trivial).
- `saving`: a > 0, aH ≥ 1 gives 1/H ≤ a; a²HβK ≥ 1 gives 832/√(HβK) ≤ 832a. With aHβK ≥ 1 instead it fails as
  an implication of the displayed bound (832/√(HβK) can exceed 832a), though ρ itself may still be small (room).

## 4. Where I expect weakness

- The second-derivative piece: whether the cited small-span lemma requires the derivative range to lie in an
  interval of length ≤ 1 (and closed/open span, continuity), and whether 13/√μ is with μ a lower bound of |φ″|.
- `length`: m_W ≥ N/8 and the reindexing of W to consecutive integers from ⌈N/2 − ξ⌉ (half-open right end).
- Lean division conventions in `response` (m_W = 0 impossible for N ≥ 8), H as natural, √ of a product.
- What it is not: not (6), not an integral, not the sum over k, not the low modes, not (5).
- Record side (paper, outside verdicts): 16HβK ≤ N for all K ≤ D needs 16(b^m + b^(−γi)) ≤ N, true for large b
  as m ≤ cd < (1 − c + 6γ)d; aH ≥ 1 from H ≥ b^(4γi) − 1; a²HβK ≥ 1 from K′ > b^(m/3), Hβ ≥ b^(−γi)/2 and
  m ≥ 100γi − 1; β > 0 and N ≥ 8 obvious. Then ρ ≤ 833·b^(−γi).
