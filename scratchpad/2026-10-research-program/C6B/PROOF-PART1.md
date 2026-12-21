# Theorems A1/A2, Part 1: the three-lane members, lemmas 1 to 6 (both ℓ₀ = ±1)

*Interface written 2026-12-21 17:12 UTC (`date -u`). Proof sections below written after it; see the status table.*

Notation as in `C6A/PROOF.md` §0: b = 2ᵏ, p = b − 1, L = ⌊(b + 3)/5⌋, C(r, 2) = r(r − 1)/2, digit_y(x) = ⌊x/bʸ⌋ mod b,
ℓ(x) = number of base-b digits. **k is odd throughout**, so 2ᵏ ≡ 2 (mod 3), p ≡ 1 (mod 3), 3 is invertible mod p and
3⁻¹ denotes its inverse in ℤ/p. ℓ₀ ∈ {−1, 1} (ℓ₀ = −1: the member of A1; ℓ₀ = 1: the member of A2); Lemmas 1–5 hold
for every integer ℓ₀, Lemma 6 (iii)–(iv) are stated for ℓ₀ = ±1.

## Interface

*(The statements Part 2 builds on. The member, its parameters, "used position" and the conditions (C) are defined in §1
(Lemma 1); Lemmas 3, 5, 6 hold for every member in the sense of §1 that satisfies (C), for all phases a, c ∈ [0, p);
Lemma 1 (§1) proves (C) for the canonical member of every odd k ≥ k₀.)*

**Recalled from §1.** m = 5·2ʲ, F = (p − 6·2^{k−j})/5, s = ⌊F/m⌋, E = sm, V = F − E (odd, 1 ≤ V ≤ m − 1);
J ∈ {1, 2}, Jp ≡ m (mod 3), D\* = (Jp − m)/3; e₀ = least integer ≥ s + 3V with e₀ ≡ 2 (mod 3); v₀ = (p + e₀)/3,
v₂ = v₀ − V, e₂ = e₀ − 3V = 3v₂ − p (so s ≤ e₂ ≤ s + 2, e₀ = e₂ + 3V); v₁ᶜ = p − 1 − v₀ − v₂, w₁ = v₁ᶜ + 1 = p − v₀ − v₂
(3w₁ = p − e₀ − e₂); h, z ∈ [0, p) with 3h ≡ v₀, 3z ≡ −(v₂ + m) (mod p); **block slopes λ = (λ₀, λ₁, λ₂) =
(ℓ₀, −2 − 2ℓ₀, ℓ₀ + 2)**, i.e. (−1, 0, 1) for ℓ₀ = −1 and (1, −4, 3) for ℓ₀ = 1; a, c ∈ [0, p) the two free phases;
o = L − 3 − E, ρ = o mod m, ρ₂ = 2o mod m. A(X) = Σ_{ι=0}^{s} A_ι X^ι with p·n = c\*p³b^{L−3} + b^E·A(b^{−m}); B = bᵐ;
W_t = Σ_{ν≤t}[A³]_ν B^{t−ν} mod p³ (0 ≤ t ≤ 3s), W′_t = Σ_{ν≤t}[A²]_ν B^{t−ν} mod p² (0 ≤ t ≤ 2s). Position t = a·s + i
(0 ≤ i < s) is *third a* (cube) or *half a* (square), *block* i.
**Used positions.** Cube position y = 3E − (as + i)m − 1 − r (0 ≤ r < m) is used iff r ∉ X_a, where X₂ = [m − 9, m − 1],
X₁ = X₂ ∪ {(m − 1 − ρ − δ) mod m : 0 ≤ δ < 9}, X₀ = X₁ ∪ {(m − 1 − ρ₂ − δ) mod m : 0 ≤ δ < 9}. Square position
2E − (hs + i)m − 1 − r is used iff r ∉ Y_h, Y₁ = [m − 6, m − 1], Y₀ = Y₁ ∪ {(m − 1 − ρ − δ) mod m : 0 ≤ δ < 6}, and, in
half 1, the value X of Lemma 5(b) is not 0. (So |X₀| ≤ 27, |X₁| ≤ 18, |X₂| = 9, |Y₀| ≤ 12, |Y₁| = 6, and at most one
position per block of half 1 is dropped for X = 0.)
**Conditions (C):** (C0) j ≥ 3 and s ≥ 2; (C1) o ≥ 0; (C2) 2s + 12m + 8 ≤ p; (C3) s + 1 + 2c\* < b/2.

**Lemma 3 (prefix residues).** Put U₀ = 1 + p·v₀, U₁ = (p − 2) + p·v₁ᶜ, U₂ = 1 + p·v₂ (both base-p digits of each in
[0, p)) and

  **d := (V²·3⁻¹ − 2s − 1 − a − c) mod p.**

Then for 0 ≤ i < s, modulo p³ (the p²-coefficients read mod p):

  W_i ≡ U₀ + p²·((a + λ₀ i) mod p),  W_{s+i} ≡ U₁ + p²·((d + λ₁ i) mod p),  W_{2s+i} ≡ U₂ + p²·((c + λ₂ i) mod p),

and W_{3s} ≡ 0. (Anchor identity: a + c + d ≡ V²·3⁻¹ − 2s − 1 (mod p); as real numbers (when V² < p) V²·3⁻¹ mod p = (V² + λ′p)/3
with λ′ ∈ {0, 1, 2} the residue making V² + λ′p divisible by 3.)
*Square* (C6A Lemma 2.3, statement unchanged): with st = (m + 2Jp)/3 ∈ ℤ, for 0 ≤ i < s, modulo p²:
W′_i ≡ 1 + p·y_{0,i}, y_{0,i} = (2h + i·st) mod p; W′_{s+i} ≡ (p − 1) + p·y_{1,i}, y_{1,i} = (y_{1,0} − i·st) mod p,
y_{1,0} = (2z + (s − 1)·st + m − 1) mod p; and W′_{2s} ≡ 0. Note 3·st ≡ m (mod p).

**Lemma 5 (columns).** (a) *Cube.* At a used position y = 3E − (as + i)m − 1 − r of third a:

  digit_y(n³) = Y + [Y ≥ θ_a(r)],  Y = (x_a(r) + λ_a·i) mod p,  x_a(r) = (w_{a,0} + φ_a(r)) mod p,

with (w_{0,0}, w_{1,0}, w_{2,0}) = (a, d, c), φ₀(r) = r·v₀ + C(r, 2), φ₂(r) = r·v₂ + C(r, 2), φ₁(r) = r·w₁ − 2C(r, 2), and
θ₀(r) = p − v₀ − r, θ₂(r) = p − v₂ − r, θ₁(r) = p − 1 − v₁ᶜ + 2r. So every cube digit at a used position is Y or Y + 1,
an integer in [0, p].
(b) *Square.* At a used position 2E − (hs + i)m − 1 − r: half 0: digit = X + [X = p − 1] with X = (y_{0,i} + r) mod p;
half 1: digit = X + 1 with X = (y_{1,i} − r) mod p (X ≠ 0 at used positions).
(c) *Merges.* Let S be a set of used positions of cube third a on which Y is injective, and θ_min, θ_max the least and
largest θ_a(r) over the rows r met by S. Then the digits at S take at least |S| − max(0, θ_max − θ_min − 1) distinct
values; θ_max − θ_min ≤ m − 1 for a = 0, 2 and ≤ 2(m − 1) for a = 1. (Half 0, resp. half 1, of the square: digit ↦ value
is injective in X.)

**Lemma 6 (lanes).** Write r = 3t + ρ with ρ ∈ {0, 1, 2} (the *lane* ρ of third a). Define the integers

  ℓ₀(r) = a + ρ·v₀ + t·e₀ + C(r, 2),  ℓ₂(r) = c + ρ·v₂ + t·e₂ + C(r, 2),  ℓ₁(r) = d + ρ·w₁ − t·(e₀ + e₂) − 2C(r, 2).

