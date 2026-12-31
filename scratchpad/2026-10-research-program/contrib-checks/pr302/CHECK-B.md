# Pull request 302 (`smoother-spectrum`, claim 301): check B

Referee B, method B (rebuilt from the definitions, own programs, mutants). Lean not compiled by me. Written
2026-12-31 (times from `date -u`: started 11:56 UTC, `FIRST.md` written before the contributed argument was read).
Files: `B/FIRST.md`, `B/b302.py` (one file, standard library; exact arithmetic in Q(ζ_N), 80-digit Decimal for
irrational points and for the inequalities), outputs `B/poly.out`, `B/grid.out`, `B/energy.out`, `B/controls.out`.

## Verdict

**PROVED AS STATED** for all 25 statements, read as Lean statements, and confirmed on every case computed. No
error, no gap, no counterexample, no hypothesis that cannot be met. Three hypotheses are stronger than needed
(`recovery`, `column`: r > 2D where r ≥ 2D, resp. r ≥ D, suffice; `energy_four`: |f| ≤ 2 everywhere where on the
nodes suffices). The one difference from the record is the one the pull request itself declares: the
coefficients are tents times SAMPLED coefficients s_q(k), not times integral coefficients f̂(k); so the record's
"Smoothing does not increase any coefficient" (|F̂| ≤ |f̂|) is NOT what `contracts` says, and is false for the
finite F (f = e(qx): a(0) = 1, f̂(0) = 0). Different bookkeeping, not a defect, provided every later bound of §3
is stated for s_q (see Q7, point (a)). Nothing here bears on conjecture 4, which stays open.

## The statements, my reading, and the compile report

