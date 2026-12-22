PROVED WITH A NARROWER STATEMENT: the lemma as stated; Theorem 1 as an asymptotic statement in b (stated below), with one cited ingredient not re-proved here (the dimension-explicit cost of Barvinok's lattice-point counting), and with "o(1)" meaning a quantity O(log b/√b) or O(1/log b) depending on the counting variant, i.e. no content at any reachable base.

# Theorem 1 of the 2026-12-22 consultation ("wall", first answer): referee report

Source: `ADVISOR/2026-12-22-wall.astra63-1.txt` §1 to §4 (the later answers `…-2.txt`, `…-3.txt` do not amend
Theorem 1 or the lemma; the second answer's no-go result, its Theorem 3, concerns cube digits *below* (1 + α)L and
is consistent with Theorem 1). Setting: `DAN12/README.md` (I_b, L), `DAN12/C2/ASSESSMENT.md` §1.2 ((H)).
Theorem 2 of the same answer (the cube band via Heilbronn) is **not** refereed here.
Code and outputs: `WALL/t1/` (run on the M4 in `~/claude/wall-a/`). Written 2026-12-22 06:43 UTC.

## 1. Statements

Notation. b ≥ 5, L = ⌊(b + 3)/5⌋, H = b^L. d_t(x) = ⌊x/b^t⌋ mod b. A *digit test* is a pair (e, t), e ∈ {2, 3},
t ≥ 0, read as the map n ↦ d_t(n^e). For tests τ_1, …, τ_k and a finite set P of integers, the *joint histogram*
is the function w ↦ #{n ∈ P : (d_{t_1}(n^{e_1}), …, d_{t_k}(n^{e_k})) = w} on all w ∈ {0,…,b−1}^k (b^k cells,
zero cells included). Cost model: bit operations on integers of poly(b) bits (all numbers involved have
O(L log b) = O(b log b) bits).

**Lemma (collinearity; proved, as stated in the source).** Let T ≥ 1 be an integer, F a real (in the source:
rational) function on {0, …, T−1} (degree ≤ 3 is needed only for the piece count), G(u) = g_0 + g_1 u affine, and
E ≥ 0 with G(u) ≤ F(u) ≤ G(u) + E for all integers 0 ≤ u < T and (T − 1)·E < 1, E < 1 (both implied by
T·E < 1). Put S = {(u, z) ∈ ℤ² : 0 ≤ u < T, G(u) ≤ z ≤ G(u) + E}. Then
(i) over each u there is at most one point of S, and S is contained in one line;
(ii) let h be: h ≡ G if S = ∅; h ≡ z_1 if S = {(u_1, z_1)}; otherwise the line through the points of S with the
smallest and the largest u. Then for every integer 0 ≤ u < T:
⌊F(u)⌋ = ⌊G(u) + E⌋ if F(u) ≥ h(u), and ⌊F(u)⌋ = ⌊G(u)⌋ if F(u) < h(u);
(iii) if F is a real polynomial of degree ≤ 3, {0,…,T−1} splits into at most 4 intervals on which the choice in (ii)
is constant (at most 3 if F is convex, at most 2 if F is affine), and for rational data the intervals and the two
extreme points of S are computable in time polynomial in the bit lengths of the data and log T.

**Theorem 1 (narrowed form; proved, modulo the cited counting cost of §2.4).** Fix α ∈ (0, 1]. For every base b,
every k ≤ ⌊√b⌋, and every list of k tests whose square positions are ≥ αL and whose cube positions are
≥ (1 + α)L, and every interval J ⊆ [0, H), the joint histogram over J, over J ∩ I_b, or over J ∩ A_b, is computed
deterministically in
  (1 + |J|·H^(−α/3)) · H^(ε(b)) bit operations, with ε(b) → 0 as b → ∞ (ε independent of α, J, the positions),
and for a rectangle {xB + y : x ∈ X, y ∈ Y} (X any list, Y an interval, all n < H) in |X|·(1 + |Y|·H^(−α/3))·H^(ε(b)).
With the source's counting variant (LLL plus enumeration of fundamental parallelepipeds of index ≤ 2^(d²)),
ε(b) = O(1/log b); with exact shortest vectors in Barvinok's decomposition, ε(b) = O(log b/√b) (the term b^k from
the number of cells alone is H^(5/√b + o(1/√b))).

