# Check B of pull request 278 (`contrib/lumen/fejer/`, claim 277), referee B

Written 2026-12-30, finished 18:00 UTC (`date -u`). Method B: `B/FIRST.md` written from TRANSFER.md §§1 to 2.3 and
C4.37 before the contributed argument was read; then own programs (`B/fejer_b.py`, `B/repro_controls.py`) on the
M4, outputs `B/s16.out`, `B/s23.out`, `B/s45.out`, `B/repro.out`. Lean not compiled by me; the Lean sources were read
as statements and set beside the compile report `compile-2026-12-30c/REPORT.md` (present when these verdicts were
written; it agrees with my reading on every statement below). The other referee's files were not read.

## Verdict

**All five end statements: CONFIRMED ON EVERY CASE COMPUTED; no error, no gap, no counterexample, no hypothesis that
nothing satisfies.** Kernel bound (`kernel_lower`), `weighted`, `count_subset`, `count`, `quadratic_count`,
`vertex_count`: each holds on every case below, hits and hypotheses in exact rationals, sums in Decimal at 70 digits.
My own proof in `FIRST.md` gives exactly the contributed constants (π²/4, 8, 36), so the bound is the natural one.
Mutants that must fail do fail (4/π² raised, multiplicity H, diagonal dropped, n/H dropped, radius beyond 1/(2H)
in the weighted form at large H); two are room (Σ|A_h| for 2Σ|A_h|; M = n − 2). The intended substitution of the
notes is right and is written only, not Lean. Nothing here decides conjecture 4, which is open.

Precision (all sections): every e(y) is evaluated after an exact reduction of y mod 1 (Fraction), a quarter-turn
split and a Taylor series on |θ| ≤ π/4 truncated below 1e-75, at 70 significant digits: absolute error < 1e-66 per
value, < 1e-58 for every sum and bound here (at most 2·10⁶ terms). A comparison counts as decided only with margin
> 1e-50. The only margins below that are 0 ≤ (sum of squares or norms) with the left side exactly 0 (empty T or
empty family), and at H = 1 the mutant "π²/4 → 1" which is an exact equality |S| = |S|.

## 1. Proved as stated? (B: own programs)

| statement | cases | failures | largest ratio count/bound (where) | smallest margin |
|---|---|---|---|---|
| kernel, direct block sum, H = 1..300 | 13,500 | 0 | 0.99999086 (H = 300, x = −13 − 1/600) | 1.1e-3 |
| kernel, closed form, H ≤ 10⁶ | 30 | 0 | 1 − 8.2e-13 (H = 10⁶, x = 1/(2H)) | 3.3e-7 |
| `weighted` (T = all hits, every 2nd, one) | 678 | 0 | 0.999919 (H = 101, one point at the endpoint) | 0 (empty T) |
| `count_subset` | 678 | 0 | 0.81057 (H = 2, six points z ± 1/4) | 0 (empty) |
| `count`, ρ ∈ {1/(2H), 1/(3H), 0, −1} | 904 | 0 | 0.81057 (same) | 0 (empty) |
| `quadratic_moment` (C4.73 applied) | 19,720 | 0 | 0.2484 (a = 1/2, r = −7/2, n = 200, h = 1) | 10.0 |
| `sum_bound` | 4,080 | 0 | 0.1027 | 17 |
| `quadratic_count`, ρ ∈ {1/(2H), 1/(5H)} | 8,160 | 0 | 0.1180 (a = 1/128, r = 0, n = 200, H = 1) | 82.9 (a = 1/7, n = 1, H = 16) |
| `vertex_count` (all hits / vertex subset / random half) | 1,800 | 0 | 0.1184 (J = 100, v = 3, β = 1/7, H = 1) | 119.2 (J = 1, v = 3, β = 1, H = 8) |
| per-v sums over |u| ≤ J vs 4(2J)√(hL) + 9/√(hL) | 3,000 | 0 | 0.1787 | 14.6 |

