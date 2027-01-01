# PR 336, referee B: FIRST.md (written 2027-01-01 18:03 UTC, before reading the contributed argument or proofs)

Sources used: entry C4.94 of EXPERIMENTS.md; the recorded Lean sources of `InSquare`, `Flat` (PSCells),
`nodes`, `point` (PTOrtho), `Idx`, `combine` (PCGrid), `address` (DCAddress), `UnitTest`, `child`, `average`,
`residual` (DCResidual), `differenceTest` (DCMesh), `split_gap` (DCRecord), `paired` (PRRecord), `torus`, `curve`,
`Shift.digits`, `Shift.bounded`, `empirical`, `splitIndex`, `level`; claim issue 333; the assignment's one-paragraph
account of the notes (names of the declarations, not their proofs).

## Recorded objects, as their Lean sources state them
- `InSquare z`: z.1, z.2 in [0,1). `nodes q` = range q × range q. `point q j` = (j.1/q, j.2/q).
- `combine L u j` = (j.1 + L·u.1, j.2 + L·u.2). `address P z` = (⌊P z.1⌋.toNat, ⌊P z.2⌋.toNat).
- `Flat B f`: for z, w in the square with ⌊B z.i⌋ = ⌊B w.i⌋ (i = 1, 2): f z = f w. Nothing off the square.
- `average P b φ u` = (Σ_{a ∈ nodes b} φ(point (P b) (combine b u a))) / b². Equal weights 1/b², b² corners
  ((b u.1 + a.1)/(P b), (b u.2 + a.2)/(P b)). For b = 0 it is 0 (division by zero).
- `residual P b φ z` = φ z − average P b φ (address P z) on the square, 0 off it. `differenceTest b m φ` =
  `residual (b^(m−1)) b φ` (natural subtraction: m = 0 gives P = 1).
- `paired` (C4.94): record hypotheses (2 ≤ b, 0 < c, 0 < γ, 100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10,
  b^((1−c+6γ)d) ≤ N), any ξ, `UnitTest φ`, `Flat (b^m) φ` (m = splitIndex c i), `Shift.bounded R N ξ U`:
  ‖empirical N ξ (t ↦ U(digits R t)·differenceTest b m φ (torus (curve R t)))‖ ≤ C·b^(−γi/2),
  C = (64+36π²)+(32+40π+36π²)+√(16π²+1024π+837).
- `split_gap`: under 0 < γ, 100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ i: 0 < splitIndex c i (and the second inequality).

## What would have to be true (own statement, all quantifiers)
(I) For all naturals P > 0, b > 0, every u ∈ nodes P and every φ : ℝ² → ℂ with `Flat (P b) φ` (no bound, no
measurability, nothing off the square): φ is integrable on T = [u.1/P, (u.1+1)/P) × [u.2/P, (u.2+1)/P) and
(1/vol T)·∫_T φ = average P b φ u, vol T = 1/P².
Own derivation. For x in [u.1/P, (u.1+1)/P) one has ⌊P x⌋ = u.1 and ⌊P b x⌋ = b u.1 + a.1 with
a.1 = ⌊P b x⌋ − b⌊P x⌋ ∈ {0, …, b−1} (since b⌊Px⌋ ≤ ⌊Pbx⌋ < b⌊Px⌋ + b). So T is the disjoint union over a ∈ nodes b
of the children T_a = product of [(b u.i + a.i)/(P b), (b u.i + a.i + 1)/(P b)), each of measure 1/(P b)². As
u.i < P, b u.i + a.i < P b, so T_a ⊂ [0,1)² and the corner c_a = point (P b) (combine b u a) lies in T_a and in the
square, with ⌊P b c_a.i⌋ = b u.i + a.i. For z ∈ T_a, z is in the square with the same floors, so `Flat (P b)` gives
φ z = φ(c_a). Hence φ agrees on T (everywhere, not only a.e.) with the simple function Σ_a φ(c_a)·1_{T_a}: it is
integrable on T (a.e.-strongly measurable for the restricted measure because it equals a finite combination of
indicators of measurable boxes there), and ∫_T φ = Σ_a φ(c_a)/(P b)²; dividing by 1/P² gives Σ_a φ(c_a)/b².
No limit of samples enters; only the Lebesgue measure of a box and finite additivity.
(II) For every z (torus z is in the square) and m ≥ 1 with `Flat (b^m) φ`, b ≥ 1: with P = b^(m−1), P b = b^m,
differenceTest b m φ (torus z) = φ(torus z) − mean P φ (address P (torus z)), the parent being the one that
contains torus z by the floor convention (address is in nodes P for a point of the square). m = 0: natural
subtraction gives P = 1 and P b = b ≠ b^0 = 1; but `Flat 1 φ` forces φ constant on the square, so both sides are
then φ − φ = 0 and the same identity still holds (I expect the m > 0 hypothesis to be room, not necessary, if the
flatness hypothesis is stated at b^m; if it is stated at (b^(m−1))·b it is not needed for the identity either).
(III) `five` = `paired` with the integrand's differenceTest replaced by φ(torus(curve R t)) − mean P φ (address …):
the two integrands agree at every sample point by (II), where m ≥ 1 comes from `split_gap` under the hypotheses of
`paired`; hence the same bound, same constant, same weights (`empirical`), same multiplier hypothesis.

## What would refute it / where a proof of this shape is weakest
- A parent that is not the floor parent (closed tiles, upper-right corners, `address` replaced): the value on
  internal lines would change (C4.94: sample points do hit grid lines).
- `mean` defined with a Bochner integral: if integrability on T were NOT proved, Lean's integral would be 0 and
  the identity would silently read 0 = average. Must check `flat_integrable`/`parent_integrable` have no extra
  hypothesis and that the identification really rests on them.
- Normalisation: `volume.real` of the product box must be 1/P² (measure of ℝ×ℝ is the product of Lebesgue).
- u outside nodes P: T leaves the square, `Flat` says nothing, the identity can fail; the node hypothesis is needed.
- b = 0 or P = 0: Lean conventions (division by zero) could make a statement vacuous or junk: check hypotheses.
- φ flat only at a level not dividing P b: the corner mean and the area mean differ (C4.94 computed this).
- `five`: must keep exactly `paired`'s hypotheses; any additional hypothesis (measurability, boundedness off the
  square, m > 0 as an explicit extra) would be a narrowing to report.

## Exact tests planned (own code, Fractions)
1. For P, b small, u over all nodes, φ random Gaussian-rational values on cells of side 1/(Pb) (and on the finer
   cells of a mutant level), the area integral computed independently on a common refinement by exact box areas;
   compare with the corner mean. Zero and final addresses, m = 1 and deeper (P = b^(m−1)).
2. Points on internal lines: floor parent vs the parent by closed or upper-right convention.
3. Sample identity of (III): at small b, m, R = b^(i−m), rational N, ξ, the two integrands at every sample point.
4. Mutants: closed tiles; 1/P normalisation; neighbouring parent; flatness at a level not dividing Pb; b = 1;
   m = 0; φ wild off the tile (no effect expected).
