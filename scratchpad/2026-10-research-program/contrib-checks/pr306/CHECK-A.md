# Pull request 306 (`digit-centering`, claim 305): check by referee A

Written 2026-12-31, finished 12:10 UTC (`date -u`). Method A: notes and six Lean sources (315 lines) read line by line,
each statement set beside C4.37 `TRANSFER.md` §3 (first and fifth paragraphs), every step re-derived by hand and in
exact arithmetic. **Lean not compiled by me**; the compile report (`compile-2026-12-31b`) is compared in §14.
`FIRST.md` was written before the proofs were read. 302 and 304 are taken as given (not refereed here).

## Verdict

**PROVED AS STATED** (all 22 theorems, by reading; given the statements of 302 and 304 for `spectral` and
`prepared_test`, and given C4.85 and through it C4.82, C4.84 for three of the seven conclusions of `prepared_test`).
No error, no gap, no counterexample, no hypothesis that nothing satisfies. **Differences from the recorded text**
(none an error): (i) Πφ is the equal-weight mean of the b² child values at the children's lower corners, the record's
is the area average: the same function for every φ the statements admit (proof below; on paper; **no Lean statement
needs it**); (ii) "f has mean zero on each parent" (an integral) is replaced by `Centered`, a statement about the
SAMPLES of the meshes P·b·r only (narrower, and exactly what 304 consumes); (iii) the constants are explicit and
stronger than the record's (Σ|a|² ≤ 1 against "Σ|F̂|² ≤ 4"; low sum 16π²b^(2−4m/3), stated as 16π²b^(−10γi),
against O(b^(2−2m/3))); (iv) G is any multiplier of modulus ≤ 1 (wider). `prepared_test` has content only from
b ≥ 500,010 and i ≥ 50,001. It PREPARES the rest of §3; it is not (5), and conjecture 4 stays open.

## 1. Each end statement (question 1)

| Statement | Verdict | What I re-derived |
|---|---|---|
| `address_mem` | proved as stated | 0 ≤ x < 1, P > 0 ⇒ 0 ≤ ⌊Px⌋ < P; `toNat` harmless |
| `coarsen` | proved as stated | ⌊Pb·x⌋ div b = ⌊Pb·x/b⌋ = ⌊Px⌋ for b > 0 and every real x (negative too) |
| `floor_at` | proved as stated | (i + rv)/r ∈ [v, v+1) for 0 ≤ i < r; needs P, r > 0 |
| `address_at` | proved as stated | the node (j + ru)/(Pr) has parent u (floor_at in each coordinate) |
| `small` | proved as stated | inside: \|φ\| ≤ 1 and \|mean\| ≤ 1 (triangle, b² terms / b²); outside 0 |
| `flat` | proved as stated | same floors at Pb ⇒ same φ (`Flat`) and same parent (`coarsen`) |
| `repeat_value` | proved as stated | node (j + ru)/(Pr) lies in the half-open cell of side 1/P at u/P |
| `sample` | proved as stated | `nested`: j + r·a + br·u = j + r(a + bu); node in child a of parent u; residual = child − average |
| `parent_sum` | proved as stated | `group b r` (bijection v ↔ (v div r, v mod r)); each child value r² times; any map G into a commutative monoid |
| `centered` | proved as stated | Σ_a (v_a − M) = Σ v_a − b²M = 0 (`child_sum`); times r² |
| `variance` | proved as stated | \|v − M\|² = \|v\|² + \|M\|² − 2Re(v·conj M); summed: Σ\|v\|² + b²\|M\|² − 2b²\|M\|² |
| `variance_bound` | proved as stated | Σ\|v − M\|² = Σ\|v\|² − b²\|M\|² ≤ b² |
| `input_one` | proved as stated | Σ over the mesh = Σ_u r²Σ_a\|v − M\|² ≤ P²r²b² = q²; no mesh factor |
| `prepare` | proved as stated | P = b^(m−1), P·b = b^m needs m ≥ 1 (at m = 0, b^(0−1) = 1 in ℕ); r = 2D + 1 |
| `spectral` | proved as stated, given 302, 304 | below, §6 |
| `split_gap` | proved as stated | below, §7 |
| `prepared_test` | proved as stated, given C4.85, 302, 304 | below, §7 |

