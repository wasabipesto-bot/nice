# Conjecture 6, constructive form, for every admissible k ≥ 27: a proof (no primality, no factorisation)

*Independently checked twice on 2026-12-14 (`CHECK.md`: referee A, with computation; `CHECK-B.md`: referee B, a separate reading; neither saw the other's report): no error; the theorem holds with k₀ = 27. Referee A computed n² and n³ exactly at k = 26, 27, 29 and found the digit formulas equal to the true digits at every position used, and the exact count D = 101,716,160 = 0.757844·b at k = 27 (0.736739·b at k = 26). The checked text is kept unchanged as `PROOF-v1.md`; this file differs from it only by this note. To be read into the text below: (1) §1 and Lemma 3.2: that the canonical member exists and that the lemma's side conditions hold is shown in the text by computation up to k = 2000 only; both referees give the short argument for every k (`CHECK.md` gap 1; `CHECK-B.md` gaps 1 and 3; the margin for the first third needs s ≥ 18); (2) Lemma 5.4: the extended extent must be formed by enlarging each reduced piece (digits in [0, p], not residues modulo p), otherwise the value p = b − 1 is missed when a lane wraps; the effect is at most one value per pair and the bounds L(k) are unchanged to five decimals; (3) Lemma 5.1: hypothesis H1b is redundant; the two small members where a cube third is not injective, (18, 6) and (21, 7), violate H1c, are not used by the theorem, and for every member the theorem uses the hypothesis is proved (k ≥ 42) or verified (29 ≤ k ≤ 41; k = 27 does not use the lemma); (4) slips: §7(b) omits "+s" in the deviation of the first third (still within η*); κ ≡ 2κ₀ + 2Jℓ; the last sentence of §7(d) is cut off; k = 3 and 5 are not unsettled (witnesses exist). Note added 2026-12-14 18:47 UTC.*

Written 2026-12-14 (15:40–18:15 UTC) from the outside lead `ADVISOR/2026-12-14-c6c2.md` (block-reset root,
synchronisation target −3, block length m = μ·2ʲ, packing 5/6); every formula re-derived here, several changed
(NOTES.md lists what in the outside answers was false or unproved). Machine checks: `check.py` → `check.out`;
kill tests `killtests.py` → `kill_18.out`, `kill_21.out`, `kill_26.out`, `kill_27.out`; the k = 27 count
`union2.py`; lane bounds `lanebound.py` → `lanebound_29_420.out`; §7 on data `asym.py` → `asym_29_420.out`;
small k `table.py` → `table.out`. Sketch and kill rules: `SKETCH.md`.

## What is reached, and what is not

**Reached.** For every k ≥ 27 with 4 ∤ k (both parities, every residue mod 4, whatever the factorisation of 2ᵏ − 1),
the explicit root n_k of §1 lies in I_b (b = 2ᵏ) and its square and cube together use at least 3b/4 distinct digit
values. n_k is computed from k in poly(b) bit operations. The proof is analytic for k ≥ 42 (Theorem 7.1; nothing
cited), a finite exact computation of a proved lower bound for 29 ≤ k ≤ 41 (the lane bound L(k), §6; done for every
admissible k up to 2000 as a cross-check), and an exact computation of the proved digit set for k = 27 (§6).
**k₀ = 27.**

Combined with `C6M` (2ᵏ − 1 prime, k ∈ {13, 17, 19, 31, …}): 3b/4 is attained by an explicit poly(b) root for every
admissible k ≥ 27 and for k ∈ {13, 17, 19}.

**Not reached.** The eleven admissible k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26} have no root here or in C6M
(table §8: this construction's best proved count is below 3b/4 at each of them, and so is every exact count computed;
k = 9, 10 have no member at all). For those k, and for k = 3, 5, 6, 7 (below both constructions), the constructive
form of conjecture 6 is **not settled** by this work. Under the reading "for every sufficiently large b ∈ ℬ" the
constructive form is proved (k₀ = 27); under the reading "for every b ∈ ℬ" it is not.

**Attack first.**
1. **§5, Lemma 5.1 (disjointness of the pre-carry values inside a cube third) with Lemma 4.2 (the lifted column
   starts ℓ_a(r)).** This is where the outside answers' "column tiling, the delicate one" lives. Here it is replaced
   by a statement with a checkable hypothesis (every lane step ≥ s, third-0 lanes do not cross a multiple of p,
   lanes of one third disjoint); the hypothesis is false at small k (k = 18, j = 6; k = 21, j = 7), and there the
   conclusion is false too (`kill_18.out`, `kill_21.out`), which is the expected behaviour, not a failure. Check
   that the hypothesis really implies disjointness for the parity-two third (third 0) and that the carry step
   (Lemma 5.2) cannot merge more than θ_max − θ_min values.
2. **§7: the endpoint bound η\* and the 27 contact pairs.** The whole analytic error is 54η\* plus the window and
   length losses. Check the anchor of the middle third (Lemma 2.4: a + c + d ≡ V²/3 − 3s − 1) and the claim that
   every lane extent lies in its ideal band enlarged by η\* = 3m² + 5s + 5m + 7 (`asym_29_420.out` confirms it on
   data for every admissible 29 ≤ k ≤ 420).

A third, mechanical place: the digit lemma's margins (Lemma 3.2: 1 − frac(bx/p³) ≥ 1/(6p) needs the base-p digit
X₁ of the orbit value to stay in the stated ranges in each third; these are what allow windows 9 and 6).

### Status table

| item | status |
|---|---|
| Lemmas 1.1–1.2 (parameters, n_k ∈ I_b), 2.1–2.4 (prefix residues, reset, the anchor identity), 3.1–3.3 (digits on used positions, windows 9/6), 4.1–4.3 (columns, lanes, square lanes), 5.1–5.4 (counting, G ≥ L), Theorem 7.1 (k ≥ 42) | **proved** here |
| the inequalities of Lemma 1.2 and the window conditions of Lemma 3.2 for every admissible k ≥ 9 | **proved** (each is an inequality between powers of b that holds from k = 9 on; checked for 9 ≤ k ≤ 2000, `check.out` A1, D) |
| k = 27: G = 101,276,666 (G/b = 0.754570) ≥ 3b/4 = 100,663,296 | **computed, part of the result** (`union2.py` = `union.py` (row by row) = position by position from the formulas, `k3f_27.out`); the comparison with independent big-integer digits at k = 27 was **not completed** (too slow), it was done at k ≤ 21 |
| 29 ≤ k ≤ 41: L(k) ≥ 3b/4 (hypotheses H checked at each k) | **computed, part of the result** (`lanebound_29_420.out`; min L/b = 0.7628 at k = 29) |
| 42 ≤ k ≤ 2000: also L(k) ≥ 3b/4 by computation | computed, redundant with Theorem 7.1 (cross-check) |
| k ≤ 26: best proved count of this family, exact D of the selected root where computable | **computed** (table §8), all below 3/4 |
| that the exact D is 0.3–1.5 % above G | measured only |

