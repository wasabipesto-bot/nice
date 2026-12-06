# Theorem J: exact balance among 2ʲ blocks of the alphabet

Written 2026-12-06 (started 05:58 UTC). Extends `../C10/PROOF.md` (cited as **C10**, by lemma number) from j = 1 to
every j ≥ 1, uniformly in j up to j ≈ k/2328. Machine checks: `check.py` (run
`nice -n 19 python3 -I -u check.py`, output `check_out.txt`, exit 0). Weak points: `NOTES.md`.

**Revision of 2026-12-06 06:10 UTC** (the director, after the outside referee and the independent checker; the prover's text is
`PROOF-v1.md`): Lemma 8.1′'s logarithm inequality stated correctly (y − y² ≤ log(1 + y); the bound is unchanged); the
constant 1.25331 corrected to 1.25332 (three places; 220 unchanged); the remark after Lemma 3.2′, the last sentence
of §9's range paragraph, the sentence on j = 1 and the justification of λ ≤ 1/2 reworded. No statement changed.

## 0. Statement

Notation of C10: b = 2ᵏ, 4 ∤ k, L, w₂ = ℓ_b(n²), w₃ = ℓ_b(n³) (constant on I_b, C10 Lemma 1.1, w₂ + w₃ = b),
A_b, Z(h), e(x) = exp(2πix), ‖·‖. For j ≥ 1 put **m := 2ʲ, B := b/m**; the *block* of a digit d ∈ {0,…,b−1} is
⌊d/B⌋ = ⌊dm/b⌋ ∈ {0,…,m−1}. For n ∈ A_b, N(n) = (N_c(n))_{c<m} counts the digits of n² (positions < w₂) and of n³
(positions < w₃) in block c; Σ_c N_c = b. For s ∈ ℤ^m_{≥0} with Σs_c = b put
P_b(s) := b!/(∏_c s_c!)·m^{−b} (multinomial point probability) and M_j(b) := P_b(B,…,B) = b!/((b/m)!^m m^b).

  Φ_j(k) := k ln 2 − 2328·ln(m(k ln 2 + 2)),   E := 932m + 32,   ε_j(b) := 2(m+2)E²/b + 220·b^{−m/6−0.4879}.

**Theorem J.** Let j ≥ 1, b = 2ᵏ, 4 ∤ k, and Φ_j(k) ≥ 0. Then

  |P_{n∈A_b}(N(n) = (B,…,B)) / M_j(b) − 1| ≤ ε_j(b).