Sizes reached: H to 300 by direct sums and to 10⁶ in closed form (agreeing with the direct sum to < 1e-55 where both
exist); 226 (family, H) pairs over 12 values of H, H = 1 to 101 (19 kinds, two coinciding at H = 7: empty, one integer, one endpoint,
endpoints ±1/(2H) at translates −13, 0, 7, a repeated endpoint ×9, a repeated generic phase ×5, ±1/2, just beyond the
endpoint, four complete progressions and their shifts, 40 points filling the window, 60 random rationals, 60 random
points near integers); quadratics with 17 values of a (both signs, 10⁻⁶ to 1000, integral and half-integral), 5 shifts
r (including −50, 100), n ∈ {0, 1, 2, 3, 5, 10, 50, 200}, H ∈ {1, 2, 3, 5, 8, 16}; vertices J ∈ {1, 2, 5, 40, 100},
v ∈ {±1, ±3, ±50}, β ∈ {1/1000, 1/7, 1, 15}, H ∈ {1, 2, 3, 8, 16}. The expansion identity Σ_i|D_H(x_i)|² = H|S| +
2Σ_{1≤h<H}(H − h)Re A_h held to 4e-64 on all 226 families; the multiplicities #{(a, b) ∈ [0, H)²: a − b = h} = H − |h|
were checked exactly for H < 200; cancellation on complete progressions i/n + c: |A_h| ≤ 7.8e-68 when n ∤ h and
|A_h| = n when n | h (4,284 cases, n to 300, h < 120).

## 2. The record's object?

- **Phase and 2π convention:** `KL.wave x = exp(2πix)` (C4.72, `KLCoefficient`), the record's e(x). Yes.
- **Kernel:** F_H(x) = |Σ_{0≤a<H} e(ax)|²/H, the record's F_H of §2.2 exactly (same order H, same normalisation).
- **Radius and condition (3):** `Near ρ x` = some integer within ρ, closed (≤), which is ‖x‖ ≤ ρ for ρ ≥ 0 (and empty
  for ρ < 0); with ρ = 2δ it is (3) with ≤. The radius condition 2δ ≤ 1/(2H) is a hypothesis (ρ ≤ 1/(2H)).
- **The phase of (3):** `vertex β v u` = βu²/(3v), the record's βu²/(3v) (the record's derivative is its negative;
  ‖·‖ is symmetric). Grid, shift and S_J of §1 are not involved: §2.2 is a count, and so is this.
- **The counted set:** Lean counts any finite set s of integers u with |u| ≤ J and Near ρ (βu²/(3v)), for fixed v ≠ 0.
  The record's set for one v (shell K ≤ max(|u|, |v|) < 2K closed below, open above; −u/(3v) ∈ [1/4, 1] closed; (3))
  is such an s with J = 2K (integer u, |u| < 2K). Shell and vertex conditions are not in Lean and need not be: the
  statement allows every subset. One fixed v only; the sum over v is not here.
- **Normalisation:** counts are cardinalities (multiplicity per index in `count`; a set of u in `vertex_count`, where
  u and −u are distinct elements with equal phase). Sums unnormalised.

## 3. Hypotheses, joint satisfiability, the record's parameters

- `weighted`, `count_subset`: 0 < H, t ⊆ s, every i ∈ t has Near (1/(2H)) (f i). `count`: 0 < H, ρ ≤ 1/(2H).
- `quadratic_count`: a ≠ 0, 0 < H, ρ ≤ 1/(2H), 1 ≤ M, ↑(n − 1) ≤ M (natural subtraction), r any real.
- `vertex_count`: 0 < J, 0 < β, v ≠ 0, 0 < H, ρ ≤ 1/(2H), every u ∈ s with |u| ≤ J and Near ρ (βu²/(3v)).
- All jointly satisfiable (every case of §1 meets them). The record: β = R_*/N > 0 (§1); v ≠ 0 (§2.2, "when v ≠ 0");
  J = 2K ≥ 1 (K ≥ 1, §2.2); H = H₀ = ⌊K^(1/3)/10⌋ ≥ 2 for K ≥ 8000 ("For K ≥ 8000 and β > K^(−1/3)", §2.2); radius
  2δ ≤ 2K^(−1/3) ≤ 1/(2H₀) from δ = min(β, K^(−1/3)) (§2.2) and 4H₀ ≤ K^(1/3). Checked exactly for every integer
  K ≤ 2·10⁶: H₀ ≥ 2 iff K ≥ 8000, (4H₀)³ ≤ K whenever H₀ ≥ 1 (`B/s45.out`); for all K it follows from H₀ ≤ K^(1/3)/10.
  None of this needs b large: it holds for every K ≥ 8000 and every β > 0.

## 4. Constants: mutants that must fail

