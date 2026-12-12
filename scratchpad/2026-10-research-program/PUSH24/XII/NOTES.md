# XII notes: conjecture 12 for every base (explorer, 2026-12-12 02:12 to 02:35 UTC)

Notation: b the base, m = b − 1, L = u + v = ⌈b/5⌉, n = [a]^u [c]^v, so m·n = a·b^L + (c − a)·b^v − c.
"T*" are the scripts in this directory (standard library, exact integers); every `.out` is beside its script.

**Outcome in one line.** Proved and tested: closed formulas for every digit of n², n³ away from the junction
exponents (Lemmas D, M), and the exact end behaviour of the extreme family c = m − 2 (Theorem A, both ends).
Step 3 (killing slow pairs) failed twice, and the generic case needs a pair-correlation theorem at scale 1/m: the
kill criterion is met. A proof for every base is **not** in reach by this route. Section 6 states why.

---------------------------------------------------------------------------------------------------------------

## 1. Lemma D (low and high digits in closed form): proved, tested (T1: 400 random (b, a, c), 40 digits each, 0 mismatches)

Since b ≡ 1 + m, in Z/m³: b^t ≡ 1 + t·m + C(t,2)·m² and b^(−t) ≡ 1 − t·m + C(t+1,2)·m².

*Low end.* In the b-adic integers n ≡ −c/m (mod b^v), so the low v digits of n² and n³ are those of c²/m² and
−c³/m³. For a rational −r/Q with 0 < r < Q and gcd(Q, b) = 1, the b-adic expansion is purely periodic and digit k is
⌊b·{r·b^(−k−1)/Q}⌋ (the period block is r(b^T − 1)/Q, whose digits read from the top are the real expansion of r/Q).
With c²/m² = 1 − (m² − c²)/m² and −c³/m³ itself of that form (0 ≤ c < m):

- square, position k: ⌊b·{c²(k+1)/m − c²/m²}⌋, plus 1 at k = 0 (carried if it makes b);
- cube, position k: ⌊b·{c³/m³ − c³(k+1)/m² + c³·C(k+2,2)/m}⌋.

*High end.* Digit j ≥ 1 after the point of (a/m)² is ⌊b·{a²(1 + (j−1)m)/m²}⌋, of (a/m)³ it is
⌊b·{a³(1 + (j−1)m + C(j−1,2)m²)/m³}⌋ (digit j of a real x is ⌊b·{b^(j−1)x}⌋).

*Reading the floor.* For a residue r mod m², ⌊b·r/m²⌋ = A + [A + B ≥ m] where r = A·m + B (0 ≤ A, B < m), because
(m+1)r/m² = A + (A+B)/m + B/m². For the low square r_k = (s(k+1) − q − 1)·m + (m − s) with c² = q·m + s, so
**square low digit k = A_k + [A_k ≥ s], A_k = s(k+1) − q − 1 mod m**: an arithmetic progression mod m with step
s = c² mod m, lifted by 1 on the arc [s, m). The cube is the top base-m digit of a residue mod m³ that is a
quadratic in k, plus 0 or 1.

## 2. Lemma M (middle digits): proved, tested (T10: 35,016 digits of n² and n³ from 300 random words, 0 failures)

Expand m²n² = Σ X_i b^(e_i) and m³n³ = Σ Y_i b^(f_i) from m·n = a·b^L + (c − a)·b^v − c (exponents e ∈ {0, v, 2v, L,
L+v, 2L}; f ∈ {0, v, 2v, 3v, L, L+v, L+2v, 2L, 2L+v, 3L}). For a position k at least 4 (square) or 5 (cube) above the
largest exponent ≤ k:

  digit_k = ⌊b·R_k/m^p⌋,  R_k = Σ_{e_i > k} X_i · b^(e_i − k − 1) mod m^p  (p = 2, 3; b^t reduced as above),

unless R_k = 0 (then the digit is 0 or m; 185 such cases in T10, skipped).
*Proof.* digit_k = ⌊b·{N/b^(k+1)}⌋. Terms with e_i > k give R_k/m^p mod 1. Terms with e_i ≤ k give
|E| ≤ Σ|X_i| b^(e_i−k−1)/m^p ≤ 10·b^(−5) (square; |X_i| ≤ 2m²) and similarly for the cube; and b·R_k/m^p, R_k ≠ 0,
is at distance ≥ 1/m^p from the integers because gcd(b, m) = 1. So b·|E| < 1/m^p leaves the floor unchanged. ∎

