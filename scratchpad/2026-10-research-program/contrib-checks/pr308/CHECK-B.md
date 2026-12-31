# Pull request 308, `translation-square` (claim 307): referee B

Written 2026-12-31 from 12:01 UTC (FIRST.md) to 12:11 UTC (date -u). Lean not compiled by me. Files: `pr308/B/` (FIRST.md,
exact308.py/.out, digits308.py/.out, controls308.py/.out). Programs written from the definitions; the contributed
`check.py` and `reproduce.sh` were read, not run. The other referee's files were not read.

## Verdict

**PROVED AS STATED, on every case computed** (the Lean proofs read as statements; their content tested): `expansion`,
`square_poly`, `power_poly`, `torus_mean`, `grid_mean`, `unit_family`, `diagonal_bound` hold on every case computed,
exact in the cyclotomic integers for rational β, t, z, and at 80 digits (error < 1e−68) for irrational β, t. `frozen`
is C4.81's `equation_four` applied to the family |A(τ_s, ·)|²/4 and multiplied by four; its algebra (the two
quarter identities, the identity behind `discrepancy` for this family, the `Bounded` hypothesis) is confirmed on
small grids, its bound 4·b^(−5γi) is NOT tested and cannot be (range b ≥ 500,010, i ≥ 50,001). No error, no gap,
no counterexample, no hypothesis nothing satisfies. Hypotheses stronger than needed: H > 0 in `pulse_bound`,
`small`, `unit_family`, `diagonal_bound` and `frozen` (room, below). Conjecture 4 stays open; nothing here decides it.

## What I wrote first (FIRST.md, before reading the argument)