Also proved as stated (read): `combine_mem`, `child_bound`, `mean_bound`, `nested`, `child_sum`. Equality in
`input_one` iff every child value has modulus one and every parent mean is zero; at b = 1 the residual is zero.
Division by zero: P, b, r > 0 are hypotheses wherever they matter (`floor_at` at P = 0 would read ⌊0⌋ = v, false
for v > 0: excluded). `prepare` allows D = 0 (r = 1, the mesh b^m itself: true and meaningful); `spectral` requires
D > 0 and m > 0.

## 2. The hinge, point (a): is `differenceTest` the record's f?

- **φ.** Record: "bounded by one and constant on the half-open squares of side b^(−m)" (a function on the torus).
  Lean: `UnitTest φ` (\|φ\| ≤ 1 on [0, 1)²) and `Flat (b^m) φ` as printed: "for z, w in [0, 1)² with ⌊b^m z₁⌋ =
  ⌊b^m w₁⌋ and ⌊b^m z₂⌋ = ⌊b^m w₂⌋, φ z = φ w". On [0, 1)² these are exactly the record's conditions.
- **Πφ.** Lean: `average (b^(m−1)) b φ u` = b^(−2)·Σ_a φ((bu + a)/b^m), at u = `address` = (⌊b^(m−1)z₁⌋, ⌊b^(m−1)z₂⌋).
  Record: the area average over the half-open parent of side b^(1−m) containing z. **They are equal for every φ
  that is `Flat (b^m)`**: the parent is the disjoint union of its b² half-open children of equal area b^(−2m); φ
  is constant on each child, with the value at the child's lower corner (that corner lies in the child, half-open
  below); so b^(2m−2)·∫_parent φ = b^(2m−2)·Σ_a b^(−2m)·φ(corner_a) = b^(−2)Σ_a φ(corner_a). Checked exactly (area
  from interval lengths) on every parent of 39 tables (`A/exact_checks.out`). **No Lean statement uses or needs
  this identity**: no integral occurs anywhere in the pull request; it is needed only for the sentence "the Lean f
  is the record's f", which is therefore on paper. Without `Flat` the two would differ (the corner mean then
  ignores the values inside the children): `Flat` is assumed in `prepare`, `spectral`, `prepared_test`.
- **Extension by zero.** Lean's f is 0 off [0, 1)², the record's lives on the torus. No statement evaluates f
  outside: `smooth`, `input`, `Centered`, `coeff` use nodes j/q with j < q; `test` uses `Strips.points`
  (fractional parts, in [0, 1)²). So the extension is invisible.
- **G.** Record: complex, bounded by one, depending only on the first r digits in the two slots. Lean: any
  G : ℤ → ℂ with \|G_j\| ≤ 1 on the window (indexed by the sample integer j, t_j = (j + ξ)/N injective): wider.
  The digit dependence is needed only by the translation step (third paragraph), not here.
- **Answer.** On [0, 1)², under `UnitTest` and `Flat (b^m)`, the Lean f is pointwise the record's f = φ − Πφ (the
  equality of averages on paper, above). On paper only: that equality; the torus/periodic reading; the integral
  form of "mean zero on each parent" (Lean has only the sample form on aligned meshes).

## 3. Point (b): addresses

⌊P·(i + r·v)/(P·r)⌋ = v for 0 ≤ i < r, P, r ≥ 1: 2,352 exact cases; the parent of a fine address by integer division
(⌊Pb·x⌋ div b = ⌊Px⌋): 9,680 rationals including negative x, and on the meshes Pbr: fine floor = x div r, parent =
x div (br) on 2,250 nodes. The cast `toNat` changes only negative floors, i.e. points outside the square.

## 4. Points (c), (d): size, flatness, multiplicities, cancellation

\|residual\| ≤ 2 everywhere (attained in the limit \|φ\| = 1 with mean of modulus 1 opposite); `flat` keeps
`Flat (P·b)`: this is the sentence "Πφ keeps the cell condition" that C4.85's entry recorded as written by both
referees and not in Lean: **it is now in Lean**. On the mesh q = P·b·r, node r(bu + a) + j (a < b, j < r) is in child a
of parent u by the half-open floors (a node on a cell edge, j = 0, belongs to the cell above/right) and carries
child(u, a) − average(u); each child holds exactly r² nodes; every parent sum is zero. All verified exactly on 152
aligned cases, 151,710 nodes, b = 1..4, m = 1..3, r ∈ {1, 2, 3, 5}, complex rational tables (378 parents with
non-real means). **The unaligned mesh**: b = 2, one parent, values 1 and −1 on the halves: the node mean is 1/3 on
the 3-mesh (also 1/5, 1/7 on the 5- and 7-mesh, 0 on even meshes). It is excluded because `centered` and
`input_one` are stated only on meshes P·(b·r), i.e. multiples of P·b = b^m (here 3 is not a multiple of 2).