| mutant | result |
|---|---|
| 4/π² raised to (1 + ε)·4/π² in the kernel | FAILS at the endpoint 1/(2H): ε = 0.1 from H = 3, 0.01 from H = 10, 1e-4 from H = 91, 1e-6 from H = 907 (F_H(1/(2H))/(4H/π²) − 1 ≈ π²/(12H²): 8.2e-13 at H = 10⁶). Tight as H → ∞. |
| 4/π² → 0.41 in `weighted` | FAILS on 18 families (first H = 10, one endpoint: 41.00 > 40.86) and at H = 10⁴ (ratio 1.0116) |
| π²/4 → 1 in `count_subset` | FAILS (H = 2, six points z ± 1/4: 6 > 3; H = 3 and 4, progression i/50: 17 > 16.67, 13 > 12.5). At H = 2 the count form's constant cannot go below 2 (F_2(1/4) = 1 = H/2) |
| radius (1 + ε)/(2H) in the kernel | holds at H = 1, 2 for ε ≤ 1/10 (room); FAILS at H = 3 (ε = 1/10), H = 10 (1/100), H = 100 (1/1000), H ≥ 1000 (1e-5) |
| radius 1.001/(2H) in `weighted` | FAILS on 3 families with H ≥ 32 and in closed form at H = 200, 1000, 10⁴ |
| multiplicity H in place of H − h | FAILS on 44 families from H = 2 (e.g. ±1/2 at H = 2: 0 ≤ −4 false; H = 3 one endpoint 3.65 > 3) |
| diagonal H|S| left out | FAILS on 171 families from H = 1 |
| Σ|A_h| in place of 2Σ|A_h| (count form) | no failure on 226 families, largest ratio 0.8106: ROOM (the count form already gives away Re ≤ |·| and H − h ≤ H) |
| n/H left out of B | FAILS: H = 1, n = 8000, a = 9/(4(n − 1)), r = −(n − 1)/2: 8000 hits > 7490.0 (B = 27229.2); also n = 20000, 60000; H = 2, n = 60000: 29960 > 20513.4 |
| M = n − 2 in `quadratic_count` / in the moment bound | no failure (5,100 / 12,325 cases; ratios 0.1182 / 0.2497): ROOM |

## 5. The rules of claim 277, one by one

- 2π convention: met (`KL.wave`). Kernel normalisation at integers: met (F_H(z) = H exactly, 900 cases, z = −13, 0, 7;
  Lean `kernel_int`, and `block_lower` treats x − z = 0 separately: no division at an integer).
- Both closed endpoints ±1/(2H): met (13,500 direct cases include both; Lean `Near` is ≤). H = 1: met (F₁ ≡ 1; every x
  is a hit; x = ±1/2 has two nearest integers and is counted once per index). Negative translates: met (z = −13).
- Repeated samples: met (×9 at the endpoint, ×5 generic; `count` counts indices). Empty family: met (0 ≤ 0 exactly).
- Diagonal separately, both off-diagonal orientations, multiplicities H − h: met (exact pair count; expansion identity
  to 4e-64; Lean `row`, `norm_step`, `expansion`). The 1/H scale after normalisation: met (coefficient (H − |h|)/H² ≤
  1/H; count bound π²/(4H)(...)).
- Direct complex sums, cancellation on a complete progression, strongly resonant quadratic samples: met (S6; a ∈
  {1, 3, −2, 1/2}: all or half the phases integral, ratios ≤ 0.045; β = 15, v = ±5 gives all 43 phases integral).
- Stop or narrow if the endpoint constant fails, a zero denominator is needed at an integer, or the bound loses a
  factor growing with H: none occurs. B carries π²/4 and absolute constants; the n/H, √(HL) and 1/√(HL) terms are the
  record's own terms.
- No claim of the full shell estimate, transfer or a conjecture result: met (notes, "Limits").

## 6. The contributed controls (`check.py`, read, not run), reproduced with own code

`B/repro.out`: 121 families, 20,702 samples, 1,043 integers, 272 endpoint samples, 41 quadratic families: all as
stated. Hits per translate 8 at radius r and 4 at r − r/1000 (10 and 6 at H = 1, the wraparound): as asserted. The two
β = 15, v = ±5 families: 43 hits each. The last family (|u| ≤ 8192, β = 3/32, v = 4096, H = 16, ρ = 1/32): 1,147 hits,
B = 13,264.902528 (notes: "about 13,264.903") < 16,385: reproduced. The script's tolerances (2e-9, 1e-7) are floating
point; my reproduction is exact for the counts and 70-digit for B.

## 7. Differences from the recorded text (§2.2)

- **explicit constant:** the record's "≫ H" for F_H on ‖x‖ ≤ 1/(2H) is F_H ≥ 4H/π², both endpoints closed; the record's
  "a constant times K/H₀ + √(KH₀β) + √(K/(H₀β))" is B(4K+1, H, 4K, 2β/(3|v|)) = (π²/4)(n/H + 8M√(HL) + 36/√(HL)).
- **wider:** any finite family and any subset of hits (`count_subset`), any H ≥ 1, any β > 0, any real shift, any
  sign of v, any subset of |u| ≤ J; the record's "coefficients O(1/H₀)" is the exact identity of `weighted`.