## 0. The statement

b = 2ᵏ, p = b − 1, L = ⌊(b + 3)/5⌋. For n ≥ 1, ℓ(x) is the number of base-b digits of x; I_b = {n : ℓ(n²) + ℓ(n³) = b}
(every n ∈ I_b has L digits); D(n) = number of distinct values among the base-b digits of n² and n³ (positions below
their lengths). ℬ = {2ᵏ : k ≥ 3, 4 ∤ k} (`powTwoFamily`; for 4 | k, b ≡ 1 mod 5 and I_b = ∅). digit_j(x) = ⌊x/bʲ⌋ mod b.
nint(x) = ⌊x + ½⌋. C(r, 2) = r(r − 1)/2.

> **Theorem.** For every k ≥ 27 with 4 ∤ k, the integer n_k of §1 lies in I_b and 4·D(n_k) ≥ 3b. n_k is computed from
> k in poly(b) bit operations.

Proof: §6 (k = 27 and 29 ≤ k ≤ 41), Theorem 7.1 (k ≥ 42); D(n_k) ≥ G(n_k) ≥ L(n_k) by Lemmas 3.3, 5.4. ∎

## 1. The root

Let k ≥ 9, 4 ∤ k. (μ, γ) = (5, 9) for odd k, (15, 3) for even k; μγ = 45.

| symbol | definition |
|---|---|
| 𝒥(k) | {j ∈ [1, k) : 5 ∣ p − γ2^{k−j}, p > γ2^{k−j}} (a residue class mod 4: p ≢ 0 mod 5 and 2 has order 4 mod 5) |
| m, F, s, E, V | m = μ2ʲ, F = (p − γ2^{k−j})/5, s = ⌊F/m⌋ (≥ 2 required), E = sm, V = F − E ∈ [0, m) |
| J, D* | even k: J = 1; odd k: J ∈ {1, 2} with Jp ≡ m (mod 3). D* = (Jp − m)/3 |
| δ, v₀, v₂ | δ_min = max(6V − 66, −30); v₀ = least integer with δ := 12v₀ − p − s − 6V ≥ δ_min, raised to a multiple of 3 if k is even; v₂ = v₀ − V |
| e₀, e₁, e₂ | e₀ = s + 6V + δ, e₂ = s − 6V + δ, e₁ = s + δ, so 12v₀ = p + e₀, 12v₂ = p + e₂, 6(v₀ + v₂) = p + e₁ |
| h, z, κ₀, κ₂ | h, z ∈ [0, p) with 3h ≡ v₀, 3z ≡ −(v₂ + m) (mod p) (even k: h = v₀/3, z = (p − v₂ − m)/3); κ₀ = (3h − v₀)/p, κ₂ = (v₂ + m + 3z)/p |
| β, v₁ᶜ, w₁ | β = C(m, 2); v₁ᶜ = p − 1 − v₀ − v₂; w₁ = v₁ᶜ + 1 = p − v₀ − v₂ |
| a, c | a = nint(αp/360), c = nint(γ′p/360); even k: a raised by < 3 to a ≡ κ₀, c raised by < 3 to c ≡ 1 − s − κ₂ (mod 3) |
| T | T₀ = (a − κ₀ − 3h²)/3, T_s = (1 − s − κ₂ − mv₂ − β − c + 3z²)/3, T_ι = (−2 − mv₀ − β − J − 6hD* − 3(ι−1)D*²)/3 (1 ≤ ι < s), in ℤ/p, least residues (even k: the least residue of the numerator is divisible by 3, Lemma 1.1, and is divided exactly) |
| H | H₀ = h, H_ι = D* (0 < ι < s), H_s = z |
| c*, t | c* = ⌊b^t⌋, t = 1/5, 3/5, 2/5 for k ≡ 1, 2, 3 (mod 4) |
| o, ρ, ρ₂ | o = L − 3 − E, ρ = o mod m, ρ₂ = 2o mod m |

**n = c*·p²·b^{L−3} + (b^E − 1)/p + Σ_{ι=0}^{s} (H_ι + pT_ι)·b^{E−ιm}.**

**Canonical member:** j ∈ 𝒥(k) with b/216 ≤ m³ < 512b/27 (unique when it exists: consecutive elements of 𝒥(k) differ
by 16 in m, and the window has ratio 16), (α, γ′) = (16, 28), i.e. a ≈ 8p/180, c ≈ 14p/180. It exists for every
k ≥ 22 (`check.out` A).

**The algorithm (n_k):** compute the canonical member and its proved count G (§3, computable in poly(b)); if
4G ≥ 3b output it; otherwise output the member of 𝓕_k = {j ∈ 𝒥(k), s ≥ 2} × {0 ≤ α < 60, 0 ≤ γ′ < 30} with the largest G
(ties: smallest (j, α, γ′)). Every step is poly(b) (§3: G is computed from O(sm) positions, or in O(m log m + s)
operations by `union2.py`). The theorem only uses the first branch.

