# Conjecture 6, constructive form, at the Mersenne-prime bases: a proof

*Independently checked 2026-12-14 (`CHECK.md`: no error and no gap that touches the theorem; the counts at k = 13, 17, 19, 31 reproduced by separate code, the error budget recomputed: ratio 1.2692 at k = 57, 4.154 at k = 61). The checked text is kept unchanged as `PROOF-v1.md`; this file differs from it only by this note. The check's three slips are listed in `CHECK.md` (the wording of the constant in §8; X_o = 0 left implicit in Lemma 3.2; the Weil hypothesis is best stated as "each pole order prime to p"). Note added 2026-12-14 13:35 UTC.*

*Correction 2026-12-15 03:05 UTC, from the third reading `CHECK-C.md` (proved as stated; one slip, also noted in
`CHECK-B.md`): the decimal value of π/(4(6 − π²/4)) in Lemma 5.1 is 0.22233…, not 0.22231…. The computations use the
exact expression; nothing else changes.*

Written 2026-12-14 (13:12–13:22 UTC). Lemma order from the outside answer `ADVISOR/2026-12-14-c6c.astra63-3.txt`;
every formula re-derived here. Machine checks: `check.py` → `check.out`; kill tests `killtests.py` →
`kill_13.out`, `kill_17_19.out`, `kill_contrast.out`; main terms `main_terms.py` → `main_terms.out`; the k = 31
count `bitmap31.c` → `bitmap31.out`. Sketch and kill rules: `SKETCH.md`. History: `NOTES.md`.

## What is reached, and what is not

**Reached.** For every k ≥ 13 with p = 2ᵏ − 1 prime, one explicit root n_k (formula in §1, computable in time
polynomial in b = 2ᵏ) lies in I_b and its square and cube together use at least 3b/4 distinct digit values.
The proof is analytic for k ≥ k₀ = 57 (Theorem 9.1: the Weil bound is the only citation) and an exact
computation for the four exponents below 57 with 2ᵏ − 1 prime: k = 13, 17, 19 by big-integer digits, k = 31
by the proved digit formulas and a bitmap of 2³¹ values (§10). No exponent with 2ᵏ − 1 prime and k ≥ 13 is
left uncovered (Lucas–Lehmer: the k ≤ 56 with 2ᵏ − 1 prime are 2, 3, 5, 7, 13, 17, 19, 31; the next is 61).

**Not reached.** This is **not** the conjecture. The conjecture asks for every sufficiently large b ∈ 𝓑 =
{2ᵏ : k ≥ 3, 4 ∤ k}; this covers only the k with 2ᵏ − 1 prime, and it is not known whether there are infinitely
many. For composite 2ᵏ − 1 the same root fails (k = 15: D = 0.570·b; k = 21: 0.534·b, `kill_contrast.out`), and
the outside answer's barrier (a CRT sieve along an explicit sequence of k) says the whole family is far below 3/4
there. k ∈ {2, 3, 5, 7} are not claimed (the parameters need k ≥ 13; the family measured 0.62 b, 0.67 b at k = 5, 7).

**Attack first.**
1. **§7 (Lemmas 7.2–7.3): the region decomposition and its Fourier ℓ¹ bound.** This is the whole error term
   (99.6 % of the budget at k₀). The claims to break: that on each of the 13 progressions both endpoint sets
   are intervals with one fixed end and one end affine in y (slope ±1, or ±½ on a parity class), with no
   clamping; and the four-case bound T(ι). (`check.py` §A verifies the regimes for q = 24…400 and q = 10⁶, 10¹²,
   and §E compares the bound with exact discrete Fourier transforms of random pieces at p = 41–47.)
2. **Lemma 5.4: the Weil bound as cited, applied to the conic.** The cited form (rational function on P¹,
   bound (m − 2 + Σ dᵢ)√p) and the pole count (two points at infinity, orders ≤ 2) give 4√p. A wrong citation
   form or a missed case (f regular at one point at infinity) changes the constant 4, and k₀ with it
   (`check.py` §D: exhaustive at p = 23, 31, the worst |S|/√p is 3.51).

A third, mechanical place: the carry normalisation of the middle cube string (Lemma 2.3(iv): u = p − 2, so its
carry threshold is y + z ≥ p − 1); it is confirmed against big-integer digits (0 mismatches at k = 13, 17, 19).

### Status table

| item | status |
|---|---|
| Lemma 1.1 (n_k ∈ I_b), Lemmas 2.1–2.4 (digit formulas, vertex form), 3.1–3.2 (injectivity), 4.1 (counting identity), 5.1–5.3, 5.4(i), 6.1, 7.1–7.4, 8.1 (structure), 9.1 | **proved** here |
| linear range conditions in q (Lemmas 2.3, 3.2, 7.2) | **proved** (each is a linear inequality in q, listed in `check.py` §A, checked: slope ≥ 0 and value ≥ 0 at q = 24) |
| closed forms of Σ|Ω| (Lemma 8.1) and M(q) ≥ 847p/1125 − 34 (Lemma 8.2) | **proved**: a cubic in q (structure argument in the text) identified by interpolation and checked against the direct sum at 49 further q; positivity by nonnegative coefficients after q = 24 + x (`check.py` §B, exact rationals) |
| the inequality margin > error for 57 ≤ k ≤ 1000 | **computed** (floats, smallest ratio 1.27 at k = 57; `check.py` §F); k > 1000 by a monotone tail bound |
| k = 13, 17, 19: D(n_k) = 6152, 98670, 394647 ≥ 3b/4 | **computed, part of the result** (exact big integers, `kill_13.out`, `kill_17_19.out`) |
| k = 31: |S₀ ∪ C₀| = 1,616,808,717 ≥ 1,610,612,736 = 3b/4 | **computed, part of the result** (C, from the proved formulas, `bitmap31.out`) |
| Weil's bound for additive characters of rational functions on P¹ | **cited** (Lemma 5.4) |
| that the actual error is 0.01–0.25·√p (bounds are 10³–10⁴ times larger) | measured only |

## 0. The statement