- **narrower:** one fixed v; the per-v bound in powers of K, the sum over v, the spacing regime β ≤ K^(−1/3) and the
  bounded K are not here (the notes say so). Not an error: §2.2's last line is outside this pull request.
- **explicit constant (second derivative):** the record's "second derivative in u ≍ hβ/K" is |h·2β/(3v)| = hL exactly,
  taken into C4.73 with C = 1 (constant second derivative), μ = hL, M = 2J; the record's "Σ h^(−1/2) ≪ √H₀" is
  Σ_{1≤h<H} h^(−1/2) ≤ 2√H (`reciprocal_sum`).
- No difference marked "error".

## Points beyond the nine

**(a) The kernel.** F_H = |block|²/H, block = Σ_{a<H} e(ax); `kernel_lower`: F_H(x) ≥ (4/π²)H whenever Near (1/(2H)) x,
H ≥ 1. Equality never; the ratio at the endpoint is 2.467 at H = 1, 1.234 at H = 2, 1 + 8.2e-13 at H = 10⁶. Integers:
the separate branch x − z = 0 gives |block| = H ≥ 2H/π; no division by zero (the identity |D_H|·|sin πx| = |sin πHx|
holds at integers). Negative x: by integer translation (`block_shift`); tested.

**(b) The expansion.** Diagonal H|S| and multiplicity H − h per orientation, twice the real part: exact pair counts and
the identity to 4e-64. Repeated phases at distinct indices are separate terms. A tie (‖x‖ = 1/2 at H = 1) is one index,
counted once. Empty family: 0 ≤ 0. T a proper subset: tested (every second hit, one hit). Then |T| ≤ (π²/(4H))(|S| +
2Σ|A_h|) via Re A_h ≤ |A_h| and 0 ≤ H − h ≤ H: verified on every family.

**(c) `quadratic_count`.** It applies `Second.second_derivative` (C4.73, `SDTest`) to F(y) = h·a·y² at the unit grid
r + j: g = 2hay, second derivative 2ha, μ = h·2|a| > 0 (needs a ≠ 0, h ≥ 1), C = 1 (μ ≤ |2ha| ≤ 1·μ, equality), M with
1 ≤ M and n − 1 ≤ M; continuity and both derivatives hold everywhere, so on the closed and open spans. Then
Σ_{1≤h<H}(4M√(hL)) ≤ (H − 1)·4M√(HL) ≤ H·4M√(HL) and Σ 9/√(hL) ≤ (9/√L)·2√(H − 1) ≤ 18H/√(HL); with 2× and π²/(4H):
(π²/4)(n/H + 8M√(HL) + 36/√(HL)). Re-derived by hand (the 8 has room: 16/3 suffices; the 36 is tight up to
2√(H − 1) ≤ 2√H). n = 0, 1, 2: tested (n = 0: zero hits, B > 0; n = 1, 2 with M = 1). a < 0: tested (L = 2|a|). √(HL)
tiny (a = 10⁻⁶: B ≫ n by 36/√(HL)) and huge (a = 1000: B ≫ n by 8M√(HL)): the bound holds in both, by the same
inequality; no case loses. a = 0 is excluded, as it must be: in Lean 1/√0 = 0, and B would be (π²/4)n/H < n for
H ≥ 3 with every phase 0 a hit.

**(d) `vertex_count`.** x_u = βu²/(3v) = a(r + j)² with a = β/(3v), r = −J, j = u + J, n = 2J + 1, M = 2J (n − 1 = 2J, and
J ≥ 1 gives M ≥ 1); L = 2|a| = 2β/(3|v|) for either sign of v (Lean: `abs_div`, |3v| = 3|v|). The bijection u ↦ u + J
gives identical hit sets on 600 (J, v, β, H) cases (exact). An arbitrary subset: all hits, the vertex subset
−u/(3v) ∈ [1/4, 1], and random halves, all within B.

