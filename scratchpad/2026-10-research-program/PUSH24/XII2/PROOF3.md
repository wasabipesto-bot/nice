# XII-2, round 3: g = 3 (τ = ±9) and the g = 4 digits outside F(m)

*Corrections 2026-12-15 03:05 UTC, from the second reading `READING-B-M3.md` (proved as stated, no gap; three slips).
Nothing used elsewhere changes. (1) Lemma E′_τ step 3: the line that makes the last term small is added. (2) The proof
of Theorem M3 no longer cites "b = 100,001 ≡ 1 (mod 5)": that base has 3 ∤ m, so G3 is empty there. (3) The measured
count of 66 end-passing G3–G3 pairs (§2) is right: `check3.out` part M reports 68 because it counts the `PAIR` lines
of every `kt3*.out` file, and the pairs at b = 14,164 and b = 14,980 appear in both `kt3_12001_20000.out` and
`kt3_g3_12001_20000.out` (overlapping chunks); 66 are distinct.*

The proof builds on `PROOF.md` (Lemmas 5, N, P, Sq′ = Lemma Sq of `PROOF2.md`; Theorem M) and on [C12] (the reduction
and the computation to b = 100,000). Checks are in `check3.py`, with part letters in brackets and output in
`check3.out`; the enumeration is in `KILLTEST3.md`.

Notation: m = b − 1, L = ⌈b/5⌉. For a digit x, write X = x³ = Pm + τ with |τ| < m/2. Put
F(k) = X·C(k,2) + Xk/m + X/m² and D(k) = ⌊b{F(k)/m}⌋ (Lemma N(i), which holds for every digit), and
ψ(k) = {bF(k)/m}. For a pair of positions k₁ > k₂ put S = k₁ + k₂ and e = k₁ − k₂, and write X̃(S) = τ(S − 1) + 2P.

## 1. Reflection walls for any τ

**Lemma P_τ (pairs).** Suppose e ≡ S (mod 2) and 2m | e·X̃(S). Then F(k₁)/m ≡ F(k₂)/m + τe/m² (mod 1). Put
λ(e) = |τ|e·b/m² and assume λ(e) < 1. The two digits are equal unless ψ(k₂) ∈ [1 − λ(e), 1) (if τ > 0) or
ψ(k₂) ∈ [0, λ(e)) (if τ < 0).

*Proof.* F(k₁) − F(k₂) = X·e(S − 1)/2 + Xe/m. With X = Pm + τ this is
Pm·e(S − 1)/2 + e·X̃/2 + τe/m. The first term is ≡ 0 (mod m), because e(S − 1) is even. The second is ≡ 0 (mod m)
by hypothesis. The floor argument is that of Lemma P. ∎

**Lemma S_τ (sweep identity).** We have ψ(k) ≡ [τC(k+1, 2) + P(k+1)]/m + [P + τ(k+1)]/m² + τ/m³ (mod 1).
For e, e′ ≡ S (mod 2):
ψ((S−e)/2) − ψ((S−e′)/2) ≡ τ[(e² − 4e) − (e′² − 4e′)]/(8m) − (e − e′)X̃/(4m) − τ(e − e′)/(2m²) (mod 1).

*Proof.* {F(k)/m} = {X·B_k/m³} with B_k ≡ b^k (mod m³) (Lemma N(i)), so {bF(k)/m} = {F(k+1)/m}. Expand with
X = Pm + τ to get the first formula. Then put κ = (S − e)/2 + 1: τC(κ, 2) + Pκ = τ(e² − 4e)/8 − eX̃/4 + const(S),
and τκ/m² = −τe/(2m²) + const. ∎

**Lemma E′_τ (one wall, fixed separations).** Let S be a wall with data (e₀, s): s even, e₀ ≤ s, e₀ ≡ S (mod 2),
2m | e₀X̃(S) and 4m | sX̃(S). Put s′ = s·⌈16/s⌉ and E = e₀ + s′. If 3s′² ≤ 4m/|τ| and m ≥ 50, then the cube digits
at (S ± e)/2 coincide for e = e₀ or for e = E.

*Proof.*
1. 4m | s′X̃ and E ≡ e₀ (mod 2), so 2m | E·X̃. By Lemma S_τ the middle term is an integer, hence
   ψ(k₂(E)) − ψ(k₂(e₀)) ≡ Θ := τG/(8m) − τs′/(2m²), with G = s′(2e₀ + s′ − 4).
