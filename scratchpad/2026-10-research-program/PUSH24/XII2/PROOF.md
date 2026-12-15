# XII-2: the g = 4 slow families, an effective theorem with an explicit exceptional set (2026-12-12 04:21 UTC)

*Corrections 2026-12-15 03:16 UTC, from the second reading `READING-B-M.md` (proved as stated, no gap; four minor slips;
nothing used elsewhere changes). (1) Lemma N, low end: the omitted line is R/(Q·b^(j+1)) < b^−(j+1), so the remainder does
not change the digit. (2) Lemma Q, wrap case: at most 2 values, not 3 (corrected below; the bound is unchanged). (3) The
Corollary's u-range holds up to 0.2M + 2√M + 16.8 integers (corrected below), still < P. (4) "Any base" in Theorem M
tacitly assumes 4 | m, where F(m) is defined.*

Everything below is proved here line by line, except the two cited inputs marked **[C12]** (the reduction to the two
ends, and the computation through base 100,000, both from `DAN12/C12`). Every lemma has an exact check in `check.py`
(part letters in brackets); results in `check.out`.

## 0. Setting

b ≥ 3, m = b − 1, L = ⌈b/5⌉. A two-run word is n = [a]^u [c]^v (u, v ≥ 1, a ≠ c, a ≠ 0), so
n = a·R_u·b^v + c·R_v with R_s = (b^s − 1)/m.

**[C12] Reduction.** If n is nice then u + v = L, v ≤ J(c) and u ≤ K(a), where J(c) is the largest v ≤ L − 1 such that
the low v digits of c²/m² and −c³/m³ (b-adic) are 2v distinct values, and K(a) is the largest u ≤ L − 1 such that the
*forced* digits (digits z₂+1 … u−3 after the point of (a/m)² and z₃+1 … u−4 of (a/m)³, z₂, z₃ the numbers of leading
zeros, z₃ ≤ 2) are distinct, with K ≥ 7 by convention. These forced digits are digits of n², n³.
**[C12] Computation.** For b ≤ 100,000 the only nice two-run root is 69 in base 10.

**The family.** Let 4 | m, M = m/4. F(m) is the set of x = 2r with 0 < r < 2M and r³ ≡ t (mod 2M) for some
t ∈ {±1, ±2}; put p = (r³ − t)/(2M) ∈ ℤ. Then x³ = 4p·m + 8t, i.e. x³ = P·m + τ with τ = 8t ∈ {±8, ±16} and 4 | P. This
is exactly the dialogue's "g = 4, τ ∈ {±8, ±16}, 4 | P" (its T7/T10 filter). For t = ±1, r is odd and
gcd(r, 2M) = 1; for t = ±2, r is even and (Corollary 1) M is odd; in both cases gcd(x², m) = 4·gcd(r², M) = 4.
[B: brute force = CRT construction, g = 4, 4 | P, every 4 | m ≤ 6,000.]

## 1. The 2-adic digit-sum lemma (dialogue Lemma 5)

**Lemma 5.** If 4 | m, a and c are even and n is nice, then e := v₂(m) is odd, e ≥ 3, and 2v₂(n) = e − 1.

*Proof.* b ≡ 1 (mod m), so every integer is congruent mod m to its digit sum. The digits of n² and n³ together are
0, 1, …, m once each, so n² + n³ ≡ m(m+1)/2 = m·(m/2) + m/2 ≡ m/2 (mod m). Write m = 2^e·d, d odd; reducing mod 2^e,
n²(n + 1) ≡ 2^(e−1)·d ≡ 2^(e−1) (mod 2^e). b is odd and a, c are even, so n is even and n + 1 odd, hence the left side
has 2-adic valuation exactly 2v₂(n) ≥ 2. A number ≡ 2^(e−1) (mod 2^e) has valuation exactly e − 1. So 2v₂(n) = e − 1:
e is odd and e − 1 ≥ 2. ∎ [A: exhaustive over even n mod m for 4 | m ≤ 4,000; random words; exact small words.]

**Corollary 1.** If 4 | m, a, c ∈ F(m) and n is nice, then M is even with v₂(M) odd, and t_a, t_c ∈ {±1}.
*Proof.* v₂(M) = e − 2 is odd, so M is even and 4 | 2M. If r³ ≡ ±2 (mod 2M) then r³ ≡ 2 (mod 4) (as ±2 ≡ 2 mod 4),
impossible for odd r (odd cube) and for even r (≡ 0 mod 8). ∎ [B]

