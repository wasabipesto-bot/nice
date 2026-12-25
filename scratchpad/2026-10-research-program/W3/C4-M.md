# C4-M: the open statement (M), rectangles that contain a carry

Brief: `W3/BRIEF-C4M.md`. Files: `W3/c4m/`. Cited, frozen: `W3/C4-QW.md` = [QW], `W3/C4-QX.md` = [QX], their referee
reports, EXPERIMENTS.md C4.5–C4.7. Labels [P] proved here in full, [C] computed, [J] judgement, [L] read elsewhere.
**Nothing here is a proof or a refutation of conjecture 4, and (M) is NOT proved here.**

## State and next step

- (2026-12-25 02:21 UTC) Report created. Read: the brief (whole), `TOOLS/IVORY-RULES.md` (whole), the Rules section of
  `W3/BRIEF-C4QT.md` (in part: that section), EXPERIMENTS.md C4.7 and C4.6 (whole), C4.5 (in part: its head and the
  entries for reports 1–4), [QW] and [QX] (whole, with the director's notes), both referee reports (whole), `W3/C4-Q.md`
  §1 (in part: §1 only), `W3/c4qw/rectw.c` and `W3/c4qw-ref/wstar.c` (whole), `W3/c4qx/runA.final.out` (in part: the
  b = 24–26 rows), `W3/c4qw/runD.out` (in part: its first rows; its carry maxima were extracted by a script).
- (02:27 UTC) Loose end settled [C] (§2): the 326 × 2 rectangle at b = 26 has NO carry.
- (02:28 UTC) Own exact carry search `c4m/cm.c` agrees with [QW]'s runD carry maxima at 119 parameter sets; runV, runP
  started on the M4.
- (02:40 UTC) runP finished: pinned b = 26, largest rectangle with a carry 78 = 26 × 3 (§3).
- (02:50 UTC) runV and the tests of §4 (runT, runT2) finished; runT3 (tests of Theorem G0 and of Lemma AB at e ≥ 1)
  started. Report written in full.
- (02:53 UTC) runT3 finished (0 failures; §4 Tests). Nothing of mine runs on the M4 or on ivory.
- (02:58 UTC) Added Proposition LT and Theorem S0+ (the reduction to carry blocks), tested (runT4, 0 failures); the
  missing statement sharpened to (M0-cc) (§5). Nothing of mine runs. Handed back.
- **Next step (for the director):** a referee for §4 (Lemma 0, Lemma LY, Corollary LY0, Lemma AF, Theorem G0, Theorem
  S0, Lemma AB, Corollaries C0, C0′, Proposition LT, Theorem S0+). The open statement at e = 0 is (M0-cc) of §5; e = 1
  is untouched by the new tools.

## Running processes

None (02:58 UTC): runV (33311), runP (33312), runT (33756), runT2 (34066), runT3 (34356), runT4 (34535) ended with their markers; runQ
(34241) ended without its marker (slip 2). Nothing on ivory.

## 0. Result in short

1. **[C] The loose end.** The 326 × 2 rectangle at pinned b = 26, Y = {0, 338}, recomputed from the pinned definitions,
   contains NO carry: in each column all 326 prefixes have the same cube mod b^(L+s) (one (C\*)-class, m = 1). It is a
   (C\*) rectangle that is not a (C) rectangle (the program's column said "non-(C) pair"), so Theorem T\* covers it and
   it does nothing to the constant 4.1 of (J2). The largest rectangle WITH a carry at pinned b = 26 is 78 = 26 × 3
   (exact): 0.039·b^(s+e/3), 0.59·b^((s+e)/2).
2. **[C] Classification (exact searches, new ranges included: virtual s = 3).** Every largest carry rectangle in the
   runs has |X||Y| ≤ 4.03·b^((s+e)/2) (3.34 for b ≥ 6), also at s = 3 (e = 0, b ≤ 10; e = 1, b ≤ 7) and at pinned
   b ≤ 26. At e = 0 every rectangle of the top lists (427) is "pure carry": each (C\*)-class is a single prefix.
3. **[P] New tools, all for every (W\*) rectangle (carry or not):**
   - **Lemma LY** (three prefixes, any e): the second difference of the lifts along any three prefixes is
     B·z′ with z′ ≡ BQS + 3Qy (mod U), |z′| < P·b^e (P, Q, S from the three prefixes).
   - **Corollary LY0** (e = 0): this pins Y exactly: |Y| ≤ g(2⌊(P − 1)/g⌋ + 1) ≤ 2(P − 1) + g, g = gcd(3Q, b^s).
     For a 3-term progression of step h in X: |Y| ≤ max(3, gcd(6h², b^s)).
   - **Theorem G0** (e = 0): |X||Y| < 12·b^s + |X|·g for a short consecutive triple of X. So (T′_W\*), hence (M), holds
     at e = 0 with constant 12 + μ for every rectangle with g ≤ μ·b^s/|X| (a gcd condition on X alone).
   - **Theorem S0** (e = 0): prefixes closer than |Y|/6 lie in "blocks" on which every column lift is affine; there are
     fewer than 1 + 6b^s/|Y| blocks, and |X||Y| < 6b^s + |Y|(1 + Σ_j(|X_j| − 1)).
   - **Lemma AB** (any e) and **Corollary C0** (e = 0): on an affine set of content M the slope is ≡ 3My² (mod b^s);
     at e = 0, for two prefixes with equal windows, the column has a carry iff b^s ∤ 3(x − x′)y². So at e = 0 a (W\*)
     rectangle is (C\*) iff b^s | 3My² for every y ∈ Y (M = gcd of the differences of X), and its (C\*)-classes are
     the classes of X modulo b^s/gcd(b^s, 3·gcd(Y)²).
   - **Proposition LT** (e = 0, a local Theorem T\*): a carry-free rectangle with |X| ≥ 2 has |Y| ≤ 3^(2/3)·M(X) + 1.
   - **Theorem S0+** (e = 0): |X||Y| < 17.1·b^s + Σ_j (|X_j| − 1)·|Y_j^c| over the blocks with ≥ 3 prefixes, Y_j^c the
     columns in which block j contains a carry. Everything else (blocks of 1 or 2 prefixes, carry-free columns) is
     bounded.
4. **Where I stop.** (M) at e = 0 follows from **(M0-cc)**: Σ_j (|X_j| − 1)·|Y_j^c| ≤ C·b^s, a statement about carry
   columns of blocks of ≥ 3 prefixes lying within |Y|/6 of each other; it would follow from |Y_j^c| ≤ C·M_j per block
   (in the data |Y^c| ≤ 0.5·M on every 3-term progression; no such block occurs in the exact ranges at all). The coarser
   form (M0-blk), |Y|·Σ_j(|X_j| − 1) ≤ C·b^s, is equivalent to (M) at e = 0 up to constants; its per-block form is false
   (two prefixes at distance 1 share about 0.3·b^(s/2) windows). At e = 1 nothing new is proved: Lemma LY holds but its
   count is not exact, because y < B covers only 1/b of the residues mod U.

## 1. Definitions and the lift (from the pinned definitions; [QW] §1)

(b, s, e) pinned (L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋, e = L − 2s) or virtual (any b ≥ 2, s ≥ 1, e ≥ 0, L = 2s + e). B = b^s,
U = b^(s+e), N = B·U = b^L. Valid prefixes U/b ≤ x < U, suffixes 0 ≤ y < B, n = xB + y, window w(x, y) = ⌊n³/b^L⌋ mod B,
T(x, y) = (n³ − y³)/B = B²x³ + 3Bx²y + 3xy². (W\*) on X × Y: for each y ∈ Y the window is the same for all x ∈ X.
A carry: x, x′ ∈ X, y ∈ Y with equal windows and T(x, y) ≢ T(x′, y) (mod N). (C\*): no carry. Content of a set X of
integers (|X| ≥ 2): M(X) = gcd{x − x′}.

**Lemma 0 (the lift) [P].** Let Z(x, y) = n³ mod BN. Then w(x, y) = ⌊Z/N⌋, H_y(x) := (Z − y³)/B is an integer,
H_y(x) ≡ T(x, y) (mod N), and if w(x, y) = v then H_y(x) ∈ I_{y,v} = [(vN − y³)/B, ((v + 1)N − y³)/B), a half-open
interval of length U. Hence on a (W\*) rectangle, for each y all H_y(x), x ∈ X, lie in one interval I_y of length U;
and (as U < N) H_y(x) = H_y(x′) iff T(x, y) ≡ T(x′, y) (mod N), i.e. "carry in column y" = "H_y not constant on X".
*Proof.* ⌊n³/N⌋ mod B = ⌊(n³ mod BN)/N⌋. n³ = y³ + BT, so Z − y³ ≡ BT (mod BN): B | Z − y³ and H_y = T + N·j for an
integer j. vN ≤ Z < (v + 1)N gives the interval. Two integers in an interval of length U < N are congruent mod N iff
equal. ∎ (This is the content of [QW] §1 and Lemma A, written as a lift.)

## 2. The loose end [C]

`c4m/loose.py` (own, from the pinned definitions; output `c4m/loose.out`, run on the M4): pinned b = 26, L = 5, s = 2,
e = 1, B = 676, U = 17576. The class of x = 697 under the windows at Y = {0, 338} has exactly 326 prefixes (697, 713, 801,
817, 905, …, windows (130, 503)); the closure (every y < B with a constant window on it) is exactly {0, 338}; so the
rectangle is the 326 × 2 of `W3/c4qx/runA.final.out`. In BOTH columns the 326 cubes mod b^(L+s) are all equal
(maximal |T(x, y) − T(x₀, y) mod N| = 0): **no carry**, one (C\*)-class (m = 1); (C) fails in both columns. So it is a
translated-congruence rectangle, covered by Theorem T\* (ratio 0.326 < 18.72), and (J2) is not affected:
652/26^(3/2) = 4.92 concerns a rectangle without a carry. The best rectangle with a carry at b = 26 is in §3.

## 3. Data [C]

**Program.** `c4m/cm.c` (C, exact 128-bit arithmetic, my own): tabulates every window and every cube mod b^(L+s);
depth-first search over Y with the window classes and the closure (every maximal (W\*) rectangle with |X| ≥ 2 is a node
rectangle); a node is recorded if both sides are ≥ 2 and some column of the closure has two different cubes on the class
(a carry; a carry is inherited by every larger rectangle, so the largest carry rectangles are node rectangles). Children
are pruned only when |class|·B cannot reach the current top list, so the top list (ties at its threshold aside) is exact.
For each recorded rectangle: m (number of (C\*)-classes), number of carry columns, gcds, the lifts' range.
**Check:** the largest carry product equals [QW]'s runD value (rectw with the non-(C\*) criterion) at all 119 parameter
sets compared ((1, 0) b ≤ 80, (1, 1) b ≤ 30, (2, 0) b ≤ 16, (2, 1) b ≤ 9): `c4m/check.sh`, `c4m/check.out`, 0 mismatches.

**Runs** (`c4m/runV.out`, summary `c4m/runV.summary`; exhaustive per parameter set): (s, e) = (1, 0) at 39 bases from 5
to 300 (40 run; b = 6 has no carry rectangle with both sides ≥ 2); (1, 1) b = 5 … 40 and 45 … 80 (selected); (2, 0) b = 5 … 30; (2, 1) b = 5 … 14; **(3, 0) b = 4 … 10 and (3, 1)
b = 4 … 7 (new: s = 3)**; pinned b = 7 … 25; and pinned b = 26 alone (`c4m/runP.out`). Ratios r₁ = |X||Y|/b^(s+e/3),
r₂ = |X||Y|/b^((s+e)/2) of the largest carry rectangle:

| (s, e) | bases | max r₁ | max r₂ | top-list rectangles with a (C\*)-class of ≥ 2 prefixes |
|---|---|---|---|---|
| (1, 0) | 39 | 1.80 (b = 5) | 4.03 (b = 5) | 0 of 229 |
| (1, 1) | 46 | 0.94 (b = 5) | 2.14 (b = 14) | 9 of 276 |
| (2, 0) | 26 | 0.48 (b = 5) | 3.33 (b = 27) | 0 of 156 |
| (2, 1) | 14 | 0.37 (b = 6) | 1.63 (b = 6, 24) | 0 of 84 |
| (3, 0) | 7 | 0.22 (b = 6) | 3.33 (b = 9: 9 × 10) | 0 of 42 |
| (3, 1) | 4 | 0.18 (b = 4) | 1.67 (b = 6) | 0 of 24 |

Pinned rows (largest carry rectangle, r₁): b = 7: 4 × 2, 1.14; 9: 2 × 5, 1.11; 12: 4 × 3, 0.44; 14: 10 × 3, 0.89;
17: 2 × 11, 0.076; 18: 12 × 4, 0.15; 21: 2 × 15, 0.068; 22: 21 × 3, 0.047; 24: 96 × 2, 0.12; 25: 67 × 2, 0.073;
**26: 26 × 3 (Y = {0, 225, 226}, m = 26), 0.039, r₂ = 0.59** (the rest in `runV.summary`).

**Classification.** (a) The law |X||Y| ≍ b^((s+e)/2) of (J2) holds in every new range (s = 3 included), with the same
constant (≤ 3.34 for b ≥ 6). (b) At e = 0 the largest carry rectangles are pure carry: every prefix is its own
(C\*)-class (427 of 427 in the top lists); at e = 1, 9 of 384 have a class of ≥ 2 prefixes (all at s = 1). Corollary C0′
(§4) explains why at e = 0: two prefixes are in one (C\*)-class iff their difference is ≡ 0 mod b^s/gcd(b^s, 3·gcd(Y)²),
a large modulus whenever a suffix of Y has small common factor with b. (c) Two shapes: |X| = 2 with Y up to 21 suffixes, or a small Y (2 to 11 suffixes) with up to 96 prefixes, each its
own class (e.g. pinned b = 24: 96 × 2). (d) Every
maximal (W\*) rectangle at e = 0 in the ranges of `c4m/s0test.py` (s = 1, b ≤ 40; s = 2, b ≤ 8; s = 3, b ≤ 4) has all
consecutive prefix gaps > |Y|/6, i.e. no block of Theorem S0 has two elements there (so |X||Y| < 6b^s + |Y| for all of
them). (e) `c4m/pairs.py` (`runQ.out`), e = 0: two prefixes at distance 1 share the window at up to 0.30–0.43·b^(s/2)
suffixes ((2, 0) b = 15 … 45, (3, 0) b = 7 … 15; e.g. 18 at (15, 3)); so close pairs with many suffixes exist.

## 4. Proofs [P]

Notation for three prefixes x₁ < x₂ < x₃: h = gcd(x₂ − x₁, x₃ − x₂), α = (x₂ − x₁)/h, β = (x₃ − x₂)/h (coprime),
P = α + β, Q = h²αβ(α + β), S = x₁ + x₂ + x₃, weights c = (β, −P, α).

**Identity.** For any f: βf(x₁) − Pf(x₂) + αf(x₃) = h⁻¹(x₂ − x₁)(x₃ − x₂)(x₃ − x₁)·f[x₁, x₂, x₃] (second divided
difference), and f[x₁, x₂, x₃] = 0, 0, 1, x₁ + x₂ + x₃ for f = 1, x, x², x³. So Σcᵢ = Σcᵢxᵢ = 0, Σcᵢxᵢ² = Q,
Σcᵢxᵢ³ = QS. (Check at (0, 1, 2): 0 − 2 + 4 = 2 = Q; 0 − 2 + 8 = 6 = Q·3.)

**Lemma LY [P].** Any (b, s, e). Let X × Y have (W\*), x₁ < x₂ < x₃ in X. For every y ∈ Y,
z := βH_y(x₁) − PH_y(x₂) + αH_y(x₃) = B·z′ with z′ an integer, |z′| < P·b^e, z′ ≡ BQS + 3Qy (mod U).
*Proof.* By the identity, Σcᵢ T(xᵢ, y) = B²·QS + 3By·Q + 3y²·0 = B(BQS + 3Qy). By Lemma 0, z ≡ B(BQS + 3Qy) (mod N),
and since B | N, B | z; write z = Bz′, then z′ ≡ BQS + 3Qy (mod N/B = U). Size: z = β(H₁ − H₂) + α(H₃ − H₂) with all
Hᵢ in one interval of length U (Lemma 0), so |z| < (α + β)U and |z′| < P·U/B = P·b^e. ∎

**Corollary LY0 (e = 0) [P].** Let e = 0 and g = gcd(3Q, B). Then
Y ⊆ Ω := {y ∈ [0, B) : 3Qy ≡ v (mod B) for some integer v with |v| < P and g | v}, and
|Y| ≤ |Ω| ≤ g·(2⌊(P − 1)/g⌋ + 1) ≤ 2(P − 1) + g. [Note 2026-12-25 03:19 UTC: "=" repaired to "≤" after the referee (`W3/C4-M-REFEREE.md`, defect 1): equality fails when 2P − 1 > b^s, e.g. b = 7, s = 1, prefixes 1, 2, 6.] For a 3-term progression x, x + h, x + 2h in X: |Y| ≤ 3 if
gcd(6h², B) = 1, and |Y| ≤ gcd(6h², B) otherwise.
*Proof.* e = 0: U = B, and BQS ≡ 0 (mod B), so Lemma LY gives 3Qy ≡ z′ (mod B), |z′| < P; g | 3Q and g | B give g | z′.
For each v with g | v the congruence 3Qy ≡ v (mod B) has exactly g solutions mod B, i.e. exactly g in [0, B); the
multiples of g in (−P, P) number 2⌊(P − 1)/g⌋ + 1 (P ≥ 2). If g ≤ P − 1 the product is ≤ 2(P − 1) + g; if g ≥ P it is
g. Progression: α = β = 1, P = 2, Q = 2h². ∎ (|Ω| counts the union; it is an upper bound for |Y|.)

**Lemma AF (e = 0) [P].** If e = 0 and g ≥ P, then for every y ∈ Y the three points (xᵢ, H_y(xᵢ)) are collinear.
*Proof.* From the proof of LY0, z′ ∈ (−P, P) and g | z′ with g ≥ P force z′ = 0, so z = 0. And z = β(H₁ − H₂) +
α(H₃ − H₂) = 0 iff (H₂ − H₁)/(hα) = (H₃ − H₂)/(hβ), i.e. collinearity (x₂ − x₁ = hα, x₃ − x₂ = hβ). ∎

**Theorem G0 ((T′_W\*) at e = 0 under a gcd condition) [P].** Let e = 0, X × Y with (W\*), K = |X| ≥ 3, k = |Y|, X
sorted x₁ < … < x_K. Some consecutive triple (xᵢ, xᵢ₊₁, xᵢ₊₂) has span w < 2b^s/(K − 2); for it, with g = gcd(3Q, b^s),
k ≤ 2(w − 1) + g and K·k < 12·b^s + K·g. Hence for every μ ≥ 0: if g ≤ μ·b^s/K, then |X||Y| < (12 + μ)·b^s, whether or
not the rectangle contains a carry. (So (M) at e = 0 holds with constant 12 + μ on such rectangles.)
*Proof.* Σᵢ (xᵢ₊₂ − xᵢ) = x_K + x_{K−1} − x₂ − x₁ ≤ 2(x_K − x₁) < 2U = 2B, so the least of the K − 2 spans is
< 2B/(K − 2). P = w/h ≤ w, so LY0 gives k ≤ 2(w − 1) + g < 4B/(K − 2) + g, and K/(K − 2) ≤ 3 for K ≥ 3. ∎

**Theorem S0 (blocks at e = 0) [P].** Let e = 0, X × Y with (W\*), k = |Y| ≥ 1.
(a) Any three prefixes x₁ < x₂ < x₃ of X with x₃ − x₁ ≤ k/3 have collinear lifts in every column y ∈ Y.
(b) Split X (sorted) between consecutive prefixes whose gap exceeds k/6; call the parts blocks X₁, …, X_J. On every
block, every column lift H_y is affine (H_y(x) = a + λx on the block).
(c) J < 1 + 6b^s/k and |X|·|Y| < 6b^s + k + k·Σⱼ(|Xⱼ| − 1).
*Proof.* (a) P ≤ x₃ − x₁ ≤ k/3, so 3(P − 1) < k. If g ≤ P − 1, LY0 would give k ≤ 2(P − 1) + g ≤ 3(P − 1) < k
(LY0 bounds the set of ALL y with three equal windows, which contains Y). So g ≥ P and Lemma AF applies. (b) Blocks of
≤ 2 prefixes are trivially affine. In a block of ≥ 3 prefixes every three consecutive ones span ≤ 2·k/6 = k/3, so by
(a) each consecutive triple is collinear in column y; two consecutive triples share two points, so all points of the
block lie on one line. (c) The gaps between blocks exceed k/6 and sum to at most x_K − x₁ < B, so there are < 6B/k of them;
|X| = J + Σⱼ(|Xⱼ| − 1). ∎

**Lemma AB (the slope on an affine set) [P].** Any (b, s, e). Let X × Y have (W\*), y ∈ Y, X′ ⊆ X with |X′| ≥ 2 on which
H_y is affine; x′₀ = min X′, M = M(X′), R = (max X′ − x′₀)/M. Then Λ := M·(H_y(x) − H_y(x′₀))/(x − x′₀) (any x ∈ X′,
x ≠ x′₀) is an integer, H_y(x′₀ + Mt) = H_y(x′₀) + Λt on X′, Λ ≡ 3My² (mod B), and |Λ|·R < U. If e = 0: H_y is
constant on X′ (no carry in column y on X′) iff B | 3My²; and ‖3My²/B‖ < 1/R (distance to the nearest integer).
*Proof.* Affine: H(x) = H(x′₀) + λ(x − x′₀) with λ rational; λ(x − x′₀) ∈ ℤ on X′ and M is an integer combination of
the x − x′₀, so Λ = λM ∈ ℤ. Put t = (x − x′₀)/M; the set T of these t has gcd 1 and max R. |ΛR| = |H(max X′) − H(x′₀)|
< U (one interval of length U). By Lemma 0, Λt ≡ T(x′₀ + Mt, y) − T(x′₀, y) = 3Mỹ²t + 3M²Bỹt² + M³B²t³ (mod N), with
ỹ = x′₀B + y (expand (ỹ + MtB)³ − ỹ³ and divide by B). Mod B: Λt ≡ 3Mỹ²t ≡ 3My²t for all t ∈ T (ỹ ≡ y mod B); a
combination of the t equal to 1 gives Λ ≡ 3My² (mod B). If e = 0, |Λ| < B/R ≤ B: if B | 3My² then B | Λ, so Λ = 0;
otherwise Λ ≢ 0, so Λ ≠ 0 and H is not constant (R ≥ 1). ‖3My²/B‖ ≤ |Λ|/B < 1/R. ∎

**Corollary C0 (carry criterion at e = 0) [P].** Let e = 0, x ≠ x′ with w(x, y) = w(x′, y). Then
T(x, y) ≡ T(x′, y) (mod N) iff b^s | 3(x − x′)y². Moreover H_y(x′) − H_y(x) ∈ {ρ, ρ − B}, ρ = 3(x′ − x)y² mod B (and
= 0 when ρ = 0). *Proof.* Lemma AB with X′ = {x, x′} (a pair is affine; M = |x − x′|, R = 1, Λ = ±(H(x′) − H(x))). ∎
**Corollary C0′ [P].** At e = 0 a (W\*) rectangle is (C\*) iff b^s | 3M(X)y² for every y ∈ Y; and x, x′ ∈ X are in one
(C\*)-class iff x ≡ x′ (mod b^s/gcd(b^s, 3·gcd(Y)²)) (gcd(Y) of the nonzero suffixes; Y = {0} gives modulus 1).
*Proof.* By C0, x ~ x′ iff b^s | 3(x − x′)y² for all y ∈ Y iff b^s/gcd(b^s, 3y²) | x − x′ for all y; the lcm of these
moduli is b^s/gcd over y of gcd(b^s, 3y²) = b^s/gcd(b^s, 3·gcd(Y)²). (C\*) means one class: b^s | 3dy² for every
difference d, i.e. for d = M(X). ∎ (So at e = 0, (M) concerns exactly the (W\*) rectangles with some y ∈ Y,
b^s ∤ 3M(X)y²; and Corollary D of [QW] reads |X||Y| ≤ 4·3^(2/3)·m·b^s with m ≤ b^s/gcd(b^s, 3·gcd(Y)²).)

**Proposition LT (a local Theorem T\* at e = 0) [P].** Let e = 0, X′ a set of valid prefixes with |X′| ≥ 2, Y ≠ ∅ a
set of suffixes, and suppose T(x, y) ≡ T(x′₀, y) (mod N) for all x ∈ X′, y ∈ Y (x′₀ = min X′; no carry). Then
|Y| ≤ B/G + 1 ≤ 3^(2/3)·M(X′) + 1 (≤ M(X′) + 1 if 3 ∤ b), where G = ∏_{p|b} p^(γ_p), γ_p = min_{y∈Y} v_p(x′₀B + y).
*Proof.* Put d = x − x′₀, ỹ = x′₀B + y > 0. T(x, y) − T(x′₀, y) = 3dỹ² + 3d²Bỹ + d³B² (as in Lemma AB) and B² = N | d³B²,
so B² | 3dỹ² + 3d²Bỹ. Fix p | b, n = v_p(B), δ = v_p(d), η = v_p(ỹ), t = v_p(3), a₁ = t + δ + 2η = v_p(3dỹ²),
a₂ = t + 2δ + n + η = v_p(3d²Bỹ). If a₁ ≠ a₂, v_p of the sum is min(a₁, a₂) ≥ 2n; if a₁ = a₂, then η = δ + n and
a₁ = a₂ = t + 3δ + 2n ≥ 2n. So always (i) t + δ + 2η ≥ 2n and (ii) t + 2δ + η ≥ n. Take d with v_p(d) = α_p :=
v_p(M(X′)) (the minimum of v_p over the differences x − x′₀, whose gcd is M(X′)) and ỹ with v_p(ỹ) = γ_p; adding (i)
and (ii) for this pair: 3(α_p + γ_p) + 2t ≥ 3n, so α_p + γ_p ≥ n − 2t/3. Multiply over p | b
(t = 1 only for p = 3): M(X′)·G ≥ ∏ p^(α_p + γ_p) ≥ B·3^(−2/3) (B if 3 ∤ b). Every ỹ is a multiple of G and lies in
[x′₀B, x′₀B + B), and y ↦ ỹ is injective: |Y| ≤ B/G + 1 ≤ 3^(2/3)M(X′) + 1. ∎ (No (L)-type case arises at e = 0;
the proof does not use Theorem C.)

**Theorem S0+ (the reduction to carry blocks, e = 0) [P].** Let e = 0, X × Y with (W\*), k = |Y| ≥ 1, blocks X₁, …, X_J
as in Theorem S0; for a block with |Xⱼ| ≥ 3 let Mⱼ = M(Xⱼ), Rⱼ = span(Xⱼ)/Mⱼ, Yⱼ^c = {y ∈ Y : b^s ∤ 3Mⱼy²}. Then
|X|·|Y| < 17.1·b^s + Σ_{j : |Xⱼ| ≥ 3} (|Xⱼ| − 1)·|Yⱼ^c|.
*Proof.* |X|k = Jk + Σⱼ(|Xⱼ| − 1)k. By S0 (c), Jk < k + 6B ≤ 7B. Blocks of two prefixes contribute k each, at most
Jk < 7B together. For |Xⱼ| ≥ 3 split Y = Yⱼ⁰ ⊔ Yⱼ^c, Yⱼ⁰ = {y : b^s | 3Mⱼy²}. By S0 (b) H_y is affine on Xⱼ, and by
Lemma AB (e = 0) H_y is constant on Xⱼ for y ∈ Yⱼ⁰: Xⱼ × Yⱼ⁰ has no carry, and Proposition LT gives
|Yⱼ⁰| ≤ 3^(2/3)Mⱼ + 1 (or Yⱼ⁰ = ∅). As |Xⱼ| − 1 ≤ Rⱼ and 1 ≤ Mⱼ: (|Xⱼ| − 1)|Yⱼ⁰| ≤ (3^(2/3) + 1)MⱼRⱼ =
(3^(2/3) + 1)·span(Xⱼ), and the blocks are disjoint intervals of [x₁, x_K], so Σ span(Xⱼ) < B. Total:
< 7B + 7B + 3.09B + Σ(|Xⱼ| − 1)|Yⱼ^c|. ∎
**Corollary.** If |Yⱼ^c| ≤ C·Mⱼ for every block with ≥ 3 prefixes, then |X||Y| < (17.1 + C)·b^s (since
Σ(|Xⱼ| − 1)Mⱼ ≤ Σ RⱼMⱼ < B). In particular (T′_W\*) and (M) hold at e = 0 for every rectangle all of whose blocks of
≥ 3 prefixes are carry-free (every carry of the rectangle lies between blocks or inside a block of two), with constant
17.1.

**Tests** (own programs from the pinned definitions; the M4):
- Lemma LY, Corollary LY0, Lemma AF (`c4m/lytest.py`, `runT.out`): every triple of valid prefixes with equal windows at
  some y, every such y: (1, 0) b = 5 … 120, (2, 0) b = 4 … 16, (3, 0) b = 3 … 7, (1, 1) b = 5 … 30, (2, 1) b = 4 … 9
  (166 parameter sets, 55,896,608 triple-columns): LY 0 failures (largest |z′|/(P·b^e) = 0.989), LY0 0 failures (the
  bound attained 20,991 times), AF 0 failures. Mutants: |z′| < (P − 1)b^e fails 19,782 times; LY0 with P − 1 in place
  of P fails 384 times; AF with g ≥ P − 1 fails 806 times; the congruence without the 3 (z′ ≡ BQS + Qy) fails
  1,072,616 times in `runT2.out`. (The mutant "g = gcd(Q, B)" in the COUNT never failed: the 3 matters in the
  congruence, the count's bound did not see it in these ranges.)
- Lemma AB at e = 0 and Corollary C0 (`c4m/s0test.py`, `runT2.out`): every maximal (W\*) rectangle (depth-first search
  with closure) at (1, 0) b = 5 … 40, (2, 0) b = 3 … 8, (3, 0) b = 3, 4 (7,508 rectangles): every pair (52,483
  pair-columns) and every triple collinear in all columns (162,557 triples): integrality, Λ ≡ 3My² (mod B), |Λ|R < B and
  the carry equivalence: 0 failures; mutant Λ ≡ 3M²y² fails 14,016 times. Theorem S0 (b): its hypothesis never occurs
  in these rectangles (no block of ≥ 2 prefixes, §3 (d)): the test is vacuous; the mutant with gaps ≤ k/2 in place
  of k/6 produces non-affine blocks (18).
- Lemma AB at e ≥ 1 (`c4m/abe.py`, `runT3.out`): per column, every pair and every collinear triple of prefixes with
  equal windows, at (b, s, e) = (7, 1, 1), (10, 1, 1), (12, 1, 1), (14, 1, 1), (5, 2, 1), (6, 2, 1), (7, 1, 2) and two
  e = 0 sets: 101,441 pairs and 121,844 triples, 0 failures; mutant Λ ≡ 3My² (mod U) fails 64,991 times.
- Theorem G0 (`c4m/s0test.py`, `runT3.out`; same ranges as above, (3, 0) not rerun): 1,724 maximal rectangles with
  |X| ≥ 3, 0 failures of "least consecutive span < 2B/(K − 2), k ≤ 2(w − 1) + g, Kk < 12B + Kg"; the mutant
  "k ≤ 2(w − 1)" (g dropped) fails once (b = 5): a weak mutation test. Rerun with (3, 0) b = 3, 4 in `runT4.out`:
  1,888 rectangles, 0 failures.
- Proposition LT (`c4m/s0test.py`, `runT4.out`): every (C\*)-class of ≥ 2 prefixes in every maximal (W\*) rectangle of
  the same ranges (366 classes): 0 failures, largest (|Y| − 1)/M = 0.67 (bound 2.08); mutant |Y| ≤ M/2 + 1 fails 44
  times. Theorem S0+ is S0, AB and LT put together (no separate test; its hypothesis on blocks never occurs in the
  exact ranges).

## 5. Where I stop: the exact missing statement

By Theorem S0 (c), at e = 0, (T′_W\*) — hence (M), hence (T′_carry) — is equivalent, up to the constants, to

> **(M0-blk)** There is an absolute C such that for every (b, s) (pinned with e = 0, or virtual with e = 0, s ≥ 1) and
> every (W\*) rectangle X × Y, the blocks X₁, …, X_J of Theorem S0 (maximal runs of X with consecutive gaps ≤ |Y|/6)
> satisfy |Y|·Σⱼ(|Xⱼ| − 1) ≤ C·b^s.

((M0-blk) gives |X||Y| < (C + 7)·b^s; conversely (T′_W\*) with C gives (M0-blk) with C.) What is known on each block
(Theorem S0, Lemma AB, Lemma LY): every column lift is affine with slope Λ_y ≡ 3M_j y² (mod b^s), |Λ_y| < b^s/R_j, and
Λ_y = 0 iff b^s | 3M_j y²; if the block contains x, x + M_j, x + 2M_j then 6M_j²y ≡ 0 (mod b^s) for all y ∈ Y. What
fails: (i) the per-block form "(|Xⱼ| − 1)|Y| ≤ C·span(Xⱼ)" is false (a block of two prefixes at distance 1 can carry
≈ 0.3·b^(s/2) suffixes, §3 (e); e.g. 18 suffixes at virtual (15, 3, 0)), so the blocks must be counted together;
(ii) summing a per-block (C\*) bound (Theorem T\*) loses the factor J; (iii) the count of y with ‖3My²/b^s‖ < 1/R
carries square-root multiplicities of quadratic congruences (factors like 2^ω(b)), so a direct count gives a constant
depending on b, not an absolute one. At e = 1 the method stops earlier: Lemma LY holds, but y ∈ [0, B) is only 1/b of
the residues mod U, so the count of Corollary LY0 is not exact and the y-side of (M) at e = 1 is untouched.

**Sharper (Theorem S0+).** What is left at e = 0 is only the carry columns of the blocks of ≥ 3 prefixes:

> **(M0-cc)** There is an absolute C such that for every e = 0 parameter set and every (W\*) rectangle,
> Σ_{j : |Xⱼ| ≥ 3} (|Xⱼ| − 1)·|Yⱼ^c| ≤ C·b^s, with the blocks of Theorem S0 and Yⱼ^c = {y ∈ Y : b^s ∤ 3M(Xⱼ)y²}.

(M0-cc) gives (M) at e = 0 with constant 17.1 + C. A sufficient per-block form is |Yⱼ^c| ≤ C·M(Xⱼ). On such a block
every y ∈ Yⱼ^c has 0 < ‖3Mⱼy²/b^s‖ < 1/Rⱼ (Lemma AB), and 3Q·y ≡ 0 (mod b^s) for every triple of the block (Lemmas LY,
AF: z′ = 0). [C] `c4m/apblock.py` (`runT4.out`): over every 3-term progression {x, x + M, x + 2M} of valid prefixes at
(1, 0) b = 30, 60, 120, (2, 0) b = 6, 10, 12, 15, (3, 0) b = 4, 6 (M up to 10–40), the set Y of all suffixes with three
equal windows has at most 0.5·M carry columns (largest 3 at (6, 3, 0), M = 6); and none of these progressions is a
block (M ≤ |Y|/6 never holds). [J] For progressions the count reduces to small values of a quadratic
3M·z(z + c·g₁) mod g₁² (y = (b^s/g₁)z, g₁ = gcd(6M², b^s)); a direct bound by square-root counts gives |Yⱼ^c| ≪ 2^ω(b)·τ·M,
not an absolute constant. For sparse blocks (a triple with large α + β) I have no data and no argument; the per-block
form may fail there while the summed form holds.

[J] The data (§3) support (M) with much room (|X||Y| ≤ 4.03·b^((s+e)/2) for carry rectangles in every range run), and
no family beating b^(s+e/3) was found; I found no reason to expect a refutation. The director's leads: the
reformulation as short arcs of f_y is the lift statement of Lemma 0 (correct); "differences in x" is Lemma LY (it is
the tool that works, exactly at e = 0); the archimedean analogue is Lemma AB (‖3My²/B‖ < 1/R); the second difference
in y (Lemma Q) was not used further.

## 6. Not covered; slips

- **Not covered.** A proof of (M), (M0-cc) or (M0-blk); anything at e = 1 beyond Lemma LY and Lemma AB; structured candidate
  searches at larger b (X or Y in progressions or p-adic balls, beyond the exhaustive ranges); pinned s ≥ 3; virtual
  s = 3 beyond b = 10 (e = 0) and b = 7 (e = 1); the director's lead on the lattice of pairs (d, r); no Lean.
- **Slips.** (1) One ssh command contained `sleep 0` (no wait, but against the letter of the rules). (2) I stopped the
  wrapper of runQ (PID 34241, recorded) when its last step had nearly finished, intending to rewrite `pairs.py` for
  memory; its child shell and python process (not recorded at start) ended by themselves seconds later with the output
  complete, but the marker `runQ.done` was therefore never written. (3) The first version of `s0test.py` tested Theorem
  S0 only on blocks, which never occur in the data; AB on pairs and collinear triples was added afterwards (runT2).