D(n) is the number of distinct values among the base-b digits of n² and n³ (positions below their lengths).
I_b = {n : ℓ_b(n²) + ℓ_b(n³) = b}. L = ⌊(b + 3)/5⌋. (Definitions as in `DAN12/C6/PROOF.md` §0 and the conjectures
page: "for b ∈ 𝓑 a deterministic algorithm running in poly(b) bit operations outputs such an n with θ = 3/4".)

> **Theorem.** Let k ≥ 13 be such that p = 2ᵏ − 1 is prime, b = 2ᵏ. The integer n_k of §1 lies in I_b and
> 4·D(n_k) ≥ 3b. n_k is computed from k in poly(b) bit operations.

Proof: §9 for k ≥ 57, §10 for k ∈ {13, 17, 19, 31}; by Lucas–Lehmer (`check.py` §H) these are all k ≥ 13 with
2ᵏ − 1 prime. ∎

## 1. The root, the parameters, and I_b

Let k ≥ 13 be odd, b = 2ᵏ, p = b − 1. Since 2ᵏ ≡ 2 (mod 30) for k ≡ 1 (mod 4) and 2ᵏ ≡ 8 (mod 30) for k ≡ 3
(mod 4), write

| | case A: k ≡ 1 (mod 4) | case B: k ≡ 3 (mod 4) |
|---|---|---|
| p | 30q + 1 | 30q + 7 |
| L = ⌊(b+3)/5⌋ | 6q + 1, and b = 5L − 3 | 6q + 2, and b = 5L − 2 |
| E := L − 3 | 6q − 2 | 6q − 1 |
| h := ⌈7p/30⌉ + 4 | 7q + 5 | 7q + 6 |
| d := ⌊p/10⌋ − 4 | 3q − 4 | 3q − 4 |
| M := E − 3h + 3d | −6q − 29 | −6q − 31 |
| U | ⌊b^{1/5}⌋ | ⌊b^{2/5}⌋ |

(k = 13 gives q = 273, so q ≥ 273 throughout; every range condition below is needed only for q ≥ 24.) In 𝔽_p
(2 and 3 are invertible: p is odd and p ≡ 1 mod 3) put

A = −(3/2)h² + (3/2)h − 1/8, B = −(3/2)d² − (3/2)d − 1/8, C = 6hd + 3hE + E(E−1)/2 + (M+1)²/4,
J = (C + B − 2A − 2)/9, T = (B − A − 1)/3 − J, K = 3J + A,

J, T ∈ [0, p) their representatives. Then

**H = h + pJ + p²U, τ = d + pT, n_k = H·b^E + (b^E − 1)/p + τ.**

This is the member dh = dd = 4 of the outside answer's family (its code's default). With α = 1 + pH and
β = −1 + pτ we have **n_k = (α b^E + β)/p**, and α ≡ 1 + hp + Jp², β ≡ −1 + dp + Tp² (mod p³). Computing n_k
takes O(k) operations mod p, an integer fifth root of b or b², and writing out n (about kb/5 bits): poly(b).
The other 63 members (dh, dd ∈ 2…9) are not covered by this text; their measured values are in the advisor log.

**Lemma 1.1.** n_k ∈ I_b, with (ℓ(n²), ℓ(n³)) = (2L − 1, 3L − 2) in case A and (2L − 1, 3L − 1) in case B.

*Proof.* 0 ≤ h + pJ ≤ p² − 1, 1 ≤ τ ≤ p² − 1 and (b^E − 1)/p + τ < b^E give p²U·b^E ≤ n < p²(U + 1)·b^E.
Case A (b = 5L − 3): n ≥ p²U b^{L−3} ≥ b^{L−1} since U ≥ 6 ≥ (b/p)²; and n³ < p⁶(U+1)³ b^{3L−9} < b^{3L−2}
because (U + 1)³ ≤ (b^{1/5} + 1)³ < b. Hence b^{2L−2} ≤ n² < b^{2L−4/3} and b^{3L−3} ≤ n³ < b^{3L−2}: lengths
2L − 1 and 3L − 2, sum 5L − 3 = b. Case B (b = 5L − 2): n³ ≥ p⁶U³ b^{3L−9} ≥ b^{3L−2} because
U³ ≥ (b^{2/5} − 1)³ ≥ b·(b/p)⁶ (for b ≥ 2¹³: b^{1/5}(1 − b^{−2/5})³ ≥ 5.5 > 1.001); and n² < p⁴(U+1)² b^{2L−6}
< b^{2L−1} because (U + 1)² ≤ (b^{2/5} + 1)² < b. Hence n ≥ b^{L−2/3} > b^{L−1} and n < b^{L−1/2}: n² has 2L − 1
digits and b^{3L−2} ≤ n³ < b^{3L−3/2}, 3L − 1 digits; sum 5L − 2 = b. ∎

## 2. Digits of n² and n³

**Lemma 2.1 (clean positions).** Let m ∈ {2, 3}, X = (αb^E + β)^m = Σ_{l=0}^{m} c_l b^{lE} with
c_l = binom(m,l) α^l β^{m−l} > 0, so n^m = X/p^m. Put w₂ = 7, w₃ = 11. For 0 ≤ l < m, 0 ≤ r ≤ E − 1 − w_m and
j = (l + 1)E − 1 − r, the digit of n^m at position j is ⌊b·W/p^m⌋, where W ∈ [0, p^m) is the residue of
G_l·b^r, G_l = Σ_{l′>l} c_{l′} b^{(l′−l−1)E}. Moreover G_{m−1} = α^m, G₁ = α³b^E + 3α²β for m = 3, and
G₀ ≡ −β^m b^{−E} (mod p^m).

