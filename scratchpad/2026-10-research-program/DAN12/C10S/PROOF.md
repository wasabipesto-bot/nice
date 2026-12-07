# Theorem S: a local limit theorem for the digit sum of n² and n³ in base 2ᵏ

Written 2026-12-07 (started 05:55 UTC). Extends `../C10/PROOF.md` (cited as **C10**, by lemma number) from the test
function e(θ·[d < b/2]) to e(θd). Machine checks: `check.py` (run `nice -n 19 python3 -I -u check.py`, output
`check_out.txt`, exit 0). Weak points: `NOTES.md`.

**Revision of 2026-12-07 06:17 UTC** (the director, after the outside referee and the independent checker; the prover's text is
`PROOF-v1.md`): in Lemma U (e) an equality sign corrected to ≤; six cosmetic corrections (a digit in 7.2′, a
non-strict inequality in 8.3, the equivalence in 8.2, a cross-reference in 8.5, the remark on the constant 3/20, the
scope sentence of §0). No statement changed.

## 0. Statement

Notation of C10: b = 2ᵏ, 4 ∤ k, L, I_b, A_b = {n ∈ I_b : (b − 1) | n² + n³} (C10 §0 (iii)), w₂ = ℓ_b(n²),
w₃ = ℓ_b(n³) (constant on I_b, w₂ + w₃ = b, C10 Lemma 1.1), Z(h), e(x) = exp(2πix), ‖·‖. For n ∈ A_b,

  Σ(n) := Σ_{i<w₂} digit_i(n²) + Σ_{i<w₃} digit_i(n³).