**Consequence (square segments are arithmetic progressions).** On the segment above exponent e_j,
R_k = R_0 − k·σ_j·m mod m² with σ_j = Σ_{e_i > k} X_i, so B = R_0 mod m is constant and A_k is affine in k:
**each of the five square segments is an AP mod m with step −σ_j, lifted by 1 on one arc**. For u ≥ v the steps (A_{k+1} − A_k mod m) are, from the
bottom: [0, v): c²; [v, 2v): 2ac − c²; [2v, L): a²; [L, L+v): a² − 2ac; [L+v, 2L): −a². The cube's ten segments are
quadratics in k mod m with leading coefficient (partial sum of Y_i mod m)/2.

## 3. Theorem A (the extreme family c = m − 2, i.e. c = b − 3): proved, tested

**Low end.** Let 4 | m, M = m/4, c = m − 2, y_k = 4k² + 24k + 26, R_k = y_k mod m. For 0 ≤ k ≤ (m − 13)/8:
- square digit k: S_0 = 9, S_k = 4k + 8 (k ≥ 1);
- cube digit k: C_k = m − R_k + ε_k, ε_k = [R_k ≤ 8k + 20];
- hence J(m − 2) = the least i such that some j < i has R_i = R_j and ε_i = ε_j, and R_i = R_j ⇔ M | (i − j)(i + j + 6)
  (J ≥ ⌊(m−13)/8⌋ if there is none in range).

*Proof.* c²/m² = 1 − 4/m + 4/m², and in Z_b 1/m = −Σb^k, 1/m² = Σ(k+1)b^k, so c²/m² = 9 + Σ_{k≥1}(4k + 8)b^k; the
coefficients are < b for k ≤ (m − 8)/4, so they are the digits. For the cube, Lemma D with c³ = m³ − 6m² + 12m − 8
gives the phase −y_k/m + (8k + 20)/m² − 8/m³ (mod 1); with y_k = Q m + R_k this is (m − R_k)/m + (8k+20)/m² − 8/m³, and
⌊b·(·)⌋ = m − R_k + ε_k with ε_k = [R_k·m ≤ (8k+20)(m+1) − 8 − 8/m] = [R_k ≤ 8k + 20] for k ≤ (m − 13)/8. Since 4 | m and
y_k ≡ 2 (mod 4), R_k ≡ 2 (mod 4) (so R_k ≠ 0 and C_k ∈ [1, m]), C_k ≡ 2 or 3 (mod 4), while S_k ≡ 0 (k ≥ 1) and S_0 ≡ 1:
**no square digit equals a cube digit**, the square digits increase, and C_i = C_j ⇔ R_i − ε_i = R_j − ε_j ⇔ (R_i, ε_i)
= (R_j, ε_j) (R ≡ 2 mod 4, ε ∈ {0,1}). Finally y_i − y_j = 4(i − j)(i + j + 6). ∎

*Corollary.* If M is prime (M ≥ 11), the only collisions in range have i + j + 6 = M; the least i with a partner is
⌈(M − 5)/2⌉, so J(m − 2) = (m − 20)/8 (M odd) or m/8 − 2 (M even) unless the ε of that pair differ (then a later pair).
This is the "(b − 1)/8 − 2.5 or − 2" of `DAN12/C12`: J/L → 0.625.

*Test (T6).* All 5,980 bases b ≤ 30,000 with 4 | m, b mod 5 ≠ 1: closed digits and the collision rule agree with the
carry recurrence of C12 in every base (`t6_thmA_100_6000.out`, `t6_thmA_6000_30000.out`; 0 failures). J − m/8 is
−2.5 or −2.0 in 1,458 of them; in the others M has a factorisation giving an earlier solution.

