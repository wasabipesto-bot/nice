# Pull request 336 (`parent-integral`, claim 333): check by referee A

Verdicts written 18:06 UTC on 2027-01-01. Lean not compiled by me. Method A: every line of the five Lean modules
read (237 lines), each statement set beside the recorded definitions and C4.94's `paired`; the identity derived on
paper first (`A/FIRST.md`, 18:02 UTC, before the proofs were read); numbers recomputed in exact arithmetic
(`A/exact.py`, `A/exact.out`, `A/const.py`, `A/const.out`; ivory only, load read before each run, each under
`timeout 20`, a few seconds; nothing on the M4). Contributed scripts read, not run.

## Verdict

**PROVED AS STATED**, for all 20 theorems, given the recorded `Replacement.paired` (C4.94) and `split_gap`
(C4.88), taken as given and not refereed again. No error, no gap, no counterexample, no hypothesis that nothing
satisfies, no vacuous hypothesis. One piece of room (`at_torus` holds at m = 0 too) and two slips of wording in the
notes, below. This closes, for flat tests and with no error term, the identification left on paper in C4.94: the
equal-weight mean over the b² lower-left child corners equals the normalised Lebesgue integral over the half-open
parent. It says nothing about the record's convolution, the finite smoother, the original correlation, §4, (1),
or the iteration. Conjecture 4 is OPEN and nothing here decides it.

**The statement that may be recorded.** (`identification`, with `parent_integrable`, `real_area`) For naturals
P > 0, b > 0, every u ∈ {0,…,P−1}² and every φ : ℝ² → ℂ with `Flat (P·b) φ` (equal floors of Pb·z and Pb·w for z,
w in [0,1)² give equal values; nothing assumed off [0,1)², no measurability, boundedness or continuity), φ is
integrable on Q = [u₁/P, (u₁+1)/P) × [u₂/P, (u₂+1)/P), vol Q = 1/P², and (∫_Q φ)/vol Q =
b^(−2)·Σ_{a∈{0..b−1}²} φ((a₁+bu₁)/(Pb), (a₂+bu₂)/(Pb)), which is C4.88's `average P b φ u`. (`five`) Under exactly
the hypotheses of C4.94's `paired`, the same bound C₀·b^(−γi/2), C₀ = 96 + 40π + 72π² + √(16π²+1024π+837) ∈
[997.174410, 997.174411], holds with the difference φ(z) − (∫ over the half-open parent of z at level b^(m−1) of
φ)/area, m = ⌊ci⌋, z = torus(curve R t), the parent chosen by the floor (same `address` as C4.88). Range of
`five`: from b ≥ 500,010 and i ≥ 50,001, as C4.94; below the trivial bound 2 everywhere but with no content at a
reachable size (10^(−281.95) at the smallest point). The 19 other theorems are generic: they hold for every P > 0
(and b > 0 where named).

## 1. Proved as stated? (by reading every line)

- `side P j` = Ico(j/P, (j+1)/P) in ℝ; `tile P u` = side P u₁ ×ˢ side P u₂: half-open on both axes. `measurable_tile`:
  product of two Ico. Sound.
- `area` (0 < P): `volume (tile P u) = ENNReal.ofReal (1/P²)`: volume_Ico gives ofReal((j+1)/P − j/P) = ofReal(1/P);
  `Measure.volume_eq_prod`, `prod_prod`, ofReal_mul (1/P ≥ 0). Sound; volume on ℝ×ℝ is the product measure.
- `mem_side` (0 < P): x ∈ side P j ⇔ ⌊P·x⌋ = j (Int.floor, j cast ℕ→ℤ), every real x: j/P ≤ x < (j+1)/P ⇔
  j ≤ Px < j+1. For x < 0 both sides are false (a natural j is never a negative floor). Sound.
