# XII-2, round 2: the g = 4 family is dead in every base (2026-12-12 06:14 UTC)

*Corrections 2026-12-15 03:16 UTC, from the second reading `READING-B-M2.md` (proved as stated, no gap; five numeric
slips). Each was checked against the inequality that uses it; every margin is far larger than the correction, so
nothing downstream changes: (1) R0(a): the tail is 4(j − 1)/m + 4/m², not < 4(j − 1)/m; still < 1 for j ≤ 0.6M.
(2) H1 box floor: upper end 1.98514 (< 2, so D = 4z̄ + 1 still). (3) Lemma Ω step 4: ρ ≤ 0.71012 (≤ 0.72 and ≤ 0.8 as
used). (4) R6, (C, D) with t = −1: erosion 2·0.04186; 0.1398 − 0.08372 = 0.0561 > 0.05. (5) Circular case: hole
0.03594; 0.80203 + 0.2439 − 0.03594 = 1.00999 > 1.*

**Theorem M2.** In every base b, no nice two-run number [a]^u [c]^v has both digits a ≠ c in F(m) (the g = 4,
τ ∈ {±8, ±16}, 4 | P family of `PROOF.md` §0). There is no residual range.

The proof builds on `PROOF.md` (cited by name: Lemmas 5, N, P, S, W, 7, Corollary 1, Theorem M and its Corollary),
on the two [C12] inputs used there, and on one finite computation made here (`cert.py`, Lemma B′). Each new lemma
is checked exactly in `check2.py` (part letter in brackets; results in `check2.out`). Notation as in `PROOF.md`:
m = b − 1 = 4M, L = ⌈b/5⌉, a family digit is x = 2r, r³ = 2pM + t; ψ, D(k), q, W, λ as in Lemmas N and P.
‖y‖ is the distance from y to ℤ, and ‖y‖₄ the distance to 4ℤ.

## 0. Where Theorem M leaves us

If n is nice with a ≠ c ∈ F(m), Theorem M gives b > 100,001, M ∈ 𝓔, t_a, t_c = ±1, and the parity statement. Its
proof also gives J(x) ≤ M/2 + √M + 5 and K(x) ≤ M/2 + √M + 11 for every digit. With L > 0.8M this yields
**min(u, v) ≥ L − (M/2 + √M + 11) > 0.2929M** for M ≥ 25,000. (Indeed √M + 11 ≤ 0.00707M there.)

## 1. Transverse wall sweep: 𝓔 reduces to M = 2P

**Lemma T.** Let M ≥ 1,000 with M = DH, D odd, D ≥ 23, H even, H ≥ 32 and gcd(D, H) = 1. Let x ∈ F(m) with
t = ±1. Then every set I of at least 0.29M consecutive integers contains two positions k ≠ k′ with D(k) = D(k′).
Consequently J(x) < 0.29M and K(x) < 0.29M + 6.

*Proof.*
1. **Walls and pairs.** Let S₀ ≡ 1 − tp (mod H) and S_i = S₀ + iH. Since H is even, all S_i have the parity of
   S₀. Let d = D if S₀ is odd and d = 2D if S₀ is even. Then d ≡ S_i (mod 2) and D | d. Put k_i = (S_i − d)/2
   = k₀ + iH/2. Every S_i is a wall for the divisor D (Lemma S: t(S_i − 1) + p ≡ 0 mod M/D = H), so Lemma S gives
   q(k_i + d) ≡ q(k_i) (mod M).
2. **Confinement.** Suppose the digits on I are distinct. For every i with k_i, k_i + d ∈ I, Lemma P (with
   e = d > 0) forces ψ(k_i) ∈ [1 − λ(d), 1) if t = 1, and ψ(k_i) ∈ [0, λ(d)) if t = −1. Here
   λ(d) ≤ 2D(4M + 1)/(2M²) = (4M + 1)/(HM) =: w < 4.001/H ≤ 0.1251, using M ≥ 1,000.
3. **Counting pairs.** The admissible k_i fill an interval of length |I| − 1 − d at spacing H/2. So there are N
   consecutive such i, with
   N ≥ 2(|I| − 1 − 2D)/H − 1 ≥ 0.58D − 2(2D + 1)/H − 1 ≥ 0.455D − 1.07.
4. **Second difference.** By N(iii), ψ(k) ≡ Q(k) (mod 1), where Q is a real quadratic with leading coefficient t/M.
   So the reals y_i := ψ(k_i), which lie in an interval of length w, satisfy
   y_{i+2} − 2y_{i+1} + y_i ≡ 2t(H/2)²/M = tH/(2D) (mod 1).
   Each such second difference lies in (−2w, 2w), an interval of length < 1. So every one of them equals the same
   real number η ≡ t(H/2)/D (mod 1). Since gcd(H/2, D) = 1 and t = ±1, η has exact denominator D, so |η| ≥ 1/D.
