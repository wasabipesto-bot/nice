# PR 304 `parent-cancellation`, referee A (written 2026-12-31 12:01 UTC)

Method A: every line of the six modules (366 lines) and of `NOTES.md` read; each step re-derived by hand; exact
checks of my own (`A/check_a.py`, output `A/check_a.out`, run on ivory under `timeout 20`, nice 19, a few
seconds; nothing on the M4). `A/FIRST.md` was written before the proofs were read. Lean not compiled by me.
Contributed scripts read, not run. The other referee's files not read.

## Verdict

**PROVED AS STATED**, all 23 theorems, given 302 (`contracts`, `vanishes`, `energy` and the definitions
`sampled`, `coeff`, `multiplier`) and C4.81 (`parseval`, `coords`, `weighted_cs`). No error, no gap, no
counterexample, no hypothesis that nothing satisfies. Cancellation on every parent is a HYPOTHESIS
(`Centered`) on the samples; the record derives it. The total bound 64π²·b^(2−4m/3) is right and stronger
than the record's O(b^(2−2m/3)) by the factor ≈ 4b^(2m/3). It is about the coefficients of the finite smoother
of C4.85 (multiplier × SAMPLED coefficient), not about the record's F̂.

| statement | verdict | what it is (my derivation) |
|---|---|---|
| `group` | proved as stated | Σ over `nodes (P·L)` = Σ_u∈nodes P Σ_j∈nodes L at v = j + L·u; bijection (v/L, v%L); needs L > 0 only (P = 0: both empty) |
| `split_point` | proved as stated | (j + Lu)/(PL) = u/P + j/(PL), P, L > 0 |
| `pairing` | proved as stated | Σ_u g(u)·conj(poly T hat (u/P)) = Σ_k conj(hat_k)·P²·hat_k = P²·Σ_k|hat_k|²; no condition on T |
| `bessel` | proved as stated | S := Σ_{|k|∞≤T}|hat|²: P²S ≤ Σ_u|g||poly| ≤ ½(Σ|g|² + Σ|poly|²) = ½(Σ|g|² + P²S) by `parseval` (2T < P): P²S ≤ Σ|g|² |
| `square_mean` | proved as stated | |Σ_j g_j/L²|² ≤ Σ_j|g_j|²/L² (`weighted_cs` of C4.81, weights 1/L², L > 0) |
| `decompose` | proved as stated | `on_parent`: per parent, Σ_j f·conj χ_k(u/P)·1 = conj χ_k(u/P)·Σ_j f = 0 is subtracted; swap sums: s_q(k) = L⁻²Σ_j hat_P(slice_j)(k)·conj(χ_k(j/q) − 1) |
| `diff_bound` | proved as stated | |e(θ) − 1| = 2|sin πθ| (`chord_norm`, C4.74) ≤ 2π|θ|; |θ| ≤ |k₁|j₁/q + |k₂|j₂/q ≤ 2T/P (j_i < L): 4πT/P |
| `slice_energy` | proved as stated | per offset j: (4πT/P)² × `bessel` (2T < P) |
| `separated` | proved as stated | `contracts`, `decompose`, `square_mean`, swap, `slice_energy`, regroup by `group`: low ≤ (4πT/P)²·input, any D (D = 0 included: coeff ≡ 0) |
| `full` | proved as stated | T ≤ D: box(T+1) ⊆ box(D+1), `energy`; T > D: extra modes have some |k_i| ≥ D + 1, `vanishes` |
| `low_energy` | proved as stated | 2T < P: `separated`; 2T ≥ P: `full` and 4πT/P ≥ 2π ≥ 1 (π ≥ 2 from |sin π/2| ≤ π/2); T any natural |
| `low_small` | proved as stated | input ≤ 4 from `Small`; (4πT/P)²·4 = (8πT/P)² |
| `individual` | proved as stated | one term of `low_small` at T = |k|∞; k = 0 gives coeff(0, 0) = 0 |
| `restricted` | proved as stated | |c|²·w ≤ |c|² for w ≤ 1 (also for w < 0), then a subset of box(T+1) |
| `radius_scale` | proved as stated | ⌊b^(m/3)⌋ ≤ b^(m/3); (8π·b^(m/3)/b^(m−1))² = 64π²·b^(2(m/3 − m + 1)) = 64π²·b^(2−4m/3); m > 0 makes the natural m − 1 exact |
| `mem_radius` | proved as stated | |k|∞ < ⌊x⌋ + 1 ⟺ |k|∞ ≤ ⌊x⌋ ⟺ |k|∞ ≤ x (`Nat.le_floor_iff`, x ≥ 0); exact real power, so perfect cubes are inclusive |
| `digit_low` | proved as stated | (2D+1)b^m = b^(m−1)·((2D+1)b) (m > 0); D ≤ mesh from `compatible` (C4.84, 2D < mesh, b ≥ 2); `low_small` + `radius_scale` |
| `digit_weighted` | proved as stated | the filter {|k|∞ ≤ D, |k|∞ ≤ b^(m/3)} = box(D+1) ∩ box(radius+1) by `mem_radius`; `restricted` + `digit_low` |