From TRANSFER.md §3 and the definitions: A(t, z) = H^(−1)Σ_{h<H}F(z + hβP′(t)), P′ = (2t, 3t²); coefficients
c_k = a_k·π_k(t), π_k = H^(−1)Σ_h e(hβ(2k₁t + 3k₂t²)) (sign +, |π_k| ≤ 1, π_k = 1 at an exact resonance; H = 0
gives A = 0 under Lean's 0⁻¹ = 0); |A|² = Σ_{|ℓ|∞≤2D} C_ℓ e(ℓ·z), C_ℓ = Σ over ALL ordered pairs (u, v) of the box
with u − v = ℓ of c_u·conj(c_v); mean C_0 = Σ|a_k|²|π_k|²; grid mean exact iff no nonzero ℓ of box 2D is ≡ 0 mod
q, so for every coefficient choice iff q ≥ 2D + 1; alias at q = 2D; |F| ≤ 2 ⇒ |A|²/4 ≤ 1; (4) applied to
g_s = |A(τ_s, ·)|²/4 needs `Bounded M (2D)` with D = cutoff and gives 4·b^(−5γi) after scaling, weights the actual
shares. My reading and the contributed statements agree on every point; nothing in FIRST.md had to be corrected.

## 1. Each end statement against computation (question 1)

Exact arithmetic (exact308.out): Z[ζ_n], every quantity scaled by an integer into the ring, a difference declared
zero only when its reduction mod the n-th cyclotomic polynomial vanishes. D = 0, 1, 2; H = 0, 1, 2, 3, 5;
(β, t) ∈ {(1/5, 2/3), (−2/7, −1/2), (0, 2/3), (1/2, 1/2), (3, 5/4), (1/4, 0), (1/3, −3/2)} (negative t, t outside
I, β = 0, negative β); coefficients Gaussian rationals (random full box; corners (D, −D), (−D, D); a repeated-
difference family with cancellation; the alias family ±(2, 0); a constant for D = 0). Points: every node of the
grids of orders 2D + 1, 2D + 2, 2D + 3 and 2D, and four points off the grid and outside the unit square
((1/3, −5/2), (7/4, 9/5), (−2/3, 1/6), (13/6, −11/4)). 315 configurations, 1190 fields, field order ≤ 420:
**64,267 exact checks, 0 failures**, 2632 exact resonances (π_k = 1 exactly), 945 grid-mean checks with q > 2D.

| Statement | What was compared | Result |
|---|---|---|
| `phase`, `expansion` | direct average of translates against Σ_k a_kπ_k e(k·z); closed form Hπ_k(e(s) − 1) = e(Hs) − 1 | exact, all |
| `square_poly`, `power_poly` | A·conj(A) against the difference-box polynomial with all ordered pairs | exact, all |
| `square_zero`, `power_dc` | C_0 against Σ|a_k|²|π_k|² | exact, all |
| `torus_mean` | C_0 = diagonal (exact); the mean as the constant coefficient is C4.81's `mean_poly` | exact |
| `grid_mean` | (1/q²)Σ_nodes |A|² against the diagonal, q = 2D+1, 2D+2, 2D+3 | exact, 945 of 945 |
| identity at every q | grid mean = C_0 + Σ_{ℓ≠0, q∣ℓ} C_ℓ (also at q = 2D) | exact, all |
| `pulse_bound`, `small`, `unit_family` | |A|²/4 ≤ 1 for certified |F| ≤ 2 (below) | holds |
| `diagonal_bound` | diagonal ≤ Σ|a|²; H = 1 gives equality | holds |

80 digits (digits308.out, part 1): β ∈ {√2/7, −√5/3, π/100, √3, 0, √2/1000}, t ∈ {−√3/2, (√2+1)/4, 0.618…, 1.7,
√2/2, −2.25}, z ∈ {(−3.3, 12.71), (√2, −√5), (π, −π/3), …}, D = 0 to 3, H = 1, 2, 4, 6: 936 comparisons, largest
residual 1.3·10^(−76) (expansion, square, C_0 = diagonal); grid means at q = 2D + 1, 2D + 2: largest residual
4.2·10^(−78). Each e(x) to 1e−75; stated error of every sum below 1e−68; tolerance 1e−60.

Bounds (part 2), 60 random (H ≤ 6, β, t ∈ [−3, 3], z ∈ [−10, 10]²) per family, |F| ≤ 2 certified: a Rudin–Shapiro
product F = P(e(z₁))Q(e(z₂))/4 (|P|² + |Q|² = 8, so |F| ≤ 2 although Σ|a_k| = 4): max |A|²/4 = 0.6238; random
families with Σ|a_k| = 2 (D = 1, 2): 0.3313, 0.1713; F = 2e(z₁): 1.000000 (equality at a resonance, H = 3,
β·2t = 1: |A|²/4 = 1 exactly). The bound |A|²/4 ≤ 1 is attained: no room in the constant four.

`frozen`. Not testable at its sizes. Tested instead (part 3): C4.81's generic `discrepancy` for the family
g_s = |A(τ_s, ·)|²/4, L = 2D (D = 1, 2), on 20 grids satisfying `Grid` (M = 1, 2, 3, 5; w = 1/(4M); N ∈ {161/3,
403/2, 1201/3, 97, 2001/5}; ξ ∈ {2/7, −5/3, 1/3, 0, 7/2}; 0 < R ≤ N; 7 grids with unequal cell counts), samples,
cells, fractional parts and weights exact rationals, τ_s arbitrary rationals (negative, outside I, not in their
cell), F random with Σ|a| = 2, a single mode 2e(z₁), and a two-mode family; observed computed directly (the
translates evaluated, one denominator, floor selector); the mass Σ_s P_s Σ_{0<|k|∞≤2D}|S_s(k)|² computed from its
definition, not assumed. 120 families: the identity observed − Σ P_s·diag(τ_s)/4 = Σ_s P_s Σ_{ℓ≠0} C_ℓ(s)/4·S_s(ℓ)
within 4.8·10^(−80); |observed − target|² ≤ mass in 120 of 120; largest ratio 0.0025 (far from equality on these
sizes). The quarter identities `observed_quarter`, `target_quarter` are linearity of both averages (read; the
scaled and unscaled comparisons above agree).

## 2. The object against the record (question 2; point (a))

- `move`, `meanShift` = §3's A(t, z) = H^(−1)Σ_{h<H}F(z + hβP′(t)) with P′(t) = (2t, 3t²): the same (h from 0 to
  H − 1, normalisation 1/H, 2π convention e(x) = exp(2πix) through `wave`). The phase of `pulse` is +hβ·k·P′(t),
  the record's e(hβk·P′(t)) in (6): same sign.