From the sources (`SSPairs` to `SSBounds`, 269 lines, read in full; 25 theorems by my count, 6 + 4 + 5 + 6 + 4;
the rule-5 scan finds nothing). Imported definitions (checked in the sources of C4.72, C4.74, C4.78, C4.81, C4.84,
C4.85): `box (L+1)` = [−L, L]² (`ShellEnergy.box K` = Icc (−(K−1)) (K−1) squared); `poly L a z` = Σ_{box (L+1)}
a(k)e(k·z); `nodes q` = {0..q−1}²; `point q j` = (j₁/q, j₂/q); `character k z` = e(k₁z₁ + k₂z₂); `weight q D x j` =
‖block D (x − j/q)‖²/D/q, `block D x` = Σ_{a<D} e(ax); `tensor`, `smooth` (node sum), `Small f`: |f| ≤ 2 EVERYWHERE.
- `tent D n` = (D − |n|)₊/D (ℕ subtraction; Lean's 0/0 = 0 at D = 0); `multiplier` = tent ⊗ tent; `sampled q f k` =
  q⁻² Σ_j f(j/q)·conj e(k·j/q); `coeff` = multiplier·sampled.
- `as_poly` (no hypothesis): smooth q D f = poly D (coeff q D f) as functions on ℝ². `contracts` (none):
  |coeff| ≤ |sampled|. `vanishes`: coeff = 0 if |k₁| ≥ D or |k₂| ≥ D. `dc`, `mean` (0 < D): coeff(0) = torusMean F =
  quadrature q f. `recovery` (2D < r, k ∈ box (D+1)): sampled r F k = coeff k. `column` (0 < D, 2D < r):
  r⁻² Σ_u tensor(u/r, j) = 1/q². `averaged_square` (0 < D ≤ q): |F(z)|² ≤ Σ_j tensor·|f_j|². `energy` (0 < D ≤ q):
  Σ_{box (D+1)} |coeff|² ≤ q⁻² Σ_j |f(j/q)|². `energy_four` (0 < D ≤ q, `Small` f): ≤ 4.
**Compile report** (`compile-2026-12-31b/REPORT.md`, looked for once after my reading, present): every 302 file
exit 0, 0 warnings; 25 axiom lines, all the three standard axioms; its printouts of `tent`, `multiplier`, `sampled`,
`coeff`, `tensor_expand`, `as_poly`, `contracts`, `vanishes`, `mean`, `recovery`, `column`, `energy`,
`energy_four` (and `Check302.log` for `as_poly`, `contracts`, `column`) agree with my reading word for word.

## Q1. Proved as stated? (B: own programs, every case computed)

Exactness: every rational-point identity decided exactly in Q(ζ_N) (reduction modulo the N-th cyclotomic
polynomial; 17,040 zero tests exact; 280 at N > 600 decided numerically at 80 digits, |x| < 10⁻⁶⁰ counted as zero: all of
them `as_poly` or mutant comparisons at the points whose N exceeds 600; I did not record their distance from the
threshold, so those 280 are numeric, not exact); inequalities at 80 digits (error below 10⁻⁷⁰ per sum;
the printed ratios pass through double precision in the formatting only).

| statement | own check | sizes | result |
|---|---|---|---|
| `as_poly` (+ `tensor_expand`, `block_line`, `kernel_line`, `complex_weight`) | direct node sum (geometric series summed by the program) against Σ τ⊗τ·s_q·e(k·z) | D = 0..5, q ∈ {0, 1, 2, D−1, D, D+1, 2D, 2D+1}, 10 data (constants 1, 2i; e(x), e(y), e(x−y), e(qx); step; Gaussian-integer pseudo-random; 1 + e(x)/2; e((D−1)(x−y))), nodes and 4 off-grid points incl. (37/5, −113/7), (1000003/3, −999/11), (−7.11, 12.03) | 2,820 comparisons (exact where N ≤ 600), 0 failures; 240 at irrational points (√2, −10π), (√2 − 123456.789, π), 80 digits: max |difference| 5.6·10⁻⁷⁴ |
| `contracts`, `vanishes` | τ ∈ [0, 1], τ(±D) = 0 | as above | hold (structural; every coefficient computed) |
| `dc`, `mean` | node mean against s_q(0); quadrature of the directly computed F on the r-grid, r > 2D | D = 1..4, 5 data | exact equality in every case |
| `recovery` | s_r of the DIRECT F values against τ⊗τ·s_q, whole box \|k\|∞ ≤ D | D = 1..4, q ∈ {1, D, D+1, 2D+1}, r ∈ {2D−2, …, 2D+1} | 12,940 coefficients; 0 failures for r ≥ 2D |
| `column` | r⁻²Σ_u tensor(u/r, j) = 1/q², every node j | same | 0 failures for r ≥ D (incl. r = 2D−1, 2D) |
| `energy`, `averaged_square` | Σ_box\|a\|² against the node mean square | D = 1..5, q ∈ {D, D+1, 2D−1, 2D, 2D+1, 3D}, 12 data | never above; equality for constants (margin 0 exactly at constant data); largest ratio for non-constant data 0.936 (D = q = 5, f = 1 + e(x)/2 = (1 + 17/100)/1.25) |
| `energy_four` | Σ ≤ 4 for node values of modulus ≤ 2 | same | holds (max 4, at 2i) |

**Largest ratio and the exact operator norm.** Σ|a|² = Σ_ρ |s_q(ρ)|²·M(ρ); my exact values of max_{ρ≠0} M(ρ):
1/2, 5/9, 5/8, 17/25 at q = D = 2..5 (= ((D−1)² + 1)/D²) and (1 − 1/D)² for every q ≥ D + 1 computed; M(0) = 1 for
q ≥ D. So the ratio is ≤ 1, = 1 only for constant node data; for mean-zero data at most ((D−1)² + 1)/D² < 1 (the
aliased case q = D is the worst); for non-constant data with a mean, the supremum is 1, not attained. The notes'
example q = D = 3, f = e(x): s(1,0) = s(−2,0) = 1, a(1,0) = 2/3, a(−2,0) = 1/3, energy 5/9: confirmed exactly.

## Q2. Is it the record's object?

The finite F of C4.85 exactly (`smooth` is imported, not redefined; `as_poly` is an equation of functions, every
real z). The 2π convention e(t) = exp(2πit) of C4.72; positive character at z, conjugate at the node (my mutant
with the signs swapped fails, Q4); normalisation q⁻², tents with D in the denominator, the §2.2 kernel F_D =
|B_D|²/D. NOT the record's F = f ∗ (F_D ⊗ F_D): the record's coefficients are τ(k₁)τ(k₂)·f̂(k); here
τ(k₁)τ(k₂)·s_q(k), with s_q the discrete coefficient of the q² node values. For a trigonometric polynomial f,
s_q(k) = Σ_{n ≡ k (mod q)} f̂(n) (aliasing); in general s_q(k) is a Riemann sum, not f̂(k) (e(qx): s_q(0) = 1,
f̂(0) = 0; my exact check: F ≡ 1 at q = D = 3). The box is closed, |k|∞ ≤ D; the edge |k|∞ = D carries zero, so the effective degree is D − 1 (the
record's F_D also has degree D − 1).

## Q3. Hypotheses, as Lean prints them; can they hold; the record's choice

As printed: `as_poly`, `contracts`, `tensor_expand`: none (all q, D, f, z, k). `vanishes`: D ≤ |k₁| ∨ D ≤ |k₂|.
`dc`, `mean`: 0 < D. `recovery`: 2·D < r, k ∈ box (D+1). `column`: 0 < D, 2·D < r. `averaged_square`, `energy`:
0 < D, D ≤ q. `energy_four`: 0 < D, D ≤ q, `Small f` (∀ z, ‖f z‖ ≤ 2). All hold together (D = 1, q = 1, r = 3).
The record's choice: D = ⌈b^(m+γi)⌉ ≥ 1 (§1, "put … D = ⌈b^(m+γi)⌉"); q = `meshSize` = (2D + 1)b^m ≥ D (C4.85
`product_smoothing`, which also gives 2D < q); r is free (any grid of order > 2D); |f| ≤ 2 from "φ bounded by one"
and |Πφ| ≤ 1 (§3, first paragraph; `Small` asks it on all of ℝ², which a residual extended by zero meets).
Necessity (my runs, Q4): D > 0 is needed in `mean` (D = 0: F ≡ 0); D ≤ q is needed in `energy` (fails at q = D − 1);
r > 2D is NOT needed in `recovery` (r = 2D suffices; r = 2D − 1 fails, at the edge |k|∞ = D only) nor in `column`
(r ≥ D suffices; r = D − 1 fails); `Small` everywhere is more than `energy_four` uses (the nodes only). Lean's
division by zero: q = 0 makes every statement without D ≤ q true with both sides 0 (`column` at q = 0: 0 = 1/0 = 0);
D = 0 makes `tent` ≡ 0 and F ≡ 0, consistent with `as_poly`; r = 0 is excluded by 2D < r.

## Q4. Constants and mutants (each must fail; a mutant that cannot fail is room)

- **Sign** (node character not conjugated, z character kept): differs from the direct F in 55 of 120 cases, max
  |difference| 1.80; it survives exactly where it must (D = 1; constants; e(qx); real node data at q ≤ 2; one more case, D = 3, q = 4, e(2(x − y)), whose node values are real). Reversing
  BOTH signs is not a mutant (k ↦ −k, the box and τ are symmetric): 120 of 120 agree — room, not a pass.
- **τ → (D + 1 − |n|)/(D + 1)**: fails in 93 of 120 (max 1.38); survives only where s_q vanishes off k = 0 (constants,
  e(qx)) or D = 1 with sparse data. **τ → (D − |n|)/q**: fails in 74 of 120 (max 1.78); identical at q = D (room: the
  two normalisations coincide there) and at D = 1 for mean-zero data.
- **q = D − 1 in `energy`**: constant 1 gives (1 + 2/D²)² = 2.25, 1.494, 1.266, 1.166 at D = 2..5, input 1: FAILS, as
  predicted. The hypothesis D ≤ q is necessary.
- **Sampled coefficients without the multiplier**: up to 9× the input at q = D (constants; k ∈ {−D, 0, D}²), 6× for
  e(x), 4.6 to 6.5× for pseudo-random data; 2 to 3.5× at q = D + 1; FAILS. The multiplier is what carries the bound.
- **r = 2D in `recovery` and `column`**: holds (room: the hypothesis r > 2D is stronger than needed). r = 2D − 1:
  `recovery` fails at the edge |k|∞ = D only (D = 1..4: 8, 16, 24, 32 edge points, none interior); r = 2D − 2 fails
  inside too. `column` holds down to r = D; r = D − 1 fails (D = q = 2, 3, 4: 1, 0.3086, 0.1406 against 1/4, 1/9,
  1/16).
- **`Small` with bound 3**: f ≡ 3, D = q = 2: energy 9 > 4: FAILS. **D = 0** in `mean`: F ≡ 0 ≠ node mean: fails.
- **A point far outside the unit square** ((1000003/3, −999/11), (−123456.789 + √2, π)): `as_poly` holds exactly / to
  5.6·10⁻⁷⁴. **D = 1**: F ≡ s_q(0) at every point, recovery and column hold for r ≥ 2, energy = |s_q(0)|² ≤ ms.

## Q5. The rules of claim 301 (`gh issue view 301`, read only)

The claim asks: (1) kill rules before proof or computation: stated in the issue, met. (2) Cover signed axes and
corners, the zero mode, D = 1, modes at the cutoff, nonreal data, q = D and a digit-compatible larger grid,
evaluation off the nodes: met by `check.py` as read (D = 1..4; q = D, 2D, 2(2D + 1) = `meshSize` at b = 2, m = 1;
data 2i, e((D−1)(x−y)), a four-mode mix, a half-cell step; three off-grid points, one negative) and by my own runs.
(3) The expansion tested against direct smoothing: met (`direct` sums the geometric series itself). (4) A deliberate
sign error and an aliasing grid: met (the sign control at q = 7, D = 3; e(3x) at q = 3; e(x) at q = D = 3). (5) Exact
normalisation, no factor in q or D in the energy or coefficient bounds: met (`contracts` factor 1, `energy` the node
mean square, `energy_four` 4). (6) Stop or narrow on loss, node-only evaluation or mismatch with the 300 operator:
met (`as_poly` at every real z, for `ProductTest.smooth` itself). (7) The parent-cell cancellation bound, the shifts
and the rest of (5) and (1) kept separate: met. The issue's targets (C4.81 convention, coordinate degree at most D,
constant coefficient kept, coefficientwise contraction, total ≤ 4 for data bounded by two): all delivered; the
contraction is against the SAMPLED coefficient, as the issue says ("via sampled Fourier coefficients"). All rules met.