What is narrower than the source: nothing in the mathematical content; the narrowing is in what "H^(o(1))" may be
read to mean. The source's "o(1)" is honest only as b → ∞; at b = 64 the bound H^(ε(b)) with ε(b) ≍ 1/ln b or
≍ ln b/√b carries an unknown constant in the exponent and says nothing (2^(d²) alone is 2^65 at b = 64). And one
ingredient (the counting cost in growing dimension) is cited, not proved here (§2.4).

The strongest version my checking supports: the same with k = o(b/log b) tests instead of ⌊√b⌋, if the counting
uses Barvinok's decomposition with exact shortest vectors (cost (log H)^(O(d log d))·d^(O(d)) per polytope,
d = k + 1, and b^k = H^(o(1)) for k = o(b)). Sketched, not claimed.
The weakest reading the source could mean: the case k = 2 (one square and one cube test), which needs only a
3-dimensional lattice-point count and no growing-dimension argument; that case is fully elementary.

## 2. The proof, checked

### 2.1 Lemma (i): collinearity. Correct as written; one detail filled.

[filled] At most one point per u: two points (u, z), (u, z + 1) would need E ≥ 1, but T·E < 1 and T ≥ 1.
Collinearity: three non-collinear lattice points span a triangle of area ≥ 1/2 (Pick, or the determinant is a
nonzero integer over 2). The shear (u, z) ↦ (u, z − G(u)) has determinant 1, so areas are kept; it maps S into
[0, T − 1] × [0, E]; a triangle in a W × E rectangle has area ≤ W·E/2; here (T − 1)E/2 < 1/2. ∎ No assumption
on the slope g_1 is used: a rational slope with small denominator (many lattice points near G, up to one over
every u) is allowed, and then S is large but still on one line. Nothing special happens at the block ends: the
argument only uses that the abscissae of S lie in an interval of length T − 1.

### 2.2 Lemma (ii): the sign rule. Correct; the source's one-line argument is completed here.

[filled] Let 0 ≤ u < T. If no point of S lies over u, the interval [G(u), G(u) + E] contains no integer, so
⌊G(u)⌋ = ⌊G(u) + E⌋ = ⌊F(u)⌋ and either choice is right. If (u, z) ∈ S, then z = h(u) (by (i) and the choice of
h; in the one-point case h ≡ z). Since G(u) ≤ z ≤ G(u) + E and E < 1: z − 1 < G(u) ≤ z and z ≤ G(u) + E < z + 1.
If F(u) ≥ z: ⌊F(u)⌋ = z (as F ≤ G + E < z + 1) and ⌊G(u) + E⌋ = z. If F(u) < z: ⌊F(u)⌋ = z − 1 (as F ≥ G > z − 1),
and G(u) ≤ F(u) < z gives ⌊G(u)⌋ = z − 1. ∎ (Equality F(u) = z is on the correct side; the source's phrase
"apart from harmless equalities at the lower boundary" is covered by this case split.)

### 2.3 Lemma (iii): pieces and computability. Correct.

F − h is a polynomial of degree ≤ 3 (or identically 0), so its sign is constant on at most 4 intervals of integers;
convex F: {F < h} is an interval, so ≤ 3 pieces. [filled: computation without enumeration] With
G = (N_0 + S·u)/M and E = E_M/M, E_M < M (integers), the number of u < m carrying a point of S is
Σ_{u<m} (⌊(N_0 + E_M + S u)/M⌋ − ⌊(N_0 − 1 + S u)/M⌋), a difference of two floor sums, each O(log) steps; the
first and last such u follow by binary search on m; then {F < h} for convex F is found by binary search on the
integer-valued convex function (u_2 − u_1)·M·(F − h). This is what `WALL/t1/hist_count.py` does; the extreme points
agreed with enumeration on every block tested (field `fsfail=0` below). For a non-convex cubic, isolate the ≤ 3
real roots of F − h (standard, polynomial time).

### 2.4 Theorem 1: the steps