**High end (Theorem A′).** For a = m − 2, 4 | m: the digits of (a/m)² are m − 3, 0, then 4j − 8 (j ≥ 3, while < b)
[(a/m)² = 1 + Σ_j (4j − 8) b^(−j)]; digit j of (a/m)³ is m − R′_j + ε′_j with R′_j = (4j² − 24j + 26) mod m ≡ 2 (mod 4) and
ε′_j = ⌊(m − R′_j)/m − (8j − 20)(m+1)/m² − 8(m+1)/m³⌋, from the phase −(4j² − 24j + 26)/m + (20 − 8j)/m² − 8/m³.
So ε′_j ∈ {0, 1} for j ≤ 2, ε′_j ∈ {−1, 0} for 3 ≤ j ≤ (m + 12)/8 (proved: the subtracted term is < 1 + 2/m there),
and ε′_j = −2 is possible beyond. For 3 ≤ j ≤ (m + 12)/8 the cube digits are ≡ 1 or 2 (mod 4), the square top digits
≡ 0 (except the leading m − 3 ≡ 1), so the only collisions are cube–cube ((R′, ε′) repeated; R′_i = R′_j ⇔
M | (i − j)(i + j − 6)) and cube = m − 3. **But the extreme collision (i + j = M + 6, i ≈ M/2 + 4 = (m + 32)/8) lies just
beyond that range**, where ε′ = −2 occurs (379 times in T8b over j ≤ m/8 + 10, b < 6,000, and each such digit equals a
square top digit value). So the closed form of K(m − 2) is proved only up to (m + 12)/8 + 3; the value
**K(m − 2) = M/2 + 7 (M even), M/2 + 6.5 (M odd)** is a test result: T8 recomputes K from the C12 definition in all
1,180 bases b < 6,000 with 4 | m and finds 0 disagreements with the rule "3 + first j whose cube digit repeats an
earlier cube digit (same (R′, ε′)) or equals m − 3" (so no ε′ = −2 digit ever met a forced square digit first), and K − m/8 ∈ {6.5, 7.0} in 357 bases (the same bases where J − m/8 ∈ {−2.5, −2}).

So for the pair (a, m − 2) or (m − 2, c) the other digit must reach 0.375·L − O(1): Theorem A turns "a slow digit
exists" into "the partner must be slow too".

## 4. Which digits are slow (experiments; nothing here is proved)

T7/T9 list every c with J(c) ≥ θL (resp. every a with K(a) ≥ θL) and look for q·x³ ≡ τ (mod m), q ≤ 6, |τ| ≤ 60.

| run | bases | θ | slow digits | explained |
|---|---|---|---|---|
| T7 low end | 10000–10149, 20000–20079, 30000–30039 | 0.30 | 27 | 27 (q = 1; τ ∈ ±8, ±9, ±16, ±18, ±24) |
| T7 low end | 15000–15099 | 0.25 | 19 | 19 (q ∈ {1, 2}; also τ = ±27, ±32, 2c³ ≡ ±27) |
| T9 high end | 15000–15059 (θ 0.25), 20000–20059 (θ 0.30) | | 11 | 10; the eleventh is a = 504, b = 15022: a³ ≡ 81, m = 9·1669 |
| T4 candidates | all 92 CAND words with b > 1000 (`all_cands.txt`) | | 184 digits | all: q ≤ 2, \|τ\| ≤ 64; 81 bases have 4 \| m, 77 words contain m − 2 |

**Observed law (conjecture, not proved):** a digit is slow at the low (high) end only if q·x³ ≡ τ (mod m) with q ≤ 2
and τ small, typically sharing a factor with m (τ = ±8, ±16, ±24, ±32 with 4 | m; ±9, ±18, ±27, 81 with 3 | m), and the
admissible |τ| shrinks as θ grows (in T7, b ≥ 10⁴, J ≥ 0.375·L occurs only for τ = ±8, ±9). x² need not be small (c = 2554, b = 10013:
c³ ≡ −8, c² ≡ −4908). Mechanism (proved only for c = m − 2): the cube's quadratic coefficient is τ/(2m), so the cube is
a slow parabola plus an AP, its first self-collision comes from the symmetry k ↔ const − k at i + j ≈ m/gcd(...), and
the square and cube digits are separated by residue classes mod a divisor of gcd(τ, m).

## 5. Step 3: two attempts to kill the slow pairs, both failed

Data first (T3, `t3_collide.out`): in every surviving word above b = 1,000, a third of the alphabet repeats
(e.g. 3,033 repeats at b = 8,985), spread over all pairs of segments; no single segment pair carries them all.
So the slow pairs die by "random" collisions of the middle, not by one structural one.