(i) x_a(r) ≡ ℓ_a(r) (mod p), so the pre-carry value of Lemma 5 is Y = Ŷ_a(i, r) mod p with the *lifted value*
Ŷ_a(i, r) := ℓ_a(r) + λ_a·i ∈ ℤ.
(ii) ℓ₀(r + 3) − ℓ₀(r) = e₀ + 3r + 3, ℓ₂(r + 3) − ℓ₂(r) = e₂ + 3r + 3, ℓ₁(r) − ℓ₁(r + 3) = e₀ + e₂ + 6r + 6. These are
≥ s, ≥ s, ≥ 2s; the first two are ≡ 2 (mod 3) (3 ∤ e₀, e₂), the third is odd. So along a lane ℓ₀, ℓ₂ increase and ℓ₁
decreases strictly.
(iii) Fix a third a and a lane ρ, and any set R of rows r ∈ [0, m) with r ≡ ρ (mod 3). If λ_a ≠ 0 (that is: always for
a = 0, 2, and a = 1 when ℓ₀ = 1, λ₁ = −4), the map (r, i) ↦ Ŷ_a(i, r) is injective on R × [0, s). The cases:
λ_a = ±1 (third 0 for ℓ₀ = ±1, third 2 for ℓ₀ = −1): columns are intervals of s consecutive integers whose ends move by
≥ s; λ₂ = 3 (ℓ₀ = 1): steps ≥ s and ≢ 0 (mod 3); λ₁ = −4 (ℓ₀ = 1): steps ≥ 2s and odd.
(iv) If λ₁ = 0 (ℓ₀ = −1), Ŷ₁(i, r) = ℓ₁(r) for every i, and r ↦ ℓ₁(r) is injective on each lane.
(v) Lifted lane images: for λ_a > 0 (a = 0 or 2), the lane's values lie in [ℓ_a(r_f), ℓ_a(r_l) + λ_a(s − 1)]; for
λ₀ = −1 in [ℓ₀(r_f) − (s − 1), ℓ₀(r_l)]; for a = 1 in [ℓ₁(r_l) + min(0, λ₁)(s − 1), ℓ₁(r_f)] (r_f, r_l = least and
largest row of R). If that interval has at most p integers, Y is injective on the lane's positions R × [0, s)
(when λ_a ≠ 0), resp. r ↦ Y is injective (λ₁ = 0). The digits of the lane then lie in that interval enlarged by one at
the top, reduced into [0, p] by subtracting a multiple of p from each lifted value Ŷ (digit = (Ŷ mod p) or that + 1).
(vi) *Square lanes* (C6A Lemma 4.3): for i = ℓ + 3u (ℓ ∈ {0, 1, 2}), y_{0,i} ≡ 2h + ℓ·st + u·m and
y_{1,i} ≡ y_{1,0} − ℓ·st − u·m (mod p).

## Interface changes

- 2026-12-21 17:19 UTC (`date -u`), Lemma 3, the parenthesis "Anchor identity": its real form "V²·3⁻¹ mod p = (V² + λ′p)/3" needs V² < p (otherwise the right side is only ≡ the left side mod p). Added as a hypothesis; it holds for the canonical member (Lemma 1(viii)) and for every member tested. The congruence a + c + d ≡ V²·3⁻¹ − 2s − 1 is unchanged. The text above is edited only by inserting "(when V² < p)".

## Status

| item | status |
|---|---|
| Lemma 1 (parameters, facts, conditions (C) for the canonical member) | **proved** for every odd k ≥ 27 (analytic); k = 21, 23, 25 by exact evaluation of four inequalities (§1, §7); **k₀ = 21, explicit**. No canonical member at k = 17, 19 (the window forces j ≤ 2, not admissible). |
| Lemma 2 (n ∈ I_b) | **proved** for every member satisfying (C) with k ≥ 21 |
| Lemma 3 (prefix residues, cube and square) | **proved**, every integer ℓ₀, every member with (C0), (C2) |
| Lemma 4 (digit from the orbit; margins ≥ p²/2; tail) | **proved** under (C) |
| Lemma 5 (columns, square digits, merges) | **proved** under (C) |
| Lemma 6 (lanes; injectivity for ℓ₀ = 1 and ℓ₀ = −1) | **proved** (needs only the facts of Lemma 1) |
| numerical checks of every statement at k = 17, 19, 21, 23, both ℓ₀, two phase pairs | **all pass** (§7) |

Nothing in Part 1 depends on the phases a, c beyond a, c ∈ [0, p); nothing here bounds extents or counts digits
across lanes or thirds (that is Part 2).

## 1. The member (blueprint lemma 1)

**Definition.** Let k ≥ 5 be odd, ℓ₀ an integer (±1 below), a, c ∈ [0, p).

