# Pull request 300 (`product-smoothing`, claim 299): check by referee A

Written 2026-12-31 06:13 UTC. Lean not compiled by me; the Lean sources were read as statements and set beside the compile
report `contrib-checks/compile-2026-12-31/REPORT.md` and its `logs/Check300.log` (see §9). `FIRST.md` was written
before the contributed proofs were read. Own files: `pr300/A/FIRST.md`, `checks.py`, `checks.out`. No M4 run.

## Verdict

**PROVED AS STATED** (all thirteen end statements and the eight lemmas, given a clean compile and given the cited
statements of 294 and 298). No error, no gap, no hypothesis nothing satisfies. **The difference from the recorded
text is the object:** the Lean F is a finite node sum F(z) = Σ_{0≤j,k<q} w_j(z₁)w_k(z₂)f(j/q, k/q), not the
record's convolution f * (F_D ⊗ F_D). The three estimates are the three estimates of the first two paragraphs of
§3 of C4.37 for that different F, with explicit constants. What the later steps of §3 need of F (§4 below) is
NOT proved here. Since 294 and 298 are merged but not refereed or recorded, `record_error` and
`product_smoothing` may be recorded only given them (and, through 294's `fine`, given C4.80 and C4.81).

| statement | verdict | stands beside (C4.37 §3, first two paragraphs) |
|---|---|---|
| `mass` | proved as stated | (kernel mass one, implicit in ‖F‖∞ ≤ 2) |
| `sup_bound` | proved as stated | ‖F‖∞ ≤ 2, same constant, different F |
| `tensor_change` | proved as stated | the L¹ norm of the kernel's derivative, O(D) |
| `lipschitz` | proved as stated | ‖∇F‖∞ ≪ D, as an ℓ¹ Lipschitz bound with 8πD |
| `ordinary`, `same_floor` | proved as stated | "a move of at most ρ in both coordinates leaves f unchanged" |
| `distant_le`, `cost`, `local_error` | proved as stated | the same, off the strips, with 64/(Dρ) |
| `point_loss`, `grid_error` | proved as stated | "the change in the expectation …", generic form |
| `record_error` | proved as stated (given 294, 298) | "The change in the expectation is O(b^(−γi/2)) by §2.4" |
| `product_smoothing` | proved as stated (given 294, 298) | the three together for q = (2D+1)b^m |

## 1. Proved as stated? (common question 1; line by line)

Definitions as Lean prints them (log): `tensor q D z j` = w_{j₁}(z₁)w_{j₂}(z₂) with 298's
w_j(x) = |Σ_{a<D} e(a(x − j/q))|²/(Dq); `smooth` = the node sum above over `nodes q` = [0,q)², `point q j` =
(j₁/q, j₂/q); `Small f`: |f| ≤ 2 on ℝ²; `InSquare`: [0,1)²; `Flat B f`: f(z) = f(w) for z, w in [0,1)² with
⌊Bz₁⌋ = ⌊Bw₁⌋ and ⌊Bz₂⌋ = ⌊Bw₂⌋ (the half-open squares of side 1/B, unit square only); `test W Z G f` =
Σ_{j∈W} G_j f(Z_j)/#W (Lean's x/0 = 0); `distant q D x ρ j` = w_j(x) if `Far ρ (x − j/q)` else 0.

- **`mass`, `sup_bound`** (0 < D ≤ q). `split_sum`: Σ_{[0,q)²} u_{j₁}v_{j₂} = (Σu)(Σv), Fubini on a product
  set. Mass = (Σ_j w_j(z₁))(Σ_k w_k(z₂)) = 1·1 by `mass_one` of 298 twice. |F(z)| ≤ Σ tensor·2 = 2 (`weighted`,
  `positive`). Re-derived.
- **`tensor_change`**. With a = w(z₁), u = w(z₂), b = w(w₁), v = w(w₂): au − bv = a(u − v) + (a − b)v, so for
  a, v ≥ 0, |au − bv| ≤ a|u − v| + |a − b|v (`product_diff`). Summing over [0,q)² and factoring:
  (Σa)(Σ|u − v|) + (Σ|a − b|)(Σv) = Σ|u − v| + Σ|a − b| (masses of z₁ and w₂ are one) ≤ 4πD|z₂ − w₂| +
  4πD|z₁ − w₁| (`translation` of 298 twice). Re-derived; the Lean `rw` uses `mass_one` at z.1 and w.2: correct.
- **`lipschitz`**. F(z) − F(w) = Σ (tensor_z − tensor_w)·f(node); `weighted` gives ≤ 2·4πD(|Δ₁| + |Δ₂|) =
  8πD(|Δ₁| + |Δ₂|). For all real z, w (no reduction mod 1 needed). Re-derived.
- **`ordinary`** (B > 0, x, y ∈ [0,1), x not within ρ of (1/B)ℤ, some integer a with |x − y − a| < ρ). a ≤ −1:
  x < ρ + y + a ≤ ρ + y − 1 < ρ, and x ≥ 0, so |x − 0/B| ≤ ρ: contradiction (the line at 0). a ≥ 1:
  x > y + a − ρ ≥ 1 − ρ, so |x − B/B| < ρ: contradiction (the line at 1). a = 0: |x − y| < ρ. Re-derived; the
  two wrap-around cases are exactly the lines a = 0 and a = B of `closeTo`. ρ > 0 is not needed (for ρ ≤ 0 the
  hypothesis ¬Far is false).
- **`same_floor`**. If ⌊Bx⌋ < k := ⌊By⌋, then x < k/B ≤ y, so |x − k/B| ≤ y − x < ρ: x is in the strip,
  contradiction; symmetric with k := ⌊Bx⌋. Re-derived. **Ties:** a node at circle distance exactly ρ is `Far`
  (≥), so it goes to the tail; a point at distance exactly ρ from a line is `closeTo` (≤), so it is in the strip.
  Either convention alone suffices (strictness of |x − y| < ρ or of the strip's complement); both strict would
  fail. My exact test (`checks.out` part 1, 20,480 cases, B ∈ {1,2,3,4,6}, ties included): 0 failures as stated;
  0 with Far strict; 0 with closeTo strict; 20 with both strict. B = 1: floors are 0 on [0,1); trivial.
- **`cost`**. Per node: if Far in coordinate 1, tensor = distant₁·w₂ ≤ (distant₁w₂ + w₁distant₂); likewise in
  coordinate 2; otherwise both coordinates of the node are at circle distance < ρ from those of z, z is off both
  closed strips, node and z lie in [0,1)² (`node_in`, `InSquare z`), so `same_floor` twice and `Flat` give
  f(node) = f(z) and the term is 0. |f(node) − f(z)| ≤ 4 (`four`). Re-derived. A node far in both coordinates is
  charged twice: room, see §4.
- **`local_error`**. F(z) − f(z) = Σ tensor·(f(node) − f(z)) by mass one; ≤ 4·[(Σ distant₁)(Σ w₂) +
  (Σ w₁)(Σ distant₂)] = 4·(T₁ + T₂) with T = far weight ≤ 8/(Dρ) (`distant_le` = `tail` of 298 with `outside`
  unfolded: the same filter, `sum_filter`). So 4·(8 + 8)/(Dρ) = **64/(Dρ)**: 64 = 4 (oscillation of f) × 2
  (coordinates, union bound) × 8 (298's tail constant). The count is right; 32 is not reachable by this argument
  (the union bound is already T₁ + T₂ and the oscillation 4 is attained by f = ±2).
- **`point_loss`**. |g(F − f)| ≤ |F − f|; in the union of the closed strips ≤ |F| + |f| ≤ 4 ≤ 64/(Dρ) + 4
  (64/(Dρ) ≥ 0); off both, `local_error`. **`grid_error`**: sum over W and divide by #W: 64/(Dρ) +
  4·#{j ∈ W : Z_j,1 or Z_j,2 within ρ of (1/B)ℤ}/#W, which is 294's `boundary W Z B ρ` (the union counted once).
  Empty W: left side 0/0 − 0/0 = 0, right side 64/(Dρ) ≥ 0: holds. Re-derived.
- **`record_error`**. D = `cutoff` = ⌈b^(m+γi)⌉ ≥ 1; ρ = b^(−m−γi/2) > 0; B = b^m ≥ 1; Z = `points (level b i c)
  N ξ` = ({Rt_j²}, {Rt_j³}) ∈ [0,1)² (`in_torus`). `grid_error` gives 64/(Dρ) + 4p with p =
  #boundary(window, points(level), b^m, ρ)/#window, which is literally 294's `probability (level b i c) N ξ (b^m)
  ρ` (its definition: the same window `window ξ N (1/2) (1/4)`, the same `points`, the same B and δ, the same
  denominator); `fine` (H₂, ξ) gives p ≤ 9π²b^(−γi/2), so 4p ≤ **36π²**·b^(−γi/2). `cutoff_width` of 298
  (b ≥ 2, any i, real c, γ): b^(γi/2) ≤ D·ρ, since D ≥ b^(m+γi) and b^(m+γi)·b^(−m−γi/2) = b^(γi/2); so
  64/(Dρ) ≤ 64·b^(−γi/2). Sum: (64 + 36π²)·b^(−γi/2), 64 + 36π² = 419.30575843… Re-derived; the arguments of
  `boundary` here are exactly those of `fine` (R = `level b i c`, B = b^(splitIndex c i), δ = the same real power
  expression, sample = the same window). Any q ≥ D, any real ξ, any G with |G_j| ≤ 1 on the window.
- **`product_smoothing`**. Q = (2D+1)b^m: `compatible` gives b^m | Q and 2D < Q, hence D ≤ Q; then `sup_bound`,
  `lipschitz`, `record_error` at q = Q. Re-derived. b^m | Q and 2D < Q are stated, used by no estimate here.

## 2. The object (common question 2; point (a))

- **Same as the record:** the sample (integers j with t = (j + ξ)/N ∈ [1/2, 3/4), any real shift; the record
  takes 0 ≤ ξ < 1: wider); the grid mean with the sample's own count; z(t) = R_*(t², t³) mod 1 with R_* =
  b^(i−m) (natural subtraction harmless: c < 1/4 gives m ≤ i); the strips "either coordinate within ρ of b^(−m)ℤ"
  on the circle, closed (exact hits in), union counted once; ρ = b^(−m−γi/2), D = ⌈b^(m+γi)⌉; the half-open cells.
- **f:** any f with |f| ≤ 2 and `Flat (b^m)` (wider than f = φ − Πφ). **Πφ keeps `Flat (b^m)`: yes.** Equal
  floors of b^m z in both coordinates put z, w in one b^(−m) square; since b^(1−m)ℤ ⊂ b^(−m)ℤ that square lies in
  one parent square (⌊b^(m−1)x⌋ = ⌊⌊b^m x⌋/b⌋), on which Πφ is constant; φ is constant there by hypothesis; and
  |Πφ| ≤ 1, so |φ − Πφ| ≤ 2 (m ≥ 10,000 on the range, so the parents have side ≤ 1). Not in the Lean, written.
- **G:** any complex numbers of modulus ≤ 1 on the sample, correlated with the error or not (the record's G(t),
  a digit test, is a special case): wider; no independence of the multiplier is used.
- **F: a different object.** The record's F is the torus convolution; the Lean F samples f at the q² nodes. The
  three Lean estimates are the record's three for this F: `sup_bound` = ‖F‖∞ ≤ 2 (same constant); `lipschitz`
  = an ℓ¹ Lipschitz bound 8πD on ℝ² in place of ‖∇F‖∞ ≪ D (for the record's F the same Cauchy–Schwarz gives
  ∫|F_D′| ≤ 4πD/√3, i.e. 8πD/√3 per coordinate: the Lean constant is √3 larger, an explicit constant);
  `record_error` = the change O(b^(−γi/2)) with the constant 64 + 36π², with no "null set" step (off the strips
  the nodes within ρ carry exactly f(z)). Lean's F IS a trigonometric polynomial of coordinate degree ≤ D − 1
  with coefficients κ(k₁)κ(k₂)·f_q(k), κ(k) = 1 − |k|/D and f_q(k) = q^(−2)Σ_nodes f(node)e(−k·node), the DISCRETE
  coefficients of the samples of f, not f̂(k): my `checks.out` part 4 confirms the representation numerically
  (q = 12, D = 3, error 5·10^(−15), double precision) and shows |f_q(1,0)| = 0.3481 against |f̂(1,0)| = 0.3442
  for a step function. **None of this is proved in Lean.**

## 3. Hypotheses (common question 3)

- `sup_bound`, `mass`, `tensor_change`, `lipschitz`: 0 < D, D ≤ q (and `Small` for the first and last).
- `ordinary`, `same_floor`: 0 < B, x, y ∈ [0,1), ¬closeTo B ρ x, ¬Far ρ (x − y).
- `local_error`: 0 < D ≤ q, 0 < ρ, 0 < B, `Small`, `Flat B`, z ∈ [0,1)², z off both closed strips.
- `grid_error`: 0 < D ≤ q, 0 < ρ, 0 < B, `Small`, `Flat B`, Z_j ∈ [0,1)² and |G_j| ≤ 1 for j ∈ W.
- `record_error`, `product_smoothing`: H₂ = the hypotheses of `equation_two` (b ≥ 2, c, γ > 0,
  100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ ⌊b/10⌋, N ≥ b^((1−c+6γ)d)), any real ξ, q ≥ D (record_error),
  `Small f`, `Flat (b^m) f`, |G_j| ≤ 1 on the window.
- They hold together (e.g. c = 1/5, γ = 1/1000, i = d = 10⁵, b = 10⁶, N = b^((1−c+6γ)d), q = D). The record's
  own choice meets them: §1 gives 0 < c < 1/4, γ > 0, 100γ < min(c, 1 − 4c), T = ⌈100/γ⌉ ≤ i ≤ d ≤ b/10 and
  N ≥ b^((1−c+6γ)d); q is free; §3 gives |G| ≤ 1 and f = φ − Πφ (§2 above). "b sufficiently large" is not needed.
- **Stronger than needed:** in `record_error`, H₂ in full serves only `fine`; the term 64/(Dρ) ≤ 64b^(−γi/2)
  needs b ≥ 2 alone (any i, real c, γ). b^m | Q and 2D < Q in `product_smoothing` are not used by any estimate.
  The bound 2 of `Small` is a scale (any M gives 4M·(16/(Dρ) + p) and 4πMD). ρ > 0 is not needed in `ordinary`.

## 4. Constants re-derived (common question 4)

- Product mass: 1·1 = 1. ℓ¹ change 4πD(|Δ₁| + |Δ₂|) from 298's 4πD per coordinate; Lipschitz 2·4πD = **8πD**.
- **64** = 4·(8 + 8): exact count, no factor lost or gained (§1). **36π²** = 4·9π². **64 + 36π²** ∈
  [419.3057584392, 419.3057584392] (π between 3.14159265358979 and 3.14159265358980).
- Room seen on small grids (`checks.out` part 3, double precision, |mass − 1| ≤ 5.6·10^(−16)): over 514 points
  off both strips, the largest |F − f|·Dρ is 0.587 against 64; over 152 pairs the largest
  |F(z) − F(w)|/(D·ℓ¹) is 3.25 against 8π = 25.13. Room, not a pass of a mutant.

## 5. The rules of claim 299 (common question 5)

- Both coordinates, simultaneous hits: met (`boundary` is the union, counted once). Torus wraparound: met (lines
  a = 0 and a = B, `ordinary`). Half-open cell boundaries and ties: met (`Flat` by floors; ties on the safe side
  twice, §1). Constant and oscillatory complex tests, signed shifts, unequal counts, adverse multiplier: met in
  the statements (any f, any real ξ, any G); in the contributed controls by the contributor (§6).
- Uniform constants with no mesh or cell-count loss: met (64, 8π, 36π² absolute; nothing depends on q, B or #W).
  Mesh compatible with cutoff and digit partition: met (`compatible`: b^m | Q, 2D < Q), though nothing uses it.
- Stop conditions: no extra power (exactly b^(−γi/2)); no regularity across boundaries; no quadrature identity
  (F is defined as the node sum and no identity with the convolution is claimed); no independence of the
  multiplier. None triggered. Scope sentence ("the spectral representation, translations and remaining parts of
  (5) and (1) stay separate"): agreed, and it is exactly what is missing (§7).

## 6. Contributed controls (common question 6; `check.py` read, not run)

Double precision with tolerance 2·10^(−9), not 50 digits. Reproduced by me: the count of curve cases,
3·2·2·4·2 = 96; the edge counts by hand (B = 3, ρ = 1/36, eight coordinates of which six are within ρ of a line,
1/3 − ρ being a tie: 64 − 2·2 = 60 union hits, 6·6 = 36 double hits). Not reproduced: "48 uneven", "48 nonzero
adverse errors" (plausibly the 48 constant-data cases have error zero since F = f for constant f), and the four
D = 512 cases. My own checks (§4) are of the same kind and agree. `reproduce.sh` read: compile and a final
`python3 -B check.py`; `git archive` of pinned commits and an optional `lake exe cache get`; nothing out of place.

## 7. What §3 needs of F that is NOT proved here (point (a))

1. F a trigonometric polynomial of coordinate degree ≤ 2D (Lean's F has degree ≤ D − 1: true, unproved), so that
   |A|²/4 is a test of C4.81's `Bounded` form (box |k|∞ ≤ 2D: |A|² has degree ≤ 2D − 2), with its coefficients.
2. F 1-periodic in each coordinate (used in "z(t + h/N) = z(t) + hβP′(t) + … (mod 1)"): true for the node sum
   (e(a(x + 1)) = e(ax)), unproved; `lipschitz` alone is on ℝ².
3. "Smoothing does not increase any coefficient" and |f̂(k)| ≪ |k|∞b^(1−m) for |k|∞ ≤ b^(m/3): for this F the
   coefficients are κκ·f_q(k), so the needed bound is on the DISCRETE coefficients f_q(k) of φ − Πφ sampled at
   the nodes (when b^m | q, each cell holds a (q/b^m)² subgrid and the parent-mean-zero argument should go
   through, but that is a new statement, not the record's).
4. Σ|F̂(k)|² ≤ 4: by discrete Parseval and |κ| ≤ 1, provided the frequencies |k| < D are distinct mod q (2D − 1
   ≤ q; `compatible` gives 2D < Q): unproved.
5. The translation average A(t, z), the Taylor step, the freezing of t (the Lipschitz bound suffices there),
   identity (6) and the identification of C4.81's Riemann-sum mean with the integral.
These are claimed separately (issue 301) and must not be recorded from this pull request.

## 8. Dependence (point (g))

- **298 used:** `weight` (with C4.74's `kernel`, `block` and C4.72's `wave`), `nonnegative`, `mass_one`,
  `translation`, `Far`, `outside`, `tail`, `meshSize`, `compatible`, `cutoff_width` (not `record_kernel`,
  `tail_one`). 298's `mass_one` rests on C4.81's `block_zero` (its `SMGrid`).
- **294 used:** the definitions `closeTo`, `boundary`, `points`, `probability` and the theorem `fine` (H₂, ξ),
  which rests on `by_scale`, `strips`, `record_modes`, hence on C4.81's `equation_four` and C4.80's `equation_two`
  (and through them C4.72 to C4.79). Of C4.72 to C4.81 directly: definitions only (`nodes`, `point`, `torus`,
  `curve` of C4.81; `window`, `sample` of C4.76; `cutoff`, `splitIndex`, `level` of C4.80).
- **Without 294's theorems:** `mass`, `sup_bound`, `tensor_change`, `lipschitz`, `ordinary`, `same_floor`,
  `distant_le`, `cost`, `local_error`, `point_loss`, `grid_error` stand (they use only 294's definitions);
  `record_error` falls, and so does `product_smoothing` as a theorem (its first four conjuncts would stand).
- **Without 298's theorems:** only `split_sum`, `product_diff`, `term_norm`, `node_in`, `ordinary`,
  `same_floor`, `four`, `in_torus` stand (the last estimates need `mass_one`, `translation` or `tail`);
  `cost` needs only `nonnegative` (trivial) and stands too.
- **Without C4.80, C4.81's theorems:** as without 294's `fine` (record_error falls), and through 298's
  `block_zero` also `mass_one` and everything above it.

## 9. Compile report compared

The compile report's printouts (`Check300.log`: `test`, `InSquare`, `Flat`, `distant`, `tensor`, `smooth`,
`Small`, and all 21 theorems) agree with my reading of the sources hypothesis by hypothesis; my count of public
theorems is 21 (6 + 3 + 3 + 4 + 2 + 3) and of definitions 7, as printed; axioms the three standard ones.
Scan of the six files for the words of rule 5: no hits (my own grep). Its ordinary-mathematics lines agree with
mine; its "for x, y in [0, 1), x not within ρ of (1/B)ℤ and dist(x − y, ℤ) < ρ" is exactly `same_floor`.

## 10. Range and content (point (g))

H₂ forces γ < 1/500 (100γ < min(c, 1 − 4c) ≤ 1/5), i ≥ 50,001 and b ≥ 10i ≥ 500,010 (attained: b = 500,010,
i = d = 50,001, c = 1/5, γ ∈ [100/50001, 1/500)). On the whole range γi ≥ 100, so b^(γi/2) ≥ 500,010^50 and the
bound of `record_error` is at most 10^(−282.3), far below the trivial 4: content at every admissible point, none
at a size a computer reaches. The generic `grid_error` has content when 64/(Dρ) + 4p < 4.

## 11. Differences from the recorded text (common question 7)

- F a finite node sum, not the convolution: **different object** (not an error; the pull request says so).
- ‖∇F‖∞ ≪ D → ℓ¹ Lipschitz 8πD on ℝ²: **explicit constant** (periodicity not stated: see §7.2).
- O(b^(−γi/2)) → (64 + 36π²)b^(−γi/2), no threshold in b: **explicit constant**.
- G any |G_j| ≤ 1; f any `Small`, `Flat (b^m)`; ξ any real; q any ≥ D: **wider**.
- Cell condition on [0,1)² only: **equal** (the record's f lives on the torus = [0,1)²).

## 12. What the record may state (common question 8)

May state, given 294 (`fine`) and 298 (`mass_one`, `translation`, `tail`, `cutoff_width`, `compatible`) and
through `fine` C4.80, C4.81: "In Lean, for the finite node smoothing F(z) = Σ_{0≤j,k<q} w_j(z₁)w_k(z₂)f(j/q, k/q)
with 298's Fejér weights and 0 < D ≤ q: |F| ≤ 2 and |F(z) − F(w)| ≤ 8πD(|z₁ − w₁| + |z₂ − w₂|) for every f with
|f| ≤ 2; and under the hypotheses of `equation_two`, with D = ⌈b^(m+γi)⌉ ≤ q, f bounded by two and constant on
the half-open squares of side b^(−m) of [0,1)², for every multiplier of modulus ≤ 1 on the sample of I, the grid
means of G·F(z(t)) and G·f(z(t)) differ by at most (64 + 36π²)b^(−γi/2); the three estimates of the first two
paragraphs of C4.37 §3 for a finite construction that is NOT the record's convolution; range b ≥ 500,010,
i ≥ 50,001." **Must not state:** that the first step of §3 is in Lean for the record's F; that F's polynomial
form, coefficients, "smoothing does not increase any coefficient", Σ|F̂|² ≤ 4, the translation average, (6),
(5) or (1) are in Lean or follow; that the rest of §3 can be carried out with this F (not decided here);
anything about conjecture 4, which stays OPEN.

## 13. Anything that should stop the recording (common question 9)

Nothing in 300 itself. Its end statements `record_error` and `product_smoothing` must not be recorded before 294
and 298 are refereed and recorded (or only with "given 294 and 298" spelled out). Nothing suspicious in the
files read.

## Own conduct

No M4 run, no eventeo. One script of a few seconds on ivory (timeout 20, nice 19, ionice -c3, load 0.02 before);
one Python edit of my own script under the same limits. Nothing of mine left running. Nothing written outside
`pr300/A/` and this report. Not read: the other referee's files, `pr294/`, `pr296/`, `pr298/`.
