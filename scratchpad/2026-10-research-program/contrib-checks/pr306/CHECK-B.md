# Pull request 306 (`digit-centering`, claim 305): check by referee B

Method B: derivation from the definitions first (`B/FIRST.md`, written before the proofs and the compile report
were read), then my own program `B/check_b.py` (exact Fractions and Gaussian rationals; spectral side in Decimal at
60 digits), run on the M4 (parts A and D also on ivory, seconds; outputs `B/out_ivory_AD.txt`, `B/out_m4.txt`, `B/out_m4_E.txt`, `B/out_m4_E7.txt`), then the six Lean
modules read line by line. Lean not compiled by me. I did not referee 302 or 304: their statements are taken as given.

## Verdict

**PROVED AS STATED** (all 22 theorems; for B: each named statement held on every case my programs computed, and
each Lean statement says what I derived, with the hypotheses listed below). No error, no gap, no counterexample, no
hypothesis that nothing satisfies. Differences from the recorded text (none of them an error):
1. **Narrower object, same function.** Lean's Πφ is the mean of the b² values at the children's LOWER corners, not
   an area average. For φ constant on half-open squares the two are equal (each lower corner lies in its own
   half-open child, every child has area 1/(Pb)², so P²·Σ_a (Pb)^(−2)·v_a = b^(−2)Σ_a v_a). True, on paper only;
   **no Lean statement needs it**. Hence on [0, 1)² `differenceTest b m φ` is the record's f = φ − Πφ (on paper).
2. **Cancellation is a statement on samples.** "f has mean zero on each parent" (§3, fifth paragraph) is an integral
   statement; Lean proves the SAMPLE sum over each parent vanishes on every mesh P·(b·r), r ≥ 1 (`centered`), which
   is what `low_energy` of 304 consumes. The integral form is not in Lean (it follows by the same identity, on paper).
3. **Wider in G and in f's domain:** any multiplier with |G_j| ≤ 1 on the sample (the record: G depends on the first
   r digits); f is defined on ℝ² and is 0 off [0, 1)² (no statement evaluates it there: nodes and the points
   `Strips.points` lie in [0, 1)²).
4. **`prepared_test` is not (5).** It is a package of finite facts about one polynomial F, the finite smoother of
   C4.85 applied to f on the mesh (2D + 1)b^m. Its low-sum conclusion stands beside the first and last sentences of
   §3's fifth paragraph, with a stronger exponent; nothing of the translation, the freezing, (6), the high modes or
   the square root is in it.

## Statement by statement (namespace `Lumen.DigitCenter`; printouts of `compile-2026-12-31b` agree with my reading)

| statement | what it says (Lean hypotheses) | B's verdict |
|---|---|---|
| `address_mem` | 0 < P, z ∈ [0,1)²: (⌊Pz₁⌋, ⌊Pz₂⌋) as naturals lies in {0..P−1}² | proved as stated |
| `coarsen` | 0 < b, any reals x, y: ⌊Pb·x⌋ = ⌊Pb·y⌋ ⇒ ⌊Px⌋ = ⌊Py⌋ (via ⌊⌊Pb·x⌋/b⌋ = ⌊Px⌋) | proved as stated |
| `floor_at` | 0 < P, r; i < r: ⌊P·(i + rv)/(Pr)⌋ = v (i = 0 included: edge nodes) | proved as stated |
| `address_at` | the node combine r u j of mesh P·r has parent address u | proved as stated |
| `small` | 0 < P, b, UnitTest: \|residual\| ≤ 2 on ℝ² | proved as stated (sharp value 2 − 2/b², room) |
| `flat` | 0 < b, Flat(Pb) φ ⇒ Flat(Pb) residual | proved as stated |
| `repeat_value` | Flat P φ: φ at node r·u + j of mesh P·r equals φ at the corner u/P | proved as stated |
| `sample` | on mesh P·(b·r) the node r(bu + a) + j of parent u carries child(u,a) − average(u) | proved as stated |
| `parent_sum` | Σ over the (br)² nodes of parent u of G(f) = r²·Σ_a G(v_a − M_u), any G into a commutative monoid | proved as stated |
| `centered` | 0 < P, b, r, Flat(Pb) φ ⇒ `Centered P (b·r)` residual | proved as stated |
| `variance` | Σ_a\|v_a − M\|² + b²\|M\|² = Σ_a\|v_a\|², complex, no hypothesis on φ | proved as stated |
| `variance_bound` | UnitTest, u a parent: Σ_a\|v_a − M\|² ≤ b² | proved as stated |
| `input_one` | 0 < P, b, r, Flat(Pb), UnitTest: mean of \|f\|² over the (Pbr)² nodes ≤ 1 | proved as stated; equality iff \|φ\| = 1 on every cell and every M_u = 0 |
| `prepare` | 2 ≤ b, 0 < m, any D: Small, Flat(b^m), Centered(b^(m−1), (2D+1)b), input on meshSize ≤ 1 | proved as stated |
| `spectral` | 2 ≤ b, 0 < m, 0 < D, UnitTest, Flat(b^m): coeff(0,0) = 0; Σ_{\|k\|∞≤D}\|coeff\|² ≤ 1; low at radius ≤ 16π²b^(2−4m/3) | proved as stated, given 302 (`energy`) and 304 (`individual`, `low_energy`, `radius_scale`) |
| `split_gap` | 0 < γ, 100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ i ⇒ m = ⌊ci⌋₊ > 0 and 2 − 4m/3 ≤ −10γi | proved as stated |
| `prepared_test` | H₂ (the hypotheses of `equation_two`), UnitTest, Flat(b^m), m = ⌊ci⌋: the seven conclusions | proved as stated, given 302, 304, C4.85 (`product_smoothing`) |