U_N(x) := the probability that N independent digits uniform on {0,…,b−1} sum to x; c_N := N(b−1)/2,
σ_N² := N(b² − 1)/12 (mean and variance of that sum). c_b = b(b − 1)/2. G_b := 2k ln 2 + 4 (C10's bound for G).

**Theorem S.** Let b = 2ᵏ with k ≥ k₀ := 36369 and 4 ∤ k. Then

  |P_{n∈A_b}(Σ(n) = b(b−1)/2) / ((b − 1)·U_b(b(b−1)/2)) − 1| ≤ ε(b) := 1.2·10⁷/b,

and for **every** even b ≥ 64 (in particular every b = 2ᵏ ≥ 64)

  √(6/(πb))·(1 − 1/b)(1 − 0.21/b) ≤ (b − 1)·U_b(b(b−1)/2) ≤ √(6/(πb))·(1 + 0.21/b).

Hence, for k ≥ 36369, 4 ∤ k: P_{n∈A_b}(Σ(n) = b(b−1)/2) = √(6/(πb))·(1 + ϑ) with |ϑ| ≤ 1.21·10⁷/b.

(i) (the comparison) For k ≥ 36369, 4 ∤ k: sup_{|θ|≤1/(2(b−1))} |χ(θ) − χ_mod(θ)| ≤ E_tot :=
174G_b²⁸b^{−2} + 64πG_b²³⁵⁸b^{−3} ≤ 376·b^{−1.987}, with χ, χ_mod as in §2. (C10's E_tot, unchanged.)

(ii) (off-centre) For k ≥ 36369, 4 ∤ k, every C with 0 ≤ C ≤ √(ln b)/5 and every s ∈ (b − 1)ℤ with
|s − b(b−1)/2| ≤ C·b^{3/2}:

  |P_{n∈A_b}(Σ(n) = s) / ((b − 1)·U_b(s)) − 1| ≤ 3.4·10⁴·(C + 1)/√b,

and (b − 1)U_b(s) = √(6/(πb))·√((b−1)/(b+1))·(e^{−(s−c_b)²/(2σ_b²)} + r), |r| ≤ 0.21/b (Lemma U). A version with
explicit dependence on every parameter, without the restriction on C, is (8.4) with (8.3).

(iii) is a remark (§10), not a proof.

Nothing is claimed for k < 36369, except the estimate of (b − 1)U_b above, which holds for every even b ≥ 64. The
threshold is C10's (its condition (B2)); see §9 for why no new condition
binds. The constant 1.2·10⁷ ≈ 1.5E² with E = 2820 the number of edge digits: it comes from treating the joint law
of the edge digits as arbitrary.

## 1. What is used from C10 unchanged

- **Lemmas 1.1, 1.2** (I_b, A_b, lengths, M_r, n₁(r)): about n only; b ≥ 64, b mod 5 ≠ 1 hold (k ≥ 36369, 4 ∤ k).
- **Lemma 2.1** (DFT of a digit-product function): stated for arbitrary f_i : {0,…,b−1} → ℂ.
- **§4** (Lemmas 4.1–4.3, Propositions 4.4, 4.5): Weyl sums only, no f.
- **Lemma 6.1** (transfer): b ≥ 64, T ≥ 1, |Z(h)| ≥ 1/T; Z does not involve f. Used with T = b³ and T = b³2^j.
- **Lemma 6.2(a)** and the first assertion of **6.2(b)** (‖bⁱr‖ ≥ b^{−K} for i ≥ K): about rationals only.
- **Lemma 3.2** in the special case θ_C10 = 0 (then C10's f ≡ 1, μ = 1, φ = φ₁): for b ≥ 64 and ‖u‖ ≥ 1/(3b),
  |φ₁(u)| ≤ ρ := 0.96.
- **The bookkeeping at the head of C10 §7** (k ≥ 720, D = 705, K₁ = 238, K₂ = 701, p ≤ 477, s ≤ 702 at T = b³,
  p_T + s_T ≤ 14 + 388 log_b T, 2D ≤ w_e, p + s ≤ w_e − 2D): about b, Q_T, V_T only.
- **The telescoping inequality** |∏x_i − ∏y_i| ≤ Σ|x_i − y_i| for |x_i|, |y_i| ≤ 1 (C10 §7.2).
- **C10 §9** facts: (B2) G_b ≤ b^{1/2328} for k ≥ 36369; N_ρ ≥ b/1000 and ρ^{N_ρ} ≤ b^{−3} for k ≥ 720 (so C10's
  η = 2πb^{−3}).

Lemmas 3.1, 3.3, 5.1 and the second assertion of 6.2(b) are restated and proved below; §§7–8 are redone.

## 2. The lattice, the characteristic function, the model

**Lemma 2.0 (lattice).** For n ∈ A_b, Σ(n) ≡ 0 (mod b − 1).

*Proof.* For N = Σ_i d_ibⁱ, b ≡ 1 (mod b−1) gives N ≡ Σ_i d_i; the digits at positions < w_e are all the digits of
n^e (n^e < b^{w_e}); so Σ(n) ≡ n² + n³ ≡ 0 (mod b − 1) by the definition of A_b. ∎ (`check.py` §1: 2000 random
n ∈ A_b for b = 32, 64, 128.)

**The window.** χ(θ) := E_{n∈A_b} e(θΣ(n)). By Lemma 2.0, χ(θ + 1/(b−1)) = χ(θ), and for s ∈ (b − 1)ℤ the function
θ ↦ χ(θ)e(−θs) has period 1/(b − 1). Σ is integer-valued, so for s ∈ (b − 1)ℤ, with W := [−1/(2(b−1)), 1/(2(b−1))],

  P(Σ = s) = ∫_{−1/2}^{1/2} χ(θ)e(−θs)dθ = (b − 1)·∫_W χ(θ)e(−θs)dθ                                   (2.1)

(an interval of length 1 is b − 1 periods; the endpoints of W have measure 0).

**The test function.** Fix θ ∈ W. f(d) := e(θd), φ_θ(t) := (1/b)Σ_{d<b} f(d)e(−dt) = φ₁(t − θ) with
φ₁(t) := (1/b)Σ_{d<b}e(−dt), |φ₁(u)| = |sin πbu|/(b|sin πu|) (u ∉ ℤ), and μ = μ(θ) := φ_θ(0) = φ₁(−θ), |μ| ≤ 1.
φ_θ is 1-periodic. With F_e(N) := ∏_{i<w_e} f(digit_i N), e(θΣ(n)) = F₂(n²)F₃(n³), so by C10 Lemma 2.1, exactly as
in C10 §2.2,

  χ(θ) = Σ_{h₂<b^{w₂}}Σ_{h₃<b^{w₃}} F̂₂(h₂)F̂₃(h₃)Z(h),  F̂_e(h_e) = ∏_{i<w_e} φ_θ(bⁱα_e),  α_e = h_e/b^{w_e}.

**The model.** D := 705, edge positions 𝓔_e := [0, D) ∪ [w_e − D, w_e), middle positions 𝓜_e := [D, w_e − D) (as
C10 §2.3); E := #𝓔₂ + #𝓔₃ = 4D = 2820; M′ := #𝓜₂ + #𝓜₃ = b − E (even). Σ^edge(n) := Σ_eΣ_{i∈𝓔_e} digit_i(n^e)
∈ [0, E(b−1)]. On A_b × {0,…,b−1}^{M′} with the uniform measure, Σ_mod(n, ε) := Σ^edge(n) + Y(ε), Y := Σ_l ε_l.
Y is independent of n and has law U_{M′}; E e(θε_l) = μ(θ). Hence

  χ_mod(θ) := E e(θΣ_mod) = μ^{M′}·E_n e(θΣ^edge(n)) = Σ_h F̂₂^m(h₂)F̂₃^m(h₃)Z(h),
  F̂_e^m(h_e) := ∏_{i∈𝓔_e}φ_θ(bⁱα_e)·∏_{i∈𝓜_e}μφ₁(bⁱα_e),

by C10 Lemma 2.1 applied to F_e^m(N) := ∏_{i∈𝓔_e}f(digit_i N)·∏_{i∈𝓜_e}μ (the constant local function μ has transform
μφ₁), since μ^{M′}e(θΣ^edge(n)) = F₂^m(n²)F₃^m(n³). Σ_mod is integer-valued but **not** on (b − 1)ℤ, and χ_mod is not
1/(b−1)-periodic: the model is compared with χ on W only (§7), and the rest of the circle is handled in §8.1.

## 3. Local factors

Write m(a) := min(a, b − 1 − a) for a ∈ {0,…,b−1}, and

  g′(a) := 1 if m(a) ≤ 1,  g′(a) := 1/(2(m(a) − 1)) if m(a) ≥ 2;   G′ := Σ_{a<b} g′(a).

**Lemma 3.1′ (envelope).** Let b ≥ 8 and θ ∈ W. If t ∈ [a/b, (a+1)/b) (mod 1) then |φ_θ(t)| ≤ g′(a) and
|μφ₁(t)| ≤ g′(a). G′ = 4 + H_{b/2−2} and 1 ≤ G′ ≤ ln b + 4.307 ≤ G_b. Consequently |F̂_e(h)|, |F̂_e^m(h)| ≤
Γ′_e(h) := ∏_{j=1}^{w_e} g′(a_j(h)) (a_j(h) the fractional digits of α_e, C10 §2).

*Proof.* |φ₁| ≤ 1, and |φ₁(u)| ≤ 1/(2b‖u‖) since |sin πbu| ≤ 1 and |sin πu| ≥ 2‖u‖. By the proof of C10 Lemma 3.1,
‖t‖ ≥ m(a)/b. As |θ| ≤ 1/(2(b−1)) ≤ 1/b, ‖t − θ‖ ≥ ‖t‖ − |θ| ≥ (m(a) − 1)/b. So for m(a) ≥ 2,
|φ_θ(t)| = |φ₁(t − θ)| ≤ 1/(2(m(a) − 1)) and |μφ₁(t)| ≤ |φ₁(t)| ≤ 1/(2m(a)) ≤ 1/(2(m(a) − 1)); for m(a) ≤ 1 the
bound 1 holds. Each value j ∈ {0,…,b/2 − 1} of m(a) is taken twice, so
G′ = 2(1 + 1 + Σ_{j=2}^{b/2−1} 1/(2(j−1))) = 4 + H_{b/2−2} ≤ 5 + ln(b/2) ≤ ln b + 4.307 (H_n ≤ 1 + ln n), and
ln b + 4.307 ≤ 2 ln b + 4 = G_b as ln b ≥ 0.307. G′ ≥ g′(0) = 1. The last claim: the factor at position i has its
argument in [a_{i+1}/b, (a_{i+1}+1)/b) (C10 §2). ∎
(`check.py` §3: b = 64, 128, 256, θ ∈ {±1/(2(b−1)), 0, random}, 41 points per cell including both cell ends; G′ exact.)

(The shift costs nothing because C10's φ had the bound 1/(b‖t‖) from its two half-sums, whereas here both φ_θ and
μφ₁ have 1/(2b‖·‖); the window |θ| ≤ 1/(2(b−1)) < 1/b moves the envelope by less than one cell.)

**Lemma 3.2′ (ρ).** Let b ≥ 64, ρ = 0.96. If ‖t − θ‖ ≥ 1/(3b) then |φ_θ(t)| ≤ ρ; if ‖t‖ ≥ 1/(3b) then |μφ₁(t)| ≤ ρ;
if ‖θ‖ ≥ 1/(3b) then |μ(θ)| ≤ ρ.

*Proof.* φ_θ(t) = φ₁(t − θ), |μφ₁(t)| ≤ |φ₁(t)|, μ(θ) = φ₁(−θ); apply C10 Lemma 3.2 with θ_C10 = 0 (§1). ∎

**Lemma 3.3′ (Lipschitz).** For real t: |φ_θ(t) − μ| ≤ πb|t|, |μφ₁(t) − μ| ≤ πb|t|; hence
|φ_θ(t) − μφ₁(t)| ≤ 2πb‖t‖.

*Proof.* C10 Lemma 3.3's proof, which uses only |f| ≤ 1 and φ(0) = μ: φ_θ(t) − φ_θ(0) = (1/b)Σ_d f(d)(e(−dt) − 1),
|e(−dt) − 1| ≤ 2πd|t|, Σ_{d<b} d < b²/2; likewise μφ₁ (μφ₁(0) = μ). Both are 1-periodic, so the last bound follows
with the representative of t in [−1/2, 1/2]. ∎ (`check.py` §3: 2000 random (θ, t).)

## 5. Arc mass

**Lemma 5.1′.** C10 Lemma 5.1, (a) and (b), holds with g replaced by g′ and G by G′.

*Proof.* C10's proof uses g only through 0 ≤ g ≤ 1 and Σ_a g(a) = G ≥ 1 (the count "≤ 4 strings per prefix" does
not involve g); g′ has both properties (Lemma 3.1′). (This is `../C10J/PROOF.md` Lemma 5.1′'s observation.) ∎

Since 1 ≤ G′ ≤ G_b and all exponents below are ≥ 0, every bound 4G′^{p+s} is ≤ 4G_b^{p+s}.

## 6. Non-dyadic rationals: the threshold τ

**Lemma 6.2′.** Let b = 2ᵏ, K ≥ 1, r rational, non-dyadic, with denominator ≤ b^K, and 0 < τ ≤ 1/(b + 1). Among any
K + 1 consecutive integers i ≥ K there is one with ‖bⁱr‖ ≥ τ. In particular this holds with τ = 0.84/b for b ≥ 8
(0.84(b + 1) ≤ b ⟺ b ≥ 5.25).

*Proof.* By C10 Lemma 6.2(b), ‖bⁱr‖ ≥ b^{−K} for i ≥ K. Suppose ‖bʲr‖ < τ, bʲr = m + y, m ∈ ℤ, |y| = ‖bʲr‖ < τ. Then
b^{j+1}r = bm + by with b|y| < bτ ≤ b/(b+1) < 1. If b|y| ≤ 1/2, ‖b^{j+1}r‖ = b‖bʲr‖. If 1/2 < b|y| < bτ,
‖b^{j+1}r‖ = 1 − b|y| > 1 − bτ ≥ τ (as τ ≤ 1/(b+1)). So if ‖bʲr‖ < τ and ‖b^{j+1}r‖ < τ then ‖b^{j+1}r‖ = b‖bʲr‖. If
i, …, i + K all had ‖·‖ < τ, then ‖b^{i+K}r‖ = b^K‖bⁱr‖ ≥ 1, impossible. ∎
(`check.py` §6: every non-dyadic r with denominator ≤ b^K for (b, K) = (8,1), (8,2), (16,1), (16,2), (4,3), with
τ = 1/(b + 1).) *Sharpness:* r = 1/(b + 1) is non-dyadic and ‖bⁱr‖ = 1/(b + 1) for every i (b ≡ −1 mod b + 1), so no
τ > 1/(b + 1) works; C10's 1/(2b) is not enough here (§7.2′), 0.84/b is.

## 7. The comparison χ − χ_mod on the window

From now on k ≥ 720 and 4 ∤ k, with C10's D = 705, K₁ = 238, K₂ = 701, and θ ∈ W. Δ(h) := F̂₂F̂₃ − F̂₂^mF̂₃^m, so
χ − χ_mod = Σ_hΔ(h)Z(h), and |Δ(h)| ≤ 2Γ′₂(h₂)Γ′₃(h₃) (Lemma 3.1′).

**7.1′ Small sums.** Exactly C10 §7.1 with Γ′ for Γ and Lemma 5.1′(b) for 5.1(b): with T_j := b³2^j and
𝓗_j := {h : 1/T_{j+1} ≤ |Z(h)| < 1/T_j}, 𝓗_j ⊂ 𝒜₂(T_{j+1}) × 𝒜₃(T_{j+1}) (C10 Lemma 6.1) and

  Σ_{h∈𝓗_j}|Δ(h)Z(h)| ≤ (2/T_j)(4G_b^{p+s})² ≤ 32G_b²⁸T_{j+1}^{κ}/T_j,  κ := 776 ln G_b/ln b.

Under (B2) (κ ≤ 1/3; C10 §9) the sum over j is ≤ 174G_b²⁸b^{−2} =: E_small (C10's computation verbatim).

**7.2′ Large sums.** 𝓗_big := {h : |Z(h)| ≥ b^{−3}}. For h ∈ 𝓗_big, C10 Lemma 6.1 (T = b³) gives for each e a
rational r_e of denominator ≤ b^{K₁} with ‖α_e − r_e‖ ≤ b^{K₂−w_e}. Fix e and drop it. F̂ and F̂^m share the edge
product, of modulus ≤ Γ′^edge(h) := ∏_{i∈𝓔}g′(a_{i+1}(h)) (Lemma 3.1′); all middle factors have modulus ≤ 1. With
N_ρ := ⌊(2L − 1 − 2D)/(K₁ + 1)⌋ and η := max(2πb^{−3}, 2ρ^{N_ρ}) (C10's), claim: |F̂ − F̂^m| ≤ ηΓ′^edge.

For i ∈ 𝓜, D ≤ i ≤ w − D − 1, so ‖bⁱ(α − r)‖ ≤ bⁱ‖α − r‖ ≤ b^{K₂−D−1} = b^{−5}.

*Dyadic r.* bⁱr ∈ ℤ for i ≥ D ≥ K₁ (C10 Lemma 6.2(a)), so ‖bⁱα‖ ≤ b^{−5}, and by Lemma 3.3′
|φ_θ(bⁱα) − μφ₁(bⁱα)| ≤ 2πb^{−4}; telescoping over #𝓜 ≤ b factors, the middle products differ by ≤ 2πb^{−3}.

*Non-dyadic r.* By Lemma 6.2′ (K = K₁, τ = 0.84/b), every K₁ + 1 consecutive indices of 𝓜 (all ≥ K₁) contain an i
with ‖bⁱr‖ ≥ 0.84/b. For it, ‖bⁱα‖ ≥ 0.84/b − b^{−5} ≥ 1/(3b), and

  ‖bⁱα − θ‖ ≥ ‖bⁱr‖ − ‖bⁱ(α − r)‖ − |θ| ≥ 0.84/b − b^{−5} − 1/(2(b − 1)) ≥ 1/(3b).                     (τ)

(τ) is equivalent to 0.84 − b^{−4} − b/(2(b−1)) ≥ 1/3; the left side increases with b; at b = 128 it is
0.84 − 3.7·10^{−9} − 0.503937 = 0.336063 ≥ 0.333334, so (τ) holds for every b ≥ 128 (at b = 64 it fails:
0.332063). With C10's threshold 1/(2b) in place of 0.84/b, (τ) would read 1/(2b) − 1/(2(b−1)) − b^{−5} ≥ 1/(3b),
false: that is why Lemma 6.2′ is needed. By Lemma 3.2′ both middle factors at i, φ_θ(bⁱα) and μφ₁(bⁱα), have modulus
≤ ρ. 𝓜 contains ≥ ⌊#𝓜/(K₁ + 1)⌋ ≥ N_ρ disjoint such blocks (#𝓜 ≥ w₂ − 2D ≥ 2L − 1 − 2D), so each middle
product has modulus ≤ ρ^{N_ρ} and they differ by ≤ 2ρ^{N_ρ}.

Hence |Δ(h)| ≤ 2ηΓ′₂^edge(h₂)Γ′₃^edge(h₃) on 𝓗_big ⊂ 𝒜₂(b³) × 𝒜₃(b³). Γ′^edge satisfies the hypothesis of
Lemma 5.1′(a) (p ≤ 477 ≤ D, s ≤ 702 ≤ D, p + s ≤ w_e, g′ ≤ 1: the prefix digits a₁..a_p belong to positions
0..p−1 ⊂ [0, D), the suffix digits to positions in [w − D, w)). With |Z| ≤ 1:

  Σ_{h∈𝓗_big}|Δ(h)Z(h)| ≤ 2η(4G_b^{477+702})² = 32ηG_b²³⁵⁸ =: E_big.

**Proposition 7.3′.** For k ≥ 720, 4 ∤ k and (B2): sup_{θ∈W}|χ(θ) − χ_mod(θ)| ≤ E_tot := E_small + E_big. (Every h
with Z(h) ≠ 0 is in 𝓗_big or in one 𝓗_j; every bound is uniform in θ ∈ W.) For k ≥ 36369, η = 2πb^{−3} and
G_b ≤ b^{1/2328} (C10 §9), so E_tot ≤ 174b^{−2+28/2328} + 64πb^{−3+2358/2328} ≤ (174 + 201.1)b^{−1.987} ≤ 376b^{−1.987}
(−2 + 28/2328 = −1.98797, −3 + 2358/2328 = −1.98711). ∎ This is (i).

## 8. Inversion

**8.1 From the window to the circle.** For s ∈ (b − 1)ℤ:

  |P(Σ = s) − (b − 1)·P(Σ_mod = s)| ≤ E_tot + (b − 1)ρ^{M′}.                                         (8.1)

*Proof.* Σ_mod is integer-valued, so P(Σ_mod = s) = ∫_{−1/2}^{1/2}χ_mod(θ)e(−θs)dθ. With (2.1),
P(Σ = s) − (b−1)P(Σ_mod = s) = (b−1)∫_W(χ − χ_mod)e(−θs)dθ − (b−1)∫_{[−1/2,1/2]∖W}χ_mod(θ)e(−θs)dθ. The first term
is ≤ (b−1)|W|·E_tot = E_tot (Proposition 7.3′). On [−1/2, 1/2] ∖ W, ‖θ‖ = |θ| > 1/(2(b−1)) > 1/(3b), so
|χ_mod(θ)| ≤ |μ(θ)|^{M′} ≤ ρ^{M′} (Lemma 3.2′), and the second term is ≤ (b−1)ρ^{M′}. ∎

**Lemma U (uniform digit sums, explicit local limit theorem).** Let b ≥ 64 be an integer, N ≥ 4 even, and
D(θ) := sin(πbθ)/(b sin πθ). For every integer y,

  |σ_N√(2π)·U_N(c_N + y) − e^{−y²/(2σ_N²)}| ≤ ε_U(N, b) := 0.2001/N + (2 + 0.7237·b√N)·e^{−0.4111N}.

If moreover N ≥ 64 and b ≤ 2N, then ε_U(N, b) ≤ 0.21/N.

*Proof.* (a) *Fourier.* For a digit d uniform on {0,…,b−1}, E e(θ(d − (b−1)/2)) = D(θ) (geometric sum), real and even.
Let Y be the sum of the N digits. N is even, so c_N ∈ ℤ and Y − c_N is integer-valued; its characteristic function
E e(θ(Y − c_N)) = D(θ)^N (independence) is therefore 1-periodic, real and even. Fourier inversion on ℤ: U_N(c_N + y) = ∫_{−1/2}^{1/2}D(θ)^N e(−θy)dθ = ∫_{−1/2}^{1/2}D(θ)^N cos(2πθy)dθ =: I(y).
Put a := π²N(b² − 1)/6 = 2π²σ_N². Then Γ(y) := ∫_ℝ e^{−aθ²}cos(2πθy)dθ = √(π/a)·e^{−π²y²/a} and
√(π/a) = 1/(σ_N√(2π)), π²y²/a = y²/(2σ_N²). So the claim is σ_N√(2π)|I(y) − Γ(y)| ≤ ε_U. With θ₀ := 1/(2b),

  |I(y) − Γ(y)| ≤ T₁ + T₂ + T₃,  T₁ := ∫_{|θ|≤θ₀}|D^N − e^{−aθ²}|,  T₂ := ∫_{θ₀<|θ|≤1/2}|D|^N,  T₃ := ∫_{|θ|>θ₀}e^{−aθ²}.

(b) *D near 0.* For |z| < 1, log(sin πz/(πz)) = Σ_{n≥1} log(1 − z²/n²) = −Σ_{j≥1} ζ(2j)z^{2j}/j (product formula for
sine; absolute convergence allows the interchange). D(θ) = [sin(πbθ)/(πbθ)]/[sin(πθ)/(πθ)], so for 0 < |θ| < 1/b
(D > 0 there, every factor of the product being positive), with x := b|θ|,

  log D(θ) = −Σ_{j≥1} ζ(2j)(b^{2j} − 1)θ^{2j}/j.

Every term is ≤ 0, so **log D(θ) ≤ −ζ(2)(b² − 1)θ²**, i.e. D^N ≤ e^{−aθ²} (Nζ(2)(b²−1) = a). For j ≥ 2,
ζ(2j) ≤ ζ(4), 1/j ≤ 1/2 and (b^{2j} − 1)θ^{2j} ≤ x^{2j}; so for x ≤ 1/2,
Σ_{j≥2} ≤ (ζ(4)/2)x⁴/(1 − x²) ≤ (2ζ(4)/3)x⁴ =: c₄x⁴ and **log D(θ) ≥ −ζ(2)(b² − 1)θ² − c₄x⁴**. (Both checked at
the extreme x → 1 resp. x = 1/2 in `check.py` §8 for b = 64, 65, 128, 1024, 2²⁰.)

(c) *T₁.* On |θ| ≤ θ₀ (x ≤ 1/2): 0 ≤ e^{−aθ²} − D^N ≤ e^{−aθ²}(1 − e^{−c₄Nx⁴}) ≤ e^{−aθ²}c₄Nb⁴θ⁴. Hence
T₁ ≤ c₄Nb⁴∫_ℝθ⁴e^{−aθ²}dθ = c₄Nb⁴·(3/4)√π·a^{−5/2}, and σ_N√(2π)T₁ = √(a/π)T₁ ≤ (3/4)c₄Nb⁴/a² =
(2ζ(4)/3)·27b⁴/(π⁴N(b² − 1)²) = (1/5)·(b²/(b² − 1))²/N ≤ 0.2001/N (ζ(4) = π⁴/90; b ≥ 64 gives
(b²/(b²−1))² ≤ (4096/4095)², and 0.2·(4096/4095)² = 0.200098).

(d) *T₂.* On θ₀ ≤ |θ| < 1/b, 0 ≤ D ≤ exp(−ζ(2)(b² − 1)θ₀²) = exp(−π²(1 − b^{−2})/24) ≤ e^{−0.4111}
(π²(1 − 1/4096)/24 = 0.411134). On 1/b ≤ |θ| ≤ 1/2, |D| ≤ 1/(2b|θ|) ≤ 1/2 < e^{−0.4111} (|sin πθ| ≥ 2|θ|). So
T₂ ≤ e^{−0.4111N} (total length < 1), and σ_N√(2π) = √(πN(b² − 1)/6) ≤ 0.7237·b√N gives
σ_N√(2π)T₂ ≤ 0.7237·b√N·e^{−0.4111N}.

(e) *T₃.* T₃ = 2∫_{θ₀}^∞e^{−aθ²}dθ ≤ 2∫_{θ₀}^∞(θ/θ₀)e^{−aθ²}dθ = e^{−aθ₀²}/(aθ₀), so σ_N√(2π)T₃ ≤
e^{−aθ₀²}/(√π·√(aθ₀²)). aθ₀² = π²N(b² − 1)/(24b²) ≥ 0.4111N ≥ 1.64 (N ≥ 4), so this is ≤ e^{−0.4111N}.

Adding: σ_N√(2π)|I − Γ| ≤ 0.2001/N + (1 + 0.7237b√N)e^{−0.4111N} ≤ ε_U. For the last claim, with b ≤ 2N,
N(2 + 0.7237b√N)e^{−0.4111N} ≤ N(2 + 1.4474N^{3/2})e^{−0.4111N}, whose logarithmic derivative is
≤ 1/N + 1.5/N − 0.4111 < 0 for N ≥ 64, and whose value at N = 64 is 1.8·10^{−7} ≤ 0.0099; so ε_U ≤ (0.2001 + 0.0099)/N. ∎
(`check.py` §8: the lemma for every y against exact distributions, b = 64 (N = 4…128), 128, 256, 100; observed
N·max_y|…| = 0.140–0.151, against 0.2001 + exponentially small terms; for large b the constant tends to 3/20 = 0.15; at fixed b it is
3(b² + 1)/(20(b² − 1)).)

**8.2 The centre value.** Lemma U with N = b, y = 0 (b ≥ 64 even, b ≤ 2N): (b − 1)U_b(c_b) =
(b − 1)/(σ_b√(2π))·(1 + r), |r| ≤ 0.21/b, and (b − 1)/(σ_b√(2π)) = √(6(b−1)/(πb(b+1))) = √(6/(πb))·√((b−1)/(b+1)),
with 1 − 1/b ≤ √((b−1)/(b+1)) ≤ 1 ((b−1)/(b+1) ≥ (1 − 1/b)² ⟺ b² ≥ (b − 1)(b + 1)). This is the two-sided estimate of the
theorem. (`check.py` §8: exact values for b = 64…1024, e.g. 0.9821839 ∈ [0.9811450, 1.0032812] at b = 64.)

**8.3 Lemma (edge average).** Let N := M′ = b − E, X := E(b−1)/2, s ∈ ℤ, y₀ := s − c_b, and let ω be any probability
on {0, 1, …, E(b−1)}. Put g₀ := e^{−y₀²/(2σ_N²)}, u := y₀²/(2σ_N²), ν₋ := (2|y₀|X + X²)/(2σ_N²),
ν₊ := |y₀|X/σ_N², ε := ε_U(N, b). Then

  σ_N√(2π)·Σ_v ω(v)U_N(s − v) ∈ [g₀e^{−ν₋} − ε, g₀e^{ν₊} + ε].

*Proof.* c_b − c_N = E(b−1)/2 = X, so s − v = c_N + y with y := y₀ + X − v, |y − y₀| ≤ X. Then
y² ≤ y₀² + 2|y₀|X + X² and y² ≥ y₀² − 2|y₀|X (if |y₀| ≥ X, y² ≥ (|y₀| − X)²; otherwise y₀² − 2|y₀|X ≤ 0 ≤ y²); so
e^{−y²/(2σ_N²)} ∈ [g₀e^{−ν₋}, g₀e^{ν₊}]. Apply Lemma U to each term (N = b − 2820 ≥ 4 even) and average. ∎

Both P(Σ_mod = s) = Σ_v P(Σ^edge = v)U_N(s − v) (independence in §2) and U_b(s) = Σ_v U_E(v)U_N(s − v) (b digits =
E + N digits) are of this form. If L := g₀e^{−ν₋} − ε > 0 and H := g₀e^{ν₊} + ε, both lie in [L, H]/(σ_N√(2π)),
and R := P(Σ_mod = s)/U_b(s) satisfies R − 1 ≤ H/L − 1 = (H − L)/L and 1 − R ≤ 1 − L/H = (H − L)/H ≤ (H − L)/L, so

  |R − 1| ≤ (e^{ν₊} − e^{−ν₋} + 2εe^{u}) / (e^{−ν₋} − εe^{u})   (when the denominator is > 0).          (8.3)

(`check.py` §8: (8.3) at the extreme points P = L, U = H and P = H, U = L of 20000 random parameter sets; ratio 1.000000.)

**8.4 Assembly.** For s ∈ (b − 1)ℤ, by (8.1),
P(Σ = s)/((b−1)U_b(s)) = R + err/((b−1)U_b(s)) with |err| ≤ E_tot + (b−1)ρ^{M′}, so

  |P(Σ = s)/((b−1)U_b(s)) − 1| ≤ |R − 1| + (E_tot + bρ^{M′})·σ_b√(2π)/((b − 1)(e^{−y₀²/(2σ_b²)} − ε_U(b, b))),   (8.4)

using Lemma U with N = b for the lower bound on U_b(s) (when e^{−y₀²/(2σ_b²)} > ε_U(b, b)), and (8.3) for |R − 1|.
(8.4) with (8.3) is the fully explicit form of (ii). σ_b√(2π)/(b − 1) = √(πb(b+1)/(6(b−1))).

**8.5 Proof of Theorem S (centre).** Let k ≥ 36369, 4 ∤ k, s = c_b: y₀ = 0, g₀ = 1, u = ν₊ = 0,
ν₋ = λ := X²/(2σ_N²) = 3E²(b−1)/(2N(b+1)) ≤ 1.5E²/N = 11,928,600/N. b ≥ 2^{36369} > 10^{10948}, so
N = b − 2820 ≥ b/2 ≥ 64 (b ≤ 2N) and ε = ε_U(N, b) ≤ 0.21/N. By (8.3), as 1 − e^{−λ} ≤ λ and e^{−λ} ≥ 1 − λ,

  |R − 1| ≤ (λ + 2ε)/(1 − λ − ε) ≤ (11,928,601/N)/(1 − 10^{−10940}) ≤ 1.1929·10⁷/b

(N/b ≥ 1 − 10^{−10944}). In (8.4), ε_U(b, b) ≤ 0.21/b, σ_b√(2π)/(b−1) ≤ 0.7237·√b·√((b+1)/(b−1)) ≤ 0.7238√b,
E_tot ≤ 376b^{−1.987} (Proposition 7.3′), and bρ^{M′} ≤ b·0.96^{b/2} ≤ b^{−2} (0.0408·b/2 ≥ 3 ln b). So the second
term is ≤ 0.7238·(376 + b^{−0.013})·b^{0.5−1.987}/(1 − 0.21/b) ≤ 274b^{−1.487}, and the total is
≤ 1.1929·10⁷/b + 274b^{−1.487} ≤ 1.2·10⁷/b (274b^{−0.487} < 10^{−5000}). With 8.2,
P(Σ = c_b)/√(6/(πb)) ∈ [(1 − 1.2·10⁷/b)(1 − 1/b)(1 − 0.21/b), (1 + 1.2·10⁷/b)(1 + 0.21/b)] ⊂ [1 − 1.21·10⁷/b,
1 + 1.21·10⁷/b]. ∎

**8.6 Proof of (ii).** Let 0 ≤ C ≤ √(ln b)/5, |y₀| ≤ Cb^{3/2}. Write δ := 10^{−10940}; σ_N² = N(b² − 1)/12 ≥
b³(1 − δ)/12 and X ≤ Eb/2.
- u ≤ 6C²b³/(b³(1 − δ)) ≤ 6.01C² ≤ (6.01/25)ln b ≤ 0.2404 ln b, so e^u ≤ b^{0.2404}; also y₀²/(2σ_b²) ≤ u.
- ν₊ ≤ CE b^{5/2}·6/(b³(1 − δ)) ≤ 16921C/√b; ν₋ ≤ ν₊ + E²b²/4·6/(b³(1 − δ)) ≤ 16921C/√b + 1.193·10⁷/b
  (6E = 16920). Since C ≤ √(ln b)/5, ν₋ ≤ 10^{−5000}.
- e^{ν₊} − e^{−ν₋} = (e^{ν₊} − 1) + (1 − e^{−ν₋}) ≤ ν₊e^{ν₊} + ν₋ ≤ 1.0001(ν₊ + ν₋) ≤ 1.0001(33842C/√b + 1.193·10⁷/b);
  2εe^u ≤ 0.42b^{0.2404}/N ≤ 0.43b^{−0.7596}; the denominator of (8.3) is ≥ 1 − ν₋ − 0.22b^{−0.7596} ≥ 1 − 10^{−5000}.
  So |R − 1| ≤ 33850C/√b + 2b^{−0.75}.
- In (8.4): e^{−y₀²/(2σ_b²)} − ε_U(b, b) ≥ b^{−0.2404} − 0.21/b ≥ 0.99b^{−0.2404}, so the second term is
  ≤ 377b^{−1.987}·0.7238√b/(0.99b^{−0.2404}) ≤ 276b^{−1.246}.
Total ≤ 33850C/√b + 2b^{−0.75} + 276b^{−1.246} ≤ 3.4·10⁴(C + 1)/√b. The formula for (b − 1)U_b(s) is Lemma U with
N = b and 8.2's identity for (b − 1)/(σ_b√(2π)). ∎

## 9. The constants, and what was chosen

Conditions used: C10's (B1) k ≥ 720, 4 ∤ k, and (B2) G_b ≤ b^{1/2328}, which holds for every k ≥ 36369 (C10 §9);
b ≥ 128 for (τ); N = b − 2820 ≥ 64, b ≤ 2N, b ≥ 64 for Lemma U; η = 2πb^{−3} (C10 §9). All hold for k ≥ 36369.
**k₀ = 36369, D = 705, K₁ = 238, K₂ = 701, T = b³ are C10's, unchanged.** Reason: the target is a relative error
o(1) against a main term of size b^{−1/2}; C10's E_tot = O(b^{−1.987}) contributes O(b^{−1.487}) relative error, far
below the edge term 1.5E²/b, so nothing is gained by retuning, and (B2), which fixes k₀, is the L¹ condition of
C10, untouched by the change of test function (G′ ≤ G_b). The only new numerical conditions, (τ) (b ≥ 128) and
Lemma U's (N ≥ 64, b ≥ 64), are far weaker. `check.py` §9 evaluates the arithmetic of §§7–8 at k = 36369.

**Small b (no claim).** The probe (`probe_*.out`) against the exact (b − 1)U_b(c_b) (`check.py` §10):
P(Σ = c_b)/((b−1)U_b(c_b)) = 0.848 ± 0.002 (b = 32), 0.922 ± 0.002 (64), 0.976 ± 0.003 (128), 1.001 ± 0.009 (512).
The deficit at small b fits an edge effect (the probe's mean of Σ − c_b is ≈ −0.8(b − 1), from the small leading
digits), which enters at relative order (mean shift)²/σ² ≍ 1/b, as the theorem's O(1/b) allows.

## 10. Remarks (iii): not proofs

**The digit sum of n³ alone.** Σ₃(n) ≡ n³ (mod b − 1), and n³ mod (b − 1) is not constant on A_b (n runs over
classes r ∈ R, r³ varies). So χ₃(θ) := E e(θΣ₃) is not 1/(b−1)-periodic, and at θ = J/(b − 1) the arc r₃ = J/(b − 1)
has every factor φ_θ(bⁱr₃) = φ₁((bⁱ − 1)J/(b − 1)) = 1 (bⁱ ≡ 1 mod b − 1): these arcs carry main terms
χ₃(J/(b−1)) ≈ E e(Jn³/(b−1)), and (τ) fails there (‖bⁱr − θ‖ = 0). The expected statement is
P(Σ₃ = s) ≈ (b − 1)·P_{n∈A_b}(n³ ≡ s mod (b − 1))·U_{w₃}(s); a proof would treat each window around J/(b − 1) like W,
with a model that carries n³ mod (b − 1), and would need the analogue of Lemma 6.2′ for rationals of denominator
2^v(b − 1) (which are b-periodic like the dyadic ones). Not attempted.

**Bases that are not powers of two.** The places that use b = 2ᵏ: Lemma 6.2 (dyadic = denominator dividing a power of
b; for general b, a b-smooth denominator q₁ ≤ b^K divides bⁱ only for i ≥ K log₂ b, so K₁ and D grow like log b;
E² ≍ (log b)² is still o(b)); the parity of M′ (b even; for odd b one can take E odd); Lemma 1.1 (b mod 5 ≠ 1). Lemma
U and §8 are stated for any b ≥ 64. Unchecked beyond this.

## Appendix: what is cited

C10 Lemmas 1.1, 1.2, 2.1, 3.2 (θ_C10 = 0), §4, 6.1, 6.2(a) and the first half of 6.2(b), the head of §7, the
telescoping inequality and the §9 facts, all unchanged (§1). Standard facts: the product formula for sin, the series
of log(sin πz/(πz)) in ζ(2j), ζ(4) = π⁴/90, the Gaussian integrals ∫e^{−aθ²}cos(2πθy)dθ = √(π/a)e^{−π²y²/a} and
∫θ⁴e^{−aθ²}dθ = (3/4)√π a^{−5/2}, H_n ≤ 1 + ln n, Fourier inversion on ℤ. Nothing else.
