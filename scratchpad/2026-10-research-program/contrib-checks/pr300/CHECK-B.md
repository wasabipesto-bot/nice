# Pull request 300 (`product-smoothing`, claim 299): referee B

Lean not compiled by me. Method B: the objects rebuilt from their definitions with a program of my own,
`B/ps_check.py`, whose output is `B/out_full.txt` (run on the M4, exit 0, empty error stream). Positions, nodes,
cell indices, strips and `Far` are exact rationals. Weights and sums are computed in decimal arithmetic at 80
digits: the sine by its Taylor series to 10^-78, π by Machin's formula. The arithmetic error is below 10^-70:
- the closed-form kernel agrees with the expanded sum to 1.1·10^-73;
- the weights sum to one within 1.3·10^-71;
- direct q² sums agree with the sums grouped by cell to 4.3·10^-77.

`B/FIRST.md` was written before I read the proofs. I read the compile report (`compile-2026-12-31/REPORT.md`)
and `logs/Check300.log` after writing it. I take the statements of 294 and 298 as given and do not referee them.

## Verdict

**All seven statements are PROVED AS STATED**: `sup_bound`, `lipschitz`, `same_floor`, `local_error` and
`grid_error` (generic), and `record_error` and `product_smoothing` (given `fine` of 294 and 298).
- B: every case I computed confirms them. I found no error, no gap, no counterexample and no hypothesis that
  nothing satisfies.
- Their differences from the three sentences of §3 that they stand beside are listed under question 7: a
  different object F, explicit constants, and a wider G and f. None of them is an error.
- `record_error` and `product_smoothing` apply only from b ≥ 500,010 and i ≥ 50,001:
  - 100γ < min(c, 1 − 4c) ≤ 1/5 gives γ < 1/500;
  - so i ≥ ⌈100/γ⌉ ≥ 50,001, and d ≤ ⌊b/10⌋ gives b ≥ 10i;
  - there γi ≥ 100, so the bound is at most 419.31·b^(−50) < 10^(−282).
  Nothing at that size was computed, and nothing can be: those two are tested only through the generic
  statements they apply.

## 1. Proved as stated? (own computations, sizes, exactness)

- **`sup_bound`.** Direct q² sums, 13 pairs (D, q) from (1, 1) to (24, 49), x in {0, 1/2, 1/3, −2/7, 5/4,
  355/113, 999/1000}. With oscillating flat data, max |F| = 2.000000000 (reached at D = q = 1, where F equals
  the datum). Constant data of modulus 2 gives 2·mass² = 2 to 10^-71.