Also read and held: `combine_mem`, `child_bound`, `mean_bound` (namespace `Lumen.DigitCenter`), `nested` (axioms:
propext only, per the compile report), `child_sum`. Scan of the six files for the brief's rule-5 tokens: no hit.
Imports: `PCScale` only, then the chain DCAddress → DCResidual → DCNodes → DCVariance → DCMesh → DCRecord.

## The hinge (assignment point (a)): is `differenceTest` the record's f?

Clause by clause. φ "bounded by one" ↔ `UnitTest φ` (|φ| ≤ 1 on [0, 1)²: the record's φ lives on the torus,
represented on [0, 1)²: same). "constant on the half-open squares of side b^(−m)" ↔ `Flat (b^m) φ` (as printed: for
z, w in [0, 1)² with equal ⌊b^m z₁⌋ and ⌊b^m z₂⌋, φ z = φ w): same. Πφ "its average on each parent square of side
b^(1−m)" ↔ `average (b^(m−1)) b φ (address (b^(m−1)) z)`: the corner mean; equal to the area average for flat φ
(proof above; my program: the mean of the r² node values of each child equals the corner value, and the
centre-sampled average equals the corner average on 20/20 tables; the upper-corner average differs on 20/20).
P = b^(m−1) needs m ≥ 1 (Lean's natural subtraction makes P = 1 at m = 0, and then P·b = b ≠ b^0): every statement
that uses differenceTest assumes 0 < m, and `split_gap` supplies it. **On [0, 1)², the Lean f is the record's f**
(given the corner/area identity, on paper). Off [0, 1)² Lean's f is 0 and the record's f is not defined there; not
used. The record's G is a digit test; Lean allows any |G_j| ≤ 1 (wider; C4.85's own conclusion).

