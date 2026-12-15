# XII-5: an effective classification lemma for long ends (2026-12-12, started 19:33 UTC)

*Corrections 2026-12-15 03:26 UTC, from the second reading `CHECK-B.md` (proved, with the gaps filled). Nothing used
elsewhere changes: (1) H(1/14) and H(1/20) were tabled rounded down although H is an upper bound; they now read 93.97
and 160.61 (no corollary uses these two values, and the integer bound ⌊H⌋ is unchanged). (2) Corollary P′: the
monotonicity step now says why the +ρ term does not spoil it (2M̄ > 1 + 2/b). (3) Lemma 2 is cosmetic at E = 7, 8
(the K ≥ 7 convention); irrelevant at m ≥ 10⁶.*

Everything below is proved here line by line, except the inputs marked **[C12]** (the reduction to the two ends,
`DAN12/C12/SKETCH.md`) and **[N]** (Lemma N(i) of `PUSH24/XII2/PROOF.md`: the cube digits as ⌊b{F(k)/m}⌋). The method
is the one proposed by the outside model in `ADVISOR/2026-12-12-c12-round3.astra63-2.txt` (median split, minorant
sinc²(2z)/(1 − 4z²), Gauss expansion); I re-derived every step, made the changes listed in §9, and every lemma has an
exact or double-precision test in `check.py` (part letters in brackets; output `check.out`).

## 0. Setting and results

b ≥ 3, m = b − 1, L = ⌈b/5⌉, e(z) = exp(2πiz), ‖z‖ = distance to ℤ. A digit is 1 ≤ x ≤ m. Put s = x² mod m,
X = x³, g = gcd(x², m), d = gcd(X, m). J(x), K(x) are the low and high ends of [C12] (definitions in
`PUSH24/XII2/PROOF.md` §0). For x = 0 (possible for c only): J(0) = 0, both lowest digits being 0. For x = m:
J(m) ≤ 1 (the low cube digits of −1 are all m) and K(m) = 2 by definition, so **from now on 1 ≤ x < m.**

For 0 < α < 1/5 and m ≥ 1 put t = t(α, m) = (αm − 6)/2 and

- δ(α, m) = (1/2 − 8/b³)/(2b/t − 1/2),
- **B₁(α)** = the least m with √m·(4b − t) < t²(1 − 16/b³) (equivalently √m/t < δ(α, m));
- R(α) = the least integer R with B_t(R) < δ, where B_T(r) = (1 + r²/(4T²))/√r, and t, δ taken at m = B₁(α);
- u(α) = R^{3/4}/(t√δ) and **H(α)** = (m/t)/(π√δ·√(1 − u²)), all at m = B₁(α).

