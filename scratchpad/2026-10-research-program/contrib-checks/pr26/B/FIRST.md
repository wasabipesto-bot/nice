# PR 26 referee B: foundations and first reading (written before the proof was opened)

## F1. What `PUSH24/CLT/PROOF.md` proves (two referee reports: CHECK.md sound after a repaired GAP, CHECK-B.md PROVED AS STATED)

- Count: D(n) = `Niceness.distinctLetters b n`, distinct values among ALL digits of n², n³; n uniform on I_b.
- Centring/scale: μ_b = m(b) = b(1 − (1 − 1/b)^b), σ_b² = occupancy variance of the (b, b) model = f(b).
- Theorem A: for parameters Ω, q (even), ρ, j with (A1)–(A6), λ = (161j + 53ρ + 4)(ℓ + 1), κ = 26(3j + ρ) + 1,
  η = 6λ + 2κ + 13, the Kolmogorov distance is ≤ 3/b + (6.34·2^−q + 0.66/σ_g)/π + 3.048/Ω + 2η/(σ_g√2π)
  + 2.42η/σ_g² + (2Ω/π + 0.4)10e b^(1−ρ)/σ_g, some g ∈ [b − η, b], σ_g ≥ 0.3√b.
- Corollary A: ≤ 180 ℒ^(2/3) b^(−1/6) for all b ≥ 2^100, b mod 5 ≠ 1 (0.0292 at b = 2^100 + 1).
- Structure: (i) on R (fibres F(H,a), a ∉ excE with σ_E = 1) the moments of Z = (N − μ_N(g))/σ_g of the missing
  count over the middle set G = midE λ κ λ m (#G = g) agree with the (b, g) model up to 5e^i B_{i+1} b^(i−ρ)/σ_g^i
  (Lemma 7, from `Edge.binom_moment`, which forbids the SAME value set U at every position of G);
  (ii) Esseen on R; (iii) deterministic sandwich D_mid ≤ D ≤ D_mid + η (Lemma 11, `distinct_vs_missing`), cost
  η/(σ_g√2π) per side; (iv) #(I_b ∖ R) ≤ 3/b·#I_b.
- The edge η is linear in j ≥ ρℒ ≥ 0.81qℒ ≈ 24Ω²ℒ: η ≈ 3.4·10⁴ Ω²ℒ²; balancing 3/Ω against η/σ_b gives b^(−1/6).

## F2. `Edge.E1` (EquiK.lean:164), exactly

b ≥ 2^100; j, ρ, σ arbitrary naturals; J a set of positions (e, t), e ∈ {2,3}, #J ≤ j; s + 2λ ≤ t (λ = lamE b j ρ σ);
t + κ + 2 ≤ 2(s+T) (squares), ≤ 3(s+T) (cubes); t + 1 ≤ b; s + λ + κ ≤ T; n₀ mod b^λ ∉ excE b j ρ σ; any values
v p < b. Then |#{x < b^T : digit t of (n₀ + x b^s)^e = v(e,t) ∀(e,t) ∈ J} − b^T/b^#J| ≤ 2 b^T / b^(#J+ρ).
So: a pattern on ≤ j positions, any prescribed values, relative error 2b^−ρ; uniform over fibres outside excE.
`binom_moment` (Occupancy.lean:206) = E1 summed over all U-patterns plus Bonferroni at order K ≤ j for the SAME
forbidden set U at every position of G. The exceptional set excE depends on (j, ρ, σ): different parameter
choices give different good sets; nothing says how they intersect beyond each being ≤ b^(−σ) of residues.

## F3. What a rate b^(−1/4) needs beyond F1/F2

- The cutoff term 3.048/Ω forces Ω ≳ b^(1/4)·(log)^(−3/4)/33; then q ≈ 30Ω², and with CLT's own route the edge
  η_C ≈ 3.4·10⁴Ω²ℒ² ≈ b^(1/2)ℒ^(1/2)·const, i.e. of the order of σ_b or larger: the deterministic sandwich
  (cost η/σ) no longer works. So the new proof MUST replace "D − D_mid,C ∈ [0, η_C]" by a probabilistic statement:
  the increment Δ = D − D_C (or N_C − N_W for a larger set W ⊃ C plus W's own deterministic edge) concentrates
  around a deterministic c with fluctuation t ≪ σ_b b^(−1/4).
- Model heuristic: Var(N_C − N_W) ≈ (g_W − g_C)·const ≈ η_C, so t ≈ √η_C·(tail factor) ≈ Ωℒ·k-factor; t/σ ≈ Ωℒ/√b;
  balancing with 1/Ω: Ω ≈ b^(1/4)ℒ^(−1/2), rate b^(−1/4)ℒ^(1/2+) — b^(−1/4)ℒ^(3/4) is plausible in shape.
- Moments of (N_C − N_W − c) need JOINT factorial moments E[C(N_C, a)C(N_W, a′)], i.e. the count of roots with
  values U ∪ U′ absent from C and U′ absent from W ∖ C: position-dependent forbidden sets. `binom_moment` does NOT
  give this (one set U for all positions). It must be derived from E1 directly (inclusion–exclusion / Bonferroni
  with non-uniform per-position probabilities) and proved here, with the truncation error re-estimated.
- The low-order use of E1 for W: j_W ≥ ρ_W ℒ with ρ_W ≳ (moment order)·... (the expansion of a 2k-th moment has
  terms up to b^(2k) in size against a target ≈ η^k, so ρ_W ≳ 2k + log-size); its good set R_W differs from R_C;
  combining is legitimate only through I_b-level union bounds (P_{I_b}(A ∩ B) bounds via #(I_b∖R_W)/#I_b), never by
  treating the C-statistic and Δ as independent.
- Constants: the hypotheses (A1)–(A6) at the new Ω, η_C ≤ 0.001b, and the final constant 100 at b = 2^100 + 1.

## First reading of the claimed theorem (statement only)

Claim: ∀ b ≥ 2^100 with b mod 5 ≠ 1, sup_x |P_{n∈I_b}(D(n) ≤ m(b) + xσ_b) − Φ(x)| ≤ 100(ln b)^(3/4) b^(−1/4).
Same count, same I_b, same centring m(b) and the same σ_b as F1 (σ_g formula = CLT Lemma 3(a) with g = b). So the
claim strictly strengthens Corollary A wherever 100ℒ^(3/4)b^(−1/4) < 180ℒ^(2/3)b^(−1/6): at b = 2^100+1,
100·69.3^(0.75)·2^(−25) ≈ 7.2·10⁻⁵ (claimed 0.0000716).

What would refute it: a fluctuation of D − D_C of order √η_C not concentrated (impossible to test at real b);
a proof step that uses binom_moment for position-dependent sets; an independence assumption between the
C-statistic and the increment; a moment-transfer error that is not ≪ t^(2k); a centring c that depends on the
fibre; the constant 100 failing at 2^100 + 1.

Small exact tests possible: the position-dependent inclusion–exclusion identity and its Bonferroni truncation
bound on exact small models (any words, including dependent words with prescribed digit sum, since a pure
combinatorial identity must hold for every word); the model moments of N_C − N_W against the claimed bound.

Expected weakest points: the joint moment lemma (not in Lean), the Bonferroni truncation with non-uniform r_p,
the size of ρ_W needed vs. claimed, and the accounting of the centring constant c (mean of the increment in the
model vs on R_W, and vs m(b) − m(g_C)).