2. **No wrap.** G ≤ s′(3s′ − 4) < 3s′² ≤ 4m/|τ|, so |τ|G/(8m) < 1/2 and ‖Θ‖ = |Θ|.
3. **Large enough.** |Θ| ≥ λ(E) ⇔ G/8 − s′/(2m) ≥ E(1 + 1/m). Since s′ ≥ 16 and e₀ ≥ 1,
   G/8 − (e₀ + s′)(1 + 1/m) − s′/(2m) ≥ s′(s′ − 12)/8 + e₀(s′/4 − 1) − (e₀ + 2s′)/m > 0
   (the last term is small: e₀ ≤ s′ and 3s′² ≤ 4m/|τ| ≤ 4m give 3s′/m ≤ 3√(4/(3m)) < 0.5 for m ≥ 50).
4. If neither pair collided, Lemma P_τ would put both ψ values in the same window of length λ(E) (windows are
   nested), so ‖Θ‖ < λ(E). This contradicts step 3. ∎

**Lemma W_τ (runs).** Suppose the walls carrying data (e₀(S), s) with a common s contain a full residue class mod
σ, and the hypotheses of E′_τ hold. Put Ē = max e₀ + s′. Then every set of consecutive positions with distinct cube
digits has at most σ/2 + Ē elements. So J(x) ≤ σ/2 + Ē and K(x) ≤ σ/2 + Ē + 6.

*Proof.* As in Lemma W: an interval of length ≥ (σ + 1)/2 + Ē contains [(S − Ē)/2, (S + Ē)/2] for some wall S. ∎

[W: the ψ formula; the wall conditions; the sweep identity; (★′); and actual collisions, on G3 table walls and on
numerically found walls of G4′ digits for every τ ∈ {±8, …, ±32}. R: true J and K against the bounds.]

## 2. The family G3 (g = 3, τ = ±9)

**Definition.** Let 3 ∥ m and M = m/3 (so 3 ∤ M). Then
G3(m) = {x = 3r : 0 < r < M, 3r³ ≡ t (mod M), t = ±1}.
For such x, x³ = Pm + 9t with P = 3P′ and P′ = (3r³ − t)/M, and gcd(x², m) = 3. Conversely, gcd(x², m) = 3 and
x³ ≡ ±9 (mod m) give exactly this set; the condition 3 | P is automatic.

**Lemma G3W (wall table).** Write M = 2^f M′ with M′ odd, let d be an odd divisor of M′ (d = 1 allowed), and put
X = 3t(S − 1) + 2P′. Then X̃ = 3X, and 2m | eX̃ ⇔ 2M | eX.
(a) If f = 0: every S with X ≡ 0 (mod M/d) is a wall, with e₀ = d (S odd) or 2d (S even) and s = 4d. These S form
    one class mod σ = M/d.
(b) If f ≥ 1: every even S with X ≡ 0 (mod M′/d) is a wall, with e₀ = 2^{f+1}d and s = 2^{f+2}d. These S form one
    class mod σ = 2M′/d.

*Proof.* 3t is invertible mod M, so X ≡ 0 (mod M/d) is one class of S.
- (a) For S odd, X is even, and an even multiple of the odd number M/d is ≡ 0 (mod 2M/d); so 2M | dX. For S even,
  2M | 2dX. In both cases 4M | 4dX.
- (b) For S even, X is odd, and 2M | 2^{f+1}dX ⇔ M′/d | X. Likewise 4M | 2^{f+2}dX.
- e₀ ≡ S (mod 2) and e₀ ≤ s hold in every case. ∎ [`t3_walls.py`: 15,288 walls, 0 failures.]

**Consequences (Lemma W3).** In E′_τ we have 4m/|τ| = 4M/3, so the condition reads 9s′² ≤ 4M. Then:
- f = 0: J, K − 6 ≤ M/(2d) + 2d + s′.
- f ≥ 1: J, K − 6 ≤ M/(2^f d) + 2^{f+1}d + s′.