**(e) The intended use** (notes, last paragraph of "End statements"; written only, Lean takes J, H, ρ as inputs).
J = 2K: right for integer K (|u| < 2K). H = ⌊K^(1/3)/10⌋ ≥ 2 for K ≥ 8000: right (exactly at K = 8000, H = 2; H = 1 on
1000 ≤ K < 8000 and H = 0 below 1000, where `vertex_count` does not apply; the record uses H₀ only for K ≥ 8000).
Radius 2min(β, K^(−1/3)) ≤ 1/(2H): right, since 4H ≤ K^(1/3) (exact check above), for every β. Bound in powers of K,
with |v| ∈ [K/3, 2K) (from the shell and the vertex condition: |u| ≤ 3|v|) and K^(−1/3) < β ≤ 1:
B ≤ (π²/4)(4K + 1)/H + (π²/4)·32K√(HL) + (π²/4)·36/√(HL), i.e. about (π²/4)(40 + 14.3√β)K^(2/3) + O(K^(1/2)); my
numerical maximum of B/K^(2/3) over β ∈ {1.001K^(−1/3), 1/10, 1/2, 1} and |v| ∈ {K/3, K, 2K} is 210.7 at K = 8000,
169.8 at K = 2^18, 134.0 at K = 10^15 (limit (π²/4)(40 + 32/√5) = 134.0). So one v gives O(K^(2/3)) uniformly, which is
what §2.2 needs before its sum over O(K) values of v. The middle term needs β bounded (the record: β ≤ b^(−5γi) ≤ 1,
§1); the last needs β ≥ about K^(−2/3), given by β > K^(−1/3) in this regime. Exact counts of the record's set per v
(K = 8000 and 32768, β ∈ {1, 1/2, 3K^(−1/3)}, four v each): 0 to 5339, all |u| ≤ 2K hits 6431 to 17077, B between
54,515 and 164,694: all within B, and the true count is itself of order K^(2/3) (2064 ≈ 5.2·K^(2/3) at K = 8000), so
the exponent 2/3 cannot be improved by this route. None of (e) is in Lean.

## C4.72 and C4.73: which statements are used

- C4.72 (`KLCoefficient`, `KLMean`): `wave` (definition), `wave_int`, `wave_add`, `unit_wave`; `point` and `between`
  only through the statement of `second_derivative`. Nothing of the first-derivative estimate is used directly.
- C4.73 (`SDTest`): `second_derivative` only, with hypotheses μ = 2h|a| > 0, C = 1, 1 ≤ M, ↑(n − 1) ≤ M, continuity on
  [r, r + (n − 1)], derivatives g and 2ha on the open span, μ ≤ |2ha| ≤ μ. All discharged in `quadratic_moment`.
- If C4.73 were withdrawn: `quadratic_moment`, `quadratic_count`, `vertex_count` fall; the kernel bound, `expansion`,
  `weighted`, `count_subset`, `count`, `reciprocal_sum`, `sum_bound`, `interval_hits` stand. C4.72 supplies the
  definition of e(x) and three one-line lemmas; withdrawing its estimates would not touch 278 except through C4.73.

## 8. What the record may state

May state: "Proved in Lean (contributed, compiled here unmodified, referee B confirms on every case computed): for
H ≥ 1 and any finite family of real phases x_i with A_h = Σ e(hx_i), the number of indices with ‖x_i‖ ≤ ρ ≤ 1/(2H) is
at most (π²/(4H))(|S| + 2Σ_{1≤h<H}|A_h|) (and the weighted form with (H − h)Re A_h); for a ≠ 0, M ≥ max(1, n − 1), the
samples a(r + j)², j < n, have at most B(n, H, M, 2|a|) = (π²/4)(n/H + 8M√(2H|a|) + 36/√(2H|a|)) such indices; for
fixed v ≠ 0, β > 0, J ≥ 1, any set of integers |u| ≤ J with ‖βu²/(3v)‖ ≤ ρ ≤ 1/(2H) has at most
B(2J + 1, H, 2J, 2β/(3|v|)) elements. This is the Fourier step of C4.37 §2.2 for one v; with J = 2K, H = ⌊K^(1/3)/10⌋
(K ≥ 8000) and ρ = 2δ it gives O(K^(2/3)) per v for K^(−1/3) < β ≤ 1 (that substitution in writing, checked here)."
Must not state: the K^(5/3) count of §2.2, the spacing regime, the sum over v, the bounded-K case, any of §2.3,
(1), (2), (5), the transfer, any threshold, or anything about conjecture 4 beyond "open".

## 9. Anything that should stop the recording

Nothing. One remark for the coordinator, not a defect: the assignment's 24 theorems is 23 (compile report; my count
of `theorem` lines in the seven files also gives 23).

## Own conduct

- All computation on the M4, one process at a time, busy count 0, 0, 0, 0, 1, 0 before the six starts; every run in
  the foreground under `timeout` (10 to 50 s each); ivory used only for writing and three syntax parses (< 1 s).
- The first S1 output was produced before a change in the reporting of near-zero margins (no change in arithmetic);
  S1 was rerun with the final script (`B/s16.out`) and the two agree line for line; the first output was deleted.
- Error files on the M4 were empty and deleted; nothing of mine is running there or on ivory.