*Proof.* Split X = G_l b^{(l+1)E} + X_lo with X_lo = Σ_{l′≤l} c_{l′} b^{l′E}. Then n^m/b^j = b·G_l b^r/p^m + δ with
δ = X_lo/(p^m b^j) ≥ 0. Write G_l b^r = Qp^m + W. Then n^m/b^j = bQ + bW/p^m + δ. The fractional part of bW/p^m is
a multiple of 1/p^m below 1, so it is at most 1 − 1/p^m; if δ < 1/p^m the floor of n^m/b^j is bQ + ⌊bW/p^m⌋,
and ⌊bW/p^m⌋ ≤ b − 1, so the digit is ⌊bW/p^m⌋. Now δ < 1/p^m ⟺ X_lo < b^j, and X_lo ≤ b^{lE}(α + β)^m (all
c_l > 0). Since α + β = p(H + τ) < p³(U + 2) < b³(U + 2) ≤ b^{3+1/3} (case A: U + 2 ≤ b^{1/5} + 2 ≤ b^{1/3}) or
≤ b^{3+1/2} (case B: b^{2/5} + 2 ≤ b^{1/2}), (α+β)³ < b^{10.5} < b^{11} and (α+β)² < b⁷; and j − lE = E − 1 − r ≥ w_m.
For G₀: p^m | X (n^m is an integer) gives G₀b^E ≡ −c₀ = −β^m. Positions j < mE are below ℓ(n^m) (Lemma 1.1). ∎

**Lemma 2.2 (a digit from a residue).** (i) If W = u + pz (0 ≤ u, z < p) then ⌊bW/p²⌋ = z + [p(z+u) + u ≥ p²].
(ii) If W = u + pz + p²y (0 ≤ u, z, y < p) then ⌊bW/p³⌋ = y + c with c ∈ {0, 1}: c = 1 if y + z ≥ p; c = 0 if
y + z ≤ p − 2; and if y + z = p − 1, c = [p(z+u) + u ≥ p²]. (iii) (1 + p)^t ≡ 1 + tp + binom(t,2)p² (mod p³) for
every integer t.

*Proof.* (i) bW = (p+1)(u + pz) = p²z + p(z+u) + u and 0 ≤ p(z+u) + u < 2p². (ii) bW = p³y + p²(y+z) + p(z+u) + u
and the last three terms are < 2p³; if y + z ≤ p − 2 they are ≤ p³ − 2p² + p(2p − 2) + p − 1 < p³. (iii) For
t ≥ 0 by the binomial theorem; for t < 0 multiply the expressions for t and −t: the product is
1 + (t(t−1)/2 + t(t+1)/2 − t²)p² = 1 mod p³, and (1 + p)^{−t} is invertible. ∎

**Lemma 2.3 (the five strings).** Let R = [0, E − 12] (so |R| = E − 11) and R′ = [0, E − 8]. For q ≥ 24:

(i) square, positions 2E − 1 − r (r ∈ R′): digit 2h + r;
(ii) square, positions E − 1 − r (r ∈ R′): digit 2d + E − r;

and for r ∈ R the cube digit at the position stated is **y_i(r) + [y_i(r) + ζ_i(r) ≥ p]**, with y_i(r) ∈ [0, p) the
residue of

(iii) i = 1, position 3E − 1 − r: y₁ = 3J + 3h² + 3hr + r(r−1)/2, ζ₁ = 3h + r;
(iv) i = 2, position 2E − 1 − r: y₂ = N − 1 + Mr − r(r−1) with N = −3J + 3T + 3hE + E(E−1)/2 + 6hd,
     ζ₂ = p + M − 2r;
(v) i = 3, position E − 1 − r: with s = r − E, y₃ = 3d² − 3T − 3ds + s(s−1)/2 − 1, ζ₃ = p − E − 3d + r.

*Proof.* By Lemma 2.1 and 2.2(iii), with b ≡ 1 + p.
(i) W ≡ α²b^r ≡ (1 + 2hp)(1 + rp) ≡ 1 + (2h + r)p (mod p²); as 2h + r ≤ 2h + E − 8 ≤ p − 2, u = 1, z = 2h + r and
p(z + 1) + 1 < p²: digit z.
(ii) W ≡ −β²b^{r−E} ≡ (−1 + 2dp)(1 + (r − E)p) ≡ −1 + (2d + E − r)p = (p − 1) + zp with z = 2d + E − r − 1 ∈ [1, p−1]
(as 2d + 7 ≥ 1 and 2d + E − 1 ≤ p − 1): u = p − 1 and p(z + p − 1) + p − 1 = p² + pz − 1 ≥ p²: digit z + 1.
(iii) α³ ≡ 1 + 3hp + (3J + 3h²)p², so W ≡ 1 + (3h + r)p + (3J + 3h² + 3hr + binom(r,2))p². As 3h + r ≤ p − 2,
u = 1, z = 3h + r, y = y₁. If y + z = p − 1, c = [p(z + 1) + 1 ≥ p²] = 0 since z ≤ p − 2; so c = [y + z ≥ p].
(iv) α³b^E ≡ 1 + (3h + E)p + (3J + 3h² + 3hE + binom(E,2))p²; α² ≡ 1 + 2hp + (2J + h²)p²;
α²β ≡ −1 + (d − 2h)p + (T + 2hd − 2J − h²)p²; so G₁ ≡ −2 + Mp + Np² and
G₁b^r ≡ −2 + (M − 2r)p + (N + Mr − r(r−1))p². With z := p + M − 2r − 1 ∈ [2, p − 1] (as M ≤ 0 and
p + M − 2(E − 12) − 1 ≥ 2), −2 + (M − 2r)p = (p − 2) + zp − p², so u = p − 2, z, y = y₂. If y + z = p − 1:
p(z + p − 2) + p − 2 ≥ p² ⟺ p(z − 1) ≥ 2, true as z ≥ 2. So c = [y + z ≥ p − 1] = [y₂ + ζ₂ ≥ p] with ζ₂ = z + 1.
(v) β³ ≡ −1 + 3dp + (3T − 3d²)p², so −β³b^{s} ≡ 1 + (s − 3d)p + (3d² − 3T − 3ds + binom(s,2))p². With
z := p + s − 3d ∈ [0, p − 2] (p − E − 3d ≥ 0, p − 3d − 12 ≤ p − 2), s − 3d = z − p: u = 1, z, y = y₃, and as in
(iii) c = [y + z ≥ p]; ζ₃ = z.
All range conditions used are linear in q and hold for q ≥ 24 (`check.py` §A). ∎

`kill_*.out` K1: 0 mismatches against the big-integer digits on all five clean ranges at k = 13, 17, 19 (also at
the composite k = 15, 21: the lemma does not use primality).

