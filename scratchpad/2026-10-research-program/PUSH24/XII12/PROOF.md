# XII-12: the end bound for the class 𝒦₃(3M) (2026-12-14, 16:10–18:00 UTC)

*Independently checked 2026-12-14 (`CHECK.md`: no error, no gap; every lemma re-derived; all 136,035,453 witnesses re-verified by the checker's own code with its own sieve; the class digits enumerated independently on 25,879 primes; M_an = 654,387,561 recomputed; `check.py` sections C, D, E run by the checker: all pass). The checked text is kept unchanged as `PROOF-v1.md`; this file differs from it only by this note. To be read into the text below: §7 and §9 were written before two verification runs ended and are stale: the large-prime ends are finished (no end reaches the bound; largest 0.0899·m in that run) and sections C, D, E have run; the docstring of section F in `check.py` describes a test the code does not perform; Lemma 6 carries a harmless extra +1; the wording on the 43 digit-ends without a witness (10 genuine violations at M ≤ 619, 33 window artefacts, all at M ≤ 5,059 and covered by exact ends) is consistent though it reads oddly. The Corollary rests on Theorem 3 of `PUSH24/XII8` (checked twice; its table is computed in double precision, see the note there) and on the reduction of `C12`. Note added 2026-12-14 17:48 UTC.*

**Status.** Theorem E below is proved: an analytic part (§2–§5, every step written out here; nothing cited) and two
finite computations that are part of the proof (§6: exact ends below 5,077; lookup witnesses for every prime
5,077 ≤ M < 654,400,000, each re-checked by an independent verifier). No independent check of this file yet.
Tests of every lemma: `check.py` → `check.out`. Kill tests: §7.

**What this does NOT give.** Only digits of the class 𝒦₃(3M) are treated. Every other digit of a base 3M + 1
(digits outside 𝒦₃, and the pairs with one digit in 𝒦₃ and one outside) is untouched. So **no base 3M + 1 above 10⁶
is closed by this result**; it closes exactly the words whose two digits both lie in 𝒦₃(3M) (Corollary).

**Where an independent checker should attack first.**
1. **Lemma 4 (placement) together with Lemma 1's ranges** (§2, §4): the claim that every point of the hexagon support
   lands in the collision region (3) *and* inside positions where the digit formulas are exact (low square position
   ≥ 2, low cube position ≥ 3). The constants 30 in a = ⌊(3U − M − 30)/36⌋, 4/(3M) in the pieces, and the
   "gap + 6/M" covering argument are where an off-by-one would sit.
2. **The completeness of the computation** (§6): that `wver.c` really re-derives the class (all of 𝒦₃, not just the
   digits the generator listed), the prime list (its own sieve), the windows (from J/K's definitions, with z₂, z₃
   computed), and the digits from the definitions (Lemma 1, not the generator's closed forms); and that the 66 block
   lines in `blocks.ver` cover [101, 654,400,000) without gap.

## 0. Setting and results

M ≥ 5 is prime, m = 3M, b = m + 1, L = ⌈b/5⌉, ρ = b/m, e_M(z) = exp(2πiz/M), |z|_M = distance from z to MZ.
**U = ⌈13m/100⌉ = ⌈39M/100⌉.** (For M ≥ 23: 8 ≤ U ≤ L − 1.)

**The class.** 𝒦₃(m) = {x = 3x' : 0 < x' < M, 3x'³ ≡ t (mod M), t = ±1}. Then X := x³ = 27x'³ and
X − 9t = 9(3x'³ − t) ≡ 0 (mod 9M), so **X = Pm + 9t with 3 | P**; P' := P/3.
s := x² mod m = 9x'² mod 3M is divisible by 3; **r := s/3 ≡ 3x'² (mod M)**, r ≢ 0, and
r³ ≡ 27x'⁶ = 3(3x'³)² ≡ 3 (mod M). Write x² = qm + s and m² − x² = α₀m + β (0 ≤ s, β < m).
|𝒦₃| = 2 if M ≡ 2 (mod 3) (cubing is a bijection), 6 or 0 if M ≡ 1 (mod 3) (6 iff 3 is a cubic residue).

**The ends** (exactly `J_exact`, `K_exact` of `PUSH24/XII6/bridge.c`):
- J(x): the b-adic numbers x²/m² = Σ x²(i+1)bⁱ and −x³/m³ = Σ x³C(i+2,2)bⁱ have digits s_j, q_j (position j ≥ 0);
  at step j = 0, 1, …, L − 2 the pair (s_j, q_j) is added; J = the first j at which s_j = q_j or one of them equals a
  value added before; J = L − 1 if there is none.
- K(x): the real numbers (x/m)², (x/m)³ have digits S_i, C_i (index i ≥ 0 = the (i+1)-th digit after the point);
  z₂, z₃ = numbers of leading zero digits. For u = 8, 9, …, L − 1 the "forced" digits are S_i, z₂ ≤ i ≤ u − 4, and
  C_i, z₃ ≤ i ≤ u − 5; K = the largest u ≤ L − 1 for which they are pairwise distinct (K = 7 if they repeat at u = 8).

> **Theorem E.** For every prime **M ≥ 631**, m = 3M, every x ∈ 𝒦₃(m) satisfies
>
>   **J(x) ≤ ⌈13m/100⌉ − 1 and K(x) ≤ ⌈13m/100⌉ − 1,**
>
> hence J(x), K(x) < 0.13·m and J(x), K(x) ≤ L − ⌈7m/100⌉. The bound is false at M = 619 (x' = 477: K = 244 ≥ U = 242).

Proof: 631 ≤ M < 5,077 by the exact ends (§6.1); 5,077 ≤ M < 654,400,000 by witnesses (§6.2);
M ≥ 654,387,561 by Theorem A (§5). (L − ⌈0.07m⌉ ≥ U − 1: L ≥ (m + 1)/5 and ⌈0.07m⌉ < 0.07m + 1 give
L − ⌈0.07m⌉ > y − 0.8 with y = 0.13m, so the integer L − ⌈0.07m⌉ is ≥ ⌊y − 0.8⌋ + 1; and the integer ⌈y⌉ − 2 is
< y − 1 < y − 0.8, hence ≤ ⌊y − 0.8⌋, i.e. U − 1 = ⌈y⌉ − 1 ≤ ⌊y − 0.8⌋ + 1.)

**M_E = 631, M_c = M_an = 654,387,561** (the certificate range [M_c, M_an) of the outside plan is empty: §6.3 says why).
The sharper statement actually proved on the computed range is the same bound; the measured truth is ≈ m/9 (§7).

> **Corollary.** For every prime M ≥ 367,001, no nice two-run number [a]^u[c]^v in base 3M + 1 has a, c ∈ 𝒦₃(3M).

*Proof.* A nice word needs u ≤ K(a), v ≤ J(c) (`DAN12/C12`, the reduction used in XII-8). By Theorem E,
max(u, v) ≤ U − 1 < 0.13m + 1 − 1, so w = min(u, v) = L − max(u, v) ≥ (m + 1)/5 − 0.13m > 0.07m. XII-8 Theorem 3
(`PUSH24/XII8/PROOF.md`, checked: `CHECK.md`) with G = 3: (a) generic pairs need w ≥ 7m/100 and M > 343,543;
(b) a + c = m needs w ≥ 7m/100 and m ≥ 1,101,000, i.e. M ≥ 367,000. Both hold for M ≥ 367,001 (and M ≥ 631). Its
hypotheses (m = 3M, M prime, a ≠ c ∈ 𝒦₃(m), a split u + v = L) are exactly ours. ∎

(Bases with m ≤ 10⁶ are closed by the exact run in any case.)

## 1. Plan of the analytic part

For an end of length ≥ U all square and cube digits inside two windows must be distinct (Lemma 2). Both digit
sequences are floors of ρ·(affine or quadratic phase) (Lemma 1); a square digit and a cube digit coincide when a
quadratic congruence mod M holds together with a real inequality (Lemma 3). A Turán-type hexagon weight placed inside
the region of that inequality (Lemma 4) and a triangle weight on the square positions give a weighted count of
solutions whose main term NB/M² beats the complete-Gauss-sum error √M once M ≥ 654,387,561 (Lemmas 5, 6).

## 2. Digits

**Lemma 1 (digits).** Let e ∈ {2, 3} and Z, R integers.
(a) If 0 < Z < m^e and i ≥ 0, the digit of index i (the (i+1)-th after the point) of the real number Z/m^e in base
b is ⌊b·c/m^e⌋ with c = Z·bⁱ mod m^e.
(b) Let Y = R/m^e as a b-adic integer (m is a unit mod b), d_j its digit at position j, c_j = (−R·b^{−(j+1)}) mod m^e
(b is a unit mod m). If 0 < R < b^j, then d_j = ⌊b c_j/m^e⌋. If −b^j ≤ R < 0, then
d_j = ⌊(b(c_j + [c_j = 0]·m^e) − 1)/m^e⌋.

*Proof.* (a) The digit is ⌊b^{i+1}Z/m^e⌋ mod b = ⌊b·frac(bⁱZ/m^e)⌋ and frac(bⁱZ/m^e) = c/m^e.
(b) Let T_j = Σ_{i≤j} d_i bⁱ ∈ [0, b^{j+1}). Then Y − T_j = −b^{j+1}W with W a b-adic integer and a rational
number; W·m^e = (T_j m^e − R)/b^{j+1} has denominator dividing b^{j+1} and is b-adically integral, so it is an integer
w, and w·b^{j+1} ≡ −R (mod m^e), i.e. w ≡ c_j (mod m^e): w = c_j + I m^e with I ∈ Z. Hence
T_j/b^{j+1} = c_j/m^e + R/(m^e b^{j+1}) + I ∈ [0, 1). If 0 < R < b^{j+1}, the first two terms lie in (0, 1)
(c_j ≤ m^e − 1), so I = 0 and d_j = ⌊T_j/b^j⌋ = ⌊(b c_j + R/b^j)/m^e⌋ = ⌊b c_j/m^e⌋ when 0 < R/b^j < 1 (adding
θ ∈ [0, 1) to an integer numerator does not change the floor). If R < 0 and |R| < b^{j+1}: c_j ≥ 1 forces I = 0,
c_j = 0 forces I = 1; d_j = ⌊(b(c_j + I m^e) − |R|/b^j)/m^e⌋ = ⌊(b(c_j + I m^e) − 1)/m^e⌋ for 0 < |R|/b^j ≤ 1
(⌊(N − θ)/D⌋ = ⌊(N − 1)/D⌋ for integers N, D > 0, θ ∈ (0, 1]). ∎

**Corollary 1 (closed forms).** Put F(k) = X·C(k,2) + Xk/m + X/m² (k ∈ Z),
S(p) = θ_S + 3rp with θ_S = q + s/m at the high end, θ_S = α₀ + β/m at the low end. Then

| digit | equals ⌊ρG⌋ mod b with G = | valid for |
|---|---|---|
| high square, index i | S(i) | every i ≥ 0 |
| high cube, index i | F(i) | every i ≥ 0 |
| low square, position j | S(j + 1) | j ≥ 2 |
| low cube, position j | F(−j − 1) | j ≥ 3 |

*Proof.* In each case Lemma 1 gives ⌊b·c/m^e⌋ with c/m^e ≡ G/m (mod 1) (shown below), and
⌊b·frac(G/m)⌋ = ⌊ρG⌋ − b⌊G/m⌋ ∈ [0, b), which is ⌊ρG⌋ mod b. High cube: bⁱ ≡ 1 + im + C(i,2)m² (mod m³), so
c/m³ ≡ (X + Xim + XC(i,2)m²)/m³ = F(i)/m. Low cube (R = −X, |R| = X < m³ < b³ ≤ b^j for j ≥ 3): with n = j + 1,
b^{−n} ≡ 1 − nm + C(n+1, 2)m² (mod m³), c_j ≡ X b^{−n} and C(−n, 2) = C(n+1, 2), so c_j/m³ ≡ F(−n)/m; moreover
c_j ≠ 0 (else m³ | X, i.e. M | x'), so the formula of Lemma 1(b) reads ⌊(bc_j − 1)/m³⌋ = ⌊bc_j/m³⌋ (bc_j ≢ 0 mod
m³ because gcd(b, m) = 1). High square: c/m² ≡ x²/m² + i x²/m and m(x²/m² + ix²/m) = q + s/m + i(qm + s) ≡ S(i)
(mod m). Low square (R = x² < b^j for j ≥ 2): c_j ≡ −x²(1 − (j + 1)m) (mod m²) and
m(−x²/m² + (j + 1)x²/m) = α₀ + β/m − m + (j + 1)(qm + s) ≡ S(j + 1) (mod m). ∎

(At low square positions 0, 1 and low cube positions 0, 1, 2 the closed forms can fail; `check.py` A counts the
failures seen. The outside answer's window started the low cube at position 2: see §8.)

**Exact quantities.** h(k) := θ_C(k) − θ_S with θ_C(k) := X/m² + 9tk/m; Q(k) := (X/3)C(k,2) + P'k ∈ Z. Then
**F(k) = 3Q(k) + θ_C(k)** exactly (Xk/m = Pk + 9tk/m), h(k + 1) − h(k) = 9t/m = 3t/M, and modulo M
Q(k) ≡ 3t·k(k − 1)/2 + P'k (X/3 = 9x'³ ≡ 3t), a quadratic with leading coefficient 3t/2 ≢ 0.
y(p) := frac(ρS(p)) = frac(η + rp/M) with η := ρθ_S (ρ·3rp = 3rp + rp/M); it depends on rp mod M only.

## 3. Windows and the criterion

**Lemma 2 (windows).** Let M ≥ 23 (so 8 ≤ U ≤ L − 1).
(a) If J(x) ≥ U, the 2U digits s_0, …, s_{U−1}, q_0, …, q_{U−1} are pairwise distinct.
(b) z₂ ≤ 1 and z₃ ≤ 2. If K(x) ≥ U, the digits S_i (1 ≤ i ≤ U − 4) and C_i (2 ≤ i ≤ U − 5) are pairwise distinct.

*Proof.* (a) J ≥ U means no repeat at the steps 0, …, U − 1 (if J = L − 1, no repeat at steps ≤ L − 2 ≥ U − 1).
(b) x ≥ 3, so b²x²/m² ≥ 9 and b³X/m³ ≥ 27. If S_0 = 0, then bx²/m² < 1 and S_1 = ⌊b²x²/m²⌋ ∈ [1, b − 1]; if
C_0 = C_1 = 0, then b²X/m³ < 1 and C_2 = ⌊b³X/m³⌋ ∈ [1, b − 1]. So z₂ ≤ 1, z₃ ≤ 2. K ≥ U ≥ 8
means the forced digits at u = U are distinct: S_i, z₂ ≤ i ≤ U − 4, C_i, z₃ ≤ i ≤ U − 5; and [1, U − 4] ⊆ [z₂, U − 4],
[2, U − 5] ⊆ [z₃, U − 5]. ∎

**The windows used below** (k, p are the arguments of F and S in Corollary 1):

| end | cube window 𝒦 (k) | span | square window 𝒫 (p) | size |
|---|---|---|---|---|
| high | 2 ≤ k ≤ U − 5 (index k) | U − 7 | 1 ≤ p ≤ U − 4 (index p) | U − 4 |
| low | −U ≤ k ≤ −4 (position −k − 1 ∈ [3, U − 1]) | U − 4 | 3 ≤ p ≤ U (position p − 1 ∈ [2, U − 1]) | U − 2 |

All of them lie in the ranges of Corollary 1 and of Lemma 2. So **if the end is ≥ U, no cube digit with argument in 𝒦
equals a square digit with argument in 𝒫.**

**Lemma 3 (criterion).** Let k, p be integers in the ranges of Corollary 1 and n ∈ Z. If

  (2) Q(k) ≡ rp − n (mod M)   and   (3) 0 ≤ y(p) + ρ(h(k) − 3n) < 1,

then the cube digit of argument k equals the square digit of argument p.

*Proof.* By (2), Q(k) = rp − n + Mz (z ∈ Z), so F(k) − S(p) = 3Q(k) + θ_C(k) − θ_S − 3rp = mz + h(k) − 3n and
ρF(k) = ρS(p) + bz + ρ(h(k) − 3n). With ρS(p) = ⌊ρS(p)⌋ + y(p):
⌊ρF(k)⌋ = ⌊ρS(p)⌋ + bz + ⌊y(p) + ρ(h(k) − 3n)⌋ = ⌊ρS(p)⌋ + bz by (3). Reduce mod b and use Corollary 1. ∎

(Only sufficiency is used. The low square position 0 is outside every window; the outside answers' criterion is
the same statement.)

## 4. Placement

Parameters (for M ≥ 10⁴): **a = ⌊(3U − M − 30)/36⌋, N = ⌊(U − 3)/2⌋**, H₃ := 6a/M, δ := 4/(3M) (= 1/M + 1/m).
The hexagon B_a = {(u, v) ∈ Z²: |u| ≤ a, |v| ≤ 3a, |3tu + v| ≤ 3a}, B := |B_a| = Σ_{|u|≤a}(6a + 1 − 3|u|) = 9a² + 5a + 1
(for t = 1 the column u ≥ 0 is −3a ≤ v ≤ 3a − 3u, the column u < 0 is −3a + 3|u| ≤ v ≤ 3a; t = −1 is the
reflection u ↦ −u). Its difference set lies in **𝒮 = {|u| ≤ 2a, |v| ≤ 6a, |3tu + v| ≤ 6a}**.

**Lemma 4 (placement).** Let M ≥ 10⁴, x ∈ 𝒦₃(3M), and fix an end with its windows 𝒦, 𝒫. There are integers K, n,
Y, p₀ and σ ∈ {±1} with
(i) K + u ∈ 𝒦 for |u| ≤ 2a; (ii) p₀ + w ∈ 𝒫 for |w| ≤ N − 1;
(iii) for every (u, v) ∈ 𝒮 and every integer p with rp ≡ Y + v (mod M): 0 ≤ y(p) + ρ(h(K + u) − 3n) < 1.

*Proof.* *Good set.* For n ∈ Z let P_n = [3n + H₃, 3n + 1 − 2H₃ − δ] (σ = +1, D := h − 3n) and
N_n = [3n − 1 + 2H₃ + δ, 3n − H₃] (σ = −1, D := 3n − h). On the h-axis these closed pieces alternate with open gaps
(3n − H₃, 3n + H₃) of length 2H₃ and (3n + 1 − 2H₃ − δ, 3n + 2 + 2H₃ + δ) of length γ := 1 + 4H₃ + 2δ; every piece has
length 1 − 3H₃ − δ ≥ 3/M.
*Choice of K.* The admissible centres K ∈ [k_lo + 2a, k_hi − 2a] (k_lo, k_hi the ends of 𝒦; span S ≥ U − 7) give
values h(K) forming the progression {α + 3i/M : 0 ≤ i ≤ S − 4a} on I = [α, α + ℓ], ℓ = 3(S − 4a)/M.
*Claim:* if ℓ ≥ γ + 6/M, I contains a closed interval [c, c + 3/M] inside one piece. If α lies in a piece [p₁, p₂]
with p₂ ≥ α + 3/M, take c = α. Otherwise the gap met first (the one containing α, or the one after p₂ < α + 3/M) ends
at some g < α + 3/M + γ, and the next piece starts at g (closed) and has length ≥ 3/M; take c = g, and
c + 3/M < α + γ + 6/M ≤ α + ℓ. The point α + 3i/M with i = ⌈(c − α)M/3⌉ lies in [c, c + 3/M) ⊂ I, so it is some
h(K). The condition ℓ ≥ γ + 6/M reads 36a ≤ 3S − M − 26/3; it holds because 3S − M − 26/3 ≥ 3U − 21 − M − 26/3 =
3U − M − 29⅔ > 3U − M − 30 ≥ 36a. So there are K, n, σ with D(K) := σ(h(K) − 3n) ∈ [H₃, 1 − 2H₃ − δ].
*Choice of Y.* y(Y) := frac(η + Y/M) runs over a coset of (1/M)Z as Y runs mod M. For σ = +1 take Y with
y₀ := frac(η + Y/M) ∈ [H₃, H₃ + 1/M); for σ = −1 take y₀ ∈ [1 − H₃ − 1/M, 1 − H₃). p₀ is the midpoint of 𝒫 (𝒫 has
≥ U − 4 ≥ 2N − 1 elements, so (ii) holds); (i) holds by the choice of the range of K.
*(iii).* Let (u, v) ∈ 𝒮 and rp ≡ Y + v. Then y(p) = frac(y₀ + v/M). For σ = +1: y₀ + v/M ∈ [0, 12a/M + 1/M) ⊂ [0, 1),
so y := y(p) = y₀ + v/M ≥ 0 and D := h(K + u) − 3n = D(K) + 3tu/M ∈ [D(K) − H₃, D(K) + H₃] ⊂ [0, 1). Then
y + D = D(K) + y₀ + (3tu + v)/M ≤ D(K) + H₃ + 1/M + H₃, and ρD = D + D/m < D + 1/m, so
0 ≤ y + ρD < D(K) + 2H₃ + 1/M + 1/m ≤ 1. For σ = −1: y₀ + v/M ∈ [1 − 2H₃ − 1/M, 1), so y = y₀ + v/M < 1 and
Z := 1 − y = (1 − y₀) − v/M > 0; D := 3n − h(K + u) = D(K) − 3tu/M ∈ [0, 1); Z + D = (1 − y₀) + D(K) − (3tu + v)/M
≤ H₃ + 1/M + D(K) + H₃; so y − ρD = 1 − Z − D − D/m > 1 − D(K) − 2H₃ − 1/M − 1/m ≥ 0, and y − ρD ≤ y < 1. In both
cases (3) holds with h − 3n = σD. ∎

(`check.py` D builds K, n, σ, Y, p₀ exactly as here for real class digits at M = 1,009 … 1,000,003 and tests (3) on
every support point for a ≤ 25, on extreme and random points otherwise; and, at M = 1,009 and 2,003, every solution
of (2) inside the supports gives equal digits.)

## 5. The count

**Weights.** W(u, v) := |B_a ∩ (B_a + (u, v))|/B on (Z/M)² (B_a injects into (Z/M)² since 6a < M; W is supported on
𝒮, which also injects, so W(k − K, ·) > 0 determines the lift k = K + u with (u, ·) ∈ 𝒮). w(p) := max(1 − |p|_M/N, 0)
(support: 2N − 1 residues, lifted to p₀ + w, |w| ≤ N − 1).

  **C := Σ_{k, p mod M} W(k − K, rp − Y)·w(p − p₀)·[Q(k) ≡ rp − n (mod M)].**

**Lemma 5 (count).** (a) If C > 0, some cube digit with argument in 𝒦 equals some square digit with argument in 𝒫.
(b) C = C₀ + C_* with |C₀ − Main| ≤ Main·E_sq, Main = NB/M², |C_*| ≤ √M, where
E_sq := Σ_{j≢0} V(j)P_rel(rj), V(j) := |Σ_{(u,v)∈B_a} e_M(jv)|²/B², P_rel(z) := (sin(πNz/M)/(N sin(πz/M)))².

*Proof.* (a) A nonzero term has W(k − K, rp − Y) > 0, so k = K + u, rp ≡ Y + v with (u, v) ∈ 𝒮, and w(p − p₀) > 0, so
p = p₀ + w ∈ 𝒫; Q(k) depends on k mod M, y(p) on rp mod M. Lemma 4 gives (2) and (3), Lemma 3 the equality.
(b) Fourier: Ŵ(i, j) = M⁻²Σ W(u, v)e_M(−iu − jv) = |Σ_{B_a} e_M(−iu − jv)|²/(M²B) ≥ 0, Σ_{i,j}Ŵ = W(0,0) = 1,
Ŵ(0,0) = B/M². ŵ(z) = M⁻¹Σ w(p)e_M(−zp) = (sin(πNz/M)/sin(πz/M))²/(MN) ≥ 0 (Fejér: Σ_{|p|<N}(N − |p|)e(pθ) =
|Σ_{0≤p<N}e(pθ)|²), Σ_z ŵ = 1, ŵ(0) = N/M. With [Q ≡ rp − n] = M⁻¹Σ_l e_M(l(Q(k) − rp + n)), expanding and summing
over p (which forces z = r(l − j)):
 C = Σ_{i,j,l} Ŵ(i, j) ŵ(r(j − l)) G(l, i) e_M(−iK − jY + ln + r(j − l)p₀),  G(l, i) := Σ_{k mod M} e_M(lQ(k) + ik).
For l = 0, G = M[i = 0]; the term j = 0 is Main = (B/M²)(N/M)M; the others have modulus Ŵ(0, j)ŵ(rj)M =
(BV(j)/M²)(N/M)P_rel(rj)M = Main·V(j)P_rel(rj). For l ≢ 0, lQ is a quadratic polynomial mod M with leading
coefficient 3tl/2 ≢ 0, so |G(l, i)| = √M (complete Gauss sum, M odd prime), and
|C_*| ≤ √M Σ_{i,j}Ŵ(i, j)Σ_{l≢0} ŵ(r(j − l)) ≤ √M. ∎

**Lemma 6 (discrepancy).** Let J₀ = 500, Z₀ = 650 and M ≥ 3J₀³ + Z₀³ = 649,625,000. Then
 E_sq ≤ ζ(2)(M/(NZ₀))² + V_max(M/N − 1),
where V_max is the larger of [(a + ½ + 1/sin(3π(J₀+1)/M))/(B sin(π(J₀+1)/M))]² and [(4a + 3)/B]².

*Proof.* *Small j (1 ≤ |j| ≤ J₀).* Let z(j) be the centred residue of rj. Since r³ ≡ 3, z(j)³ − 3j³ ≡ 0 (mod M), and
it is nonzero (3 is not the cube of a rational), so |z(j)|³ ≥ M − 3J₀³ ≥ Z₀³. For 1 ≤ j₁ < j₂ ≤ J₀ the same applies
to j₂ − j₁, so z(j₁), z(j₂) are at circular distance ≥ Z₀. Hence the positive values among z(1), …, z(J₀) (all
≤ M/2) are, in increasing order, ≥ Z₀, 2Z₀, …, and likewise the negative ones. By Jordan's inequality
(sin(π|z|/M) ≥ 2|z|/M for |z| ≤ M/2), P_rel(z) ≤ (M/(2N|z|))², decreasing in |z|. With V ≤ 1:
Σ_{j=1}^{J₀} V(j)P_rel(rj) ≤ 2Σ_{i≥1}(M/(2NiZ₀))² = ½ζ(2)(M/(NZ₀))²; P_rel is even and z(−j) = −z(j), so the
negative j give the same; total ζ(2)(M/(NZ₀))².
*Large j (J₀ < |j| < M/2).* With θ = j/M and the columns of B_a,
S(j) := Σ_{B_a} e(θv) = [e(θ(3a+1))(G(−3θ, a+1) + a) − e(−3aθ)(a + G(3θ, a+1))]/(e(θ) − 1), G(φ, n) = Σ_{u<n} e(φu).
|G(φ, n)| ≤ min(n, 1/|sin πφ|), and the four terms give |S(j)| ≤ (2a + 1 + 2 min(a + 1, 1/|sin 3πθ|))/(2|sin πθ|).
For J₀ < |j| ≤ M/6: |sin πθ| ≥ sin(π(J₀+1)/M), |sin 3πθ| ≥ sin(3π(J₀+1)/M) (the angles are ≤ π/2).
For M/6 < |j| < M/2: |sin πθ| ≥ ½, so |S| ≤ 4a + 3. So V(j) ≤ V_max, and since j ↦ rj permutes the nonzero
residues and Σ_z P_rel(z) = (M/N)Σ_z ŵ(z) = M/N, Σ_{|j|>J₀} V(j)P_rel(rj) ≤ V_max(M/N − 1). ∎

**Theorem A.** For every prime M ≥ M_an = 654,387,561 and every x ∈ 𝒦₃(3M): J(x), K(x) ≤ U − 1.

*Proof.* For M ≥ M₀ := 654,387,561 (`anal.py`, exact rationals, π ∈ [3.14159265, 3.14159266], sin y ≥ y − y³/6,
ζ(2) ≤ 1.645): U ≥ 0.39M gives a ≥ (0.17M − 65)/36, a/M ≥ α := (0.17 − 65/M₀)/36 = 0.0047222…,
N ≥ (0.39M − 4)/2, N/M ≥ ν := 0.195 − 2/M₀; B ≥ 9a². So Main/√M = NB/M^{5/2} ≥ 9να²√M₀ =: g = 1.001122…, and the
bound of Lemma 6, each term monotone in M, is ≤ E₀ = 0.001110 (small part 1.02·10⁻⁴, large part 1.007·10⁻³)
for every M ≥ M₀. So C ≥ Main(1 − E_sq) − √M ≥ √M(g(1 − E₀) − 1) > 0 (g(1 − E₀) = 1.0000111). If J(x) ≥ U
(resp. K(x) ≥ U), Lemma 2 says no cube digit with argument in 𝒦 equals a square digit with argument in 𝒫 for the
low (resp. high) windows; Lemma 5(a) with C > 0 says one does. ∎

## 6. The computations (part of the theorem)

### 6.1 Exact ends, 631 ≤ M < 5,077

`ends.c` (my code: definitional carry recurrences at low positions ≤ 3, Lemma 1 elsewhere, one bitmap) and
`validate.c` (bridge.c's `J_exact`/`K_exact`, file included unmodified) on every class digit of every prime
5 ≤ M < 5,077: 1,314 digits, the two programs agree on every (J, K). For 631 ≤ M < 5,077: 563 primes, 373 with a
nonempty class, 1,102 digits, every end < U (largest end 0.12587·m, M = 1,009, x' = 676). Below: 27 digit-ends with
an end ≥ U, the largest at M = 619 (files `small_ends.out`, `small_bridge.out`).

### 6.2 Witnesses, 5,077 ≤ M < 654,400,000

`wit.c` (generator): for every prime M in a block, the class digits (M ≡ 2 mod 3: x' = (1/3)^{(2M−1)/3}; M ≡ 1:
cubic-residue test, one cube root by an Adleman–Manders–Miller step, times the cube roots of unity; signs ±), and for
each end a pair (cube argument in 𝒦, square argument in 𝒫) with equal digits: cube arguments are scanned outward from
the one whose drift phase h mod 3 is nearest 0; for each cube digit d the at most two square indices with value d are
found by inverting the square progression mod M (A ∈ {d, d − 1} with the matching carry, A ≡ θ₀ mod 3,
index ≡ r⁻¹(A − θ₀)/3 mod M). Records: (M, x', t, low cube position, low square position, high cube index, high
square index), binary, one file per block, FNV-1a hash in the trailer.

`wver.c` (verifier; shares no code with the generator): for each block it
1. sieves [M_lo, M_hi) itself and requires a record for every prime M ≥ 5 there, in order, and nothing else;
2. requires exactly 2 digits (one with 3x'³ ≡ 1, one with ≡ −1) if M ≡ 2 (mod 3), exactly 6 distinct digits (three of
   each sign) if M ≡ 1 and 3^{(M−1)/3} ≡ 1, and none otherwise. This is all of 𝒦₃: each cubic 3X³ ∓ 1 has at most 3
   roots mod M, cubing is a bijection when M ≡ 2, and when 3 is not a cubic residue neither is ±1/3;
3. for each end: U = ⌈13m/100⌉ with 8 ≤ U ≤ L − 1; low: cube position in [3, U − 1], square position in [2, U − 1];
   high: z₂, z₃ computed from the digits, cube index in [z₃, U − 5], square index in [z₂, U − 4]; the two digits
   computed from Lemma 1 (high: c = x^e bⁱ mod m^e by modular exponentiation; low: c = x³b^{−(j+1)} mod m³,
   resp. −x²b^{−(j+1)} mod m², with b⁻¹ verified) and compared;
4. the trailer counts and the hash.

A verified record for an end is, by Lemma 2 and Lemma 1, a proof that this end is ≤ U − 1.

**Result** (`blocks.ver`, merged by `merge.py`; filled in §6.4 below).

### 6.3 Why no certificate

The outside plan used a chirp lemma and a certificate C_cert(M, r) ≤ 0.32 on [6.76·10⁷, 7·10⁸) (≈ 3·10⁷ roots,
each ≈ 8,000 modular inversions and 50-step resonance scans; 10–20 core-hours by the liaison's estimate). The
witnesses cost 0.35 s (generation) + 7 s (independent verification) per 10⁶ of M near 6·10⁸ on eventeo (measured
16:27 UTC), i.e. about an hour for the whole range below M_an, and need no analysis. So M_c = M_an and the chirp lemma
and the certificate are not part of the proof (they are neither checked nor claimed here).

### 6.4 Run record (complete)

Started 16:28:30 UTC on eventeo (two workers, `run.sh 0/1`, PIDs 454769, 454770, nice 10), finished 17:22:29 UTC.
`merge.py` (17:23): all 66 blocks present, every verifier line `OK`, generator and verifier counts equal, every
block's prime count equal to an independent bytearray sieve (third implementation): **MERGE OK**.

| quantity | value |
|---|---|
| range | primes 101 ≤ M < 654,400,000 |
| primes | 34,010,340 (34,009,688 of them ≥ 5,077) |
| class digits | 68,017,748 |
| digit-ends | 136,035,496 |
| verified witnesses | 136,035,453 |
| digit-ends without witness | 43, all with M ≤ 5,059 (§6.1 covers 631 ≤ M < 5,077 exactly) |
| generator candidates | ≈ 7 cube positions per end on average; largest scan ≤ 3·10⁴ positions per block |

The verifier lines are in `blocks.ver`; the binary witness files (1.5 GB) stay on eventeo in
`~/research/xii12/out/` for an independent re-check.

## 7. Kill tests (rules fixed in `SKETCH.md` before the runs)

| # | test | result |
|---|---|---|
| K1 | exact J, K (`ends.c`, identical to bridge.c on 1,314 + 82 + 26 digits) of 450 primes in [3.7·10⁵, 5·10⁶] (343 with a nonempty class, 1,756 digit-ends) | no end ≥ U; largest 0.11137·m (M = 4,338,331) |
| K1 | 8 primes near 10⁸ and 6.5–7·10⁸ (incl. the small-root primes 100,869,311 (r = 931) and 171,879,613 (r = 556)) | running at hand-back (PIDs 490867 chain); the 6 primes ≤ 1.72·10⁸ and the first digit at 6.55·10⁸ done: max 0.0698·m |
| K2 | `check.py` A: closed forms vs carry recurrences / long division, all window positions for 1,1xx small primes, random positions at 10⁸, 6.55·10⁸, 6.9·10⁸ | sections A (226,596 comparisons, 0 failures in the claimed ranges; 252 allowed mismatches at low square position 0), B, F, G pass; the large-M part of A crashed on an M ≡ 1 (mod 3) input (fixed) and must be rerun |
| K3 | `check.py` C: every (k, p, n) satisfying (2) and (3) at M = 101, 211, 401, 557 | not yet run on eventeo (rerun `python3 check.py`) |
| K4 | `check.py` D: the placement of Lemma 4 for real digits, M = 1,009 … 1,000,003 | not yet run |
| K5 | `check.py` E: C directly and by the Fourier formula; the C₀, C_*, Gauss-sum bounds | not yet run |
| K6 | `esq.c`: exact E_sq at real (M, r) | M = 1,000,003, all three roots: 6.4·10⁻⁴, 2.4·10⁻⁶, 2.0·10⁻⁶ (bound not claimed there); 10⁸ and 6.55·10⁸ running at hand-back (PID 490869 chain) |
| K7 | the witness run | 43 digit-ends without witness, all at M ≤ 5,059; exact ends: 27 genuine violations, largest M = 619 |

No kill rule triggered.

## 8. What in the outside answers is false or unusable

1. **Turn 3, Statement 3 and §9.3: the high-end windows.** "The guaranteed high square indices include
   [z₂, z₂ + U − 4], cube indices [z₃, z₃ + U − 5]" is false whenever z₂ = 1 or z₃ ≥ 1: the forced digits at u = U are
   indices z₂ … U − 4 and z₃ … U − 5 (bridge.c `K_exact`; Lemma 2). Harmless for the interval I = {2, …, U − 6} the
   answer finally uses, but §9.3's "alternatively use the larger intervals" would put one unforced digit into a
   witness. The liaison's table marks this statement "true"; it is not.
2. **Turn 3, Statement 3: low cube position 2.** I = {2, …} uses k = −3, i.e. the low cube digit at position 2. The
   closed form F(−3) is exact there only if the correction term of Lemma 1(b) does not cross an integer, which needs
   X ≤ b² (false for almost every class digit). The failure is rare (none in `check.py` A) but the proof must not
   use it; here the low cube window starts at position 3.
3. **The certificate route (Statements 10–15) is not needed**, and I did not check it; the chirp lemma and C_cert
   are neither used nor claimed. (The liaison's tests of them stand as tests, not proofs.)
4. Everything else that this proof uses I re-derived and found correct in substance: the torus criterion
   (Statement 4, sufficiency), the hexagon B_a and B = 9a² + 5a + 1, the Fourier expansion (6), Main = NB/M², the
   discrepancy argument via r³ ≡ 3 (Statement 9; its constants are valid, mine are sharper), the geometric bound (11)
   (valid; slightly sharper than mine in one regime), and Statement 17 (trivial Gauss bound suffices from ≈ 6.6·10⁸).
   My placement (Lemma 4) is my own: no width-(H + 4/M) device; the gaps are handled by the covering claim.

## 9. Proved / computed / measured

| item | status |
|---|---|
| Lemmas 1–6, Theorem A (M ≥ 654,387,561) | **proved** here (no citation; anal.py is exact rational arithmetic) |
| 631 ≤ M < 5,077: every end < U | **computed** (exact ends, two programs agree), part of Theorem E |
| 5,077 ≤ M < 654,400,000: every end < U | **computed** (136,035,453 verified witnesses), part of Theorem E |
| Corollary (M ≥ 367,001) | **proved** from Theorem E and XII-8 Theorem 3 (checked there) |
| M = 619 violates the bound; 27 violations below 631 | **computed** |
| truth ≈ m/9 (max 0.11137·m on 450 sampled primes ≥ 3.7·10⁵) | **measured only** |
| E_sq actual size ≪ bound | **measured only** (K6) |
| chirp lemma, certificate C_cert ≤ 0.32 | **not used, not checked** |

## 10. Judgement: m = 8M with τ = ±24, and the digits outside 𝒦₃

*m = 8M, τ = ±24.* The argument should carry over with less effort than here. With x = 2x', x'³ ≡ 3t (mod 4M), one
restricts the cube positions to one parity so that the quadratic phase becomes a polynomial modulo the prime M (the
step the outside answer calls the parity reduction; without it the Gauss sum is modulo 2M and |G| = √M is not
available — this is the place to be careful), and r³ ≡ 9 replaces r³ ≡ 3 in the discrepancy lemma. The geometry is far
more generous: the window 0.13m = 1.04M against a free arc crossed in m/12 positions leaves compatible pieces of
width ≈ 0.55 instead of 0.085, so the hexagon is ≈ 40 times larger in area and the trivial Gauss bound should already
win near M ≈ 10⁶ (the outside answer's arithmetic Main/√M ≈ 1.05 at M = 10⁶ is consistent with my rederivation of the
formula, but its window bookkeeping for 8M, the carries and B = 18a² + 8a + 1 are unchecked). Witnesses below that
threshold would cost minutes with the present programs (one more class-digit routine). Together with the proved
τ = ±8 bound m/8 + O(√m) and XII-8 Theorem 3 (whose case (c) is [M2]'s), this would close all 𝒦₈ pairs of m = 8M
above ≈ 4·10⁵. I rate it a half-day job with a real chance of a clean result; the first test is a witness run.

*Digits outside 𝒦₃.* A useful reduction: by Theorem E and XII-8, **a base 3M + 1 is closed as soon as every digit
outside 𝒦₃ has both ends ≤ L − U (≈ 0.07m)** — then pairs with one 𝒦₃ digit fail because K(a) + J(c) ≤ (U − 1) +
(L − U) < L, and pairs of two outside digits likewise; no new middle theorem is needed. The method here needs a
*slow* drift: a cube phase that stays in one compatible piece for ≫ M^{3/4} consecutive positions. Digits with 3 | x
have the drift 9u/m (x³ ≡ 9u mod 9M); for small |u| ≥ 2 (laws m/(9|u|) ≤ m/18 < 0.07m) the same count works class by
class, with thresholds of the same order as here (|u| = 2 leaves pieces of width ≈ 0.13 in a window of 0.07m) and
cheap witnesses below. For generic u the drift is fast and the hexagon cannot be placed on consecutive positions;
a sublattice k = K + dℓ needs both d and du mod M ≪ M^{1/4}, which Dirichlet does not give. There, and for 3 ∤ x
(no residue structure, the ends are ≈ √m), the right tool is the Fourier certificate of XII-7/XII-10 (XII-9 §9: the
fast digits are where it is strong), whose 0.07m version XII-10 §10 estimated from M ≈ 1.2·10⁷; below that the exact
run (m ≤ 10⁶) does not reach, so a per-base bridging computation for 3.3·10⁵ < M < 1.2·10⁷ would be needed. My
judgement: the outside-𝒦₃ reduction is a finite list of slow classes (this method) plus one certificate for all fast
digits plus a bridging computation; the certificate's threshold, not the slow classes, is the bottleneck.