| α | B₁(α) | R(α) | H(α) | δ at B₁ | [(2/α)(8/α − 1)]² (advisor's rounding) |
|---|---|---|---|---|---|
| 1/8 | 1,016,260 | 3,978 | 40.51 | 0.015872 | 1,016,064 |
| 1/10 | 2,496,644 | 6,250 | 56.66 | 0.012658 | 2,496,400 |
| **3/40** | **7,940,196** | **11,174** | **87.32** | 0.009464 | 7,939,872 |
| 1/14 | 9,660,004 | 12,330 | 93.97 | 0.009009 | 9,659,664 |
| 1/20 | 40,450,084 | 25,290 | 160.61 | 0.006289 | 40,449,600 |
| 1/30 | 205,636,324 | 57,130 | 295.30 | 0.004184 | 205,635,600 |

[H: computed by bisection; the condition holds at B₁, fails at B₁ − 1, holds on a grid above; B_t(R) < δ ≤ B_t(R − 1).]

**Theorem C (classification).** Let α ∈ (0, 1/5), m ≥ B₁(α), and let x < m have J(x) ≥ αm or K(x) ≥ αm. Then there are
integers r, e₀, p with

- r | m/d, 1 ≤ r < R(α); e₀ | d and gcd(e₀r, X) = e₀; 1 ≤ p < 2e₀r and gcd(p, e₀r) = 1,

such that, with τ′ the residue of absolute value ≤ e₀m/2:

- (r odd) p·X ≡ τ′ (mod e₀m), and
- (r even) p·X + e₀m/2 ≡ τ′ (mod e₀m),

with 0 < |τ′| ≤ H(α)·e₀·r^{3/4} and e₀ | τ′. Reduced mod m: **q·x³ ≡ τ (mod m)** with q = p, τ = τ′ (r odd) or
q = 2p, τ = 2τ′ (r even); d | τ, τ ≢ 0 (mod m). Moreover g ≤ G(α) and d ≤ D(α) (§5; G = 13, D = 27 at α = 3/40).
**Range:** α ∈ {1/8, 1/10, 3/40, 1/14, 1/20, 1/30}, the tabled values; for another α the proof applies verbatim once
B₁(α) > 8D(α)² and G(α)² < B₁(α) are checked (true for all six).

**Corollary P (m/g prime).** If moreover m/g is prime, then r = 1: there are e₀ | g and 1 ≤ q < 2e₀ with gcd(q, e₀) = 1
and 0 < |τ″| ≤ H(α) such that **q·(x³/e₀) ≡ τ″ (mod m)** (so q·x³ ≡ e₀τ″, q < 2g, |e₀τ″| ≤ H(α)·g). For m prime:
**x³ ≡ τ (mod m), 0 < |τ| ≤ 87** at α = 3/40 (≤ 56 at α = 1/10).

**Corollary P′ (prime m, larger m).** If m is prime and m ≥ 22,026,351 (α = 3/40), resp. m ≥ 6,880,923 (α = 1/10),
then an end ≥ αm forces **x³ ≡ τ (mod m) with 0 < |τ| ≤ 13** (resp. ≤ 10).

**Composite m.** Theorem C is the statement; its list depends on the divisors of m/d below R and is **not small**:
in absolute terms it is q < 4·27·11,173 = 1,206,684 and |τ| ≤ 5.13·10⁶ (α = 3/40), which says nothing for m below
about 10¹². Proposition D (§7) is a per-m sieve that shrinks the list when m/d has few divisors in [r₀, R); §7
measures how often.

**Corollary E (conjecture 12).** Let m ≥ B₁(3/40) = 7,940,196 and let a ≠ c be an end-passing pair
(K(a) + J(c) ≥ L). Then **either both a and c lie in 𝒞(3/40), or one of them has an end ≥ m/8 and lies in 𝒞(1/8)**
(the list of Theorem C with R = 3,978, H = 40.51). In every case the digit with the longer end lies in 𝒞(1/10).
Here 𝒞(α) denotes the set of x satisfying the conclusion of Theorem C at α. The proviso "or one end ≥ m/8" is removed
exactly when ends ≥ m/8 are excluded for the classes of 𝒞(1/8); that is not proved in general (§8).

## 1. The two progressions

**Lemma 1 (digit forms).** Let 1 ≤ x < m, x² = q₂m + s with 0 ≤ s < m.

(a) *Low square.* Digit k of the b-adic x²/m² is S₀ = x² mod b for k = 0, and for k ≥ 1 it is
y_k = N_k + [N_k ≥ s], N_k = [(k + 1)s − q₂ − 1]_m, except that y₁ = (N₁ + [N₁ ≥ s] + 1) mod b when b | x². In both
cases y_k ≡ A + l_k (mod b) with **A = s + 1, l_k = [ks − q₂ − 1]_m ∈ [0, m)** for every k ≥ 2, and for k = 1 if b ∤ x².
(b) *High square.* Digit j ≥ 1 of (x/m)² is y_j = N + [N + s ≥ m] (N = [q₂ + (j − 1)s]_m), and
y_j ≡ A + l_j (mod b) with **A = −s, l_j = [q₂ + js]_m**.
(c) *Cubes* [N]. Digit j ≥ 0 of −X/m³ is ⌊b{F(−j − 1)/m}⌋ and digit j ≥ 1 of (x/m)³ is ⌊b{F(j − 1)/m}⌋, where
F(k)/m = X·C(k, 2)/m + X·k/m² + X/m³.

*Proof.* (a) x²/m² = 1 − ρ with ρ = (m² − x²)/m² ∈ (0, 1). By the argument of [N] (purely periodic expansion of −R/Q,
0 < R < Q, gcd(Q, b) = 1), digit k of −ρ is ⌊b{b^(−k−1)ρ}⌋, and b^(−k−1) ≡ 1 − (k + 1)m (mod m²) since b ≡ 1 + m. As
m² − x² ≡ −s (mod m) and x² ≡ q₂m + s, {b^(−k−1)ρ} = {((k + 1)s − q₂)/m − s/m²} = N_k/m + (m − s)/m² (the right side
lies in [0, 1)). Then b·(N_k/m + (m − s)/m²) = N_k + (N_k + (m − s)(1 + 1/m))/m, whose integer part is N_k + 1 if
N_k ≥ s and N_k otherwise. Adding 1 to −ρ adds 1 to digit 0 and carries while the digit is m. Digit 0 of −ρ equals m
iff N₀ = m − 1 ≥ s, i.e. s ≡ q₂ (mod m), i.e. s = q₂, i.e. x² = s·b; then digit 0 becomes 0 and 1 is carried into
digit 1. The carry never passes digit 1: that would need digit 1 of −ρ to be m as well, i.e. N₁ = m − 1, i.e.
2s ≡ q₂ = s (mod m), so s = q₂ = 0 and x = 0. So digits k ≥ 2 are those of −ρ. Digit 0 of x²/m² is
x²·m⁻² ≡ x² (mod b) since m ≡ −1. Finally, if N ≥ s then N + 1 = (s + 1) + (N − s); if N < s then N = (s + 1) + (N − s + m) − b. So
y ≡ (s + 1) + [N − s]_m (mod b) and [N_k − s]_m = [ks − q₂ − 1]_m.
(b) Digit j of (x/m)² is ⌊b{b^(j−1)x²/m²}⌋ and b^(j−1) ≡ 1 + (j − 1)m (mod m²), so the phase is
(q₂ + (j − 1)s)/m + s/m² = N/m + s/m² ∈ [0, 1). Then b·(N/m + s/m²) = N + (N + s + s/m)/m with integer part
N + [N + s ≥ m] (for s = 0 the phase is constant and the digit is N). With l = [N + s]_m: if N + s ≥ m,
y = N + 1 = l − s + b; otherwise y = N = l − s. So y ≡ l − s (mod b).
(c) is Lemma N(i) of `PUSH24/XII2/PROOF.md` (X < m³ since x < m). ∎ [B: 72,000 digits from carries and long division,
0 mismatches, 12 carry cases at k = 1.]

**Lemma 2 (windows).** Let E ≥ 7 and T = ⌊(E − 5)/2⌋ ≥ 1. If J(x) ≥ E or K(x) ≥ E, there are 2T − 1 consecutive
positions P = {k_c − T + 1, …, k_c + T − 1} of square digits y_p ≡ A + l_p (mod b), l_p = [l + ps]_m (some l), and
2T − 1 consecutive integers Q = {k₀ − T + 1, …, k₀ + T − 1} with cube digits ⌊b{φ(k)}⌋, φ(k) = F(k)/m, such that
all 2(2T − 1) digits are pairwise distinct. (Up to the substitution k ↦ −k for the low end, which does not change
anything below; I write the low-end arguments as k = −j − 1.)

*Proof.* Low end, v = J(x) ≥ E: the 2v low digits of x²/m² and −X/m³ are distinct [C12]; use square positions
2, …, 2T ≤ E − 1 (Lemma 1(a)) and cube positions j = 0, …, 2T − 2. High end, u = K(x) ≥ E: the forced digits for u
(and hence for E ≤ u: the condition is monotone in u) are distinct [C12]: square digits z₂+1 … u − 3 and cube digits
z₃+1 … u − 4 after the point, with z₂ ≤ 1 and z₃ ≤ 2 (because (x/m)² ≥ m⁻² > b⁻² and (x/m)³ > b⁻³). Use square
digits z₂ + 1, …, z₂ + 2T − 1 ≤ 2T ≤ E − 5 and cube digits z₃ + 1, …, z₃ + 2T − 1 ≤ E − 4. ∎

In particular the 2T − 1 values l_p (p ∈ P) are distinct, so **2T − 1 ≤ m/g** (the AP with step s has period
m/g), and with E ≥ αm we get 2T − 1 ≥ αm − 7, hence **g ≤ m/(αm − 7)**.

## 2. The minorant

**Lemma 3.** Let sinc(z) = sin(πz)/(πz) and f(z) = sinc²(2z)/(1 − 4z²) (continuous; f(±1/2) = 0). Then
(i) f(0) = 1, f(n) = 0 for integers n ≠ 0, f(z) ≤ 0 for |z| ≥ 1/2, and f ≤ 1;
(ii) F := f̂ (F(t) = ∫f(z)e(−tz)dz) is F(t) = (2 − |t| + sin(π|t|)/π)/4 for |t| ≤ 2 and 0 otherwise; F ≥ 0, F(0) = 1/2,
F(1) = 1/4, F nonincreasing on [0, 2];
(iii) for b ≥ 2, ε_b := Σ_{2m ≤ |h| < 2b} F(h/b) = 2F(2 − 2/b) + 2F(2 − 1/b) < 8/b³.

*Proof.* (i) sin(2πn) = 0; for |z| ≥ 1/2, sinc² ≥ 0 and 1 − 4z² ≤ 0. (ii) sinc(2z) is the transform of
(1/2)·1_[−1,1], and sinc(2z)/(1 − 4z²) is the transform of G(t) = ((1 + cos πt)/2)·1_[−1,1](t): indeed
∫_{−1}^{1} G(t)e(−tz)dt = sinc(2z) + (1/2)(sinc(1 − 2z) + sinc(1 + 2z)) = sinc(2z) + 4z²sinc(2z)/(1 − 4z²). So
F = (1/2)1_[−1,1] ∗ G ≥ 0, supported in [−2, 2], and for 0 ≤ t ≤ 2, F(t) = (1/2)∫_{t−1}^{1}(1 + cos πu)/2 du
= (2 − t + sin(πt)/π)/4. F′(t) = (−1 + cos πt)/4 ≤ 0. f ≤ ∫F = f(0) = 1 since F ≥ 0. (iii) With a ∈ (0, 1],
F(2 − a) = (a − sin(πa)/π)/4 ≤ π²a³/24 (sin y ≥ y − y³/6), so ε_b ≤ (π²/12)(8 + 1)/b³ < 8/b³. ∎
[A1–A7: numerical transform within 3·10⁻¹¹, convolution, Poisson Σ_j F(z + j) = 1, signs, ε_b.]

**Periodisation.** For an integer y and a real φ, by Poisson summation (finite sum on the right),
Ψ_y(φ) := Σ_{ν∈ℤ} f(b(φ − ν) − y − 1/2) = (1/b)·Σ_h F(h/b)·e(h(φ − (y + 1/2)/b)).
If 0 ≤ y < b and ⌊b{φ}⌋ ≠ y then **Ψ_y(φ) ≤ 0**: the term ν = ⌊φ⌋ has argument z = b{φ} − y − 1/2 with |z| ≥ 1/2
(|z| < 1/2 would put b{φ} in (y, y + 1)), and z ∈ [−b + 1/2, b − 1/2), so every other term has argument
z − b(ν − ⌊φ⌋) of absolute value ≥ 1/2. Ψ_y depends on y mod b only.

## 3. The certificate

Fix x and windows P, Q as in Lemma 2. Let a_i = l_{k_c+i} and b_j = [js]_m for 0 ≤ i, j < T. Then
l_{k_c+i−j} = [a_i − b_j]_m, the a_i are distinct, and the b_j are distinct (b_j ≡ l_{k_c+j} − l_{k_c}).

**Lemma 4 (median split).** Put n₂ = ⌈T/2⌉. There are I, J ⊂ {0, …, T − 1} with |I| = |J| = n₂ and ε ∈ {0, 1} such
that a_i − b_j ≥ 0 for all (i, j) ∈ I × J if ε = 0, and a_i − b_j < 0 for all of them if ε = 1. Hence
y_{k_c+i−j} ≡ A + εm + a_i − b_j (mod b) on I × J.

*Proof.* Let a_(1) < … < a_(T) and b_(1) < … < b_(T) be the order statistics. Let I⁺ (J⁻) be the indices of the n₂
largest a's (smallest b's). If a_(T−n₂+1) ≥ b_(n₂), take I⁺ × J⁻, ε = 0. Otherwise a_(T−n₂+1) < b_(n₂); take the n₂
smallest a's and the n₂ largest b's: for T = 2n₂ − 1 the two critical order statistics are a_(n₂) < b_(n₂); for
T = 2n₂, a_(n₂) < a_(n₂+1) < b_(n₂) < b_(n₂+1). In both cases every a in the lower set is below every b in the upper set;
ε = 1. Then [a_i − b_j]_m = a_i − b_j + εm. ∎ [C1: 36 real ends.]