## Q6. The contributed controls (`check.py`, read, not run)

Reproduced with my own code, not run: the counts 48 cases (4 D × 3 q × 4 data), 3,368 point comparisons
(Σ 4(q² + 3)) and 1,968 coefficient checks (Σ 12(2D + 1)²) recomputed; the sign control at q = 7, D = 3, f = e(x),
z = (1/7, −2/13): F = (2/3)e(1/7) exactly, and |F − (2/3)e(−1/7)| = (4/3)sin(2π/7) = 1.0424 > 0.9; e(3x) at q = D = 3:
s(0) = 1 and F(11/100, 31/100) = 1 exactly (their point (.11, .31)); q = D = 3, e(x), output grid 7: 2/3 and 1/3
exactly. Their residual 4·10⁻¹⁵ is double precision; mine are exact. Their data set is narrower than mine (no q < D,
no D = 0, no far point, no r ≤ 2D).

## Q7. Differences from the recorded text

- **Different object (declared; not an error).** Coefficients τ⊗τ·s_q, not τ⊗τ·f̂: the "Smoothing does not increase
  any coefficient" of §3 becomes |a(k)| ≤ |s_q(k)| (`contracts`); |a(k)| ≤ |f̂(k)| is FALSE for the finite F
  (e(qx) at q = D = 3: a(0) = 1 > 0 = f̂(0); for the record's piecewise-constant f, s_q is a Riemann sum).
- **Explicit constant.** "Σ|F̂|² ≤ 4" becomes Σ|a|² ≤ the node mean square of f ≤ 4 (`energy`, `energy_four`), for
  0 < D ≤ q; the record's version comes from Parseval for f̂ and needs no relation between q and D (it has no q).
- **Narrower degree statement, same use.** "degree at most 2D" for |A|² rests on F having degree ≤ D: `as_poly` with
  box (D+1) gives |k|∞ ≤ D, `vanishes` gives D − 1 (stronger).
- **Wider.** Any f : ℝ² → ℂ (only its node values matter), any real z, `as_poly` for every q, D (D = 0, q = 0
  degenerate and true: both sides zero).
- **Not here** (and not claimed): any individual coefficient bound (the fifth paragraph's O(|k|∞ b^(1−m))); the
  cancellation of the samples on parents; the translation average A; (6); (5); (1); the identification of
  `torusMean` with the integral (on paper since C4.81).

## Q8. What the record may state; what it must not

May state: "For all natural q, D and every f : ℝ² → ℂ, the finite product smoother of C4.85 is, at every real
point, the trigonometric polynomial Σ_{|k|∞≤D} τ_D(k₁)τ_D(k₂)s_q(k)e(k·z), τ_D(n) = (D − |n|)₊/D and s_q(k) the
discrete Fourier coefficient of the q² node values (sign −, factor q⁻²); its coefficients vanish for |k₁| ≥ D or
|k₂| ≥ D, have modulus at most |s_q(k)|, the constant one is the node mean (D > 0), they are recovered by sampling
on any grid of order r > 2D, and for 0 < D ≤ q their squares sum to at most the node mean square of f (at most 4 if
|f| ≤ 2); in Lean, given C4.85, C4.84, C4.81 and through them C4.72 to C4.80 (definitions and the cited
theorems); nothing about conjecture 4." Must NOT state: that the record's F (the convolution) or its coefficients
f̂ are in Lean; "smoothing does not increase any coefficient" relative to f̂; any individual coefficient bound,
(6), (5), (1), the translation average; that the rest of §3 follows; a threshold or a size.

## Q9. Anything that should stop the recording

Nothing. The `reproduce.sh` (read, not run) offers `lake exe cache get` under `GET_CACHE` and `git archive` into
`mktemp -d`; `check.py` computes only; no instruction to a reader or agent in the folder; the issue's two
coordinator comments are acknowledgements.

## Points beyond the nine

**(a) Against §3.** "|A|² is a polynomial test in z of degree at most 2D": `as_poly` + `vanishes` do the work for the
finite F (F a polynomial of coordinate degree ≤ D − 1 at every real z; the averaging and the square are 308's,
not here). (6): `as_poly` supplies the coefficients F̂(k) := a(k) for the finite F; (6) itself is not here.
"Smoothing does not increase any coefficient": NOT the same work; `contracts` compares with s_q, and the record's
comparison with f̂ is false for the finite F. "Σ|F̂|² ≤ 4": `energy_four`, the same work, for 0 < D ≤ q (met by
C4.85's mesh (2D + 1)b^m). **The hinge.** Is sampling a defect for §3? Not by itself: the argument of §3 uses f̂
only through (i) Σ|F̂|² ≤ 4 (here, for s_q) and (ii) the low-mode bound "f has mean zero on each parent; subtract
the character at one corner", which must then be proved for s_q, i.e. from cancellation of the NODE values on each
parent (the record's f has exact integral mean zero on parents; for f constant on the b^(−m) squares and a mesh that
is a multiple of b^m, the node sum over a parent is (mesh/b^m)²·(sum of the b² cell values) and so also vanishes:
my one-line paper check, not in Lean here). So it is a different bookkeeping that must be carried consistently: any
later bound stated for f̂ would not combine with this file. What is NOT here: any individual coefficient bound, the
translation average, (6), (5).

**(b) `multiplicity` … `complex_weight`.** Re-derived (FIRST §2) and tested through the direct sums: |B_D(x)|² =
Σ_{|n|≤D}(D − |n|)e(nx), terms n = ±D zero; the fibre of n has D − |n| pairs (min(p₁, p₂) < D − |n|, inverse
(a + n⁺, a + n⁻)). D = 0: empty block, both sides 0 (my D = 0 runs). D = 1: kernel ≡ 1, F ≡ s_q(0).

**(c) `split_phase`, `tensor_expand`, `as_poly`.** Sign, q⁻², the finite exchange: confirmed exactly, including
points with negative coordinates, (37/5, −113/7) and (1000003/3, −999/11), and q < D (q = 1, 2 at D = 3..5): there the
formula holds with several k of the box carrying the same s_q (it is what F is, not an approximation).

**(d) `dc`, `mean`, `recovery`.** a(0) = s_q(0) = the node mean for D > 0 (exact, every case); `mean` adds C4.81's
`mean_poly` (torusMean is Lean's limit of Riemann sums; its equality with the integral is on paper). The second
grid: r > 2D is used through `recover`; r = 2D also works because the edge coefficients vanish, so the nearest alias
of a surviving mode (|n| ≤ D − 1) to a box point is at distance ≥ 2D; r = 2D − 1 fails at the edge (Q4).

**(e) `column`, `averaged_square`, `energy`, `energy_four`.** Re-derived two ways (FIRST §4): the contributed route
(Parseval for the output on r = 2D + 1 > 2(D − 1); weighted Cauchy–Schwarz, weights ≥ 0 of sum one by C4.85 `positive`
and `mass`, i.e. C4.84 `nonnegative`, `mass_one`, which need 0 < D ≤ q; column mean 1/q²), and my residue route:
Σ|a|² = Σ_ρ |s_q(ρ)|²M(ρ), M(ρ) = m(ρ₁)m(ρ₂), m(ρ) = Σ_{|n|<D, n≡ρ} τ(n)² ≤ 1 for q ≥ D (at most
two representatives n, n − q, and then τ(n) + τ(n − q) = (2D − q)/D ≤ 1). Equality: constant data (M(0) = 1). Why input Parseval alone fails for q ≤ 2D: the box holds up to two
representatives of a residue per axis; without the multiplier the sum reaches 9× the input (point Q4). The case q = D = 3 with e(x): checked exactly (5/9). Equality is attained by
constants (margin exactly 0) and only by them on the computed cases, as the residue form says.

**(f) Dependence and size.** Uses: of C4.85 `tensor`, `smooth`, `Small` and the theorems `positive`, `mass`; of
C4.84 `weight` (and through `positive`/`mass` its `nonnegative`, `mass_one`); of C4.81 `character`, `nodes`, `point`,
`poly`, `quadrature`, `torusMean` and the theorems `char_zero`, `recover`, `exact_mean`, `parseval`, `mean_poly`,
`weighted_cs` (`recover`/`exact_mean`/`parseval` with their hypothesis q > 2L, here r > 2D at L = D); of C4.78 `box`;
of C4.74 `block`, `kernel`, `cross`; of C4.72 `wave`, `wave_add`. No theorem of C4.80, C4.82 or C4.83 and none of
the record parameters; the imported module `PSGrid` brings them in only as imports. Without C4.84/C4.85's `mass`:
`averaged_square`, `energy`, `energy_four` fall, the rest stands; without C4.81's `parseval`: `energy` and
`energy_four` fall; without `recover`/`exact_mean`/`mean_poly`: `recovery`, `column`, `mean` fall. Size: no record
parameter; `as_poly`, `contracts`, `vanishes` for all q, D; `dc`, `mean` for D ≥ 1; `energy`, `energy_four` for
q ≥ D ≥ 1. The bound 4 of `energy_four` is below the trivial one 4·(Σ_n τ(n)²)² = 4(1 + (D − 1)(2D − 1)/(3D))²
from D ≥ 2 (equal at D = 1).

## Own conduct

My first detached run stopped on its own error (a division by a zero input mean square: pseudo-random data
all zero at q = 1) after printing nothing; I fixed the script (skip zero data; print as it goes) and ran the
sections one at a time in the foreground, each after a busy count of its own (counts 0 to 1). My first sign mutant
reversed both signs, which is an identity; I kept it as a reported non-mutant and added the one-sign mutant. All
computing on the M4 in its folder; on ivory only syntax checks and file edits under `timeout 20 nice -n 19`.
Error files on the M4 were empty and deleted; the four outputs were copied here (under 7 kB each). My programs and outputs stay
in my M4 folder as well. Nothing of mine runs on the M4 or on ivory. Lean not compiled by me.
