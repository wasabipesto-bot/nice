# Pull request 328 (`continuous-time`, claim 327): check by referee A

Written 12:05 UTC on 2027-01-01 (verdicts), from the working copy (`contrib/lumen/continuous-time/` and the
recorded folders it imports are identical to the merged tree `ea433b91`: `git diff --stat`, empty). Lean not
compiled by me. Own files: `pr328/A/FIRST.md` (written before the notes' prose was read; the Lean files had been
read in full first, as the statements sit inside them: said there), `weights.py`/`.out`, `quadrature.py`/`.out`,
`constant.py`/`.out`. The B files and the other pull requests' check folders were not read.

## Verdict

**PROVED AS STATED, given the recorded statements it uses (listed below, as their sources state them).** All 19
theorems (3 definitions) checked line by line, every step re-derived by hand and every constant recomputed in
exact arithmetic. No error, no gap, no counterexample, no hypothesis that nothing satisfies, no hypothesis beyond
those of C4.90's `on_sample`. Every mutant that can fail failed; two are room (below). Scan of rule 5 over the
six files: no hit (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`,
`syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: none). `reproduce.sh`, `check.py` read, not run;
nothing in them beyond building and computing (`reproduce.sh` offers `lake exe cache get` under `GET_CACHE`).

**What it is:** on the sample of C4.90, for F = `poly D a` with |F| ≤ 2 and the ASSUMED Lipschitz bound 8πD (ℓ¹),
the sample mean of |A(t_j, Z_j)|² against S = 4∫_[1/2,3/4) E(t) dt, E(t) = Σ_k |a_k|²|p_k(t)|² (C4.89's
`diagonal`), a genuine Lebesgue (Bochner) integral in t: the passage of C4.37 §3, fourth paragraph, from the
sample to the RIGHT side of (6), with the constant (512π + 1). **What it is not:** not the left side of (6) (no
integral over z here; ∫|A(t,z)|² dz = E(t) is 332's), not the record's convolution (F is any polynomial with the
two hypotheses), no bound on S or on any continuous response (330), not (5), not (1), nothing about conjecture 4,
which stays OPEN and is not touched by anything here.

## 1. The 19 theorems (question 1)

Namespace `Lumen.ContinuousTime` (so `uniform` here is not `Lumen.UniformTransfer.uniform` of 324). Counted: 19
theorems, 3 definitions (`center` w j = 1/2 + jw + w/2; `uniform` f = 4·∫_{Ico 1/2 3/4} f; `timeSpectrum` =
Σ_{box(D+1)} ‖a_k‖²·`uniform`(t ↦ ‖pulse H β t k‖²)), as the assignment says.

- `CTWeights` (**proved as stated**, from C4.76 `window_card`, C4.77 `full_count`, C4.78 `Grid`).
  `cell_error`: for EVERY j : ℕ (also j ≥ M, where Lean's `weight` counts integers beyond 3/4),
  |weight − 4w| ≤ 16/N. Hand proof: m = #window(start j, w), n = #window(1/2, 1/4); |m − Nw| < 1,
  |n − N/4| < 1 (strict), 4w ≤ 1 from Mw = 1/4, M ≥ 1; so |m − 4wn| ≤ |m − Nw| + 4w|n − N/4| < 1 + 4w ≤ 2;
  n > N/4 − 1 ≥ N/8 (this needs N ≥ 8, from Nw ≥ 2, w ≤ 1/4); |m/n − 4w| ≤ 2/n ≤ 16/N. `weight_error`:
  M·16/N = 4/(Nw) (M = 1/(4w)). `replace_weights`: |Σ(weight − 4w)v| ≤ 4·Σ|weight − 4w| ≤ 16/(Nw) for |v| ≤ 4.
- `CTMid` (**proved as stated**). `center_dist`: t in the CLOSED cell [start j, start j + w], j < M, gives
  t, center ∈ [0, 1] (start j ≥ 1/2, start j + w ≤ start M = 3/4 by `step_le`) and |t − center| ≤ w/2, both
  boundaries included. `freeze`: each j ∈ W lies in exactly one cell k < M (`cover`), `cell_eq` gives
  cell(t_j) = k, then C4.90's `power_change` at distance w/2 with z = Z_j fixed; `avg_change` over W:
  cost(w/2) = B(w/2). `diagonal_abs`: |E(t)| ≤ 4 from C4.89's `grid_mean` at q = 2D + 1 and |A| ≤ 2
  (`Translate.small`, `power_norm`), `avg_change` against 0.
- `CTIntegral` (**proved as stated**, Mathlib interval integrals). `adjacent`: Ico → Ioc (volume has no atoms)
  → ∫_{1/2}^{3/4} → sum over the M abutting [start j, start j+1], start 0 = 1/2, start M = 3/4 (Mw = 1/4).
  `midpoint`: hypothesis |f t − f u| ≤ B on [0, 1] at distance ≤ w/2; per cell |∫(f(c_j) − f)| ≤ Bw, times 4,
  summed over M cells: 4MwB = B.
- `CTDiagonal` (**proved as stated**). `continuous_pulse`, `continuous_diagonal` (proved, `fun_prop` on the
  unfolded finite sums); `exchange`: integrability of each continuous term on Icc restricted to Ico, linearity
  (exact, no error summed over frequencies); `unfreeze`: `midpoint` with C4.90's `diagonal_change` at w/2,
  B = cost(w/2); `from_target`: target at the centres = Σ weight·E(c_j) (real cast), `replace_weights` with
  |E| ≤ 4, then `unfreeze`, `exchange`: ≤ 16/(Nw) + cost(w/2).
- `CTScale` (**proved as stated**, from C4.80's `Scale` and C4.90's `scaled_cost`). `absorb`:
  16/(N·width M) = 64M/N ≤ G^(−5) ⟸ 64MG⁵ ≤ G²·XG³·G⁵ = XG^10 ≤ X³G^36 ≤ R ≤ N (G² ≥ 256 ≥ 64,
  `Scale.count` M ≤ XG³). `combined`: cost(width M) ≤ 512πG^(−3), 4G^(−5) + G^(−5) = 5G^(−5) ≤ G^(−3)
  (G² ≥ 256 ≥ 5). `total`: `record_scale` (needs 0 ≤ c ≤ 1, 36γ ≤ 1 − 4c, γi ≥ 4: from 100γ < 1 − 4c and
  100/γ ≤ i), `sample_size` (R ≤ N), then rpow bookkeeping ((b^(γi))^k)⁻¹ = b^(−kγi). No d ≤ b/10 needed.
- `CTRecord` (**proved as stated**). `comparison`: three triangles, cost(w/2) + δ + 16/(Nw) + cost(w/2) =
  cost(w) + δ + 16/(Nw) (cost is linear in w), then `cast_avg`. `time_mean`: `record_grid`, C4.89's `frozen`
  with τ = `center (width (cells …))` (frozen accepts any τ : ℕ → ℝ indexed by the cell: the convention
  matches `observed`, which evaluates at cell(t_j)), δ = 4b^(−5γi), then `total`. `reduction`: C4.90's
  `bounded_test`, then the upper half of `time_mean`.

## 2. The weights (point (a))

Recomputed (above) and enumerated exactly (`weights.py`): 747 valid grids (M ∈ {1,2,3,4,5,7,12}, nine N
per M, nonintegral N including 4097/3, Nw = 2 exactly at N = 8M, shifts 0, 1/3, −7/4, 13/5, 99/100, 5/2 and
the M + 1 shifts that put a sample point exactly on each cell boundary 1/2 + sw, s = 0..M, i.e. both ends):
0 failures; 396 unequal count vectors; 410 cases with a boundary hit. Windows enumerated directly and checked
against the ceiling form; the M cell windows are disjoint with union exactly the window of I (the point t = 3/4
lies in cell M, outside I). Largest |n_s − 4wn| = 11/12 (bound 1 + 4w ≤ 2); largest ratios to the bounds: 0.331
(16/N, cells s = 0..M+1, beyond the window included), 0.142 (4/(Nw)), 0.142 (16/(Nw)). The notes' cases: N = 24,
ξ = 0, M = 3 gives (2, 2, 2); N = 28 gives (3, 2, 2), weights 3/7, 2/7, 2/7 against 1/3.

Hypotheses and their origin: Mw = 1/4 (`Grid.hm`; at the record's parameters w = `width (cells …)` =
1/(4M) by definition), Nw ≥ 2 (`Grid.hnw`; at the record's point Nw ≥ b^30300.8), N > 0, w > 0; R > 0 and
R/N ≤ 1 are fields of `Grid` not used by `CTWeights` (the notes' "0 < R ≤ N"). All from `record_grid` (C4.81)
in `time_mean`. **Room:** the three bounds hold for every N > 0 once Mw = 1/4 (for N ≥ 8 only w ≤ 1/4 is used;
for N < 8, n ≥ 1 gives 16n/N > 2; n = 0 gives weight 0 in Lean and 4w ≤ 16/N as Nw < 2): 464 cases with
Nw < 2, no failure. Nw ≥ 2 is needed only by the recorded `frozen` chain, where it holds hugely.

## 3. Freezing and unfreezing (point (b))

The modulus of C4.90 is B(r) = `cost D H β r` = 256πDH|β|r, valid for t, u ∈ [0, 1] with |t − u| ≤ r, for
both |A|² at fixed z (`power_change`) and E (`diagonal_change`, one `avg_change` over the exact grid: no factor
for the number of frequencies). Used twice at r = w/2: freeze (sample point to the centre of its cell; every
sample point lies in a half-open cell, its centre within w/2) and unfreeze (closed cell against its centre in
the integral). Per cell the quadrature error is ≤ w·B(w/2) (the notes' "at most wB" with B = B(w/2)); factor
four and M cells: B(w/2) in total. Sum: 2B(w/2) = B(w), exactly C4.90's single freezing cost, where C4.90 paid
B(w) twice (left endpoints, distance up to w, freeze and return). Verified exactly on polynomial f
(`quadrature.py`, 16 cases) that the midpoint statement holds.

## 4. The constant (point (c))

Recomputed with rigorous rational bounds on π (Machin, partial sums bracketing, `constant.py`): B(w) ≤ 512πY^(−3)
(D ≤ 2XY, w ≤ 1/(XY³), H|β| ≤ 1/Y); 16/(Nw) = 64M/N ≤ Y^(−5); 4Y^(−5) + Y^(−5) = 5Y^(−5) ≤ Y^(−3) (Y ≥ 16);
total (512π + 1)Y^(−3), Y = b^(γi). Exact at five Scale instances with N = R = X³Y^36 (the smallest allowed).
At the smallest admissible point (γ = 100/50001, c = 1/5, i = d = 50001, b = 500010; all hypotheses checked
exactly; γi = 100, m = 10000, D = b^10100, M = b^10300/4 exactly, N ≥ b^40600.8): B(w) = 256πb^(−300) (half
of what the bound allows), 4b^(−500), 16/(Nw) ≤ 16b^(−30300.8); (512π + 1)b^(−300) lies between 10^(−1707)
and 10^(−1706). **Against C4.90:** (1024π + 4) ≈ 3220.99 there, (512π + 1) ≈ 1609.50 here, ratio < 0.4997.
Smaller because the midpoint halves both distances (2B(w/2) = B(w) in place of 2B(w)) and because the frozen
and count errors are absorbed as 5Y^(−5) ≤ Y^(−3), where C4.90 absorbed 4Y^(−5) into 4Y^(−3).

## 5. The integral as Lean defines it (point (d))

`uniform f` = 4·∫ t in Set.Ico (1/2) (3/4), f t: Mathlib's Bochner integral for `volume` restricted to the
half-open interval (the closed or open interval gives the same value); the factor four is 1/|I|. Applied only to
continuous functions (continuity proved: `continuous_pulse`, `continuous_diagonal`), so Lean's value 0 for a
non-integrable function never enters. `exchange` proves integrability of each term and swaps the finite sum.
`timeSpectrum` is exactly Σ_k |a_k|²·(4∫_I |p_k|²), p_k(t) = H^(−1)Σ_{h<H} e(hβ(2k₁t + 3k₂t²)): the record's
right side of (6) with a_k in place of F̂(k).

## 6. Mutants (question 4)

| Mutant | Result |
|---|---|
| factor four dropped in `uniform` | FAILS: F = 2 constant (Small, Regular trivially), E ≡ 4, S = 4, sample mean 4; without the four S′ = 1, error 3 against a bound < 0.393 (`quadrature.py`) |
| weight target w in place of 4w | FAILS 16/N in 4 of 4 cases (`weights.py`) |
| count weights equal to 4w exactly (no replacement cost) | FAILS on N = 28, M = 3: difference 16/21 at v = (4, −4, −4) (within 16/(Nw) = 48/7) |
| "equal weights in place of 4w" | not a mutant: equal weights 1/M ARE 4w (Mw = 1/4); the notes' control compares count weights with 1/M, i.e. the two sides of the replacement |
| midpoint → left endpoint in `midpoint` (hypothesis kept at w/2) | FAILS: piecewise-linear f with modulus exactly 1 at w/2, left rule error 149/100 > 1, midpoint error 49/100, M = 1, 3, 6; holds with the modulus at w (= 2). In the route: freeze and unfreeze each B(w), constant (1024π + 1) |
| Nw just below 2 | room: the three weight bounds hold for every N > 0 (§2) |
| H\|β\| just above b^(−γi) | room: `combined` holds up to H\|β\| ≈ 2.001/Y (X = 1, Y = 16, exact), because D ≤ 2XY and w ≤ 1/(XY³) lose a factor two |

## 7. Recorded statements used, and what falls without each

- **C4.89** (`Lumen.Translate`): `frozen` (time_mean), `grid_mean`, `power_norm`, `small` (diagonal_abs);
  definitions `meanShift`, `powerTest`, `diagonal`, `pulse`, `slope`, `move`, `Freq`. Without `frozen`:
  `time_mean`, `reduction` (`comparison` stands with δ abstract). Without `grid_mean`: `diagonal_abs`,
  `from_target`, `comparison`, `time_mean`, `reduction`.
- **C4.90** (`Lumen.Sampled`): `power_change` (freeze), `diagonal_change` (unfreeze), `avg_change` (freeze,
  diagonal_abs), `cast_avg` (comparison), `scaled_cost` (combined), `bounded_test` (reduction); definitions
  `Regular`, `cost`, `empirical`, `realAvg`, `atCurve`. NOT used: `on_sample`, `spectrum`, `response`, `swap`,
  `total_cost` (328 bypasses C4.90's end statement and replaces its sampled ρ_k by the integral). Without
  `power_change`: freeze and everything after; without `diagonal_change`: unfreeze and after; without
  `scaled_cost`: combined, total, time_mean, reduction; without `bounded_test`: reduction only.
- **C4.81** (`Lumen.PolyTest`): `record_grid`, `cell_eq`, definitions `observed`, `target`, `cell`, `torus`,
  `curve`, `quadrature`, `nodes`, `point`, `poly`. **C4.80** (`Lumen.Saving`): `Scale` with `count`, `x_pos`,
  `g_pos`, `one_le_g`, `r_pos`, `count_pos`, `record_scale`, `sample_size`, `cutoff`, `cells`, `width`,
  `level`. **C4.77** (`Lumen.Intervals`): `start`, `weight`, `cover`, `step_le`, `full_count`. **C4.76**
  (`Lumen.NearVertex`): `window`, `sample`, `window_card`, `mem_window`. **C4.78**: `Grid`, `box`. **C4.85**:
  `Small`. Definitions `Fejer.block`, `KL.wave` (C4.74, C4.72) for continuity. Without any of C4.76–C4.78:
  `CTWeights` and all after it; without C4.80: `CTScale`, `time_mean`, `reduction`. `adjacent`, `midpoint`,
  `continuous_*`, `exchange` stand on Mathlib and the definitions alone.

## 8. The nine common questions (where not above)

**Q2 (object).** A(t, z) = H^(−1)Σ_{h<H} F(z + hβ(2t, 3t²)) = the record's A with P′(t) = (2t, 3t²);
Z_j = ({Rt_j²}, {Rt_j³}), R = `level` = b^(i−⌊ci⌋) = R_*; sample t_j = (j + ξ)/N in [1/2, 3/4), any real ξ, N;
cells [1/2 + sw, 1/2 + (s+1)w), M = ⌈b^(m+3γi)/4⌉ = the record's ⌈|I|b^(m+3γi)⌉ cells of length w = 1/(4M) (the
record: w ≍ b^(−m−3γi)); weights = the grid probability Pr(J); 4w = w/|I|; e(x) = exp(2πix).
Same objects, with a_k (coefficients of `poly D a`) in place of F̂(k) of the convolution.
**Q3 (hypotheses).** `time_mean`/`reduction`: b ≥ 2, c > 0, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ i,
i ≤ d, d ≤ b/10 (natural division), b^((1−c+6γ)d) ≤ N, 0 < H, H|β| ≤ b^(−γi), Small (poly D a),
Regular D (poly D a), D = `cutoff`; exactly the list of `on_sample`, nothing added. They hold together
(point of §4 with β = 0, a = 0, for instance). For the record's choices: §1 gives the parameters; H ≥ 1 and
Hβ ≤ b^(−γi) for the record's H are C4.92's `step_size`; Small and Regular for the prepared polynomial are
C4.88's `prepared_test` (as C4.92 used them); for the record's convolution, Regular is on paper only.
**Range:** `time_mean`, `reduction` from b ≥ 500,010, i ≥ 50,001 (100γ < 1/5 forces γ < 1/500; d ≤ b/10);
`total` needs no d ≤ b/10 (from b ≥ 2, i ≥ 50,001); bound ≤ 10^(−1706) at the smallest point: no content at a
reachable size. The bound is below the trivial 4 (both sides lie in [0, 4]) everywhere in the range. Generic
lemmas: `CTWeights` for every Grid (in fact every N > 0 with Mw = 1/4), `midpoint`/`adjacent` for every Mw = 1/4,
`absorb`/`combined` for every Scale (Y ≥ 16), the rest unconditional or H ≥ 1.
**Q5 (rules of claim 327).** No alignment of endpoints (cells fixed at 1/2 + sw, any ξ): met. No integer N: met.
No special shift: met. No extra scale hypothesis: met (hypotheses = `on_sample`'s). No loss in the rates: met
(16/(Nw) = O(1/(Nw)); B(w/2) each = O(DH|β|w)). No factor counting frequencies: met (`diagonal_change` via
the exact grid; `exchange` exact). Actual Mathlib integration in t with the 4: met. Tests (unequal and equal
counts, boundary inclusions, nonintegral scales, constant and varying diagonals, a wrong-weight control):
present in `check.py`; the count tests reproduced (Q6); the "wrong-weight control" is the count-vs-equal
comparison, which shows that the replacement costs something, not that a wrong weight breaks a theorem.
**Q6 (controls).** Rebuilt from the notes' description with my own code (M = 1..10, N = 8M + 5k/3, k < 12,
six shifts): 720 cases, 483 unequal count vectors, 0 failures: both numbers reproduced; (2,2,2) and (3,2,2)
reproduced. The floating diagnostics were not rerun; the H = 2 antiderivative 1/2 + 2(sin(3x/4) − sin(x/2))/x,
x = 4πβ, for 4∫_I (1 + cos(xt))/2 dt, re-derived by hand: correct.
**Q7 (differences from the recorded text).** Midpoint tags and an explicit constant (512π + 1) in place of
O(DHβw) twice and O(1/(Nw)): explicit constant. Weights replaced at the frozen values before unfreezing (the
record unfreezes, then replaces Pr(J)): same two costs, order changed, no effect on the rates. F any polynomial
with |F| ≤ 2 and the Lipschitz bound ASSUMED (the record derives |∇F| ≪ D for its convolution): narrower (a
hypothesis). H any positive integer with H|β| ≤ b^(−γi), β any real: wider. The left side of (6) and the
spatial integral: absent (narrower). The (4) error 4b^(−5γi) from `frozen`: explicit constant. No error.
**Q8, Q9:** below.

## 9. The compile (`compile-2027-01-01b`)

Read at 12:07 UTC, after the verdicts above were written. `REPORT.md` did not yet exist; the module logs and
`logs/Check328.log` did. The six module logs: exit 0 with warnings as errors, and their source sha256 equal
the working copy's (CTWeights b4f45cbd…, CTMid 47e1cd06…, CTIntegral 128ba772…, CTDiagonal 7bd4929a…, CTScale
94d5a960…, CTRecord 925c4bc3…). `Check328.log` (exit 0): the 3 definitions and the 19 theorems as Lean prints
them agree with my reading in every hypothesis and conclusion (checked in full for `cell_error`, `total`,
`comparison`, `time_mean`, `reduction`, the definitions, and `frozen`, `Regular`, `empirical`, `realAvg`,
`cost`, `meanShift`, `pulse` as cited); all 19 on [propext, Classical.choice, Quot.sound]. No difference.

## The sentence the record may state

In Lean (contributed, compiled here unmodified, statements audited against the recorded text; given C4.76 to
C4.78, C4.80, C4.81, C4.85, C4.89 and C4.90 as printed): under the hypotheses of C4.90's `on_sample` (those of
display (2) with d ≤ b/10, D = ⌈b^(m+γi)⌉, an integer H ≥ 1 with H|β| ≤ b^(−γi), |F| ≤ 2 and the ASSUMED bound
|F(z) − F(v)| ≤ 8πD‖z − v‖₁ for F = Σ_{|k|∞≤D} a_k e(k·z)), for every real N in range and every shift,
|E_j|A(t_j, Z_j)|² − S| ≤ (512π + 1)·b^(−3γi) with S = 4∫_[1/2,3/4) Σ_k |a_k|²|p_k(t)|² dt a Lebesgue integral,
and |E_j G(t_j)A(t_j, Z_j)|² ≤ S + (512π + 1)·b^(−3γi) for every G bounded by one on the sample: the passage of
C4.37 §3 from the sample to the right side of display (6), for any trigonometric polynomial with the two
hypotheses; range from b ≥ 500,010, i ≥ 50,001, bound below 10^(−1706) there.
**It must not state:** display (6) as an identity or its left side (claim 331); anything about the record's
convolution (the finite smoother is not identified with it; claim 333 open); a bound for S or for any
continuous response; (5) or (1) from this; anything about conjecture 4, which is OPEN.

## Anything that should stop the recording

Nothing. Notes on the record only: `cell_error` is stated for every j : ℕ (also cells beyond I), harmless; the
hypotheses Nw ≥ 2 (for the weights) and H|β| ≤ b^(−γi) (for the constant) are stronger than 328's own steps
need (room, not a defect); `NOTES.md` calls `Regular` and `Small` "the two regularity assumptions" and says
plainly they are not discharged for a specific smoother.

## Rule breaches of my own

One: my first run of `weights.py` on ivory (a few seconds, niced, under `timeout 20`) was started with the
load at 4.08, above the 2.5 of `TOOLS/IVORY-RULES.md` rule 3 (I overlooked the load reading); every later run
was preceded by a load reading (0.96, 0.81, 0.69, 0.45). Once, an empty `python3 -` (no input, no work) was
started by a slip without `nice`/`timeout`; it exited at once. Nothing was run on the M4 or on eventeo; nothing
of mine is left running on ivory.