Let v be the law of the position k_c + i − j for (i, j) uniform on I × J, and w_T(κ) = (T − |κ|)₊/T², a probability
on |κ| < T with Σ_κ w_T(κ)e(κz) = D_T(z) := |T⁻¹Σ_{j<T} e(jz)|² = sin²(πTz)/(T² sin²(πz)) ≥ 0. Put

V(h) = Σ_p v_p e(−h·y_p/b),  U(h) = Σ_κ w_T(κ) e(h·φ(k₀ + κ)).

By Lemma 4, |V(h)| = |P(h)|·|Q(h)| with P(h) = n₂⁻¹Σ_{i∈I} e(−h a_i/b), Q(h) = n₂⁻¹Σ_{j∈J} e(−h b_j/b).

**Lemma 5 (mass).** Σ_{h∈ℤ} F(h/b)|V(h)| ≤ b/n₂ ≤ 2b/T. So Σ_{h≠0} F(h/b)|V(h)| ≤ b/n₂ − 1/2.

*Proof.* By Poisson, for an integer Δ, Σ_h F(h/b)e(−hΔ/b) = b·Σ_n f(Δ + nb) = b·[b | Δ] (Lemma 3(i)). Expanding,
Σ_h F(h/b)|P(h)|² = n₂⁻²Σ_{i,i′∈I} b·[b | a_i − a_i′] = b/n₂, because the a_i are distinct elements of [0, m). The same
holds for Q. Cauchy–Schwarz with weights F ≥ 0. V(0) = 1 and F(0) = 1/2. ∎
[C2, C3: real ends and 60 adversarial APs; the ratio reaches 1.0000000000, so the bound is attained.]