From now on t = ±1 (so t⁻¹ = t).

## 2. The cube digits in normal form (re-derivation of the dialogue's normal form)

For an integer k put F(k) = X·k(k−1)/2 + X·k/m + X/m², X = x³ (a rational with denominator m²).

**Lemma N.** (i) Digit j ≥ 1 after the point of (x/m)³ is ⌊b·{F(j−1)/m}⌋; digit j ≥ 0 of the b-adic −x³/m³ is
⌊b·{F(−j−1)/m}⌋. Write D(k) := ⌊b·{F(k)/m}⌋ for every integer k ("cube digit at position k"): the high end is k ≥ 0,
the low end k ≤ −1.
(ii) F(k) ≡ 4q(k) + W(k) (mod m), with q(k) = t k² + (p − t) k ∈ ℤ and W(k) = p/M + 2tk/M + t/(2M²).
(iii) ψ(k) := {b·F(k)/m} = {b·{F(k)/m}} (the position of b·{F/m} inside its digit cell) satisfies
ψ(k) ≡ [t k² + (t + p) k + p]/M + (2tk + 2t + p)/(4M²) + t/(8M³) (mod 1).

*Proof.* (i) High: digit j of a real y is ⌊b·{b^(j−1) y}⌋; with y = X/m³ only b^(j−1) mod m³ matters, and
b^s = (1 + m)^s ≡ 1 + s m + C(s,2) m² (mod m³); so {b^(j−1) X/m³} = {X/m³ + (j−1)X/m² + C(j−1,2)X/m} = {F(j−1)/m}.
Low: for 0 < R < Q with gcd(Q, b) = 1, −R/Q = N/(1 − b^T) with N = R(b^T − 1)/Q < b^T (T = order of b mod Q), so the
b-adic expansion is purely periodic with block N, and digit j of N (from the bottom) is digit T − j after the point of
N/b^T = R/Q − R/(Q b^T), i.e. ⌊b·{b^(T−j−1) R/Q}⌋ = ⌊b·{b^(−j−1) R/Q}⌋ (b^T ≡ 1 mod Q). Take R = X < Q = m³
(x < m). By induction b^(−s) ≡ 1 − s m + C(s+1,2) m² (mod m³) (b^(−1) ≡ 1 − m + m², and
(1 − (s−1)m + C(s,2)m²)(1 − m + m²) ≡ 1 − s m + (s + C(s,2)) m²). With s = j + 1 and C(−j−1, 2) = C(j+2, 2) this is
{F(−j−1)/m}.
(ii) X = 4pm + 8t. X·k(k−1)/2 ≡ 4t k(k−1) (mod m) (the other part is m·2p·k(k−1)); X k/m = 4pk + 2tk/M;
X/m² = p/M + t/(2M²). The integers sum to 4(tk² − tk + pk) = 4q(k), the rest is W(k).
(iii) b·F/m = F + F/m. Mod 1: F ≡ 2tk/M + p/M + t/(2M²); F/m = X k(k−1)/(2m) + X k/m² + X/m³ ≡ t(k² − k)/M
+ k(p/M + t/(2M²)) + p/(4M²) + t/(8M³) (using X k(k−1)/(2m) = 2pk(k−1) + t k(k−1)/M). Add. ∎
[C: 35,700 positions, both ends, 300 random bases 1,601–60,000; digit from the definitions (long division, b-adic
inverse) = D(k); D(k) ≡ 4q(k) + ⌊W(k) + Y(k)⌋ (mod m) with Y = (F mod m)/m; ψ formula exact.]

## 3. Reflection walls, effectively (dialogue Lemma 3, effective form)

**Lemma P (pairs).** Let k₁, k₂ be integers with q(k₁) ≡ q(k₂) (mod M), e = k₁ − k₂ > 0, and
λ(e) = 2e·b/(M m) = e(4M + 1)/(2M²). If t = 1 and ψ(k₂) < 1 − λ(e), or t = −1 and ψ(k₂) ≥ λ(e), then D(k₁) = D(k₂).