- "polynomial test in z of degree at most 2D and norm at most four": `power_poly` (degree box 2D, closed),
  `small` + `power_norm` (|A|² ≤ 4), `unit_family` (|A|²/4 is `Bounded`: ∀ i < M, ∀ real z, |poly L (A i) z| ≤ 1,
  as Lean prints it in the 30e compile). The square is taken AFTER the average (`powerTest` = |meanShift|²).
- "Apply (4)": `frozen`. `observed R N ξ w F` = Σ over the samples t = (j + ξ)/N of [1/2, 3/4) of
  F_{⌊(t−1/2)/w⌋₊}(frac(Rt²), frac(Rt³)), divided by the count of all samples; `target M N ξ w u` = Σ_{i<M}
  weight_i·u_i with weight_i the share of J_i in the sample (C4.77). With R = `level` = b^(i−m) = R_*, M = `cells`
  = ⌈b^(m+3γi)/4⌉, w = 1/(4M), D = `cutoff` = ⌈b^(m+γi)⌉: the record's grid, partition, z(t) and Pr(J).
- Inner integral of (6): `torus_mean` gives the C4.81 mean (limit of the lower-left Riemann sums, equal to the
  constant coefficient) = Σ_k|a_k|²|π_k(t)|², the record's Σ_k|F̂(k)|²|H^(−1)Σ_h e(hβk·P′(t))|² with F̂(k) = a_k
  for F = poly D a. The equality of that mean with ∫dz is on paper (C4.81), not in Lean.
- **What `frozen` is and is not.** It is (4) for the family indexed by the cells, g_s = |A(τ_s, ·)|²/4, with ANY
  reals τ_s (Lean's τ : ℕ → ℝ; nothing ties τ_s to J_s; I tested τ_s outside their cells). Its observed side has
  |A(τ_{J(t)}, z(t))|², NOT |A(t, z(t))|². Not in it: the Cauchy–Schwarz step, the freezing cost O(DHβw) (claimed,
  issue 309, per the assignment), the unfreezing, Pr(J) → w/|I|, the integral over t, the bounds below (6) (low and
  high modes, Σ|F̂|² ≤ 4, the square root), the translation of the sample and the Taylor step, (5), (1). It is
  about a trigonometric polynomial F of degree ≤ D with |F| ≤ 2, not about the record's convolution.

## 3. Hypotheses (question 3)

As Lean prints them (Check308.log): `frozen`: 2 ≤ b; 0 < c; 0 < γ; 100γ < min c (1 − 4c); ⌈100/γ⌉₊ ≤ i; i ≤ d;
d ≤ b/10 (natural division); b^((1−c+6γ)d) ≤ N; 0 < H; Small (poly (cutoff b i c γ) a); then ∀ β ξ τ.
`grid_mean`: 2D < q. `unit_family`: 0 < H; Small (poly D a). `pulse_bound`, `small`, `diagonal_bound`: 0 < H.
`mean_bound`: 0 < H and the termwise bound. The identities (`phase`, `expansion`, `gap_mem`, `cross`, `pair_sum`,
`square_poly`, `square_zero`, `power_poly`, `power_dc`, `torus_mean`, `unit_poly`, `unit_mean`, `power_norm`,
`observed_quarter`, `target_quarter`) take no hypothesis: they hold for H = 0, D = 0, β = 0, any t.
Jointly satisfiable: c = 1/5, γ with 100/γ = 50,001, i = d = 50,001, b = 500,010, N = b^((1−c+6γ)d), H = 1,
a = 0. The record's own choices meet them: H = ⌊b^(−γi)/β⌋ ≥ b^(4γi) ≥ 1 (§3 third paragraph with β ≤ b^(−5γi) of
§1); |F| ≤ 2 (§3 second paragraph, "‖F‖∞ ≤ 2", for the convolution; for the finite construction C4.85's
`sup_bound`); F of degree < D (the convolution with F_D ⊗ F_D), inside poly D; the freezing point in each J (§3
fourth paragraph) is one admissible τ_s; the range of §1 (with T = ⌈100/γ⌉) is H₂.
**Stronger than needed (room):** 0 < H in `pulse_bound`, `small`, `unit_family`, `diagonal_bound` and `frozen`:
for H = 0, Lean's pulse = block 0 x / 0 = 0 and meanShift = 0/0 = 0, so every conclusion holds trivially (exact
H = 0 cases above, all identities hold; the compile report's "only the bounds need H > 0" is too strong: only
`mean_bound` with a negative B needs it). Through `equation_four`, `frozen` carries C4.80's unused hypotheses
(c > 0 and 100γ < c, recorded there). `grid_mean`'s q > 2D is sharp (below).