- **`lipschitz`.** 2,912 pairs (z, w), with displacements from 10^-12 to 1, one coordinate or both.
  - Adverse data f_j = 2·sgn(W_j(z) − W_j(w)) turns the bound into 2Σ|ΔW| ≤ 8πD|Δ|₁.
  - The largest ratio 2Σ|ΔW|/(D|Δ|₁) is **6.7034** (D = q = 5, x = 1/2, Δ = (10^-12, 0)), against 8π = 25.133.
  - Flat oscillating data: largest |ΔF|/(D|Δ|₁) = 6.2874. Per coordinate, Σ|Δw|/(D|Δx|) ≤ 3.3517 (298's 4π).
  - For D ≥ 3 and q > D the ratio settles near 4.5 to 5.5 (D = 24, q = 49: 5.4648).
- **`same_floor`.** Exhaustive in exact rationals: B ∈ {1, 2, 3, 5}, q ∈ {7, 12, 30}, five values of ρ, every
  x in a grid of step 1/(5qB) plus x = a/B ± ρ and ± 2ρ: **305,021 pairs (x, node), 0 failures**. B = 1: 0.
  Ties: at q = 32, ρ = 1/16, z₁ = 5/32 the nodes 3/32 and 7/32, at distance exactly ρ, are `Far`, as the ≥
  in `Far` says.
- **`local_error`.** 13 configurations (B, D, q, ρ), B from 1 to 5. For each:
  - points: every coordinate in {a/B + sρ : s = 0, ±1/2, ±1, ±3/2, ±2, 10^-6}, plus k/12 + 1/997, 1 − ρ/2
    and 1 − 2ρ, all pairs;
  - data: four kinds (2·i^k, 2·e(rational phase), rational points of modulus ≤ 2, the constant 1 + i);
  - up to 3,721 points per datum.
  At every point off the strips, the program checks in exact arithmetic that every node within circle
  distance < ρ in a coordinate lies in the cell of z, and checks |F − f| ≤ 4(m₁ + m₂) ≤ 64/(Dρ).
  - The largest |F − f|·Dρ is **0.6688** (B = 2, D = q = 3, ρ = 1/16, z = (10979/11964, 10979/11964)),
    against 64.
  - With 64/(Dρ) below 4: at D = 128, 256, 512 (q = 514, 600, ρ = 1/5) the largest is 0.403 to 0.460.
  - Constant data: error 0 (≤ 10^-77). B = 1: 9·10^-78.
- **`grid_error`.** 150 cases: nine configurations (B, D, q, ρ) × six shifted curve samples × three data.
  - Samples: R ∈ {4, 9, 16, 25}; N ∈ {50, 173/3, 61, 401/7}; ξ ∈ {0, −7/4, 3/5, 23, −1/2, 5/3}; #W from 12
    to 16; counts per third of I unequal in 3 of the 6 samples.
  - Multipliers: 1, i^j and the conjugate phase of each error (the adverse one).
  - All hold. Largest adverse ratio LHS/RHS on the curve samples: **0.0246** (B = 2, D = 256, q = 514,
    ρ = 1/5, R = 4, N = 50, ξ = 0).
  - On a constructed sample (three points by a corner of four cells, f = 2 on one cell and −2 on the other
    three, D = 512): adverse LHS 3.99999 ≤ RHS 4.625, ratio 0.865.
  - Empty sample: window(ξ = 0, N = 1) = ∅, so both means are 0 and the bound holds.
- **`record_error`, `product_smoothing`.** Not testable at their sizes. I checked how they are assembled by
  reading the Lean terms:
  - 64/(Dρ) ≤ 64·b^(−γi/2) follows from `cutoff_width` (b^(γi/2) ≤ D·b^(−m−γi/2));
  - 4·p ≤ 36π²·b^(−γi/2) follows from `fine`, with the same window, `points (level b i c) N ξ`, B = b^m and
    δ = ρ;
  - mesh compatibility: q = (2D + 1)b^m by `compatible`, and D ≤ q since 2D < q.
  64 + 36π² = 419.3058.

## 2. Is the object the record's object?

- **F.** The record's F is the convolution f ∗ (F_D ⊗ F_D) on the torus.
  - Lean's `smooth q D f` is the finite sum Σ_{j ∈ [0,q)²} w_{j₁}(z₁)w_{j₂}(z₂)f(j₁/q, j₂/q), with
    w_j(x) = `kernel D (x − j/q)`/q = |Σ_{a<D} e(a(x − j/q))|²/(Dq).
  - It is a different function. It tends to the record's F only through Riemann sums as q → ∞, which is
    neither claimed nor proved.
  - Both are trigonometric polynomials of coordinate degree < D. For the finite F that fact is not proved
    here.
- **f.** `Small`: |f| ≤ 2 on all of ℝ². `Flat B`: f(z) = f(w) whenever z, w ∈ [0,1)² have the same ⌊Bz₁⌋ and
  ⌊Bz₂⌋. This is constancy on the half-open squares of side 1/B, inside the unit square only.
  - The record's f = φ − Πφ meets both with B = b^m.
  - **Πφ keeps `Flat (b^m)`: yes.** A parent square of side b^(1−m) is the disjoint union of b² half-open child
    squares, so Πφ, and therefore f, is constant on each child square.
- **G.** Any complex numbers with |G_j| ≤ 1 on the sample, which may be chosen after f and F. This is wider
  than the record's G(t), which depends on the first r digits. Every term is bounded in absolute value, so an
  adverse G costs nothing (computed above).
- **Sample, strips, mean.**
  - `window ξ N (1/2) (1/4)` is Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉, that is t = (j + ξ)/N ∈ [1/2, 3/4).
  - `points` = ({Rt²}, {Rt³}).
  - `test` has one denominator, #W. It is 0 when W = ∅; the record's sample has about N/4 points.
  - `boundary`: closed strips, a = 0 and a = B both allowed, the union of the two coordinates counted once.
    With B = b^m and ρ = b^(−m−γi/2) these are the record's strips "within ρ of b^(−m)ℤ" in either
    coordinate, exact hits included.

## 3. Hypotheses as Lean prints them; can they hold together; does the record meet them

- **As printed in `Check300.log`:** `sup_bound`, `lipschitz`: 0 < D, D ≤ q, `Small f`. `same_floor`: 0 < B,
  x, y ∈ [0,1), ¬closeTo B ρ x, ¬Far ρ (x − y). `local_error`: 0 < D, D ≤ q, 0 < ρ, 0 < B, `Small f`,
  `Flat B f`, `InSquare z`, ¬closeTo B ρ z₁, ¬closeTo B ρ z₂. `grid_error`: the same without the point
  conditions, plus Z_j ∈ [0,1)² and |G_j| ≤ 1 for j ∈ W. `record_error`: H₂ (2 ≤ b, 0 < c, 0 < γ,
  100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ ⌊b/10⌋, b^((1−c+6γ)d) ≤ N), any ξ, cutoff ≤ q, `Small`,
  `Flat (b^m)`, |G_j| ≤ 1 on the window. `product_smoothing`: H₂, ξ, `Small`, `Flat (b^m)`.
- **They hold together** (every case computed is an instance). **The record meets them**: H₂ is §1's range
  with T = ⌈100/γ⌉ (its own example); q ≥ D is a free choice; `Small`, `Flat` and |G| ≤ 1 come from the
  first lines of §3; `InSquare` of the sample points is `in_torus`.
- **Stronger than needed** (none fails for the record): (i) `Small` everywhere, where only node and sample
  values enter; (ii) `Flat` on half-open squares, where only constancy on each OPEN square is used (a point off
  the closed strips and every node within circle distance < ρ lie in one open square; mutant (a″));
  (iii) closed strips in `local_error`: open strips would do (mutant (g); `same_floor` with open strips:
  0 failures); (iv) in `record_error` all of H₂ except 2 ≤ b serves only `fine`; (v) B | q is needed by no
  generic statement (my cases q = 3, 5, 7, 31, 33 have B ∤ q).

## 4. Constants: mutants that must fail, and room

At D = 512, q = 514, ρ = 1/5 we have 64/(Dρ) = 0.625; exact cells and positions, 80-digit sums.
- (a) Cell condition dropped (f jumps inside a cell, at x = 1/4, off both strips): |F − f| = 2.0000 and
  1.9966 > 0.625. **Fails.**
- (a′) f constant on CLOSED squares: adjacent closed squares share edges, so f is constant on [0,1)². The
  hypothesis is stronger and **cannot fail** (room).
- (a″) Cells (a/B, (a+1)/B]: max |F − f| off the strips is 0.0023. Room.
- (b) |f| ≤ 3 (f = 3): |F| = 3. **`sup_bound` fails.**
- (c) Multiplier of modulus 2 (corner sample): 7.99997 > 4.625. **Fails.** With modulus 1: 3.99999 ≤ 4.625.
- (d) q = D − 1, f = 2, z at node 0: |F| = 2(1 + 2/D)², exactly (8, 5.5556, 3.125, 2.2756 for
  D = 2, 3, 8, 30). **Fails.**
- (e) A sample point outside the unit square: B = 1, f = 2 on the square and −2 off it (`Small`, `Flat 1`),
  z = (3/2, 1/4), which is off the strips. |F − f| = 4 > 0.625. **Fails.** In `same_floor`, x + 1 in place of
  x gives 16,476 failures.
- (f) One strip only in `grid_error`: z = (1/4, 1/2 − 10^-6) lies on strip 2 only; |F − f| = 3.992 > 0.625.
  **Fails.**
- (g) Open strips (z exactly at distance ρ from a wall): |F − f| ≤ 0.0044 ≤ 0.625. **Cannot fail** (room),
  and `same_floor` with open strips: 0 failures.
- Wraparound in `same_floor`: dropping a = B gives 1,992 failures; dropping a = 0 gives 975. A strict `Far`
  gives 0 (room).
- **8π lowered**: the largest ratio seen is 6.7034, so any constant below that fails at D = q = 5, x = 1/2.
  The room above it is a factor of 3.75.
- **64 lowered**: the largest ratio seen is 0.6688, so any constant below that fails at B = 2, D = q = 3,
  ρ = 1/16. The room is a factor of about 96. The generic argument cannot give less than 4·2·(298's tail
  constant); in my cases the far-mass ratio m·Dρ was at most 0.2496, against 8.
- **The strip constant 4 is sharp**: |F − f|/4 reaches 0.98583 (B = 2, D = q = 3, z = (31/32, 31/32)), 0.99999
  at the corner with D = 512.

## 5. The rules of the claim (issue 299), one by one

- Met: both coordinates and simultaneous hits (union counted once; 64 to 1,156 double hits per configuration);
  torus wraparound (a = 0 and a = B; both mutants fail); half-open cells and ties (`Far` ≥, `closeTo` ≤,
  consistent; wall points are on the strips); constant and oscillatory complex tests; signed shifts and
  unequal counts; an adverse multiplier (conjugate phase); direct product sums against the bounds on small
  grids; uniform constants 2, 8π, 64, 4, 64 + 36π² with no mesh or cell-count loss; a mesh compatible with the
  cutoff and the digit partition (q = (2D + 1)b^m, b^m | q, 2D < q).
- No stop condition is triggered: no extra power, no regularity across walls, no quadrature identity for step
  data (F is a finite sum), no independence of the multiplier. Scope ((5), (1), spectral, translations) kept
  separate, as the notes say.

## 6. The contributed controls (`check.py`, read, not run)

Reproduced with my own code at 80 digits, using their parameters:
- 96 curve cases (R = 8), 48 with unequal thirds, 48 with an adverse error above 10^-5: **reproduced** (96,
  48, 48). The largest adverse LHS/RHS is 0.0037.
- 64 edge cases (B = 3, D = 5, q = 33, ρ = 1/36), 60 union hits and 36 double hits: **reproduced**.
- Four points with D = 512, q = 514, ρ = 1/5, off the strips, error nonzero and below 64/(Dρ) < 1:
  **reproduced**. The error is 2.135·10^-3 at each of (1/4 or 3/4, 1/4 or 3/4).

## 7. Differences from the recorded text

- F is a finite node sum, not the convolution of §3: **narrower** (a different object).
- ‖F‖∞ ≤ 2: **equal** in statement and constant, for that F.
- ‖∇F‖∞ ≪ D, against |F(z) − F(w)| ≤ 8πD(|z₁ − w₁| + |z₂ − w₂|): **explicit constant**. For this smooth F it
  is equivalent to |∂₁F|, |∂₂F| ≤ 8πD. That is what the freezing step of §3 (O(DHβw)) and its Taylor step
  (O(Db^(−2γi)/R_*)) use.
- The change in the expectation, O(b^(−γi/2)), against (64 + 36π²)·b^(−γi/2): **explicit constant**, for every
  b in the range, given 294 and 298.
- G any numbers of modulus ≤ 1, f any `Small`, `Flat (b^m)` function, any q ≥ D, any shift: **wider**. No "error".
- **What the later steps of §3 need of F and is NOT proved here** (claimed separately, issue 301; not to be
  recorded):
  - F is a trigonometric polynomial of degree ≤ 2D in the convention of C4.81 ("a polynomial test in z of
    degree at most 2D");
  - its coefficients: for this F, F̂(k) is the Fejér factor times the discrete, aliased coefficient of f on the
    q-grid, so the record's "Smoothing does not increase any coefficient" is a separate claim for it;
  - the bound O(|k|·b^(1−m)) at small k;
  - Σ|F̂|² ≤ 4;
  - the translation average A(t, z), (6), and the rest of (5).

## 8. What the record may state, and what it must not

**May state:** for integers 0 < D ≤ q, the finite product-Fejér smoothing
F(z) = Σ_{j ∈ [0,q)²} w_{j₁}(z₁)w_{j₂}(z₂)f(j/q) of any f with |f| ≤ 2 satisfies
- |F| ≤ 2, and
- |F(z) − F(w)| ≤ 8πD(|z₁ − w₁| + |z₂ − w₂|).

If f is moreover constant on the half-open squares of side 1/B of [0,1)², then for any finite sample in [0,1)²
and any multipliers of modulus ≤ 1, the weighted mean changes by at most 64/(Dρ) + 4·(the share of the sample
in the closed union of the two ρ-strips). Under the hypotheses of `equation_two` with B = b^m, D = cutoff and
ρ = b^(−m−γi/2), it changes by at most (64 + 36π²)·b^(−γi/2), given 294's `fine` and 298. That last bound is
the first step of §3 of C4.37 (its first two paragraphs), for this finite construction in place of the
convolution, with explicit constants.

**Must not state:**
- that F is the record's convolution;
- that F is a polynomial test of degree ≤ 2D, or any bound on its coefficients;
- that "Smoothing does not increase any coefficient" holds for it;
- the translation step, (5), (1) or the transfer estimate;
- content at a reachable size (the range begins at b ≥ 500,010, i ≥ 50,001);
- `record_error` independently of 294 and 298, which are merged and NOT refereed or recorded;
- anything on conjecture 4 beyond "OPEN".

## 9. Anything that should stop the recording

Nothing in 300 itself.
- Nothing is suspicious in the six Lean files, `NOTES.md`, `check.py` or `reproduce.sh`. My rule-5 scan of the
  six files has no hit. `reproduce.sh` offers `lake exe cache get` under `GET_CACHE` and a `git archive` of two
  pinned commits: not run, and not needed.
- Recording `record_error` and `product_smoothing` must wait for 294 and 298 to be refereed and recorded. The
  five generic statements need 298 only.

## Dependence on 294, 298 and C4.72 to C4.81

- **From 298** (`Lumen.Smoothing`): definitions `weight`, `Far`, `outside`, `meshSize`; theorems
  `nonnegative`, `mass_one` (0 < D ≤ q; in `positive`, `mass`, `sup_bound`, `tensor_change`, `local_error`),
  `translation` (0 < D ≤ q; in `tensor_change`, `lipschitz`), `tail` (0 < D ≤ q, 0 < ρ; in `distant_le`,
  `local_error`), `cutoff_width` (2 ≤ b; in `record_error`), `compatible` (2 ≤ b; in `product_smoothing`).
- **From 294** (`Lumen.Strips`): definitions `closeTo`, `boundary`, `points` (`probability` through `fine`);
  one theorem, `fine` (H₂, any ξ, the arguments of question 1), only in `record_error` and through it
  `product_smoothing`.
- **From the recorded entries, definitions only, used directly:** C4.81 `nodes`, `point`, `torus`, `curve`;
  C4.80 `splitIndex`, `level`, `cutoff`; C4.76 `window`, `sample`; C4.74 `kernel`, `block` (through
  `weight`). No theorem of C4.72 to C4.81 is used directly. Through 298, C4.74's kernel and block identities and C4.81's
  `block_zero` are used. Through `fine` (294), C4.81's `equation_four` is used, and with it C4.80 back to
  C4.72.
- **If 294 were withdrawn:** `sup_bound`, `lipschitz`, `same_floor`, `local_error` and `grid_error` would
  stand, with `closeTo` and `boundary` restated as definitions. `record_error` and `product_smoothing` would
  not.
- **If 298 were withdrawn:** only `same_floor`, `ordinary`, `node_in`, `product_diff`, `split_sum`,
  `term_norm`, `four` and `in_torus` would stand, with `Far` restated. `same_floor` needs no theorem of either
  pull request.

## The compile report against my reading

`REPORT.md` (section 300) and `logs/Check300.log` print the named definitions and statements exactly as I read
them (`Flat` only on the unit square; the closed union `boundary`; `record_error` with the window and
`points (level b i c) N ξ`, right side (64 + 36π²)·b^(−γi/2)). 21 theorems by my count (6 + 3 + 3 + 4 + 2 + 3)
and the three standard axioms, as the report says. No difference.

## Rule breaches of my own

None. All computation on the M4 in my folder there, nice 19, one process at a time, busy count (0) read before
each start: two short foreground runs and one detached run (started 06:14:37 UTC, marker exit 0, one look,
output copied, the empty error file deleted there). Python on ivory only for a syntax check and one line of
arithmetic under `timeout 20`; nothing under `/tmp`. Before `FIRST.md` I read only the statements; I did not
read `pr300/A/`, `CHECK-A.md` or the checks of 294, 296, 298.