*Proof.* By N(ii), F(k₁) − F(k₂) ≡ 4(q(k₁) − q(k₂)) + 2te/M ≡ 2te/M (mod m), since 4M = m. So with y = {F(k₂)/m} and
δ = 2te/(Mm), {F(k₁)/m} ≡ y + δ (mod 1). Write b y = D₂ + ψ, D₂ = D(k₂) ≤ b − 1, ψ = ψ(k₂). If t = 1 (δ > 0) and
ψ + bδ < 1, then b(y + δ) < D₂ + 1 ≤ b, so y + δ < 1, {F(k₁)/m} = y + δ and D(k₁) = ⌊D₂ + ψ + bδ⌋ = D₂. If t = −1 and
ψ + bδ ≥ 0 (bδ = −λ), then b(y + δ) ≥ D₂ ≥ 0, so {F(k₁)/m} = y + δ and again D(k₁) = D₂. ∎

**Walls.** Fix a divisor D of M. A *wall* for D is an integer S with t(S − 1) + p ≡ 0 (mod M/D), i.e.
S ≡ 1 − tp (mod M/D), and S even if D is even. For a wall S let e₀ = D if D is even or S is odd, e₀ = 2D if D is odd
and S is even (so e₀ ≡ S mod 2 and D | e₀). For e ≡ e₀ (mod 2D), e > 0, put k₁ = (S + e)/2, k₂ = (S − e)/2 (integers).

**Lemma S (sweep).** For such e: q(k₁) ≡ q(k₂) (mod M), and
ψ(k₂(e)) − ψ(k₂(e₀)) ≡ t[(e² − 4e) − (e₀² − 4e₀)]/(4M) − t(e − e₀)/(4M²) (mod 1).

*Proof.* q(k₁) − q(k₂) = e·(t(k₁ + k₂) + p − t) = e·(t(S − 1) + p) = (e/D)·l·M with t(S − 1) + p = l·M/D, and D | e.
For ψ, substitute k = (S − e)/2 in N(iii): the numerator t k² + (t + p)k + p equals a constant (in e) plus
te²/4 − e(tS + t + p)/2 = te²/4 − e(lM/D + 2t)/2; divided by M this is const + t(e² − 4e)/(4M) − le/(2D), and
l(e − e₀)/(2D) ∈ ℤ because 2D | e − e₀. The second term contributes 2t k/(4M²) = const − te/(4M²). ∎