## 5. Point (e): variance

Σ_a\|v_a − M\|² + b²\|M\|² = Σ_a\|v_a\|² for complex values (re-derived in §1; exact on every parent of my tables).
Mean square ≤ 1 for all P, b, r (not the 4 that \|f\| ≤ 2 gives); equality on 24 balanced cases, never above one.

## 6. Point (f): `prepare`, `spectral`

P = b^(m−1), r = 2D + 1, q = P·(b·r) = (2D + 1)b^m = `meshSize` (re-derived; m ≥ 1 needed). Then:
- coeff(0, 0) = 0: 304's `individual` at k = 0 (height 0, bound 8π·0/P = 0), needing 0 < P, L, D, D ≤ PL,
  `Centered`, `Small`; D ≤ q from C4.84's `compatible` (2D < q). (302's `dc` would give it directly.)
- Σ_{|k|∞≤D} \|coeff\|² ≤ input ≤ 1: 302's `energy` (0 < D ≤ q) and `input_one`.
- low at T = radius = ⌊b^(m/3)⌋: 304's `low_energy`: ≤ (4πT/P)²·input ≤ (4πT/P)²; T ≤ b^(m/3), so
  (4πT/P)² ≤ 16π²·b^(2m/3)·b^(2−2m) = **16π²·b^(2−4m/3)**. 16π² = (4π)²·1: the 64π² of 304's `digit_weighted` is
  (8π)², from \|f\| ≤ 2; the factor 4 is saved by input ≤ 1. The Lean step uses `radius_scale` ((8πT/P)² ≤
  64π²b^(2−4m/3)) divided by four: correct. The box `box (radius + 1)` is exactly |k|∞ ≤ b^(m/3), closed
  (`mem_radius`), whether or not b^m is a cube.
- Own control (`A/spectral_checks.out`, 57 cases, b ≤ 8, m ≤ 4, D ≤ 2, node values exact, characters at 60 digits,
  error below 1e−50): coeff(0, 0) = 0 exactly; total ≤ input ≤ 1; low ≤ (4πT/P)²·input; largest low/(16π²b^(2−4m/3))
  8.4e−4. At these sizes the bound exceeds 1 (no content): a sanity check of the statements, not of the constant.

## 7. Point (g): `split_gap`, `prepared_test`; the exponent and the room

**split_gap.** ⌈100/γ⌉ ≤ i ⇒ γi ≥ 100; 100γ < c ⇒ ci > 100γi; `split_upper` (C4.80): ci < m + 1. So m > 100γi − 1
≥ 9,999, m ≥ 1 (indeed m ≥ 10,000). And 2 − 4m/3 < 2 − (400γi − 4)/3 = (10 − 400γi)/3 ≤ −10γi ⇔ 10 ≤ 370γi: true.
**Room**: the hypotheses give 2 − 4m/3 ≤ −(400/3 − 1/30)·γi ≈ −133.3γi (exact parameter points: largest ratio
−133.37, `A/exact_checks.out`); the statement keeps −10γi, 13 times less in the exponent. Only 100γ < c is used of
the `min` (the 1 − 4c part is not), and c > 0 is implied.

**What §3 needs of the low modes.** In (6) the low modes contribute at most Σ_low \|F̂\|² (the inner averages are in
[0, 1]); the high modes Σ\|F̂\|²·O(b^(−γi)); all is then ≤ O(b^(−γi)) and the square root gives b^(−γi/2) in (5).
So the low sum must be O(b^(−γi)): 16π²b^(−10γi) ≤ b^(−γi) as soon as b^(9γi) ≥ 16π², i.e. at every admissible
point (b^(9γi) ≥ 2^900). Enough, with enormous room. The record's own O(b^(2−2m/3)) is also enough there
(2 − 2m/3 ≤ (8 − 200γi)/3 ≤ −66γi): the sharper Bessel exponent is not needed by §3. The record's count loses the
factor b^(−2m/3) by summing (individual bound)² over ≍ b^(2m/3) modes; Bessel bounds the sum by one such square.

