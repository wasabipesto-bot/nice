# Pull request 276 (`second-derivative`, claim 275): check B

Referee B, method B (from the foundations: the record's text, own programs, mutants). Lean not compiled by me.
First clock reading 12:07 UTC, 2026-12-30 (`date -u`). Files: `pr276/B/FIRST.md` (before reading the proofs),
`B/sd_check.py`, `B/sd_mut.py` (own programs), `B/run1.out`, `B/mut.out`. Conjecture 4 is OPEN; nothing here bears on it.

## Verdict

**PROVED AS STATED** for all six named statements, as Lean statements: I found no error, no gap, no counterexample,
no hypothesis nothing satisfies, and no difference between a Lean statement and the recorded text it is to replace
beyond the explicit constants and the cutoff 1/4 in place of 1/16 (both strengthenings, listed under "Differences").
The compile report (`compile-2026-12-30b/REPORT.md`, present when these verdicts were written) prints the statements
exactly as I read them in the sources; I compared `Check276.log` lines for `middle`, `band`, `narrow`, `floors`,
`grid_sum` and `Check274.log` for `first_difference`, `sample_slope`: no difference.

Per point (re-derived by me = R; evaluated by my program = E):
- `narrow` (spacing): **sound** (R, E: every outer piece of every case within 1 + δ/μ).
- `middle`, `band` (fibre bound): **sound** (R, E: every middle within q(δ/2), every fibre within 4/δ).
- `floors`, `charged`, `discrete`: **sound** (R, E: floors ≤ V + 2, coverage exact, last term once).
- `variation` (derivative form): **sound** (R; E on polynomial phases through exact second differences).
- `second_derivative`: **sound in both regimes** (R, E: μ ≤ 1/4 and μ > 1/4).
- `grid_sum`: **sound** (R, E).
Confirmed on every case computed (0 failures): 7,756 discrete cases (n = 0 to 300), 11,356 quadratic/cubic phases
(4,439 with μ ≤ 1/4, 6,917 with μ > 1/4), 4,276 grids; sums at 80 digits, error of |S| below 10^(−66). Smallest
margins and largest ratios in section (h). Mutants that must fail did fail; three sum-level mutants cannot fail on
anything I reached (room about 2.8×), their lemma-level forms fail (section (h)).

## What I wrote first (FIRST.md, from the record only)

My own proof of the second estimate from TRANSFER.md §2.1 gave, before reading the contribution, the same partition
(charge term j < m to ⌊d_j⌋; outer windows of width δ = √μ; middle by the first estimate), the same costs
(1 + δ/μ per outer piece, 2/(πδ) ≤ 1/δ for the middle, 4/δ per fibre, at most V + 2 floors, 1 for the last
term), hence 1 + 4(V + 2)/√μ, and with V = CMμ the bound 4CM√μ + 9/√μ for μ ≤ 1/4 and n ≤ 2M ≤ 4CM√μ above. It
also gave the gap through ONE mean value point of the moving difference F(z + 1) − F(z) and the three finite
conditions of the grid. The contribution follows the same route; every place I listed as a likely weak spot
(index ranges of `Gaps`/`Span`, the last index of the middle run, empty fibres, the open span, the grid
hypotheses) is handled correctly (below).

## (a) Statement audit: the record beside the Lean

**Record, §2.1 second paragraph**, in its notation: a real phase on an interval of length M ≥ 1 in the summation
variable, μ ≤ |second derivative| ≤ Cμ throughout; the unnormalised sum over the integers there is O_C(M√μ + 1/√μ);
trivial bound for μ ≥ 1/16; otherwise O_C(1 + Mμ) unit intervals crossed, O(1 + 1/√μ) summands within √μ of each
integer, the first estimate elsewhere. **Carried by** `second_derivative` (n samples F(r + j), j < n, any real r,
M ≥ max(1, n − 1), C ≥ 1, any μ > 0, μ ≤ |h| ≤ Cμ on the OPEN span (r, r + n − 1), F continuous on the closed span):
|S| ≤ 4CM√μ + 9/√μ. The O_C is explicit and linear in C. An interval of length M containing n integers has
n − 1 ≤ M, so the record's statement follows with r its first integer. Its proof is `discrete` (the counting part)
+ `variation` (the passage from derivatives) + `diameter` (V = MCμ).

**Record, §2.3 first paragraph**: on a piece where the second derivative in j is ≫ Λa/N² (Λ = R_*K, 0 < a ≤ 1)
with constant sign, and the variation of the phase derivative β(2ut + 3vt²) in j is O(βKw) = o(1), the
unnormalised sum is O(N/√(Λa)); √Λ/N = o(1). **Carried by** `grid_sum`: t_j = (k + j + ξ)/N, f_j = R(ut_j² + vt_j³),
B ≤ |2u + 6vt| ≤ U on the open span of the samples, RB/N² ≤ 1/4, m/N ≤ w, (R/N)wU ≤ 1 ⟹ |S| ≤ 13N/√(RB). With
R = R_*, B = cKa: 13N/√(RB) = (13/√c)·N/√(Λa).

`Gaps n μ d`: for ALL j + 1 < n one fixed direction, d(j+1) − d j ≥ μ or d j − d(j+1) ≥ μ. `Span n V d`: d i − d j ≤ V
for all i, j < n. `discrete` applies both with n − 1 to d = inc f (inc f j = f(j+1) − f j), i.e. to the m = n − 1
increments d_0..d_(m−1): every consecutive pair of increments (j + 1 < m) is covered, every increment is in the
range, and nothing beyond f_(n−1) is read. Sums are `wave x = exp(↑(2πx)·I)`: the 2π convention, unnormalised.

## (b) The discrete bound: `narrow`, `middle`, `band`, `floors`, `charged`, `discrete`

Re-derived by hand and tested term by term (program section 1).
- `narrow`: a set s of indices < n whose d-values lie in a closed window [x, x + δ]: by `separated` (the sum of
  adjacent gaps, `across`) (j − i)μ ≤ |d_j − d_i| ≤ δ for the extreme indices, and #s ≤ j − i + 1 ≤ 1 + δ/μ.
  Sound. Applied to the half-open outer pieces [a, a + δ) and (a + 1 − δ, a + 1] ∩ fibre (closed windows contain
  them).
- `band`: fibre a = {j < n : ⌊d_j⌋ = a} (integer floor, negative increments included). Lower piece d < a + δ, upper
  piece d > a + 1 − δ, both strict; middle = the rest of the fibre = {a + δ ≤ d ≤ a + 1 − δ}; the three are a
  partition by `filter`/`filter not` (each term once). At δ = 1/2 the middle is exactly {d = a + 1/2}. Cost
  (1 + δ/μ) + (1 + δ/μ) + 1/δ = 2 + 3/δ ≤ 4/δ with μ = δ², using 2 ≤ 1/δ. Sound.
- `middle`: the middle set is an interval [l, r'] of indices (monotone d from `ordered`); its terms l..r' are summed
  with `first_difference` at length r' + 1 − l, whose hypotheses read the differences d_l..d_(r'−1) only (all in
  the middle set, so in the strip [a + δ, a + 1 − δ]) and monotonicity for consecutive pairs inside the run. The
  last index r' of the run contributes its term but not its difference: no term of the next piece is used.
  q(δ/2) ≤ 2/(πδ) ≤ 1/δ (π ≥ 2). Sound; empty middle handled.
- `floors`: the attained floors lie in [⌊d_x⌋, ⌊d_y⌋] for preimages of the extremes; ⌊d_y⌋ − ⌊d_x⌋ < d_y − d_x + 1
  ≤ V + 1, so at most V + 2 floors, empty fibres in between costing nothing (`charged` sums over the IMAGE only,
  `sum_fiberwise_of_maps_to`: each term once). Sound.
- `discrete`: the last term f_(n−1) is split off by `sum_range_succ` and costs 1; n = 0 handled separately. Sound.
- n = 0: S = 0. n = 1: no increment, `Gaps 0` and `Span 0` vacuous, |S| = 1 ≤ 1 + 8/√μ. n = 2: `Gaps 1` vacuous
  (no j + 1 < 1), one increment, |S| ≤ 2 ≤ 1 + 8/√μ. All three are inside the statement and were evaluated.

## (c) The derivative form: `fixed_sign`, `secant`, `step_value`, `derivative_gaps`, `derivative_span`, `variation`

- `fixed_sign`: Mathlib's Darboux (`Set.OrdConnected.image_hasDerivWithinAt`): the image of h on the open span is
  order-connected, misses (−μ, μ), so lies on one side. Sound (no continuity of h needed).
- `step_value`: x = r + j, j + 2 < n (`derivative_gaps` gets j + 1 < n − 1). MVT for G(z) = F(z+1) − F(z) on
  [x, x + 1] (continuity from F on [r, r + n − 1], which contains [x, x + 2]); G' = g(z+1) − g(z) for z in (x, x + 1),
  where z and z + 1 are in the open span; then `secant` (MVT for g on [z, z + 1], inside the open span) gives
  h(t), t ∈ (z, z + 1) ⊂ (r, r + n − 1). So d_(j+1) − d_j = h(t) EXACTLY: gap ≥ μ, one direction from `fixed_sign`.
  No point beyond the extreme samples is used. Sound.
- Why one moving difference: two separate mean value points ξ_j ∈ (x, x+1), ξ_(j+1) ∈ (x+1, x+2) give
  d_(j+1) − d_j = g(ξ_(j+1)) − g(ξ_j) = (ξ_(j+1) − ξ_j)·h(τ), and ξ_(j+1) − ξ_j can be arbitrarily small, so no
  lower bound μ follows. The notes are right.
- `derivative_span`: `KL.sample_slope` (h = 1) gives d_i = g(x_i), x_i in (r + i, r + i + 1) ∩ open span, for
  i + 1 < n; then g(x_i) − g(x_j) ≤ V. `diameter`: |g(x) − g(y)| ≤ |x − y|·Cμ < (n − 1)Cμ ≤ MCμ by `secant`. Sound.

## (d) The test: `small_span`, `second_derivative`

μ ≤ 1/4: 1 + 4(MCμ + 2)/√μ = 4CM√μ + 8/√μ + 1 ≤ 4CM√μ + 9/√μ (1 ≤ 1/√μ). μ > 1/4: |S| ≤ n ≤ (n − 1) + 1 ≤
M + 1 ≤ 2M ≤ 2CM < 4CM√μ (`hM : 1 ≤ M`, `hn : n − 1 ≤ M` in ℕ-subtraction, C ≥ 1). μ = 1/4 falls in the first
branch. `small_span`: 1 + 12/√μ ≤ 13/√μ. All re-derived; both regimes evaluated. The record's cutoff μ ≥ 1/16
is replaced by μ > 1/4, which covers it (the constant 9 absorbs the window 1/16 ≤ μ ≤ 1/4).

## (e) The grid: `speed_deriv`, `grid`, `grid_mem`, `speed_range`, `grid_sum`

In x (the index, t = (x + ξ)/N): F'(x) = (R/N)(2ut + 3vt²), F''(x) = (R/N²)(2u + 6vt) (`phase_deriv`,
`speed_deriv` composed with d t/dx = 1/N; checked by hand). |h| ≥ RB/N² = μ from B ≤ |bend| through `grid_mem`
(x ∈ (k, k + n − 1) ⟹ t ∈ `spanGrid`, the open span of the samples, N > 0). `speed_range`: speed(y) − speed(x) =
(R/N)(y − x)·bend((x+y)/2) (`speed_diff`), |y − x| ≤ (n − 1)/N ≤ w, midpoint in the span, so ≤ (R/N)wU ≤ 1:
V = 1. Then `small_span`: 13/√(RB/N²) = 13N/√(RB). Sound. The constant sign is not a hypothesis and need not be:
2u + 6vt is affine in t and |·| ≥ B > 0 on an interval, so one sign (and `fixed_sign` proves it anyway).