What `prepared_test` is beside §3: (i) F = smooth q D f and F = poly D a: the finite F of C4.85 is a polynomial of
coordinate degree ≤ D whose coefficients are the `coeff` of 302 (so the F̂(k) of (6), for this F, ARE these numbers,
once the torus mean of Lean is identified with the integral: on paper); (ii) Small F ↔ "‖F‖∞ ≤ 2"; (iii) Lipschitz
8πD ↔ "‖∇F‖∞ ≪ D"; (iv) the test bound ↔ "the change in the expectation is O(b^(−γi/2))" (ii)-(iv) are C4.85's,
now applied to this f; (v) a(0,0) = 0 ↔ "f has mean zero" (sampled); (vi) Σ|a|² ≤ 1 ↔ "Σ|F̂|² ≤ 4" (stronger by 4);
(vii) the low sum ≤ 16π²b^(−10γi) ↔ "The total contribution of these modes is O(b^(2−2m/3))" (stronger). **What §3
still needs**: the translation by h (H, the end loss, the test G unchanged off a strip), the Taylor step, the
Cauchy–Schwarz step, |A|² as a polynomial test (308 offered), the freezing and unfreezing in t, (6) as an identity,
the high modes |k|∞ > b^(m/3), the combination and the square root, i.e. (5); and the individual bound "O(|k|∞b^(1−m))"
is not restated here (it is 304's `individual`).

## What my programs tested (all exact unless stated; counts from the output files)

- **Addresses** (ivory, seconds): 5,460 node and offset identities (⌊P·j/q⌋ = ⌊j/(br)⌋, ⌊Pb·j/q⌋ = ⌊j/r⌋, coarsening,
  ⌊P(i + rv)/(Pr)⌋ = v) over P ≤ 6, b ≤ 5, r ≤ 4, all j: 0 failures. Coarsening ⌊⌊Pb·z⌋/b⌋ = ⌊Pz⌋ on 13,575
  rationals in [−60, 121): 0 failures; 4,500 had a negative floor (a natural cast would send them to 0: only off the
  square, where `residual` never reads `address`).
- **Residual** (M4): 54 tables (P ∈ {1,2,3}, b ∈ {2,3,4}; complex Gaussian rationals of modulus ≤ 1, real, constant):
  |f| ≤ 2 always; largest |f|² 2.147, 2.596, 2.151 (b = 2, 3, 4) against the sharp (2 − 2/b²)². Aligned meshes P·b·r,
  r = 1, 2, 3: **756 parents, every parent sum exactly zero, every child met exactly r² times**; complex variance
  identity on every parent; mesh mean square = cell mean square ≤ 1 on every case.
- **Control, unaligned meshes** (Pb ∤ q, q up to 3Pb + 1): 810 cases; the parent sum is nonzero in 675 and the
  global sum nonzero in 674; the 135 others are exactly the constant tables (f ≡ 0). The notes' case (b = 2, P = 1,
  ±1 halves, q = 3): mean exactly 1/3; at q = 4: 0. The hypothesis that excludes it: the mesh is P·(b·r) in
  `centered`/`input_one` and b^(m−1)·((2D+1)b) in `prepare`/`spectral`.
- **Equality case**: five tables (b = 2, 4; P up to 3) with |φ| = 1 and every parent mean zero: mean square exactly 1.
  Conversely input = 1 forces Σ_a|v − M|² = b² on every parent, hence M = 0 and |v_a| = 1 (from `variance`).
- **Spectral, generic** (Decimal, 60 digits; π to 60 digits, e(n/q) by Taylor to 10^(−62); every coefficient square
  and sum to absolute error < 10^(−50)): 33 cases (P ≤ 10, b ∈ {2,3}, D ≤ 4): mesh mean exactly 0 and coeff(0,0) = 0
  in 33/33; Σ_{|k|∞≤D}|coeff|² ≤ input in 33/33; low(T) ≤ (4πT/P)²·input at every T ≤ D. A separable route (1-D
  transforms) agreed with the direct 2-D route to 2·10^(−59).
- **The best constant** (part E): for fixed (P, b, r, D, T) the largest low/input over ALL centred cell-constant f is
  the top eigenvalue of a (2T+1)²-dimensional Hermitian matrix (Gram matrix of the centred, cell-averaged characters,
  weighted by the tents); I computed attained witnesses by power iteration (each value is attained by an explicit f;
  the route agreed with a direct 2-D DFT of that f to 8·10^(−27), its parent sums 0 to 10^(−58)). Largest attained low/((T/P)²·input) on 12 generic cases: 4.612 (P = 64,
  b = 2, D = 60, T = 1), rising slowly with P (2.73 at P = 2); against 16π² = 157.91: room factor 34 at my sizes. Record form (P = b^(m−1), r = 2D + 1, T = radius, witness scaled to |φ| ≤ 1):
  (b, m, D) = (2, 7, 25): low 0.00440 against 16π²b^(2−4m/3) = 0.979; (3, 5, 30): 0.00294 against 0.937;
  (5, 3, 50): 0.0272 against 6.32; (6, 3, 60): 0.0197 against 4.39; all hold (q up to 26,136).
- **split_gap** (exact rationals): 585 cases (c ∈ (0, 1/4) on a grid and at both edges, γ up to 0.999999 of
  min(c, 1 − 4c)/100, i from ⌈100/γ⌉ to ten times it): m ≥ 1 and 2 − 4m/3 ≤ −10γi in all; least room 123.30·γi;
  largest (2 − 4m/3)/(γi) = −133.30. At the excluded edge 100γ = min(c, 1 − 4c) it still holds (117/117): the strict
  inequality is not needed here. Mutant: i below ⌈100/γ⌉: a failing i found for each of the 117 (c, γ).