(a) **Blocks and tangents. Correct.** n = a + u, 0 ≤ u < T, T = ⌊H^(α/3)/2⌋, J ⊆ [0, H). Square: lowest tested
position p_0 ≥ αL, F_2 = (a + u)²/b^(p_0), G_2 = (a² + 2au)/b^(p_0), 0 ≤ F_2 − G_2 = u²/b^(p_0) ≤ T²/b^(p_0) = E_2,
T·E_2 ≤ T³/H^α ≤ 1/8. Cube: q_0 ≥ (1 + α)L, F_3 − G_3 = (3au² + u³)/b^(q_0) ∈ [0, 3(a + u)u²/b^(q_0)], and
a + u < H gives E_3 = 3HT²/b^(q_0), T·E_3 ≤ 3T³/H^α ≤ 3/8. [filled] The cube bound uses n < H, i.e. J ⊆ [0, H)
(true for roots: every root has L digits).

(b) **Pieces. Correct.** Both F_e are convex on u ≥ −a, so each power gives ≤ 3 pieces; a common refinement has
≤ 5 pieces (the source's "at most five" is right because of convexity; the general lemma would give 7).

(c) **All higher digits at once. Correct.** On a piece, ⌊n^e/b^(P)⌋ = ⌊X(u)⌋ with X affine (X = G or G + E), and
for every j ≥ 0, d_(P+j)(n^e) = ⌊⌊n^e/b^P⌋/b^j⌋ mod b = ⌊X(u)/b^j⌋ mod b, by ⌊⌊x⌋/m⌋ = ⌊x/m⌋ for integers m ≥ 1.
So the number of tests adds no approximation error. This is the real content of Theorem 1 and it is right.

(d) **Reduction to lattice points. Correct.** On a piece and for a word (d_1, …, d_k), test i reads
b^(j_i+1) z_i + d_i b^(j_i) ≤ X_i(u) < b^(j_i+1) z_i + (d_i + 1) b^(j_i) with one integer z_i, determined by u.
[filled] The region is a parallelotope: (u, z) ↦ (u, X_i(u) − b^(j_i+1) z_i) is affine, triangular, invertible
and maps it to a box. So d = k + 1 variables, 2d facets, 2^d simple vertices, every tangent cone simplicial.
Strict inequalities: integer-scale the forms (denominators b^P) and subtract 1.

(e) **Counting in growing dimension. The weakest step; not re-proved here, checked as a derivation.** The source
uses Barvinok's signed decomposition with the irrational-shift device (no lower-dimensional cones), an LLL short
vector (index D ↦ ≤ 2^((d−1)/2)·D^(1−1/d) per step, so log D shrinks by a factor ≤ 1 − 1/(2d) while D > 2^(d²)),
stopping at index ≤ 2^(d²) and enumerating fundamental parallelepipeds there. I checked the arithmetic of that
derivation: depth O(d·log(d log H)), ≤ d children per node, so ≤ exp(O(d log d · log(d log H))) leaves per vertex
cone, 2^d vertices, ≤ 2^(d²)·poly per leaf, poly(d, log H, depth)-bit numbers, specialization at x = 1 by a
generic one-parameter substitution in poly(d) per cone. Total log-cost O(d² + d log d log(d log H)) + O(log log H).
With d ≤ √b + 1 and log H = L ln b ≍ (b/5) ln b, this is O(b) + O(√b (log b)²) = o(log H). Also b^k ≤ b^(√b)
= H^(O(1/√b)) cells. **So H^(o(1)) is honest as b → ∞**, but: (1) its rate is ε(b) = O(1/log b) for this variant
(the 2^(d²) = 2^(b + O(√b)) term dominates: 2^b = H^(5 ln 2/ln b) asymptotically), O(log b/√b) with exact
shortest vectors; (2) I did not compare the decomposition bound with a published statement that keeps the
dimension explicit (no literature access in this check); the derivation matches the standard analysis
(Barvinok 1994; Dyer and Kannan 1997; Köppe's irrational decomposition) as I know it. This is the gap that keeps
the verdict from "as stated". For k = 2 (d = 3) no such issue arises: any fixed-dimension method, or the
floor-sum route of `hist_count.py` when one test is slow, suffices.

(f) **Summation over blocks. Correct.** ⌈|J|/T⌉ blocks, ≤ 5 pieces each, b^k words per piece, each word one count:
(1 + |J|/T)·5·b^k·H^(o(1)) = (1 + |J| H^(−α/3))·H^(o(1)) since 1/T ≤ 4H^(−α/3) for H^(α/3) ≥ 4.
[filled] A_b: on each piece, for each of the ≤ b − 1 allowed residues r, u = u_0 + (b − 1)v keeps the forms affine
in v (the counting step is unchanged), factor b = H^(o(1)). I_b is an interval (l(n²) + l(n³) is nondecreasing),
so J ∩ I_b is an interval. Rectangle: one interval per x.

The source's §4 "consecutive word ⇒ one extra variable" remark and the table of exponents (H^(5/6), H^(7/9),
H^(0.7) for α = 1/2, 2/3, 0.9) follow from the theorem and are right.

## 3. Numerical verification (my code, `WALL/t1/`, run on the M4; outputs `WALL/t1/*.out`)

Lemma, `lemma_test.py` (exact integer arithmetic; S enumerated directly; floor of the corrected tangent compared
with ⌊n^e/b^P⌋ and every digit P … top of n^e compared with the affine formula):

- **Exhaustive, b = 20 and b = 23** (root intervals of 101,055 and 546,240 integers, every block): every square
  lowest position 1 … 2L − 1 and cube lowest position L + 1 … 3L − 1 with T = largest block length satisfying
  T·E < 1 (two block alignments), and the theorem's configurations α = i/L, T = ⌊H^(α/3)/2⌋ with square and cube
  merged. Result: **0 non-collinear S, 0 wrong floors, 0 wrong digits, max 3 pieces per power, max 4 merged
  pieces** (≤ 5 as claimed); extreme points by floor sums = enumeration on every block. The uncorrected tangent is
  wrong on up to 79,249 inputs per configuration, so the correction is doing work.
- **Violations (the test can fail):** the same with T + 1, 2T, 4T (so T·E ≥ 1): at 2T and 4T non-collinear S and
  wrong corrected floors appear in most configurations (e.g. b = 23, square P = 2, T = 16: 28,011 non-collinear
  blocks, 54,797 wrong inputs); at T + 1 a few failures appear where T·E is close to 1 (b = 23, square P = 2:
  344 blocks; cube P = 7: 6 blocks; b = 20, cube P = 6: 188), so the hypothesis is close to sharp at small T.
- **Random blocks, b = 62 and b = 102** (positions with largest admissible T between 300 and 3,000): uniform starts,
  starts with slope 2a/b^P = k/den for den ∈ {1,…,12} (small-denominator slopes, where S has a point over
  *every* u: maxpts = T), cube starts aligned at multiples of b^⌈P/2⌉, and starts with G(0) integral: **0 failures
  in 670 blocks under the hypothesis**; under 2T and 8T, failures in most uniform and G(0)-integral blocks
  (e.g. b = 102, square P = 4, 8T: 55 of 90 blocks), none in the families with slope denominator 1, 2, 4 or 8
  (there S lies on a line of small-denominator slope whatever T is), some in denominators 9 and 12 at 8T.
  At the highest positions (S empty or nearly so) even 4T does not fail; the failures concentrate where S is dense.
- **General cubics (non-convex), exact rationals:** 1,500 random blocks, T ≤ 400, inflection inside the block,
  slopes with denominators 1 … 10⁶: under T·E < 1, **0 failures, max 4 pieces** (the bound of the lemma is
  attained); with T·E ∈ (1, 8): 268 of 1,500 non-collinear, 181 with wrong floors.
- The source's Test A (b = 25, J = [H − 1000, H), p = 5, q = 9, T = 50): exact 41, uncorrected 40, corrected 41;
  cube digit 1 at t = 362: **as predicted**. Test B (all of I_25, T = 50, 128,517 blocks): 0 non-collinear sets, 0 wrong
  floors or digits for either power, max 4 merged pieces; the bare tangent is wrong on 2,583 inputs (square) and
  27,421 (cube): **as predicted**.

Joint histogram, `hist_count.py`: the theorem's route (blocks of the largest admissible T, correction by floor
sums and binary search, digits as floors of affine forms, counting by enumerating the quotient runs of the slower
tests and floor sums for the fastest test; no use of n², n³ inside the counter except in the convex sign test),
compared cell by cell with brute force, and with the same counter run without correction as a negative control:

