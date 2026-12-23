# Q2: a direct attack on Lemma Q for cubes

*Repairs of the referee's report (`EX/REFEREE-Q2.md`) applied, 2026-12-23 15:27 UTC.*

Written 2026-12-23 15:10 UTC by agent Q2 of brief brief 2 of line EX (not published), alone. Folder `EX/q2/`. Labels as in rule 8:
**[P]** proved here, **[C]** verified by computation, **[R]** read (source, place), **[S]** a source's claim
(unchecked), **[J]** my judgement. "Standard" facts cited from memory, not re-read today, are marked [S].

## 0. Summary

1. **Proved [P, §2]: Theorem A (band equidistribution with a weight budget).** For every prime power b ≥ 8 and n
   uniform on any residue class mod b − 1 of the legal interval I_b (so also on A_b): arbitrary factors at the low
   positions (< k) and the top positions of n² and n³, Fourier-weighted factors on a cube band [a₃, A₃) and a square
   band [a₂, A₂), trivial factors elsewhere. Then E ∏φ_j = (∏_band mean φ_j)·E[low·top] + error, error ≤
   b^(−ΔL/4 + εL/2 + o(L))·∏_band W(φ_j) + 12b^(4−ρL) for each fixed ε > 0 (b^(−ΔL/4 + o(L)) only with ε = ε(b) → 0, e.g.
   ε = 2/log₂ L), with W the paper's shifted weight and Δ ≤ 1 − κ − 2ρ an explicit Weyl exponent (C2's parameters). The
   proof was re-derived step by step by the referee (`EX/REFEREE-Q2.md` §1, verdict: proved as stated).
2. **Proved [P, §3, Corollary C1]: Lemma Q in the pure case for |S| up to (1/2 − ε)L.** For every ε, K > 0 and b ≥ b₀:
   for every S ⊆ [0, L) with 2(Kb + 1)/ln(b/2) ≤ |S| ≤ (1/2 − ε)L and units c_i, |E_(A_b) ∏_(i∈S) e(c_i d_(L+i)(n³)²/b)| ≤
   e^(−Kb). Same with arbitrary factors at the low/top positions and low-weight factors in the bands (Corollary C2),
   at a smaller budget. b₀ is astronomically large: the referee's computation from the written chain gives b ≈ 10^150
   for K = 3, |S| ≤ L/4, and b ≈ 10^76 for K = 1 (`EX/q2-ref/b0.py`, `b0.out`). This corrects part of
   `EX/Q-LITERATURE.md` §0.2/§5 ("every ℓ¹ method is excluded for Lemma Q"), with the scope of §5 below: refuted for the
   pure and low-weight cases (the exponential-sum saving is a power of N, b^(−L/4), so ℓ¹ mass √b per digit is
   affordable for fewer than L/2 heavy digits); its claim about arbitrary free factors stands as a judgement about the
   ℓ¹ × uniform-sup scheme [J].
3. **Single flat position, all others free: not settled.** Proved [P, C3 as repaired]: the bound |mean ψ|·|E Π_LT| +
   12b^(4−ρL) + b^(−εL/3) holds against every product whose band factors have 𝒲/W(ψ) ≤ b^((Δ/4−ε)L), Δ ≤ 1 − κ − 2ρ, with
   arbitrary factors at low/top positions and trivial ones in the gaps. The exponent 1/4 (about L/2 arbitrary band
   factors) is reached only with no LOW and no TOP positions (Theorem A with k = 0, TOP empty). Proved [P, §4]: the
   b^(−1/2) is attained (by f ≡ 1), and relative single-digit decoupling is **false** on A_b even for a flat ψ, with
   discrepancy ≥ b^(−1/2)/2, by the exact relation ∏_(all digits of n², n³) e(a·d/(b−1)) = (−1)^(ab).
4. **Exact open sub-statements [§6]:** (O1) pure Lemma Q for (1/2 − τ′)L < |S| ≤ .98L: via this route it needs a uniform
   cubic Weyl saving b^(−θL), θ > |S|/(2L), at moduli p^σ ∈ (b^L, b^(2L)] ≈ |P|², i.e. beyond Weyl's θ = 1/4, near
   square-root cancellation; (O2) Lemma Q/H1 with arbitrary heavy factors at Θ(L) band positions: beyond the
   ℓ¹ × uniform-sup scheme of route 2 [J].
5. Failed routes, one paragraph each, in §5. Computations [C] in §7 (identities and bounds used, all at small b).

## 1. Setting