(a) Φ_j(k) ≥ 0 holds for all k ≥ k₀(j), where k₀(j) is the least k with Φ_j(k) ≥ 0, and k₀(j) ≤ 2400j + 36369;
k₀(1) = 36368 (a multiple of 4, so the least admissible k for j = 1 is 36369, exactly C10's). Equivalently, the
theorem holds for every j with **1 ≤ j ≤ k/2328 − log₂(k ln 2 + 2)**, uniformly in j (ε_j(b) ≤ 6·10⁶m³/b + 220b^{−0.81},
and m ≤ b^{1/2328}, so ε_j(b) → 0 uniformly over the admissible j as k → ∞).

(i) (the comparison) Under the same hypothesis, sup_{θ∈ℝ^m}|χ(θ) − χ_mod(θ)| ≤ E_tot := 174G²⁸b^{−2m/3} +
32ηG^{776m+24} ≤ 175·b^{−2m/3+28/2328}, where χ, χ_mod are the characteristic functions of N and of the model N_mod
(§2), G = m(ln b + 2), η = max(2πb^{−m−2}, 2(1 − 1/(6m²))^{N_ρ}) = 2πb^{−m−2}, N_ρ as in §7.2′.

(ii) (off-centre targets) Under the same hypothesis, let s ∈ ℤ^m_{≥0}, Σs_c = b, max_c|s_c − B| ≤ C√b with
C√b + E ≤ b/(4m). Then, with λ := m(C√b + E)/b and ε₁ := E(λ + λ²) + E²/b,

  |P_{n∈A_b}(N(n) = s)/P_b(s) − 1| ≤ e^{ε₁} − 1 + 220·exp(m²(C√b + 1)²/b)·b^{−m/6−0.4879}.

For fixed j and C the right side is O_j((C + 1)/√b) + O_{j,C}(b^{−m/6−0.48}) → 0.

For j = 1 the statistic and the hypothesis are C10's (N₀ = S); the error term is stated differently here. Nothing is
claimed for k < k₀(j); k₀(j) is effective and astronomically large.

## 1. What is used from C10 unchanged

- **Lemma 1.1, 1.2** (I_b, A_b, the lengths, M_r, n₁(r)): about n only; hypotheses b ≥ 64, b mod 5 ≠ 1 hold (k ≥ 4656
  by §9, 4 ∤ k).
- **Lemma 2.1** (DFT of a digit-product function): stated for arbitrary f_i : {0,…,b−1} → ℂ.
- **§4** (Lemmas 4.1–4.3, Propositions 4.4, 4.5): about Weyl sums only; no f.
- **Lemma 6.1** (transfer): hypotheses b ≥ 64, T ≥ 1, |Z(h)| ≥ 1/T; Z does not involve f. Used with T ≥ b^m ≥ 1.
- **Lemma 6.2** (dyadic / non-dyadic): about rationals only; used with K = K₁ ≥ 1.
- **The telescoping inequality** of C10 §7.2: |∏x_i − ∏y_i| ≤ Σ|x_i − y_i| for |x_i|, |y_i| ≤ 1.

Lemmas 3.1, 3.2, 3.3, 5.1 of C10 are stated for C10's particular f (resp. g); they are restated and proved below for
the new f (3.3 and 5.1 with the same proof). §§7–9 are redone with new parameters.

## 2. The vector characteristic function and the model

Fix θ = (θ₀,…,θ_{m−1}) ∈ ℝ^m and put f(d) := e(θ_{⌊d/B⌋}), μ := (1/m)Σ_c e(θ_c), φ(t) := (1/b)Σ_{d<b} f(d)e(−dt),
φ₁(t) := (1/b)Σ_{d<b}e(−dt). Each block has B elements, so φ(0) = (1/b)Σ_d f(d) = μ, |μ| ≤ 1, |f| = 1.
For e ∈ {2,3}, F_e(N) := ∏_{i<w_e} f(digit_i N). For n ∈ I_b, ∏_e F_e(n^e) = ∏ over all b digits of e(θ_{block}) =
e(θ·N(n)). By Lemma 2.1, exactly as in C10 §2.2,

  χ(θ) := E_{n∈A_b} e(θ·N(n)) = Σ_{h₂<b^{w₂}}Σ_{h₃<b^{w₃}} F̂₂(h₂)F̂₃(h₃)Z(h),  F̂_e(h_e) = ∏_{i<w_e} φ(bⁱα_e).

**The model.** D := 233m + 8 (so E = 4D). Edge positions 𝓔_e := [0, D) ∪ [w_e − D, w_e), middle positions
𝓜_e := [D, w_e − D) (2D ≤ w₂ ≤ w₃ by §9), #𝓔₂ + #𝓔₃ = E, M′ := #𝓜₂ + #𝓜₃ = b − E. N^edge(n) ∈ ℤ^m counts the
digits at edge positions by block; Σ_c N^edge_c = E. On A_b × {0,…,m−1}^{M′} with the uniform measure put
N_mod(n, ε) := N^edge(n) + Y(ε), Y_c := #{l : ε_l = c}. Then Y ~ Multinomial(M′; 1/m, …, 1/m) is independent of
N^edge, E e(θ·Y) = μ^{M′}, and

  χ_mod(θ) := E e(θ·N_mod) = μ^{M′}E_n e(θ·N^edge(n)) = Σ_h F̂₂^m(h₂)F̂₃^m(h₃)Z(h),
  F̂_e^m(h_e) = ∏_{i∈𝓔_e}φ(bⁱα_e)·∏_{i∈𝓜_e}μφ₁(bⁱα_e),

by Lemma 2.1 applied to F_e^m(N) := ∏_{i∈𝓔_e} f(digit_i N)·∏_{i∈𝓜_e} μ (the constant local function μ has
transform μφ₁), since μ^{M′}e(θ·N^edge(n)) = F₂^m(n²)F₃^m(n³). (`check.py` §2 checks e(θ·N) = F(N), the product
formula and the model transform for small b, m.)

## 3. Local factors

Write D_B(t) := Σ_{u<B} e(−ut), |D_B(t)| = |sin πBt|/|sin πt| (t ∉ ℤ), and ψ_B(t) := |D_B(t)|/B.

**Identity.** φ(t) = (1/b)Σ_{c<m} e(θ_c)e(−cBt)D_B(t). Hence **|φ(t)| ≤ (m/b)|D_B(t)| = ψ_B(t)**, with equality for
θ_c ≡ cBt (mod 1) (all block terms aligned). φ₁ is the case θ = 0, so also |μφ₁(t)| ≤ |φ₁(t)| ≤ ψ_B(t).

**Lemma 3.1′ (envelope).** Let g_j(a) := min(1, (m/2)/min(a, b−1−a)) (with (m/2)/0 := ∞) and G_j := Σ_{a<b} g_j(a).
If t ∈ [a/b, (a+1)/b) (mod 1) then |φ(t)| ≤ g_j(a) and |μφ₁(t)| ≤ g_j(a). Moreover 1 ≤ G_j ≤ m(ln b + 2) =: G.
Consequently |F̂_e(h)|, |F̂_e^m(h)| ≤ Γ_e(h) := ∏_{l=1}^{w_e} g_j(a_l(h)).

*Proof.* |φ|, |φ₁| ≤ 1. |D_B(t)| ≤ 1/|sin πt| ≤ 1/(2‖t‖), so |φ(t)| ≤ (m/b)/(2‖t‖) and |φ₁(t)| ≤ (1/b)/(2‖t‖) ≤
(m/b)/(2‖t‖). As in C10 3.1, ‖t‖ ≥ min(a, b−1−a)/b, so both are ≤ (m/2)/min(a, b−1−a). With h := m/2 (an integer,
1 ≤ h < b/2 − 1) and the symmetry a ↔ b−1−a: G_j = 2Σ_{i=0}^{b/2−1} min(1, h/i); the terms i ≤ h are 1 (h + 1 of
them), and Σ_{i=h+1}^{b/2−1} h/i ≤ h∫_h^{b/2} dx/x = h ln(b/m). So G_j ≤ 2(h + 1) + 2h ln(b/m) = m + 2 + m ln b −
m ln m ≤ m(ln b + 2), the last step because 2 ≤ m(1 + ln m) for m ≥ 2. G_j ≥ g_j(0) = 1. The last claim: by C10 §2
the factor at position i has its argument in [a_{i+1}/b, (a_{i+1}+1)/b). ∎ (For m = 2, g_j is C10's g.)

**Lemma 3.2′ (ρ_j).** Let m ≥ 2, B ≥ 8, ρ_j := 1 − 1/(6m²). If ‖t‖ ≥ 1/(3b) then ψ_B(t) ≤ ρ_j; hence |φ(t)| ≤ ρ_j
and |μφ₁(t)| ≤ ρ_j, for every θ ∈ ℝ^m.

*Proof.* ψ_B is even and 1-periodic (B ∈ ℤ); take t ∈ [1/(3b), 1/2]. (1) If t ≥ 1/B: sin πt ≥ 2t on [0, 1/2], so
ψ_B(t) ≤ 1/(2Bt) ≤ 1/2. (2) If 1/(3b) ≤ t < 1/B: put x = πt ∈ (0, π/B). Then d/dx log(sin(Bx)/sin x) =
(1/x)[Bx·cot(Bx) − x·cot x] ≤ 0, because y ↦ y cot y is decreasing on (0, π) (its derivative is
(sin y cos y − y)/sin²y < 0) and x ≤ Bx < π. So ψ_B(t) ≤ ψ_B(1/(3b)) = sin y/(B sin(y/B)) with y := π/(3m) ≤ π/6.
Using sin y ≤ y(1 − y²/6 + y⁴/120) and B sin(y/B) ≥ y(1 − y²/(6B²)):
ψ_B ≤ (1 − a)/(1 − c) with a := (y²/6)(1 − y²/20) ≥ 0.98629·π²/(54m²) ≥ 0.18026/m² and
c := y²/(6B²) ≤ π²/(54·64m²) ≤ 0.00286/m². For 0 ≤ c ≤ a < 1, (1 − a)/(1 − c) ≤ 1 − a + c (equivalent to
c(a − c) ≥ 0). So ψ_B ≤ 1 − 0.1774/m² ≤ ρ_j; and 1/2 ≤ ρ_j. The bounds for φ, μφ₁ are the Identity. ∎
(`check.py` §3.2: sup ψ_B on ‖t‖ ≥ 1/(3b) for m = 2…4096, B = 8…2²⁰; (1 − sup)m² ∈ [0.1775, 0.1828] → π²/54.)

*Remark (sharpness; why ρ_j must depend on m).* r = 1/(b + 1) is non-dyadic with ‖bⁱr‖ = 1/(b + 1) for every i
(b ≡ −1 mod b + 1), so no threshold of 1/b or more is available on non-dyadic arcs; and at t near 1/b (for example
t = 1/(b − 1), another non-dyadic rational fixed by multiplication by b) the aligned θ gives |φ(t)| = ψ_B(t) close to
1 − π²/(6m²) (`check.py`: 0.97445 for b = 1024, m = 8, above C10's 0.96). The loss is harmless:
the middle product is then ≤ ρ_j^{N_ρ} ≈ exp(−c·b/m³) (§7.2), against a target of size b^{−(m−1)/2}.
The director's worry (f constant when all θ_c agree) does not arise: the bound is uniform in θ, and a constant f only
makes |φ| smaller.

**Lemma 3.3′ (Lipschitz).** For real t, |φ(t) − μ| ≤ πb|t| and |μφ₁(t) − μ| ≤ πb|t|; hence
|φ(t) − μφ₁(t)| ≤ 2πb‖t‖.

*Proof.* C10 Lemma 3.3's proof verbatim: it uses only |f| ≤ 1 and φ(0) = μ (true here, §2):
φ(t) − φ(0) = (1/b)Σ_d f(d)(e(−dt) − 1), |e(−dt) − 1| ≤ 2πd|t|, Σ_{d<b}d < b²/2; same for μφ₁ (μφ₁(0) = μ). ∎

## 5. Arc mass with the new envelope

**Lemma 5.1′.** C10 Lemma 5.1, (a) and (b), holds with g replaced by g_j and G by G_j (𝒜, p, s as in C10 §5).

*Proof.* C10's proof uses g only through 0 ≤ g ≤ 1 (in (b), so that Γ ≤ prefix·suffix product, and the products
are ≤ 1) and Σ_a g(a) = G ≥ 1 (in summing the free digits and in the case p + s > w, Σ_hΓ(h) = G^w ≤ G^{p+s}); the
counting of "≤ 4 strings per prefix" does not involve g. g_j has the same two properties (Lemma 3.1′). Repeating it:
group h ∈ 𝒜 by its prefix π = (a₁,…,a_p); the widened arc C_π⁺ has length ≤ 2b^{−p} ≤ Q^{−2} and contains ≤ 2
rationals of denominator ≤ Q; each contributes an arc of length < b^{s−w} meeting ≤ 2 cells of length b^{s−w}; so
(a₁,…,a_{w−s}) takes ≤ 4 values given π, and Σ_{prefix π} ω ≤ 4∏_{l≤p}g_j(π_l)·G_j^s; summing over π gives 4G_j^{p+s}. ∎
(`check.py` §5: brute force for seven (b, w, Q, V, m).)

As G_j ≤ G and G ≥ 1, all bounds below are stated with G = m(ln b + 2).

## 7. The comparison χ − χ_mod

**Parameters.** T₀ := b^m; K₁ := 78m + 4; K₂ := 232m + 5; D := 233m + 8; k ≥ 721 (§9 gives k ≥ 4656). Then
- Q_{T₀} = 2²⁴⁰b^{3+78m} ≤ b^{K₁} and V_{T₀} = 2⁷¹⁹b^{4+232m} ≤ b^{K₂} (2⁷¹⁹ ≤ b);
- for T = T₀: p = ⌈log_b(2Q²)⌉ = ⌈481/k + 6 + 156m⌉ ≤ 156m + 7 and s = ⌈log_b(2V + 1)⌉ ≤ ⌈log_b(3V)⌉ ≤
  ⌈721/k + 4 + 232m⌉ ≤ 232m + 5; so p, s, K₁ ≤ D and p + s ≤ 388m + 12;
- for every T ≥ 1: p_T + s_T ≤ log_b(2⁴⁸¹b⁶T¹⁵⁶) + log_b(2⁷²¹b⁴T²³²) + 2 = 12 + 1202/k + 388 log_b T ≤ 14 + 388 log_b T;
- 2D ≤ w₂ ≤ w₃ (§9), so edge and middle sets are as in §2.
(`check.py` §7/§9 checks this arithmetic for m = 2…2³⁹ and k ∈ {721, 722, 1000, 36369}.)

Δ(h) := F̂₂F̂₃ − F̂₂^mF̂₃^m; χ − χ_mod = Σ_hΔ(h)Z(h); |Δ(h)| ≤ 2Γ₂(h₂)Γ₃(h₃) (Lemma 3.1′).

**7.1′ Small sums.** T_i := T₀2^i, 𝓗_i := {h : 1/T_{i+1} ≤ |Z(h)| < 1/T_i} (i ≥ 0). By Lemma 6.1 (T = T_{i+1}),
𝓗_i ⊂ 𝒜₂(T_{i+1}) × 𝒜₃(T_{i+1}); by Lemma 5.1′(b),

  Σ_{h∈𝓗_i}|ΔZ| ≤ (2/T_i)(4G^{14+388 log_b T_{i+1}})² = 32G²⁸T_{i+1}^κ/T_i,  κ := 776 ln G/ln b.

**(B2_j)** κ ≤ 1/3, i.e. G ≤ b^{1/2328}. Then the i-th term is ≤ 32·2^{1/3}G²⁸T_i^{−2/3} and
Σ_i ≤ 64G²⁸T₀^{−2/3}/(1 − 2^{−2/3}) ≤ **174G²⁸b^{−2m/3} =: E_small**. (As in C10, Lemma 5.1′(b) covers T so large that
p_T + s_T > w_e.)

**7.2′ Large sums.** 𝓗_big := {h : |Z(h)| ≥ 1/T₀}. For h ∈ 𝓗_big, Lemma 6.1 (T = T₀) gives for each e a rational r_e
of denominator ≤ b^{K₁} with ‖α_e − r_e‖ ≤ b^{K₂−w_e}. Fix e (drop it). F̂ and F̂^m share the edge product, of modulus
≤ Γ^edge(h) := ∏_{i∈𝓔}g_j(a_{i+1}(h)) (Lemma 3.1′); the middle products have all factors of modulus ≤ 1. Put
N_ρ := ⌊(2L − 1 − 2D)/(K₁ + 1)⌋ and η := max(2πb^{−m−2}, 2ρ_j^{N_ρ}). Claim: |F̂ − F̂^m| ≤ ηΓ^edge.

*Dyadic r.* For i ∈ 𝓜: i ≥ D ≥ K₁, so bⁱr ∈ ℤ (Lemma 6.2(a)), and i ≤ w − D − 1 gives ‖bⁱα‖ ≤ bⁱ‖α − r‖ ≤
b^{K₂−D−1} = b^{−m−4}. By Lemma 3.3′, |φ(bⁱα) − μφ₁(bⁱα)| ≤ 2πb^{−m−3}; telescoping over #𝓜 ≤ b factors, the middle
products differ by ≤ 2πb^{−m−2}.

*Non-dyadic r.* Lemma 6.2(b) with K = K₁: every K₁ + 1 consecutive indices of 𝓜 (all ≥ K₁) contain an i with
‖bⁱr‖ ≥ 1/(2b); then ‖bⁱα‖ ≥ 1/(2b) − b^{−m−4} ≥ 1/(3b), and both middle factors at i have modulus ≤ ρ_j
(Lemma 3.2′, B ≥ 8 by §9). 𝓜 contains ≥ ⌊#𝓜/(K₁+1)⌋ ≥ N_ρ disjoint such blocks (#𝓜_e ≥ w₂ − 2D ≥ 2L − 1 − 2D), so
each middle product is ≤ ρ_j^{N_ρ} and they differ by ≤ 2ρ_j^{N_ρ}.

So |Δ(h)| ≤ 2ηΓ₂^edge(h₂)Γ₃^edge(h₃) on 𝓗_big ⊂ 𝒜₂(T₀) × 𝒜₃(T₀). Γ^edge satisfies the hypothesis of Lemma 5.1′(a)
(p ≤ D, s ≤ D, p + s ≤ 2D ≤ w, g_j ≤ 1: the prefix digits a₁..a_p belong to positions 0..p−1 ⊂ [0, D), the suffix
digits to positions in [w − D, w)). With |Z| ≤ 1 and G ≥ 1:

  Σ_{h∈𝓗_big}|ΔZ| ≤ 2η(4G^{p+s})² ≤ **32ηG^{776m+24} =: E_big**.

**Proposition 7.3′.** For k ≥ 721, 4 ∤ k, B ≥ 8, 2D ≤ w₂ and (B2_j):
sup_{θ∈ℝ^m}|χ(θ) − χ_mod(θ)| ≤ E_tot := E_small + E_big. (Every h with Z(h) ≠ 0 lies in 𝓗_big or one 𝓗_i; every
bound above is uniform in θ.) ∎

## 8. Inversion and the multinomial

N and N_mod take values in ℤ^m, so for every s ∈ ℤ^m, P(N = s) = ∫_{[0,1)^m}χ(θ)e(−θ·s)dθ and likewise for N_mod;
hence **|P(N = s) − P(N_mod = s)| ≤ E_tot**. By the independence in §2, with n := M′ = b − E and
P_n(y) := n!/∏y_c!·m^{−n},

  P(N_mod = s) = Σ_v P(N^edge = v)·P_n(s − v),  v ranging over v ∈ ℤ^m_{≥0}, Σv_c = E.          (8.0)

**Lemma 8.1′ (edge shift).** Let Σs_c = b, |s_c − B| ≤ X for all c, λ := m(X + E)/b ≤ 1/2, and v ≥ 0 with Σv_c = E.
Then s_c ≥ v_c and |log(P_n(s − v)/P_b(s))| ≤ ε₁ := E(λ + λ²) + E²/b.

*Proof.* s_c ≥ B − X ≥ B − b/(2m) + E ≥ E ≥ v_c. Exactly,
P_n(s − v)/P_b(s) = (n!/b!)·m^E·∏_c s_c!/(s_c − v_c)!, and using Σ_c v_c = E,

  log(P_n(s−v)/P_b(s)) = Σ_c Σ_{i<v_c} log(m(s_c − i)/b) − Σ_{i<E} log(1 − i/b).

m(s_c − i)/b = 1 + y with y = m(s_c − B − i)/b, |y| ≤ m(X + E)/b = λ ≤ 1/2, and y − y² ≤ log(1 + y) ≤ y for
|y| ≤ 1/2 (so −λ − λ² ≤ log(1 + y) ≤ λ): the double sum (E terms) lies in [−E(λ + λ²), Eλ]. For 0 ≤ x ≤ 1/2, 0 ≤ −log(1 − x) ≤ x + x², so the
second sum lies in [0, E(E−1)/(2b) + E³/(3b²)] ⊂ [0, E²/b] (E ≤ b/2). ∎
(`check.py` §8: 5375 random cases with exact lgamma, worst |log ratio|/ε₁ = 0.82.)

**Lemma 8.2′ (size of M_j(b)).** With Robbins' bounds n! = √(2πn)(n/e)ⁿe^{r_n}, 1/(12n+1) < r_n < 1/(12n) (n ≥ 1;
H. Robbins, *A remark on Stirling's formula*, Amer. Math. Monthly 62 (1955)):

  (2π)^{−(m−1)/2}m^{m/2}b^{−(m−1)/2}e^{−m²/(12b)} ≤ M_j(b) ≤ (2π)^{−(m−1)/2}m^{m/2}b^{−(m−1)/2}e^{1/(12b)}.

*Proof.* (b/e)^b/((B/e)^{Bm}m^b) = 1 and √(2πb)/(2πB)^{m/2} = (2π)^{−(m−1)/2}m^{m/2}b^{−(m−1)/2}; the factors
e^{r_b}/e^{m·r_B} lie in [e^{−m/(12B)}, e^{1/(12b)}] and m/(12B) = m²/(12b). ∎
Also (2π)^{(m−1)/2}m^{−m/2} = (2π/m)^{m/2}/√(2π) ≤ 1.25332 for m = 2ʲ (maximal at m = 2, where it is √(π/2) = 1.2533141…; `check.py`).

**Lemma 8.3′ (off-centre).** If Σs_c = b and |x_c| ≤ B/2 for x_c := s_c − B, then
P_b(s) ≥ M_j(b)·exp(−Σ_c(|x_c| + 1)²/B).

*Proof.* P_b(s)/M_j(b) = ∏_c B!/s_c!. For x ≥ 0: B!/(B + x)! = B^{−x}∏_{i=1}^{x}(1 + i/B)^{−1} ≥
B^{−x}e^{−x(x+1)/(2B)}. For x = −u < 0: B!/(B − u)! = B^u∏_{i<u}(1 − i/B) ≥ B^u e^{−Σ_{i<u}(i/B + i²/B²)} ≥
B^u e^{−u²/2B − u³/3B²} ≥ B^u e^{−u²/B} (u ≤ B/2). The powers of B cancel (Σx_c = 0); x(x+1)/2, u² ≤ (|x| + 1)². ∎

**Proof of Theorem J and (ii).** Let s be as in (ii) (for the theorem, s = (B,…,B), C = 0, P_b(s) = M_j(b)), and
X := C√b. By (8.0) and Lemma 8.1′ (λ ≤ 1/2: by the hypothesis of (ii), and for the theorem because λ = mE/b ≤ 1/m by m²E ≤ b), e^{−ε₁}P_b(s) ≤ P(N_mod = s) ≤ e^{ε₁}P_b(s). With §8's
inversion bound,

  |P(N = s)/P_b(s) − 1| ≤ e^{ε₁} − 1 + E_tot/P_b(s).

By Lemma 8.3′ (|x_c| ≤ C√b ≤ B/4) and Lemma 8.2′, E_tot/P_b(s) ≤ E_tot·exp(m²(C√b+1)²/b)·1.25332·
e^{m²/(12b)}·b^{(m−1)/2}. §9 gives E_tot ≤ 175b^{−2m/3+28/2328} and e^{m²/(12b)} ≤ 1.000001 (m² ≤ 10^{−6}b), so
E_tot/P_b(s) ≤ 220·exp(m²(C√b+1)²/b)·b^{(m−1)/2−2m/3+28/2328}, and (m−1)/2 − 2m/3 + 28/2328 = −m/6 − 0.48797… ≤
−m/6 − 0.4879. This is (ii). For the theorem, X = 0: λ = mE/b and, as m²E ≤ b (§9), Eλ² ≤ E²/b, so
ε₁ ≤ (m + 2)E²/b ≤ 1 and e^{ε₁} − 1 ≤ (e − 1)ε₁ ≤ 2(m + 2)E²/b; the exponential factor is exp(m²/b) ≤ 1.000001,
absorbed in 220 (175·1.25332·1.000001² < 219.4). ∎

## 9. The conditions, k₀(j), and the range of j

Conditions used: (C1) k ≥ 721, 4 ∤ k; (C2) B ≥ 8, 2D + 2 ≤ w₂, m²E ≤ b, (m+2)E² ≤ b, m² ≤ 10^{−6}b,
0.01b ≥ 466m + 18; (B2_j) G = m(k ln 2 + 2) ≤ b^{1/2328}; (B4_j) 2ρ_j^{N_ρ} ≤ 2πb^{−m−2} (so η = 2πb^{−m−2}).

**(B2_j) ⟺ Φ_j(k) ≥ 0** (take logarithms). Φ_j′(k) = ln 2·(1 − 2328/(k ln 2 + 2)) > 0 for k > 3356, and Φ_j(k) ≥ 0
forces k ln 2 ≥ 2328 ln 4, k ≥ 4656; so {k : Φ_j(k) ≥ 0} = [k₀(j), ∞) with k₀(j) ≥ 4656 (C1 holds apart from 4 ∤ k).
Solving for j: Φ_j(k) ≥ 0 ⟺ j ≤ k/2328 − log₂(k ln 2 + 2).

**k₀(j) ≤ 2400j + 36369.** ψ(j) := Φ_j(2400j + 36369) = (72j + 36369)ln 2 − 2328 ln((2400j + 36369)ln 2 + 2) is
convex in real j (a linear function minus 2328·ln of an affine one); ψ′(j) = 0 at (2400j + 36369)ln 2 + 2 = 77600,
j = 31.49…, where ψ = 26780.6 − 26211.7 > 568 > 0. Hence ψ > 0 for all j ≥ 1. (`check.py`: bisection for
j ≤ 3000; k₀(1) = 36368, k₀(2) = 38924, k₀(3) = 41464, k₀(10) = 58941, k₀(1000) = 2376077.)

**(B2_j) implies the rest.** Let X := m(k ln 2 + 2) ≥ max(m, k ln 2, 6457); (B2_j) is b ≥ X^{2328}.
- (C2): B = b/m ≥ X^{2327} ≥ 8; E ≤ 948m, so m²E, (m+2)E², 10⁶m², 100(466m + 18) are all ≤ 10⁷m³ ≤ X⁵ ≤ b;
  w₂ ≥ 2L − 1 ≥ (2b − 7)/5 ≥ 2D + 2.
- (B4_j): 0.01b ≥ 466m + 18 gives (2b−7)/5 − 2D ≥ 0.39b, and K₁ + 1 = 78m + 5 ≤ 81m, so
  N_ρ ≥ 0.39b/(81m) − 1 ≥ b/(250m). Then ρ_j^{N_ρ} ≤ exp(−N_ρ/(6m²)) ≤ exp(−b/(1500m³)) ≤ b^{−m−2} as soon as
  b/(1500m³) ≥ (m + 2)ln b, which holds since 1500m³(m + 2)k ln 2 ≤ 3000m⁴k ln 2 ≤ 3000X⁴ ≤ X⁵ ≤ b.
- E_tot: G ≤ b^{1/2328} gives G²⁸ ≤ b^{28/2328}, G^{776m+24} ≤ b^{m/3+24/2328}; so
  E_tot ≤ 174b^{−2m/3+28/2328} + 64πb^{−2m/3−2+24/2328} ≤ 175b^{−2m/3+28/2328}.
(`check.py` §9 verifies these at k = k₀(j) for every j ≤ 3000; they are monotone in k.)

**Range of j (brief item iii).** The only binding condition is (B2_j), the L¹ condition: G^{776m} ≤ b^{m/3} where
776m = 2·(p + s) − 24 comes from Q_{T₀}, V_{T₀} with T₀ = b^m, i.e. from the exponents 78 and 232 of C10's
Proposition 4.5. It gives **j ≤ k/2328 − log₂(k ln 2 + 2)** (the director's estimate k/2400 is right). The edge count
against the fluctuation needs only (m + 2)E² ≪ b, i.e. about 8ʲ·2·10⁶ ≪ b, and the non-dyadic product needs
m⁴k ≪ b; both are far weaker. Beyond j ≈ k/2328 this choice of parameters stops at the L¹ bound G^{2(p+s)}, not at ρ_j (κ ≤ 1/3 is sufficient for the
rate chosen; it is not shown to be necessary).

**Numbers.** At k = 36369 (j = 1): ε_j(b) ≈ 10^{−8989}; at k = 38925 (j = 2): ≈ 10^{−11709}; j = 10 at k = 58941:
≈ 10^{−17728} (`check.py`).

## Appendix: what is cited

C10 Lemmas 1.1, 1.2, 2.1, §4, 6.1, 6.2 and the telescoping inequality, unchanged (§1). Robbins' Stirling bounds
(Lemma 8.2′). Finite Fourier inversion on ℤ^m. Nothing else.