| run | base, J | tests (power, position) | T | fast = brute | uncorrected L1 error |
|---|---|---|---|---|---|
| b25-pair-eq-full | 25, all of I_25 (6,425,828) | (2,5), (3,10) | 148 | yes (625 cells); equal-digit count 257,223 both | 4,850 |
| b25-pair-eq | 25, 30,000 | (2,5), (3,10); equal-digit count 1,163 both | 148 | yes (625 cells) | 116 |
| b25-three-full | 25, all of I_25 | (2,5), (3,12), (2,8) | 213 | yes (15,625 cells) | 13,886 |
| b25-four-Ab | 25, 2·10⁶ ∩ A_b | (2,5), (2,7), (3,12), (3,13) | 213 | yes (119,710 cells) | 1,846 |
| b32-three | 32, 1.5·10⁶ | (3,10), (2,12), (3,16) | 22 | yes | 688 |
| b32-three-Ab | 32, 5·10⁵ ∩ A_b | (2,4), (2,9), (3,15) | 101 | yes | 244 |
| b37-four-Ab | 37, 6·10⁵ ∩ A_b | (3,12), (2,10), (2,13), (3,18) | 85 | yes | 30 |
| b40-pair-eq | 40, 3·10⁴ | (2,8), (3,16); equal-digit count 738 both | 12,975 | yes | 0 |
| b40-three | 40, 2·10⁵ | (3,9), (2,14), (3,20) | 2 | yes | 370 |
| 40 random configurations | bases 25 … 39 (12 bases), 2·10⁵ each, 11 with A_b | 20 with 2 tests, 17 with 3, 3 with 4; positions drawn from square 1 … 2L, cube L + 1 … 3L | largest admissible | **40 of 40** | nonzero in 28 of 40 |