## 4. Constants and mutants (question 4)

| Mutant (own code) | Result |
|---|---|
| the square before the average (mean of |F|² over the translates) | fails at 1848 of 4620 exact points; the notes' case (unit wave, H = 2, half-period step): A = 0 exactly, mean of squares 1 |
| conjugate on the other factor (Σ conj(c_u)c_v) | fails at 3218 of 4620 points |
| q = 2D in `grid_mean` | fails in 119 of 245 exact cases (always for random coefficients), 24 of 24 at 80 digits; ±(2, 0): order 4 gives 4, order 5 gives 2 (exact) |
| degree box 2D − 1 | fails at 3277 of 4340 points |
| P′ replaced by (2t, 3t) | fails at 1785 of 4620 points (holds only where t ∈ {0, 1} or β = 0) |
| 1/H² in place of 1/H in `pulse` | fails at 3415 of 3465 points (H ≥ 2) |
| opposite sign of the pulse phase | fails at 1563 of 4620 points |
| the 1/4 dropped in `unit_family` | F = 2e(z₁): |A|² = 4: `Bounded` (sup ≤ 1, the hypothesis of (4)) fails |
| `Small` with bound 3 | F = 3e(z₁) at a resonance: |A|²/4 = 9/4 > 1: `Bounded` fails |
| H = 1 (degenerate, must hold) | π = 1, diagonal = Σ|a|² exactly (exact and 80 digits) |
| equal weights 1/M in the target | single mode 2e(z₁), τ_s alternating π = 1, 0: observed = Σ P_s·diag exactly (to 1e−80), the 1/M target off by up to 0.0385 (counts 7, 6) in 32 families; the inequality with the mass does NOT fail (largest ratio 0.0025): **room**, not a pass |

The equal-weight mutant cannot fail the mass bound at the sizes reached: its error Σ(P_s − 1/M)·diag_s is of order
1/(Nw), and the mass is of order (modes)/(Nw) or larger on small grids; this is the record's own "replacing Pr(J)
by w/|I| costs O(1/(Nw))". The mutant failures below 100 % are the configurations where it coincides with the true
object (β = 0, resonance, D = 0, symmetric coefficients). The constant 4 in 4·b^(−5γi) is |A|² = 4·(|A|²/4); the
factor in |A|²/4 ≤ 1 is attained. A lowered constant in `frozen` cannot be tested.

## 5. The rules of claim 307 (issue 307, read only; closed as delivered)