**The seven conclusions of `prepared_test`** (H₂, `UnitTest φ`, `Flat (b^m) φ`, m = ⌊ci⌋, D = `cutoff`):

| # | Conclusion | From | Beside §3 |
|---|---|---|---|
| 1 | F := poly D a = smooth q D f | 302 `as_poly` | "Convolve f … writing the result as F", for the finite F; its polynomial form used by (6) and by "a polynomial test … of degree at most 2D" |
| 2 | \|F\| ≤ 2 | C4.85 `product_smoothing` (sup bound) with `small` | "‖F‖∞ ≤ 2" |
| 3 | ℓ¹-Lipschitz 8πD | C4.85 `product_smoothing` | "‖∇F‖∞ ≪ D" |
| 4 | a(0, 0) = 0 | `spectral` ← 304 `individual`, `centered` | the k = 0 case of the fifth paragraph ("f has mean zero on each parent") |
| 5 | Σ_{|k|∞≤D}\|a\|² ≤ 1 | `spectral` ← 302 `energy`, `input_one` | "Use Σ\|F̂\|² ≤ 4": stronger constant |
| 6 | Σ_{|k|∞≤⌊b^(m/3)⌋}\|a\|² ≤ 16π²b^(−10γi) | `spectral` ← 304 `low_energy`, `radius_scale`; `split_gap`; monotonicity of b^x, b ≥ 1 | "The total contribution of these modes is O(b^(2−2m/3))": explicit, stronger |
| 7 | \|test(F) − test(f)\| ≤ (64 + 36π²)b^(−γi/2), all \|G_j\| ≤ 1 | C4.85 `product_smoothing` (→ C4.82 `fine`, C4.84) with `small`, `flat` | "The change in the expectation is O(b^(−γi/2)) by §2.4" |

**What §3 still needs** (point (h), not here): the individual bound O(\|k\|∞b^(1−m)) is NOT among the conclusions (it
is 304's `individual`, unused except at k = 0; the end statement bounds sums only); the translation average (third
paragraph: H, end loss, G unchanged off O(b^(−γi)), Taylor), Cauchy–Schwarz, \|A\|² as a test of degree 2D and norm
four, freezing and unfreezing, Pr(J) → w/\|I\|, (4) applied (308 is offered for some of this), identity (6), the high
modes, the combination, the square root, (5) itself, (1); the identification of any sampled mean or sampled
coefficient with an integral; the record's convolution (Lean's F is C4.85's finite node sum and its coefficients are
tent × SAMPLED coefficients of f, not f̂ or F̂).

## 8. Hypotheses stronger than needed