**Lemma 6 (certificate).** With δ_T := (1/2 − ε_b)/(b/n₂ − 1/2), some 1 ≤ h ≤ 2m − 1 has |U(h)| ≥ δ_T.

*Proof.* Every pair (square position p ∈ P, cube position k ∈ Q) has distinct digits, so Ψ_{y_p}(φ(k)) ≤ 0 (take the
representative of y_p in [0, b)). Average over p ~ v and k = k₀ + κ with κ ~ w_T:
0 ≥ (1/b)Σ_h F(h/b)e(−h/(2b))·V(h)·U(h). The term h = 0 is 1/2. Hence 1/2 ≤ Σ_{h≠0}F(h/b)|V(h)||U(h)|; drop
2m ≤ |h| < 2b (|V|, |U| ≤ 1, total < ε_b), use |U(−h)| = |U(h)| and Lemma 5. ∎
[G1: the full sum is ≤ 0 on 25 real ends (exact digits); G2, G3: max|U| ≥ δ_T with ratio ≥ 106 at m ≈ 600–2000; G4: the §5 inversion chain on 61,069 frequencies.]

Only square–square and square–cube distinctness are used; cube–cube distinctness is not.

## 4. The quadratic sums

For 1 ≤ h ≤ 2m − 1 write h/m = p/ℓ in lowest terms (ℓ | m, 1 ≤ p < 2ℓ), e₀ = gcd(ℓ, X), r = ℓ/e₀,
a = pX/e₀. Then gcd(a, r) = 1 (gcd(p, ℓ) = 1 and gcd(X/e₀, ℓ/e₀) = 1), gcd(p, e₀r) = 1, and **r | m/d** (prime by
prime: v_p(r) = max(0, v_p(ℓ) − v_p(X)) ≤ max(0, v_p(m) − v_p(X)) = v_p(m/d)). Since C(k, 2) ∈ ℤ and
hX/m − a/r ∈ ℤ,

