# Theorems A1/A2, Part 2: extents (lemma 7), counts (lemma 8), the theorems

*Written 2026-12-21 between 17:25 and 17:31 UTC (`date -u` at start 17:26:43, at end 17:31 UTC). Nobody has checked this text. Part 1
(`C6B/PROOF-PART1.md`) is used **by statement only**: its section "Interface" as written at 17:12 UTC, with the one
entry under "Interface changes" (17:19 UTC: the real form of V²·3⁻¹ mod p needs V² < p). That change does not touch
anything used here: (I4) below needs only the congruence. Numerics on the M4 (`~/claude/c6b-p2/`, `nice -n 19`, one
process at a time); copies of every output in `C6B/part2-work/out/`, code in `C6B/part2-work/`.*

## 0. What is proved

| item | status |
|---|---|
| Lemma 7 (extents: every family's digits lie in an explicit arc; lanes in distinct periods; injectivity on whole thirds and halves) | **proved** for every member satisfying Part 1's (C), both ℓ₀, all phases |
| Lemma 8(a) (A1 count: four exterior families pairwise disjoint, ≥ 4E − 54s − 2o − 3m − 3 distinct exterior digits) | **proved** under (Q0), (W0)–(W3), both ℓ₀ |
| Lemma 8(b) (A2 count: D ≥ 9b/10 − 30b/m − (326/3)s − (6 + 9/(4(1 − τ)))m² − 14.5m + 2.6) | **proved** under (Q0), (V1)–(V3), (V5), ℓ₀ = 1, (a, c) = (⌊56p/180⌋, ⌊68p/180⌋) |
| (Q) for the canonical member | **proved** for every odd k ≥ 31 (§9.1); **computed exactly** for odd 21 ≤ k ≤ 29 (A2: all hold; A1: hold from k = 25, fail at 21 and 23) and, as a cross-check, up to k = 2001 |
| **Theorem A2**: canonical ℓ₀ = 1 member, every odd k ≥ 21: n ∈ I_b and **D(n) ≥ (9/10)b − 311·b^{2/3}** | **proved** (with Part 1) |
| **Theorem A1**: canonical ℓ₀ = −1 member, every odd k ≥ 25: n ∈ I_b, **≥ (4/5)b − 281·b^{2/3} distinct exterior digits** | **proved** (with Part 1) |
| Remark 9.3: A1 with error O(b^{1/2}) for a non-canonical j | proved by the same lemmas for all sufficiently large k (no k₀ computed; not part of the theorems) |
| that 9/10 is the ceiling of the two-breakpoint skeleton | **not proved** (§10: what it would take) |
| even k | **not treated** |

The error exponent is **2/3** in both theorems, and it is the true order of this proof for A2 (the losses b/m and m²
balance at m ≍ b^{1/3}). For A1 the proof only loses b/m and s; m² enters the hypotheses, not the count.

## 1. Notation and what is used from Part 1

b = 2ᵏ, k odd, p = b − 1, **U = p/180, ν = p/3 = 60U**. Two reals x, y are *≡_ν* if x − y ∈ νℤ. For α ≤ β with
β − α < ν, the *arc* [α, β] is the set of reals ≡_ν to a point of [α, β]; a residue class mod p *lies in* the arc if
one (hence every) integer of the class does (p ∈ νℤ). x⁺ = max(0, x), x⁻ = max(0, −x).

Used from Part 1's interface, by statement: the parameters and facts recalled there (m = 5·2ʲ, F, s, E = sm, V odd with
1 ≤ V ≤ m − 1, e₀, e₂, v₀, v₂, v₁ᶜ, w₁, h, z, J, st, λ = (ℓ₀, −2 − 2ℓ₀, ℓ₀ + 2), o, the used positions and their
excluded rows); the conditions (C); Lemma 3 (d, y_{0,i}, y_{1,i}); Lemma 5 (a)–(c) (digit = Y + [Y ≥ θ_a(r)], square
digits, merges); Lemma 6 (i)–(vi) (lifted values Ŷ_a(i, r) = ℓ_a(r) + λ_a·i, lane injectivity, square lanes); and from
its body, by statement: Lemma 1(ii), (iv), (viii) (5F = p − 30b/m; s + 3V ≤ e₀ ≤ s + 3V + 2, s ≤ e₂ ≤ s + 2; the
canonical window B₃/6 ≤ m < 8B₃/3 with B₃ = b^{1/3}, s ≤ b/(5m), s > F/m − 1, 6b/m − 3 < o, (C) for the canonical
member when k ≥ 21) and Lemma 2 (n ∈ I_b under (C1), k ≥ 21).

**Identities.** (Each is exact, between real numbers.)
- (I1) 5F = p − 30b/m, so F = 36U − 6b/m, **E = 36U − 6b/m − V, E/3 = 12U − 2b/m − V/3**.
- (I2) v₀ = (p + e₀)/3 = ν + e₀/3, v₂ = ν + e₂/3, w₁ = (p − e₀ − e₂)/3 = ν − (e₀ + e₂)/3.
- (I3) With the integers κ₀ = (3h − v₀)/p, κ₂ = (v₂ + m + 3z)/p (Part 1 §1): 2h = 2κ₀ν + 2v₀/3 = 2κ₀ν + 40U + 2e₀/9 and
  2z = 2κ₂ν − 2(v₂ + m)/3 = 2κ₂ν − 40U − 2e₂/9 − 2m/3 (as 2p/9 = 40U); st = (m + 2Jp)/3 = m/3 + 2Jν.
- (I4) **d ≡_ν d̃ := V²/3 − 2s − 1 − a − c.** (Lemma 3: d ≡ w − 2s − 1 − a − c (mod p) with 3w ≡ V² (mod p), so
  3w = V² + λp for an integer λ and w = V²/3 + λν. Only the congruence is used, so the 17:19 interface change does not
  matter here.)
- (I5) o ≤ 6b/m + V − 11/5 (L ≤ (b + 3)/5, o = L − 3 − E and (I1)).

**Error terms.** κ₀ := (m − 1)(V + 2/3) − V/3 + C(m − 1, 2) ≤ (3/2)m², κ₂ := (m − 1)(m/2 − 1/3) − V/3 ≤ m²/2,
κ₁ := (m − 1)(V + 4/3) − 2V/3 + (m − 1)(m − 2) ≤ 2m² (using 1 ≤ V ≤ m − 1).