**Lemma T3 (transverse walls).** Let D be an odd prime with D ∥ M, and H = M/D. Use the chain of walls
S_i = S₀ + 2iH with a fixed separation e₀ ∈ {D, 2D}. If f = 0, the S₀ come from (a) with d = D. If f ≥ 1, use the
odd S with X ≡ 0 (mod 2H); these satisfy 2M | DX. Then for k_i = (S_i − e₀)/2,
ψ(k_{i+2}) − 2ψ(k_{i+1}) + ψ(k_i) ≡ 3tH/D (mod 1),
which has exact denominator D. Let w = λ(2D) = 18D(m + 1)/m², and suppose 4w < 1. Let N = ⌊(⌈0.29M⌉ − 1 − 2D)/H⌋
and n = ⌊(N − 1)/2⌋, and suppose n ≥ 1 and n²/D ≥ 2w; call this condition **T3(D, M)**. Then every ⌈0.29M⌉
consecutive positions contain a cube collision.

*Proof.* q-equality holds at every wall of the chain (G3W). The ψ(k_i) are values of a quadratic with leading
coefficient τ/(2m) = 3t/(2M), so their second difference at step h = H is τh²/m = 3tH/D. Since gcd(3H, D) = 1, this
has denominator exactly D. The rest is Lemma T's argument, with window w and pair count N. ∎
[T: the identity and the walls; windows of 0.29M.]

**Lemma Q3 (square factors).** Let D ≥ 37 be a prime with D² | M. Then cube-distinct runs are shorter than 8M/D.

*Proof.* Choose i₀ with D | 3t(2i₀ − 1) + 2P′. For k = i₀ + 2jM/D,
q(k) − q(i₀) = (jM/D)·[3t(2i₀ − 1) + 2P′] + 6tj²M·(M/D²) ≡ 0 (mod M), where q(k) = 3tC(k,2) + P′k. So
F(k) ≡ 3q(i₀) + W(k) (mod m), with W(k) = (P′ + 3tk)/M + t/M². Over four consecutive such k, W moves by
18/D < 1/2. Hence at most three digits occur (as in Lemma Q), and there is a collision. ∎ [Q]

**Theorem M3.** Let n = [a]^u [c]^v be nice with a ≠ c ∈ G3(m). Then b > 100,001 and M = m/3 lies in the
explicit set 𝓔₃ of M ≥ 33,334 (3 ∤ M) for which none of the following holds (each of these gives K(a) + J(c) < L):
1. **Walls (W3).** For some odd prime d | M′, or d = 1 with f ≥ 2, the step s′ (from s = 2^{f+2}d) satisfies
   9s′² ≤ 4M and 2R + 6 < (3M + 1)/5, where R is the W3 bound.
2. **Transverse.** Some prime D ∥ M′ satisfies T3(D, M); then 0.58M + 6 < (3M + 1)/5.
3. **Square factors.** Some prime D ≥ 37 has D² | M and 2(8M/D + 1) + 6 < (3M + 1)/5.

*Proof.* [C12] covers b ≤ 100,000; for b = 100,001, m = 100,000 has 3 ∤ m, so G3(m) is empty (the first base above
100,000 with 3 ∥ m is 100,003, M = 33,334). Both digits have the same M, and each item bounds
both runs (in item 3 the bound applies to each digit). ∎

**Shape of 𝓔₃ (computed exactly, `check3.py` M).** For 33,334 ≤ M < 400,000 with 3 ∤ M:
- M ∈ {P, 2P} with P prime: for these none of items 1–3 applies (H = 1 or 2 for T3; no small odd factor);
- plus a thin set, listed in check3.out. Its elements are M = 2^f·Q with 2^f large and Q composed of primes ≤ 31,
  and M = 2·29³, 2·31³.

**Where family (i) stops.** For M ∈ {P, 2P} each run is bounded only by about M/2 = m/6, and two such runs can reach
L = m/5. A proof needs a cross-end collision, as Theorem M2 does for M = 2P.
- The analogue of M2's plane covering **does not transfer**. The square slopes are 9r²·(…) with
  r = r₀·(cube root of 1) and 3r₀³ ≡ t, so the ratio of two slopes is an Eisenstein number, but each slope carries the
  factor 9r₀² ≡ 3t/r₀. The ring is ℤ[ω, ∛3] (degree 6).
- In Cov3, the plane normal's z-coefficient becomes γ/(9r₀²), which is not small. The z-coordinate, which the floor
  condition needs, is (3t/r₀)·(Eisenstein)·j.
- A 2-dimensional lattice {(j, z) : r₀z ≡ (unit)·j (mod P)} has shortest vector ≥ (P/4)^{1/3}, since a shorter one
  forces P | 3j³ ∓ z³. Its covering error is therefore only ≈ P^{−1/3}, not P^{−1/2}, and the box/plane inequalities
  of M2 would need P ≳ 10⁹. I did not carry this out.