- `inside` (j < P), `in_square` (u ∈ nodes P): the tile lies in [0,1)²; (j+1)/P ≤ 1. Sound.
- `addressed` (0 < P, z ∈ tile P u): `address P z = u` (toNat of a natural cast). `corner`: point P u ∈ tile P u.
  Sound. `contains` (0 < P, InSquare z): z ∈ tile P (address P z) (floor ≥ 0 so toNat is exact). Sound.
  Together: the parent of every point of the square, boundary points included, is the one C4.88's `address`
  names, and that is the half-open tile containing it (claim 333's kill rule on boundaries: not fired).
- `refine_side` (0 < P, 0 < b): x ∈ side P j ⇔ ∃ r < b, x ∈ side (Pb) (r + bj). With y = b(Px − j): x ∈ side(Pb)(r+bj)
  ⇔ r ≤ y < r+1 and x ∈ side P j ⇔ 0 ≤ y < b; witness r = ⌊y⌋₊. Sound.
- `partition`: tile P u = ⋃_{a ∈ nodes b} tile (Pb) (combine b u a), combine b u a = (a₁ + b u₁, a₂ + b u₂):
  exactly the b² children, indexed by a ∈ {0..b−1}²; top and right edges excluded on both levels. `separate`:
  pairwise disjoint, because `addressed` at level Pb recovers a + bu and addition cancels. Sound.
- `mean P φ u` = (∫ z in tile P u, φ z) / ((volume.real (tile P u) : ℝ) : ℂ): Bochner set integral over the
  half-open tile, divided by its real volume cast to ℂ. `real_area`: = 1/P² (toReal_ofReal, 1/P² ≥ 0). Sound.
- `flat_cell` (0 < P, u ∈ nodes P, Flat P φ): φ = φ(point P u) on tile P u, pointwise (not a.e.): z and the
  corner are both in the square (`in_square`, `node_in`) and have equal floors (`mem_side`). Sound.
- `flat_integrable`: a constant is integrable on a set of finite measure; `IntegrableOn.congr_fun` with the
  pointwise EqOn on the measurable tile transfers it to φ. **No measurability of φ is needed or assumed**: the
  restricted function equals a constant everywhere on the tile. `parent_integrable` (Flat (P·b)): via `partition`
  and `integrableOn_finset_iUnion`, each child by `flat_integrable` at level Pb with `combine_mem` (C4.88).
  Integrability is PROVED from flatness alone. Sound.
- `integral_parent`: ∫_Q φ = (1/(Pb)²)·Σ_a child P b φ u a, by `integral_biUnion_finset` (measurable, pairwise
  disjoint, integrable pieces), each piece `setIntegral_congr_fun` + `setIntegral_const` = vol.real•value, vol.real
  = 1/(Pb)². Sound; a finite sum of exact integrals, no limit (kill rule: not fired).
- `identification` (0 < P, 0 < b, u ∈ nodes P, Flat (P·b) φ): mean = average: (1/(Pb)²)Σ/(1/P²) = Σ/b²
  (field_simp with P, b ≠ 0 in ℂ). Identical to my derivation in FIRST.md. Sound.
- `centered` (same hypotheses): ∫_Q residual P b φ = 0: on Q, residual = φ − mean (InSquare, `addressed`,
  `identification`), then ∫φ − vol.real·mean = 0 as vol.real ≠ 0. Sound. (Not used by `five`.)
- `at_torus` (0 < b, 0 < m, Flat (b^m) φ, any v): differenceTest b m φ (torus v) = φ(torus v) −
  mean (b^(m−1)) φ (address (b^(m−1)) (torus v)): torus v ∈ [0,1)² (Int.fract), b^(m−1)·b = b^m needs m ≥ 1
  (`Nat.sub_add_cancel`), `address_mem` (C4.88), `identification`. Sound.
- `five`: m > 0 from `split_gap` (C4.88: from hγ, hgap, hi), then `at_torus` rewrites the integrand of
  `Replacement.paired` under the binder (`simpa only`). Sound as a proof sketch; whether `simpa only` closes it is
  the compile's question (see "The compile" below).

## 2. The record's object?

Record (TRANSFER.md §3): φ "bounded by one and constant on the half-open squares of side b^(−m)", Πφ "its average
on each parent square of side b^(1−m)". Lean: `UnitTest φ` (|φ| ≤ 1 on [0,1)²), `Flat (b^m) φ` (C4.85's flatness,
floor convention: closed left and bottom), `mean (b^(m−1))` over the half-open tile of side b^(1−m), by Lebesgue
measure, normalised by its area. Since z = torus(curve R t) always lies in [0,1)², only φ on the square enters;
values off it (on or beyond the top and right edges) never enter any statement (checked: every use of φ goes
through `in_square` or `node_in`). Same object, same normalisation, same parent choice.

## 3. Hypotheses, as the Lean sources state them (compare with the log below)

`identification`: 0 < P, 0 < b, u ∈ nodes P, Flat (P*b) φ. Each is used and none is vacuous: φ = 0 satisfies all;
b = 0 would be false in Lean (average P 0 = empty sum / 0 = 0 while Flat 0 makes φ constant, mean = that constant);
u ∉ nodes P puts the tile off the square where Flat says nothing (identity fails for φ arbitrary there).
`five`: word for word the hypotheses of `Replacement.paired` (hb : 2 ≤ b, hc, hγ, hgap, hi, hid, hdb, hN, ξ,
h : UnitTest φ, ht : Flat (b^splitIndex c i) φ, hu : Shift.bounded (level b i c) N ξ U); no m > 0 hypothesis
(derived). Jointly satisfiable (e.g. c = 1/5, γ = 1/1000, i = d = 100,000, b = 10^6, N = b^(0.806 d), φ = 0,
U = 0); the record's parameters meet them for large b exactly as for C4.94.