- Signed frequencies, nonreal coefficients: met (both signs, corners, Gaussian rationals).
- Repeated differences and cancellation, collisions at zero: met (C(1,0) = 0, C(0,0) = 3 reproduced; C_0 = diagonal).
- H = 1, rational resonances, an off-grid point: met (2632 exact resonances; points off the grid and outside [0, 1)²).
- A phase where the conjugation sign matters: met (conj mutant fails; the notes' control 4 against 0 reproduced).
- Direct translates against the squared test and a sufficiently fine independent grid: met (orders 2D+1 to 2D+3).
- An aliasing control: met (q = 2D).
- The actual square of the averaged function: met (`powerTest` = |meanShift|²).
- Exact normalisation in H and the grid order: met (1/H; q > 2D, sharp).
- No dimension or H loss: met (4·b^(−5γi): no factor of M, D or H).
- Applicability to the polynomial of #306: met only through the optional example, which depends on 306 (merged, NOT
  refereed, NOT recorded): it may not be recorded as met until 306 is.
- Stop or narrow on a coefficient convention change or an extra smoothness or alignment hypothesis: none found
  (coefficients are those of `poly`; only |F| ≤ 2; τ arbitrary).
- "Leave the shift comparison, freezing costs, t-average estimates and high modes separate": met. `frozen` goes one
  step beyond the claim's listed aims ("scaled for C4.81"): it is the application of (4), not more.

## 6. The contributed controls (check.py, read, not run)

72 cases × 10 comparisons = 720: the count re-derived from the reading (three D, four arrays, six (H, β, t),
four points × two, one C_0, one grid of order 2D + 1). Its double-precision residual 8.26·10^(−14) is not
reproduced number by number (its random draws are not mine); my exact and 80-digit checks cover the same
comparisons. The four controls reproduced exactly (controls308.out, exact308.out): C(1,0) = 0 and C(0,0) = 3; the
reversed conjugation gives 4 against |A|² = 0 at z = (1/4, 0); ±(2, 0) gives 4 on order 4 and 2 on order 5; the unit
wave with H = 2 and a half-period step gives A = 0.

## 7. Differences from the recorded text

- Wider: any real β, any H ≥ 1 (no H = ⌊b^(−γi)/β⌋), any t, any reals τ_s, any real shift, any polynomial of degree
  ≤ D with |F| ≤ 2 (the record's F has degree < D).
- Narrower: F a trigonometric polynomial (the record's convolution is one; C4.85's finite smoother is one only
  through 302, not used here); the mean is C4.81's Riemann-sum limit; the integral is on paper.
- Explicit constant: 4·b^(−5γi) with constant 4 for the application of (4), all of its strength C4.80's.
- Error: none.

## 8. What the record may state (question 8)

"In Lean (pull request 308, given C4.81 and through it C4.80): for every trigonometric polynomial F of coordinate
degree ≤ D and all real β, t, H ≥ 1, the average A(t, ·) of F over the translates z + hβ(2t, 3t²), h < H, is the
polynomial with coefficients a_k·H^(−1)Σ_h e(hβ(2k₁t + 3k₂t²)); |A|² is a polynomial of degree 2D whose coefficient
at ℓ sums a_u conj(a_v)-type products over all ordered pairs with u − v = ℓ; its mean (limit of grid means, and the
mean on every grid of order > 2D) is Σ_k|a_k|²|π_k(t)|², the inner integral of display (6) of C4.37 §3 up to the
identification of that mean with the integral; and if |F| ≤ 2, then under the hypotheses of `equation_two`, with D
the cutoff, for any reals τ_s one per interval, |E_t|A(τ_{J(t)}, z(t))|² − Σ_J Pr(J)·Σ_k|a_k|²|π_k(τ_J)|²| ≤
4b^(−5γi). The range begins at b ≥ 500,010, i ≥ 50,001."
Must NOT state: the Cauchy–Schwarz step, the freezing or unfreezing cost, Pr(J) → w/|I|, display (6) as a bound,
the estimates below (6), (5), (1), the transfer estimate; anything about the record's convolution F; that the mean
is an integral in Lean; applicability to 306's polynomial as recorded (306 is not); content at a reachable size;
anything on conjecture 4 beyond "open".

## 9. Anything that should stop the recording

Nothing. The scan of the brief's rule 5 over the five files: no hit (and the compile report's scan agrees).
Nothing suspicious in the notes, scripts or issue.