(J is a random sub-interval of I_b unless "all". The cube test at position L + 1 (b40-three, (3,9)) and the
middle-third cube positions (3,10) at b = 32 and (3,12) at b = 37 are covered, with the short blocks the
hypothesis forces there.) Every cell of every histogram agreed with brute force; the uncorrected tangent gave a
wrong histogram in most runs, so the comparison can fail.

## 4. Not checked

- The published complexity of Barvinok's algorithm with explicit dependence on the dimension (§2.4 (e)); no
  implementation of a counter in dimension > 5; the irrational-shift and specialization steps.
- Theorem 2 (Heilbronn band), §6 and §8 of the answer; the second and third answers beyond checking that they do
  not amend Theorem 1.
- Speed: my counter enumerates quotient runs and is not sublinear in general; it checks exactness, not cost.

## 5. Comparison with the consultation's own log (read only after §§1–4 and the runs were done)

`ADVISOR/2026-12-22-wall.md` and `ADVISOR/2026-12-22-wall-tests/`: no disagreement. Test A (41/40/41, t = 362) and
Test B (0 non-collinear, 0 wrong floors, ≤ 4 merged pieces) agree with mine (the log counts blocks where the bare
tangent errs, I count inputs). The log calls the lattice step "read; bit growth not checked in detail" and leaves
it untested; I reach the same place and add only the explicit rate of the o(1) (§2.4 (e)). The log's "about
e^(−1/2) pass" matches §6. The exact small counter the log names as a next step is `WALL/t1/hist_count.py`.

## 6. What the statement does not give

It prunes nothing in the search: a block of H^(α/3) consecutive roots almost never has *every* member failing
a test on ≤ √b digits (under the uniform model a root has √b distinct digits with probability about
e^(−1/2) ≈ 0.61, so a block of H^(α/3) roots is never wholly excluded), the counts say how many survive, not which, and the positions below αL (square) and below (1 + α)L (cube),
including the bottom of the cube's middle third and all end digits, are excluded; at best (α = 1) an exact count
over I_b costs H^(2/3 + o(1)), more than the b^((1/2 − ε)L) that conjecture 2 asks for. It settles no conjecture:
conjectures 1 and 3 need all b labels jointly (k ≈ b, beyond √b and beyond the dimension argument), 2 needs a
listing below H^(1/2), 4 needs exactly the cube positions from L upward that are excluded; for (H) it is a partial
result only (exact sums F(P) with at most √b nontrivial weights at the allowed positions, |P|·H^(−α/3 + o(1)) + H^(o(1))),
which improves the record's P7 (fixed k, δ ≤ 2^(−k)) but not (H) itself.