h·φ(k) ≡ (a/r)·C(k, 2) + β·k + const (mod 1), β = hX/m², rβ = pX/(e₀m).

**Lemma 7 (expansion).** Let r ≥ 1, gcd(a, r) = 1, ψ(k) = aC(k, 2)/r, and η = 0 (r odd), η = 1/2 (r even). Then
e(ψ(k)) = Σ_{t mod r} c_t e((t + η)k/r) for all k ∈ ℤ, with |c_t| = r^(−1/2) for every t.

*Proof.* ψ(k + r) − ψ(k) = ak + a(r − 1)/2, which is ≡ 0 (mod 1) for r odd and ≡ 1/2 for r even (a odd, r − 1 odd).
So k ↦ e(ψ(k) − ηk/r) has period r, and its finite Fourier expansion on ℤ/r gives the formula with
c_t = r⁻¹Σ_{k mod r} e(ψ(k) − (t + η)k/r). For |c_t|: with k = k′ + u,
|r c_t|² = Σ_{u mod r} e(aC(u, 2)/r − (t + η)u/r)·Σ_{k′ mod r} e(auk′/r)
(the summand e(ψ(k′ + u) − ψ(k′)) is r-periodic in k′ in both cases), and the inner sum is r·[r | u]. So |rc_t|² = r. ∎
[E1, E2: every (a, r) with r ≤ 60, reconstruction error 5·10⁻¹⁵, |c_t| exact.]

**Lemma 8 (two bounds).** For 1 ≤ h ≤ 2m − 1, with r, e₀, p as above and θ = ‖pX/(e₀m) + η‖:
(i) |U(h)| ≤ A_T(r) := √r·Σ_{r|κ} w_T(κ) ≤ B_T(r) = (1 + r²/(4T²))/√r, and A_T(r) = √r/T for r ≥ T;
(ii) |U(h)| ≤ r^{3/2}/(T² sin²(πθ)).

*Proof.* By Lemma 7, U(h) = e(c)·Σ_t c_t·Σ_κ w_T(κ) e(((t + η)/r + β)(k₀ + κ)), so
|U(h)| ≤ r^(−1/2)·Σ_{t mod r} D_T((t + η)/r + β). (i) Σ_{t mod r} D_T(z + t/r) = Σ_κ w_T(κ)e(κz)·Σ_t e(κt/r)
= r·Σ_{r|κ} w_T(κ)e(κz) ≤ r·Σ_{r|κ} w_T(κ). With N = ⌊(T − 1)/r⌋, T²·Σ_{r|κ}w_T(κ) = T(2N + 1) − rN(N + 1)
≤ max over real N = T²/r + r/4. For r ≥ T only κ = 0 remains. (ii) D_T(z) ≤ 1/(T² sin²πz) and
Σ_{t mod r} csc²(π(z + t/r)) = r² csc²(πrz); here rz = η + rβ. ∎
[E3, E4; F1–F3: 36,000 (digit, h) pairs, max ratios 0.99995 and 1.000000 (the second bound is attained).]

## 5. Proof of Theorem C

Let E = ⌈αm⌉ and T = ⌊(E − 5)/2⌋, so **T ≥ t = (αm − 6)/2** and n₂ ≥ t/2, whence **δ_T ≥ δ(α, m)** (Lemma 3(iii)).

*Monotonicity.* Put Φ(m) = t²(1 − 16/b³) − √m(4b − t). Φ(m)/m^{3/2} = (t²/m^{3/2})(1 − 16/b³) − (4b − t)/m: the
factor t²/m^{3/2} = (αm − 6)²/(4m^{3/2}) is increasing for αm > 6 (log-derivative 2α/(αm − 6) − 3/(2m) > 0), 1 − 16/b³
is increasing, and (4b − t)/m = 4 + 4/m − α/2 + 3/m is decreasing. So Φ > 0 for every m ≥ B₁(α). Also δ(α, m),
t(α, m) increase and m/t decreases with m, and B_T(r) decreases in T. Hence for every m ≥ B₁: **√m/T < δ_T**,
B_T(R) < δ_T, R^{3/4}/(T√δ_T) ≤ u(α) < 1, and (m/T)/(π√δ_T√(1 − u²)) ≤ H(α). [H1]

Take h from Lemma 6: |U(h)| ≥ δ_T. 
- *r is small.* If r ≥ T, A_T(r) = √r/T ≤ √(m/d)/T < δ_T, impossible. So r < T, and B_T(r) ≥ A_T(r) ≥ δ_T. B_T is
  decreasing on [1, T) (B_T′(r) = −r^(−3/2)/2 + 3r^(1/2)/(8T²) < 0 for r² < 4T²/3) and B_T(R) < δ_T with R < t ≤ T, so
  **r < R**.