## Dependence (point (h)) and range

Used by name: C4.81 `character`, `poly`, `torusMean`, `quadrature`, `observed`, `target`, `Bounded` (definitions);
`mean_poly` (in `torus_mean`, `unit_mean`; no hypothesis), `parseval` (in `grid_mean`, with L = D and 2D < q),
`coords` (in `gap_mem`), `equation_four` (in `frozen`, with H₂ and `Bounded (cells) (2·cutoff)` from `unit_family`
at M = cells, D = cutoff). C4.80: `cutoff`, `cells`, `width`, `level` (definitions; its theorems only inside
`equation_four`); `splitIndex` only in the example. C4.85: `Small` only. C4.74: `block` (in `pulse`) and `cross`
(e(x)·conj e(y) = e(x − y), in `cross`). Also C4.72 `wave`, `wave_add`, `unit_wave` and C4.78 `box`, `mem_box`,
`height`. Nothing of C4.73, C4.75 to C4.77, C4.79, C4.82 to C4.84 by name, nothing of 302, 304, 306 in the modules.
If C4.80 were withdrawn only `frozen` falls; without C4.81 the five theorems naming its results fall (`gap_mem`,
`torus_mean`, `unit_mean`, `grid_mean`, `frozen`) while the rest stand in content.
Range: `frozen` names the record's parameters: 100γ < min(c, 1 − 4c) ≤ 1/5 forces γ < 1/500, so i ≥ ⌈100/γ⌉ ≥
50,001 and ⌊b/10⌋ ≥ d ≥ 50,001, b ≥ 500,010 (attained at c = 1/5, 100/γ = 50,001). No content at a computable
size. The generic statements hold from D = 0, H = 0, q = 2D + 1; their bounds (|π| ≤ 1, diagonal ≤ Σ|a|²) are the
trivial ones and are attained. `frozen`'s bound is below the trivial 4 for every b in its range.

## The optional example (point (g))

18 lines at the end of NOTES.md, not a module of the pull request; the compile report says it compiles (exit 0,
2.1 s). It applies `frozen` to F = poly D a with a = `coeff (meshSize b m D) D (differenceTest b m φ)`, taking
`Small F` from `prepared_test` of 306 (`e.2.1`, its second conjunct, as printed in the compile report), under H₂,
H > 0, `UnitTest φ`, `Flat (b^m) φ`. What it adds: the digit polynomial of 306 meets the one hypothesis of `frozen`
beyond H₂ and H > 0. It adds nothing else (no use of 306's low-mode or energy bounds) and rests on 306, which is
not refereed or recorded.

## The compile report and Check308.log (read after FIRST.md and my computations)

The 22 printed statements agree with my reading of the sources and with FIRST.md, symbol by symbol (`move`,
`pulse` with `block`/H, `squareCoeff` over `pairs D` filtered by `gap`, `diagonal`, `powerTest`, `frozen` with
`have D/M/w`); all on the three standard axioms; the compile report's list of declarations "only in the log"
matches. One difference of reading: the report says the bounds need H > 0; they do not (section 3).

## What I did not check

The Lean proofs beyond their statements (Lean not compiled by me); anything at the record's sizes; the size of
4·b^(−5γi); issue 309; 302, 304 and 306 (only the statement of `prepared_test`). Nothing of mine is left running on
ivory or on the M4 (both runs ended; outputs copied here; error files, empty, deleted there).