**Lemma 2.4 (vertex form).** In 𝔽_p, with X₁ = r + 3h − ½, X₂ = r − (M + 1)/2, X₃ = r − E − 3d − ½:
y₁ = K + ½X₁², y₂ = K − X₂², y₃ = K + ½X₃².

*Proof.* y₁ = 3J + 3h² + ½(r² + (6h − 1)r) = 3J + 3h² − ½(3h − ½)² + ½X₁², and 3h² − ½(3h − ½)² = A.
y₂ = N − 1 − (r² − (M+1)r) = N − 1 + (M+1)²/4 − X₂², and N − 1 + (M+1)²/4 = −3J + 3T + C − 1.
y₃ = 3d² − 3T − 1 + ½(s² − (6d + 1)s) = −3T − 1 + B + ½X₃². The three constants 3J + A, −3J + 3T + C − 1,
−3T + B − 1 are equal exactly when 3T = B − A − 1 − 3J and 9J = B + C − 2A − 2, which is the definition of
J, T. ∎

## 3. Injectivity

**Lemma 3.1 (square).** S₀ := {square digits of Lemma 2.3(i), (ii)} = [2h, 2h + E − 8] ∪ [2d + 8, 2d + E], two
disjoint integer intervals of E − 7 elements each (2d + E < 2h), all in [1, p − 2]. ∎

**Lemma 3.2 (cube, before carries).** Let p be prime. The 3|R| values y_i(r) (i = 1, 2, 3, r ∈ R) are distinct.

*Proof.* p = 2ᵏ − 1 ≡ 7 (mod 8), so (2/p) = 1, (−1/p) = −1, (−2/p) = −1. By Lemma 2.4, y_i(r) = y_j(s) iff
a_iX_i(r)² = a_jX_j(s)² with a = (½, −1, ½). Each of the following integer ranges contains no multiple of p
(linear conditions, `check.py` §A):
- i = j = 1: X₁(r) − X₁(r′) = r − r′ ∈ (−p, p); X₁(r) + X₁(r′) = r + r′ + 6h − 1 ∈ [6h − 1, 6h + 2E − 25] ⊂ (p, 2p).
- i = j = 3: X₃(r) + X₃(r′) ∈ [−2E − 6d − 1, −6d − 25] ⊂ (−p, 0).
- {1, 3}: X₁(r) + X₃(s) ∈ [3h − E − 3d − 1, 3h + E − 3d − 25] ⊂ (0, p); X₁(r) − X₃(s) ∈ [3h + 3d + 12,
  3h + 3d + 2E − 12] ⊂ (p, 2p).
- i = j = 2: X₂(r) + X₂(r′) = r + r′ − M − 1 ∈ [−M − 1, 2E − 25 − M] ⊂ (0, p).
- 2 against 1 or 3: −X₂(r)² = ½X_o² forces X_o² = −2X₂(r)²; −2 is a non-square, so X₂(r) = 0, i.e. 2r − M − 1 ≡ 0,
  excluded by the previous range (take r = r′).
So X_i(r) = ±X_j(s) only if (i, r) = (j, s). ∎ (`kill_*.out` K3: 0 repeats at k = 13, 17, 19; 10,855 and 815,481
at the composite k = 15, 21; `bitmap31.out`: 0 at k = 31.)

## 4. The counting identity

Let 𝒫 = {1,2,3} × R, δ(i, r) = y_i(r) + c_i(r) the cube digit, c_i(r) = [y_i(r) + ζ_i(r) ≥ p], C₀ = δ(𝒫).

**Lemma 4.1.** With S₀′ := S₀ ∪ (S₀ − 1) (|S₀′| = |S₀| + 2) and

N_ij := #{(r, s) ∈ R² : y_j(s) = y_i(r) + 1, c_i(r) = 1, c_j(s) = 0, y_i(r) + 1 ∉ S₀},