## 7. Extents (blueprint lemma 7)

**Lemma 7.** Let a member satisfy (C), ℓ₀ ∈ {−1, 1}, a, c ∈ [0, p). Define the five arcs (lower end, upper end):

| family | lanes | lower end α_F | upper end β_F |
|---|---|---|---|
| S1 (square half 1) | 3 | 20U − 2s/9 − 2m/3 | 32U − 2s/9 − 2b/m |
| S0 (square half 0) | 3 | 40U + 2s/9 | 52U + 2s/9 + m − 2b/m + 1/9 |
| T0 (cube third 0) | 3 | a − λ₀⁻(s − 1) | a + 12U − 2b/m − s/3 + κ₀ + λ₀⁺(s − 1) + 1 |
| T2 (cube third 2) | 3 | c − λ₂⁻(s − 1) | c + 12U − 2b/m − s/3 + κ₂ + λ₂⁺(s − 1) + 1 |
| T1 (cube third 1) | 3 | d̃ − 24U + 4b/m + 2s/3 − κ₁ − λ₁⁻(s − 1) | d̃ + λ₁⁺(s − 1) + 1 |

Then:
(a) every digit of family F at a used position, reduced mod p, lies in the arc [α_F, β_F];
(b) more precisely, for each lane of F there is an integer n such that the lane's lifted values (Ŷ for a cube lane, the
lifted X of §7.1 for a square lane) lie in an interval I + nν with I ⊂ [α_F − 1, β_F] of length ≤ β_F − α_F, and the
lane's digits are ≡ (mod p) to points of [α_F, β_F] + nν; the three lanes of F have three values of n that are
pairwise incongruent mod 3;
(c) if β_F − α_F < ν for every F (true under (Q0) of §8), then Y is injective on the used positions of each whole cube
third with λ_a ≠ 0, r ↦ Y is injective on third 1 when λ₁ = 0, and X is injective on the used positions of each whole
square half.

*Proof.* **Cube thirds.** By Lemma 6, for r = 3t + ρ: ℓ₀(r) = a + ρv₀ + te₀ + C(r, 2) = a + ρν + (r/3)e₀ + C(r, 2) by
(I2) (ρ/3 + t = r/3); likewise ℓ₂(r) = c + ρν + (r/3)e₂ + C(r, 2), and ℓ₁(r) = d + ρw₁ − t(e₀ + e₂) − 2C(r, 2)
= d + ρν − (r/3)(e₀ + e₂) − 2C(r, 2). So lane ρ of a third sits at ρν plus (for third 1) the integer multiple of ν in
(I4): the three lanes have n ≡ ρ + const (mod 3), pairwise distinct. Inside a lane, 0 ≤ r ≤ m − 1 and 0 ≤ i ≤ s − 1.
- Third 0: 0 ≤ (r/3)e₀ + C(r, 2) ≤ (m − 1)e₀/3 + C(m − 1, 2) ≤ (m − 1)(s + 3V + 2)/3 + C(m − 1, 2)
  = (E − s)/3 + (m − 1)(V + 2/3) + C(m − 1, 2) = 12U − 2b/m − s/3 + κ₀ by (I1). Adding λ₀i ∈ [−λ₀⁻(s − 1), λ₀⁺(s − 1)]
  gives Ŷ₀ ∈ [α_T0, β_T0 − 1] + ρν. By Lemma 5(a) the digit is Y or Y + 1 with Y ≡ Ŷ (mod p), hence (a), (b).
- Third 2: the same with e₂ ≤ s + 2: (m − 1)(s + 2)/3 + C(m − 1, 2) = 12U − 2b/m − s/3 + κ₂.
- Third 1: 0 ≤ (r/3)(e₀ + e₂) + 2C(r, 2) ≤ (m − 1)(2s + 3V + 4)/3 + (m − 1)(m − 2) = 2(E − s)/3 + (m − 1)(V + 4/3) +
  (m − 1)(m − 2) = 24U − 4b/m − 2V/3 − 2s/3 + (m − 1)(V + 4/3) + (m − 1)(m − 2) = 24U − 4b/m − 2s/3 + κ₁; with
  d ≡_ν d̃ and λ₁i ∈ [−λ₁⁻(s − 1), λ₁⁺(s − 1)] this is the T1 row.

**Square halves** (§7.1). Lane ℓ ∈ {0, 1, 2} of a half is the set of blocks i = ℓ + 3u, 0 ≤ u < n_ℓ := ⌈(s − ℓ)/3⌉ ≤
(s − ℓ + 2)/3. Half 0: by Lemma 6(vi) and (I3), y_{0,i} ≡ 2h + ℓ·st + um ≡ Y₀ℓ + um + 2(κ₀ + Jℓ)ν (mod p) with the real
number Y₀ℓ := 40U + 2e₀/9 + ℓm/3, so X = (y_{0,i} + r) mod p has the lifted value Y₀ℓ + um + r + 2(κ₀ + Jℓ)ν. The lifted
values of a lane fill [Y₀ℓ, Y₀ℓ + n_ℓm − 1] (shifted), and the digit is X or (only for X = p − 1) p ≡ X + 1. Lower end:
Y₀ℓ ≥ 40U + 2(s + 3V)/9 > 40U + 2s/9. Upper end: Y₀ℓ + n_ℓm ≤ 40U + 2(s + 3V + 2)/9 + ℓm/3 + (s − ℓ + 2)m/3 =
40U + 2s/9 + 2V/3 + 4/9 + E/3 + 2m/3 = 52U + 2s/9 − 2b/m + V/3 + 2m/3 + 4/9 ≤ 52U + 2s/9 + m − 2b/m + 1/9.
The period indices 2(κ₀ + Jℓ) mod 3 are distinct for ℓ = 0, 1, 2 (2J is a unit mod 3).
Half 1: y_{1,i} ≡ y_{1,0} − ℓ·st − um and y_{1,0} = 2z + (s − 1)st + m − 1 give, by (I3), y_{1,i} ≡ Y₁ℓ − um +
2(κ₂ + J(s − 1 − ℓ))ν with Y₁ℓ := −40U − 2e₂/9 − 2m/3 + (s − 1 − ℓ)m/3 + m − 1 = −40U − 2e₂/9 + E/3 − ℓm/3 − 1. X =
(y_{1,i} − r) mod p has lifted value Y₁ℓ − um − r (shifted), and the digit is X + 1. Upper end: Y₁ℓ + 1 = −28U − 2b/m −
V/3 − 2e₂/9 − ℓm/3 < −28U − 2b/m − 2s/9 ≡_ν 32U − 2s/9 − 2b/m. Lower end: Y₁ℓ − n_ℓm + 2 ≥ Y₁ℓ − (s − ℓ + 2)m/3 + 2 =
−40U − 2e₂/9 − 2m/3 + 1 ≥ −40U − 2s/9 − 2m/3 + 5/9 ≡_ν 20U − 2s/9 − 2m/3 + 5/9. Period indices distinct as before.