Also proved, read line by line: `size` (#nodes P = P²), `phase_split`, `on_parent`, `coord_bound`
(|a·x/(PL)| ≤ T/P for x < L, |a| ≤ T), `mono_box`.

## Point (a): against the fifth paragraph of §3

- "At |k|∞ ≤ b^(m/3), the coefficient is bounded by O(|k|∞ b^(1−m))" ↔ `individual` at P = b^(m−1):
  |coeff(k)| ≤ 8π·|k|∞·b^(1−m), the same shape with the explicit constant 8π, for EVERY k (the record's
  restriction is not needed; above 4π|k|∞ ≥ P the bound exceeds the trivial 2). The coefficient is that of
  the Lean F = `smooth q D f` = `poly D (coeff q D f)` (`as_poly` of 302, not used by 304 itself): multiplier
  × sampled coefficient of the node values, not f̂(k) and not the coefficient of the record's convolution.
- "Indeed f has mean zero on each parent" ↔ `Centered P L f`: the L² samples (Lu + j)/(PL), j ∈ [0, L)², of the
  half-open parent [u/P, (u+1)/P)² sum to zero (my check: each node's parent is ⌊P·x⌋, 8281 pairs, exact). This
  is a HYPOTHESIS here; the record derives an INTEGRAL mean zero from f = φ − Πφ. The two agree for φ constant on
  the half-open b^(−m) squares when the mesh is a multiple of b^m and Πφ is the equal-weight child average
  (each child sampled equally often): not proved here; it is the subject of 306. It needs q a multiple of P,
  which every statement builds in (q = P·L).
- "one can subtract the character at one corner of that parent" ↔ `on_parent`, `decompose`: the corner is the
  lower-left node u/P (the j = 0 node of that parent); the subtracted term vanishes by `Centered`. Exactly the
  record's step in discrete form; my exact check of `decompose` (below) confirms it, and its failure without
  centring.
- "Smoothing does not increase any coefficient" ↔ `contracts` of 302, used in `separated`: |coeff| ≤ |sampled|
  (the record compares F̂ with f̂). For 304 this is the right comparison: every bound is proved for the sampled
  coefficient first.
- "The total contribution of these modes is O(b^(2−2m/3))" ↔ `digit_weighted`: for real weights w_k ≤ 1 on
  box(D+1), Σ over |k|∞ ≤ D, |k|∞ ≤ b^(m/3) of |coeff|²·w_k ≤ 64π²·b^(2−4m/3). The cut at D loses nothing (coeff
  vanishes for |k_i| ≥ D). The weights of (6), W(k) = |I|⁻¹∫_I|H⁻¹Σ_h e(hβk·P′(t))|²dt, lie in [0, 1]; only
  W ≤ 1 is used; a negative weight only lowers the left side (`restricted` holds for it; my runs with weights in
  [−3, 1] agree). The identity (6) and the formula for W are NOT here (308's `torus_mean`, and paper).
- **Is 2 − 4m/3 right? Yes.** At fixed offset j the parent-grid characters are orthogonal (2T < P), so
  Σ_{|k|∞≤T}|hat_j(k)|² ≤ mean|slice_j|² (Bessel), and the factor |e(−k·j/q) − 1|² ≤ (4πT/P)² is uniform in k;
  the squared mean over the L² offsets keeps the input mean square ≤ 4: total ≤ (8πT/P)² = 64π²b^(2m/3)·b^(2−2m)
  = 64π²·b^(2−4m/3) at T = b^(m/3), P = b^(m−1). The record bounds each of the (2⌊b^(m/3)⌋ + 1)² modes by the
  worst coefficient (8πb^(m/3)b^(1−m))²: (2r+1)²·64π²r²/P² ≈ 4b^(2m/3) times more. Computed: b = 10, m = 6:
  ratio 4.04·10⁴; b = 10, m = 9: 4.004·10⁶; b = 2, m = 12: 1089 (`check_a.out`). Either exponent suffices for
  (5) (m ≥ 100γi − 1).
- What is a hypothesis here that the record derives: the cancellation (`Centered`); |f| ≤ 2 (`Small`, from
  |φ| ≤ 1); W(k) ≤ 1.

## Points (b) to (g), re-derived

- (b) `group`, `split_point`: v = L·u + j, u = v div L, j = v mod L; the first node of parent u is L·u
  (j = 0), at u/P: half-open parents. Exact over P, L ∈ 1..6: 0 failures.
- (c) `pairing`, `bessel`: as in the table. Parseval of C4.81 is printed as: for 2L < q, Σ over `nodes q` of
  |poly L a (point q j)|² = (Σ_{box(L+1)}|a|²)·q²; it is applied with q = P, L = T, a = hat P g: hypothesis met
  by 2T < P. **At 2T = P** the polynomial's grid norm is not its coefficient energy: P = 2, T = 1,
  g(u) = (−1)^{u₁}: hat(±1, 0) = 1, other modes 0, Σ|hat|² = 2 against mean square 1 (exact, `check_a.out`).
  For 2T < P, 15 random arrays: ratio ≤ 1 (equality when the box fills the grid, P = 3, T = 1).
- (d) `decompose`: exact identity in ℚ[x]/(x^q − 1) (x = e(−1/q)), 241 (case, k) comparisons over nine (P, L)
  including P = 1, L = 1, L = 5: 0 failures; with f + 1/7 (not centred) all 241 differ. L = 1: `Centered` forces
  f = 0 on the nodes. `diff_bound`: 4π = 2π·(T/P + T/P); |k₁| + |k₂| = 2T is attained at the corners of the
  box; j_i ≤ L − 1 leaves the slack T/(PL) per coordinate. `square_mean`: Cauchy–Schwarz with L² terms.
- (e) `full`, `low_energy`: the case split is complete (2T < P or P ≤ 2T); in the second, 4πT/P ≥ 2π > 1, so
  (4πT/P)²·input ≥ input ≥ low by `full` (D > 0, D ≤ PL). T > D handled by `vanishes`. T is any natural; T = 0
  falls in the first case and gives coeff(0, 0) = 0. No separation hypothesis remains.
- (f) `low_small`, `individual`: input ≤ 4·(PL)²/(PL)² = 4; one nonnegative term ≤ the sum; square roots of
  nonnegatives.
- (g) `radius b m` = ⌊b^(m/3)⌋ (real power, natural floor) = the integer cube root of b^m (checked b ≤ 11,
  m ≤ 6; perfect cubes b = 8, m = 1 and b = 2, m = 3 give 2, inclusive). Mesh: (2D+1)b^m = b^(m−1)·((2D+1)b).
  Exponent: 2(m/3 − (m − 1)) = 2 − 4m/3 (exact, m = 1..9). 64π² = (8π)².

## The nine questions

**1. Proved as stated?** Yes, all 23 (table). Read every line; each step re-derived. Compile (not mine): see
"Compile report" below.

**2. The record's object?** Same 2π convention (e(x) = exp(2πix), C4.72 `wave`), same sign as F̂ (`sampled`
uses conj(character), e(−k·z)), same closed frequency set |k|∞ ≤ b^(m/3) (`mem_radius`, real power, ≤), same
parents (side b^(1−m), P = b^(m−1) per axis, half-open, lower-left corner), the C4.85 mesh. Different: the
function (the C4.85 node sum, not the convolution) and its coefficients (multiplier × sampled, not f̂ times
the Fejér multiplier); the cancellation is on samples, assumed.

**3. Hypotheses** (as printed): `low_energy`: 0 < P, 0 < L, 0 < D, D ≤ P·L, `Centered P L f`, T : ℕ.
`individual`: the same and `Small f` (∀ z, ‖f z‖ ≤ 2). `digit_weighted`: 2 ≤ b, 0 < m, 0 < D,
`Centered (b^(m−1)) ((2D+1)b) f`, `Small f`, ∀ k ∈ box(D+1), w k ≤ 1. They hold together (f = 0; non-trivially:
any |f| ≤ 2 with zero sum in each parent, e.g. my centred rational data, L ≥ 2). The record's choices: b ≥ 2,
m = ⌊ci⌋ ≥ 1 and D = ⌈b^(m+γi)⌉ ≥ 1 (§1); |f| ≤ 2 (§3 first paragraph, |φ| ≤ 1); W(k) ∈ [0, 1] (definition in
(6)); `Centered` for f = φ − Πφ on this mesh: the record says "f has mean zero on each parent" (integral); the
sampled form is 306's `centered`, not here.

**4. Constants re-derived.** 4π (two coordinates × 2π × T/P), 8π (4π × √4), 64π² ((8π)²), exponent 2 − 4m/3:
all above. Not sharp: on the axes 2πT/P would do; j_i ≤ L − 1; the observed largest
low/((T/P)²·input) on my random centred data was 0.546 against 16π² ≈ 157.9 and |c|/(|k|∞/P) 0.368 against
8π (seven cases, 70 digits): room, not a test of sharpness (that is B's).

**5. Rules of claim 303** (issue read, read only). Data complex, bounded by two, sample mean zero on each
parent, mesh a multiple of P: met (`Small`, `Centered`, q = P·L). Individual O(|k|∞/P): met (8π). At least
O(b^(2−2m/3)) through |k|∞ ≤ b^(m/3): met, stronger. Parseval on the parent grid at fixed offset tested: met
(`bessel`, `slice_energy`). Translation and high modes separate: met. Kill rules (zero mode, signed axes and
corners, complex data, half-open edges, m = 1 and larger, exact and nonintegral cutoffs, the C4.85 mesh, a
non-cancelling control; direct vs regrouped; aliasing at the edge, separation explicit): met in the Lean by
universal statements and in `check.py` by the cases listed below. Stop rules: no mesh factor (the bounds do not
depend on L, D or q); no loss in the exponent (a gain); no change of smoother (302's `coeff`); no identification
of discrete averages with integrals; assumption distinguished from derivation (the notes' "Scope"): none
triggered.

**6. Contributed controls** (`check.py`, read, not run). Counts reproduced by hand: 38 cases (8 pairs × 4
radii + 6 digit meshes), 822 modes (8 × (1 + 9 + 25 + 49) = 672, plus 9 + 9 + 9 + 25 + 49 + 49 = 150), 14 with
2T ≥ P (10 + 4). Reproduced exactly with my own code: the regrouping (exact identity, against its double-precision
residual 6.56·10⁻¹⁶), the alias value 2 at P = 2, T = 1, and |c(1, 0)| = 191/192 at P = 96, L = 2, D = 192,
f = e(x) (sampled(1, 0) = 1, multiplier (191/192)·1), above 4π/96 = 0.1309 and 8π/96 = 0.2618. Not reproduced:
the "five strict nonzero savings" (they depend on its random data). Its digit data are child-flat and centred by
construction (value (raw − mean)/2, modulus ≤ √2).

**7. Differences from the recorded text.** Function and coefficients: those of the C4.85 smoother via 302, not
the record's F (different object; explicit). Cancellation: a hypothesis on samples, the record derives an
integral mean zero (narrower). Individual bound for all k (wider), constant 8π (explicit constant). Total:
exponent 2 − 4m/3 against 2 − 2m/3 (wider: stronger), constant 64π² (explicit constant), any real weights ≤ 1
(wider). Range: every b ≥ 2, m ≥ 1, D ≥ 1 (wider). "Smoothing does not increase any coefficient": coeff
against sampled (different comparison, adequate here). No error.

**8. What the record may state** (one sentence, given 302 and C4.81): *For positive integers P, L, D with
D ≤ PL and complex data f whose samples on the PL-mesh sum to zero in each of the P² half-open parent squares
(assumed, not derived), the coefficients c(k) of the finite product smoother of C4.85 (multiplier times sampled
coefficient, as in 302) satisfy Σ_{|k|∞≤T}|c(k)|² ≤ (4πT/P)²·(the mean of |f|² over the nodes) for every natural
T, and |c(k)| ≤ 8π|k|∞/P when |f| ≤ 2; on the mesh (2D + 1)b^m with P = b^(m−1), b ≥ 2, m ≥ 1, for any real
weights w_k ≤ 1, Σ over |k|∞ ≤ min(D, b^(m/3)) of |c(k)|²w_k ≤ 64π²·b^(2−4m/3); this is the low-mode estimate
below display (6) of C4.37 §3 for that finite construction, with the exponent 2 − 4m/3 in place of 2 − 2m/3.*
Must NOT state: that it bounds the record's F̂ or f̂; that parent cancellation is proved for φ − Πφ (306);
(6), its weights, the translation average, the high modes, (5) or (1) in Lean; a bound with content at a
reachable size of the record's range; anything on conjecture 4 beyond "open".

**9. Anything that should stop the recording?** No. Two conditions: it must be recorded as given 302 (its
`energy` carries every statement from `full` on, and `as_poly` alone makes `coeff` the coefficients of F), and
with `Centered` named as a hypothesis.

## Dependence

- **302** (unrecorded, not refereed by me): definitions `sampled`, `coeff` (and `multiplier`, `tent` through
  it); theorems `contracts` (in `separated`), `vanishes` and `energy` (in `full`, hypotheses 0 < D ≤ q). Not
  used: `as_poly`, `energy_four`, `recovery`, `mean`, `dc`. **If 302 were withdrawn**: stand untouched
  `group`, `split_point`, `size`, `pairing`, `bessel`, `square_mean`, `phase_split`, `on_parent`, `coord_bound`,
  `diff_bound`, `slice_energy`, `mono_box`, `radius_scale`, `mem_radius`; `decompose` and `restricted` need its
  definitions only; `separated` needs `contracts` (multiplier ∈ [0, 1], two lines); `full`, `low_energy`,
  `low_small`, `individual`, `digit_low`, `digit_weighted` fall with `energy` (only the branch 2T ≥ P uses it:
  under 2T < P, resp. 2|k|∞ < P and 2⌊b^(m/3)⌋ < b^(m−1), they would stand without it).
- **C4.72**: `wave`, `wave_add`. **C4.74**: `chord_norm` (|e(x) − 1| = 2|sin πx|). **C4.78**: `box`, `height`,
  `mem_box`. **C4.81**: `nodes`, `point`, `character`, `poly`, `parseval` (2L < q), `coords`, `weighted_cs`.
  **C4.84**: `meshSize`, `compatible` (b ≥ 2). **C4.85**: `Small` (definition only). Nothing of C4.73, C4.75 to
  C4.77, C4.79, C4.80, C4.82, C4.83 beyond imports.

## Hypotheses stronger than needed

`Small` on all of ℝ² where only the node values enter (|f| ≤ 2 on the nodes suffices); in `low_energy` the
hypotheses 0 < D ≤ PL serve only the branch 2T ≥ P and `Centered` only the branch 2T < P; b ≥ 2 in the digit
statements serves only `compatible` (b ≥ 1 would do with D ≤ mesh shown directly); m > 0 is needed (natural
m − 1 and the mesh factorisation). Lean's division by zero: P = 0 or L = 0 excluded wherever it matters
(`group` allows P = 0, both sides empty); D = 0 allowed in `separated` (coeff ≡ 0, trivial); q = 0 impossible.

## Size (point (h))

No record parameter occurs. The total bound 64π²·b^(2−4m/3) is below the bound 4 of `energy_four` exactly
when b^(4m−6) > 4096π⁶ (decided with rational bounds for π): never at m = 1; from m = 7 at b = 2, m = 5 at
b = 3, 4, m = 4 for 5 ≤ b ≤ 12, m = 3 for 13 ≤ b ≤ 1984 (b > 4π), m = 2 from b = 1985 on (b > (16π²)^(3/2)). The
parent-grid route (2⌊b^(m/3)⌋ < b^(m−1)) operates from m = 4 (b = 2), 3 (b = 3), 2 (b = 10). `low_energy`
says more than `full` when 4πT < P; `individual` says more than |c| ≤ 2 when 4π|k|∞ < P. At the record's
sizes (b ≥ 500,010, i ≥ 50,001, so m = ⌊ci⌋ ≥ 10,000 since ci > 100γi ≥ 10⁴): 64π²·b^(2−4m/3) ≤ 10^(−75972)
(at b = 500,010, m = 10,000; double precision, error < 0.1 in the exponent).

## Compare with the compile report

`compile-2026-12-31b/REPORT.md` and `logs/Check304.log` were present when my reading was done (listed once,
12:00 UTC). Every printed statement and definition of `Lumen.Parent` agrees with my reading above, hypothesis
for hypothesis (`b ^ (2 − 4m/3)` a real power, `radius` a natural floor of a real power, `digit_weighted` a
filter of box(D+1)). Six modules exit 0 with warnings as errors, 23 theorems on the three standard axioms;
the six source hashes in the logs equal those of the working copy (first 16 hex digits checked by me). The
report's Rule-5 scan finds no hits; mine (the brief's list plus `set_option`, `private`, `instance`,
`attribute`) found none either.

## Other

Nothing suspicious in the files: `reproduce.sh` builds through `mktemp` and offers `lake exe cache get` under
`GET_CACHE` (not run); `check.py` only computes. Not checked by me: the Lean proofs beyond reading (the compile
covers them); sharpness of 4π and mutants (B). No rule breach of my own; nothing of mine runs anywhere.