**Mutants** (each must fail; all did, except where marked room): average at the children's upper corners (20/20
tables: parent sums nonzero); at the centres (cannot fail: same function, room); cells closed on the right, edge
nodes sent down (6/6 fail); mesh P·b·r + 1 (8/8 fail); unequal child multiplicities, 1 or 2 points per axis-cell
(3/3 fail); |φ| ≤ 2 (|f|² = 9 > 4: `small` fails; mean square 320/81 > 1: `input_one` fails); φ constant only on
half-size squares (3/3 fail); b = 2, m = 1 (P = 1) and r = 1 are inside the aligned runs: no failure, as the statements
allow; |φ| = 1 with all parent means zero: input exactly 1 (the bound is attained); the variance identity with M² in
place of |M|² (the real-data form): fails on 6/6 complex parents, holds on the real ones; centring by the global
mean only: `Centered` fails 3/3; the low constant 16π² lowered: it fails once lowered below 4.612 (the witness above) and cannot fail above it on my cases (room); P = b^m in place of
b^(m−1) in `spectral` (bound 16π²b^(−4m/3)): did NOT fail on my record-form cases (b = 2, 3, 5, 6, 7; witness ratios
1.98 to 3.86, each below 16π²/b²; b = 7, m = 3, D = 40: 2.81 against 3.22; every scaled low below 16π²b^(−4m/3)): room
at these sizes, not a pass; my cases do not show the exponent 2 − 4m/3 to be sharp.

## The nine common questions

1. **Proved as stated?** Yes, all 22 (B: on every computed case; Lean not compiled by me; the compile report gives
   exit 0, no warning, standard axioms, `nested` propext only, and its printouts agree with my reading).
2. **The record's object?** Same φ, same half-open squares (lower and left edges in), same parent (⌊b^(m−1)z⌋),
   same f on [0, 1)² (corner mean = area mean for flat φ: on paper); the coefficients are the SAMPLED coefficients of f
   on the mesh times the tents (302), i.e. the coefficients of the finite F, not f̂(k) of the record's convolution;
   the low box |k|∞ ≤ ⌊b^(m/3)⌋ is the record's set |k|∞ ≤ b^(m/3) of integer k.