**Lemma C (one of two pairs collides).** Let S be a wall, E ≡ e₀ (mod 2D), E > e₀, G = (E − e₀)(E + e₀ − 4) and
Θ = t·[G/(4M) − (E − e₀)/(4M²)]. If ‖Θ‖ ≥ λ(E) (distance to the nearest integer), then D(k₁(e)) = D(k₂(e)) for e = e₀
or for e = E.
*Proof.* Otherwise Lemma P (with Lemma S's q-equality) gives, for t = 1, ψ(k₂(e)) ∈ [1 − λ(e), 1) ⊂ [1 − λ(E), 1) for
both e (λ increases with e); for t = −1 both lie in [0, λ(E)). Their difference is then in (−λ(E), λ(E)), but it is
≡ Θ (mod 1) by Lemma S (G = (E² − 4E) − (e₀² − 4e₀)), so ‖Θ‖ < λ(E). ∎

**Lemma E (explicit choice).** Let E be the least e₀ + 2Dw (w ≥ 1) with G ≥ M. Then M ≤ G < M + 4DE and
E ≤ √M + 4D + 1. If M ≥ 400 and D ≤ √M/8, then ‖Θ‖ ≥ λ(E), and λ(E) ≤ 0.1554.
*Proof.* G(E) = (E − 2)² − (e₀ − 2)². Going from E − 2D to E increases G by 2D(2E − 2D − 4) < 4DE, so G < M + 4DE. If
w = 1, E = e₀ + 2D ≤ 4D. If w ≥ 2, E′ = E − 2D ≥ 3 has G(E′) < M, so E′ − 2 < √(M + (e₀ − 2)²) ≤ √M + |e₀ − 2| and
E < √M + 2D + 2 + |e₀ − 2| ≤ √M + 4D + 1 (e₀ ∈ {1, D, 2D}). Then |Θ| ∈ [1/4 − E/(4M²), 1/4 + DE/M), so
‖Θ‖ ≥ min(1/4 − E/(4M²), 3/4 − DE/M). With √M ≥ 20 and D ≤ √M/8: E ≤ 1.5√M + 1 ≤ 1.55√M;
λ(E) = E(4M + 1)/(2M²) ≤ 1.55·4.0025/(2√M) ≤ 0.1554; 1/4 − E/(4M²) > 0.2499; DE/M ≤ 1.55/8 < 0.194, so
3/4 − DE/M > 0.55. ∎ [D: every wall in [−M, M] for every family digit and every admissible D of every base 1,601–40,001
(752,216 walls): E bound, G bound, q-equality, the sweep identity, (★) and an actual collision; H: (★) and the E bound
for every 7th M in [25,000, 400,000] and 3,000 random M ≤ 10¹², D ∈ {1, 2, ⌊√M/8⌋}.]

**Lemma W (run bound).** Let M ≥ 400, D | M, D ≤ √M/8, and suppose the walls for D form one residue class modulo σ
(table below). If the cube digits D(k) are pairwise distinct for k in a set I of consecutive integers, then
|I| ≤ σ/2 + √M + 4D + 1. Consequently J(x) ≤ σ/2 + √M + 4D + 1 and K(x) ≤ σ/2 + √M + 4D + 7.
The same holds with a union of wall classes for several D (all ≤ √M/8) that together form one class mod σ.

| D | condition | walls | σ |
|---|---|---|---|
| 1 | — | S ≡ 1 − tp (mod M) | M |
| odd d \| M | — | S ≡ 1 − tp (mod M/d) | M/d |
| even, M/D even | p odd (else there are none) | S ≡ 1 − tp (mod M/D), all even | M/D |
| even, M/D odd | — | the even S ≡ 1 − tp (mod M/D) | 2M/D |
| {1, 2}, M ≡ 2 (mod 4), p even | union | S ≡ 1 − tp (mod M/2) | M/2 |

(Last row: 1 − tp is odd; the D = 1 walls are 1 − tp + Mℤ, the D = 2 walls are 1 − tp + M/2 + Mℤ, which are even.)

*Proof.* Let Ē be the largest E (Lemma E) over the walls considered; Ē ≤ √M + 4D + 1. Write I = [A, A + |I| − 1]. If
|I| ≥ (σ + 1)/2 + Ē, the integer interval [2A + Ē, 2A + 2|I| − 2 − Ē] has at least σ elements, so it contains a wall S;
then all of (S ± e₀)/2, (S ± E)/2 lie in I and Lemma C (with Lemma E) gives two equal digits. So |I| < (σ + 1)/2 + Ē,
hence |I| ≤ σ/2 + Ē. Low end: v ≤ J(x) means D(−1), …, D(−v) distinct (N(i)), so J(x) ≤ σ/2 + Ē. High end: if
K(x) = u ≥ 8, the forced cube digits D(k), k = z₃ … u − 5, are distinct, u − 4 − z₃ ≥ u − 6 of them; so
K(x) ≤ σ/2 + Ē + 6 (and K = 7 satisfies it trivially). ∎
[E: true J and K of every family digit of every base 1,601–16,001 against every applicable row.]

**Lemma Q (square factors).** If s is a prime with s ≥ 13 and s² | M, then any I of consecutive integers with
distinct cube digits has |I| < 4M/s; so J(x) < 4M/s and K(x) < 4M/s + 6.
*Proof.* Choose i₀ with 2t i₀ + p − t ≡ 0 (mod s) (s odd). For k = i₀ + jM/s: q(k) − q(i₀) = (jM/s)(2t i₀ + p − t)
+ t j² M²/s² ≡ 0 (mod M) (s | 2ti₀ + p − t and s² | M). An I with |I| ≥ 4M/s contains four consecutive such k. By
N(ii) their F(k) mod m are 4q(i₀) + W(k) mod m, and W moves by 2/s per step, so the four values lie on an arc of length
6/s < 1/2 of ℝ/mℤ. Then the digits ⌊f + f/m⌋ (f = F mod m ∈ [0, m)) take at most 2 values if the arc does not cross 0
(an interval of length < 1 after scaling by b/m), and at most 2 if it does (the value m just below m, and 0 above 0). Four
positions, at most two values: a collision. ∎ [G: 222,822 quadruples, bases 1,601–200,001.]

## 4. The trivial digits

**Lemma 7.** If no prime ≡ 1 (mod 3) divides M and 9 ∤ M, then F(m) ∩ {t = ±1} = {2, m − 2}.
*Proof.* (ℤ/2M)^× has an element of order 3 iff 3 divides its order iff some prime ≡ 1 (mod 3) divides 2M or 9 | 2M.
Otherwise cubing is injective on units, r³ ≡ t forces r ≡ t (mod 2M), and 0 < r < 2M gives r = 1 or 2M − 1. ∎ [B]

**Lemma 8.** For b > 50: J(2) ≤ 1 and K(2) = 7.
*Proof.* 1/m = Σ_{n≥1} b^(−n), so (2/m)² = Σ_{n≥2} 4(n−1) b^(−n) and (2/m)³ = Σ_{n≥3} 8·C(n−1,2) b^(−n). These
coefficients are not all < b, so read off only the first three digits after the point, with the tail bounded
(x = 1/b ≤ 1/51):
b³·(2/m)² = 4b + 8 + T₂, with T₂ = 4Σ_{j≥1} (j + 2) x^j = 4[x/(1 − x)² + 2x/(1 − x)] ≤ 0.242 < 1;
b³·(2/m)³ = 8 + T₃, with T₃ = 8Σ_{j≥1} C(j + 2, 2) x^j = 8[(1 − x)^(−3) − 1] ≤ 0.490 < 1.
(Both tails are about 12/b and 24/b.) Since 4, 8 < b, the integer parts give the digits: (2/m)² starts 0, 4, 8 and
(2/m)³ starts 0, 0, 8. So z₂ = 1, z₃ = 2, and the forced digits at u = 8 (square digit numbers 2–5, cube 3–4) contain
the square digit 8 (n = 3) and the cube digit 8 (n = 3): K(2) = 7. Low end: in ℤ_b, 4/m² = 4Σ(k+1)b^k and
−8/m³ = 8Σ C(k+2,2) b^k; a b-adic digit at position k is the coefficient there plus the carry from positions below, and
the coefficients 4, 8 at positions 0, 1 (square) and 8 at position 0 (cube) are < b, so there is no carry: square digit
8 at position 1, cube digit 8 at position 0, and v = 2 already repeats. ∎ [F: every base 50–100,001.]

Also, for x = m − 2 (r = 2M − 1, t = −1): p = 4M² − 6M + 3 is odd; for x = 2: p = 0. More generally, for x and m − x
(r and 2M − r) the quotients satisfy p + p′ = 4M² − 6Mr + 3r² ≡ 1 (mod 2): **exactly one digit of each complementary
pair has p odd.**

## 5. The theorem

Let 𝓔 be the set of M ≥ 25,000 such that, with e = v₂(M) and Q = M/2^e:
(a) e is odd; (b) Q is squarefree and every prime factor of Q exceeds √M/8; (c) some prime factor of Q is ≡ 1 (mod 3);
(d) if e ≥ 3 then 2^e > √M/8.

**Theorem M.** Let b be any base and suppose n = [a]^u [c]^v is nice with a ≠ c both in F(m) (the g = 4, τ ∈ {±8, ±16},
4 | P families). Then b > 100,001, M = m/4 ∈ 𝓔, t_a, t_c = ±1, and: if v₂(M) = 1, both p_a and p_c are odd (so
neither digit is 2, and a + c ≠ m); if v₂(M) ≥ 3, both are even and neither digit is 2 or m − 2.

*Proof.* If b ≤ 100,000 then n = 69 in base 10 by [C12], and 4 ∤ 9. The base b = 100,001 has no nice number of any
kind: 100,001 ≡ 1 (mod 5), and no length L is possible (`DAN12/C12/SKETCH.md`). So b > 100,001 and M ≥ 25,000. Then √M/8 > 19.7 and
L ≥ (4M + 1)/5 > 0.8M. By [C12], u ≤ K(a), v ≤ J(c), u + v = L, so K(a) + J(c) ≥ L > 0.8M. Lemma 5 / Corollary 1:
v₂(M) odd, t = ±1. Lemma W with D = 1: every digit has J ≤ M/2 + √M + 5 and K ≤ M/2 + √M + 11. Each of the following
makes one of K(a), J(c) small enough that K(a) + J(c) < L. Each needed inequality is stated with its case. Each has
the form cM > α√M + β with c > 0, so once it holds at some M ≥ 400 it holds for every larger M. All are also checked
exactly in check.py part H for M ≥ 25,000:
1. an odd prime d ≤ √M/8 divides M: both runs ≤ M/(2d) + √M + 4d + 7 ≤ M/6 + 1.5√M + 7. Need
   M/3 + 3√M + 14 < (4M + 1)/5, i.e. 0.4667M > 3√M + 13.8, true for M ≥ 400;
2. s² | M for a prime s > √M/8 (so s ≥ 23): one run < 4M/23 + 6 (Lemma Q). Need 4M/23 + 6 + M/2 + √M + 11 < (4M + 1)/5,
   i.e. 0.126M > √M + 16.8, true for M ≥ 400;
3. v₂(M) = 1 and p_x even for x ∈ {a, c}: that run ≤ M/4 + √M + 15 (union row); v₂(M) ≥ 3 and p_x odd: ≤ M/4 + √M + 15
   (row "M/D even" with D = 2); v₂(M) ≥ 3, p_x even and 2^e ≤ √M/8: ≤ M/8 + 1.5√M + 7 (row "M/D odd", D = 2^e);
   the other run ≤ M/2 + √M + 11. Need (M/4 + √M + 15) + (M/2 + √M + 11) < (4M + 1)/5, i.e.
   0.05M > 2√M + 25.8. This holds iff √M > 50.27, i.e. for M ≥ 2,527, so for M ≥ 25,000. (The M/8 sub-case needs
   0.175M > 2.5√M + 17.8, true for M ≥ 400.) [In v1 I wrote that all cases follow from "0.8M − M/2 − √M − 11 > 0.25M";
   that covers a bounded run below 0.25M, not case 3's M/4 + √M + 15.];
4. no prime ≡ 1 (mod 3) divides Q (9 ∤ M by 1): Lemma 7 gives {a, c} = {2, m − 2}, and Lemma 8 gives a run ≤ 7. Need
   7 + M/2 + √M + 11 < (4M + 1)/5, i.e. 0.3M > √M + 17.8, true for M ≥ 400.
Excluding 1–4 leaves exactly (a)–(d) and the parity statement. The digit 2 has p = 0 (excluded if v₂(M) = 1; if
v₂(M) ≥ 3 its run is ≤ 7, case 4's inequality); m − 2 has p odd (excluded if v₂(M) ≥ 3); a complementary pair has one
even p. ∎ [I measures the conclusion on 1,601–20,001, below the proved range.]

**Corollary (the core case).** If M = 2P with P prime (necessarily P ≡ 1 mod 3), the admissible digits are exactly
three: m − 2 and one digit from each of the two other complementary pairs {x, m − x} of cube roots; and for each of the
6 ordered pairs at most 2 values of u survive the digit-sum congruence (n ≡ au + cv mod m; m/2 = 4P ≡ 0 mod P forces
n ≡ 0 or −1 mod P, a ≢ c mod P, and the u-range [L − J(c), K(a)] holds at most 0.2M + 2√M + 16.8 integers < P). So at most 12
words per base remain, and each has n ≡ 2 (mod 4) (Lemma 5).
*Proof.* Cube roots of ±1 mod 4P: r ≡ ±ω^i mod P, r ≡ t mod 4: six, in three complementary pairs; Theorem M keeps the
p-odd member of each [B checks "exactly three p-odd digits, m − 2 among them" for every M = 2P, P ≡ 1 mod 3, b ≤ 6,001]. a ≡ c (mod P) with t_a = t_c forces a = c; with t_a = −t_c it gives ω^i ≡ −ω^j, impossible. ∎

**What the theorem says in words.** For these families everything is closed, effectively and with the computation
bridging every base, except on the explicit set 𝓔. Its shapes: m = 8Q with Q squarefree, every prime factor > √m/16,
and one ≡ 1 (mod 3); or m = 2^(e+2)·Q with e ≥ 3 odd, 2^e > √M/8 and Q with the same conditions. Q need not be prime:
in M ∈ [25,000, 10⁶], 16,074 of the 36,820 elements of 𝓔 (44 %) have v₂(M) = 1 and Q a product of two primes, and 18
have v₂(M) = 5 and Q a product of two primes. (The checker's tally; e ≥ 3 with composite Q is possible only for
M < 8⁶ = 262,144.) 𝓔 is infinite (it contains m = 8P for every prime P ≡ 1 mod 3 above 12,500). It is thin
but not negligible at accessible sizes: 36,820 of the 975,001 values M ∈ [25,000, 10⁶] (3.8 %), 19,997 of them M = 2P
(`count_E.out`); its density tends to 0 (it lies in the M whose odd part has at most log M/log(√M/8) prime factors, all
> √M/8), which I state without a written proof.
On 𝓔 the proof needs the cross-end or middle-segment collisions (dialogue Lemmas 4, 6), which are not proved here.

## 6. The dialogue's lemmas

| lemma (dialogue) | precise statement used | status |
|---|---|---|
| 1 inverse theorem | a run N ≥ αm with no square–cube collision forces Qx³ ≡ τ, Q ≤ 32d/δ², \|τ\| bounded, if √m < δT | **not attempted** (not needed: Theorem M is stated for the named family; Lemma 1 is what would show no other digit is slow). The liaison's line-by-line reading stands unreplicated here. |
| 2 phase strip | nonresonant long end ⇒ 2Q + α\|τ\| ≤ gcd(P, g) | **not attempted** (not needed); its o(1) is not explicit. |
| 3 reflection walls | cube self-collision walls ⇒ α ≤ 1/8, M = P or 2P, parity rule (14) | **proved here in effective form** (Lemmas P, S, C, E, W, Q) for D = 1, small odd D, D = 2, small D = 2^e and all square factors; consequence: each run ≤ M/2 + √M + 11, and M ∈ 𝓔. **Not proved:** the case "M has two large coprime factors" (the dialogue's equidistribution step), which is why 𝓔 allows Q composite and large 2^e. The dialogue's rule (14) "4 \| M ⇒ p even" is refined: with 2^e ≤ √M/8, 4 \| M kills both parities. |
| 4 cross-end conic | nonsingular conic over 𝔽_P ⇒ cross cube–cube collision when the slow paths are < 1 apart | **not attempted** (Weil bound for rational functions on a conic, then a 3-dimensional Erdős–Turán: standard but not written; ineffective as stated). Its classification is re-checked numerically (KILLTEST.md (ii)). |
| 5 2-adic digit sum | 4 \| m, a, c even, nice ⇒ v₂(m) odd ≥ 3, 2v₂(n) = v₂(m) − 1 | **proved here** (§1), and Corollary 1 (τ = ±16 is dead in every base). |
| 6 three intercepts | a = m − 2 high, three square segments with gcd 4 and nonresonant inverses ⇒ a collision | **proved with a gap**: Step 2 applies the phase strip (Lemma 2) to middle segments, an equidistribution statement not proved (here or in the dialogue); Steps 3–4 (the identity d₁ + d₂ + d₃ ≡ −a²/m, the interval sum) are elementary. Mirror (c = m − 2 low): not proved; the kill test supports it to base 20,000 (≥ 21 shared values per word). |
| "R2 closed" | a + c = m | **proved here, effectively** (Theorem M: one of a, m − a has p even). |
| "R3 closed" | jointly nonresonant pairs | the cube-root-of-unity argument shows such pairs **do not exist**; it does not close the jointly *resonant* pairs, which are all the remaining pairs of 𝓔 (the dialogue's own table lists them as open). The liaison's summary "closes the main g = 4 families" overstates this. |

## 7. Where an independent checker should attack first

1. **Lemma P's floor argument and Lemma S's constant term** (the claim that l(e − e₀)/(2D) is an integer needs
   e ≡ e₀ mod 2D, not mod lcm(2, D); with D even and step D the shift l/2 would break it). check.py part D tests the
   identity on 752,216 walls, but the proof is where an error would hide.
2. **The offset +6 at the high end** (Lemma W): it rests on [C12]'s forced-digit range (digits z₃+1 … u − 4 of
   (a/m)³ are digits of n³). If that range were shorter by more than 2, the constants change (not the result).
3. **Corollary's "a ≢ c mod P"** and the u-range length (uses Lemma W's D = 1 bound for both digits).