`prepared_test`: 0 < c (implied by 100γ < c, γ > 0); i ≤ d, d ≤ b/10, N ≥ b^((1−c+6γ)d) serve only conclusion 7
(via C4.82's `fine`); conclusions 1, 4, 5 need only b ≥ 2, D ≥ 1, m ≥ 1, `UnitTest`, `Flat`; 6 needs in addition
γi ≥ 100 and 100γ < c; 2 and 3 need only `Small f` and 0 < D ≤ q (C4.85's `sup_bound`, `lipschitz`, given C4.84
only). `input_one` uses `UnitTest` only at the b² child corners of each parent; `centered`, `parent_sum` need no
bound at all. `spectral`: b ≥ 2 serves `compatible` and `radius_scale`. Nothing is weaker than needed: `Flat (P·b)`
is necessary for the multiplicities to give cancellation (values varying inside a child break it).

## 9. Dependence

Of **302**: the definition `coeff`; theorems `as_poly` (in `prepared_test`) and `energy` (in `spectral`). Nothing
else (not `contracts`, `vanishes`, `recovery`, `energy_four`, `dc`). Of **304**: definitions `combine`, `Centered`,
`input`, `low`, `radius`, `Idx`; theorems `group`, `size` (elementary, in `PCGrid`, using no theorem of 302: a
bijection v ↔ (v div L, v mod L), read), `low_energy`, `individual` (at k = 0 only), `radius_scale` (all three in
`spectral`). Of **C4.85**: `Small`, `InSquare`, `Flat`, `smooth`, `test`, `node_in`, `product_smoothing`. Of
**C4.84**: `meshSize`, `compatible`. Of **C4.80**: `splitIndex`, `split_upper`, `cutoff`, `level`. Definitions only
of C4.81 (`nodes`, `point`, `poly`), C4.78 (`box`, `height`), C4.76 (`window`), C4.82 (`points`; its `fine` enters
through `product_smoothing`). Nothing of C4.72 to C4.75, C4.77, C4.79, C4.83 directly.
**Without 302** (and so without 304's theorems, which import it): the 20 theorems other than `spectral` and
`prepared_test` stand, given `group` and `size`; `spectral` and `prepared_test` fall. **Without 304's `low_energy`, `individual`, `radius_scale`**: all
but `spectral` and `prepared_test` stand. **Without C4.82** (and so the chain C4.80, C4.81 behind `fine`): conclusion
7 falls; 2 and 3 survive through C4.85's `sup_bound`, `lipschitz`. `split_gap` needs only C4.80's `split_upper`
(an elementary fact on the natural floor).

## 10. Range and content (the assignment's paragraph on the range)

`prepared_test`: H₂ forces 100γ < min(c, 1 − 4c) ≤ 1/5, γ < 1/500, i ≥ ⌈100/γ⌉ ≥ 50,001, b ≥ 10·⌊b/10⌋ ≥ 10d ≥
500,010. There conclusion 6 is ≤ 16π²·500010^(−1000) ≈ 10^(−5696.8) and conclusion 7 ≤ 10^(−282.3) (`A/sizes.out`):
content at every admissible point, **none at a reachable size**. Generic statements: `address_mem` … `input_one`,
`prepare` for all P, b, r ≥ 1 (input ≤ 1 is below the trivial 4 always); `spectral` for b ≥ 2, m, D ≥ 1, its low
bound below the trivial 1 (its own total) only when b^(4m/3−2) > 16π²: from m ≥ 7 at b = 2, m ≥ 5 at b = 3, 4,
m ≥ 4 at 5 ≤ b ≤ 12, m ≥ 3 at 13 ≤ b ≤ 1984, m ≥ 2 from b ≥ 1985, never at m = 1.

## 11. The nine common questions

1. Proved as stated: §1 (by reading every line of statements and proofs).
2. The object: e(x) = exp(2πix) via C4.81 (`character`); the sampled coefficient uses conj(character) (the
   minus sign); normalisations: Πφ by b², `input` by q², `test` by #W, `sampled` by q²; the low box closed
   |k|∞ ≤ b^(m/3) as the record's "At |k|∞ ≤ b^(m/3)"; grid and shift those of C4.85/C4.82 (`window ξ N (1/2) (1/4)`,
   `points (level b i c)`). Πφ: §2.
3. Hypotheses as printed (log lines for `prepared_test`): 2 ≤ b, 0 < c, 0 < γ, 100γ < min c (1 − 4c),
   ⌈100/γ⌉₊ ≤ i, i ≤ d, d ≤ b/10, b^((1−c+6γ)d) ≤ N, any ξ, `UnitTest φ`, `Flat (b^splitIndex c i) φ`. They hold
   together (c = 1/5, γ = 1/1000, i = d = 10⁵, b = 10⁶, N = b^((0.806)d), φ = 0 or the sign products of §4). The
   record's §1 gives the first eight (with its example T = ⌈100/γ⌉ and "b sufficiently large" made b ≥ 10d); §3's
   first paragraph gives the last two.
4. Constants re-derived: 2, 1, r², 16π² = (4π)², −10γi (room −133.3γi), 64 + 36π² (C4.85's), 8πD (C4.85's).
5. Claim rules: §12.
6. Contributed controls (`check.py`, read, not run): its counts re-derived by hand: 6 (b, m) pairs × kinds (3, 3, 3,
   2, 2, 3) × 4 values of r = 64 cases; nodes 39·n² per kind summed = 46,800; fine corners 4·n² per kind = 4,800;
   16 balanced cases with input one; 32 spectral cases (r = 3, 5; D = (r−1)/2; its DFT normalisation equals
   tent × sampled; its low test t³ ≤ b^m equals |k|∞ ≤ b^(m/3)); the unaligned mean 1/3. Reproduced in kind with my
   own tables and code (not its numbers case by case): exact parts all, spectral part at 60 digits on 57 own cases.
7. Differences: Πφ by corner values (same object for `Flat` φ, identity on paper); parent mean zero by samples on
   aligned meshes (narrower; integral form not here); G any multiplier ≤ 1 (wider); Σ\|a\|² ≤ 1 (explicit constant,
   stronger than 4); low sum 16π²b^(2−4m/3) and 16π²b^(−10γi) (explicit constant, stronger exponent); F the finite
   smoother with sampled coefficients (a different object, as in C4.85); f zero off the square (no effect).
8. §13.
9. Nothing that should stop the recording.

## 12. The rules of claim 305 (issue, read only)

Half-open boundaries and terminating expansions: met (floors throughout; nodes on child edges belong above; corners
j = 0 in `floor_at` and in my checks). m = 1, b = 2: met (allowed in the generic statements; in `check.py`; mine).
Nontrivial complex means: met (`variance` over ℂ via Re(v·conj M); 378 non-real means in my tables). Constant table:
met (input 0). Zero-mean table with unit input energy: met (balanced, input exactly 1). Repeated nodes per child:
met (r² in `parent_sum`). Unaligned mesh: met (1/3 reproduced; excluded by the mesh form P·(b·r)). Exact rational
sums against child averages: met (`check.py` and mine). Stop conditions: unequal multiplicity on the claimed mesh,
NOT triggered; cancellation only global, NOT triggered (every parent); real data assumed, NOT triggered; a mesh
factor lost, NOT triggered (input ≤ 1 for every P, b, r); equality of a discrete mean with an integral required,
NOT triggered (no integral anywhere; the area-average identity is not used). Translation and high modes kept
separate: met. All rules met.

## 13. What the record may state

"In Lean (pull request 306, given 302 and 304 and, for three conclusions, C4.85): for a complex φ with |φ| ≤ 1 on
[0, 1)², constant on the half-open squares of side 1/(Pb), and f = φ minus the equal-weight mean of its b² child
values on each half-open parent of side 1/P (zero off the square; for such φ the record's area average Πφ, on
paper): |f| ≤ 2, f keeps the cells, on every mesh P·b·r each child holds exactly r² nodes so that the node values of
f sum to zero on every parent, and the node mean of |f|² is at most one; with P = b^(m−1), r = 2D + 1 (b ≥ 2, m,
D ≥ 1) the finite smoother of C4.85 has a(0, 0) = 0, Σ_{|k|∞≤D}|a|² ≤ 1 and Σ_{|k|∞≤b^(m/3)}|a|² ≤ 16π²b^(2−4m/3);
under the hypotheses of `equation_two` (from b ≥ 500,010, i ≥ 50,001) these hold with 16π²b^(−10γi), together with
C4.85's sup, Lipschitz and smoothing bounds for the same F." **Must not state**: (5), (6), the translation step, the
high modes, the individual coefficient bound as part of this entry, any identification of a sampled mean or
coefficient with an integral, that F is the record's convolution, content at a reachable size, anything on
conjecture 4 beyond "open". In target B step (3) what is left after this: the translation average and its cost,
the square as a polynomial test and (4) with freezing (claimed: 308, 309), identity (6) with Lean's torus mean, the
high-mode bound, the assembly into (5).

## 14. Lean files and the compile report

Read in full: `DCAddress` 52, `DCResidual` 50, `DCNodes` 55, `DCVariance` 47, `DCMesh` 56, `DCRecord` 55 lines; 22
theorems (5 + 4 + 6 + 3 + 2 + 2), 6 definitions. Scan of rule 5 (and `set_option`, `attribute`, `instance`): no hit.
The compile report: all six files exit 0, no warning; axioms the standard three, `nested` [propext] only (a subset).
**Its printouts (`logs/Check306.log`) agree with my reading of the sources statement by statement**, including
`prepared_test` (the `let` bindings print as `have`), `Flat` as quoted in §2, `split_gap`, `variance`; the report's
ordinary-mathematics lines agree with mine. `group`, `size`, `radius_scale`, `low_energy`, `individual`, `energy`,
`as_poly`, `split_upper`, `node_in`, `box`, `height` checked against their printouts in the logs of this batch and of
C4.78, C4.80, C4.85.

## 15. Files, not checked, own conduct

Files in `A/`: `FIRST.md`, `exact_checks.py`/`.out`, `spectral_checks.py`/`.out`, `sizes.out`. M4 runs in my own
folder, nice 19, one at a time after a busy count, foreground under two minutes; nothing of mine left running. Not
checked: 302 and 304 (given); `check.py` case by case. Rule breaches of my own: none known.