b = p^r a prime power, b ≥ 8, b mod 5 ≠ 1, L = ⌈b/5⌉. d_j(x) = ⌊x/b^j⌋ mod b. I_b = integers whose square and cube have
b digits together; it is an interval (digit counts are nondecreasing in n), I_b ⊆ [b^(L−1), b^L), |I_b| ≥ b^(L−1)/2
[from the paper's band table, §1 "The legal interval" [R]; the length bound by arithmetic per band [P]. With
b = 5L − j the real ranges of n are j = 0: [b^(L−1/3), b^L); j = 1: [b^(L−1/2), b^(L−1/3)); j = 2: [b^(L−2/3), b^(L−1/2));
j = 3: [b^(L−1), b^(L−2/3)); j = 4 (b ≡ 1 mod 5) is empty. Divided by b^(L−1) the lengths are b − b^(2/3), b^(2/3) − b^(1/2),
b^(1/2) − b^(1/3), b^(1/3) − 1, each ≥ b^(1/2) − b^(1/3) ≥ 0.83 for b ≥ 8 (increasing in b), so the integer count is
≥ 0.83·b^(L−1) − 1 ≥ b^(L−1)/2; all four cases re-derived by the referee (`EX/REFEREE-Q2.md` §1, "Transfer to A_b");
checked exactly for b ∈ {8, 9, 12, 13, 17, 24, 25} [C, §7 (5)]]. A_b = {n ∈ I_b : n²(n+1) ≡ b(b−1)/2 mod b−1} is a union of classes mod b − 1
intersected with I_b. Every statement below is proved for one class
P = {n ∈ [U, U + Y) : n ≡ r₀ mod q₀}, gcd(q₀, p) = 1, q₀ ≤ b, U + Y ≤ b^L, Y ≥ b^(L−1)/2,
and transfers to A_b because E_(A_b) is a convex combination of the class averages (the main terms below are the
same in every class, or combine linearly).