- *The residue.* By Lemma 8(ii), sin(πθ) ≤ r^{3/4}/(T√δ_T) ≤ u < 1, so θ ≤ arcsin(u_r)/π ≤ u_r/(π√(1 − u²)) with
  u_r = r^{3/4}/(T√δ_T) (arcsin y ≤ y/√(1 − y²)). Let τ′ be the residue of pX + ηe₀m mod e₀m of least absolute
  value; ηe₀m ∈ ℤ because r even forces m even. Then |τ′| = e₀mθ ≤ e₀r^{3/4}·(m/T)/(π√δ_T√(1 − u²)) ≤ H·e₀·r^{3/4}.
  e₀ divides X, e₀m and ηe₀m (r even ⇒ 2 | m ⇒ e₀m/2 = e₀(m/2)), hence τ′.
- *Mod m.* r odd: pX ≡ τ′ (mod e₀m), so (mod m). r even: 2pX ≡ 2τ′ − e₀m (mod 2e₀m), so 2pX ≡ 2τ′ (mod m). d | X and
  d | m give d | τ.
- *τ′ ≠ 0.* If τ′ = 0 then e₀m | pX + ηe₀m. For r odd: m | p·(X/e₀), and gcd(X/e₀, m) | d, so (m/d) | p; r | m/d and
  gcd(p, r) = 1 give r = 1, then p < 2e₀ ≤ 2d and m/d ≤ p give m < 2d². For r even: e₀m | 2pX, so (m/d) | 2p, r | 2,
  r = 2, p < 4e₀ ≤ 4d and m < 8d². Both contradict m ≥ B₁(α) > 8D(α)² ≥ 8d² (D(α) below; the middle inequality is
  checked for every tabled α in [H4]).
- *τ ≢ 0 (mod m).* (Repaired after the check; v1 used |τ| ≤ 2|τ′| < m, which needs d small.) The same argument applies
  to the reduced congruence: if qX ≡ 0 (mod m) with q = p (r odd), then (m/d) | p, so r = 1 and m < 2d²; with q = 2p
  (r even), (m/d) | 2p, so r = 2 and m < 8d². Both are excluded by m > 8d², for every α.
- *g and d.* g ≤ m/(αm − 7) (Lemma 2). For each prime p: v_p(d) = min(3v_p(x), v_p(m)) ≤ v_p(g) + ⌊v_p(g)/2⌋ (if
  2v_p(x) < v_p(m), v_p(g) = 2v_p(x) is even and v_p(d) ≤ 3v_p(x); otherwise v_p(d) = v_p(g) = v_p(m)). So
  d | g·Π p^⌊v_p(g)/2⌋. Since m/(αm − 7) decreases in m, g ≤ G(α) := ⌊B₁/(αB₁ − 7)⌋ and
  **d ≤ D(α) := max_{g ≤ G(α)} g·Π p^⌊v_p(g)/2⌋ ≤ G(α)^{3/2}**: (G, D) = (8, 16), (10, 27), (13, 27), (14, 27),
  (20, 64), (30, 125) for α = 1/8, 1/10, 3/40, 1/14, 1/20, 1/30, and B₁(α) > 8D(α)² in each case.
  [H2: every x, m < 1,500; H4: G, D, B₁ > 8D², G² < B₁.] ∎

## 6. m/g prime; prime m

*Proof of Corollary P.* g ≤ G(α) < m/g (G(α)² < B₁ ≤ m), so P′ := m/g is a prime not dividing g; P′ ∤ x (else P′ | gcd(x², m) = g), so
d = g (g | d | m and P′ ∤ d) [H3]. Hence m/d = P′ and r ∈ {1, P′}; P′ ≥ m/13 > T, so r = P′ is excluded in §5 and
r = 1: ℓ = e₀ | g, q = p < 2e₀ with gcd(p, e₀) = 1, and τ′ = e₀τ″ with |τ″| ≤ H. For m prime, g = d = e₀ = 1. ∎

*Proof of Corollary P′.* For prime m every h ∈ [1, 2m) other than h = m has r = m ≥ T, so |U(h)| ≤ ρ := √m/T, and
U(m) = Σ w_T(κ)e(F(k₀ + κ)) has |U(m)| = D_T(X/m) (X·C(k, 2) ∈ ℤ). Let M = Σ_{0<|h|<2m}F(h/b)|V(h)| ≤ b/n₂ − 1/2 and
v = 2F(m/b)|V(m)| ≤ 2F(1 − 1/b) ≤ (1 + 2/b)/2. Lemma 6's inequality gives 1/2 − ε_b ≤ v|U(m)| + ρ(M − v), so when
1/2 − ε_b − ρM > 0, |U(m)| ≥ 2(1/2 − ε_b − ρM)/(1 + 2/b) + ρ. If ‖z‖ ≥ 1/(2T) then D_T(z) ≤ 1/(T² sin²(π/(2T))).
The lower bound is decreasing in ρ and in M, so replacing T by t (ρ ≤ √m/t, M ≤ 2b/t − 1/2) only weakens it; with t
it is increasing in m (√m/t, 2b/t, ε_b and 1 + 2/b decrease; the term +ρ does not spoil this, because 2M̄ > 1 + 2/b
for M̄ = 2b/t − 1/2), while 1/(t² sin²(π/(2t))) decreases. At the stated
thresholds it exceeds 1/(t² sin²(π/(2t))) ≥ 1/(T² sin²(π/(2T))), so ‖X/m‖ < 1/(2T) and
|τ| < m/(2T) ≤ m/(αm − 6) < 13.34 (resp. 10.01). ∎ [I1, I2]