| symbol | definition |
|---|---|
| 𝒥₆(k) | {j ∈ [3, k) : 5 ∣ p − 6·2^{k−j}} |
| m, F, s, E, V | m = 5·2ʲ, F = (p − 6·2^{k−j})/5, s = ⌊F/m⌋, E = sm, V = F − E ∈ [0, m) |
| J, D\* | J ∈ {1, 2} with Jp ≡ m (mod 3); D\* = (Jp − m)/3 |
| e₀, v₀, v₂, e₂ | e₀ = least integer ≥ s + 3V with e₀ ≡ 2 (mod 3); v₀ = (p + e₀)/3; v₂ = v₀ − V; e₂ = e₀ − 3V |
| v₁ᶜ, w₁ | v₁ᶜ = p − 1 − v₀ − v₂, w₁ = v₁ᶜ + 1 |
| h, z, κ₀, κ₂, β | h, z ∈ [0, p), 3h ≡ v₀, 3z ≡ −(v₂ + m) (mod p); κ₀ = (3h − v₀)/p, κ₂ = (v₂ + m + 3z)/p; β = C(m, 2) |
| λ | (λ₀, λ₁, λ₂) = (ℓ₀, −2 − 2ℓ₀, ℓ₀ + 2) |
| T | in ℤ/p, least residues: T₀ = (a − κ₀ − 3h²)·3⁻¹; T_s = (−κ₂ − m·v₂ − β − c − λ₂(s − 1) + 3z²)·3⁻¹; T_ι = (ℓ₀ − m·v₀ − β − J − 6h·D\* − 3(ι − 1)D\*²)·3⁻¹ for 1 ≤ ι < s |
| H | H₀ = h, H_ι = D\* (0 < ι < s), H_s = z |
| c\* | c\* = ⌊b^{1/5}⌋ if k ≡ 1 (mod 4), ⌊b^{2/5}⌋ if k ≡ 3 (mod 4) (C6A's head, t = 1/5, 2/5) |
| o, ρ, ρ₂ | o = L − 3 − E, ρ = o mod m, ρ₂ = 2o mod m |

**n = c\*·p²·b^{L−3} + (b^E − 1)/p + Σ_{ι=0}^{s} (H_ι + p·T_ι)·b^{E−ιm}.**

A *member* is this n for some j ∈ 𝒥₆(k), some ℓ₀ and phases a, c. The **canonical member** takes the unique
j ∈ 𝒥₆(k) with **b/216 ≤ m³ < 512·b/27** (C6A's window), ℓ₀ = −1 (A1) or 1 (A2), and phases chosen by Part 2.
This is the parameter set of `AGENDA/br.py setup(k, j, gam=6, q=3, j0=1, ell0, t=0)` (same e₀, v₀, T, d, head; br.py
rounds a, c from fractions of p), except that br.py does not fix the window for j: the design runs used j = 9 at
k = 29, 33 and j = 10 at k = 31; the canonical j is 5, 9, 6 there (k = 29, 33, 31). Lemmas 2–6 hold for every member
satisfying (C), whatever j.

**Lemma 1.** Let k ≥ 5 be odd and j ∈ 𝒥₆(k), any ℓ₀, a, c.
(i) 𝒥₆(k) = {j ∈ [3, k) : j ≡ 1 (mod 4)} if k ≡ 1 (mod 4) and {j ∈ [3, k) : j ≡ 2 (mod 4)} if k ≡ 3 (mod 4); for j ≥ 3,
p − 6·2^{k−j} > 0. For every odd k ≥ 21 the canonical j exists, is unique, and j ≥ 3.
(ii) mF = (2ʲ − 6)p − 6, so **mF ≡ −6 (mod p)**; 6·2^{k−j} = 30b/m and 5F = p − 30b/m.
(iii) **V is odd**, 1 ≤ V ≤ m − 1; J = 1 if j is odd, J = 2 if j is even; D\* ≥ 1.
(iv) s + 3V ≤ e₀ ≤ s + 3V + 2, **s ≤ e₂ ≤ s + 2**, e₀ = e₂ + 3V; **e₀ ≡ e₂ ≡ 2 (mod 3)** (so 3 ∤ e₀, e₂); **e₀ + e₂ is
odd**; 3v₂ = p + e₂, 3w₁ = p − e₀ − e₂, e₀ + e₂ ≤ 2s + 3m + 1.
(v) **p/3 < v₂ < v₀ ≤ p/3 + (s + 3m − 1)/3**; v₀ + v₂ = (2p + e₀ + e₂)/3 ≥ 2p/3.
(vi) Under (C2): v₀ + m + 1 ≤ p/2; v₁ᶜ − 2(m − 1) ≥ 2 (in particular 0 ≤ v₁ᶜ < p); 0 < v₂ + m < p, so z ≥ 1.
(vii) Under (C2): **every A_ι > 0**, where A_ι = pH_ι + p²T_ι + [ι = 0] − [ι = s]; moreover A_ι < p³, and
0 ≤ H_ι + pT_ι < p².
(viii) For the canonical member and every odd k ≥ 21: (C0)–(C3) hold, and with B₃ = b^{1/3}:
B₃/6 ≤ m < (8/3)B₃, s ≤ b/(5m) ≤ (6/5)B₃², s > F/m − 1, 5E ≥ p − 30b/m − 5(m − 1), 6b/m − 3 < o < 6b/m + m,
c\* ≤ b^{2/5}, V² < p.

*Proof.* (i) 6 ≡ 1 (mod 5), so 5 ∣ p − 6·2^{k−j} ⟺ 2ᵏ − 1 ≡ 2^{k−j} (mod 5). k ≡ 1 (mod 4): 2ᵏ ≡ 2, so the
condition is 2^{k−j} ≡ 1, i.e. 4 ∣ k − j, j ≡ 1 (mod 4). k ≡ 3: 2ᵏ ≡ 3, condition 2^{k−j} ≡ 2, i.e. k − j ≡ 1 (mod 4),
j ≡ 2 (mod 4). For j ≥ 3, 6·2^{k−j} ≤ (3/4)b < b − 1. The window is m ∈ [B₃/6, 8B₃/3), i.e.
j ∈ [log₂(B₃/30), log₂(8B₃/15)), a half-open interval of length log₂ 16 = 4, so it contains exactly one integer of
each residue class mod 4. For k ≥ 21, B₃ ≥ 128 > 120, so m ≥ B₃/6 > 20 and j ≥ 3; also j < log₂(8B₃/15) < k.
(ii) m·F = 2ʲ(p − 6·2^{k−j}) = 2ʲp − 6·2ᵏ = 2ʲp − 6(p + 1). And 6·2^{k−j} = 6·5·2ᵏ/m.
(iii) p is odd and 6·2^{k−j} even, so 5F and F are odd; E = sm is even (m even), so V = F − E is odd, V ≥ 1; V < m
by the definition of s. p ≡ 1 (mod 3) (k odd), so Jp ≡ J and the condition is J ≡ m = 5·2ʲ ≡ 2(−1)ʲ (mod 3): 1 for j
odd, 2 for j even. Jp − m ≥ p − m > 0 and 3 ∣ Jp − m, so D\* ≥ 1.
(iv) e₀ is the least of three consecutive integers s + 3V, s + 3V + 1, s + 3V + 2 lying in the class 2 mod 3. Then
p + e₀ ≡ 1 + 2 ≡ 0 (mod 3), so v₀ ∈ ℤ, and 3v₂ = 3v₀ − 3V = p + e₀ − 3V = p + e₂. e₂ = e₀ − 3V ∈ [s, s + 2],
e₂ ≡ e₀ ≡ 2 (mod 3). e₀ + e₂ = 2e₀ − 3V ≡ V ≡ 1 (mod 2). 3w₁ = 3p − 3v₀ − 3v₂ = 3p − (p + e₀) − (p + e₂).
e₀ + e₂ = 2e₂ + 3V ≤ 2s + 4 + 3(m − 1).
(v) v₂ = (p + e₂)/3 > p/3 since e₂ ≥ s ≥ 0 (and > 0 as s ≥ 2); v₂ = v₀ − V < v₀; v₀ = (p + e₀)/3 with
e₀ ≤ s + 3(m − 1) + 2.
(vi) 6(v₀ + m + 1) = 2p + 2e₀ + 6m + 6 ≤ 2p + 2s + 12m + 4 ≤ 3p by (C2). v₁ᶜ − 2(m − 1) = (p − e₀ − e₂)/3 − 1 − 2m + 2
≥ (p − 2s − 3m − 1)/3 + 1 − 2m ≥ 2 ⟺ p ≥ 2s + 9m + 4, implied by (C2). v₁ᶜ ≤ p − 1 − 2p/3 < p. 0 < v₂ + m ≤ v₀ + m < p.
z = 0 would need p ∣ v₂ + m; impossible.
(vii) T_ι, H_ι ∈ [0, p) (h, z < p, D\* = (Jp − m)/3 < p). A₀ = 1 + ph + p²T₀ ≥ 1; for 0 < ι < s,
A_ι = pD\* + p²T_ι ≥ p; A_s = −1 + pz + p²T_s ≥ p − 1 by (vi). A_ι ≤ 1 + p(p − 1) + p²(p − 1) < p³; H_ι + pT_ι ≤
(p − 1) + p(p − 1) < p².
(viii) Canonical m: B₃/6 ≤ m < 8B₃/3 is the window. s ≤ F/m < (b/5)/m ≤ (6/5)B₃². 5E = 5F − 5V ≥ p − 30b/m − 5(m − 1).
o = L − 3 − F + V; L − p/5 = ⌊(b + 3)/5⌋ − (b − 1)/5 ∈ [0, 4/5] (b ≢ 1 mod 5 for odd k: b ≡ 2 or 3), F = p/5 − 6b/m,
so o ∈ [6b/m − 3 + V, 6b/m − 3 + 4/5 + V], which gives the bounds (1 ≤ V ≤ m − 1). c\* ≤ b^{2/5} by definition. V² ≤ (m − 1)² < (64/9)B₃² < p for B₃ ≥ 128.
(C1): o > 6b/m − 3 ≥ (6/5)·2^{k−j} − 3 > 0 as k − j ≥ 2. For k ≥ 27 (B₃ ≥ 512): 30b/m ≤ 180B₃² ≤ (180/512)b < 0.36b,
so F > (0.64b − 1)/5 > 0.12b and F/m > 0.12b/((8/3)B₃) = 0.045B₃² ≥ 11000, so s ≥ 2 (C0, with j ≥ 3 from (i));
(C2): 2s + 12m + 8 < 2.4B₃² + 32B₃ + 8 ≤ B₃³ − 1 = p, since B₃ ≥ 512 gives B₃³ ≥ 512B₃² > 2.4B₃² + 32B₃ + 9;
(C3): s + 1 + 2c\* < 1.2B₃² + 1 + 2B₃^{6/5} < B₃³/2 for B₃ ≥ 512 (each of the three terms is < B₃³/6).
For k = 21, 23, 25 the canonical j is 5, 6, 5 and (C0)–(C3) are checked by exact evaluation (§7: s = 2129, 4751,
34078; 2s + 12m + 8 = 6186, 13350, 70084 ≤ p; s + 1 + 2c\* = 2166, 5928, 34143 < b/2; o = 78788, 157399, 1258404 ≥ 0).
∎

*Remarks.* (a) The facts the blueprint asks for are (iii)–(vii): V odd; 3 ∤ e₀, e₂; e₀ + e₂ odd; v₂ < v₀ ≤ p/3 + O(s + m)
(and v₂ > p/3); A_ι > 0. (b) At k = 17 and 19 the window contains j = 1 resp. 2 only, which is not admissible
(p < 6·2^{k−j}); the design's members there (j = 5, 6) are members in the sense above and satisfy (C) (§7), so the
lemmas apply to them, but they are not canonical. (c) As k → ∞ the canonical member has m ≍ b^{1/3}, s ≍ b^{2/3},
o ≍ b^{2/3}, 5E = p − O(b^{2/3}).

## 2. n ∈ I_b (blueprint lemma 2)

**Lemma 2.** Let k ≥ 21 be odd and n a member with (C1). Then ℓ(n) = L, and ℓ(n²) + ℓ(n³) = b: (ℓ(n²), ℓ(n³)) =
(2L − 1, 3L − 2) if k ≡ 1 (mod 4), (2L − 1, 3L − 1) if k ≡ 3 (mod 4). So n ∈ I_b.

*Proof.* (This is C6A Lemma 1.2 with its two odd cases; its proof used of the tail only 0 ≤ H_ι, T_ι < p, which holds
here by Lemma 1(vii), so it is repeated in full.) Write n = c\*p²b^{L−3} + N₁ with N₁ = (b^E − 1)/p +
Σ(H_ι + pT_ι)b^{E−ιm}. Then 0 < N₁ < b^E + p²Σ_{ι≥0} b^{E−ιm} < b^E(1 + p² + 2p²/b) < b^{E+2} (as b² = p² + 2p + 1 and
2p²/b < 2p), and E + 2 ≤ L − 1 by (C1). Since c\* ≥ 2 and 2p² ≥ b², b^{L−1} ≤ c\*p²b^{L−3} ≤ n < c\*b^{L−1} + b^{L−1}
< (c\* + 2)b^{L−1} < b^L: ℓ(n) = L. Also n ≥ c\*p²b^{L−3} gives n³ ≥ c\*³p⁶b^{3L−9}.
*k ≡ 1 (mod 4):* b ≡ 2 (mod 5), L = (b + 3)/5, c\* = ⌊b^{1/5}⌋. b^{2L−2} ≤ n² < (c\* + 2)²b^{2L−2} < b^{2L−1} and
b^{3L−3} ≤ n³ < (c\* + 2)³b^{3L−3} < b^{3L−2}, using (c\* + 2)³ ≤ (b^{1/5} + 2)³ < b ⟸ b^{1/5} + 2 < b^{1/3}, true at
k = 21 (18.4 + 2 < 128) and for larger b since b^{1/3} − b^{1/5} increases. Lengths 2L − 1 and 3L − 2, sum 5L − 3 = b.
*k ≡ 3 (mod 4):* b ≡ 3 (mod 5), L = (b + 2)/5, c\* = ⌊b^{2/5}⌋ ≥ b^{2/5} − 1. n² as before ((c\* + 2)² < b ⟸
b^{2/5} + 2 < b^{1/2}: 337.8 + 2 < 1448 at k = 21, then monotone), so ℓ(n²) = 2L − 1. n³ ≥ c\*³p⁶b^{3L−9} ≥ b^{3L−2}
because c\*³p⁶ ≥ b⁷ ⟸ b^{1/5}(1 − b^{−2/5})³ ≥ (1 + 1/p)⁶ (≥ 18·0.99 vs ≤ 1.0001 at k ≥ 21); n³ < (c\* + 2)³b^{3L−3}
< b^{3L−1} since (b^{2/5} + 2)³ < b² ⟸ b^{2/5} + 2 < b^{2/3}. Lengths 2L − 1 and 3L − 1, sum 5L − 2 = b. ∎

## 3. Prefix residues (blueprint lemma 3)

Put u = 1 − Xˢ, so A = u + pH + p²T (Lemma 1(vii)), and p·n = c\*p³b^{L−3} + b^E·A(B^{−1}) with B = bᵐ: indeed
b^E·A(B^{−1}) = Σ_ι (pH_ι + p²T_ι)b^{E−ιm} + b^E − b^{E−sm}, and E = sm.

**Lemma 3.0 (coefficients; C6A Lemma 2.1 restated, its proof uses no value of T).** Modulo p³,
A³ ≡ u³ + 3p·u²H + 3p²(u²T + uH²), and modulo p², A² ≡ u² + 2p·uH. With 0 < ι < s:

| ν | [A³]_ν mod p³ | [A²]_ν mod p² |
|---|---|---|
| 0 | 1 + 3ph + 3p²(T₀ + h²) | 1 + 2ph |
| ι | 3pD\* + 3p²(T_ι + 2hD\* + (ι − 1)D\*²) | 2pD\* |
| s | −3 + 3p(z − 2h) + 3p²(T_s − 2T₀ + 2hz + (s − 1)D\*² − h²) | −2 + 2p(z − h) |
| s + ι | −6pD\* + 3p²(−2T_ι + 2(z − h)D\* + (s − 2ι)D\*²) | −2pD\* |
| 2s | 3 + 3p(h − 2z) + 3p²(T₀ − 2T_s + z² − 2hz − (s − 1)D\*²) | 1 − 2pz |
| 2s + ι | 3pD\* + 3p²(T_ι − 2zD\* − (s − 1 − ι)D\*²) | — |

*Proof.* (u + x)³ = u³ + 3u²x + 3ux² + x³ with x = pH + p²T; 3u²x = 3pu²H + 3p²u²T, 3ux² ≡ 3p²uH², x³ ≡ 0 (mod p³);
similarly (u + x)² ≡ u² + 2puH (mod p²). u² = 1 − 2Xˢ + X²ˢ, u³ = 1 − 3Xˢ + 3X²ˢ − X³ˢ. With H = h + D\*Σ_{0<ι<s}X^ι + zXˢ:
[H²]₀ = h², [H²]_ι = 2hD\* + (ι − 1)D\*², [H²]_s = 2hz + (s − 1)D\*², [H²]_{s+ι} = 2zD\* + (s − 1 − ι)D\*², [H²]_{2s} = z²;
deg T, deg H ≤ s. Reading off: e.g. at s + ι, [u²H] = H_{s+ι} − 2H_ι + 0 = −2D\*, [u²T] = −2T_ι,
[uH²] = [H²]_{s+ι} − [H²]_ι = 2(z − h)D\* + (s − 2ι)D\*²; at 2s + ι, [u²H] = H_ι = D\*, [u²T] = T_ι,
[uH²] = −[H²]_{s+ι}; the other rows likewise. ∎

**Proof of Lemma 3 (cube).** B = (1 + p)ᵐ ≡ 1 + mp + βp² (mod p³). For a residue U = u′ + pv′ (u′, v′ integers) and any w:
B(U + p²w) ≡ U + p²w + (B − 1)U and (B − 1)U ≡ mp·u′ + p²(m·v′ + β·u′) (mod p³). Below, "≡" is mod p³ and we use
3D\* = Jp − m, so 3pD\* = Jp² − mp and −6pD\* = 2mp − 2Jp², and the definitions 3T ≡ (numerator) of §1 (mod p, hence
3p²T ≡ p²·numerator mod p³).
*Start.* W₀ = [A³]₀ = 1 + p(3h) + 3p²(T₀ + h²) = 1 + p(v₀ + κ₀p) + p²(3T₀ + 3h²) ≡ U₀ + p²(κ₀ + 3T₀ + 3h²) ≡ U₀ + p²a.
*Third 0, 1 ≤ i < s.* W_i = BW_{i−1} + [A³]_i; with U₀ (u′ = 1, v′ = v₀) the increment is
mp + p²(mv₀ + β) + Jp² − mp + p²(3T_i + 6hD\* + 3(i − 1)D\*²) ≡ p²(mv₀ + β + J + 6hD\* + 3(i − 1)D\*² + 3T_i) ≡ p²ℓ₀ = p²λ₀.
*Third 1.* With U₁ (u′ = p − 2, v′ = v₁ᶜ): (B − 1)U₁ ≡ mp(p − 2) + p²(mv₁ᶜ − 2β) ≡ −2mp + p²(m + mv₁ᶜ − 2β). Adding
[A³]_{s+i} = 2mp − 2Jp² + 3p²(−2T_i + 2(z − h)D\* + (s − 2i)D\*²), the increment is p² times
m(1 + v₁ᶜ) − 2β − 2J − 6T_i + 6(z − h)D\* + 3(s − 2i)D\*². Insert −6T_i ≡ −2ℓ₀ + 2mv₀ + 2β + 2J + 12hD\* + 6(i − 1)D\*²
and m(1 + v₁ᶜ) = m(p − v₀ − v₂) ≡ −m(v₀ + v₂): the increment is p²(−2ℓ₀ + Γ′) with Γ′ := mV + 6(h + z)D\* + 3(s − 2)D\*²
(the i-terms cancel: 6(i − 1)D\*² + 3(s − 2i)D\*² = 3(s − 2)D\*²). **Γ′ ≡ −2 (mod p):** 3(h + z) = v₀ − v₂ − m + (κ₀ + κ₂)p
= V − m + κp, so 6(h + z)D\* ≡ 2(V − m)D\*; 3D\* ≡ −m gives 3(s − 2)D\*² ≡ −m(s − 2)D\*; so
Γ′ ≡ mV + D\*(2V − 2m − ms + 2m) = mV + D\*(2V − E), and 3Γ′ ≡ 3mV − m(2V − E) = m(V + E) = mF ≡ −6 (Lemma 1(ii)); 3 is
invertible, Γ′ ≡ −2. So the increment is p²(−2 − 2ℓ₀) = p²λ₁.
*Third 2.* With U₂ (u′ = 1, v′ = v₂) and [A³]_{2s+i}: increment p²(mv₂ + β + J + 3T_i − 6zD\* − 3(s − 1 − i)D\*²);
insert 3T_i ≡ ℓ₀ − mv₀ − β − J − 6hD\* − 3(i − 1)D\*²: p²(ℓ₀ − mV − 6(h + z)D\* − 3(s − 2)D\*²) = p²(ℓ₀ − Γ′) ≡ p²(ℓ₀ + 2)
= p²λ₂.
*Into third 1.* W_{s−1} ≡ U₀ + p²w, w = a + ℓ₀(s − 1). BW_{s−1} ≡ 1 + p(v₀ + m) + p²(w + mv₀ + β). In [A³]_s,
3p(z − 2h) = p(−v₂ − m + κ₂p − 2v₀ − 2κ₀p). The sum is −2 − p(v₀ + v₂) + p²(w + mv₀ + β + κ₂ − 2κ₀ + 3T_s − 6T₀ + 6hz
+ 3(s − 1)D\*² − 3h²), and U₁ = −2 − p(v₀ + v₂) + p², so W_s ≡ U₁ + p²w_{1,0} with
w_{1,0} ≡ w − 1 + mv₀ + β + κ₂ − 2κ₀ + 3T_s − 6T₀ + 6hz + 3(s − 1)D\*² − 3h². Insert 3T_s ≡ −κ₂ − mv₂ − β − c −
λ₂(s − 1) + 3z² and 6T₀ ≡ 2a − 2κ₀ − 6h²: w_{1,0} ≡ −a − c − 1 + (ℓ₀ − λ₂)(s − 1) + mV + 3(h + z)² + 3(s − 1)D\*², and
ℓ₀ − λ₂ = −2. In ℤ/p, 3(h + z)² = 3⁻¹(V − m + κp)² ≡ 3⁻¹(V − m)² and 3(s − 1)D\*² ≡ 3⁻¹(s − 1)m², so
3(w_{1,0} + a + c) ≡ −3 − 6(s − 1) + 3mV + (V − m)² + (s − 1)m² = 3 − 6s + V² + m(V + sm) = 3 − 6s + V² + mF
≡ V² − 6s − 3. Hence w_{1,0} ≡ V²·3⁻¹ − 2s − 1 − a − c = d.
*Into third 2.* W_{2s−1} ≡ U₁ + p²w′, w′ = d + λ₁(s − 1). BU₁ ≡ U₁ − 2mp + p²(m + mv₁ᶜ − 2β); in [A³]_{2s},
3p(h − 2z) = p(v₀ + κ₀p + 2v₂ + 2m − 2κ₂p). The p-level part is (p − 2) + pv₁ᶜ − 2mp + 3 + p(v₀ + 2v₂ + 2m)
= 1 + p(1 + v₁ᶜ + v₀ + 2v₂) = 1 + p(p + v₂) = U₂ + p². So W_{2s} ≡ U₂ + p²w_{2,0} with w_{2,0} ≡ 1 + w′ + m + mv₁ᶜ − 2β
+ κ₀ − 2κ₂ + 3T₀ − 6T_s + 3z² − 6hz − 3(s − 1)D\*². Insert 3T₀ ≡ a − κ₀ − 3h², 6T_s ≡ −2κ₂ − 2mv₂ − 2β − 2c − 2λ₂(s − 1)
+ 6z²: w_{2,0} ≡ 1 + d + a + 2c + (λ₁ + 2λ₂)(s − 1) + m(1 + v₁ᶜ + 2v₂) − 3(h + z)² − 3(s − 1)D\*². Here λ₁ + 2λ₂ = 2,
m(1 + v₁ᶜ + 2v₂) = m(p − V) ≡ −mV, and inserting d (as the expression found for w_{1,0}):
w_{2,0} ≡ 1 + a + 2c + 2(s − 1) − mV + (−a − c − 1 − 2(s − 1) + mV) = c.
*Digits.* U₀ = 1 + pv₀ and U₂ = 1 + pv₂ have base-p digits in [0, p) as v₂ < v₀ < p; U₁ = (p − 2) + pv₁ᶜ with
0 ≤ v₁ᶜ < p (Lemma 1(vi)).
*End.* B^{3s} = b^{3E}, so W_{3s} ≡ Σ_ν [A³]_ν B^{3s−ν} = (b^E A(B^{−1}))³ = (pn − c\*p³b^{L−3})³ ≡ 0 (mod p³).
*Anchor.* a + c + d ≡ V²·3⁻¹ − 2s − 1 by definition of d. If λ′ ∈ {0, 1, 2} has 3 ∣ V² + λ′p (it exists and is unique as
3 ∤ p), then (V² + λ′p)/3 is an integer ≡ V²·3⁻¹ (mod p), and it lies in [0, p) when V² < p, so that it *equals* the
least residue V²·3⁻¹ mod p; V² < p holds for the canonical member (Lemma 1(viii)) and for every member tested in §7. ∎

**Proof of Lemma 3 (square).** Mod p², B ≡ 1 + mp. Half 0: W′₀ = 1 + 2ph, and for 1 ≤ i < s,
W′_i = BW′_{i−1} + [A²]_i ≡ W′_{i−1} + mp + 2pD\* = W′_{i−1} + p·st (st = m + 2D\* = (m + 2Jp)/3). At s:
(1 + mp)(1 + py) − 2 + 2p(z − h) ≡ −1 + p(y + m + 2z − 2h) = (p − 1) + p(y + m + 2z − 2h − 1) − p², with y = 2h + (s − 1)st:
y_{1,0} = 2z + (s − 1)st + m − 1. Half 1: (1 + mp)((p − 1) + py) − 2pD\* ≡ (p − 1) + p(y − m − 2D\*). End: W′_{2s} ≡
(b^E A(B^{−1}))² ≡ 0 (mod p²). 3·st = m + 2Jp ≡ m. ∎

(Lemma 3 used only Lemma 1(ii), (vi) and the definitions; it holds for every integer ℓ₀ and all a, c.)

## 4. Digit from the orbit (blueprint lemma 4)

**Lemma 4.1 (terms; C6A Lemma 3.1 with the same proof).** With P₀ = L − 3 = E + o and G = b^E A(B^{−1}) =
Σ_ι A_ι b^{E−ιm}: (pn)³ = G³ + 3c\*p³b^{P₀}G² + 3c\*²p⁶b^{2P₀}G + c\*³p⁹b^{3P₀}, a sum of terms c·b^π with every c > 0
(Lemma 1(vii)): grid terms [A³]_ν at 3E − νm (0 ≤ ν ≤ 3s); 3c\*p³[A²]_ν at 3E + o − νm (0 ≤ ν ≤ 2s); 3c\*²p⁶A_ι at
3E + 2o − ιm; c\*³p⁹ at 3P₀. Similarly (pn)² = G² + 2c\*p³b^{P₀}G + c\*²p⁶b^{2P₀}: [A²]_ν at 2E − νm, 2c\*p³A_ι at
2E + o − ιm, c\*²p⁶ at 2P₀. At one position, the coefficients of the cube terms other than c\*³p⁹ add up to less than
p⁹K², K := s + 1 + 2c\*; those of the square terms other than c\*²p⁶ to less than p⁶K.

*Proof.* 0 < A_ι < p³, so [A³]_ν < (s + 1)²p⁹ (at most (s + 1)² index triples with sum ν), [A²]_ν < (s + 1)p⁶; each kind
has at most one term per position; (s + 1)² + 3c\*(s + 1) + 3c\*² ≤ K², (s + 1) + 2c\* = K. ∎

**Location of the head terms.** The 3c\*p³[A²]_ν terms sit at positions ≥ 3E + o − 2sm = E + o ≥ E, in rows
≡ m − 1 − ρ (mod m) of the block grid (3E + o − νm = 3E − t′m − 1 − r′ forces r′ ≡ −1 − o); the 3c\*²p⁶A_ι terms at
positions ≥ 2E + 2o ≥ 2E, rows m − 1 − ρ₂; c\*³p⁹ at 3P₀ ≥ 3E. For the square, 2c\*p³A_ι at positions ≥ E + o, rows
m − 1 − ρ; c\*²p⁶ at 2P₀ ≥ 2E. Every used cube position y (block t = as + i, row r) has y < 3E and no term position
in [y − 8, y]: the grid term below it is at 3E − (t + 1)m = y − (m − 1 − r) with m − 1 − r ≥ 9 for r ∉ X₂; a head
term at y − δ (0 ≤ δ ≤ 8) would need r + δ ≡ m − 1 − ρ (resp. m − 1 − ρ₂) (mod m), excluded by X₁ (resp. X₀); in third 2
(y < E) no 3c\*p³ term is ≤ y, and outside third 0 (y < 2E) no 3c\*²p⁶ term is ≤ y. Likewise every used square position
has no term in [y − 5, y], and y < 2E. Used cube positions are < 3E ≤ 3P₀, used square ones < 2E ≤ 2P₀ (C1).

**Lemma 4 (a digit from an orbit).** Assume (C). Let y = 3E − tm − 1 − r be a used cube position (t = as + i), and
x := W_t·b^r mod p³. Then digit_y(n³) = ⌊bx/p³⌋. Let y = 2E − tm − 1 − r be a used square position, x := W′_t·b^r mod p².
Then digit_y(n²) = ⌊bx/p²⌋. Moreover, writing x = X₀ + pX₁ + p²X₂ in base p (cube): in thirds 0, 2, X₀ = 1 and
X₁ = v′ + r ≤ v₀ + m − 1 (v′ = v₀, v₂); in third 1, X₀ = p − 2, X₁ = v₁ᶜ − 2r ≥ 2; and the **margin**
1 − frac(bx/p³) is ≥ 1/(2p). For the square, x = X₀ + pX₁ with X₀ = 1 (half 0) or X₀ = p − 1 and X₁ ≥ 1 (half 1),
and 1 − frac(bx/p²) ≥ (p − 1)/p².

*Proof.* **Split.** Write (pn)³ = X_hi + X_lo, the terms of Lemma 4.1 at positions > y and ≤ y. A grid term
[A³]_ν b^{3E−νm} is at a position > y iff ν ≤ t (3E − νm > 3E − tm − 1 − r ⟺ (t − ν)m > −1 − r ⟺ t ≥ ν, since
r ≤ m − 1). So the grid part of X_hi is Σ_{ν≤t}[A³]_ν b^{3E−νm} = b^{3E−tm}·P_t = b^{y+1+r}P_t with
P_t = Σ_{ν≤t}[A³]_νB^{t−ν} ≡ W_t (mod p³). The other terms of X_hi are p³·(integer)·b^π with π ≥ y + 1. Write
b^r W_t = x + p³K′ and P_t = W_t + p³K″; then n³/b^y = (pn)³/(p³b^y) = b·N + bx/p³ + ε with N an integer and
ε := X_lo/(p³b^y) ≥ 0. Since 0 ≤ x < p³, 0 ≤ bx/p³ < b; so digit_y(n³) = ⌊bx/p³⌋ as soon as ε < 1 − frac(bx/p³).
**Base-p digits of x.** W_t ≡ U + p²w (Lemma 3; U = u′ + pv′) and b^r = (1 + p)^r ≡ 1 + rp + C(r, 2)p² (mod p³), so
x ≡ u′ + p(v′ + ru′) + p²(w + rv′ + C(r, 2)u′). Thirds 0, 2 (u′ = 1, v′ ∈ {v₀, v₂}): v′ + r ≤ v₀ + m − 1 < p
(Lemma 1(vi)), so X₀ = 1, X₁ = v′ + r, X₂ = (w + rv′ + C(r, 2)) mod p. Third 1 (u′ = p − 2, v′ = v₁ᶜ):
v₁ᶜ + r(p − 2) = rp + (v₁ᶜ − 2r) with 2 ≤ v₁ᶜ − 2r ≤ v₁ᶜ < p (Lemma 1(vi), r ≤ m − 1), so X₀ = p − 2,
X₁ = v₁ᶜ − 2r, X₂ = (w + rv₁ᶜ + r + (p − 2)C(r, 2)) mod p.
**Margin.** Z := (p + 1)x − p³X₂ = p²(X₁ + X₂) + p(X₀ + X₁) + X₀, so bx/p³ = X₂ + Z/p³ and, with c₀ = ⌊Z/p³⌋,
1 − frac(bx/p³) = ((c₀ + 1)p³ − Z)/p³, (c₀ + 1)p³ − Z = p²((c₀ + 1)p − X₁ − X₂) − p(X₀ + X₁) − X₀ > 0. Hence
(c₀ + 1)p − X₁ − X₂ ≥ 1, and (c₀ + 1)p³ − Z ≥ p² − p(X₀ + X₁) − X₀. Thirds 0, 2: this is p(p − 1 − X₁) − 1 ≥
p(p − v₀ − m) − 1 ≥ p(p/2 + 1) − 1 ≥ p²/2 by Lemma 1(vi). Third 1: X₀ + X₁ ≥ p, so (c₀ + 1)p − X₁ − X₂ = 1 would make
(c₀ + 1)p³ − Z ≤ p² − p² − X₀ < 0; hence it is ≥ 2 and (c₀ + 1)p³ − Z ≥ 2p² − p(p − 2 + X₁) − (p − 2) =
p(p + 1 − X₁) + 2 ≥ p(p + 1 − v₁ᶜ) = p(v₀ + v₂ + 2) ≥ p·2p/3 ≥ p²/2 (Lemma 1(v)). So the margin is ≥ 1/(2p).
**Tail.** By the location paragraph, X_lo is a sum of terms at positions ≤ y − 9, with at most p⁹K² per position
(Lemma 4.1), so X_lo < p⁹K²·Σ_{π≤y−9} b^π < p⁹K²b^{y−8}/(b − 1) and ε < p⁹K²b^{−8}/(p³·p) = p⁵K²/b⁸. Then
ε < 1/(2p) ⟸ 2p⁶K² < b⁸ ⟸ 2K² < b², which holds as K < b/2 (C3).
**Square.** X_hi is handled the same way (factor p², x = W′_t b^r mod p²). x ≡ (u′ + py)(1 + rp) ≡ u′ + p(y + ru′)
(mod p²): half 0, X₀ = 1, X₁ = (y + r) mod p; half 1, X₀ = p − 1, X₁ = (y − r) mod p. bx/p² = X₁ + Z′/p² with
Z′ = p(X₀ + X₁) + X₀. Half 0: Z′ = p(1 + X₁) + 1 is < p² unless X₁ = p − 1, when Z′ = p² + 1; the margin
1 − frac(Z′/p²) ≥ (p − 1)/p² in both cases. Half 1 with X₁ ≥ 1: Z′ = p² + pX₁ − 1 ∈ [p², 2p²), margin
(p² − pX₁ + 1)/p² ≥ (p + 1)/p². Tail: positions ≤ y − 6, at most p⁶K per position: X_lo < p⁶Kb^{y−5}/(b − 1),
ε = X_lo/(p²b^y) < p³K/b⁵, and p³K/b⁵ < (p − 1)/p² ⟸ p⁵K < (p − 1)b⁵ ⟸ K ≤ p − 1, true by (C3). ∎

(Changes against C6A Lemma 3.2: margin 1/(2p) instead of 1/(6p), from v₀ ≈ p/3 instead of p/12; tail condition
K < b/2 instead of 10K < 4b (C6A's stronger condition also holds, but is not needed); the windows 9 and 6 and the
excluded rows are C6A's.)

## 5. Columns (blueprint lemma 5)

**Proof of Lemma 5.** (a) By Lemma 4, digit = ⌊bx/p³⌋ = X₂ + ⌊Z/p³⌋, Z = p²(X₁ + X₂) + p(X₀ + X₁) + X₀. With
w = w_{a,i} = (w_{a,0} + λ_a i) mod p (Lemma 3), X₂ = (w_{a,0} + λ_a i + φ_a(r)) mod p = Y: for a = 0, 2 directly
from Lemma 4 (φ = rv′ + C(r, 2)); for a = 1, rv₁ᶜ + r + (p − 2)C(r, 2) ≡ rw₁ − 2C(r, 2) = φ₁(r). *Thirds 0, 2:*
X₀ + X₁ = 1 + v′ + r ≤ p − 1, so 0 ≤ p(X₀ + X₁) + X₀ < p² and ⌊Z/p³⌋ = ⌊(X₁ + X₂ + δ)/p⌋ with 0 ≤ δ < 1; as
X₁ + X₂ ≤ 2p − 2, this is [X₁ + X₂ ≥ p] = [Y ≥ p − v′ − r] = [Y ≥ θ_a(r)]. *Third 1:* p ≤ X₀ + X₁ ≤ 2p − 3, so
p² ≤ p(X₀ + X₁) + X₀ < 2p², ⌊Z/p³⌋ = ⌊(X₁ + X₂ + 1 + δ)/p⌋ with 0 ≤ δ < 1, and X₁ + X₂ + 1 + δ < 2p; so it is
[X₁ + X₂ + 1 ≥ p] = [Y ≥ p − 1 − v₁ᶜ + 2r] = [Y ≥ θ₁(r)]. The digit is Y or Y + 1, in [0, p].
(b) From the square part of Lemma 4: half 0, digit = X₁ + ⌊Z′/p²⌋ = X + [X = p − 1]; half 1 (X ≥ 1), digit = X + 1.
(c) Let P ≠ P′ in S have equal digits. Y is injective on S, so Y(P) ≠ Y(P′), say Y(P) < Y(P′); digits in {Y, Y + 1}
force Y(P′) = Y(P) + 1, Y(P) ≥ θ(r(P)), Y(P′) < θ(r(P′)). So θ_min ≤ Y(P) < Y(P′) < θ_max, i.e.
Y(P′) ∈ [θ_min + 1, θ_max − 1]. A digit value δ has at most two preimages in S (those with Y = δ and Y = δ − 1, one
each), and each digit with two preimages determines a different value Y(P′) = δ in that range. So
#digits(S) = |S| − #{doubly hit δ} ≥ |S| − max(0, θ_max − θ_min − 1). The ranges: θ₀, θ₂ = p − v − r over r ∈ [0, m − 1]
(span ≤ m − 1); θ₁ = p − 1 − v₁ᶜ + 2r (span ≤ 2(m − 1)). Square: X ↦ X + [X = p − 1] and X ↦ X + 1 are injective. ∎

## 6. Lanes (blueprint lemma 6)

**Proof of Lemma 6.** (i) r = 3t + ρ: rv₀ = t·3v₀ + ρv₀ = t(p + e₀) + ρv₀ ≡ te₀ + ρv₀; rv₂ ≡ te₂ + ρv₂ (3v₂ = p + e₂);
rw₁ = t·3w₁ + ρw₁ = t(p − e₀ − e₂) + ρw₁ ≡ −t(e₀ + e₂) + ρw₁ (Lemma 1(iv)). So x_a(r) ≡ ℓ_a(r) and
Y = (x_a(r) + λ_a i) mod p = (ℓ_a(r) + λ_a i) mod p.
(ii) C(r + 3, 2) − C(r, 2) = 3r + 3 and t increases by 1: ℓ₀(r + 3) − ℓ₀(r) = e₀ + 3r + 3, ℓ₂(r + 3) − ℓ₂(r) =
e₂ + 3r + 3, ℓ₁(r) − ℓ₁(r + 3) = e₀ + e₂ + 2(3r + 3). By Lemma 1(iv): e₀ ≥ e₂ ≥ s, so the first two are ≥ s + 3, ≡ 2
(mod 3); e₀ + e₂ ≥ 2s and odd, so the third is ≥ 2s + 6 and odd.
(iii) Let r < r′ be rows of R, r′ = r + 3u, u ≥ 1, and Δ := |ℓ_a(r′) − ℓ_a(r)|, the sum of u consecutive steps of (ii).
Column r is C_r := {ℓ_a(r) + λ_a i : 0 ≤ i < s}; within a column i ↦ ℓ_a(r) + λ_a i is injective (λ_a ≠ 0). It
remains to show C_r ∩ C_{r′} = ∅.
- λ_a = 1 (third 0 with ℓ₀ = 1, third 2 with ℓ₀ = −1; ℓ_a increasing): C_r = [ℓ_a(r), ℓ_a(r) + s − 1] and
  ℓ_a(r′) ≥ ℓ_a(r) + us ≥ ℓ_a(r) + s.
- λ₀ = −1 (third 0 with ℓ₀ = −1; ℓ₀ increasing): C_r = [ℓ₀(r) − s + 1, ℓ₀(r)], and ℓ₀(r′) − s + 1 ≥ ℓ₀(r) + 1.
- λ₂ = 3 (third 2, ℓ₀ = 1): C_r ⊂ ℓ₂(r) + 3ℤ, inside [ℓ₂(r), ℓ₂(r) + 3s − 3]. Δ ≡ 2u (mod 3). If 3 ∤ u, C_r and C_{r′}
  lie in different classes mod 3. If 3 ∣ u, then u ≥ 3, Δ ≥ 3s > 3s − 3, so C_{r′} lies above C_r.
- λ₁ = −4 (third 1, ℓ₀ = 1; ℓ₁ decreasing): C_r ⊂ ℓ₁(r) + 4ℤ, inside [ℓ₁(r) − 4s + 4, ℓ₁(r)]. If u = 1, Δ is odd, so
  C_r and C_{r′} have different parities. If u ≥ 2, Δ ≥ 2·2s = 4s > 4s − 4, so C_{r′} lies below C_r.
(iv) λ₁ = 0: Ŷ₁(i, r) = ℓ₁(r), strictly decreasing in r along the lane by (ii).
(v) The interval: for λ_a > 0 the least value is at (r_f, 0), the largest at (r_l, s − 1) since ℓ_a increases along the
lane (a = 0, 2); for λ₀ = −1, least at (r_f, s − 1), largest at (r_l, 0); for a = 1, ℓ₁ decreases, the largest value is
ℓ₁(r_f) (i = 0), the least ℓ₁(r_l) + λ₁(s − 1) (λ₁ = −4) or ℓ₁(r_l) (λ₁ = 0). Distinct integers in an interval of at
most p integers have distinct residues mod p, which with (iii)/(iv) gives the injectivity of Y. The digit at (i, r)
is Y or Y + 1 with Y = Ŷ − p⌊Ŷ/p⌋ (Lemma 5(a)), which is the last sentence of (v).
(vi) y_{0,i} ≡ 2h + i·st and 3·st ≡ m (Lemma 3), so y_{0,ℓ+3u} ≡ 2h + ℓ·st + um; likewise y_{1,ℓ+3u} ≡ y_{1,0} − ℓ·st
− um. ∎

(Lemma 6 used only Lemma 1(iv) and Lemma 3; the conditions (C) enter only through Lemma 5.)

## 7. Numerical checks (all on the M4, `~/claude/c6b-p1/`, `nice -n 19`, at most two processes)

Scripts and outputs are in `C6B/part1-work/`.
1. **Blueprint test (i)** (`run_test_i.sh`: `br.py test k j 6 3 1 ℓ₀ 0 224 720 272 720`, unchanged copy of `AGENDA/br.py`)
   at (k, j) = (17, 5), (19, 6), (21, 5), (23, 6), ℓ₀ = −1 and 1: **K1_cube = K1_square = K2_cube_bad = K2_square_bad = 0
   in all eight runs**, every n ∈ I_b (`test_i_l-1.txt`, `test_i_l1.txt`; K2 compares 56,658 / 40,166 to 4,304,406 /
   2,955,122 used cube / square positions). Exact D/b at k = 23: 0.70603 (ℓ₀ = −1), 0.79897 (ℓ₀ = 1).
2. **Direct checks of the statements** (`p1check.py`, written from the definitions of §1, not from br.py's setup), same
   four (k, j), both ℓ₀, two phase pairs ((224/720, 272/720)·p and (p/7, 5p/11)), plus (17, 9): conditions (C) and
   the facts of Lemma 1; A_ι > 0; Lemma 3 against the exact prefix residues of A³ mod p³ and A² mod p² (Kronecker
   substitution), every t, and W_{3s} ≡ 0, W′_{2s} ≡ 0; Lemma 2 (lengths, exact n); Lemma 5 against the true digits of
   n² and n³ at every used position; Lemma 5(c) on each whole third where Y is injective; Lemma 6 (i), (ii) at every
   row, (iii)/(iv) on every lane with R = all rows and R = used rows, and the interval formula of (v).
   **Outcome: every check passes** in all 18 runs (`p1_l-1.txt`, `p1_l1.txt`): 0 residue mismatches, 0 digit
   mismatches (e.g. k = 23: 4,304,406 cube and 2,955,122 square positions per run), lengths 2L − 1 + (3L − 2 or 3L − 1)
   = b, the facts and (C) true, lifted injectivity true on every lane. At (17, 9) (s = 10, m = 2560: not canonical,
   m ≫ s) the lane intervals are longer than p, so the hypothesis of Lemma 6(v) fails there (no statement is
   contradicted; lifted injectivity and the interval formula still hold); at (19, 6) with ℓ₀ = 1, Y is not injective
   on third 1 as a whole, through collisions *between* lanes (each lane is injective): that is Part 2's business.
   Lemma 5(c) held on every third where Y is injective.
3. **Lemma 1 for the canonical member** (`p1check.py params 17 2001`): existence of j, (C0)–(C3) and the facts, every
   odd k from 17 to 2001; output `params.txt`. **Every odd k from 21 to 2001 passes**; k = 17, 19 have no
   admissible canonical j (window gives j = 1, 2). m/b^{1/3} stays in [0.197, 1.575] there.

## 8. Differences from the blueprint (`AGENDA/LINE-A-STEP1.md` §7, lemmas 1–6)

1. **Window for j** (lemma 1 said "a window like C6A's"): fixed as C6A's, b/216 ≤ m³ < 512b/27, with γ = 6 the
   class of j is j ≡ 1 (mod 4) for k ≡ 1 and j ≡ 2 (mod 4) for k ≡ 3 (mod 4); admissibility needs j ≥ 3. This canonical
   j exists for every odd k ≥ 21 and is **not** the j of the design's best runs at k = 29, 31 (5 and 6, not 9 and 10).
   Lemmas 2–6 are stated for every member satisfying (C), so the design's members are covered too (and pass (C) at
   the tested k).
2. **Conditions** are collected as (C0)–(C3); C6A's list (o ≥ 0; 6(v₀ + m + 1) ≤ 5p; v₂ + m < p; v₁ᶜ − 2(m − 1) ≥ 2;
   10(s + 1 + 2c\*) < 4b) is replaced by o ≥ 0, 2s + 12m + 8 ≤ p (which implies the margin conditions with the larger
   margin p²/2, v₂ + m < p and v₁ᶜ − 2(m − 1) ≥ 2) and s + 1 + 2c\* < b/2 (enough for margin 1/(2p)).
3. **Margins** (lemma 4): thirds 0, 2 use X₁ ≤ v₀ + m − 1 (the blueprint wrote v₀ + m) and v₀ + m + 1 ≤ p/2; third 1
   uses v₀ + v₂ + 2 ≥ 2p/3. Both give ≥ p²/2 as the blueprint said.
4. **Lemma 6**: stated for *lifted* values per lane (the blueprint's "injectivity" is that statement); injectivity mod p
   on a lane needs the lane interval to have ≤ p integers (hypothesis of (v), to be supplied by Part 2's extents), and
   it fails without it (k = 17, j = 9). Added (iv), the λ₁ = 0 case of the E-member (column = one value), which the
   blueprint's list did not cover.
5. **Anchor identity**: congruence as in the blueprint (d ≡ V²/3 − 2s − 1 − a − c); its real form needs V² < p
   (true for the canonical member) — recorded under "Interface changes".
6. **Lemma 1 facts** sharpened: p/3 < v₂ (not only 0 < v₂); s ≤ e₂ ≤ s + 2 and e₀ ≤ s + 3m − 1 explicit.
7. Lemma 2 is proved for k ≥ 21 (the head inequalities are verified from there on; C6A says k ≥ 9).

No gap is left in lemmas 1–6. Not done here (Part 2): extents, cross-lane and cross-third disjointness, counts, the
choice of a, c.