## 4. Constants re-derived

C₀ of `five` is literally the expression of `paired`: (64+36π²) + (32+40π+36π²) + √(16π²+1024π+837) =
96 + 40π + 72π² + √(…) (the notes' form). 60-digit decimal: 419.305758… + 512.969464… + 64.899187… =
997.17441059547… ∈ [997.174410, 997.174411] (`A/const.out`). At b = 500,010, γi ≥ 100: C₀·b^(−50) ≈ 10^(−281.95).

## 5. Rules of claim 333, one by one

- Continuity or values outside the unit square: none assumed. Met.
- How parents are chosen on a boundary: unchanged (C4.88's `address`, floor; `contains`, `addressed`). Met.
- Area replaced by a limit of finite samples: no; a finite sum of exact set integrals. Met.
- Original error or sample weights lost: `empirical`, the multiplier and the constant are those of `paired`. Met.
- Integrability and correct parent area: `parent_integrable`, `real_area`. Met.
- m = 1 and deeper, zero and final addresses, internal boundaries, nonconstant complex values, negative controls
  (wrong normalisation, wrong parent): the Lean statements are general in m ≥ 1 and in u ∈ nodes P; `check.py`
  covers m = 1..3, b = 2..5 and both negative controls (read); reproduced with my own code below. Met.

## 6. The contributed controls, with my own code

`A/exact.py` (own, a non-affine complex test g(i, j) = ((i²+3j+7)/11, (ij−2i+5)/13), values 10^6 off the square;
the area integral computed by exact interval intersection over the whole L-grid, independently of the indexing
a + bu): b = 2..5, m = 1..3, P = b^(m−1): **1,036 parents, 21,546 corners** (Σ_b (1+b²+b⁴) and Σ_b b²(1+b²+b⁴), also
by hand: 21+91+273+651 and 84+819+4368+16275), area 1/P² on all 1,036, identity exact on all 1,036, child-area
normalisation fails on all 1,036, the first internal vertical boundary given to the left parent changes the mean in
all 8 cases with P > 1, `at_torus` exact at 79 points (zero address, final address, 1 − 10^(−9), internal grid
lines, a generic point). The notes' numbers are reproduced.

## 7. Mutants (and differences from the record)

- Normalisation 1/P in place of 1/P²: fails on 1,032 of 1,036 parents; it cannot fail at P = 1 (the four m = 1
  cases), where 1/P = 1/P².
- Neighbouring parent (u + (1,0)): fails on all 964 cases where it exists.
- φ flat only at a level P·b does not divide (b=2,P=1,L=3; b=3,P=3,L=6; b=2,P=2,L=6; b=4,P=1,L=6): fails on every
  parent (1/1, 9/9, 4/4, 1/1).
- b = 1: holds (one child, the parent; corner value = mean), P = 1, 2, 5. b = 0: false in Lean (above): 0 < b needed.
- Closed tiles: (1/2, 1/4) lies in two closed children at b = 2 (disjointness, `separate`, fails), and φ on a
  closed child's right edge is the neighbour's value (`flat_cell` fails). The identity's value survives (edges
  are null), but this proof does not; a final parent's closed tile would also reach x = 1, off the square.
- **m = 0 in `at_torus`: the mutant cannot fail (room, not a pass).** In ℕ, b^(0−1) = b^0 = 1 and Flat (b^0) =
  Flat 1 makes φ constant on the square; both sides are 0 (computed, b = 2, 3). `hm` is needed only for the rewrite
  b^(m−1)·b = b^m in this proof. Irrelevant to `five`, where m ≥ 1 anyway.
- A φ not integrable away from the tile: nothing changes; only IntegrableOn on the tile is used or proved.
Differences from the recorded text: none marked "error"; "explicit constant" (C₀, as C4.94); the statement is for
flat φ, which is the record's hypothesis on φ in §3, so it is not narrower there.

## 8. What the record may state, and what not

May state: C4.94's corner mean equals the Lebesgue area average over the half-open parent for every test flat at
b^(−m) (m ≥ 1), in Lean, with no error term and no measurability assumption; hence display (5) of C4.37 §3 holds in
Lean with the record's Πφ (area average), under C4.94's hypotheses and constant, for the finite smoother of C4.85.
Must not state: the record's convolution; anything for tests not flat at b^(−m); §4, (1), the stable form, the
iteration; a bound with content at a reachable size; anything on conjecture 4 beyond "open".

## 9. Anything that should stop the recording

Nothing. The Lean scan of the brief's rule 5 over the five files (my grep, including `set_option`): no hit. Counts:
20 theorems, 3 definitions (`side`, `tile`, `mean`), as the assignment says. The scripts: `check.py` computes only;
`reproduce.sh` builds in a `mktemp -d` folder it removes on exit, offers `lake exe cache get` under `GET_CACHE`,
checks a Mathlib commit; nothing else. Nothing suspicious.

## Points (a) to (h) of the assignment

(a) tiles, `mem_side`, `area`, `inside`, `in_square`, `addressed`, `corner`: sections 1, 2; parents on internal
boundaries as in C4.94 (yes). (b) b² children indexed by a ∈ {0..b−1}² through `combine`; top/right edges
excluded. (c) integrability proved from flatness alone; values off the square or on the excluded edges enter
nowhere; `average` (C4.88) is the equal-weight mean over the b² child corners point (P·b)(a + bu), divided by b².
(d) `identification`: derived first; the node hypothesis is used (it keeps the tile in the square); no limit.
(e) `centered`: the residual of C4.88 integrates to zero over each parent under 0 < P, 0 < b, u ∈ nodes P,
Flat (P·b); `at_torus` at m ≥ 1 (m = 0: room, above). (f) `five` = `paired` word for word, only the integrand
rewritten; m > 0 from `split_gap`, no extra hypothesis. (g) closes the C4.94 identification for flat tests only.
(h) section 5, 6.

## What this uses and what would stand

Recorded statements used: `Replacement.paired` (C4.94, all its hypotheses) and `split_gap` (C4.88) by `five`
only; lemmas `node_in` (C4.85), `address_mem`, `combine_mem` (C4.88) by the generic part; definitions `Flat`,
`InSquare` (C4.85), `UnitTest`, `child`, `average`, `residual`, `address`, `differenceTest` (C4.88), `nodes`,
`point`, `torus`, `curve` (polynomial-tests), `combine`, `Idx` (C4.87), `empirical` (C4.90), `Shift.digits`,
`Shift.bounded` (C4.93), `splitIndex`, `level` (finite-saving). No unrecorded earlier link (336 imports `PRRecord`
and one Mathlib module). If `paired` or `split_gap` were withdrawn, `five` falls and the other 19 stand; if
`node_in`, `address_mem` or `combine_mem` were withdrawn, the integrability and identity fall with them.

## Slips

- Notes, `five` paragraph: it lists |φ| ≤ 1 and |U| ≤ 1 "additionally" but does not restate that φ is flat at
  b^m (level b^⌊ci⌋); it is carried over from the identity's φ (flat at P·b = b^m) and is in the Lean statement
  (`ht`). Wording only.
- Notes: "this supplies the interpretation previously given on paper in C4.94" is right; the notes' "No kill rule
  fired" agrees with my reading.
- Assignment: its statements, counts (20, 3), constant and namespace are right; its mutant "1/P in place of 1/P²"
  cannot fail at P = 1, and "m = 0 in `at_torus`" cannot fail at all (room).

## What stays outside Lean

(ii) of the assignment holds: flat tests only and the finite smoother of C4.85; nothing identifies that smoother
with the record's convolution. Nothing here is the count of heads, (1), (b), (Q) or conjecture 4.

## The compile

Read at 18:07 UTC, after the verdicts above. `compile-2027-01-01c/REPORT.md` did NOT yet exist; the logs did.
`logs/ParentArea{Tile,Partition,Integral,Center,Record}.log`: each exit 0 with warnings as errors; their source
sha256 equal the working copy's (ec5ed229…, 43f4183b…, 36f0bdf9…, 6f3da2f8…, 12a9ddab…, my `sha256sum`).
`logs/Check336.log` (exit 0): the 3 definitions and 20 theorems print exactly as I read them in section 1 and 3
(`mean` with `↑(volume.real (tile P u))`; `identification`: 0 < P → 0 < b → u ∈ nodes P → Flat (P * b) φ →
mean P φ u = average P b φ u; `at_torus` with 0 < b, 0 < m, Flat (b ^ m) φ; `five` with the twelve hypotheses of
`Replacement.paired` in the same order and the same constant, only `differenceTest b m φ (torus (curve R t))`
replaced by `φ (torus (curve R t)) − mean P φ (address P (torus (curve R t)))`, P = b ^ (m − 1)). All 20 on
[propext, Classical.choice, Quot.sound]. The cited `average`, `child`, `Flat`, `InSquare`, `nodes`, `point`,
`address`, `UnitTest`, `differenceTest`, `residual`, `splitIndex`, `level`, `torus`, `curve`, `Shift.bounded`,
`Shift.digits`, `Replacement.paired`, `DigitCenter.split_gap` print as I took them. Agreement: complete; the
`simpa only` step of `five` is accepted by Lean.

## Own rule breaches

None. One run of `exact.py` stopped on an assertion of my own (a test point (1, 0) off the square at P = 1); its
traceback was overwritten, not kept.