we have D(n_k) ≥ |S₀| + Σ_i (|R| − #{r ∈ R : y_i(r) ∈ S₀′}) − Σ_{i,j} N_ij.

*Proof.* D ≥ |S₀ ∪ C₀| = |S₀| + |C₀ \ S₀| (Lemmas 1.1, 2.3: these are digits of n², n³). By Lemma 3.2, a value v
has at most two δ-preimages (they have y ∈ {v, v − 1}), and two exactly when some π₁ has y(π₁) = v − 1, c(π₁) = 1
and some π₂ has y(π₂) = v, c(π₂) = 0. Hence |C₀ \ S₀| = #{π : δ(π) ∉ S₀} − #{v ∉ S₀ with two preimages}, and
the last count is Σ_{ij} N_ij (the pair (π₁, π₂) is determined by v). Finally δ(π) ∈ {y(π), y(π) + 1}, so
y(π) ∉ S₀′ implies δ(π) ∉ S₀. ∎ (`kill_*.out` K4: the identity |C₀\S₀| = Σ P_i − Σ N_ij holds exactly at
k = 13, 17, 19, with P_i = #{δ_i ∉ S₀}.)

## 5. Tools

Throughout p is prime, e(t) = e^{2πit}, and for f : ℤ/p → ℂ, f̂(ξ) = p⁻¹ Σ_x f(x)e(−ξx/p), ‖f‖_A = Σ_ξ |f̂(ξ)|
(so f(x) = Σ_ξ f̂(ξ)e(ξx/p)). For functions on (ℤ/p)³, F̂(ξ) = p⁻³ Σ F(v)e(−ξ·v/p). Integers in [0, p) are
identified with residues. λ_p := p⁻¹ Σ_{a=1}^{p−1} 1/sin(πa/p).

**Lemma 5.1.** λ_p ≤ λ̄_p := (2/π)(ln m + 0.5773 + 1/(2m)) + π/(4(6 − π²/4)), m = (p − 1)/2;
π/(4(6 − π²/4)) = 0.22233… *Proof.* By symmetry λ_p = (2/p)Σ_{a=1}^{m} csc(πa/p). For 0 < x ≤ π/2,
sin x ≥ x − x³/6 gives csc x ≤ 1/x + x/(6 − x²) ≤ 1/x + x/(6 − π²/4). So
λ_p ≤ (2/π)H_m + (2/p)(π/(p(6 − π²/4)))·m(m+1)/2, and m(m+1)/2 = (p² − 1)/8 < p²/8. Finally
H_m ≤ ln m + γ + 1/(2m), γ = 0.57721… ∎ (`check.py` §C: λ_p ≤ λ̄_p at p = 7 … 524287; λ̄ − λ ≈ 0.07.)

**Lemma 5.2 (Wiener norms).** (a) ‖fg‖_A ≤ ‖f‖_A‖g‖_A (since f̂g = f̂ ∗ ĝ). (b) ‖·‖_A is unchanged by
translation x ↦ x + c, dilation x ↦ cx (c ≠ 0), and multiplication by e(θx/p), θ ∈ ℤ. (c) For an arithmetic
progression P = {x₀ + ct : 0 ≤ t < ℓ} ⊂ ℤ/p (c ≠ 0, ℓ ≤ p): Σ_{ξ≠0}|1̂_P(ξ)| ≤ λ_p and ‖1_P‖_A ≤ ℓ/p + λ_p.
(d) If w : P → {0, …, W} is monotone in t, then ‖w·1_P‖_A ≤ W(ℓ/p + λ_p).
*Proof.* (c) by (b) reduce to P = [0, ℓ): |1̂_P(ξ)| = |sin(πξℓ/p)|/(p sin(πξ/p)) ≤ 1/(p sin(πξ/p)) for
1 ≤ ξ ≤ p − 1. (d) w1_P = Σ_{j=1}^{W} 1_{P_j} with P_j = {t : w ≥ j} an initial or final segment of P; apply (c). ∎

**Lemma 5.3 (Gauss sums).** For a ∈ 𝔽_p^×, |Σ_{x∈𝔽_p} e((ax² + bx + c)/p)| = √p.
*Proof.* Complete the square (p odd); |Σ_x e(ax²/p)|² = Σ_{z,t} e(a t(t + 2z)/p) = p (only t = 0 survives the
sum over z). ∎

**Lemma 5.4 (the conics).** Let a, a′ ∈ 𝔽_p^× and Q = {(U, V) ∈ 𝔽_p² : a′V² − aU² = 1}.
(i) #Q = p − (aa′/p).
(ii) For (α, β, γ) ∈ 𝔽_p³ \ {0}: |Σ_{(U,V)∈Q} e((αU + βV + γaU²)/p)| ≤ 4√p.

*Proof.* (i) a′V² − aU² = 1 ⟺ x² − DU² = a′ with x = a′V, D = aa′. If D = δ², (x − δU)(x + δU) = a′ has p − 1
solutions; if D is a non-square, x² − DU² is the norm 𝔽_p(√D) → 𝔽_p, which takes each nonzero value p + 1 times.

(ii) **Cited theorem (Weil).** Let f ∈ 𝔽_p(t) be non-constant, with distinct poles P₁, …, P_m ∈ P¹(𝔽̄_p) of
orders d₁, …, d_m, all < p. Then |Σ_{x ∈ P¹(𝔽_p), x ∉ {P_i}} e(f(x)/p)| ≤ (m − 2 + Σ_i d_i)·√p.
(Weil 1948; Bombieri, *On exponential sums in finite fields*, Amer. J. Math. 88 (1966) 71–105; Perel'muter,
Mat. Zametki 5 (1969) 373–380. The hypothesis "f is not of the form g^p − g + c" of the general statement
follows from 1 ≤ d_i < p: at a pole of g of order e, g^p − g has a pole of order pe ≥ p.) The theorem applies
verbatim to any smooth projective curve of genus 0 with an 𝔽_p-point, which is 𝔽_p-isomorphic to P¹
(projection from the point), with pole orders preserved.

Apply it to the closure Q̄ : a′V² − aU² = W² (smooth: diagonal, p odd). Q ≠ ∅ by (i), so Q̄ ≅ P¹ over 𝔽_p. The
points with W = 0 are P_± = (1 : ±ρ : 0), ρ² = a/a′ (two distinct points of Q̄(𝔽̄_p)). The line W = 0 meets Q̄
in these two distinct points, so by Bézout each intersection is transversal and W/U vanishes to order exactly 1
at P_±; hence u = U/W and v = V/W = (V/U)·u (with V/U = ±ρ ≠ 0 at P_±) have simple poles at P_± and no other
poles. Let f = αu + βv + γa u². If γ ≠ 0, f has a pole of order exactly 2 at both P_±: bound (2 − 2 + 4)√p = 4√p,
and the sum over Q̄(𝔽_p) minus poles is exactly the sum over Q. If γ = 0, f = (α + βV/U)·u has a pole of order
1 at P_± unless α ± βρ = 0 there; not at both (that forces α = β = 0). Both poles: bound 2√p, sum = sum over Q.
One pole P (necessarily 𝔽_p-rational, being the unique pole of an 𝔽_p-function): bound 0, and the sum over Q
differs from the sum over Q̄(𝔽_p) \ {P} by at most one term (the other point at infinity, if rational): |sum| ≤ 1.
In every case |sum| ≤ 4√p. ∎ (`check.py` §D: all frequencies at p = 23, 31, sampled at p = 127, 8191, all four
types (a, a′) ∈ {½, −1}²: max |sum|/√p = 3.51, 3.50, 2.97, 2.54; point counts p − (aa′/p) confirmed.)

## 6. The positions whose pre-carry value avoids S₀′

**Lemma 6.1.** For each i, #{r ∈ R : y_i(r) ∈ S₀′} ≤ |R||S₀′|/p + 2λ_p(λ_p + 1/5)√p.

*Proof.* Σ_{r∈R} 1_{S₀′}(y_i(r)) = Σ_η 1̂_{S₀′}(η) Σ_{r∈R} e(ηy_i(r)/p). The term η = 0 is |R||S₀′|/p. For η ≠ 0,
Σ_{r∈R} e(ηy_i(r)/p) = Σ_ν 1̂_R(ν) Σ_{r∈𝔽_p} e((ηy_i(r) + νr)/p), and the inner sum is a Gauss sum with
leading coefficient ηa_i ≠ 0 (Lemma 2.4): modulus √p (Lemma 5.3). So it is ≤ √p‖1_R‖_A ≤ √p(|R|/p + λ_p), and
|R| ≤ p/5. S₀′ is two disjoint intervals: Σ_{η≠0}|1̂_{S₀′}(η)| ≤ 2λ_p (Lemma 5.2(c)). ∎

## 7. The collision counts

Write ζ_i(R) for the values of ζ_i (Lemma 2.3); they are integers in [1, p − 1]. In case A,
ζ₁(R) = [21q + 15, 27q + 1] (step 1), ζ₃(R) = [15q + 15, 21q + 1] (step 1), ζ₂(R) = {12q + 2t : 0 ≤ t < |R|}
(step 2, decreasing in r); in case B, [21q + 18, 27q + 5], [15q + 20, 21q + 7], {12q + 2 + 2t}. Normalised by p
these are [0.7, 0.9], [0.5, 0.7], [0.4, 0.8]: the carry intervals of the outside answer. Put
S* := p − S₀ = {p − x : x ∈ S₀}: case A [10q + 1, 16q − 9] ∪ [18q + 11, 24q + 1], case B [10q + 4, 16q − 5] ∪
[18q + 16, 24q + 7] (normalised [1/3, 8/15] ∪ [3/5, 4/5]).

**Lemma 7.1 (as a count on a conic).** Let Ω_ij ⊂ [0, p)³ be the set of (r, s, y) with r, s ∈ R, 0 ≤ y ≤ p − 2,
y + 1 ∉ S₀, ζ_i(r) ≥ p − y, ζ_j(s) ≤ p − 2 − y, and F_ij = 1_{Ω_ij} on (ℤ/p)³. Then
N_ij ≤ |Ω_ij|(p + 1)/p³ + 4√p Σ_{ξ≠0} |F̂_ij(ξ)|.

*Proof.* Let Q_ij = {(U, V) : a_jV² − a_iU² = 1}. The map (U, V) ↦ (r, s) defined by X_i(r) = U, X_j(s) = V
(X_i of Lemma 2.4, a translate of r) is a bijection Q_ij → {(r, s) ∈ 𝔽_p² : y_j(s) ≡ y_i(r) + 1}; put y = K + a_iU² = y_i(r).
For (r, s) in the image, F_ij(r, s, y) = 1 iff r, s ∈ R, y ≤ p − 2 (so that y_j(s) = y + 1 as integers),
c_i(r) = 1, c_j(s) = 0 and y + 1 ∉ S₀: exactly the conditions of N_ij. So N_ij = Σ_{Q_ij} F_ij(r, s, y) =
Σ_ξ F̂_ij(ξ) Σ_{Q_ij} e((αr + βs + γy)/p). The ξ = 0 term is |Ω_ij|·#Q_ij/p³ ≤ |Ω_ij|(p + 1)/p³ (Lemma 5.4(i)).
For ξ ≠ 0 the phase is αU + βV + γa_iU² + const, so |Σ_{Q_ij}| ≤ 4√p (Lemma 5.4(ii)). ∎

**Lemma 7.2 (the pieces).** Write v = p − 1 − y. Then (r, s, y) ∈ Ω_ij iff v ∈ [1, p − 1] \ S*, ζ_i(r) > v and
ζ_j(s) < v. Let W₁ = [16q − 8, 18q + 10], W₂ = [24q + 2, 27q] (case A) or W₁ = [16q − 4, 18q + 15],
W₂ = [24q + 8, 27q + 4] (case B): the two maximal intervals of [1, p − 1] \ S* on which some ζ lies above v and some
ζ below v. For q ≥ 24:
- on W₁: every ζ₁ > v; v lies in the value ranges of ζ₂ and ζ₃ (so for i = 2, 3 the sets {r : ζ_i(r) > v} and
  {r : ζ_i(r) < v} are, for ζ₃, [v − c₃ + 1, |R| − 1] and [0, v − c₃ − 1] with c₃ = p − E − 3d, and for ζ₂,
  [0, ⌈(p + M − v)/2⌉ − 1] and [⌊(p + M − v)/2⌋ + 1, |R| − 1]);
- on W₂: every ζ₂, ζ₃ < v, and {r : ζ₁(r) > v} = [v − 3h + 1, |R| − 1], {r : ζ₁(r) < v} = [0, v − 3h − 1];
- outside W₁ ∪ W₂ ∪ S*: there is no ζ below v (v ≤ 10q or v ≤ 10q + 3, below min ζ₂) or no ζ above v
  (v ≥ max ζ₁).
In all formulas the upper end is ≥ lower end − 1 and inside [−1, |R| − 1] (no clamping).

Hence F_ij is a sum of indicators of 13 "progression pieces", each of the form
{(r, s, y) : y ∈ P, r ∈ [a(y), a′(y)], s ∈ [c(y), c′(y)]} where P is an interval of y, or one parity class of an
interval, and each of a, a′, c, c′ is constant on P or equal on P to an affine function of y with slope ±1, or
(only for i or j = 2, on one parity class) ±½:
- W₂: (i, j) = (1, 1), (1, 2), (1, 3): 3 pieces;
- W₁: (1, 3), (3, 3): 2 pieces; (1, 2), (2, 2), (2, 3), (3, 2): split by the parity of v: 8 pieces;
- (2, 1), (3, 1): Ω = ∅, N = 0.
Every piece has |P| ≤ p/10.

*Proof.* The equivalences are substitutions (ζ_i(r) ≥ p − y ⟺ ζ_i(r) > v; ζ_j(s) ≤ p − 2 − y ⟺ ζ_j(s) < v;
y + 1 ∉ S₀ ⟺ v ∉ S*). The window statements are linear inequalities in q between the endpoints listed above
(checked in `check.py` §A for q = 24…400, 10⁶, 10¹²; as each side is linear in q, the checks at q = 24 and the
slopes suffice). On a parity class of v (equivalently of y, as p − 1 is even), ⌈(p + M − v)/2⌉ and
⌊(p + M − v)/2⌋ are (p + M − v + const)/2. The piece list: on W₁ the "above" sets are nonempty for i = 1, 2, 3 and the
"below" sets nonempty only for j = 2, 3; on W₂ "above" only for i = 1 and "below" for j = 1, 2, 3. Lengths:
|W₁| = 2q + 19 or 2q + 20, |W₂| = 3q − 1 or 3q − 3, all ≤ p/10. ∎

**Lemma 7.3 (ℓ¹ bound for one piece).** Let G be the indicator of one piece of Lemma 7.2, ι = |P|/p, λ = λ_p.
Then Σ_{ξ≠0}|Ĝ(ξ)| ≤ T(ι) := λ²(λ + ι) + (2/5)λ(λ + ι) + (1/25)(λ + ι)².

*Proof.* For α ∈ 𝔽_p put g_α(y) = Σ_{r=a(y)}^{a′(y)} e(−αr/p) and h_β(y) likewise with [c, c′]. Then
Ĝ(α, β, γ) = p⁻² · (1_P g_α h_β)^(γ) (one-variable transform in y), so Σ_γ |Ĝ(α, β, γ)| = p⁻²‖1_P g_α h_β‖_A.
On P, a(y) ≡ a₀ + εy with ε ∈ {0, ±1, ±2⁻¹} (mod p), and likewise for a′, c, c′; thus for α ≠ 0,
g_α(y) = (e(−αa(y)/p) − e(−α(a′(y) + 1)/p))/(1 − e(−α/p)) is a sum of two characters of y with coefficients of
modulus 1/(2 sin(πα/p)) (valid also when the interval is empty, a′ = a − 1). For α = 0, g₀(y) = a′(y) − a(y) + 1 is
monotone on P (one end is fixed in every piece), with values in [0, |R|], |R| ≤ p/5.
- α, β ≠ 0: 1_P g_α h_β is 4 characters times 1_P, coefficients 1/(4 sin(πα/p) sin(πβ/p)); by Lemma 5.2(b, c),
  ‖·‖_A ≤ (ι + λ)/(sin(πα/p) sin(πβ/p)). Summing, Σ_{α≠0} 1/sin(πα/p) = pλ gives λ²(λ + ι).
- α = 0 ≠ β: ‖1_P g₀ h_β‖_A ≤ (1/sin(πβ/p))‖g₀1_P‖_A ≤ (1/sin(πβ/p))|R|(ι + λ) (Lemma 5.2(d)); summing over β:
  p⁻²·pλ·|R|(ι + λ) ≤ (λ/5)(λ + ι). The same for β = 0 ≠ α.
- α = β = 0, γ ≠ 0: ≤ p⁻²‖g₀1_P‖_A‖h₀1_P‖_A ≤ (1/25)(λ + ι)² (Lemma 5.2(a, d)). ∎

(`check.py` §E: exact transforms of nine random pieces at p = 41, 43, 47 stay below T(ι), by factors 2.8–4.1.)

**Lemma 7.4.** Σ_{i,j} N_ij ≤ (p + 1)/p³ · Σ_{i,j}|Ω_ij| + 52√p·T(0.1).

*Proof.* Lemmas 7.1–7.3, the triangle inequality over the 13 pieces, ι ≤ 1/10, T increasing in ι. ∎

## 8. The main term

**Lemma 8.1.** Σ_{i,j}|Ω_ij| = Σ_{v ∈ [1,p−1] \ S*} A(v)·B(v), A(v) = #{(i, r) ∈ 𝒫 : ζ_i(r) > v},
B(v) = #{(i, r) : ζ_i(r) < v}. For q ≥ 24 this equals

case A: 192q³ + 306q² − 5357q + 5589,  case B: 192q³ + (657/2)q² − (10273/2)q + 4649.

*Proof.* By Lemma 7.2, |Ω_ij| = Σ_{v∉S*} #{r : ζ_i(r) > v}·#{s : ζ_j(s) < v}; sum over i, j. Only v ∈ W₁ ∪ W₂
contribute (Lemma 7.2). Case A: on W₂, A(v) = 27q + 1 − v, B(v) = 2|R| + v − 21q − 15 (|R| = 6q − 13); on W₁,
A(v) = |R| + (21q + 1 − v) + (|R| − ⌊(v − 12q)/2⌋ − 1), B(v) = (v − 15q − 15) + ⌈(v − 12q)/2⌉. Case B: on W₂,
A = 27q + 5 − v, B = 2|R| + v − 21q − 18 (|R| = 6q − 12); on W₁, A = |R| + (21q + 7 − v) +
(|R| − ⌊(v − 12q − 2)/2⌋ − 1), B = (v − 15q − 20) + ⌈(v − 12q − 2)/2⌉. In each window the window ends have
parities independent of q (W₁: 16q − 8, 18q + 10 both even; 16q − 4 even, 18q + 15 odd), so splitting v by parity
each window sum is a sum of polynomials of degree 2 in (v, q) over intervals with ends linear in q: a polynomial of
degree ≤ 3 in q. Four values determine it; `check.py` §B interpolates at q = 40…43 and confirms it against the
direct sum of the definition (all ζ values, all v) at q = 24…69, 150, 273, 777. (On W₂ in case A, for instance,
t = 27q + 1 − v gives Σ_{t=1}^{3q−1} t(18q − 40 − t), with leading term 72q³ = p³/375.) ∎

**Lemma 8.2.** Put M(q) := |S₀| + 3|R| − 3|R||S₀′|/p − (p + 1)Σ_{ij}|Ω_ij|/p³ with |S₀| = 2(E − 7),
|S₀′| = |S₀| + 2. For q ≥ 24, M(q) ≥ (847/1125)p − 34.

*Proof.* 1125p³(M(q) − 847p/1125 + 34) is a polynomial in q with rational coefficients; after q = 24 + x its
coefficients are, case A: 291298531868, 48189699960, 2489382450, 41134500, 0, case B: 103002684923,
25411445880, 1563084675, 28468125, 0 (x⁰ … x⁴), all ≥ 0 (`check.py` §B, exact). ∎

The limit: 192/27000 = 8/1125 (the outside answer's collision integral, whose value 8/1125 is confirmed), and
M(q) − (847/1125)p → −32.65 (A), −33.06 (B) (`main_terms.out`); the constant comes from the 2·7 + 3·11 positions
removed by the clean windows.

## 9. The analytic range

**Theorem 9.1.** If k ≥ 57 and 2ᵏ − 1 is prime, then 4D(n_k) ≥ 3b.

*Proof.* k is prime, hence odd, and q ≥ 24. By Lemmas 4.1, 6.1, 7.4 and 8.2, with λ = λ_p ≤ λ̄_p,
D ≥ M(q) − 6λ(λ + 0.2)√p − 52√p·T(0.1) ≥ (847/1125)p − 34 − Err(k), Err(k) := 6λ̄(λ̄ + 0.2)√p + 52√p·T(0.1)|_{λ=λ̄}.
We need (847/1125)p − 34 − Err ≥ 3(p + 1)/4, i.e. (13/4500)p − 34.75 ≥ Err(k). For 57 ≤ k ≤ 1000 this holds by
direct evaluation (`check.py` §F; ratio margin/Err = 1.27 at k = 57, increasing). For k ≥ 1000: λ̄ ≤ (2/π)(k ln 2 +
0.58) + 0.23 ≤ 0.45k; for λ ≥ 20, T(0.1) ≤ 1.03λ³ and 6λ(λ + 0.2) ≤ 0.31λ³, so Err ≤ 64(0.45k)³2^{k/2}, while the
margin is ≥ 0.0028·2ᵏ; and 0.0028·2^{k/2} ≥ 64(0.45k)³ at k = 1000 with 2^{k/2}/k³ increasing for k ≥ 9. ∎

**Error budget** (λ̄, T = T(0.1); Err_P = 6λ̄(λ̄ + 0.2)√p, Err_N = 52√p·T; margin = (13/4500)p − 34.75):

| k | λ̄ | T(0.1) | Err_P | Err_N | margin | margin/Err | Err_N/p |
|---|---|---|---|---|---|---|---|
| 57 | 25.30 | 1.654·10⁴ | 1.47·10¹² | 3.27·10¹⁴ | 4.16·10¹⁴ | 1.27 | 0.00227 |
| 61 | 27.07 | 2.022·10⁴ | 6.72·10¹² | 1.60·10¹⁵ | 6.66·10¹⁵ | 4.15 | 0.00069 |
| 89 | 39.42 | 6.21·10⁴ | 2.33·10¹⁷ | 8.04·10¹⁹ | 1.79·10²⁴ | 2.2·10⁴ | 1.3·10⁻⁷ |
| 127 | 56.19 | 1.79·10⁵ | 2.48·10²³ | 1.22·10²⁶ | 4.92·10³⁵ | 4.0·10⁹ | 7·10⁻¹³ |

As k grows, Err/p ≍ k³2^{−k/2}. The margin (13/4500)p = 0.00289p is 1.27 times the error at k = 57, and the
fixed −34 of Lemma 8.2 is negligible from k ≈ 20 on. The measured deviations of every N_ij and P_i at k = 13, 17,
19 are 0.003–0.25·√p (`kill_*.out` K5, K6), i.e. the proved constants are pessimistic by about 10³–10⁴.

## 10. The exponents below 57

By Lucas–Lehmer (`check.py` §H) the k ∈ [3, 56] with 2ᵏ − 1 prime are 3, 5, 7, 13, 17, 19, 31.

- **k = 13, 17, 19** (exact big integers, `killtests.py`): n_k ∈ I_b (lengths (3277, 4915), (52429, 78643),
  (209715, 314573)) and D(n_k) = 6152 ≥ 6144, 98670 ≥ 98304, 394647 ≥ 393216 (0.75098 b, 0.75279 b, 0.75273 b).
  At k = 13 the clean-position bound alone gives only 6132 < 6144: k = 13 rests on the full count.
- **k = 31** (`bitmap31.c` on eventeo, 2026-12-14): n_31 ∈ I_b by Lemma 1.1; by Lemma 2.3 (proved for every
  k ≥ 13) the square digits S₀ and the cube digits δ_i(r), r ∈ R, are digits of n², n³; the program marks them
  in a bitmap of 2³¹ bits and counts |S₀ ∪ C₀| = 1,616,808,717 ≥ 1,610,612,736 = 3b/4 (0.752885 b), so
  D(n_31) ≥ 3b/4. It also finds 0 pre-carry repeats (Lemma 3.2) and its incremental recurrences agree with the
  direct formulas at every 2²⁰-th position; at k = 13, 17, 19 it reproduces the Python clean counts
  6132, 98653, 394627 exactly.

## 11. On the outside answers

Correct and confirmed: the root's formulas (8), (12)–(14), (18) of answer 1, with the two −1 corrections of (13);
the limit 847/1125 and the integral 8/1125 (answer 2 corrected 201/8000 to 31/1200 for the full collision integral;
only 8/1125 is used here); the pre-carry injectivity argument. Wrong or loose: (a) answer 3's square bottom digit
"E + 2d − r − 1" is off by one (it is 2d + E − r, Lemma 2.3(ii)); (b) answer 1 §1.1 claims the threshold
"y + z ≥ p" for every string; for the middle string the exact rule is y + z ≥ p − 1 (u = p − 2; answer 1 §2.1
mentions a "unit-digit borrow" but does not draw this consequence; the two rules differ only where
y₂(r) + ζ₂(r) = p, a quadratic congruence in r, so at ≤ 2 positions, and the proof uses the exact rule); (c) answer 1 §2.4's first two head choices (U = b^{3/5}, b^{4/5}, then b^{2/5}, b^{3/5})
are wrong, as the answer itself says, and only (18) is right; (d) answer 3's "O(√p log³ p)" and "k₀ about 80, not below 31" are consistent with what is proved here
(error ≍ √p log³ p, k₀ = 57); its suggestion to split x by parity and sum geometric series is what Lemma 7.3 does; (e) answer 1 §1.1
"for primes p ≡ 7 (mod 8), the limiting coverage is 0.76 − ∫…": right as a limit, but its derivation by
"Weyl's criterion" and "approximating the carry regions by boxes" gives no usable rate (a box staircase costs about
p^{3/4} and would put k₀ in the hundreds); the rate here comes from the exact piece decomposition (Lemmas 7.2–7.3).