**Lemma 1.1 (parameters).** For every member: (i) mF = (2ʲ − 9)p − 9 for odd k and mF = 3((2ʲ − 3)p − 3) for even k;
so mF ≡ −9 (mod p), resp. mF/3 ≡ −3 (mod p). (ii) For even k, 3 | p, m, F, V and J = 1; for odd k, 3 ∤ p.
(iii) e₀ is odd; δ_min ≤ δ < δ_min + 12 (odd k), < δ_min + 36 (even k); so −30 ≤ δ ≤ 6V − 31 + 36 and
e₀ ≤ s + 12V + 6, e₂ ≥ s − 66, e₁ ≥ s − 30. (iv) For even k the numerators of T₀, T_s, T_ι are ≡ 0 (mod 3).
(v) If 1 + v₀ + m ≤ p and v₂ + m < p (Lemma 3.2's conditions, true for every k ≥ 9), then z ≥ 1 and all coefficients
A_ι below are positive.

*Proof.* (i) m·F = μ2ʲ(p − γ2^{k−j})/5 = (μ2ʲp − 45·2ᵏ)/5 = (μ2ʲp − 45(p + 1))/5; μ = 5 gives (2ʲ − 9)p − 9, μ = 15
gives (3·2ʲ − 9)p − 9 = 3((2ʲ − 3)p − 3). (ii) Even k: 2ᵏ ≡ 1 (mod 3), so 3 | p; 3 | 15 | m; 5F = p − 3·2^{k−j} ≡ 0
(mod 3); V = F − sm. Odd k: 2ᵏ ≡ 2, p ≡ 1 (mod 3). (iii) 12v₀ − p − 6V ≡ s + δ… e₀ = 12v₀ − p is odd. v₀ is the least
admissible value, so δ − δ_min < 12 (resp. 36). (iv) Even k: m ≡ 0, β = m(m − 1)/2 ≡ 0, mv₀ ≡ 0, 6hD* ≡ 0 (mod 3) and
J = 1, so −2 − mv₀ − β − J − 6hD* − 3(ι−1)D*² ≡ −3 ≡ 0; for T₀ and T_s the mod-3 adjustment of a and c is exactly the
condition (3h² ≡ 0, mv₂ ≡ 0, β ≡ 0, 3z² ≡ 0). Since 3 | p, a numerator N ≡ 0 (mod 3) has least residue ≡ 0 (mod 3).
(v) z = 0 would need v₂ + m ≡ 0 (mod p), impossible for 0 < v₂ + m < p. Then A₀ = 1 + ph + p²T₀ > 0,
A_s = −1 + pz + p²T_s ≥ p − 1 > 0, the others ≥ 0. ∎

**Lemma 1.2.** If o ≥ 0, then n ∈ I_b, with ℓ(n) = L.

*Proof.* Write n = c*p²b^{L−3} + N₁, N₁ = (b^E − 1)/p + Σ(H_ι + pT_ι)b^{E−ιm}. Then 0 < N₁ < b^E + p²b^E + p²b^{E−m}·2
< b^{E+2} ≤ b^{L−1} (E + 2 ≤ L − 1 as o ≥ 0 is E ≤ L − 3). Hence c*p²b^{L−3} ≤ n < (c*p² + b²)b^{L−3} <
(c* + 2)p²b^{L−3} < (c* + 2)b^{L−1}. Case k ≡ 1 (mod 4): b ≡ 2 (mod 5), 5L − 3 = b. As c*p² ≥ b² we get n ≥ b^{L−1};
(c* + 2)² < b and (c* + 2)³ < b give n² < b^{2L−1}, n³ < b^{3L−2}: lengths 2L − 1, 3L − 2, sum b. Case k ≡ 3: b ≡ 3,
5L − 2 = b; c*³p⁶ ≥ b⁷ gives n³ ≥ b^{3L−2}; (c* + 2)² < b, (c* + 2)³ < b²: lengths 2L − 1, 3L − 1. Case k ≡ 2: b ≡ 4,
5L − 1 = b; c*²p⁴ ≥ b⁵, (c* + 2)² < b², c*³p⁶ ≥ b⁷, (c* + 2)³ < b²: lengths 2L and 3L − 1. The six inequalities
between powers of b hold for every k ≥ 9 (`check.out` A1: all admissible 9 ≤ k ≤ 2000; for larger k each follows from
the case k = 2000 because both sides are monomials c*^e·b^f with the exponent comparison already strict, e.g.
(b^{1/5} + 2)³ < b ⟸ b^{3/5}(1 + 2b^{−1/5})³ < b). ∎

Lengths were also confirmed by big integers for every member with k ≤ 19 (`check.out` A2) and at k = 18, 21, 26, 27.

## 2. Prefix residues: the reset

Put A(X) = Σ_{ι=0}^{s} A_ιX^ι with A_ι = pH_ι + p²T_ι + [ι = 0] − [ι = s], so A(X) = (1 − X^s) + pH(X) + p²T(X), and
B = b^m. Then p·n = c*p³b^{L−3} + b^E·A(B^{−1}), and the "grid part" of (pn)^e is b^{eE}A(B^{−1})^e
= Σ_ν [A^e]_ν B^{es−ν}. Define the prefix residues

W_t = Σ_{ν≤t} [A³]_ν B^{t−ν} mod p³ (0 ≤ t ≤ 3s), W′_t = Σ_{ν≤t} [A²]_ν B^{t−ν} mod p² (0 ≤ t ≤ 2s).

For t = as + i (a ∈ {0, 1, 2}, 0 ≤ i < s) we say t is in **third a**, block i.

**Lemma 2.1 (coefficients).** Modulo p³, A³ ≡ (1 − X^s)³ + 3p(1 − X^s)²H + 3p²[(1 − X^s)²T + (1 − X^s)H²], and
modulo p², A² ≡ (1 − X^s)² + 2p(1 − X^s)H. With ι ∈ (0, s):

| ν | [A³]_ν mod p³ | [A²]_ν mod p² |
|---|---|---|
| 0 | 1 + 3ph + 3p²(T₀ + h²) | 1 + 2ph |
| ι | 3pD* + 3p²(T_ι + 2hD* + (ι−1)D*²) | 2pD* |
| s | −3 + 3p(z − 2h) + 3p²(T_s − 2T₀ + 2hz + (s−1)D*² − h²) | −2 + 2p(z − h) |
| s + ι | −6pD* + 3p²(−2T_ι + 2(z − h)D* + (s − 2ι)D*²) | −2pD* |
| 2s | 3 + 3p(h − 2z) + 3p²(T₀ − 2T_s + z² − 2hz − (s−1)D*²) | 1 − 2pz |
| 2s + ι | 3pD* + 3p²(T_ι − 2zD* − (s − 1 − ι)D*²) | — |

*Proof.* Expand (u + x)³ with u = 1 − X^s, x = pH + p²T and drop p³; [H²]_ι = 2hD* + (ι − 1)D*² for 0 < ι < s,
[H²]_s = 2hz + (s − 1)D*², [H²]_{s+ι} = 2zD* + (s − 1 − ι)D*², [H²]_{2s} = z², deg T, deg H ≤ s. ∎

**Lemma 2.2 (cube prefixes).** Let U₀ = 1 + pv₀, U₁ = (p − 2) + pv₁ᶜ, U₂ = 1 + pv₂ (base-p digits all in [0, p)),
d := −a − c + 2 − 3s + mV + 3(h + z)² + 3(s − 1)D*² (mod p). Then for 0 ≤ i < s

W_{i} ≡ U₀ + p²(a − 2i), W_{s+i} ≡ U₁ + p²(d + i), W_{2s+i} ≡ U₂ + p²(c + i) (mod p³)

(the p²-coefficients taken mod p), and W_{3s} ≡ 0.

*Proof.* B ≡ 1 + mp + βp² (mod p³). **Start.** W₀ = [A³]₀ = 1 + p(v₀ + κ₀p) + 3p²(T₀ + h²) ≡ U₀ + p²(κ₀ + 3T₀ + 3h²)
and κ₀ + 3T₀ + 3h² ≡ a by the definition of T₀.
**Steps inside a third.** If W_t ≡ U + p²w with U = u′ + pv′ the third's constant, then W_{t+1} ≡ U + p²w +
(B − 1)U + [A³]_{t+1}, and (B − 1)U ≡ mpu′ + p²(mv′ + βu′). Third 0 (u′ = 1, v′ = v₀): with 3pD* = Jp² − mp,
(B − 1)U + [A³]_ι ≡ p²(mv₀ + β + J + 3T_ι + 6hD* + 3(ι − 1)D*²) ≡ −2p² by the definition of T_ι. Third 1 (u′ = p − 2,
v′ = v₁ᶜ): (B − 1)U ≡ −2mp + p²(m + mv₁ᶜ − 2β), and −6pD* = 2mp − 2Jp², so the step is
p²(m(1 + v₁ᶜ) − 2β − 2J − 6T_ι + 6(z − h)D* + 3(s − 2ι)D*²); inserting −6T_ι ≡ 2(2 + mv₀ + β + J + 6hD* + 3(ι−1)D*²)
and m(1 + v₁ᶜ) ≡ −m(v₀ + v₂) gives p²(4 + Γ), Γ := mV + 6(z + h)D* + 3(s − 2)D*². Third 2 (u′ = 1, v′ = v₂): the step
is p²(mv₂ + β + J + 3T_ι − 6zD* − 3(s − 1 − ι)D*²) ≡ p²(−2 − Γ). **Γ ≡ −3:** 3(h + z) = V − m + (κ₀ + κ₂)p and
3D* = Jp − m give 6(z + h)D* ≡ 2(V − m)D* and 3(s − 2)D*² ≡ −m(s − 2)D*, so Γ ≡ mV + D*(2V − E). Odd k:
3Γ ≡ 3mV + (Jp − m)(2V − E) ≡ m(V + E) = mF ≡ −9, and 3 is invertible. Even k: D* = p/3 − m/3 and 3 | 2V − E, so
D*(2V − E) ≡ −(m/3)(2V − E) and Γ ≡ (m/3)(V + E) = mF/3 ≡ −3 (Lemma 1.1). So the slopes are −2, 1, 1.
**Into third 1.** W_s = BW_{s−1} + [A³]_s. BW_{s−1} ≡ 1 + p(v₀ + m) + p²(a − 2s + 2 + mv₀ + β). In [A³]_s,
3p(z − 2h) = p(−v₂ − m − 2v₀) + p²(κ₂ − 2κ₀). The sum is −2 + p(−v₀ − v₂) + p²(…) = U₁ − p² + p²(…), so
w_{1,0} ≡ a − 2s + 1 + mv₀ + β + κ₂ − 2κ₀ + 3T_s − 6T₀ + 6hz + 3(s − 1)D*² − 3h²; inserting T_s and T₀ gives d.
**Into third 2.** W_{2s} = BW_{2s−1} + [A³]_{2s}, with BU₁ ≡ U₁ − 2mp + p²(m + mv₁ᶜ − 2β) and 3p(h − 2z) =
p(v₀ + 2v₂ + 2m) + p²(κ₀ − 2κ₂); the p-level sum is (p − 2) + 3 + p(v₁ᶜ + v₀ + 2v₂) = 1 + pv₂ + p², so
w_{2,0} ≡ 1 + d + s − 1 + m + mv₁ᶜ − 2β + κ₀ − 2κ₂ + 3T₀ − 6T_s + 3z² − 6hz − 3(s−1)D*²; inserting T₀, T_s and d
everything cancels except c + m(V + 1 + v₁ᶜ + 2v₂) = c + mp ≡ c. **End.** W_{3s} = (pn_grid)³/… ≡ 0 because
b^{3E}A(B^{−1})³ = (p·N₁)³ ≡ 0 (mod p³). ∎

**Lemma 2.3 (square prefixes).** With st = (m + 2D*) = (m + 2Jp)/3: W′_i ≡ 1 + p·y_{0,i}, y_{0,i} = (2h + i·st) mod p;
W′_{s+i} ≡ (p − 1) + p·y_{1,i}, y_{1,i} = (y_{1,0} − i·st) mod p, y_{1,0} = (2z + (s − 1)st + m − 1) mod p.
*Proof.* Lemma 2.1 and B ≡ 1 + mp (mod p²); at ν = s: (1 + mp)(1 + py) − 2 + 2p(z − h) = (p − 1) + p(y + m + 2z − 2h − 1)
− p²; inside half 1: (1 + mp)((p − 1) + py) − 2pD* ≡ (p − 1) + p(y − m − 2D*). ∎

**Lemma 2.4 (the anchor of the middle third).** a + c + d ≡ S := V²/3 − 3s − 1 (mod p), where V²/3 means V²·3⁻¹ in ℤ/p
for odd k and the integer V²/3 for even k. In particular, as real numbers, d ≡ −a − c + V²/3 − 3s − 1 (mod p/3).

*Proof.* a + c + d = 2 − 3s + mV + 3(h + z)² + 3(s − 1)D*². Write 3(h + z) = V − m + κp. Odd k: in ℤ/p,
3(h + z)² = 3⁻¹(V − m)², 3(s − 1)D*² = 3⁻¹(s − 1)m², and 3mV + (V − m)² + (s − 1)m² = V² + mF ≡ V² − 9. Even k:
(V − m + κp)²/3 ≡ (V − m)²/3 (mod p) since 3 | V − m and 3 | p; (p − m)²/3 ≡ m²/3; and (V² + mF)/3 ≡ V²/3 − 3. For the
real statement: for odd k, V²·3⁻¹ mod p = (V² + λp)/3 with λ ∈ {0, 1, 2}. ∎

(`check.out` B: the formulas of Lemmas 2.2–2.4 against prefixes of an independently computed A³ and A²
(Kronecker substitution) for every member with s ≤ 25,000 and k ≤ 27, all residues; also K1 of every kill test.)

## 3. Digits on used positions

**Lemma 3.1 (terms).** (pn)³ = Σ_τ c_τ b^{π_τ} with all c_τ > 0 (Lemma 1.1(v)), the terms being: grid terms
[A³]_ν at 3E − νm (0 ≤ ν ≤ 3s); 3c*p³·[A²]_ν at P₀ + 2E − νm (0 ≤ ν ≤ 2s), P₀ = L − 3; 3c*²p⁶·A_ι at 2P₀ + E − ιm;
c*³p⁹ at 3P₀. For (pn)²: [A²]_ν at 2E − νm, 2c*p³A_ι at P₀ + E − ιm, c*²p⁶ at 2P₀. At any single position the
coefficients add up to less than p⁹·(s + 1 + 2c*)² (cube; positions < 3P₀) resp. p⁶(s + 1 + 2c*) (square;
positions < 2P₀).

*Proof.* 0 < A_ι < p³, so [A³]_ν < (s + 1)²p⁹, [A²]_ν < (s + 1)p⁶; (s + 1)² + 3c*(s + 1) + 3c*² ≤ (s + 1 + 2c*)². ∎

**Used positions.** Cube position y = 3E − tm − 1 − r (t = as + i, 0 ≤ r < m) is *used* iff r ∉ X_a, where X₂ =
[m − 9, m − 1], X₁ = X₂ ∪ {(m − 1 − ρ − d) mod m : 0 ≤ d < 9}, X₀ = X₁ ∪ {(m − 1 − ρ₂ − d) mod m : 0 ≤ d < 9}.
Square position 2E − tm − 1 − r (t = hs + i) is used iff r ∉ Y_h, Y₁ = [m − 6, m − 1], Y₀ = Y₁ ∪ {(m − 1 − ρ − d) mod m :
0 ≤ d < 6}, and, in half 1, the base-p digit X₁ below is not 0. Every used position has no term position in
[y − w + 1, y] (w = 9 cube, 6 square): the grid term below block t is at 3E − (t + 1)m (rows m − w … m − 1 excluded),
the P₀-terms are at 3E + o − νm ≡ rows m − 1 − ρ (mod m) of every block, the 2P₀-terms at rows m − 1 − ρ₂; the
P₀-terms lie at positions ≥ P₀ = E + o ≥ E (not in third 2), the 2P₀-terms at ≥ 2E + 2o (third 0 only); 3P₀ ≥ 3E.
(The exclusion is uniform over blocks, which only removes more positions than necessary.)

**Lemma 3.2 (a digit from an orbit).** Let e ∈ {2, 3} and y a used position of n^e in block t, row r. Put
x = W_t·b^r mod p³ (cube), resp. W′_t·b^r mod p² (square). Then digit_y(n^e) = ⌊bx/p^e⌋.

*Proof.* As in C6M Lemma 2.1: split (pn)^e = X_hi + X_lo by position > y or ≤ y. The terms of X_hi other than the
grid terms are multiples of p^e (head factor p³) at positions > y, so n^e/b^y = (integer ≡ 0 mod b) + bx/p^e +
X_lo/(p^e b^y) (the grid part above y is b^{r+1}·(prefix)/p³ and the prefix is ≡ W_t). With X_lo ≥ 0 the digit is
⌊bx/p^e⌋ as soon as X_lo/(p^e b^y) < 1 − frac(bx/p^e). **Margins.** Cube: write x = X₀ + pX₁ + p²X₂ (base p) and
Z = (p + 1)x − p³X₂ = p²(X₁ + X₂) + p(X₀ + X₁) + X₀. Then 1 − frac(bx/p³) = ((c + 1)p³ − Z)/p³ with c = ⌊Z/p³⌋, and
(c + 1)p³ − Z = p²((c+1)p − X₁ − X₂) − p(X₀ + X₁) − X₀ is ≥ p(p − X₀ − X₁) − X₀ if X₀ + X₁ ≤ p − 1, and
≥ p(2p − X₀ − X₁) − X₀ in any case. By Lemma 4.1, in thirds 0 and 2, X₀ = 1 and X₁ = v + r ≤ v₀ + m − 1, giving
≥ p(p − v₀ − m) − 1 ≥ p²/6 (as 6(v₀ + m + 1) ≤ 5p); in third 1, X₀ = p − 2 and X₁ = v₁ᶜ − 2r ≥ 2 (so X₀ + X₁ ≥ p),
giving ≥ p(p + 2 − X₁) − (p − 2) ≥ p(p + 1 − v₁ᶜ) = p(v₀ + v₂ + 2) ≥ p²/6 (as 6(v₀ + v₂) = p + e₁ > p). So the
margin is ≥ 1/(6p). Square: x = X₀ + pX₁, bx = p²X₁ + p(X₀ + X₁)
+ X₀; with X₀ = 1 the margin is ≥ (p − 1)/p², with X₀ = p − 1 and X₁ ≥ 1 it is ≥ (p + 1)/p² (the case X₁ = 0 is not
used). **Tail.** X_lo ≤ Σ_{positions π ≤ y − w} (coefficient sum at π)·b^π < C·b^{y−w+1}/(b − 1) with C from Lemma
3.1. Cube: need 6p·p⁹(s + 1 + 2c*)²·b^{1−9}/((b − 1)p³) < 1, implied by 10(s + 1 + 2c*) < 4b. Square: need
p⁶(s + 1 + 2c*)b^{1−6}/((b − 1)p²) < (p − 1)/p², implied by the same. **Conditions used**, all checked for every
member with k ≤ 26 and every canonical member up to k = 2000 (`check.out` D) and true for all larger k by the bounds of
§7: 10(s + 1 + 2c*) < 4b; 6(v₀ + m + 1) ≤ 5p; v₂ + m < p; v₁ᶜ − 2(m − 1) ≥ 2; o ≥ 0. ∎

**Lemma 3.3 (G).** Let 𝐒 (𝐂) be the set of digit values of n² (n³) at used positions, G = |𝐒 ∪ 𝐂|. Then
G ≤ D(n), and G is the size of a set given by explicit formulas (Lemma 4.1), computable in poly(b) operations.

`check.out` C: the formula of Lemma 3.2 (with Lemma 4.1) equals the big-integer digit at every used position of every
member with k ≤ 19 (2,007,232 positions, 0 mismatches); off the used positions it fails at most 7 (cube) and 4 (square)
positions above a term; the smallest margin met is ≥ 1/(6p). Kill tests K2 (k = 18, 21): 0 mismatches; at 26, 27 not completed (NOTES).

## 4. Columns and lanes

**Lemma 4.1 (columns).** For a used cube position in third a, block i, row r: digit = Y + [Y ≥ θ_a(r)] with
Y = (x_a(r) + λ_a i) mod p, λ = (−2, 1, 1), x_a(r) = (w_{a,0} + φ_a(r)) mod p (w_{0,0} = a, w_{1,0} = d, w_{2,0} = c),

φ₀(r) = rv₀ + C(r,2), φ₂(r) = rv₂ + C(r,2), φ₁(r) = rw₁ + (p − 2)C(r,2) (≡ rw₁ − 2C(r,2)),

θ_a(r) = p − v_a − r for a = 0, 2 and θ₁(r) = p − v₁ᶜ + 2r − 1.

*Proof.* W_t = U + p²w, b ≡ 1 + p: x ≡ U(1 + rp + C(r,2)p²) + p²w. With U = u′ + pv′: x ≡ u′ + p(v′ + ru′) +
p²(w + rv′ + C(r,2)u′). Thirds 0, 2: u′ = 1, v′ + r < p (Lemma 3.2's conditions), so X₀ = 1, X₁ = v′ + r,
X₂ = (w + rv′ + C(r,2)) mod p. Third 1: u′ = p − 2, v′ + r(p − 2) = rp + (v₁ᶜ − 2r) with 2 ≤ v₁ᶜ − 2r < p, so
X₀ = p − 2, X₁ = v₁ᶜ − 2r, X₂ = (w + rv₁ᶜ + (p − 2)C(r,2) + r) mod p. With Z as in Lemma 3.2, ⌊bx/p³⌋ = X₂ + ⌊Z/p³⌋
and ⌊Z/p³⌋ = [X₁ + X₂ ≥ p] + [X₁ + X₂ = p − 1][X₀ + X₁ ≥ p]: for thirds 0, 2 (X₀ + X₁ < p) this is [X₂ ≥ p − X₁];
for third 1 (X₀ + X₁ ≥ p) it is [X₂ ≥ p − 1 − X₁]. ∎

**Lemma 4.2 (lanes).** Write r = qt + ρ with q = 12 (thirds 0, 2) or 6 (third 1), 0 ≤ ρ < q. Then x_a(r) ≡ ℓ_a(r)
(mod p) with the integers

ℓ₀(r) = a + ρv₀ + te₀ + C(r,2), ℓ₂(r) = c + ρv₂ + te₂ + C(r,2), ℓ₁(r) = d + ρw₁ − te₁ − 2C(r,2),

and ℓ₀(r + 12) − ℓ₀(r) = e₀ + 12r + 66 (odd), ℓ₂(r + 12) − ℓ₂(r) = e₂ + 12r + 66, ℓ₁(r) − ℓ₁(r + 6) = e₁ + 12r + 30,
all ≥ s (Lemma 1.1(iii)).

*Proof.* rv₀ = t·12v₀ + ρv₀ = t(p + e₀) + ρv₀; same for v₂; rw₁ = t·6w₁ + ρw₁ = t(5p − e₁) + ρw₁. The differences:
C(r + q, 2) − C(r, 2) = qr + C(q, 2). ∎

So the pre-carry values of column r are {ℓ₀(r) − 2i}, {ℓ₁(r) + i}, {ℓ₂(r) + i} (0 ≤ i < s, mod p), and a lane (fixed
a, ρ) is a sequence of columns moving monotonically by at least s per step. Its **extent** is the lifted interval
[ℓ₀(r_f) − 2(s − 1), ℓ₀(r_l)], [ℓ₂(r_f), ℓ₂(r_l) + s − 1], [ℓ₁(r_l), ℓ₁(r_f) + s − 1] (r_f, r_l the first and last used
rows of the lane), enlarged by one at the top (carry), and reduced mod p.

**Lemma 4.3 (square lanes).** Rows i ≡ ℓ (mod 3) of half 0 satisfy y_{0,ℓ+3u} ≡ y_{0,ℓ} + um (3·st ≡ m); the used digits of
half 0 are {(y_{0,ℓ} + um + r) mod p : u < n_ℓ, r ∉ Y₀} with p − 1 replaced by p (n_ℓ = ⌈(s − ℓ)/3⌉); those of half 1 are
{(y_{1,ℓ} − um − r) mod p : u < n_ℓ, r ∉ Y₁} + 1 (X₁ = 0 excluded). *Proof.* Lemma 3.2 square case: digit = X₁ +
[X₀ + X₁ ≥ p], X₁ = (y + ru′) mod p, with u′ = 1 resp. p − 1. ∎

## 5. Counting

Let N₀, N₁, N₂ be the numbers of used cube positions per third (N_a = s·#(rows ∉ X_a)), N_S the number of used square
positions, 𝐂_a the digit set of third a, Θ_a = max(0, θ_max − θ_min − 1) over the used rows (θ₀, θ₂ are p − v − r,
θ₁ = p − v₁ᶜ + 2r − 1).

**Hypotheses H(k)** (checked by `lanebound.py` at each k, and proved for k ≥ 42 in §7): (H1a) the lane steps of
Lemma 4.2 are ≥ s; (H1b) no third-0 lane extent contains two lifted values in different intervals [up, up + p − 1];
(H1c) the lane extents of one third are pairwise disjoint mod p, each shorter than p; (H2) the six square lane
ranges (in X₁, mod p) are each shorter than p and two ranges of different lanes are at circular distance ≥ 2.

**Lemma 5.1.** Under H, the pre-carry values of third a at used positions are pairwise distinct (|Y_a| = N_a).

*Proof.* Different lanes: H1c. Same lane, thirds 1, 2: the columns are intervals of s consecutive values whose starts
move monotonically by ≥ s (H1a) inside an extent shorter than p: disjoint. Third 0: column r is {ℓ₀(r) − 2i}: s values
of the parity of ℓ₀(r) in [ℓ₀(r) − 2s + 2, ℓ₀(r)]; by H1b reduction mod p is a translation on the lane extent, so
parities are preserved. Two used columns r < r′ of a lane: if ℓ₀(r′) − ℓ₀(r) is odd they are disjoint (parity); if it is
even, r′ ≥ r + 24 (each 12-step is odd), so ℓ₀(r′) − ℓ₀(r) ≥ 2s and ℓ₀(r′) − 2s + 2 > ℓ₀(r): disjoint. ∎

**Lemma 5.2.** |𝐂_a| ≥ N_a − Θ_a.

*Proof.* digit = Y + [Y ≥ θ(r)] is injective on each column. Two distinct values Y < Y′ (Lemma 5.1) give equal digits
only if Y′ = Y + 1, Y ≥ θ(r) ≥ θ_min and Y′ < θ(r′) ≤ θ_max; Y′ ∈ [θ_min + 1, θ_max − 1] determines the pair. ∎

**Lemma 5.3.** Under H2, |𝐒| = N_S. *Proof.* Inside a lane the rows are consecutive blocks of m values (Lemma 4.3) and
the lane is shorter than p, so its X₁-values are distinct. The digit is X₁ (half 0; p − 1 ↦ p) or X₁ + 1 (half 1), so
every digit lies within distance 1 of its X₁ (circularly, p ↦ p − 1 + 1); two lanes at circular distance ≥ 2 give
disjoint digit sets, and within a half the map is injective. ∎

**Lemma 5.4 (the lane bound).** Under H, G ≥ L(k) := N_S + ΣN_a − ΣΘ_a − Σ_{cube lane ℓ, square lane σ} |Ext′(ℓ) ∩ Ext′(σ)|
− Σ_{cube lanes ℓ, ℓ′ in different thirds} |Ext′(ℓ) ∩ Ext′(ℓ′)|, Ext′ = extents enlarged by one at the top (digit space).

*Proof.* G = |𝐒| + |𝐂| − |𝐒 ∩ 𝐂|, |𝐂| ≥ Σ|𝐂_a| − Σ_{a<a′}|𝐂_a ∩ 𝐂_a′|, every digit of a lane lies in its Ext′. ∎

(`lanebound.py` subtracts 6 from N_S for the X₁ = 0 positions, which is conservative.)

## 6. The finite range

**k = 27** (canonical: j = 8, m = 1280, s = 20234, V = 307, δ = 1785, J = 2, ρ = 663): G is computed exactly from
Lemmas 4.1 and 4.3 (`union2.py`; the same number by `union.py`, row by row, and by the real digits on the used
positions from the formulas, `k3f_27.out`): **G = 101,276,666 ≥ 3b/4 = 100,663,296** (margin 613,370 = 0.0046b). Decomposition:
N_S = 51,434,827, |𝐂| = 70,710,183 (of N_C = 76,605,924 used cube positions), |𝐒 ∩ 𝐂| = 20,868,344. Here H holds but
L(27) = 0.584b is far too weak (the quadratic term C(r, 2) makes lane extents 37 % longer than the bands at
m/s = 0.063), so the exact union is needed. G is the size of an explicit finite set of integers (Lemma 3.3); computing
it is the proof at k = 27.

**29 ≤ k ≤ 41** (admissible): `lanebound.py` checks H(k) and computes L(k) exactly (O(1) lane extents per k):
L(k)/b = 0.7628 (29), 0.7842 (30), 0.7933 (31), 0.7686 (33), 0.7899 (34), 0.8005 (35), 0.8183 (37), 0.8102 (38),
0.8130 (39), 0.8289 (41), all ≥ 3/4. The same holds for every admissible k ≤ 2000 (`check.out` F2,
`lanebound_29_420.out`), redundantly with §7.

## 7. The analytic range

**Theorem 7.1.** For every admissible k ≥ 42 the canonical member satisfies H(k) and L(k) ≥ 3b/4.

*Proof.* Put U = p/180, x = m/b^{1/3} ∈ [1/6, 8/3) (canonical window), so s ≤ b/(5m) and m ≤ (8/3)b^{1/3}.
Let η* = 3m² + 5s + 5m + 7.

*(a) Ideal bands (units U, on the circle of length 180).* Third 0: [8, 11] + 15ρ; third 2: [14, 17] + 15ρ (ρ < 12);
third 1: [2, 8] + 30ρ′ (ρ′ < 6); square half 0: [10, 22] + 60κ, half 1: [50, 62] + 60κ (κ < 3). The square–cube
overlap is 10 per 60, total 30U = p/6; among pairs (cube lane, square lane) and (cube lanes of different thirds)
exactly 27 meet or touch (15 square–cube, 12 cube–cube touching at one point), all others are ≥ 1U apart; lanes of
one third and the square lanes are ≥ 8U apart (`check.out` G1).

*(b) Every Ext′ lies in its ideal band enlarged by η* on both sides.* Facts used: |a − 8U|, |c − 14U| ≤ 2.5;
E ≤ p/5 = 36U; e₀ ≤ s + 12V + 5, e₁ ≤ s + 6m, 0 < e₂ ≤ s + 5 (Lemma 1.1(iii)); r ≤ m − 1; ρ/12 + t = r/12 for r = 12t + ρ.
Third 0, lane ρ: lower end ℓ₀(r_f) − 2(s − 1) ≥ a + ρv₀ − 2s ≥ 8U + 15ρU − 2s − 3 (ρv₀ = 15ρU + ρe₀/12);
upper end ℓ₀(r_l) + 1 = a + 15ρU + r_l e₀/12 + C(r_l, 2) + 1 ≤ 8U + 15ρU + 3.5 + (E + 12m² + 5m)/12 + m²/2
≤ 11U + 15ρU + 1.5m² + m + 4. Third 2: lower ≥ c ≥ 14U + 15ρU − 3; upper ℓ₂(r_l) + s ≤ 14U + 15ρU + 3 + E/12 + m/2 +
m²/2 + s ≤ 17U + 15ρU + s + 0.5m² + m + 3. Third 1: w₁ = (5p − e₁)/6, so the anchors d + ρw₁ ≡ d − ρp/6 − ρe₁/6, and by
Lemma 2.4 d ≡ −a − c + (V² + λp)/3 − 3s − 1 (λ ∈ {0, 1, 2}); hence the six anchors are ≡ −22U − 30ρ′U + ε_ρ (mod p) with
ρ′ ≡ ρ − 2λ (mod 6) (a permutation) and |ε_ρ| ≤ 5 + V²/3 + 3s + 1 + 5e₁/6 ≤ m²/3 + 3.84s + 5m + 6. The lane is
[anchor − t_l e₁ − 2C(r_l, 2), anchor + s] with t_l e₁ ≤ (m − 1)e₁/6 ≤ E/6 + m² ≤ 6U + m², so it lies in
[−28U − 30ρ′U − |ε| − 2m², −22U − 30ρ′U + |ε| + s]: deviation ≤ 2.34m² + 3.84s + 5m + 6. Square half 0:
2h = (2v₀ + 2κ₀p)/3 and 2v₀/3 = 10U + e₀/18, st = (m + 2Jp)/3, so y_{0,ℓ} ≡ 10U + 60κU + e₀/18 + ℓm/3 with κ ≡ κ₀ + Jℓ
(a permutation of 0, 1, 2), length n_ℓ m ≤ E/3 + m: deviations ≤ s/18 + 2.4m + 2. Half 1: 2z = (−2(v₂ + m) + 2κ₂p)/3,
2(v₂ + m)/3 = 10U + e₂/18 + 2m/3, so y_{1,ℓ} ≡ −10U + 60κU + (s − ℓ)m/3 − e₂/18 − 1; the digit extent
[y_{1,ℓ} − n_ℓ m + 2, y_{1,ℓ} + 1] lies in [−10U + 60κU − m − s/18 − 1, 2U + 60κU]. All deviations are ≤ η*.
(`asym_29_420.out`: confirmed on data for every admissible 29 ≤ k ≤ 420.)

*(c) Hypotheses.* H1a is Lemma 4.2. Since 2η* + 2 < U (⟸ (6x² + 2/x + …)b^{2/3} < b/180, true for b^{1/3} ≥ 2¹⁴),
(a) and (b) give H1c and H2 (gaps ≥ 8U), and H1b (third-0 extents lie in [8U − η*, 176U + η*] ⊂ (0, p)).

*(d) Count.* N_S ≥ 2E − 18s − 6, ΣN_a ≥ 3E − 54s, ΣΘ_a ≤ 4m. By (a), (b): every pair meeting in the enlarged picture is
one of the 27, and |I⁺ ∩ J⁺ ∩ ℤ| ≤ |I ∩ J| + 2η* + 2. So the subtracted overlaps are ≤ p/6 + 27(2η* + 2). With
5E = p − 45b/m − 5V ≥ p − 45b/m − 5m:

L(k) ≥ 5p/6 − 45b/m − 72s − 9m − 54η* − 60 = 5p/6 − 45b/m − 342s − 162m² − 279m − 438.

L ≥ 3b/4 ⟺ 45b/m + 342s + 162m² + 279m + 438 ≤ (b − 10)/12. With s ≤ b/(5m) the left side is ≤ (113.4/x + 162x²)b^{2/3}
+ 744b^{1/3} + 438 ≤ 1195·b^{2/3} + 744b^{1/3} + 438 on x ∈ [1/6, 8/3]. For b^{1/3} ≥ 2¹⁴ (k ≥ 42) this is
< b/12 − 1: 1195·2^{28}·… (`check.out` G2 also evaluates the exact inequality for 42 ≤ k ≤ 2000). ∎

## 8. Below k₀ = 27

`table.out` (`table.py`): for each admissible k, the best proved count G over the members searched (all j ∈ 𝒥(k)
with s ≥ 2; for k ≤ 18 all 1800 phase pairs per j with m ≤ 16384, for 19 ≤ k ≤ 26 every third pair (200) plus the
canonical one; larger m at canonical phases), and for k ≤ 22 the exact D of that best member by big integers.

| k | best G/b (this family, proved) | exact D/b of that member | covered elsewhere |
|---|---|---|---|
| 9, 10 | no member (s < 2 for every j) | — | no |
| 11 | 0.2988 | 0.3691 | no |
| 13 | 0.5801 | 0.5892 | **C6M** (2¹³ − 1 prime) |
| 14 | 0.6145 | 0.6204 | no |
| 15 | 0.5640 | 0.5686 | no |
| 17 | 0.6401 | 0.6473 | **C6M** |
| 18 | 0.6523 | 0.6574 | no |
| 19 | 0.6638 | 0.6641 | **C6M** |
| 21 | 0.6621 | 0.6696 | no |
| 22 | 0.6643 | 0.6646 | no |
| 23 | 0.6729 | — | no |
| 25 | 0.7269 | — | no |
| 26 | 0.7360 | — | no |
| 27 | 0.7546 (canonical) | — | **this proof** |

So: **3b/4 is attained by an explicit poly(b) root for every admissible k ≥ 27 (this proof) and for k = 13, 17, 19 (C6M;
k = 31 is in both).** The admissible k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26} (and 3, 5, 6, 7) remain without a
root; for them the constructive form of conjecture 6 is not settled by this work. The family's count is below 3/4 there
because the length loss 45/m and the windows (72s/b ≈ 14.4/m) are too large when m must also be ≪ s; the
measured gap D − G is 0.3–1 % and would not close it. (The selection by G over the full grid was not run for
19 ≤ k ≤ 26; a member of the full grid could in principle do better than the 200-pair subset, but the subset maximum is
≥ 0.014 below 3/4 at every such k.)

## 9. Error budget at k₀ and as k grows

The ideal value is 5/6 = 0.83333 (packing of §7(a), all positions used, E = p/5). Losses, in units of b:

| k | m | length 45b/m·(1/b) | windows 72s/b | overlaps beyond p/6 (incl. cube–cube) | carries | result |
|---|---|---|---|---|---|---|
| 27 (G, exact) | 1280 | 0.0352 | 0.0109 | +0.0439 (cube values repeated across lanes/thirds, m/s = 0.063) − 0.0112 (square–cube overlap 0.1555 < p/6) | (included) | G = 0.75457 |
| 29 (L) | 640 | 0.0703 | 0.0209 | −0.0208 (square–cube overlap 0.1459 < p/6: shorter bands overlap less) | 0.00001 | L = 0.76285 |
| 33 (L) | 640 | 0.0703 | 0.0209 | −0.0265 | 0 | L = 0.76862 |
| 42 (Thm 7.1) | 15360 | 0.0029 | 0.0009 | ≤ 0.0122 (= 54η*/b) | 0 | ≥ 0.81727 (L = 0.83021) |
| 61 (Thm 7.1) | 2621440 | 0.00002 | 0.00001 | ≤ 0.0005 | 0 | ≥ 0.83281 |

Both parities and every residue of k mod 4 are in the table of `lanebound_29_420.out`; the parameters that change
with k mod 4 are j's residue class (hence m oscillates in a factor-16 window: L/b is lowest, 0.763–0.769, for
k ≡ 1 mod 4 with m = 640 at k = 29, 33), J (odd k) and t (the head). As k → ∞ the analytic bound is
5/6 − O(b^{−1/3}): at most (1195 + o(1))·b^{−1/3} below 5/6 (Theorem 7.1's proof), and L/b → 5/6 (0.83327 at k = 63).