**Attempt 1 (arcs in one residue class).** a = m − 2, 4 | m, u ≥ v. By Lemma M the square segment [2v, L) has step
a² ≡ 4 and, with r_k = (4k − 4v(c + 2) + 7)·m + (m − 4), digits A_k + [A_k ≥ 4] ≡ 0 (mod 4): the arc
{4x : x ∈ [5 − vc, L + 1 − vc − 2v] mod M} of length u − v − 3. The top segment is the arc {4x : x ∈ [0, u − 5]}. Two
arcs of total length 2u − v − O(1) ≤ 0.875·L in a cycle of length M = 1.25·L: **no forced collision**. Adding the
other segments needs their classes mod 4, which depend on c mod 4 and on q = ⌊c²/m⌋ mod 4 (the low square segment is
A_k ∈ {−q − 1, −q} mod 4): case-dependent, and in some cases empty.

**Attempt 2 (class counts mod 4).** A nice root has exactly M + 1 digits ≡ 0 and M in each other class. In all 30
candidate words with 4 | m checked (T5, `t5_classes_mod4.out`) the class sums are off by 11–40 % (min 10.9 % at
b = 11,385), and the square alone is far from uniform (some class share differs from 1/4 by ≥ 0.178 in every word).
But the cube's shares deviate by only 0.017–0.2, so a contradiction needs the class distribution of the cube digits
in all ten cube segments, i.e. the distribution mod 1 of M·ψ_j(k) for quadratics ψ_j with denominators m³ — an
equidistribution statement per segment, family by family. Not done.

Kill criterion (ii) of `SKETCH.md` is met.

## 6. The precise obstruction

1. **Generic digits need pair correlation at scale 1/m.** v ≤ J(c) is a statement that the 2v numbers
   ⌊b·{α(i+1) − β}⌋ and ⌊b·{ψ(j)}⌋ (α = c²/m mod 1; ψ quadratic, leading coefficient c³/(2m)) have no repeat for
   i, j < v. To show J(c) < θL for every non-slow c one must exhibit a near-coincidence |φ(i) − ψ(j)| < 1/m among
   ≈ (0.075m)² pairs. Equidistribution (Weyl differencing gives |Σ e(hψ(j))| ≲ √(m log m) uniformly in the linear
   term) works at scales ≫ 1/m and cannot detect residue-class separation, which is exactly what makes c = m − 2 slow
   (Theorem A: square ≡ 0, cube ≡ 2, 3 mod 4). So the needed lemma is a pair-correlation (or Kloosterman-type) count
   with explicit major arcs = {q·c³ ≡ τ small} × {residue classes mod small divisors of m}. Rough sizes: main term
   ≈ 0.01·m pairs, error terms ≈ √m·log²m with constants, so an explicit threshold near 10⁸–10¹⁰, three to five orders
   above the verified 10⁵. That is a different project (analytic, with a large computation), not an elementary proof.
2. **Slow pairs are not killed at the ends or by one segment.** Even granting 1, the surviving shapes (a³, c³ in
   {q·x³ ≡ τ}) die in the middle of n², n³ by collisions spread over all segments (Section 5); a proof needs, per
   family, the residue-class counts of all fifteen segments, including the cube's quadratics.
3. **The slow list is not visibly finite.** τ = 81 already appears at θ = 0.25; the admissible τ at θ = 0.375 is only
   observed, not bounded.

## 7. What is proved, exactly

- Lemma D (closed low and high digits), Lemma M (middle digits away from the junction exponents; square segments are
  lifted APs). Both tested.
- Theorem A: for 4 | m, the low digits of the root ending in m − 2 in closed form; square and cube digits never
  coincide; J(m − 2) is the first ε-matched solution of M | (i − j)(i + j + 6); for M prime J ∈ {m/8 − 2, (m − 20)/8}
  unless the ε of the extreme pair differ. Tested on 5,980 bases.
- Theorem A′ (high end of a = m − 2): closed top digits, and the collision rule M | (i − j)(i + j − 6) proved for
  j ≤ (m + 12)/8; the value K(m − 2) = M/2 + 7 (M even) lies just beyond and is a test result (1,180 bases).

Not proved: the slow-digit law of Section 4; any upper bound on J or K for other digits; anything about the pairs.