So for prime m the lemma is a genuine classification: at α = 3/40, at most 3·174 digits per base (x³ ≡ τ, 0 < |τ| ≤ 87)
from 7.94·10⁶, at most 3·26 from 2.2·10⁷. (The data say more: for prime m near 10⁴–3·10⁴ no end reaches m/30 at all,
`ADVISOR/2026-12-12-c12-round3.md` T3.)

## 7. Composite m: subgroup masses and a per-m sieve

**Lemma 9 (subgroup mass).** Let D | m/d, k = dD, n = m/k. Then {1 ≤ h < 2m : r_h | D} = {h : n | h}, and

Σ_{h≠0, n|h} F(h/b)|V(h)| ≤ M(D) := min(c_g·N_k·bk/m, b)/n₂ − 1/2, N_k = 1 + ⌊(T − 1)g/k⌋, c_g = 3 if g = 1, else 1.

*Proof.* r_h | D ⇔ ℓ_h | dD prime by prime (v_p(ℓ) − min(v_p(ℓ), v_p(X)) ≤ v_p(D) ⇔ v_p(ℓ) ≤ v_p(D) + v_p(X) when
v_p(ℓ) > v_p(X), and v_p(dD) = v_p(D) + min(v_p(X), v_p(m)) with v_p(D) = 0 when v_p(X) ≥ v_p(m)) ⇔ n | gcd(h, m).
Poisson on nℤ: Σ_{n|h}F(h/b)e(−hΔ/b) = (b/n)Σ_v f(Δ + vb/n). With b/n = k(1 + 1/m) > 1, at most one v has
|Δ + vb/n| < 1/2, its term is ≤ 1, the others are ≤ 0. For |Δ| < m such a v satisfies |v|k/m < 1, so
Δ ≡ 0, ±1 (mod k). For Δ = a_i − a_i′ ≡ (i − i′)s (mod k) and gcd(s, k) = g (g | d | k): if g > 1 only Δ ≡ 0 is possible,
and for fixed i each admissible residue fixes i′ mod k/g, at most N_k values in [0, T). So
Σ_{n|h}F|P|² ≤ (b/n)c_gN_k/n₂, also ≤ b/n₂ (Lemma 5); the same for Q; Cauchy–Schwarz; subtract h = 0. ∎
[D1: the subgroup identity for every h, 400 random (m, x, D); D2: 371 tests, never exceeded.]

**Proposition D (divisor cover).** Let S be a set of divisors of m/d, γ ≥ √(m/d)/T, and group the divisors r ∉ S of m/d
with A_T(r) > γ into groups G_i with every r ∈ G_i dividing some D_i | m/d; u_i = max_{G_i}A_T. If

γ·(b/n₂ − 1/2) + Σ_i (u_i − γ)·M(D_i) < 1/2 − ε_b,

then some 1 ≤ h < 2m with r_h ∈ S has |U(h)| > γ, and Theorem C holds with r ∈ S and H replaced by
(m/T)/(π√γ√(1 − u_γ²)), u_γ = max_S r^{3/4}/(T√γ).

*Proof.* Otherwise Σ_{0<|h|<2m}F|V||U| ≤ γΣF|V| + Σ_i(u_i − γ)Σ_{h: r_h∈G_i}F|V|, each inner sum lies in the subgroup of
D_i (Lemma 9), contradicting Lemma 6's inequality. The inversion is §5 verbatim with δ_T replaced by γ. ∎

**The advisor's example, corrected.** m = 2·2520·5003 = 25,215,120, α = 3/40, γ = 0.00376, (g, d) = (2, 2) as posed
(one group: divisors of 2520; singletons 5003j for j | 2520, j ≤ 14, the ones the advisor omitted): left side 0.527 at
cutoff 225 (**fails**), 0.462 at cutoff 500 (**holds**); the best cutoff my search finds is 360. But **(g, d) = (2, 2) is
not realisable for this m**: v₂(m) = 4 forces v₂(g) ∈ {0, 2, 4}. For the realisable g = d = 1 (units), the best cutoff
is 1,680 (γ = 0.00531). [J1]

**How large the composite list is (survey, g = d = 1, 150 consecutive m in each window).** [J2]

| window | cover criterion shrinks the plain list | list is r = 1 only | max retained r ≤ 100 | list size (triples) ≥ m |
|---|---|---|---|---|
| m ∈ [B₁, B₁ + 150) | 0 | 11 | 59 | 79 |
| [4B₁, 4B₁ + 150) | 82 | 16 | 63 | 40 |
| [16B₁, 16B₁ + 150) | 86 | 15 | 76 | 27 |