**(c).** Inside one lane: for a cube lane with λ_a ≠ 0, Lemma 6(iii) and (v) (the lane's lifted interval has length
< ν < p, so at most p integers); for λ₁ = 0, Lemma 6(iv)–(v); for a square lane, (u, r) ↦ um + r is injective and the
lane's interval is shorter than p. Between two lanes of one family: their lifted values lie in I + nν and I + n′ν with
|I| < ν and n ≢ n′ (mod 3); if x ≡ x′ (mod p) for such values then x − x′ = (n − n′)ν + δ with |δ| < ν and
x − x′ ∈ 3νℤ, which forces δ ∈ νℤ, δ = 0 and 3 | n − n′, a contradiction. ∎

*Checks (`fam.py`, every digit of every family in 22 runs, k = 17 to 31, both ℓ₀, six phase pairs; §11):* no
digit outside its claimed arc. Measured arcs at the canonical k = 31 member (j = 6, m = 320, s = 1,216,348), in U, mod
60: S1 [19.977, 30.852] (claimed the same), S0 [40.023, 50.898] (same), T0 [56.000, 66.642] (claimed [56.000, 66.949]),
T2 [68.000, 78.845] ([68.000, 79.151]), T1 [34.309, 55.796] ([33.696, 55.796]).

**The ideal picture** (k → ∞: s, m², b/m are o(U)). Per period of 60U:

| member | S1 | S0 | T0 | T2 | T1 | free |
|---|---|---|---|---|---|---|
| A2: ℓ₀ = 1, (a, c) = (56U, 68U) | [20, 32] | [40, 52] | [56, 68] | [68, 80] ≡ [8, 20] | [32, 56], density ½ | [32, 40] ∪ [52, 56] |
| A1: ℓ₀ = −1, (a, c) = (53U, 67U) | [20, 32] | [40, 52] | [53, 65] | [67, 79] | collapsed (λ₁ = 0) | [32, 40] ∪ [52, 53] ∪ [65, 67] ∪ [79, 80] |