**Measured (KILLTEST3, every base with 3 ∥ m to 60,000):** 66 end-passing G3–G3 pairs, the largest at b = 57,262.
- Their M: 49 have M = P, 15 have M = 2P, plus M = 44 and M = 256 (small bases).
- All 66 lie in 𝓔₃, as Theorem M3 predicts (check3 M), including those below 33,334.
- 10 words pass the digit sum; none is nice.

## 3. The family G4′ (g = 4 outside F(m))

**Definition.** Let 4 | m. Then G4′(m) is the set of x with gcd(x², m) = 4, x³ ≡ τ (mod m),
τ ∈ {±8, ±16, ±24, ±32}, and x ∉ F(m).

**Proposition G4′-5 (every base).** Any two-run word with both digits in G4′(m) ∪ F(m), not both in F(m), is
nice only if v₂(m) is odd and ≥ 3.
*Proof.* All such digits are even (gcd(x², m) = 4 ⇒ 2 | x), so Lemma 5 of `PROOF.md` applies. ∎

**Lemma H (the rational-offset digits m/2 ± 2).** Let 8 | m, write M = m/4 = 2^f Q with Q odd, f ≥ 1, and let
x = m/2 + 2σ with σ = ±1, so that r = M + σ.
(a) x³ = Pm + 8σ with P = 2M² + 6σM + 6. So x ∈ G4′(m): P ≡ 2 (mod 4) for f = 1, and P ≢ 0 (mod 4) in general.
(b) Digit n after the point of (x/m)² is M + 2σ + 4(n − 1), for 1 ≤ n < (3M − 2)/4.
(c) The even S with Q | X̃(S) form one class mod 2M/2^f. Each is a wall with e₀ = 2^{f+1} and s = 2^{f+2}. If
    3s′² ≤ 2M (s′ = s⌈16/s⌉), then J(x), K(x) − 6 ≤ M/2^f + 2^{f+1} + s′.
(d) **(high m/2 + 2σ, low m − 2) is never nice** when f = 1 (v₂(m) = 3) and M ≥ 526.

*Proof.*
(a) 8(M + σ)³ = 8M³ + 24σM² + 24M + 8σ = 4M(2M² + 6σM + 6) + 8σ.
(b) (x/m)² = (1/2 + 2σ/m)² = M/m + 2σ/m + 4/m², since 1/4 = M/m. That equals
    Σ_{n≥1} (M + 2σ + 4(n − 1)) b^{−n}. The tail after digit n is c/m + 4b/m² with c = M + 2σ + 4n; it is < 1 for
    n < (3M − 2)/4, and the coefficients are < b there.
(c) X̃ = 8σ(S − 1) + 4M² + 12σM + 12 = 4[2σS + 3 − 2σ + M(M + 3σ)].
    - For S even the bracket is odd, so v₂(X̃) = 2.
    - So 2m = 8M | e₀X̃ ⇔ 2^{f+1} | e₀ and Q | X̃, and 4m | sX̃ ⇔ 2^{f+2} | s and Q | X̃.
    - Q | X̃ is one class of S mod Q (8σ is invertible mod Q). Its even members form one class mod 2Q = 2M/2^f.
    - Then apply Lemma W_τ with |τ| = 8, where 4m/|τ| = 2M.