**Does a piece of the record meet the three finite hypotheses for large b?** With §1's parameters at step i
(m = ⌊ci⌋, R_* = b^(i−m), D = ⌈b^(m+γi)⌉, K ≤ 2D, w ≍ b^(−m−3γi), β = R_*/N ≤ b^(−5γi), N ≥ b^((1−c+6γ)d), d ≥ i):
(1) RB/N² = cΛa/N² ≤ cΛ/N² with Λ ≤ 2R_*D ≍ b^((1+γ)i) and N² ≥ b^(2(1−c+6γ)i), 2(1 − c) > 3/2 > 1 + γ: → 0,
so ≤ 1/4 for large b (this is the record's √Λ/N = o(1)). (2) U: |2u + 6vt| ≤ 2|u| + 6|v| < 16K on I, so
(R/N)wU ≤ 16βKw ≪ b^(−5γi)·b^(−2γi) → 0 (the record's O(βKw) = o(1)). (3) A piece of a half-open partition
interval of length w spans (n − 1)/N < w. B: off a vertex and with t₀ ∈ [1/4, 1], |u| = 3|v|t₀ ≤ 3|v|, so |v| ≥ K/3
and |2u + 6vt| = 6|v||t − t₀| ≥ 2Ka on the piece: B = 2Ka; on the near-vertex sides a = Λ^(−1/3), same form. For
v = 0 or t₀ outside [1/4, 1] the record's own "≫ K on I" supplies B = cK (not re-derived here: it is the record's
sentence, not this pull request's). So yes, for b large enough every piece the record bounds this way satisfies
the hypotheses, with constant 13/√c.

## (f) The use of pull request 274

276 imports `KLGrid` and uses, from `Lumen.KL`: the definitions `wave`, `point`, `between`, `phase`, `speed`,
`bend`, `spanGrid`; the lemmas `unit_wave` (in `simple`, `discrete`), `gap` (in `derivative_gaps`), `speed_diff`
(in `speed_range`), `phase_deriv` (in `grid_sum`); and two substantive theorems: **`first_difference`** (in
`middle`, with 0 < δ ≤ 1/2, the differences of the run in [a + δ, a + 1 − δ], monotone in one direction; it is used
through its conclusion q(δ/2) ≤ 2/(πδ)) and **`sample_slope`** (in `derivative_span`, with h = 1). Not used:
`first_derivative`, `shifted_grid`, `on_grid`, `speed_order`, `turn`, `sharp`, `admissible`. If 274 were withdrawn
as a record but its compiled modules kept, nothing changes (276's theorems are Lean theorems on them). If its
modules were removed: `SDSpacing` (except `simple`, which needs only `wave`/`unit_wave`), `floors`, `fixed_sign`,
`secant`, `step_value`, `diameter`, `speed_deriv`, `grid_mem`, `derivative_gaps` stand on definitions and one-line
lemmas only; `middle`, `band`, `charged`, `discrete`, `variation`, `small_span`, `second_derivative`, `grid_sum`
fall with `first_difference`, and `derivative_span` with `sample_slope` (a plain MVT, easily replaced).

## (g) The rules of claim 275, one by one

| Rule | Met? | Where |
|---|---|---|
| μ positive | met | `0 < μ` in every statement |
| trivial estimate at large μ | met | `second_derivative`, branch μ > 1/4; evaluated (section 2) |
| split at distance √μ, both boundary equalities | met | strict outer pieces; d = a + δ and d = a + 1 − δ go to the middle; δ = 1/2 included; evaluated |
| both directions | met | `Gaps` is a disjunction; both evaluated |
| negative values | met | integer floor; negative increments evaluated |
| jumps over empty bands | met | `floors` counts the image; evaluated |
| disjoint coverage of the actual terms | met | filter / filter-not and `sum_fiberwise`; checked term by term |
| bound in terms of the range across many crossings | met | V + 2 floors, V the range of the increments |
| last unpaired term charged once | met | `sum_range_succ` in `discrete` |
| zero, one and two samples | met | inside every statement; evaluated |
| constant curvature of either sign | met | evaluated (quadratics, both signs) |
| changes of origin | met | any real r; k and ξ in the grid; evaluated |
| 2π convention | met | `wave x = exp(2πix)` (compile printout) |
| direct sums against the pieces, resonant included | met | my reassembly check; α = 2 with integer phases |
| spacing from real derivatives with no extra interval | met | hypotheses on (r, r + n − 1), continuity on its closure only |
| no claim of resonance count, transfer, conjecture | met | NOTES "limits" paragraph |

## (h) My programs (written from the record and the statements; not from `check.py`)

`B/sd_check.py` (output `B/run1.out`) and `B/sd_mut.py` (output `B/mut.out`), run on the M4, standard library.
Hypotheses, partitions, floors, counts and bounds in exact rationals; phases rational and reduced mod 1 exactly;
e(y) by Taylor series at 80 digits (pi by Machin), error per term below 10^(-70), of |S| below 10^(-66) for n <= 300;
a comparison counts only with margin above 10^(-40). Size limit in the script: 300 terms a sum.
- **discrete** (7,756 cases, n = 1 to 300, and n = 0): arithmetic increments with gap exactly mu and larger (3mu/2,
  2mu, 5mu, mu + 1/997), both directions, negative and boundary starts (a + delta, a + 1 - delta, -40 + 1 - delta);
  random gaps with jumps (295 cases jump over empty fibres; 5,024 cases have negative increments); delta = 1/2 runs
  hitting a + 1/2 (15,640 hits); 55,836 increments on a split boundary in all; adversarial runs approaching and
  leaving integers with phase-aligned jumps; ten values of delta from 1/16 to 1/2. For every case: exact coverage
  (each term in exactly one piece, the last term apart), middle runs consecutive with their differences in the
  strip and monotone, outer counts <= 1 + delta/mu, floors <= V + 2, each middle <= q(delta/2), each fibre <= 4/delta,
  pieces reassembling S, |S| <= n, |S| <= 1 + 4(V + 2)/sqrt(mu). All held.
- **second_derivative / variation / small_span**: F = (alpha/2)x^2 + (beta + L)x at x = r + j, alpha of both signs in
  {1/1000, 1/100, 1/50, 1/9, 2/7, 1/3, 1/4, 1/4 + 1/1000, 1/2, 1, 2, 7/3, 10}, L in {0, 3, -11} (integer linear
  perturbations), r in {0, 1/3, -7/2, 1000 + 1/7} (changes of origin), n in {0, 1, 2, 3, 10, 57, 200, 300},
  M = max(1, n - 1) and M + 13; resonant alpha = 2 (integer phases, |S| = n); alpha = 1/q^2 Gauss-type; cubics with
  C from 1 to about 33 and both signs. The second differences computed exactly satisfy the gap mu (the moving-difference
  lemma) and the increments' range is <= MC mu (`diameter`), in every case.
- **grid_sum** (4,276 grids): k in [-300, 300], |u| <= 40, |v| <= 15 (v = 0 included), xi rational of both signs,
  N rational up to 4000 (non-integer), n in {0, 1, 2, 3, 15, 60, 150, 300}, w = m/N, B and U the exact extremes of
  |2u + 6vt| over the closed span, R chosen so that one hypothesis holds WITH EQUALITY (355 grids with RB/N^2 = 1/4,
  697 with (R/N)wU = 1) or at 1/2, 1/10 of that; one t-set written with four (k, xi) pairs.

**Smallest margins (bound - |S|)**: discrete 15 (n = 2, delta = 1/2: |S| = 2 against 17); second_derivative, mu <= 1/4:
18.15 (n = 2, mu = 1/4); mu > 1/4: 10.00 (n = 2, mu = 7/3, r = -7/2); grid_sum 23.20 (n = 3, k = 8, u = 3, v = 5).
**Largest ratios |S|/bound**: discrete 0.266 (adversarial, n = 299); second_derivative 0.244 (mu = 1/4, n = 300)
and 0.249 (mu = 1, n = 300); grid_sum 0.108; one fibre 1.39/delta of the allowed 4/delta. One intermediate is
attained: a one-term middle at delta = 1/2 has modulus 1 = q(1/4) (difference below 10^(-79)).

**Mutants.** Fail as they must: mu <= 1/4 dropped from `discrete` (n = 2, integer increment, mu = 65, 100, 400:
|S| = 2 > 1 + 8/sqrt(mu)); a gap that changes direction (d = -mu/2, mu/2, ...: |S| = 277 against 19 at delta = 1/2,
n = 300; 298.6 against 34 at delta = 1/4); non-strict outer pieces (a boundary term counted twice in 5,062 of the
7,756 cases); the floors lemma with V + 1 (d = (9/10, 11/10): V = 1/5, two floors > 6/5); the last term left
uncharged in the coverage (reassembly off by exactly 1); in `grid_sum` dropping (R/N)wU <= 1 (|S| = 5.77 times
13N/sqrt(RB) at N = 400, u = 1, v = 0, n = 300, (R/N)wU = 74.75) or RB/N^2 <= 1/4 (n = 2, R = 10^6, N = 1: |S| = 2
against 0.0092). My first direction-change mutant (d = 0, mu, 0, ...) did not fail: its mean increment mu/2 is not
an integer, so the sum stays bounded; the corrected one above does. **Cannot fail on anything reached**: the
sum-level bounds 1 + 3(V + 2)/delta (largest ratio 0.355), 1 + 4(V + 1)/delta (0.295), 4(V + 2)/delta (0.267), and a
fibre against 3/delta (largest 1.39/delta): the true cost of a fibre is about 1.1 to 1.4 coherent blocks of 1/delta
terms, against 4/delta charged; the constant has room of about 2.8 on everything I built.

## (i) The contributed `check.py` (read, not run)

1,024 sums = 504 calls of `quadratic` (n ∈ {0, 1, 2, 3, 19, 129, 512} × six δ × two signs × three origins × two
linear terms), each giving two sums, + 12 tick/integer sequences + 4 grids. For δ ≤ 1/2 it checks, in rationals,
the partition, the outer counts, the floors, that the middle is a run, the coverage; in floats with tolerance
10^(−8): the middle against 2/(πδ), each fibre against 4/δ, reassembly, the discrete bound. Vacuous or nearly so:
the strip test of the middle and the boundary assertion are true by the classification itself; the 504 large-regime
sums (δ ∈ {51/100, 1, 2}) test only |S| ≤ n and 4Mδ + 9/δ, which |S| ≤ n implies; the monotonicity of the middle
run is not tested; the four grids are two parameter sets in both signs; float sums carry no error bound. My
program is independent of it and covers all of these with an error bound.

## Differences from the record (C4.37, TRANSFER.md §2.1 second paragraph and §2.3 first paragraph)

1. Constants explicit: O_C(M√μ + 1/√μ) becomes 4CM√μ + 9/√μ; O(N/√(Λa)) becomes 13N/√(RB) = (13/√c)N/√(Λa).
2. Cutoff: trivial bound for μ > 1/4 instead of μ ≥ 1/16 (covers the record's split).
3. The split is by the increments d_j (discrete derivative), not the derivative; equivalent (d_j = g at an
   interior point), and the discrete form is the stronger statement (`discrete` needs no derivative at all).
4. Hypotheses are imposed only on the open span between the extreme samples (weaker than "throughout an interval").
5. The piece bound needs no constant-sign hypothesis (implied) and no a ≤ 1; the record's "variation O(βKw) = o(1)"
   becomes the finite (R/N)wU ≤ 1 with an explicit upper bound U on |2u + 6vt|, and "√Λ/N = o(1)" becomes
   RB/N² ≤ 1/4. Both hold for large b on every piece the record bounds this way (section (e)).
6. Not delivered, and not claimed: the partition into pieces, the cut at the vertex, the resonance count (3) of
   §2.2, the vertex intervals, the sum over pieces and shells, (2), (5), (1), any threshold in b.

## (j) The sentence the record may state

"The second estimate of C4.37 §2.1 is proved in Lean (pull request 276, `Lumen.Second.second_derivative`, on
`first_difference` and `sample_slope` of pull request 274): for n samples F(r + j), F continuous on [r, r + n − 1]
with F′ = g, g′ = h on the open span, μ ≤ |h| ≤ Cμ there, μ > 0, C ≥ 1, M ≥ max(1, n − 1), the unnormalised sum
satisfies |Σ e(F(r + j))| ≤ 4CM√μ + 9/√μ; its discrete form `discrete` (1 + 4(V + 2)/√μ for 0 < μ ≤ 1/4, second
differences of one sign at least μ, increments of range at most V). The piece bound of §2.3 is proved in Lean
(`grid_sum`) under three finite inequalities: with t_j = (k + j + ξ)/N, R, N, B > 0, B ≤ |2u + 6vt| ≤ U on the open
span of the samples, RB/N² ≤ 1/4, (n − 1)/N ≤ w and (R/N)wU ≤ 1, |Σ e(R(ut_j² + vt_j³))| ≤ 13N/√(RB); for b large
these hold on every piece of §2.3 with B ≍ Ka." It must not state: the partition, the resonance count, the
near-vertex argument, the sum over pieces, (2), (5) or (1) of C4.37, any threshold, the chain as a whole, or
anything on conjecture 4 beyond "open". Proved in Lean given the clean compile of 2026-12-30b (standard axioms);
274 is merged, compiled, NOT refereed and NOT recorded: the record should name that dependence.

## Nothing that should stop the recording; my own slips

Nothing suspicious: the Lean files hold only mathematics (my scan for the brief's rule-5 words: no hit; the compile's
scan agrees); `check.py` imports `cmath`, `fractions`, `math`, `itertools`, `collections` only. Slips: I looked at
the first M4 run once before it was due (it was still running), then once more when due; my mutant script's first
start stopped on an argument error (traceback read with the home path masked and deleted on the M4, not copied).
Nothing of mine is left running on ivory or the M4.