"Triples" = Σ_{r∈S} #{p < 2r, (p, r) = 1}·(2⌊H_γ r^{3/4}⌋ + 1) — a count of (r, p, τ) conditions, not of digits. At
B₁ about half the m have a list at least as large as m, i.e. Theorem C says nothing useful there; the share falls
with m. So for composite m the lemma is **not a uniform small list**; it is a per-m sieve.

## 8. Consequences for conjecture 12

*Proof of Corollary E.* L = ⌈b/5⌉ ≥ (m + 1)/5. If J(c) ≥ αm and K(a) ≥ αm with α = 3/40, Theorem C puts both in
𝒞(3/40). Otherwise one end is ≤ ⌈αm⌉ − 1, and the other is ≥ L − ⌈αm⌉ + 1 ≥ (m + 1)/5 − αm ≥ m/8, so Theorem C at
α = 1/8 (B₁(1/8) = 1,016,260 ≤ m) applies to it. The longer end is ≥ L/2 ≥ m/10 and B₁(1/10) ≤ m. ∎

**For which α does "K(a) + J(c) ≥ L" force both digits into 𝒞(α)?** For any α ≤ 1/10 with m ≥ B₁(α), provided no
digit has an end ≥ (1/5 − α)m − 1. Nothing in this file bounds ends from above. Proved upper bounds exist only for
named q = 1 families via the reflection walls (Lemmas W, W_τ, W3 of `PUSH24/XII2`: about m/8 + O(1) for F and
σ/2 + Ē in general). The enumeration (bases 101–30,001, `check.out` K) finds ends above m/8: 0.144m (m = 1,101), 0.131m (m = 3,678),
0.1257m (m = 10,072, x = m − 2); so ends ≥ m/8 do occur at these sizes.
The roadmap's "partner ≥ 3m/40" is the case α = 3/40 of this proviso: it **assumes** every end ≤ m/8. Corollary E
needs no assumption: it replaces the proviso by a second class list 𝒞(1/8) for the long digit.

**Which classes of 𝒞 are closed.** For m/g prime the list is (g; q < 2e₀, e₀ | g; τ = e₀τ″, |τ″| ≤ 87):

| class | where | status |
|---|---|---|
| F: g = 4, x³ ≡ ±8, ±16, 4 \| P | e₀ = 4, q = 1, τ″ = ±2, ±4 | **closed**: no nice pair with both digits in F (Theorem M2) |
| G3: g = 3, x³ ≡ ±9 | e₀ = 3, q = 1, τ″ = ±3 | closed outside the core set 𝓔₃ ≈ {P, 2P} (Theorem M3); core open |
| G3–F mixed | — | closed except m = 3·2^f (Theorem MixGF) |
| G4′ (g = 4, other τ with 8 \| τ) | e₀ = 4, q = 1 | partly (Lemma 5, Lemma H) |
| G9, G9″: g = 9, x³ ≡ ±27, 2x³ ≡ ±27 | e₀ = 9, q = 1, 2 | open |
| g = 1: x³ ≡ τ, 0 < \|τ\| ≤ 87 | e₀ = 1, q = 1 | **open** (174 classes; includes x³ ≡ −64 seen at b = 1,102) |
| all q ≥ 2 classes, g = 2, 5, 6, 7, 8, 10–13 | — | open |
| any pair with a digit in 𝒞(1/8) of end ≥ m/8 | Corollary E (ii) | open (needs an end upper bound per class) |
| composite m/g, r > 1 | Theorem C | open; per-m sieve only |

So above B₁ the conjecture is reduced, for m/g prime, to finitely many classes per g (with q < 2g, |τ| ≤ 87g at
α = 3/40), of which only F–F, G3–G3 (outside its core) and G3–F (outside m = 3·2^f) are closed. For composite m the
reduction is per base and not uniform.

## 9. What changed relative to the advisor's argument

1. **Low position 1.** The low square digit at k = 1 is off by one when b | x² (a carry). The lemma uses positions
   k ≥ 2 (Lemma 1(a)); the window arithmetic T = ⌊(E − 5)/2⌋ absorbs it. The advisor's text uses "the exceptional
   low position k = 0" only.
2. **H improved by π/2:** sin(πθ) ≥ ... is inverted with arcsin instead of sin(πy) ≥ 2y: H = 87.3 instead of 138 at
   α = 3/40, 56.7 instead of 89 at α = 1/10.
3. **The composite example** (as reported by the liaison): cutoff 225 fails, 500 holds; in addition the posed
   (g, d) = (2, 2) is impossible for that m.
4. B₁ uses t = (αm − 6)/2 with a monotonicity proof; it differs from [(2/α)(8/α − 1)]² by +324 at α = 3/40.
5. Added: Corollary P′ (prime m, |τ| ≤ 13 from 2.2·10⁷), Corollary E (no end upper bound assumed).

No step of the advisor's turn-2 argument failed beyond these; the minorant, the median split (with an explicit proof
for even T), the mass bound, the Gauss expansion and the cosecant bound are as stated there.