(d) With f = 1, M ≡ 2 (mod 4), so the forced high square digit n = 1, namely M + 2σ, is ≡ 0 (mod 4).
    - By XII Theorem A, the low square digits of m − 2 are 4k + 8 for 1 ≤ k ≤ v − 1. The value M + 2σ is among them
      iff 1 ≤ (M + 2σ − 8)/4 ≤ v − 1, which holds if v ≥ (M + 2)/4.
    - By (c) (s = 8, s′ = 16, valid for M ≥ 384), u ≤ K(x) ≤ M/2 + 26. So v = L − u ≥ (4M + 1)/5 − M/2 − 26
      ≥ (M + 2)/4 for M ≥ 526.
    - If u ≤ 3 the digit is not forced, but then v ≥ L − 3 > J(m − 2), which is impossible (Theorem M's bound).
    - So the same value occurs as a forced high digit and as a low digit of n². ∎
[H: (a), (b) by long division to 0.6M; the walls and their spacing; J and K against (c) (4,692 digits); the
collision range on all 5,459 end-passing words (high m/2 − 2, low m − 2) with v₂(m) = 3.]

**Proposition G4′-H.** In every base, no nice word has {a, c} = {m − 2, m/2 ± 2} in the orientation
(a = m/2 ± 2, c = m − 2). The cases are:
- v₂(m) even: Lemma 5.
- v₂(m) = 3: Lemma H(d) for M ≥ 526; [C12] below.
- v₂(m) ≥ 5: if s′ ≤ √(2M/3) (s = 2^{v₂(M)+2}, s′ = s⌈16/s⌉), Lemma H(c) bounds the run of m/2 ± 2 by
  M/8 + 3s′/2 + 6. Theorem M's D = 2 walls (p odd for m − 2, v₂(M) ≥ 3) bound the run of m − 2 by M/4 + √M + 15.
  For M ≥ 25,000 the sum is < L. **Otherwise not proved** (a thin set with 2^f ≳ √M).
For the other orientation (a = m − 2 high, c = m/2 ± 2 low) the low square of m/2 ± 2 is 3M + 4k + 2σ + … ≥ 3M,
disjoint from m − 2's high class-0 digits, and I have no collision. **Not proved.** Measured (recount after the check): end-passing pairs of
that orientation exist only at small bases. With m/2 ± 2 ∈ G4′ there are 43 (9 with v₂(m) = 3), the largest at
b = 1,253, and none from there to 30,000. `kt3.py` skips F–F pairs, so pairs where m/2 ± 2 ∈ F(m) are not in this
count; the independent check found 75 in all. All lie inside [C12]'s range, and no proof uses this sentence. [v1 said
"none to 30,000".]

**Where family (ii) stops.** Lemmas P_τ, S_τ, E′_τ and W_τ hold for every G4′ digit [W]. A general wall table for
G4′ is not derived. The measured surviving pairs (KILLTEST3) above b = 3,000 are all mixed pairs with F's m − 2:
- (high m/2 − 2, low m − 2): closed by Lemma H;
- pairs of m − 2 with τ = ±24 digits (4 | P) when v₂(m) = 3: **open**. Here r³ ≡ ±3, so the ring is again
  ℤ[ω, ∛3], and neither a closed-form wall table nor a covering lemma is available;
- a few pairs of m/2 − 2 with an ω-digit of F: open.

## 4. Mixed pairs

- **G4′–F:** Proposition G4′-5 (v₂(m) odd ≥ 3). Nothing more is proved.
- **G3–F** (12 | m, 9 ∤ m): not proved. Both families' wall lemmas apply, each with its own M (M₃ = m/3, M₄ = m/4).
  - If m has an odd prime factor d ≥ 5 small enough for both step conditions, the runs are at most m/(8d) + m/(6d)
    + O(√m) < m/5, so the pair is dead.
  - This is not written as a lemma here, because the two step conditions differ (s = 4d·2^{v₂(M₃)} for G3); it is
    a direct extension.
- **G3–G4′:** not attempted.

## 5. Lemma table

| lemma | statement | status |
|---|---|---|
| P_τ, S_τ, E′_τ, W_τ | reflection walls for any τ, fixed-separation sweep, run ≤ σ/2 + Ē | **proved here** |
| G3W | G3 wall classes (M odd: mod M/d; M even: even S mod 2M′/d) | **proved here** |
| W3 | G3 run bounds | **proved here** |
| T3 | transverse walls for G3 (second difference 3tH/D) | **proved here** |
| Q3 | G3 square factors D ≥ 37 | **proved here** |
| Theorem M3 | G3–G3 nice ⇒ M ∈ 𝓔₃ (≈ M ∈ {P, 2P} plus a thin 2-power set) | **proved here** (given [C12]) |
| G3 cross-end (M ∈ {P, 2P}) | — | **not proved**: the plane covering needs ℤ[ω, ∛3]; only a P^{−1/3} covering is available |
| G4′-5 | G4′ ∪ F pairs need v₂(m) odd ≥ 3 | **proved here** (Lemma 5) |
| H (m/2 ± 2) | runs ≤ M/2^f + O(2^f); (high m/2 ± 2, low m − 2) collides for v₂(m) = 3, M ≥ 526 | **proved here** |
| G4′ wall tables (general), τ = ±24 pairs with m − 2, (high m − 2, low m/2 ± 2) | — | **not attempted / open** |
| mixed G3–F | — | **not proved** (sketch in §4) |
