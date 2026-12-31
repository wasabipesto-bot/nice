# Pull request 308 (`translation-square`, claim 307): referee A

Written 12:00 UTC on 2026-12-31 (`date -u`). Lean not compiled by me. Working copy read only; contributed scripts read,
not run. My files: `A/FIRST.md` (written before reading any proof), `A/exact_checks.py`, `A/out_exact.txt` (run once
on the M4, exact cyclotomic arithmetic, 0 failures). The other referee's files were not read.

## Verdict

**PROVED AS STATED**, all 22 end statements, `frozen` given C4.81's `equation_four` (and through it C4.80). No error,
no gap, no counterexample, no hypothesis that nothing satisfies. One difference from the recorded text that the record
must carry: **`frozen` is display (4) of C4.81 applied to the family |A(τ_s, ·)|²/4, one polynomial per cell, with ANY
reals τ_s; it is not the freezing step of §3** (see point (a)). Nothing here decides conjecture 4, which stays OPEN.

## 1. Each end statement (read line by line; set beside the record)

| statement | verdict | what it says / where it stands |
|---|---|---|
| `phase` | proved as stated | e(k·(z + hβ(2t,3t²))) = e(k·z)·e(h·β·slope_k(t)), slope_k(t) = 2k₁t + 3k₂t²; + sign, any real β, t, any h ∈ ℕ |
| `expansion` | proved as stated | A(t,·) = poly D with coefficients a_k·p_k(t), p_k = H⁻¹Σ_{h<H} e(hβ slope_k); sum_comm + `phase`; any H (H = 0: both sides 0) |
| `mean_bound` | proved as stated | |H⁻¹Σ g_j| ≤ B if each |g_j| ≤ B, H > 0 (needed here: at H = 0 and B < 0 it would fail) |
| `pulse_bound` | proved as stated | |p_k| ≤ 1 (`unit_wave` + `mean_bound`), including exact resonance |
| `small` (`Lumen.Translate.small`) | proved as stated | `Small F` ⇒ `Small (meanShift H β F t)`, for ANY F, H > 0 |
| `gap_mem` | proved as stated | u, v ∈ box D ⇒ u − v ∈ `box (2D+1)` = {|ℓ|∞ ≤ 2D} (triangle inequality per coordinate, `coords` of C4.81) |
| `cross` (`Lumen.Translate.cross`) | proved as stated | e(u·z)·conj e(v·z) = e((u−v)·z), from `Lumen.Fejer.cross` |
| `pair_sum` | proved as stated | |poly D a|² = Σ over ALL ordered pairs (u,v) of a_u conj(a_v) e((u−v)·z) |
| `square_poly` | proved as stated | regrouped fibrewise over `box (2D+1)`: coefficient at ℓ = Σ_{u−v=ℓ} a_u conj(a_v) |
| `square_zero` | proved as stated | zero fibre ↔ diagonal via k ↦ (k,k) (`sum_bij'`): coefficient = Σ|a_k|² |
| `power_poly` | proved as stated | |A(t,·)|² = poly (2D) (squareCoeff D (shifted …)) (`expansion` then `square_poly`) |
| `power_dc` | proved as stated | its constant coefficient = diagonal = Σ_k |a_k|²|p_k(t)|² |
| `torus_mean` | proved as stated | `torusMean`(|A(t,·)|²) = diagonal (`power_poly`, C4.81 `mean_poly`, `power_dc`) |
| `grid_mean` | proved as stated | for every q > 2D, `quadrature q` (|A(t,·)|²) = diagonal (C4.81 `parseval` applied to A) |
| `unit_poly`, `unit_mean`, `power_norm` | proved as stated | |A|²/4 = poly (2D) (squareCoeff/4); its mean = diagonal/4; ‖|A|²‖ = |A|² |
| `unit_family` | proved as stated | H > 0, `Small (poly D a)` ⇒ `Bounded M (2D)` (i ↦ unitCoeff at τ_i): |A|²/4 ≤ 2²/4 = 1 |
| `diagonal_bound` | proved as stated | diagonal ≤ Σ_k |a_k|² (|p_k|² ≤ 1) |
| `observed_quarter`, `target_quarter` | proved as stated | both sides of (4) for the unit family are exactly 1/4 of those for |A|² (linearity of the sum / of the weighted sum) |
| `frozen` | proved as stated, given C4.81/C4.80 | `equation_four` applied to `unit_family` (M = cells, D = cutoff), then the two quarter identities: ‖obs − tgt‖/4 ≤ b^(−5γi) |