Each of S0, S1, T0, T2 carries 3 lanes × 12U = 36U of digits, which is E up to O(b/m); T1 spreads its E values over
3 × 24U. A2: 4·36U + ½·(3·12U) = 162U = 0.9p. A1: 4·36U = 144U = 0.8p. Every overlap in the ideal picture has measure 0
(the A2 arcs touch at 68U and at 80U ≡ 20U; the T1 values in [40, 52] repeat S0's and are not counted).

## 8. Counts (blueprint lemma 8)

Used-position counts (Part 1's interface): |X₀| ≤ 27, |X₁| ≤ 18, |X₂| = 9, |Y₀| ≤ 12, |Y₁| = 6.

**Conditions.**
- (Q0) 4s + 2m² ≤ 30U and κ₁ + 10s/3 < 36U. *(Then every arc of Lemma 7 is shorter than ν.)*
- For A1 (phases a, c read as real numbers in [52U, 68U]):
  (W0) s ≥ (2o + 6)/m + 1;
  (W1) a − λ₀⁻(s − 1) > 52U + 2s/9 + m − 2b/m + 1/9 (β_S0 < α_T0);
  (W2) β_T0 < α_T2;
  (W3) β_T2 < α_S1 + ν = 80U − 2s/9 − 2m/3.
  For the theorem's phases a = ⌊53p/180⌋, c = ⌊67p/180⌋ and ℓ₀ = −1 these follow from
  (W1′) 11s/9 + m + 2 ≤ U, (W2′) κ₀ + 2 ≤ 2U, (W3′) 8s/9 + κ₂ + m ≤ U
  (since a ∈ (53U − 1, 53U], c ∈ (67U − 1, 67U]: β_T0 ≤ 65U − 2b/m − s/3 + κ₀ + 1 < 67U − 1 < c by (W2′);
  β_T2 ≤ 79U − 2b/m + 2s/3 + κ₂ < 80U − 2s/9 − 2m/3 by (W3′); α_T0 ≥ 53U − s > 52U + 2s/9 + m + 1/9 by (W1′)).
- For A2 (ℓ₀ = 1, a = ⌊56p/180⌋, c = ⌊68p/180⌋):
  (V1) 68s/9 + 3m + 1 ≤ 4U, (V2) 8s/3 + κ₂ + 1 ≤ 12U, (V3) 8s/9 + κ₀ + m + 1 ≤ 12U, (V5) 34s/9 + 4b/m ≤ 8U.

### 8(a). A1: the four exterior families are pairwise disjoint

**Lemma 8(a).** Let a member satisfy (C), (Q0), (W0)–(W3), ℓ₀ ∈ {−1, 1}. Then the digits of n² and n³ at the
exterior positions (all positions of n², all positions of n³ outside [L, 2L)) take at least

  **4E − 54s − 2o − 3m − 3 ≥ (4/5)·b − 36b/m − 54s − 9m + 6**

distinct values.

*Proof.* Exterior positions used: every used square position (positions < 2E ≤ ℓ(n²)); every used position of third 2
(positions < E < L); and the used positions of third 0 in blocks i < s₀ := ⌊s − (2o + 6)/m⌋ (≥ 0 by (W0)): there
y = 3E − im − 1 − r ≥ 3E − (i + 1)m ≥ 3E − (E − 2o − 6) = 2E + 2o + 6 = 2L, using L = E + o + 3. Call the digit sets
𝐒₀, 𝐒₁, 𝐓₂, 𝐓₀ᵉ.
*Sizes.* By Lemma 7(c) and Lemma 5(b), |𝐒₀| = #used = s(m − |Y₀|) ≥ s(m − 12); X is injective on half 1, so at most one
position has X = 0 and |𝐒₁| ≥ s(m − 6) − 1. By Lemma 7(c), Y is injective on third 2 and on third 0, so Lemma 5(c) with
θ_max − θ_min ≤ m − 1 gives |𝐓₂| ≥ s(m − 9) − (m − 2) and |𝐓₀ᵉ| ≥ s₀(m − 27) − (m − 2), where s₀(m − 27) ≥
(s − (2o + 6)/m − 1)(m − 27) ≥ E − 27s − 2o − 6 − m.
*Disjointness.* By Lemma 7(a) the four sets lie in the arcs of S1, S0, T0, T2. On a line of length ν starting at
α_S1: β_S1 = 32U − 2s/9 − 2b/m < 40U < α_S0 (always), β_S0 < α_T0 (W1), β_T0 < α_T2 (W2), β_T2 < α_S1 + ν (W3), and
each arc is an interval (Q0). So the four arcs are pairwise disjoint modulo ν, the four digit sets are pairwise
disjoint, and the count is at least the sum:
s(m − 12) + s(m − 6) − 1 + s(m − 9) − (m − 2) + E − 27s − 2o − 6 − m − (m − 2) = 4E − 54s − 2o − 3m − 3.
*b-form.* By (I1), (I5) and V ≤ m − 1: 4E − 2o ≥ 4p/5 − 36b/m − 6V + 22/5 ≥ 4b/5 − 36b/m − 6m + 9.6. ∎

The collapsed middle third (ℓ₀ = −1) is not used; nothing about the clause of conjecture 3 on middle digits is claimed.
Note b − L = 4b/5 − O(1) is the number of exterior positions: Lemma 8(a) says all but O(b^{2/3}) of them carry
distinct digits.

### 8(b). A2: the middle third in the free arcs

**Lemma 8.1 (points of a slowly decreasing sequence).** Let M₀ > M₁ > … > M_T be reals with M_t − M_{t+1} ≤ g for all t,
and x, Λ ≥ 0 with M_T ≤ x and x + Λ ≤ M₀. Then at least ⌊Λ/g⌋ of the M_t lie in [x, x + Λ].
*Proof.* Let t₁ be the least t with M_t ≤ x + Λ (it exists, M_T ≤ x). Either t₁ = 0 and M₀ = x + Λ, or
M_{t₁−1} > x + Λ; in both cases M_{t₁} > x + Λ − g or M_{t₁} = x + Λ. Then M_{t₁+q} ≥ M_{t₁} − qg > x + Λ − (q + 1)g ≥ x
for 0 ≤ q ≤ ⌊Λ/g⌋ − 1, and these indices are ≤ T because M_T ≤ x. ∎

**Lemma 8(b).** Let a member satisfy (C), (Q0), (V1)–(V3), (V5), with ℓ₀ = 1 (λ = (1, −4, 3)), a = ⌊56p/180⌋,
c = ⌊68p/180⌋, and put τ := (30b/m + 5m)/p (< 1). Then

  **D(n) ≥ (9/10)·b − 30b/m − (326/3)·s − (6 + 9/(4(1 − τ)))·m² − 14.5m + 2.6.**

The middle third alone contributes at least ½E − 44s − 3b/m − (9/4)m²/(1 − τ) − 6.5m + 2 values taken by no other family.

*Proof.* Notation as in 8(a), now with all of third 0 (𝐓₀). D(n) ≥ |𝐒₀ ∪ 𝐒₁ ∪ 𝐓₀ ∪ 𝐓₂| + |𝐓₁\*|, where 𝐓₁\* is a set of
digits of third 1 disjoint from the other four, constructed in step 3.

*Step 1 (the arcs at these phases).* a ∈ (56U − 1, 56U], c ∈ (68U − 1, 68U]. Lemma 7 with λ₀ = 1, λ₂ = 3:
α_T0 = a > 56U − 1, β_T0 ≤ 68U + 2s/3 + κ₀ − 2b/m; α_T2 = c > 68U − 1, β_T2 ≤ 80U + 8s/3 + κ₂ − 2b/m − 2. Modulo ν the
cyclic order is T2 (≡ [8U − 1, 20U + …]), S1, S0, T0. Pairs: S1/S0 disjoint (β_S1 < 40U ≤ α_S0, and
β_S0 < 80U − 2s/9 − 2m/3 = α_S1 + ν by (V1)); S0/T0 disjoint (β_S0 ≤ 52U + 2s/9 + m + 1/9 < 56U − 1 by (V1));
T0/S1 disjoint (β_T0 < α_S1 + ν ⟸ 8s/9 + κ₀ + 2m/3 < 12U, (V3)); T2/S0 disjoint (β_T2 < α_S0 + ν = 100U + 2s/9 by (V2));
T0/T2 and T2/S1 may overlap:
- T0 ∩ T2 ⊂ [c, β_T0], of length ≤ 2s/3 + κ₀ + 1 per period (−c < −68U + 1);
- T2 ∩ S1 ⊂ [α_S1 + ν, β_T2], of length ≤ 26s/9 + κ₂ + 2m/3 − 2 per period.
A digit set inside an arc of length ℓ (mod ν) has at most 3(ℓ + 1) + 1 elements (three periods; the digits 0 and p
share a residue). So |𝐓₀ ∩ 𝐓₂| + |𝐓₂ ∩ 𝐒₁| ≤ 3(32s/9 + κ₀ + κ₂ + 2m/3 + 1) + 2 ≤ 32s/3 + 6m² + 2m + 5.

*Step 2 (the four).* As in 8(a) (Lemma 5(c) for third 0 with S = all its used positions):
|𝐒₀| + |𝐒₁| + |𝐓₀| + |𝐓₂| ≥ s(m − 12) + s(m − 6) − 1 + s(m − 27) − (m − 2) + s(m − 9) − (m − 2) = 4E − 54s − 2m + 3,
so |𝐒₀ ∪ 𝐒₁ ∪ 𝐓₀ ∪ 𝐓₂| ≥ 4E − 54s − 2m + 3 − 32s/3 − 6m² − 2m − 5.

*Step 3 (the middle third).* Fix a lane ρ of third 1. By the proof of Lemma 7 and (I4), after subtracting a multiple
of ν its lifted values are Ŷ = d̂ − (r/3)(e₀ + e₂) − 2C(r, 2) − 4i (r ≡ ρ, 0 ≤ i < s), with
d̂ := 56U + V²/3 − 2s − 1 + ε, ε := 124U − a − c ∈ [0, 2) (d̃ ≡_ν d̂ since −124U ≡_ν 56U). Put M_t := d̂ −
((3t + ρ)/3)(e₀ + e₂) − 2C(3t + ρ, 2) for 0 ≤ t ≤ T (T maximal with 3t + ρ ≤ m − 1, so 3T + ρ ≥ m − 3). Column t (row
r = 3t + ρ) is {M_t − 4i : 0 ≤ i < s} ⊂ [M_t − 4(s − 1), M_t].
- Gaps: M_t − M_{t+1} = e₀ + e₂ + 6r + 6 (Lemma 6(ii)) ∈ [2s, 2s + 3V + 4 + 6(m − 4) + 6] ⊂ [2s, g], **g := 2s + 9m**.
- Top: M₀ ≥ d̂ − (2/3)(e₀ + e₂) − 2 ≥ 56U − 2s − 1 − (2/3)(2s + 3m + 1) − 2 > 56U − 10s/3 − 2m − 4.
- Bottom: with r_T ≥ m − 3, e₀ + e₂ ≥ 2s + 3V and (m − 3)·2s/3 = 2E/3 − 2s = 24U − 4b/m − 2V/3 − 2s:
  M_T ≤ 56U + V²/3 − 2s + 1 − (24U − 4b/m − 2V/3 − 2s) − (m − 3)V − (m − 3)(m − 4)
  = 32U + 4b/m + 1 + V(V/3 + 2/3 − m + 3) − (m − 3)(m − 4) ≤ 32U + 4b/m + 1 (V ≤ m − 1, m ≥ 5).
Two integer windows of lane coordinates:
  **J₁ = [α₁, β₁] = [32U + 4b/m + 2, 40U + 2s/9 − 2],  J₂ = [α₂, β₂] = [52U + 2s/9 + m + 1, 56U − 10s/3 − 2m − 4].**
For each J = [α, β] put x = α + 4(s − 1), Λ = β − α − 4(s − 1): Λ₁ = 8U − 34s/9 − 4b/m ≥ 0 by (V5),
Λ₂ = 4U − 68s/9 − 3m − 1 ≥ 0 by (V1); x ≥ α₁ > M_T; x + Λ = β ≤ β₂ < M₀ (and β₁ < β₂ by (V1)). By Lemma 8.1 at least
⌊Λ/g⌋ columns t have M_t ∈ [x, x + Λ], i.e. all s values of the column in J. At most 7 rows of the lane are unused
(X₁ is [m − 9, m − 1], three rows per class mod 3, and 9 consecutive residues mod m, at most two runs, at most 4 per
class). So the positions of lane ρ with Ŷ in J₁ ∪ J₂ number
  N_ρ ≥ Σ_J s(Λ_J/g − 1) − 7s ≥ Σ_J (Λ_J/2 − (β_J − α_J)·9m/(4s)) − 9s,
since s/(2s + 9m) ≥ ½ − 9m/(4s). With Σ_J(β_J − α_J) = 12U − 10s/3 − 4b/m − 3m − 9 ≤ 12U and Σ_J Λ_J =
Σ_J(β_J − α_J) − 8(s − 1):
  N_ρ ≥ 6U − 5s/3 − 2b/m − 1.5m − 4.5 − 4s + 4 − 9s − 27mU/s = 6U − 44s/3 − 2b/m − 1.5m − 0.5 − 27mU/s.
Since s > F/m − 1 = (F − m)/m and F − m = (p/5)(1 − τ) by (I1), 81mU/s = 0.45·mp/s < 0.45·m²p/(F − m) =
(9/4)m²/(1 − τ). Summing the three lanes:
  **N\* := Σ_ρ N_ρ ≥ 18U − 44s − 6b/m − (9/4)m²/(1 − τ) − 4.5m − 1.5.**
*They are new.* A counted position has Y ≡_ν a point of J₁ ∪ J₂ and digit Y or Y + 1, so its residue lies in
[α₁, β₁ + 1] ∪ [α₂, β₂ + 1] (mod ν). These avoid every other arc: β_S1 = 32U − 2s/9 − 2b/m < α₁; β₁ + 1 < 40U + 2s/9 ≤
α_S0; β_S0 < α₂; β₂ + 1 < 56U − 1 < α_T0; T0 modulo ν is [a − ν, β_T0 − ν] ⊂ [−4U − 1, 8U + 2s/3 + κ₀] with
8U + 2s/3 + κ₀ < 32U by (V3); T2 modulo ν is [c − ν, β_T2 − ν] ⊂ [8U − 1, 20U + 8s/3 + κ₂] with 20U + 8s/3 + κ₂ < 32U by
(V2) and its next copy starts at 68U − 1 > β₂ + 1. *They are distinct.* Y is injective on third 1 (Lemma 7(c)), so
Lemma 5(c) (θ_max − θ_min ≤ 2(m − 1)) gives at least N\* − (2m − 3) distinct digits: this is 𝐓₁\*.

*Step 4 (sum).* With 4E ≥ 144U − 24b/m − 4m + 4 ((I1), V ≤ m − 1) and 162U = (9/10)p = (9/10)b − 9/10:
D(n) ≥ (4E − 54s − 2m + 3) − (32s/3 + 6m² + 2m + 5) + (18U − 44s − 6b/m − (9/4)m²/(1 − τ) − 4.5m − 1.5) − (2m − 3)
≥ (9/10)b − 30b/m − (326/3)s − (6 + 9/(4(1 − τ)))m² − 14.5m + 2.6. The middle-third statement is N\* − 2m + 3 with
18U = ½E + 3b/m + V/2 ≥ ½E + 3b/m. ∎

**The arcs at the theorem's phases** (exact lower and upper ends; s, m, b/m in absolute units; "per period" = mod 60U):

| family | lanes | start | end | digits (at least) | lemma |
|---|---|---|---|---|---|
| A2: S1 | 3 | 20U − 2s/9 − 2m/3 | 32U − 2s/9 − 2b/m | s(m − 6) − 1 | 7, 8(b) |
| A2: S0 | 3 | 40U + 2s/9 | 52U + 2s/9 + m − 2b/m + 1/9 | s(m − 12) | |
| A2: T0 | 3 | a ∈ (56U − 1, 56U] | ≤ 68U + 2s/3 + κ₀ − 2b/m | s(m − 27) − (m − 2) | |
| A2: T2 | 3 | c ∈ (68U − 1, 68U] | ≤ 80U + 8s/3 + κ₂ − 2b/m − 2 | s(m − 9) − (m − 2) | |
| A2: T1 (all) | 3 | ≥ 32U − 10s/3 − κ₁ + 4b/m | ≤ 56U + V²/3 − 2s + 2 | (not used) | |
| A2: T1 in J₁ ∪ J₂ | 3 | J₁ = [32U + 4b/m + 2, 40U + 2s/9 − 2] | J₂ = [52U + 2s/9 + m + 1, 56U − 10s/3 − 2m − 4] | N\* − 2m + 3 | 8(b) step 3 |
| A1: S1, S0 | 3 each | as above | as above | as above | 8(a) |
| A1: T0 (ℓ₀ = −1) | 3 | a − s + 1, a ∈ (53U − 1, 53U] | a + 12U − 2b/m − s/3 + κ₀ + 1 | s₀(m − 27) − (m − 2) (exterior blocks) | |
| A1: T2 (ℓ₀ = −1) | 3 | c ∈ (67U − 1, 67U] | c + 12U − 2b/m + 2s/3 + κ₂ | s(m − 9) − (m − 2) | |

Overlaps counted (A2): T0 ∩ T2 ≤ 3(2s/3 + κ₀ + 2) + 1, T2 ∩ S1 ≤ 3(26s/9 + κ₂ + 2m/3 − 1) + 1; every other pair of
S0, S1, T0, T2, and T1-in-J against all four, is empty. A1: all six pairs empty.

## 9. The theorems

### 9.1 The conditions for the canonical member

**Lemma 9.1.** For the canonical member (Part 1 §1) and every odd k ≥ 31, (Q0), (W0), (W1′)–(W3′), (V1)–(V3), (V5)
hold. For odd 21 ≤ k ≤ 29 they were evaluated exactly (`qcheck.py`): (Q0), (V1)–(V3), (V5) hold at k = 21, 23, 25, 27,
29; (W0)–(W3′) hold at k = 25, 27, 29 and fail at k = 21 ((W2′), (W3′)) and k = 23 ((W3′)).

*Proof for k ≥ 31.* Put B = B₃ = b^{1/3} ≥ 2^{31/3} > 1290. Part 1 Lemma 1(viii): B/6 ≤ m < 8B/3, s ≤ b/(5m) ≤ (6/5)B²,
b/m ≤ 6B², and κ₀ ≤ (3/2)m² < (32/3)B², κ₂ < (32/9)B², κ₁ < (128/9)B²; 180U = B³ − 1.
(Q0) 4s + 2m² < 19.1B² ≤ (B³ − 1)/6 and κ₁ + 10s/3 < 18.3B² < (B³ − 1)/5;
(W1′) 11s/9 + m + 2 < 1.47B² + 2.7B + 2 ≤ (B³ − 1)/180 (needs B ≥ 268);
(W2′) κ₀ + 2 < 10.67B² + 2 ≤ (B³ − 1)/90 (needs B ≥ 961);
(W3′) 8s/9 + κ₂ + m < 4.63B² + 2.7B ≤ (B³ − 1)/180 (needs B ≥ 836);
(V1) 68s/9 + 3m + 1 < 9.07B² + 8B + 1 ≤ (B³ − 1)/45 (needs B ≥ 410);
(V2) 8s/3 + κ₂ + 1 < 6.8B² ≤ (B³ − 1)/15; (V3) 8s/9 + κ₀ + m + 1 < 11.8B² ≤ (B³ − 1)/15;
(V5) 34s/9 + 4b/m < 28.6B² ≤ 2(B³ − 1)/45 (needs B ≥ 644);
(W0) by (I5) and Part 1, (2o + 6)/m + 1 < 12b/m² + 3 + 6/m and s > F/m − 1 = p/(5m) − 6b/m² − 1, so (W0) ⟸
pm ≥ 90b + 25m, true for m ≥ 91 (m ≥ B/6 > 215). ∎

### 9.2 Statements

**Theorem A2.** For every odd k ≥ 21, with b = 2ᵏ, let n be the canonical member of Part 1 §1 with ℓ₀ = 1,
a = ⌊56p/180⌋, c = ⌊68p/180⌋. Then n ∈ I_b and

  D(n) ≥ (9/10)b − 30b/m − (326/3)s − (6 + 9/(4(1 − τ)))m² − 14.5m + 2.6 ≥ (9/10)·b − 311·b^{2/3}.

**Theorem A1.** For every odd k ≥ 25, let n be the canonical member with ℓ₀ = −1, a = ⌊53p/180⌋, c = ⌊67p/180⌋. Then
n ∈ I_b and the exterior positions of n² and n³ (all positions except the cube positions [L, 2L)) carry at least

  4E − 54s − 2o − 3m − 3 ≥ (4/5)b − 36b/m − 54s − 9m + 6 ≥ (4/5)·b − 281·b^{2/3}

distinct digit values.

*Proof.* Part 1 Lemma 1(viii): (C) holds for the canonical member for every odd k ≥ 21; Lemma 2: n ∈ I_b; Lemmas 3–6
apply. Lemma 9.1 gives the conditions of Lemma 8(b) for k ≥ 21 and of Lemma 8(a) (via (W1′)–(W3′)) for k ≥ 25; Lemmas
8(b), 8(a) give the first inequalities (D(n) counts all digits, so the digits at used positions are a lower bound).
*Constants, k ≥ 31:* write m = xB, x ∈ [1/6, 8/3). Then 30b/m + (326/3)s ≤ (30 + 326/15)B²/x = 51.74B²/x; τ ≤
(180B² + 14B)/(B³ − 1) < 0.14, so the m²-coefficient is < 8.62; the bound is ≥ (9/10)b − (51.74/x + 8.62x²)B² − 14.5m,
and 51.74/x + 8.62x² is convex with maximum on the window at x = 1/6: 310.44 + 0.24; 14.5m < 39B < 0.04B². So C = 311.
A1: 36b/m + 54s ≤ (36 + 10.8)B²/x ≤ 280.8B² and 9m < 24B < 0.02B²: C = 281. *Constants, 21 ≤ k ≤ 29:* the first
inequalities evaluated exactly (`qcheck_21_2001.txt`): (9/10·b − bound)/b^{2/3} = 52.0, 52.7, 98.3, 82.8, 242.4 for
k = 21, …, 29, and (4/5·b − bound)/b^{2/3} = 90.3, 73.3, 227.4 for k = 25, 27, 29; all below 311 resp. 281. ∎

*The constants are those of the canonical window, whose lower end (m = B/6) costs a factor 6 in b/m.* The values of x
that occur are only six (x = m/B depends on k mod 12: 1.250, 1.575, 0.496, 0.625, 0.197, 0.248); over 31 ≤ k ≤ 2001 the
largest normalised losses are 263.1 (A2) and 237.7 (A1), at x = 0.197 (`qcheck_21_2001.txt`). For large k the
bounds divided by b are 0.874 (A2) and 0.782 (A1) at k = 33, 0.880 and 0.782 at k = 37, 0.8999 and 0.7999 at k = 61.

**Cost of computing n.** The canonical j is found among j < k by integer comparisons; F, s, V, e₀, v₀, v₂, J, D\*,
h, z, κ₀, κ₂, d, T₀, T_s need O(k) arithmetic operations on k-bit numbers (3⁻¹ mod p by one extended gcd), the s − 1
coefficients T_ι = (T₁ − (ι − 1)D\*²) mod p another O(s), c\* one integer root of b or b²; n is the sum of O(s) = O(b^{2/3}) shifted terms
of at most 2k bits plus (b^E − 1)/p and the head, an integer of Lk < bk bits. So n is computed in O(b·k²) bit
operations, polynomial in b.

**Remark 9.3 (A1 with error O(b^{1/2}) for all sufficiently large odd k, no k₀ computed; not part of the theorems).** Lemma 8(a) does not lose m², which only
enters (W2), (W3). Take instead of the canonical j the j ∈ 𝒥₆(k) with b/614400 ≤ m² < b/2400 (one per residue class of
j mod 4, since the window has ratio 256 = 16²). Then (C) holds (as in Part 1 Lemma 1(viii)), κ₀ ≤ 1.5m² < b/1600 < 2U − 2,
8s/9 + κ₂ + m < U, 11s/9 + m + 2 < U, (Q0) and (W0) hold for all sufficiently large odd k (each is an inequality c·b^{θ} ≤ b/180 with θ < 1; no k₀ was computed), and Lemma 8(a)
gives at least (4/5)b − 46.8b/m − 9m ≥ (4/5)b − 36,700·b^{1/2} distinct exterior digits. (For A2 no such gain: the m² of Step 3 is
in the count.) Not checked numerically; the j = 9 member at k = 29 (m² = b/82) is outside this window and fails (W2′).

## 10. What is not proved

1. **Even k.** Part 1 and this part assume k odd (3 invertible mod p; e₀ ≡ 2 (mod 3); the S-member's |λ₂| = 3 needs
   3 ∤ e₂, and 3 | p for even k). Nothing is claimed.
2. **That 9/10 is the ceiling of the two-breakpoint skeleton** (`AGENDA/LINE-A-STEP1.md` §2.3). Not proved; it is not
   short. A theorem would need: (i) Part 1's lemmas for *every* member of the family (all γ ∈ 3ℤ, q, j₀, ℓ₀, t, phases;
   proved only for q = 3 here and q = 12 in C6A), so that every family's digit set is a union of lanes as in Lemma 7;
   (ii) the classification step B1 (equal rotation numbers in the outer thirds) including the claim, marked [mine] in
   the step-1 file, that the other residue classes of v₀ − v₂ are useless; (iii) for q ≡ 0 (mod 4) (all thirds dense) an
   upper bound 5/6 + o(1) on the union for **every** q — step 1 has only the `lanepack.c` values for q ≤ 32; (iv) for the
   other q, a *local* density statement: in every arc of length ≫ s the low-density third meets at most (½ + o(1)) of
   the integers (exact when all steps and λ are even, by parity; for q odd it needs the spacing argument |e₀ + e₂| ≥ 2s
   made uniform); (v) a union bound: when the four other families are dense (their digit sets fill their arcs up to
   o(b)), |𝐓 \ (four)| ≤ ½·(b − |four|) + o(b) follows from (iv); the case of two thirds of density ½ "interlocking by
   parity", which the designer called the weak step, needs its own argument. Then D ≤ (1 + 4/5)/2·b + o(b) = 0.9b + o(b)
   for every member. Theorem A2 shows that this bound, if true, is attained.
3. **The range of k.** Theorems A2 (k ≥ 21) and A1 (k ≥ 25) hold as stated, but the bounds are weak at small k (A2:
   0.494, 0.641, 0.595, 0.738, 0.602, 0.744 of b at k = 21, …, 31; positive and above 0.87 only from k = 33). The exact
   counts there are higher (§11); no claim beyond the stated inequalities.
4. **Constants** are not optimised (Step 3's 13s per lane and the (9/4)m² are generous: at the canonical k = 31 member
   N\* ≥ 120.7·10⁶ is proved, 158.7·10⁶ positions are counted by the formulas).
5. **A1 is the exterior count only.** Nothing about the second clause of conjecture 3 (middle digits not repeating
   exterior letters); for ℓ₀ = −1 that clause fails (step 1, §3.4). Lemma 8(a) holds for ℓ₀ = 1 too (window conditions
   with that λ), but the theorem's phases (53U, 67U) are chosen for ℓ₀ = −1.

## 11. Numerical checks

All by `part2-work/fam.py` (digit sets from Part 1's Lemma 5 formulas, independent code; spot-checked against
`br.cube_digit` / `br.square_digit`; the totals G and G_ext reproduce the step-1 and `RESULT.md` numbers digit for
digit: S25j5 G = 22,841,216, G_ext = 18,697,393; S27 104,601,043; S29g 457,016,841; S29x 454,090,140 / 420,108,910;
E27a G_ext = 88,592,983), and `part2-work/qcheck.py` (the conditions and bounds, exact rationals, every odd
21 ≤ k ≤ 2001). Every digit of every family was tested against its Lemma 7 arc: **no violation in any run** (22 runs,
k = 17 to 31).

**Family measures and pairwise intersections** (digit sets at used positions; canonical members marked c):

| run | k, j (m) | ℓ₀, phases | T0 | T2 | S0 | S1 | T1 | nonzero intersections |
|---|---|---|---|---|---|---|---|---|
| S25j5 c | 25, 5 (160) | 1, (56U, 68U) | 4,873,154 | 5,145,778 | 5,111,700 | 5,248,012 | 5,009,466 | T1∩S0 2,546,894 only |
| S27 c | 27, 6 (320) | 1, (56, 68) | 22,274,153 | 23,642,531 | 23,414,468 | 23,870,594 | 22,958,342 | T1∩S0 11,559,045 only |
| S29j5 c | 29, 5 (160) | 1, (56, 68) | 72,519,447 | 82,334,109 | 80,698,332 | 83,969,886 | 77,426,778 | T1∩S0 36,412,973 only |
| S31j6 c | 31, 6 (320) | 1, (56, 68) | 356,389,964 | 378,284,228 | 374,635,184 | 381,933,272 | 367,337,096 | T1∩S0 181,986,660 only |
| S29c | 29, 9 (2560) | 1, (56, 68) | 104,995,383 | 105,741,501 | 105,617,148 | 105,865,854 | 105,368,442 | T0∩T2 13,384,904; T2∩S1 7,045,939; T1∩S0 47,161,107; T1∩S1 9,333,112; T0∩T1 559,475 |
| E25j5x c | 25, 5 | −1, (52.75, 67) | 4,873,154 (ext 2,623,764) | 5,145,778 | 5,111,700 | 5,248,012 | 147 | none among the four |
| E27x c | 27, 6 | −1, (52.75, 67) | 22,274,153 (ext 17,665,235) | 23,642,531 | 23,414,468 | 23,870,594 | 302 | none among the four |
| E29j5 c | 29, 5 | −1, (53, 67) | 72,519,447 (ext 39,048,769) | 82,334,109 | 80,698,332 | 83,969,886 | 142 | none among the four |
| E31j6 c | 31, 6 | −1, (53, 67) | 356,389,964 (ext 282,654,014) | 378,284,228 | 374,635,184 | 381,933,272 | 302 | none among the four |
| E29x | 29, 9 | −1, (52.75, 67) | 104,995,383 | 105,741,501 | 105,617,148 | 105,865,854 | 2,542 | none among the four |
| E25j9x | 25, 9 (2560) | −1, (52.75, 67) | | | | | | T0∩T2 1,397,122, T2∩S1 2,066,097: (W2), (W3) fail, as predicted |

The only intersections among S0, S1, T0, T2 occur where the window conditions fail (E25j9x; the j = 9 members at
(56U, 68U), where they are the ones Step 1 of 8(b) bounds). At the canonical A2 members the middle-third digits in
J₁ ∪ J₂ meet none of the four families (`T1J_meeting_four = 0`), and are all distinct (positions = digits).

**Bounds against exact counts** (exact D and exact exterior from `AGENDA/line-a-test/RESULT.md`, big integers; G and
G_ext = formula sets, which equal the true digits at used positions there and are ≤ the exact counts):

| member | A2 bound, Lemma 8(b) (exact κ / b-form) | formula G | exact D |
|---|---|---|---|
| S25j5 c (k = 25) | 20,495,176 / 19,977,578 (0.611b / 0.595b) | 22,841,216 (0.681b) | 23,675,869 (0.706b) |
| S27 c (k = 27) | 100,505,057 / 99,078,819 (0.749b / 0.738b) | 104,601,043 (0.779b) | 106,686,465 (0.795b) |
| S29j5 c (k = 29) | 329,012,560 / 323,042,237 (0.613b / 0.602b) | 360,535,579 (0.672b) | not computed |
| S29c (k = 29, j = 9; (V) hold) | 430,088,169 / 418,108,496 (0.801b / 0.779b) | 450,103,791 (0.838b) | not computed |
| S31j6 c (k = 31) | 1,611,949,430 / 1,598,358,936 (0.751b / 0.744b) | 1,676,593,084 (0.781b) | not computed |
| k = 33, j = 9 c | — / 7,503,928,307 (0.874b) | 7,609,020,167 (0.886b, step 1) | not computed |

| member | A1 bound, Lemma 8(a) (4E form) | formula G_ext | exact exterior distinct |
|---|---|---|---|
| E25j5x c (52.75U, 67U) | 17,452,417 (0.520b) | 18,129,334 | 18,836,413 |
| E25j5a c (56U, 68U; window holds) | 17,452,417 | 18,129,322 | 18,833,561 |
| E27x c | 88,167,137 (0.657b) | 88,592,914 | 90,351,966 |
| E27a c (56U, 68U) | 88,167,137 | 88,592,983 | 90,338,717 |
| E29j5 c (53U, 67U) | 279,255,811 (0.520b) | 286,051,133 | not computed |
| E31j6 c (53U, 67U) | 1,410,710,951 (0.657b) | 1,417,506,760 | not computed |
| **E29x** (j = 9, window holds) | 419,692,963 (0.7817b) | 419,728,010 | **420,573,180** (bound 0.21 % below) |
| S29x (ℓ₀ = 1, j = 9, window holds) | 419,692,963 | 420,108,910 | 420,960,698 |
| E29a (j = 9, (56U, 68U): (W2) fails) | not applicable (419,692,963 would exceed) | 399,718,215 | 400,248,278 |
| E25j9x (j = 9: (W2), (W3) fail) | not applicable (26,213,089 would exceed) | 21,273,127 | 21,330,527 |

Every applicable bound is below the exact count (and below the formula count, hence below the exact count where that
was not computed). The last two rows show that the window hypothesis is needed: without it the formula 4E − 54s − …
would exceed the truth. The A1 bound is within 0.2 % of the exact count at k = 29, j = 9; the A2 bound is 4–7 % below
the formula count at k ≤ 31 (Step 3's slack and, at small m, the windows 54s/b ≈ 5 %), and its b-form reaches 0.874b at
k = 33 against 0.886b counted.

## Files

`part2-work/fam.py` (per member: digit sets, arc test, sizes, intersections, bounds), `part2-work/qcheck.py` (conditions
(Q) and bounds for every odd k, exact), `part2-work/br.py` (unchanged copy of `AGENDA/br.py`, used for the parameters
and the spot checks), `part2-work/out/` (`fam_*.json`, `log_*.txt`, `qcheck_21_2001.txt`, the batch scripts; note that
my run named `E29a` uses the phases (212/720, 268/720) = (53U, 67U), unlike `RESULT.md`'s E29a at (56U, 68U)). On the
M4: the same in `~/claude/c6b-p2/` (about 1 MB; nothing running).