5. **Contradiction.** With constant second difference, y_i = y₀ + i(y₁ − y₀) + C(i, 2)η. For n = ⌊(N − 1)/2⌋ this
   gives y_{2n} − 2y_n + y₀ = n²η. The left side is a difference of two differences of points of an interval of
   length w, so it is < 2w in absolute value. Hence n²/D < 2w < 8.002/H ≤ 0.2501.
   But n ≥ (N − 2)/2 ≥ 0.2275D − 1.54, and (0.2275D − 1.54)² > 0.2501·D for every D ≥ 23. (The quadratic
   0.0518D² − 0.95D + 2.37 has its larger root below 15.4.) Contradiction.
6. **The runs.** The positions of a low run (k = −1 … −v) and of the forced high cube digits (k = z₃ … u − 5) are
   consecutive (Lemma W's proof), which gives the two bounds. ∎

[T: in every base 1,001–40,001 with such a decomposition (2,062 bases, 17,568 family digits), the identity of step 4
and q(k_i + d) ≡ q(k_i) hold exactly. In the first 60 of these bases, no window of ⌈0.29M⌉ positions in [−2M, 2M] is
collision-free (the longest distinct run is 0.086M). The inequality chain of steps 2–5 holds for every odd D ≤ 2,000
and even H ≤ 400.]

**Corollary T.** If n is nice with a ≠ c ∈ F(m), then M = 2P with P prime, P ≡ 1 (mod 3), P ≥ 12,500.

*Proof.* Take M ∈ 𝓔 with e = v₂(M) and Q = M/2^e. Every prime factor of Q exceeds √M/8 ≥ 19.7, so it is ≥ 23, and Q
is squarefree.
- If Q is composite, let D be its least prime factor and H = M/D. Then H is even and H ≥ 2·29, and gcd(D, H) = 1.
- If Q is prime and e ≥ 3, let D = Q and H = 2^e. Then H > √M/8, so H ≥ 32.

In both cases Lemma T gives K(a) + J(c) < 0.58M + 6 < 0.8M < L, a contradiction. What remains is e = 1 with Q = P
prime; P ≡ 1 (mod 3) by 𝓔(c), and P = M/2 ≥ 12,500. ∎

From here on M = 2P. By Theorem M's Corollary the admissible digits are exactly three: m − 2 and the p-odd members
x₁, x₂ of the other two complementary pairs (the *ω-digits*). This leaves two cases. The **ω–ω pair** is
{a, c} = {x₁, x₂}. **R1** is m − 2 paired with an ω-digit, in either order. [W: "exactly three, m − 2 among them",
for every prime P ≡ 1 mod 3 in [12,500, 100,000).]

## 2. Square segments as lifted progressions

With h_e as in m²n² = Σ h_e b^e: (a b^L + (c − a) b^v − c)² gives h_{2L} = a², h_{L+v} = 2a(c − a), h_{2v} = (c − a)²,
h_L = −2ac, h_v = −2c(c − a), h_0 = c² (coefficients added if two exponents coincide). All h_e are divisible by 4,
and Σ h_e = Σ e·h_e = 0.

| segment | positions ℓ | coordinate j | slope of Z in j (mod M) | intercept d (mod 4) |
|---|---|---|---|---|
| bot | [0, v) | ℓ | R = c²/4 | −C* |
| nbot | [v, min(2v, L)) | ℓ − v | 2U − R | C* − B* |
| ntop | [max(2v, L), L + v) | L + v − 1 − ℓ | 2U − T | B* − A* |
| top | [L + v, 2L) | 2L − 1 − ℓ | T = a²/4 | A* |

Here U = ac/4, A* = a²/m, B* = 2ac/m and C* = c²/m. Each segment has length ≥ min(u, v) > 0.2929M, and we use only
**j ∈ 𝓘 := (0.002M, 0.29M)**.

**Lemma Sq.** Fix a segment. Let H′ = H/4 and E′ = E/4, where H = Σ_{e≤ℓ} h_e and E = Σ_{e≤ℓ} e·h_e (both constant
on the segment). Write −H′/(4M) = n₀ + f₀ with n₀ ∈ ℤ and f₀ ∈ [0, 1), and put d = 4f₀ ∈ [0, 4) and
Z(ℓ) = (H′(ℓ + 1) − E′ + n₀) mod M ∈ [0, M). Define the cell coordinate u(ℓ) = 4Z + d + (Z + f₀)/M.
(i) The digit of n² at ℓ equals ⌊u(ℓ)⌋ whenever ℓ is at least 3 above the segment's lowest exponent and
    ‖u(ℓ)‖ ≥ 12b⁻³.
(ii) Z is an arithmetic progression in j with the slope of the table, and d ≡ (intercept of the table) (mod 4).
(iii) ⌊u⌋ = 4Z + ⌊d + (Z + f₀)/M⌋, with the last floor in {0, …, 4}.

*Proof.*
(i) The digit is ⌊b·{n²/b^{ℓ+1}}⌋. For e > ℓ, b^{e−ℓ−1} ≡ 1 + (e − ℓ − 1)m (mod m²), so mod 1 these terms give
    Σ_{e>ℓ} h_e/m² + Σ_{e>ℓ} h_e(e − ℓ − 1)/m. By the two zero sums this equals φ₀ = (H(ℓ+1) − E)/m − H/m².
    Since H = 4H′, E = 4E′ and m = 4M, φ₀ = (H′(ℓ+1) − E′ + n₀ + f₀)/M, so {φ₀} = (Z + f₀)/M and b{φ₀} = u.
    The terms with e ≤ ℓ give ε = Σ_{e≤ℓ} h_e b^{e−ℓ−1}/m², and |h_e| ≤ 2m², so |ε| ≤ 12·b^{−4}. The true digit
    ⌊b{φ₀ + ε}⌋ equals ⌊u⌋ unless b{φ₀} lies within b|ε| ≤ 12b⁻³ of an integer (the case where {φ₀ + ε} wraps
    is included).
(ii) Z moves by ±H′ per step. For bot, H′ = c²/4. For nbot, H′ = (2ac − c²)/4. For ntop, H′ = (a² − 2ac)/4, read
    downwards. For top, H′ = −a²/4, read downwards. In each case d ≡ −H′/M = −H/m (mod 4).
(iii) This holds because 0 ≤ Z + f₀ < M. ∎

[S: ⌊u⌋ equals the big-integer digit of n² at 12,353 positions of 80 random words; slopes and intercepts at every
segment position. The digit formula is also used, on its own, in W and R.]

**Collision criterion.** Take positions in two different segments 1 and 2 (or a segment and a known digit), with
data (Z₁, d₁, f₁) and (Z₂, d₂, f₂). Choose σ ∈ {−1, 0, 1} with Δ := d₁ + 4σ − d₂ ∈ (−2, 2], and put ρ = |Δ|
(the distance of d₁ and d₂ mod 4).

If Z₁ = Z₂ + σ, Z₂ ∈ [1, M − 2] (so that Z₂ + σ ∈ [0, M − 1] is the reduced residue Z₁), and {d₂ + Z₂/M} lies in
the arc
𝒜(d₁, d₂) := [4/M, 1 − Δ − 4/M) (if Δ ≥ 0) or [|Δ| + 4/M, 1 − 4/M) (if Δ < 0),
then the two digits are equal.

Indeed u₁ − u₂ = Δ + κ with |κ| ≤ 2/M, and {u₂} ∈ {d₂ + Z₂/M} + [0, 1/M). So ⌊u₁⌋ = ⌊u₂⌋, and both cell
coordinates stay ≥ 1/M from ℤ, far above 12b⁻³. In the variable Z₂/M, the set of good values is one arc of R/ℤ
(possibly crossing 0) of length 1 − ρ − 8/M.

## 3. Covering by an Eisenstein lattice

Fix a primitive cube root of unity ω_P mod P, and let Λ = {x + yω ∈ ℤ[ω] : y + ω_P x ≡ 0 (mod P)}. For
X = x + yω, write [X] = x.

**Lemma Λ.**
(i) Λ is an ideal of ℤ[ω] of index P, and [Vh] ≡ V(ω_P)·[h] (mod P) for h ∈ Λ and V ∈ ℤ[ω].
(ii) Every complex number lies within √(P/3) of Λ.
(iii) |[X]| ≤ (2/√3)|X| for every complex X = x + yω with x, y real.

*Proof.*
(i) ωh = −y + (x − y)ω. Since y ≡ −ω_P x, we get [ωh] = −y ≡ ω_P x = ω_P[h], and
    (x − y) + ω_P(−y) = x + ω_P² y ≡ x − x = 0, so ωh ∈ Λ. The general V follows by ℤ-linearity. The index is P
    because y is determined mod P by x.
(ii) ℤ[ω] is a PID, so Λ = πℤ[ω] with |π|² = P. The hexagonal lattice ℤ[ω] has covering radius 1/√3.
(iii) X = (x − y/2) + i(√3/2)y and |X|² = x² − xy + y² ≥ (3/4)x². ∎

A *slope* is an odd integer V_int mod M = 2P that is prime to P, with an Eisenstein integer V, V ∉ ℚ, such that
V(ω_P) ≡ V_int (mod P). Errors below are in normalised coordinates (divided by M).

**Lemma Cov2.** For the progression z ≡ V_int·j + C (mod M) and any real (J*, Z*), there are integers j, z with
z ≡ V_int j + C, |j/M − J*| ≤ 2/(3√P) and |z/M − Z*| ≤ 2|V|/(3√P).
Moreover, for any two arcs of lengths l₁, l₂ < 1, the P points {(j mod M, z mod M)} of a fixed parity class of z
(the residues j then have a fixed parity too) contain at least P(l₁ − 2ρ₁)₊(l₂ − 2ρ₂)₊ points of the product arc,
with ρ₁ = 2/(3√P) and ρ₂ = 2|V|/(3√P).

*Proof.* For h ∈ Λ, the pair 2([h], [Vh]) solves z ≡ V_int j (mod 2P). Mod P this is Lemma Λ(i); mod 2 both entries
are even. The real-linear map ℒ(X) = 2([X], [VX]) is invertible on ℂ, since [X] = [VX] = 0 forces V ∈ ℝ. Take one
solution (j₀, z₀). Write (MJ* − j₀, MZ* − z₀) = ℒ(X), choose h ∈ Λ with |X − h| ≤ √(P/3), and take
(j₀, z₀) + ℒ(h). By Λ(iii) the errors are at most 2·(2/√3)|V|^{0 or 1}·√(P/3) = (4/3)|V|^{0 or 1}√P in integer
units; divide by 2P.

For the count: ℒ maps the hexagonal Voronoi cell of Λ (inside the disc of radius √(P/3)) onto a fundamental domain
of ℒ(Λ). That domain lies in the box of half-sides (ρ₁M, ρ₂M). The fixed-parity points form a coset of the lattice
Γ = {(j, z) ∈ (2ℤ)² : z ≡ V_int j mod P}, of covolume 4P, and Γ ⊇ ℒ(Λ). Count one ℒ(Λ)-coset at a time:
every tile meeting the eroded box has its point in the box, so the count is at least area(eroded box)/covol. Sum
over the [Γ : ℒ(Λ)] cosets and normalise by M² = 4P². ∎

**Lemma Cov3 (plane covering).** Let A_int, B_int be slopes with Eisenstein integers A, B, A/B ∉ ℚ. Suppose
αB + βA = γAB with integers α, β, γ, gcd = 1. Fix shifts C₁, C₂. Let 𝒮 be the set of integer triples (j, k, z)
with z ≡ A_int j + C₁ ≡ B_int k + C₂ (mod M), and put ℓ(j, k, z) = αj + βk − γz. Then:
(i) ℓ(𝒮) = ξ + gℤ, where g | M, and g | P when α + β − γ is odd.
(ii) For every real point x on a plane ℓ = ξ + gs, there is a point of 𝒮 within coordinate errors
    (2|B|, 2|A|, 2|AB|)/(3√P) of x.
(iii) Hence, if B⁻ is a box (or a product of a box with an arc in z, see below) on which ℓ/M takes a range of
    length ≥ g/M, then the box B obtained by enlarging B⁻ by those errors contains a point of 𝒮.

*Proof.*
(i) Let 𝓛 be the lattice of homogeneous solutions. It contains Mℤ³, so g | M·gcd(α, β, γ) = M. It contains
    P·(1, 1, 1), because 1 − A_int and 1 − B_int are even. So g | P(α + β − γ).
(ii) For h ∈ Λ, 2([Bh], [Ah], [ABh]) ∈ 𝓛 by Lemma Λ(i) and parity. It lies in ker ℓ, because ℓ of it is
    2[(αB + βA − γAB)h] = 0. The real map X ↦ 2([BX], [AX], [ABX]) has rank 2: [BX] = [AX] = 0 forces
    A/B ∈ ℝ ∩ ℚ(ω) = ℚ. So its image is the whole plane direction ker ℓ. Each plane ℓ = ξ + gs meets 𝒮 in a coset
    of 𝓛 ∩ ker ℓ, and we approximate as in Cov2. ∎

The relations used, each checked as an identity in ℤ[ω] [C], are listed below; also g, and Cov2 and Cov3 by brute
force at random P ≥ 12,500 [C: 300 + 192 tests, 0 failures].

| pair | (α, β, γ) | α + β − γ |
|---|---|---|
| ω, ω² | (1, 1, −1) | odd |
| ω, 2ε − ω and ω², 2ε − ω² | (1, N, 2ε), N = 5 + 2ε | even |
| ω, 2ε − ω² and ω², 2ε − ω | (1, −N, −1 − 2ε) | even |
| ω, 2t + (2t−1)ω | (1 − 2t, N′, 2t), N′ = 5 − 2t | even |
| ω, (2t−1) + 2tω | (−2t, N′, 2t − 1) | even |
| 2t + (2t−1)ω, (2t−1) + 2tω | (2, −1, 1) (t = 1); (−14, 21, −5) (t = −1) | even |

**Numbers used throughout (P ≥ 12,500).** For |V| ≤ √7, 2|V|/(3√P) ≤ 0.015777. For |V| = √3 it is ≤ 0.010328.
Products: |CD| = 3 gives 0.017889, |CD| = 7 gives 0.041741. Also 8/M ≤ 0.00032. Eroding 𝓘 by 0.015777 at both
ends leaves width 0.25644.

## 4. The ω–ω pair

**Lemma Ω.** For M = 2P, P ≥ 12,500, a nice word cannot have both digits ω-digits.

*Proof.*
1. **Slopes.** Write a = 2r_a, c = 2r_c, with r_x ≡ t_x ζ_x (mod P), where ζ_a, ζ_c are the two distinct
   nontrivial cube roots of 1 (one from each complementary pair). Name ω := R mod P = r_c². Then T ≡ ω² and
   U ≡ ε := t_a t_c. The four slopes are A = ω (bot), C = 2ε − ω (nbot), D = 2ε − ω² (ntop) and B = ω² (top).
   All are odd mod M, and N(C) = N(D) = N := 5 + 2ε ∈ {3, 7}.
2. **(4): B* ≡ ε/P (mod 4).** r³ = 4pP + t with p, P odd gives r ≡ r³ ≡ 4 + t ≡ 5t (mod 8). So
   r_a r_c ≡ t_a t_c = ε (mod 8), and r_a r_c ≡ ε (mod P). Hence r_a r_c = ε + 8Pκ and B* = r_a r_c/P = ε/P + 8κ.
3. **(5): A* + C* = (odd)/2 − 1/(2P).** We have A* + C* = (r_a² + r_c²)/(2P). Mod P, r_a² + r_c² ≡ ω + ω² = −1.
   Mod 8, r_a² + r_c² ≡ 2. So r_a² + r_c² + 1 is P times an odd number.
4. **The intercepts.** They are −C*, C* − ε/P, ε/P − A* and A* (mod 4). Put s = A* + C* and δ = A* − C*.
   - If ‖s‖₄ ≤ 1/2 + 1/(2P), the pair (bot, top) has ρ ≤ 0.5001.
   - Otherwise s ≡ ±3/2 (mod 4) up to 1/(2P); negating every intercept preserves all distances, so take +3/2.
     - If ‖δ‖₄ ≤ 0.79, the pair (bot, ntop) has ρ ≤ 0.79 + 1/P.
     - Otherwise {2A*, 2C*} = {s + δ, s − δ} (mod 4), and one of them is within 0.71 + 1/(2P) of 4ℤ:
       ‖1.5 − ‖δ‖₄‖₄ ≤ 0.71 for ‖δ‖₄ ∈ (0.79, 2]. That gives the pair (top, ntop) (2A* − ε/P) or (bot, nbot)
       (2C* − ε/P) with ρ ≤ 0.71012.

   So some listed pair has ρ ≤ 0.8. [W: on all 4,048 primes P ≡ 1 (mod 3) in [12,500, 100,000), both orders,
   (4), (5) and ρ ≤ 0.748.]
5. **A collision for that pair.** The good arc has length ≥ 0.2 − 8/M. Cut at Z₂ = 0 and keep the longer piece
   (length ≥ 0.0998), inside [0, 1). Erode its ends by 2|AB|/(3√P) + 3/M ≤ 0.0159. This keeps Z₂ ∈ [2, M − 3] ⊂ [1, M − 2] and
   leaves width w₃ > 0.067. Erode 𝓘 for both positions: widths ≥ 0.25644.
   - For (bot, top), ℓ/M ranges over ≥ 2·0.25644 > 1/2 ≥ g/M (α + β − γ odd).
   - For the other pairs it ranges over ≥ (1 + N)·0.25644 ≥ 1.0258 > 1 ≥ g/M.

   Cov3(iii), with C₁ shifted by −σ, gives positions j, k ∈ 𝓘 and Z₂ with Z₁ = Z₂ + σ and {d₂ + Z₂/M} ∈ 𝒜. The
   two digits are equal (§2 criterion, Lemma Sq). ∎

[W: in 408 actual words (every 60th prime, both orders, three u each) the listed pair's 𝓘-restricted digit sets
intersect.]

## 5. R1: m − 2 with an ω-digit

**Lemma R0 (the m − 2 digits).** Let x = m − 2 and M ≥ 25,000.
(a) *Square.* High: digit j after the point of (x/m)² is 4j − 8 for 3 ≤ j ≤ 0.6M. These are forced digits of n² for
    j ≤ u − 3, so n² contains every 4z with 1 ≤ z ≤ 0.29M. Low: digit k of the b-adic x²/m² is 4k + 8 for
    1 ≤ k < v, so n² contains every 4z with 3 ≤ z ≤ 0.29M.
(b) *Cube (normal form).* Here p = 4M² − 6M + 3 and t = −1. With z(k) ≡ −k² + 4k − 2 (mod M), z̄ = z mod M, and
    0.15M < k < 0.29M:
    D(k) = 4z̄ + ⌊2 + (3 − 2k)/M − 1/(2M²) + z̄/M + W′/m⌋, with W′ ∈ (1.4, 2).
    With z₋(s) ≡ −s² − 4s − 2 and 0.15M < s < 0.29M:
    D(−s) = 4z̄₋ + ⌊2 + (3 + 2s)/M − 1/(2M²) + z̄₋/M + W″/m⌋, with W″ ∈ (2.3, 2.6).
    These positions carry forced or low digits of n³, since u − 5, v ≥ 0.29M.

*Proof.*
(a) We have (x/m)² = 1 − 4/b + Σ_{n≥2} 4(n − 2) b^{−n}. The tail after digit j is 4Σ_{i≥1}(j − 2 + i)b^{−i}
    = 4(j − 2)/m + 4b/m² = 4(j − 1)/m + 4/m² < 1 for j ≤ 0.6M, and 4(j − 2) < b. The low end is XII Theorem A (`PUSH24/XII/NOTES.md` §3):
    4/m² − 4/m + 1 = 9 + Σ_{k≥1}(4k + 8)b^k, with coefficients < b for k ≤ (m − 8)/4.
(b) Lemma N(ii) gives q(k) = −k² + (p + 1)k ≡ −k² + 4k (mod M) and W(k) = 4M − 8 + W′ with
    W′ = 2 + (3 − 2k)/M − 1/(2M²). So F ≡ 4z̄ + W′ (mod m), with 0 ≤ 4z̄ + W′ < m, and
    D = ⌊(F mod m)(1 + 1/m)⌋. The low end is the same with k = −s. ∎
[R: the class-0 digits by long division and b-adic inverse; the cube floors below against `cube_digit` on a grid of
k, every 60th core prime.]

**Box floors (from R0(b)).**
- H1: k/M ∈ (0.15, 0.29) and z̄/M ∈ (0.005, 0.285): the floor argument lies in (1.425, 1.98514), so D = 4z̄ + 1.
- H2: z̄/M ∈ (0.61, 0.90): (2.03, 2.601), so D = 4z̄ + 2.
- L (low): s/M ∈ (0.15, 0.29) and z̄₋/M ∈ (0.715, 0.96): (3.015, 3.541), so D = 4z̄₋ + 3.

**Lemma R6 (restrictions (6)).** In an R1 word with no square collision, let d₁, d₂, d₃ ∈ [0, 4) be the intercepts
of the three segments not carried by m − 2's square (the resonant one is top if a = m − 2, bot if c = m − 2). Then
0.95 < d_i < 3.75, and ‖d_i − d_j‖₄ > 0.72 for i ≠ j.

*Proof.*
1. **Slopes.** If a = m − 2: r_a ≡ −1 and T ≡ 1. With ω := R and r_c ≡ tω² (t = t_c), U ≡ t(1 + ω), so the
   slopes are ω, C = 2t + (2t − 1)ω and D = (2t − 1) + 2tω. If c = m − 2, the same set arises with ω := T and
   t = t_a. N(C) = N(D) = 5 − 2t. [R: the actual slopes lie in this set for all 1,353 core primes in
   [12,500, 40,000), and the 1,354 in [40,000, 70,000) (`check2_R_40000_70000.out`).]
2. **Class 0.** If d ≤ 0.95, take Z* = 0.0225 (Z-box (0.005, 0.040)) and J* the midpoint of 𝓘. Cov2 gives j ∈ 𝓘
   with Z/M ∈ (0.0067, 0.0383). Then d + (Z + f₀)/M < 0.989, so the digit is 4Z, a class-0 digit of m − 2's square
   by R0(a), at another position.

   If d ≥ 3.75, take Z* = 0.271 (Z-box (0.253, 0.289)). Cov2 gives j ∈ 𝓘 with Z/M ∈ (0.2552, 0.2868). Then
   d + (Z + f₀)/M ∈ (4.0052, 4.2869), so the floor is 4 and the digit is 4(Z + 1) ≤ 4·0.29M.

   With these ranges, the cell coordinates stay ≥ 0.0052 from ℤ (0.0067 in the first case). Only > 12b⁻³ is needed
   (Lemma Sq(i)). [v1 said 0.005 for the quoted Z-box itself; its lower end gives only 0.003.]
3. **Pairs.** If ρ ≤ 0.72, the good arc has length ≥ 0.28 − 8/M.
   - (ω, C) and (ω, D): use the longer piece, as in Lemma Ω. ℓ/M ranges over ≥ (|1 − 2t| + N′)·0.25644 ≥ 1.0258,
     respectively (2 + N′)·0.25644.
   - (C, D), t = −1: the z-error is 0.041741. The piece of length ≥ 0.1398 eroded by 2·0.04186 is still > 0.05, and
     ℓ/M ranges over ≥ 35·0.25644.
   - (C, D), t = 1, **the circular case**: the relation is (2, −1, 1), so γ = 1 and g | M. Both ℓ/M (mod 1) and the
     solution set are invariant under Z ↦ Z + M, since (0, 0, M) ∈ 𝓛. So work on the circle.
     - Positions eroded by 0.010328 give an interval X of length 2·0.26734 + 0.26734 = 0.80203.
     - The good arc eroded by 0.017889 at each end has length ≥ 0.2439. Remove from it the hole
       (−0.017889 − 2/M, 0.017889 + 2/M) around Z₂ = 0, so that the solution's reduced Z₂ ∈ [2, M − 2] ⊂ [1, M − 2], the range the criterion needs. The hole
       has width ≤ 0.03594 < |X|.
     - The two pieces A₁, A₂ satisfy X + A₁ ∪ X + A₂ = X + (arc), because the hole is shorter than X. That is an
       arc of length ≥ 0.80203 + 0.2439 > 1, i.e. all of ℝ/ℤ (if the hole meets only one end, the length is
       ≥ 0.80203 + 0.2439 − 0.03594 > 1).
     - So some plane value is attained in the eroded set, and Cov3 gives a collision. ∎

**Lemma R7 (configuration (7)).** Under R6, sort the intercepts x < y < z. Then x + y + z = 8 ± 1/M,
1.2199 < x < 1.9467 and 2.4849 < y < 3.03.

*Proof.*
- The sum: for a = m − 2 it is −A* = −(m − 2)²/m ≡ −1/M (mod 4). For c = m − 2 it is C* ≡ +1/M.
- From R6, y > x + 0.72 and z > y + 0.72 (circular distance ≤ linear difference), with all three in (0.95, 3.75).
  So 5.01 < x + y + z < 9.09, and the sum is 8 ± 1/M.
- Then y < z − 0.72 < 3.03 and x > 8 − 1/M − 3.03 − 3.75. Also x ≤ (8 + 1/M − 2.16)/3, and
  y > (8 − 1/M − 3.03)/2. ∎

[R: on all 5,412 ordered R1 pairs of the 1,353 core primes in [12,500, 40,000): the sum is ±1/M; the 268 pairs
satisfying (6) all satisfy (7). Likewise 5,416 pairs and 269 in [40,000, 70,000).]

**Lemma B (box bound).** Let M = 2P, P an odd prime, and V a slope with |V| ≤ √7. Let f(k) = −k² + ak + c with a
even, and C₀ a shift. Let I_k, K, Z_H be circular arcs of lengths l_I, l_K, l_H, each < 1/2. If

  (l_I/2 − 1/P)(l_K/2 − 4/(3√P))(l_H/2 − 4|V|/(3√P)) > 1/(2√P),   (10)

with all three factors positive, then some integer k has k/M ∈ I_k, f(k)/M ∈ Z_H (mod 1) and
V_int⁻¹(f(k) − C₀)/M ∈ K (mod 1).

*Proof.*
1. **Setup.** Let F, G, H₀ be tents of height 1 on the three arcs. Their Fourier coefficients have absolute values
   summing to 1, and F̂(0) = l_I/2. Put Φ(z) = G(V_int⁻¹(z − C₀)/M)·H₀(z/M) on ℤ/M and
   S = Σ_{k mod M} F(k/M)Φ(f(k)). Expanding Φ = Σ_μ Φ̂(μ)e(μz/M) (finite Fourier series on ℤ/M), grouping the
   absolutely convergent double series of G and H₀ by μ ≡ n₂V_int⁻¹ + n₃ gives Σ_μ |Φ̂(μ)| ≤ 1.
2. **μ ≢ 0 (mod P).** Expand F as well. The inner sum Σ_k e((n₁k + μf(k))/M) factors by CRT into a mod-2 sum
   (−1)^{…}(1 + (−1)^{n₁+μ}) (a even) and a mod-P quadratic Gauss sum of absolute value √P. So it vanishes unless
   n₁ ≡ μ (mod 2). The coefficients of F of one parity have absolute values summing to (F(0) ± F(1/2))/2 = 1/2,
   since l_I < 1. These terms total at most Σ_μ|Φ̂(μ)|·(1/2)·2√P ≤ √P in absolute value.
3. **μ ∈ {0, P}.** Since f(k) ≡ k + c (mod 2) and (−1)^{f(k)} = e(Pf(k)/M), these terms equal
   (2/M)[Φ_e F_e + Φ_o F_o] if c is even, with parities swapped if c is odd. Here F_par = Σ_{k of that parity} F(k/M)
   and Φ_par = Σ_{z of that parity} Φ(z). So they are ≥ (2/M)·min(Φ_e, Φ_o)·Σ_k F(k/M).
4. **Lower bounds.**
   - Σ_k F(k/M) ≥ M(l_I/2 − 1/P), since F has total variation 2.
   - For each parity, the z's of that parity carry the P points (y, z) = (V_int⁻¹(z − C₀), z) of a fixed-parity
     class. By the layer-cake formula and the count in Cov2 (level sets of a tent are arcs of length l(1 − s)),
     (1/P)Σ G·H₀ ≥ ∫∫(l_K(1−s) − 2ρ₁)₊(l_H(1−s′) − 2ρ₂)₊ ds ds′
     = [(l_K − 2ρ₁)²/(2l_K)]·[(l_H − 2ρ₂)²/(2l_H)] ≥ (l_K/2 − 2ρ₁)(l_H/2 − 2ρ₂).
5. **Conclusion.** So S/M ≥ (10)'s left side − 1/(2√P) > 0. Some k has F, G, H₀ > 0, i.e. it lies in the three
   open arcs. ∎

**Lemma B′ (all P ≥ 12,500).** For every prime P ≡ 1 (mod 3) with P ≥ 12,500, every slope V of the R6 set (for both
choices of ω and both t), every shift C₀, and each of the boxes H1, H2 and L, there is a position k (resp. s) in
(0.15M, 0.29M) whose cube index z̄ lies in the box's z-range and whose AP position V_int⁻¹(z̄ − C₀) mod M lies in 𝓘.

*Proof.*
- **P ≥ 200,000:** Lemma B with l_I = 0.14, l_K = 0.288, l_H ∈ {0.28, 0.29, 0.245} and |V| ≤ √7. At P = 200,000
  the left side of (10) is ≥ 0.069995·0.141019·0.114612 = 0.0011313 > 0.0011180 = 1/(2√P), the smallest margin
  being box L. The left side increases with P and the right side decreases. [L: also at a grid of P up to 10¹².]
- **12,500 ≤ P < 200,000:** finite computation, `cert.py`. For each (P, ω, t, slope, box), the set
  {V_int⁻¹ z̄ mod M} over the box's positions has largest cyclic gap ≤ N_w = #(𝓘 ∩ ℤ). So every window of N_w
  consecutive residues, i.e. every shift, meets it. Points are taken in increasing k, and the gap is tested on the
  first 64, 128, … of them; a subset with small gaps suffices. Result (`cert_12500_200000.out`): **8,252 primes,
  0 failures, 5.4 s**; worst certified gap 0.279M against N_w ≈ 0.288M; at most 128 points needed. Extended as a
  cross-check of Lemma B over [200,000, 10⁶): 30,243 primes, 0 failures (`cert_200000_1000000.out`, 21.9 s). ∎

*Remark (robustness).* Since the certificate also covers [200,000, 10⁶), Lemma B is needed only for P ≥ 10⁶. There
(10)'s left side is 2.38 times its right side, against 1.012 at P = 200,000. An arithmetic slip of up to a factor 2
in Lemma B's constants would therefore not affect Theorem M2.

**Lemma R (R1 is impossible).**
1. **a = m − 2 (top resonant).** By R6/R7 there is no square collision only if x ∈ (1.2199, 1.9467).
   - If x ≤ 1.70, take box H1. B′ gives k with 0.15M < k < 0.29M, z̄ ∈ (0.005M, 0.285M), and the x-segment's
     position j = V_int⁻¹(z̄ − C) ∈ 𝓘, so Z(j) = z̄. Its digit is 4z̄ + ⌊x + (z̄ + f₀)/M⌋ with argument in
     (1.2249, 1.9851), i.e. 4z̄ + 1, equal to D(k) by the box floors.
   - If x > 1.70, take box H2: the argument is in (2.31, 2.847) and both digits are 4z̄ + 2.
2. **c = m − 2.** Use y ∈ (2.4849, 3.03) and box L: argument in (3.1999, 3.9901), so both digits are 4z̄ + 3.

The cube digit is a digit of n³ and the other a digit of n², so n is not nice. ∎
[R: on the 268 + 269 (6)-satisfying pairs in [12,500, 70,000), at both extreme u, the box collision is present in
the actual digit sets; for every 60th (80th) violating pair, a square collision is present.]

## 6. Proof of Theorem M2

Suppose n is nice with a ≠ c ∈ F(m).
- By Theorem M, b > 100,001 and M ∈ 𝓔.
- By Corollary T, M = 2P with P prime ≡ 1 (mod 3) and P ≥ 12,500.
- By Theorem M's Corollary, {a, c} is the ω–ω pair, killed by Lemma Ω, or an R1 pair, killed by Lemma R. ∎

**Finite parts, exactly:**
1. [C12] covers b ≤ 100,000. It is cited, not re-run here; for words with both digits in F(m), the independent
   check of Theorem M re-verified it to b = 100,001.
2. `cert.py` covers the core bases b = 8P + 1 with 12,500 ≤ P < 200,000, i.e. 100,001 < b < 1,600,001, for the
   box statement only (5.4 s).

No other base needs computation.

## 7. Lemma table

| lemma | statement (short) | status |
|---|---|---|
| T (transverse wall sweep) | M = DH, D odd ≥ 23, H even ≥ 32, coprime, M ≥ 1,000 ⇒ cube runs < 0.29M | **proved here** |
| Corollary T | 𝓔 ⇒ M = 2P | **proved here** |
| Sq (square segments) | digits of n² on four segments = 4Z + ⌊d + (Z + f₀)/M⌋, Z an AP, d = table intercept | **proved here** |
| Λ, Cov2, Cov3 (plane covering) | Eisenstein ideal lattice gives coordinate errors 2\|V\|/(3√P); spacing g \| M (g \| P if α + β − γ odd) | **proved here** |
| Ω (ω–ω) | some listed segment pair has ρ ≤ 0.8 and then collides, P ≥ 12,500 | **proved here** |
| R0, box floors | m − 2 square = all class-0 digits on the range; m − 2 cube digits in normal form | **proved here** |
| R6 (restrictions (6)) | 0.95 < d_i < 3.75, pairwise > 0.72, including the circular (C, D, t = 1) case | **proved here** |
| R7 (configuration (7)) | x ∈ (1.22, 1.95), y ∈ (2.48, 3.03) | **proved here** |
| B (box bound, Fourier + Gauss sums + Eisenstein covering) | inequality (10) ⇒ box point; holds for P ≥ 200,000 | **proved here** (the advisor's (8) is not used) |
| B′ (finite part) | 12,500 ≤ P < 200,000 by `cert.py` | **proved by computation here**: 8,252 primes, 0 failures |
| R (R1 impossible) | box collision with the m − 2 cube | **proved here** |
| Theorem M2 | no nice root with both digits in F(m), every base | **proved** (given [C12] and `cert.py`) |