`frozen` as Lean prints it (`compile-2026-12-31b/logs/Check308.log`, lines 37–55): for b ≥ 2, c > 0, γ > 0,
100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ i ≤ d ≤ b/10 (natural division), b^((1−c+6γ)d) ≤ N, 0 < H,
`Small (poly (cutoff b i c γ) a)`, and all real β, ξ and τ : ℕ → ℝ, with D = cutoff, M = cells, w = width M:
‖observed (level b i c) N ξ w (j ↦ powerTest H β (poly D a) (τ j)) − target M N ξ w (j ↦ diagonal D H β (τ j) a)‖
≤ 4·b^(−5γi). The index j of the family is the CELL index s (as `observed` feeds `cell w t` to the family).

C4.81 objects used, as printed (`compile-2026-12-30e/REPORT.md`): `Bounded M L A := ∀ i ∈ range M, ∀ z : ℝ×ℝ,
‖poly L (A i) z‖ ≤ 1`; `observed R N ξ w F` = (Σ over `window ξ N (1/2) (1/4)` of F (cell w t) (torus (curve R t))) /
#window, cell w t = ⌊(t − 1/2)/w⌋₊, curve R t = (Rt², Rt³), torus = fractional parts; `target M N ξ w u :=
Σ_{i<M} weight ξ N w i · u i`, weight = #(samples of J_i)/#(samples of I). `box (L+1)` = Icc(−L, L)², i.e.
|k|∞ ≤ L. `Small f := ∀ z, ‖f z‖ ≤ 2` (C4.85).

## Point (a): beside §3 ¶3, ¶4 and display (6); what `frozen` is and is not

- ¶3, "A(t, z) = H⁻¹Σ_{h<H} F(z + hβP′(t))", P′ = (2t, 3t²): `meanShift`/`move` are exactly this, + sign (z(t+h/N) =
  z(t) + hβP′(t) + …, so the translate is by +hβP′), factor 1/H, h from 0 to H − 1. **Wider**: any real β, any H ≥ 1,
  any F; the record's H = ⌊b^(−γi)/β⌋ and β = R_*/N are not imposed (H ≥ 1 there needs β ≤ b^(−γi), which §1's
  β ≤ b^(−5γi) gives; that derivation is not in Lean). F is a generic `Small` polynomial of degree ≤ D, **not the
  record's convolution** and, inside the modules, not C4.85's smoother either (that link is only the optional example).
- ¶4, "a polynomial test in z of degree at most 2D and norm at most four": `power_poly` (degree box |ℓ|∞ ≤ 2D),
  `small` + `power_norm` (|A|² ≤ 4), and `unit_family` (|A|²/4 is a `Bounded` family of degree 2D). Pointwise in t. Same.
- ¶4, "Apply (4)": `frozen`, with the C4.81 limits (mean = Riemann-sum limit; trigonometric polynomials only).
- (6), inner integral "∫|A(t,z)|²dz = Σ_k |F̂(k)|²|H⁻¹Σ_h e(hβ k·P′(t))|²": `torus_mean` (and `grid_mean`), for fixed t,
  with F̂(k) = a_k (on paper for a polynomial). The mean is Lean's `limUnder` of Riemann sums; equality with ∫dz is on
  paper (∫e(ℓ·z)dz = [ℓ = 0]; checked by hand). The outer (1/|I|)∫_I dt of (6) is not here.
- **What `frozen` is**: (4) for the family g_s = |A(τ_s, ·)|²/4, s < M, rescaled by 4: observed side
  E_j |A(τ_{J(j)}, Z_j)|², target Σ_s Pr(J_s)·E(τ_s) with the actual sample fractions. **What it is not**: τ_s is any
  real, NOT required to lie in J_s (nor near it), so the statement carries no information about freezing; the observed
  side has A(τ_{J(t)}, z(t)) and NOT A(t, z(t)). Not here: the freezing cost O(DHβw) (it needs τ_s ∈ J_s or within O(w),
  ‖∇F‖ ≪ D and Hβ ≤ b^(−γi)); the unfreezing (continuous t on J); Pr(J) → w/|I| (O(1/(Nw))); the integral over t;
  the first Cauchy–Schwarz step |E G A|² ≤ E|A|²; the translation of the sample itself with its end loss, the change of G
  and the Taylor error of ¶3; the high and low mode estimates of ¶5, ¶6. The notes say the same (lines 63, 88–92).

## Points (b)–(f): re-derivations (by hand, then exact arithmetic in `A/exact_checks.py`)

- (b) Phase: k₁(z₁ + 2hβt) + k₂(z₂ + 3hβt²) = k·z + hβ(2k₁t + 3k₂t²): sign +. Coefficients of A: a_k·H⁻¹Σ_h e(hβ slope_k).
  H = 0: Lean's x/0 = 0, both sides 0. Exact resonance (β·slope ∈ ℤ, e.g. β = 4, t = 1/2: 4k₁ + 3k₂): p_k = 1. Exact
  check: 144 cases (D = 0, 1, 2; random Gaussian-integer and corner coefficients; H = 1, 2, 3, 5; (β, t) ∈ {(1/5, 1/2),
  (−1/4, 2/3), (1/3, −1/2), (0, 3/4), (4, 1/2), (1/2, 3/2)}; four points z incl. negative and outside [0,1)²) in
  Q(ζ_n), n ≤ 360: `expansion` equal in all; the minus-sign mutant fails; H = 1 gives p_k = 1 in all.
- (c) A·conj(A) = Σ_{u,v} c_u conj(c_v) e((u−v)·z) over all ordered pairs; group by ℓ = u − v; |ℓ_i| ≤ |u_i| + |v_i| ≤ 2D,
  so the box radius 2D (`box (2D+1)`) contains every difference and is attained (corners ±(D, D): ℓ = (2D, 2D); a nonzero
  coefficient at height 2D in 70 of the 72 cases tallied: D = 1 random and corner, D = 2 corner; the two others not
  examined), so the box 2D − 1 fails.
  D = 0: single coefficient, |a|² at ℓ = 0. `square_poly` exact in all 144 cases; the mutant with the conjugate on the
  other factor (coefficient conj(c(ℓ))) failed in all 24 cases where it was tallied (D = 2, random coefficients).
- (d) Zero difference ⇔ u = v: the diagonal Σ|c_k|² = Σ|a_k|²|p_k|² (exact in 144 cases). Grid identity: q⁻²Σ_nodes |A|²
  = q⁻²Σ_nodes |Σ_k c_k e(k·node)|² = Σ|c_k|² by C4.81 `parseval` applied to A (degree D), which needs the characters of
  box D orthogonal on the q-grid, i.e. every difference (|ℓ|∞ ≤ 2D) nonzero mod q: q > 2D. q > 4D would be needed only
  if one applied `exact_mean` to |A|² as a degree-2D polynomial; that is not done. Exact: q = 2D+1, 2D+2 equal in all
  cases; D = 2 random, q = 5, 6, 8 (≤ 4D) equal, q = 3, 4 not. Notes' alias: modes ±(2,0), unit coefficients, H = 1:
  on the order-4 grid e(2x) = e(−2x) = (−1)^j, |·|² = 4 at every node, mean 4 against diagonal 2; order 5 gives 2.
  Confirmed (exact). The half-period control (k = (1,0), H = 2, β = t = 1/2: β·slope = 1/2, p = 0): diagonal 0, while
  the mean of |F|² before averaging is 1. Confirmed.
- (e) |p_k| ≤ H⁻¹·H = 1; |A| ≤ H⁻¹Σ_h |F(·)| ≤ 2; |A|²/4 ≤ 1 everywhere; diagonal ≤ Σ|a|². All by the triangle inequality.
- (f) observed and target are linear in the family: obs(g/4) = obs(g)/4, tgt(mean(g/4)) = tgt(mean g)/4 (`unit_mean`
  gives mean = diagonal/4). `equation_four` gives |obs/4 − tgt/4| ≤ b^(−5γi), hence ≤ 4·b^(−5γi): **the constant 4 is
  sup|A|² = 2²**, the record's "norm at most four". Degree: `equation_four` requires `Bounded (cells) (2·cutoff) A`
  (printout line 119 of the 30e report); `unit_family` gives `Bounded M (2D)` with D = cutoff: the same 2·cutoff exactly.
  F of degree < cutoff (the record's Fejér-smoothed F has |k|∞ ≤ D − 1) is covered by the same a set to zero outside.

## Nine common questions

1. **Proved as stated**: all 22 (table above); `frozen` given C4.81 `equation_four` (given C4.80 `equation_two`).
2. **Same object?** e(x) = exp(2πix); + translate; 1/H; P′ = (2t, 3t²); coefficient box |k|∞ ≤ D closed; square box
   |ℓ|∞ ≤ 2D; grid t = (j + ξ)/N on [1/2, 3/4), selector ⌊(t − 1/2)/w⌋₊, weights #J/#I (all through C4.81, recorded).
   Differences: F generic (not the convolution); τ_s free; mean = Riemann limit; H and β free.
3. **Hypotheses as printed**: `phase`, `expansion`, `gap_mem`, `cross`, `pair_sum`, `square_poly`, `square_zero`,
   `power_poly`, `power_dc`, `torus_mean`, `unit_poly`, `unit_mean`, `power_norm`, `observed_quarter`, `target_quarter`:
   none. `grid_mean`: 2D < q. `mean_bound`, `pulse_bound`, `small`, `unit_family`, `diagonal_bound`: 0 < H (plus `Small`
   for `small`, `unit_family`). `frozen`: the eight of `equation_two` (H₂), 0 < H, `Small (poly cutoff a)`. They hold
   together (a = 0, or a(0,0) = 2). Record side: H₂ is §1's statement with T = ⌈100/γ⌉ (the record's example) and
   d ≤ b/10; H ≥ 1 from §1's β ≤ b^(−5γi) (not in Lean); `Small` from §3 ¶2 "‖F‖∞ ≤ 2" (in Lean for C4.85's smoother,
   C4.85 `product_smoothing`/`sup_bound`, but as `poly D a` only through 302/306, see (g)); D = cutoff = §1's D.
   **Stronger than needed**: 0 < H in `pulse_bound`, `small`, `unit_family`, `diagonal_bound`, `frozen` (at H = 0 Lean
   gives meanShift = 0, pulse = 0, diagonal = 0, and each conclusion holds; harmless); `Small` at every real z equals the
   torus sup for a polynomial (no loss); D = cutoff exactly (no loss, see (f)). q > 2D is needed (alias at q = 2D).
   Lean division by zero: H = 0 allowed by the identities (both sides 0); q = 0 excluded by q > 2D; D = 0 allowed (box
   {0}); in `frozen` D = cutoff ≥ 1 and the window is non-empty in the range (C4.81 `record_grid`).
4. **Constants**: the 4 (= 2²) and the box 2D re-derived above; no factor for the box size, H or M (matches claim).
5. **Rules of claim 307** (issue text, read only): signed frequencies — met (random boxes, corners (d,−d)); nonreal
   coefficients — met; repeated differences and cancellation — met (control a = (1, 1, −1) on (−1,0),(0,0),(1,0): sq(1,0)
   = −1 + 1 = 0, sq(0,0) = 3; checked by hand); collisions at zero — met (diag vs square[0,0]); H = 1 — met; rational
   resonances — met (β = 4, t = 1/2; β = 0); off-grid point — met; conjugation-sign phase — met (a = {(0,0): 1, (1,0): i},
   at z = (1/4, 0): true 0, conjugated 4; by hand); direct values vs squared test vs grid mean — met, but the grid used is
   the minimal q = 2D+1 claimed exact, not an independent finer grid (q > 4D); aliasing control — met (4 vs 2); actual
   square of the average — met (`powerTest` = |meanShift|²; half-period control); exact normalisation in H and grid
   order — met; no dimension or H loss — met (4·b^(−5γi)); applicability to the polynomial of 306 — met only through
   the optional example (compiles; depends on 306, unrecorded); stop/narrow on a convention change or an extra
   smoothness/alignment hypothesis — no such change or hypothesis (τ_s free is weaker, not an alignment hypothesis).
6. **`check.py`** (read): 3 degrees × 4 arrays × 6 parameter sets = 72 cases, 10 comparisons each = 720, as the notes
   say; double precision. Reproduced with own exact code in kind, not number by number (its residual 8.26·10⁻¹⁴ is a
   floating artefact): all its controls (alias 4/2, half period 0, resonance, cancellation, conjugation 4 vs 0) agree.
7. **Differences from the recorded text**: F generic `Small` polynomial instead of the convolution — narrower in object
   (not the record's F); β, H, ξ arbitrary — wider; τ_s arbitrary — wider than "freeze t on J" but **without the
   freezing cost, which is the content of that sentence**; mean as Riemann limit — as C4.81; right side 4·b^(−5γi) with
   constant one in place of "O" — explicit constant (all its strength C4.80's).
8. **The record may state**: "In Lean (pull request 308, given C4.81 and through it C4.80): for any trigonometric
   polynomial F = Σ_{|k|∞≤D} a_k e(k·z), any real β, t and integer H ≥ 1, the translation average A(t, z) =
   H⁻¹Σ_{h<H} F(z + hβ(2t, 3t²)) has coefficients a_k·p_k(t), p_k(t) = H⁻¹Σ_h e(hβ(2k₁t + 3k₂t²)); |A(t,·)|² is a
   polynomial of degree ≤ 2D whose mean (Riemann-sum limit, and exactly on every grid of order q > 2D) is
   Σ_k |a_k|²|p_k(t)|², the inner integral of display (6) of C4.37 §3 for fixed t; and, for |F| ≤ 2 with D = ⌈b^(m+γi)⌉
   under the hypotheses of `equation_two`, display (4) applied to |A(τ_s, ·)|²/4 with ANY reals τ_s, one per cell,
   gives an error at most 4·b^(−5γi)." It must **not** state: the freezing step, its cost, the unfreezing, Pr(J) → w/|I|,
   the t-integral of (6), the Cauchy–Schwarz step, the translation of the sample, display (6) as an integral in Lean,
   the record's F, (5), (1), the transfer estimate, a threshold, content at a reachable size, or anything on conjecture
   4 beyond "open".
9. **Anything that should stop the recording**: nothing. Scan of the five modules for the brief's rule-5 words: no hit.
   No suspicious content in `NOTES.md`, `check.py` or `reproduce.sh` (the latter offers `lake exe cache get` under
   `GET_CACHE`, as in earlier batches; not run).

## (g) The optional example

Lines 142–161 of the notes (18 lines; my sha256 of the extracted block begins 55e8c33698ed4a69, equal to the
compiled `Example308.lean`). It applies `frozen` to a = `coeff (meshSize b m D) D (differenceTest b m φ)` of 306,
using the second conjunct of `prepared_test` (`Small (poly D a)`; I read the statement in `DCRecord.lean` lines
24–40: under H₂, `UnitTest φ`, `Flat (b^m) φ`, its first two conjuncts are F = smooth q D f and `Small F`). What it
adds: only that the digit polynomial of 306 meets the hypothesis `Small` of `frozen`; nothing on freezing. It is not
a module of the pull request and rests on 306 (and through it 304, 302), which is merged, under check, NOT recorded.

## (h) Dependence

Imports `PSGrid` (C4.85) only. Used directly: C4.72 `KL.wave`, `wave_add`, `unit_wave`; C4.74 `Fejer.block`,
`Lumen.Fejer.cross`; C4.78 `ShellEnergy.box`, `mem_box`, `height`; C4.80 definitions `cutoff`, `cells`, `width`, `level`
(`splitIndex` through them), and `equation_two` only inside `equation_four`; C4.81 `character`, `poly`, `coords`,
`quadrature`, `torusMean`, `observed`, `target`, `Bounded`, `mean_poly`, `parseval`, `equation_four` (with exactly
H₂ and `Bounded (cells) (2·cutoff)`); C4.85 the definition `Small` only (no theorem of C4.85). Nothing of C4.82–C4.84
directly; nothing of 302, 304 or 306. If `equation_four` were withdrawn, only `frozen` would fall; the other 21 rest on
C4.81's `mean_poly`, `parseval`, `coords` and definitions, which have no input from C4.80.

## Range

The generic statements need no size: any D ≥ 0, any H (≥ 1 for the bounds), any real β, t, and q > 2D. `frozen`:
100γ < min(c, 1 − 4c) ≤ 1/5 gives γ < 1/500, so i ≥ ⌈100/γ⌉ ≥ 50,001 and b ≥ 10·d ≥ 500,010 (natural division b/10
≥ 50,001). Its bound 4·b^(−5γi) ≤ 4·b^(−500) (γi ≥ 100) is below the trivial bound 4 (both sides lie in [0, 4]) at
every admissible size, but the smallest admissible sizes are b = 500,010, i = 50,001: no content at a reachable size.

## The compile (compared after my reading)

`compile-2026-12-31b/REPORT.md` and `logs/Check308.log` exist (one listing): 22 theorems, all on the three standard
axioms; TSPhase, TSSquare, TSMean, TSUnit, TSFrozen exit 0, no warnings; the five source hashes in the logs equal my
sha256 of the working copy; `Example308` exit 0. The printed statements agree with my reading in every case, including
the implicit/explicit arguments of `frozen`, `grid_mean`, `unit_family`; the report's remark that the identities need
no condition on H agrees with mine (I add: neither do the bounds other than `mean_bound`).

## Not checked; own breaches

Not checked: the C4.81/C4.80 theorems themselves (recorded, refereed earlier); the 306 statement beyond its form.
Mutants left to B (q = 2D in `grid_mean` beyond the alias case, 1/4 dropped, bound 3, unequal cell counts) not run by
me except those listed. Own breaches: none known. Nothing of mine left running on the M4; ivory ran only file handling.