3. **Hypotheses.** As printed (table above). They hold together (e.g. φ ≡ 0; the equality tables). The record meets
   them: φ of §4 (signs) is bounded by one and flat at b^(−m) (§3, first paragraph); H₂ are §1's hypotheses with
   T = ⌈100/γ⌉ ("Take for example"), d ≤ b/10 read as ⌊b/10⌋, N ≥ b^((1−c+6γ)d) (§1); D = ⌈b^(m+γi)⌉ and
   m = ⌊ci⌋ (§1's step parameters).
4. **Constants.** 2 (`small`), 1 (`input_one`, from |φ| ≤ 1 and the variance identity), 16π² = (4π)² from
   `low_energy` with input ≤ 1 (and `radius_scale`'s 64π² = (8π)² divided by four), −10γi from `split_gap`; 8πD and
   64 + 36π² are C4.85's. Each tested by a mutant above; the room: 2 vs 2 − 2/b²; 16π² vs 4.612 attained (room ≥ 34 at my sizes); −10γi vs −133.3γi.
5. **Claim 305's rules**: see below: all met.
6. **Contributed controls** (`check.py`, read, not run): its loop gives 6 (b, m) pairs × 2 or 3 kinds × r ∈ {1, 2, 3, 5}
   = 64 aligned cases, Σ q² = 1200·39 = 46,800 nodes, 1200·4 = 4,800 fine corners, 4 balanced tables × 4 = 16 unit
   energies, 32 spectral checks (r = 3, 5): reproduced by hand from its loops; the unaligned mean 1/3 reproduced by my
   program. Its spectral checks are in double precision with tolerance 10^(−10) and at b ≤ 4, m ≤ 3, where the low
   bound 16π²b^(2−4m/3) exceeds the total 1 (no content); mine reach two sizes where it has content (b = 2, m = 7: 0.979; b = 3, m = 5: 0.937).
7. **Differences from the recorded text**: the corner mean for the area mean (narrower definition, same function:
   explicit, not an error); sample cancellation for integral cancellation (narrower, sufficient for 304); any G
   (wider); Σ|a|² ≤ 1 for Σ|F̂|² ≤ 4 (explicit constant, stronger); low sum 16π²b^(2−4m/3), then 16π²b^(−10γi), for
   O(b^(2−2m/3)) (explicit constant, stronger exponent: Bessel on the parent grid saves the count of modes); the
   coefficients are those of the finite F, not of the record's F (narrower: a different F, as in C4.85).
8. **Sentence for the record** below. 9. **Stop**: nothing.

## Points (b) to (h)

- (b) The floors: re-derived and tested (above). Natural cast: only off the square; `residual` reads `address` only
  under `InSquare`.
- (c) `small`: |φ| + |M| ≤ 2 with |M| ≤ 1 by the triangle inequality (`mean_bound` uses `node_in`: the corners lie in
  the square); the sharp bound is 2 − 2/b² (room). `flat`: the address is constant on fine cells by `coarsen`.
- (d) Every node of parent u of mesh P·b·r is r(bu + a) + j, j < r (`nested`, `group`); its fine floor is bu + a
  (`floor_at`); the half-open convention is the floor (a node on an edge belongs to the cell above). Closed cells
  break it (mutant). Unaligned meshes: excluded by the form of the mesh, not by any condition on φ.
- (e) Variance: re-derived (cross term −2Re(conj M·Σv) = −2b²|M|²); complex, no mesh factor lost: each parent has
  r²·Σ_a, there are P² parents, divided by (Pbr)².
- (f) `prepare`: P = b^(m−1), L = (2D+1)·b (Lean's order (2D+1)·b; meshSize = b^(m−1)·((2D+1)b) re-derived);
  `spectral`: coeff(0,0) from `individual` at k = 0 (height 0); total by `energy` (needs 0 < D ≤ q: q = (2D+1)b^m
  > D from `compatible`); low by `low_energy` (needs D ≤ P·L: the same) then input ≤ 1. A direct route without 304
  also exists for (0,0): sampled(0) is the mesh mean, zero by `centered`.
- (g) `split_gap`: h1: 100 ≤ γi; h2: 100γi ≤ ci; h3 (C4.80 `split_upper`): ci < m + 1; so m > 100γi − 1 ≥ 99 and
  2 − 4m/3 < 10/3 − (400/3)γi ≤ −10γi as (370/3)γi ≥ 10/3. Uses only 100γ < c (not 1 − 4c) and γ > 0. What §3
  needs of the low modes: in (6) their contribution is ≤ Σ_low|F̂|² × sup of the inner average (≤ 1), and with the
  high modes' O(b^(−γi))·Σ|F̂|² ≤ O(b^(−γi)) the square root gives b^(−γi/2): any low bound ≪ b^(−γi) suffices;
  16π²b^(−10γi) is ample (the record's own b^(2−2m/3) ≤ b^(−64γi) suffices too).
- **Stronger than needed.** In `prepared_test` the low-sum conclusion needs only γ > 0, 100γ ≤ c (the edge holds:
  117/117) and ⌈100/γ⌉ ≤ i; c > 0, 1 − 4c, d, N and ξ serve only C4.85's three conclusions. `prepare` asks 2 ≤ b where
  1 ≤ b suffices for its proof (`spectral` needs 2 ≤ b through `radius_scale`). Corner sampling could equally be at
  the centres (mutant M1: same function).
- (h) Not here: (5), the high modes, the translation step, the identification of any sampled mean with an integral.

## Dependence

Used, with hypotheses as in the proofs: **302** `coeff` (with `sampled`, `multiplier`, `tent`), `as_poly` (all q, D,
f), `energy` (0 < D ≤ q). **304** `Idx`, `combine`, `group` (0 < L), `size`, `Centered`, `input`, `low`, `radius`,
`individual` (0 < P, L, D; D ≤ P·L; Centered; Small; at k = 0), `low_energy` (same without Small; T = radius),
`radius_scale` (2 ≤ b, 0 < m). **C4.85** `InSquare`, `Small`, `Flat`, `smooth`, `test`, `node_in`,
`product_smoothing` (H₂, Small f, Flat(b^m) f). **C4.84** `meshSize`, `compatible`. **C4.82** `points`. **C4.81**
`nodes`, `point`, `poly`. **C4.80** `splitIndex`, `split_upper`, `cutoff`, `level`. **C4.78** `box`, `height`.
**C4.76** `window`. Through `product_smoothing`, C4.82's `fine` and C4.84's theorems.
**If 302 were withdrawn**: `address_mem` … `prepare` stand (they use 302 for nothing); `spectral` and `prepared_test`
fall. **If 304 were withdrawn**: the modules import it, so nothing compiles as is; mathematically `address_mem` …
`prepare` use only its definitions and the reindexing lemmas `group`, `size` (elementary) and stand once those are
restated; `spectral` (all three conclusions as proved) and `prepared_test` fall. **Without C4.85's
`product_smoothing`**: only `prepared_test`'s Small F, Lipschitz and test conclusions fall.

## Size and range

Generic statements: all of `address_mem` … `prepare` hold for every P, b, r ≥ 1 (D ≥ 0). `spectral` from b ≥ 2,
m, D ≥ 1; its total 1 is below 302's trivial 4 always; its low bound is below the total 1 from m ≥ 7 (b = 2), m ≥ 5
(b = 3, 4), m ≥ 4 (b = 5 to 10), m ≥ 3 (b = 100), m ≥ 2 (b = 500,010). `prepared_test`: the hypotheses force
γ < 1/500, i ≥ ⌈100/γ⌉ ≥ 50,001 and ⌊b/10⌋ ≥ d ≥ i, so **b ≥ 500,010 and i ≥ 50,001**: content at every admissible
point (16π²b^(−10γi) ≤ 16π²·500010^(−1000)), none at a reachable size.

## Claim 305, rule by rule

Equal-weight averages on the b² children: met (`average`). Exact cancellation on all aligned meshes including
(2D+1)b^m: met (`centered` for every r ≥ 1; `prepare`). Size and flatness: met (`small`, `flat`). Variance bound giving
total squared coefficient norm ≤ 1 via 302: met (`input_one`; `spectral` via `energy`). Tied to the same finite
smoother: met (`prepared_test`: one F = smooth q D f = poly D a with the q, D, f of `product_smoothing`). Kill-rule
checks (half-open boundaries and edge nodes, m = 1, b = 2, complex means, constant table, unit-energy zero-mean table,
repeated nodes, unaligned mesh): each done by the contributor and by me. Stop conditions: unequal multiplicity on
the claimed mesh: no (exactly r²); cancellation only global: no (per parent); energy for real data only or losing a
mesh factor: no; equality of a discrete mean with an integral required: no Lean statement requires it (the corner =
area identity is used only to call the Lean f the record's f). Translation and high modes left separate: yes.

## The sentence the record may state

"For φ with |φ| ≤ 1 on [0, 1)², constant on the half-open squares of side b^(−m), m ≥ 1, the function f = φ minus
the equal-weight mean of the b² children of its parent of side b^(1−m) (which is the record's f = φ − Πφ, by an
identity on paper) satisfies in Lean: |f| ≤ 2, the same cell structure, sample sum zero in every parent on every mesh
b^m·r, mean square ≤ 1 on such meshes; and on the mesh (2D + 1)b^m the finite smoother of C4.85 applied to f is the
polynomial with coefficients `coeff` of 302, with zero constant term, Σ_{|k|∞≤D}|coeff|² ≤ 1 and
Σ_{|k|∞≤b^(m/3)}|coeff|² ≤ 16π²b^(2−4m/3) (given 302 and 304); under the hypotheses of `equation_two` with m = ⌊ci⌋
the latter is ≤ 16π²b^(−10γi), together with the three estimates of C4.85 for this f (`prepared_test`, b ≥ 500,010,
i ≥ 50,001)." **Must not state**: (5) or any step of §3 after its first two paragraphs beyond the low-mode total for
the finite F; that the coefficients are f̂(k) or the record's F̂(k); that the integral mean of f on parents is in
Lean; any content at a reachable size; anything about conjecture 4 beyond "open". Recording waits for 302 and 304.

## Rule breaches of my own

None that I know of. All computation on the M4 in my own folder there, one process at a time after a
busy count of 0; ivory ran only parts A and D (seconds). Nothing of mine is left running.