Factors: φ_j^(e) : [b] → ℂ, |φ| ≤ 1, at position j of n^e (e = 2, 3); Π(n) = ∏_(e,j) φ_j^(e)(d_j(n^e)).
For φ : [b] → ℂ: φ̂(β) = mean_(d<b) φ(d)e(−βd) (β real); mean φ = φ̂(0); F(φ) = sup_β|φ̂(β)| (H1's flatness);
w_j(φ) = sup_(0≤θ≤1)|φ̂((j+θ)/b)|, W(φ) = Σ_(j<b) w_j(φ) (the paper's shifted weight, CONDITIONAL §0).

Position classes (parameters k ≤ a_e ≤ A_e ≤ P_e): LOW = positions < k of both powers; BAND_e = [a_e, A_e);
TOP_e = [P_e, ∞); GAP_e = [k, a_e) ∪ [A_e, P_e). Π_LT = product of the LOW and TOP factors; μ = ∏_(BAND) mean φ_j;
𝒲 = ∏_(BAND) W(φ_j).

## 2. Theorem A and its proof

**Theorem A [P].** Assume φ_j^(e) ≡ 1 on GAP_e. Let X₁ ≥ 1, Q = q₀b^k, M₀ = ⌊Y/Q⌋ ≥ 1,
R = b^(2L−P₂) + b^(3L−P₃) + 1, ε ∈ (0, 1], C(ε) = (2/ε)^(2^(1/ε)). Then

  |E_(n∈P) Π(n) − μ·E_(n∈P) Π_LT(n)| ≤ E_run + (3 + a₂ ln b)(3 + a₃ ln b)·𝒲·max(σ₃, σ₂),

where E_run = 2RX₁/M₀ (and E_run = 0 if both TOP sets are empty and X₁ ≤ M₀),
σ₃ = (8C(ε)b^(2εL)(1 + A₃ ln b))^(1/4)·(3b^(3k−a₃) + 3/X₁ + b^(A₃)/X₁³)^(1/4),
σ₂ = (5(1 + A₂ ln b))^(1/2)·(2b^(2k−a₂) + 1/X₁ + b^(A₂)/X₁²)^(1/2).
If a band is empty, delete its factor (3 + a ln b) and its σ.

**Lemma 1 (Fourier transform of a band function) [P; the factorisation checked numerically, §7 (3)].** Let a ≥ 0,
w ≥ 1, B = b^(a+w), G(v) = ∏_(s<w) φ_s(v_s) on ℤ/b^w (v_s the digits of v), Γ(y) = G(⌊y/b^a⌋) on ℤ/B,
Γ̂(h) = B⁻¹Σ_y Γ(y)e(−hy/B). Then (i) Γ̂(h) = Ĝ(h mod b^w)·κ(h), κ(h) = b^(−a)Σ_(u<b^a) e(−hu/B), Γ̂(0) = ∏_s mean φ_s;
(ii) Σ_(h mod b^w)|Ĝ(h)| ≤ ∏_s W(φ_s); (iii) for each h′, Σ_(h≡h′ mod b^w)|κ(h)| ≤ 3 + a ln b; (iv) κ(h) = 0 whenever
q_h := B/gcd(h, B) satisfies 1 < q_h ≤ b^a.
*Proof.* (i) Write y = vb^a + u (v < b^w, u < b^a): hvb^a/B = hv/b^w, so the double sum factorises. (ii) The digits of
a uniform v are independent and uniform, so Ĝ(h) = ∏_s φ̂_s(hb^s/b^w). Now hb^s/b^w ≡ (h mod b^(w−s))/b^(w−s) =
(η + θ)/b with η the digit of h at place w − s − 1 and θ ∈ [0, 1). Hence |Ĝ(h)| ≤ ∏_s w_(η_(w−s−1)(h))(φ_s); h ↦ its digit
vector is a bijection, so the sum over h is at most ∏_s Σ_η w_η(φ_s) = ∏W. (iii) |Σ_(u<U′)e(uθ)| ≤ 1/(2‖θ‖), so
|κ(h)| ≤ min(1, 1/(2b^a‖h/B‖)). For h = h′ + jb^w (j < b^a), h/B = (j + θ)/b^a with θ = h′/b^w ∈ [0, 1); the b^a points j + θ
are 1-spaced on a circle of length b^a, at most two lie at distance < 1 from 0 and at most two at distance in [m, m+1)
for each m ≥ 1. So the sum is ≤ 2 + Σ_(1≤m≤b^a/2) 1/m ≤ 3 + ln(b^a). (iv) q_h is a power of p dividing B; if it divides
b^a and exceeds 1, κ(h) sums a nontrivial additive character of order q_h over b^a/q_h full periods, so it is 0;
q_h ≤ b^a with q_h | B = p^(r(a+w)) and b^a = p^(ra) forces q_h | b^a. □

**Lemma 2 (shifted weights) [P; numbers in §7 (2)].** W(1) ≤ 4 + ln b and W(φ) ≤ (4 + ln b)·Σ_h|φ̂(h/b)| ≤ (4 + ln b)√b
for |φ| ≤ 1. For φ(d) = e(cd²/b), p ∤ c: |mean φ| = b^(−1/2) for odd p, ≤ (2/b)^(1/2) for p = 2, and Σ_h|φ̂(h/b)| ≤ (2b)^(1/2),
so W(φ) ≤ (4 + ln b)(2b)^(1/2).
*Proof.* With K(x) = mean_(d<b)e(xd/b), |K(x)| ≤ min(1, 1/(2b‖x/b‖)); for j < b, t ∈ [0, 1], sup_t|K(−j−t)| ≤ 1 for
j ∈ {0, b−1} and ≤ 1/(2 min(j, b−1−j)) otherwise, so W(1) ≤ 2 + Σ_(1≤j≤b/2) 1/j ≤ 3 + ln b. For general φ,
φ̂(β) = Σ_h φ̂(h/b)K(h − bβ) and K is b-periodic, so Σ_j sup_t|φ̂((j+t)/b)| ≤ Σ_h|φ̂(h/b)|·W(1). Cauchy–Schwarz and
Parseval give Σ_h|φ̂(h/b)| ≤ √b. The Gauss-sum moduli are standard [S] (|Σ_(x mod q)e(cx²/q)| = √q for odd q, gcd(c, q) = 1;
= 0 or 2^((r+1)/2) for q = 2^r, c odd; completing the square gives |φ̂(h/b)| = b^(−1/2) for odd p) and were checked for every
prime power 5 ≤ b ≤ 150 and every unit c [C, §7 (1)]. □

**Lemma 3 (Weyl, cubic) [P; tested numerically §7 (6)].** Let f(m) = αm³ + βm² + γm + δ real, α = a′/q with
gcd(a′, q) = 1, q a power of p, q₆ = q/gcd(q, 6), J a set of X ≥ 1 consecutive integers, S = Σ_(m∈J)e(f(m)),
τ* = max_(1≤ν<X²)τ(ν). Then |S/X|⁴ ≤ 8τ*(1 + ln q₆)(1/q₆ + 3/X + q₆/X³).
*Proof.* Expanding |S|², |S|² ≤ Σ_(|h₁|<X)|T(h₁)|, T(h₁) = Σ_(m∈J∩(J−h₁))e(f(m+h₁) − f(m)). Cauchy–Schwarz: |S|⁴ ≤
2X Σ_(h₁)|T(h₁)|², and |T(h₁)|² ≤ Σ_(|h₂|<X)|Σ_m e(Δ_(h₂)Δ_(h₁)f(m))| with Δ_(h₂)Δ_(h₁)f(m) = 6αh₁h₂m + const(h₁, h₂). A
geometric sum over ≤ X consecutive m is ≤ min(X, 1/(2‖6αh₁h₂‖)). Pairs with h₁h₂ = 0 (≤ 4X of them) give ≤ 4X²; the
others give 4Σ_(1≤h₁,h₂<X) ≤ 4τ*Σ_(1≤ν<X²)min(X, 1/(2‖6αν‖)). 6α = a″/q₆ in lowest terms. Over q₆ consecutive ν the
values 6αν mod 1 run once through j/q₆, contributing ≤ X + Σ_(0<j<q₆)1/(2‖j/q₆‖) ≤ X + q₆(1 + ln q₆); there are
≤ X²/q₆ + 1 blocks. So |S|⁴ ≤ 8X³ + 8Xτ*(X²/q₆ + 1)(X + q₆(1 + ln q₆)); divide by X⁴ and use τ* ≥ 1. □

**Lemma 4 (Weyl, quadratic) [P].** f(m) = αm² + γm + δ, α = a′/q reduced, q₂ = q/gcd(q, 2): |S/X|² ≤
5(1 + ln q₂)(1/q₂ + 1/X + q₂/X²). *Proof.* |S|² ≤ X + 2Σ_(1≤h<X)min(X, 1/(2‖2αh‖)) ≤ X + 2(X/q₂ + 1)(X + q₂(1 + ln q₂)) by
the same block count; expand. □

**Lemma 5 (divisor bound) [P].** τ(ν) ≤ C(ε)ν^ε, C(ε) = (2/ε)^(2^(1/ε)), 0 < ε ≤ 1. *Proof.* τ(ν)ν^(−ε) = ∏_(p^m∥ν)(m+1)p^(−mε).
For p ≥ 2^(1/ε) each factor is ≤ (m+1)2^(−m) ≤ 1. For the fewer than 2^(1/ε) smaller primes, (m+1)p^(−mε) ≤
max_(x≥0)(x+1)2^(−xε) = 2^ε/(eε ln 2) ≤ 2/ε (maximum at x + 1 = 1/(ε ln 2)). □

**Proof of Theorem A.**
*Step 1 (LOW).* d_j(n^e) for j < k depends only on n mod b^k, so Π_LT = H(n mod b^k)·Ω(n) with Ω the TOP product. By
the Chinese remainder theorem (gcd(q₀, b) = 1) P splits into P_s = {n ∈ P : n ≡ s mod b^k} = {t_s + Qm : m in a set
of consecutive integers}, |P_s| ∈ {⌊Y/Q⌋, ⌈Y/Q⌉} ≥ M₀. With Γ the band product (a function of (n² mod B₂, n³ mod B₃),
B_e = b^(A_e)), E_P[Π] − μE_P[Π_LT] = Σ_s (|P_s|/|P|)H(s)(E_(P_s)[ΩΓ] − μE_(P_s)[Ω]); it suffices to bound each bracket.
*Step 2 (TOP).* Along P_s, ⌊n²/b^(P₂)⌋ and ⌊n³/b^(P₃)⌋ are nondecreasing and take at most b^(2L−P₂) + 1 and
b^(3L−P₃) + 1 values ((U+Y)^e − U^e ≤ b^(eL)), so m splits into at most R runs of consecutive m on which Ω is constant.
The bracket is Σ_runs (|J|/|P_s|)Ω_J(E_J Γ − μ). Runs shorter than X₁ have total length ≤ RX₁ and each term is
≤ 2|J|/|P_s|, giving E_run. (Without TOP there is one run, of length ≥ M₀ ≥ X₁.)
*Step 3 (band, Fourier).* On a run J of X ≥ X₁ consecutive m, n = t + Qm, Fourier inversion on ℤ/B₂ × ℤ/B₃ gives
E_JΓ − μ = Σ_((h₂,h₃)≠0) Γ̂(h₂, h₃)S_J(h₂, h₃), S_J = E_(m∈J)e(h₃n³/B₃ + h₂n²/B₂), Γ̂ = Γ̂₂ ⊗ Γ̂₃, Γ̂(0, 0) = μ
(Lemma 1 (i)). By Lemma 1 (ii)–(iii), Σ|Γ̂| ≤ (3 + a₂ ln b)(3 + a₃ ln b)𝒲. By Lemma 1 (iv) a nonzero term has either
h₃ ≢ 0 and q_(h₃) ≥ p·b^(a₃), or h₃ ≡ 0, h₂ ≢ 0 and q_(h₂) ≥ p·b^(a₂).
*Step 4 (Weyl).* Case h₃ ≢ 0: the m³-coefficient is α = h₃Q³/B₃ (the square term has degree 2 in m). Its reduced
denominator q = B₃/gcd(h₃Q³, B₃) satisfies q ≤ b^(A₃) and, since gcd(q₀, p) = 1 and v_p is additive,
gcd(h₃Q³, B₃) = gcd(h₃b^(3k), B₃) ≤ gcd(h₃, B₃)·b^(3k), so q ≥ q_(h₃)b^(−3k) ≥ b^(a₃−3k); q₆ ≥ q/3. Lemma 3 with
τ* ≤ C(ε)X^(2ε) ≤ C(ε)b^(2εL) (Lemma 5, X ≤ b^L) and the monotonicity of 1/q₆ + 3/X + q₆/X³ in X gives |S_J| ≤ σ₃.
Case h₃ ≡ 0: α = h₂Q²/B₂, q ≥ b^(a₂−2k), q₂ ≥ q/2, and Lemma 4 gives |S_J| ≤ σ₂. Hence |E_JΓ − μ| ≤
(3 + a₂ ln b)(3 + a₃ ln b)𝒲 max(σ₂, σ₃), uniformly in J, s. □

## 3. Corollaries

**Corollary C1 (pure Lemma Q, |S| < L/2) [P].** Fix ε ∈ (0, 1/8], K > 0. There is b₀(ε, K) such that for every prime
power b ≥ b₀ with b mod 5 ≠ 1 (in particular every admissible one), every S ⊆ [0, L) with
2(Kb + 1)/ln(b/2) ≤ |S| ≤ (1/2 − 2ε)L and every family of units c_i mod p:

  |E_(n∈A_b) ∏_(i∈S) e(c_i·d_(L+i)(n³)²/b)| ≤ e^(−Kb).

*Proof.* Theorem A on each class, k = 0, no TOP, no square band, cube band [L, 2L), φ_(L+i) = e(c_i·²/b) for i ∈ S and
≡ 1 otherwise; X₁ = M₀ ≥ ⌊b^(L−1)/(2(b−1))⌋ ≥ b^(L−3). Then 3b^(−L) + 3/X₁ + b^(2L)/X₁³ ≤ 7b^(9−L), so
σ₃ ≤ (56C(ε)(1 + 2L ln b))^(1/4)b^(εL/2)b^((9−L)/4). By Lemma 2, 𝒲 ≤ ((4 + ln b)(2b)^(1/2))^(|S|)(4 + ln b)^(L−|S|) ≤
(2(4 + ln b))^L·b^(|S|/2). The error is ≤ (3 + L ln b)(2(4 + ln b))^L(56C(ε)(1 + 2L ln b))^(1/4)b^(9/4)·b^(|S|/2 + εL/2 − L/4),
and |S|/2 + εL/2 − L/4 ≤ −εL/2; the remaining factors are b^(o(L)) (L·ln(2(4 + ln b))/ln b = o(L)). So the error is
≤ b^(−εL/3) ≤ e^(−Kb)/2 for b ≥ b₀ (εL ln b/3 ≥ εb ln b/15). The main term |μ| ≤ (2/b)^(|S|/2) ≤ e^(−Kb)/2 by the lower
bound on |S|. The class averages combine to A_b. □
(Remark: S may be anywhere in [0, L), not only in [.01L, .99L); only |S| matters, not its shape.)
(Size of b₀, the referee's computation [C, `EX/q2-ref/b0.py`, `b0.out`, not re-run by me]: the written chain closes from
ln b ≈ 345, b ≈ 10^150, for K = 3 and ε = 1/8 (|S| ≤ L/4); beyond 10^304 for K = 3, ε = 1/16; from b ≈ 10^76 for K = 1,
ε = 1/8. The result is purely asymptotic; Theorem A's displayed bound is > 1 at every base where A_b can be enumerated.)

**Corollary C2 (free factors allowed) [P].** Fix κ, ρ ≥ 0 with ρ > 0, Δ ∈ (0, 1 − κ − 2ρ], ε > 0. Take k = ⌊κL⌋,
P₂ = 2L − ⌊ρL⌋, P₃ = 3L − ⌊ρL⌋, X₁ = ⌈b^((1−κ−2ρ)L)⌉, and bands with a₃ ≥ (3κ + Δ)L, A₃ ≤ (3(1−κ−2ρ) − Δ)L,
a₂ ≥ (2κ + Δ/2)L, A₂ ≤ (2(1−κ−2ρ) − Δ/2)L. Then E_run ≤ 12b^(4−ρL) (R ≤ 3b^(ρL+1), M₀ ≥ b^((1−κ)L−3)), both bracketed
sums in σ₃, σ₂ are ≤ 7b^(−ΔL) resp. 4b^(−ΔL/2), and

  |E_(A_b) Π − μ·E_(A_b) Π_LT| ≤ 12b^(4−ρL) + b^(−ΔL/4 + εL/2 + o(L))·𝒲,

for arbitrary factors on LOW ∪ TOP, any factors in the bands, ≡ 1 on the gaps. With h heavy band factors (arbitrary
or quadratic: W ≤ (4 + ln b)(2b)^(1/2)) and the other band factors of weight ≤ b^(o(1)), 𝒲 = b^(h/2 + o(L)); the bound beats
e^(−Kb) when h < (Δ/2 − ε)L. In particular **Lemma Q holds whenever S lies in the cube band, (2Kb + 2)/ln(b/2) ≤ |S|,
and |S| + (number of other heavy band factors) < (Δ/2 − ε)L**, with arbitrary factors at LOW ∪ TOP and trivial gaps.
Example (κ = ρ = 0.05, Δ = 0.5): cube band ⊇ [0.65L, 2.05L) (all of the middle), square band [0.35L, 1.45L), budget
(0.25 − ε)L heavy positions for this example (not a maximum: any κ, ρ > 0 allow up to ((1 − κ − 2ρ)/2 − ε)L, and
κ = 0 with TOP empty gives (1/2 − ε)L, which is C1); gaps: cube [0.05L, 0.65L) ∪ [2.05L, 2.95L), square [0.05L, 0.35L) ∪ [1.45L, 1.95L). [P, arithmetic]

**Corollary C3 (single flat position, partial answer) [P; repaired statement of `EX/REFEREE-Q2.md` §3].** Let p = L + i be a
middle cube position in the cube band and ψ any function with |ψ| ≤ 1. Under C2's hypotheses, with 𝒲/W(ψ) ≤ b^((Δ/4 − ε)L)
and b ≥ b₀(κ, ρ, Δ, ε):

  |E_(A_b) ψ(z_p)·∏_(j≠p) φ_j| ≤ |mean ψ|·|E_(A_b) Π_LT| + 12b^(4−ρL) + b^(−εL/3).

*Proof.* |μ| ≤ |mean ψ| (the other band means have modulus ≤ 1); 𝒲 ≤ (4 + ln b)√b·b^((Δ/4−ε)L) by Lemma 2; C2's error is then
12b^(4−ρL) + b^(−ΔL/4 + εL/2 + o(L))·b^((Δ/4−ε)L + 1/2 + o(1)) ≤ 12b^(4−ρL) + b^(−εL/3). □
For ψ = e(c·²/b) the right side is (2/b)^(1/2) + o(b^(−1/2)): the brief's b^(−1/2+o(1)) bound, against every product whose band
factors include fewer than about (Δ/2 − ε)L heavy ones, Δ ≤ 1 − κ − 2ρ. Up to ≈ L/2 arbitrary band factors only with no LOW
and no TOP positions (k = 0, TOP empty, run term 0, Theorem A directly). It is **not** proved against arbitrary factors at
all positions (§6).

## 4. Structural facts

**(R) The digit-sum relation [P; checked on A_b for b ∈ {8, 9, 12, 13, 17, 24, 25}, §7 (5)].** Σ_j d_j(x) ≡ x mod
(b − 1), so on A_b, Σ_j d_j(n²) + Σ_j d_j(n³) ≡ n²(n+1) ≡ b(b−1)/2 mod (b − 1), and for every integer a
∏_(all positions of n² and n³) e(a·d_j/(b−1)) = e(ab/2) = (−1)^(ab), constant on A_b. (On one class mod b − 1 the relation
holds for n² and n³ separately.)

**Flatness of the quadratic phase [P].** For b = p^r and p ∤ c, F(e(c·²/b)) ≤ √2(3 + ln b)/√b: φ̂(β) = Σ_h φ̂(h/b)K(h − bβ)
with |φ̂(h/b)| ≤ (2/b)^(1/2) (Lemma 2), and for fixed β the points h − bβ are 1-spaced mod b, at most two within distance
1 of bℤ and at most two at distance in [m, m+1), so Σ_h|K(h − bβ)| ≤ 2 + Σ_(1≤m≤b/2) 1/m ≤ 3 + ln b. (`Q-LITERATURE.md` P4
proves (3 + ln b)/√b for odd primes [R]; the same proof gives it for odd prime powers, and the factor √2 is needed for
p = 2.) F is invariant under φ ↦ φ·e(γ·) for every real γ.

**Consequence 1: relative single-digit decoupling is false, even for flat ψ [P; proved in the referee's report §4,
checked by the author].** The statement "for every product test T over the positions ≠ p and every ψ with F(ψ) small,
|E[ψ(z_p)T] − mean ψ·E T| ≤ e^(−K′b)" (which would imply H1 at once by telescoping over the flat positions) fails. Take
ψ(z) = e(cz²/b + z/(b−1)), flat with F(ψ) = F(e(c·²/b)) ≤ √2(3 + ln b)/√b, and T = ∏_(j≠p) e(d_j/(b−1)) over all other
digits of n² and n³. By (R) with a = 1, on A_b: T = (−1)^b e(−z_p/(b−1)) and ψ(z_p)T = (−1)^b e(cz_p²/b). Theorem A (C1
setting, one band factor; weight ≤ (4 + ln b)(2b)^(1/2) resp. ≤ 4 + ln b for the character) gives E[ψ(z_p)T] =
(−1)^b(g + o(b^(−1/2))) with g = mean_d e(cd²/b), |g| ≥ b^(−1/2), and |E T| = |mean_d e(−d/(b−1))| + o(1/b) = 1/b + o(1/b)
(the mean is exactly 1/b in modulus, as below). Hence |E[ψ(z_p)T] − mean ψ·E T| ≥ |g| − √2(3 + ln b)b^(−3/2)(1 + o(1)) −
o(b^(−1/2)) ≥ b^(−1/2)/2 for large b. My check: each step re-derived; the only inputs are (R), Theorem A with a single band
factor (error b^(−L/4 + o(L)) times a weight ≤ b^(1/2+o(1))), and |mean ψ| ≤ F(ψ). The referee also measured the
discrepancy at b = 25 (.2001–.2021 at every middle position) [C, `EX/q2-ref/digits.c`, not re-run by me]. So the true
per-step discrepancy is of the size of the factor itself.
*Non-flat illustration (the original example):* with ψ(z) = e(z/(b−1)) (F(ψ) = 1) and the same T, ψ(z_p)T ≡ (−1)^b while
|mean ψ| = |b⁻¹(Σ_(z≤b−2)e(z/(b−1)) + e(1))| = 1/b, so the difference is ≥ 1 − 1/b.
*My judgement [J]:* any proof must therefore give absolute (non-relative) bounds and must see real frequencies such as
a/(b − 1), which H1's F does.
*No contradiction with H1 [P, the referee's argument, checked].* Multiplying every free factor by e(a·d/(b−1)) maps an H1
instance to an H1 instance with the same 𝒥 and the same flatness on 𝒥 (by (R) the character moves onto 𝒥, where F is
unchanged by the twist invariance), and the two averages differ by the sign (−1)^(ab); H1 predicts both are small. For
Lemma Q specifically: E = (−1)^(ab)·E ∏_(i∈S) e(c_i z_i²/b − a z_i/(b−1)); the twisted phases have weight ≤ (4 + ln b)√b, and
C1's proof applies to them with the main-term threshold |S| ≥ (Kb + 1)/ln(√b/(√2(3 + ln b))) (their means are bounded
by F, not by (2/b)^(1/2)), and |S| ≤ (1/2 − 2ε)L. Characters e(a·d/(b−1)) have weight W ≤ 4 + ln b (low-weight) and, by
(R), can be moved from any set of positions to its complement.

**Consequence 2: b^(−1/2) is attained [P].** With all other factors ≡ 1, Theorem A (|S| = 1) gives
E e(cz_p²/b) = mean_d e(cd²/b) + O(b^(−L/5)), of modulus b^(−1/2) for odd p. So in the single-flat question only
b^(−1/2+o(1)) can be asked, as the brief does.

**(AP) Digits along a progression can resonate [P].** For Λ = 1 + b^q and m < b^q, d_q(Λm) = d_0(m) = d_0(Λm). So
E_(m<b^q) e(c·d_q(Λm)²/b)·e(−c·d_0(Λm)²/b) = 1: the analogue of the single-flat statement for digits of a linear
progression fails for special Λ. Locally n³ ≈ n₀³ + 3n₀²m (n = n₀ + m, m small), so any proof that bounds blocks
n₀ + [0, M) separately, with a supremum over the tests per block, must show that such resonant slopes 3n₀² are rare
and cannot be given one fixed test family across blocks [J].

## 5. Routes tried and where each stops

**Route 1: van der Corput with a carry lemma (Mauduit–Rivat style).** Shifts n ↦ n + r change n³ by 3n²r + … ≥
3b^(2L−2)r, so every cube digit below 2L + log_b r moves; shifts by multiples of b^k freeze only positions < k (both
powers). After any number of steps the band tests survive as products of 2^s shifted copies; nothing removes them.
Moreover one differencing turns the flat phase e(cz²/b) into e(c(2zδ + δ²)/b), a character in z for each value of the
local increment δ, with F = 1: the flatness the hypothesis provides is destroyed at the first Cauchy–Schwarz, and from
the second step on the configuration is U³ or higher, where quadratic digit phases cancel identically (EX
`CONFIGURATION.md` §2 [R]). The literature agent proves the cube-specific obstruction: after two shift-and-truncate
steps the cube window is longer than n and the box defect is 6rs′n + const, not constant (`Q-LITERATURE.md` P5b [R],
not re-derived by me). Stops at: no step of this route uses or preserves Fourier flatness of a single digit. [J]

**Route 2: Gauss/Weyl expansion with carries by truncation (= Theorem A).** This is the route that works, and it stops
at a sharp, quantified place: the bound is Σ_h|Γ̂(h)||S(h)| ≤ (ℓ¹ mass)·(uniform Weyl saving). The ℓ¹ mass of a band
product is ∏W ≥ (√b)^(#heavy) (W(φ) ≥ Σ_h|φ̂(h/b)| ≥ 1/F(φ) by Parseval, `Q-LITERATURE.md` P3 [R]; = √b for quadratic
phases, odd b), and the uniform cubic saving that Lemma 3 gives is |P|^(−1/4) ≈ b^(−L/4) at moduli up to b^(2L) ≈ |P|²
(the 1/X and q/X³ terms both equal b^(−L) there); that no better uniform bound is available is my judgement [J; no
literature search on cubic Weyl sums with prime-power moduli]. Hence, with Lemma 3, fewer than L/2 heavy positions in
total [P]. Even a uniform square-root bound b^(−L/2) would allow fewer than L heavy positions: enough for pure Lemma Q
(|S| ≤ .98L), but in my judgement never for H1 or Lemma Q with arbitrary free factors (up to b − 1 heavy positions) [J].
The mean-square identity mean_h|S(h)|² ≥ 1/|P| shows square-root is the limit of any uniform bound over all h [J for
the conclusion; the identity is Parseval]. Stops at: ℓ¹ mass b^(#heavy/2) against a saving at most |P|^(−1/2).
*Scope of the correction to `Q-LITERATURE.md` (following `EX/REFEREE-Q2.md` §6).* Refuted [P, C1/C2]: its conclusion
"every ℓ¹ method is excluded" as far as it concerns pure Lemma Q with τL ≤ |S| ≤ (1/2 − 2ε)L, Lemma Q with arbitrary
factors at LOW ∪ TOP, trivial gaps and fewer than (Δ/2 − ε)L heavy band factors, and the pure case of H1 for
4(Kb + 1)/ln ln b ≤ |𝒥| ≤ (1/2 − 2ε)L (the referee's remark, `EX/REFEREE-Q2.md` §2). Standing, as a judgement about the
ℓ¹ × uniform-sup scheme and not about every ℓ¹ method [J]: H1 and Lemma Q as stated in the brief (arbitrary factors at
all other positions, in particular Θ(L) arbitrary factors at middle and gap positions) are out of reach of that scheme;
its sentence "arbitrary free factors exclude them a second time" is the correct half.

**Route 3: large sieve or dispersion over the free factors.** Considered on paper only. A large-sieve step needs a
bilinear structure n = (x, y) in which each test is a function of one variable; middle digits of n² and n³ depend on
all of n under every splitting n = xb^s + y, and products of single-digit functions of two shifted copies are not of
smaller complexity. The L² (collision) variant of route 2, which avoids ℓ¹ by bounding Σ_(η≠0)|S(η)|² for an arbitrary
function of a band word, needs that sum ≤ e^(−2Kb), i.e. near-exact uniformity of the band word, and my estimate of the
off-diagonal count through quadratic Weyl sums allows band lengths up to about (2L − a)/3 only, with the other
positions trivial. [J, not written out] Stops at: no bilinear structure; the L² version is window-limited.

**Route 4: few flat positions, far apart.** Proved and trivial [P]: H1 needs only c*L flat positions, and by
pigeonhole some window of θL consecutive middle positions contains ≥ c*θL/0.98 of them; inside Theorem A's regime (pure
or low-weight other factors) the shape and spacing of S do not matter, only the number of heavy band positions [P].
That spreading or concentrating the flat positions changes nothing for H1, and that the free factors are the
obstruction, is my judgement [J]. Stops at: irrelevant to the real difficulty.

**Route 5: local linearisation in blocks.** n = n₀ + b^k m with m < M: positions < k freeze, positions up to about
2L + k + log_b M vary, the variation is a polynomial in m whose cubic part is negligible only above position
L + 2k + 2 log_b M. Per block the problem becomes digits along a short polynomial progression with arbitrary tests on
Θ(L) varying positions: as hard as the original, and per-block suprema can fail for special slopes (§4 (AP)). Stops
at: no simplification. [J]

**Not started (by the coordinator's note):** the literature agent's route 3 (twisted box, degree lowering), assigned
elsewhere.

## 6. Exact open sub-statements

**(O1) Pure Lemma Q beyond L/2.** Open: for some fixed τ′ > 0 and every K, |E_(A_b) ∏_(i∈S) e(c_i z_i²/b)| ≤ e^(−Kb)
uniformly in b ≥ b₀ for all S ⊆ [.01L, .99L] with (1/2 − τ′)L < |S| ≤ .98L (all other factors ≡ 1); C1 covers
|S| ≤ (1/2 − 2ε)L for each fixed ε with b₀(ε, K). Sufficient [P, same proof as C1; re-derived by the referee]:
**Hypothesis W(θ):** for b → ∞ prime powers, every class P mod b − 1 of I_b and every h with b^L < q_h ≤ b^(2L),
|E_(n∈P)e(hn³/b^(2L))| ≤ b^(−θL + o(L)). W(θ) implies pure Lemma Q for every S with
2(Kb + 1)/ln(b/2) ≤ |S| ≤ (2θ − ε)L. Known: W(1/4) (Lemma 3, with ε → 0). Needed for all |S| ≤ .98L: W(0.49 + ε), near
square-root cancellation for cubic Weyl sums of length X with prime-power modulus q ≈ X² [J: I know of no such
result; no literature search done]. Lemma 3 itself can never give more than X^(−1/4), for any q, because of its 3/X
term. The hard frequencies are those with q_h near b^(2L) (top of the middle band); for q_h ≤ b^(1.5L) a different bound
(complete sums, or a p-adic linearisation n = u + p^τ v) should save more [J, not written out], so a position-weighted
version of the ℓ¹ sum (heavy positions near the bottom of the band are cheap) may extend C1 somewhat without W(θ).

**(O2) Free factors (the core of H1).** Open: Lemma Q (or H1) when arbitrary factors (W up to ≈ √b) occupy Θ(L) band
positions, or any factors occupy the gaps of Theorem A. The sharpest form of the brief's single-flat question that is
not covered: for a middle position p, ψ = e(c·²/b), and arbitrary |φ_j| ≤ 1 at all other positions of n² and n³,
is |E ψ(z_p)∏φ_j| ≤ b^(−1/2+o(1))? Covered [C3]: products with fewer than about L/2 heavy band factors, arbitrary
low/top factors, trivial gaps. In my judgement the ℓ¹ × uniform-sup scheme of route 2 stops before this [J]. The decomposition φ = s + r of
`CONDITIONAL.md` Lemma B (s of weight b^(o(1)), r flat) turns arbitrary factors into low-weight ones plus flat heavy
ones, so the residual problem is the same as (O1) with flat factors of general shape in place of quadratic ones and
2^(Θ(b)) terms (each needing e^(−(K + ln 3)b)) [J; the bookkeeping of the gap positions is the unfinished part].

## 7. Computations [C]

Script `EX/q2/checks.py`, run on ivory as `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 300 python3 -I
checks.py'` (load 1.1, a few seconds), output `EX/q2/checks.out`:
(1) prime powers 5 ≤ b ≤ 150, all units c: max |mean e(cd²/b)|/(2/b)^(1/2) = 1.0; for odd p, ||mean|·√b − 1| ≤ 8·10⁻¹²;
max ‖φ̂‖₁/(2b)^(1/2) = 0.707 (c ≤ 3). (2) W(1) = 2.93, 3.33, 3.91, 4.18 ≤ 4 + ln b for b = 7, 13, 32, 49; W(quad) ≤ (4+ln b)‖φ̂‖₁
(θ-grid of 200, a lower estimate of the sup). (3) Lemma 1 (i)–(ii) factorisation exact to 1.1·10⁻¹⁵ on random products,
(b, w) = (5, 3), (7, 2), (4, 3). (4) Lemma 1 (iii): max ratio to 3 + a ln b is 0.51. (5) I_b is an interval with
|I_b| ≥ b^(L−1)/2 and relation (R) has no violation on A_b, b ∈ {8, 9, 12, 13, 17, 24, 25} (b = 16 has empty I_b:
16 ≡ 1 mod 5). (6) Lemma 3 against 60 exact cubic sums (p ∈ {2, 3, 5, 7}, q ≤ p¹², X ≤ 400): max exact/bound 0.049.
No run on the M4 was needed.

## 8. Rules

All rules followed: no subagents; writes only in `EX/q2/` and this file; nothing under /tmp; one short compute run on
ivory under the IVORY-RULES wrapper; no M4 use; nothing pushed or sent. I read `EX/Q-LITERATURE.md` (§§0, 3–6) after the
coordinator's note permitted it. At the end `ps -o pid,ni,etimes,cmd -u $USER` showed nothing of mine running (see
hand-back).
