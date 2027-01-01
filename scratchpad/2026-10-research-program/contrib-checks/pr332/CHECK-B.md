# Pull request 332 (`integral-six`, claim 331): check by referee B

Written 2027-01-01 from 12:06 UTC. Method B: `B/FIRST.md` (the record's display (6), my own derivation, the energy
constant, what the sample comparison needs, degenerate cases) written from TRANSFER.md §2–§3, the entries C4.37,
C4.88–C4.90, C4.92 and the Lean STATEMENTS only, before the proofs, the notes' proof audit or `check.py`; then my own
programs (`B/spatial_exact.py`, `B/six_numeric.py`, `B/controls.py`, outputs `*.out`; run on the M4). Lean not compiled
by me. Contributed scripts read, not run. Statements of 326, 328, 330 and of the recorded entries taken AS GIVEN.

## Verdict

**PROVED AS STATED (all ten theorems), given the statements of 326, 328, 330 and of C4.88, C4.89, C4.90, C4.92 as
printed.** Each end statement is confirmed by my own derivation and on every case computed; no error, no gap, no
counterexample, no hypothesis that nothing satisfies. The compile logs of this batch (`compile-2027-01-01b/logs/
ISSpace.log`, `ISEnergy.log`, `ISRecord.log`: exit 0, warnings as errors; `Check332.log`: all ten on the three
standard axioms) print exactly the statements I read; `REPORT.md` of that compile did not exist when I wrote this.

| Theorem | Verdict | Rests on (beyond definitions) |
|---|---|---|
| `inner_integrable` | confirmed | C4.89 `power_poly`; 326 `poly_integrable` |
| `inner_mean` | confirmed | C4.89 `power_poly`, `power_dc`; 326 `poly_mean` |
| `outer_integrable` | confirmed | `inner_mean`; 328 `continuous_diagonal` |
| `energy_eq` | confirmed | `inner_mean`; 328 `exchange` |
| `six` | confirmed | `energy_eq` (definitional unfolding) |
| `unit_response` | confirmed | 330 `transfer` (n = 1); 328 `continuous_pulse`; C4.90 `response_le` |
| `weighted_energy` | confirmed | `energy_eq`, `unit_response`; 330 `high`; C4.92 `split_sum`, `step_size`, `record_params` |
| `measured` | confirmed | `energy_eq`; 328 `time_mean`; C4.92 `step_size`, `record_params` |
| `prepared` | confirmed | C4.88 `prepared_test` (conclusions 1, 2, 3, 5, 6); `weighted_energy`, `measured` |
| `test` | confirmed | `prepared`; C4.90 `bounded_test` |

## The identity against display (6) (point (a))

**The record, word for word** (TRANSFER.md §3, fourth paragraph): "Thus it suffices to bound the independent integral
(1/|I|)∫_I∫|A(t,z)|² dz dt = Σ_k |F̂(k)|² (1/|I|)∫_I |H⁻¹Σ_{h=0}^{H−1} e(hβ k·P′(t))|² dt. (6)", with I = [1/2, 3/4),
P = (t², t³), A(t,z) = H⁻¹Σ_{h<H} F(z + hβP′(t)), F the record's convolution, ∫dz over the torus.
**`six` as printed**: 4·∫_{t∈Ico(1/2,3/4)} ∫_{z∈Ico(0,1)×Ico(0,1)} ‖meanShift H β (poly D a) t z‖² = Σ_{k∈box(D+1)} ‖a k‖²·
(4·∫_{Ico(1/2,3/4)} ‖pulse H β t k‖²), for every D, H : ℕ, β : ℝ, a : ℤ² → ℂ. With `move β t h` = (hβ·2t, hβ·3t²) =
hβP′(t), `meanShift` = (Σ_{h<H} F(z + move))/H, `pulse` = `block H (β·slope k t)`/H, `slope` = 2k₁t + 3k₂t², `box (D+1)`
= [−D, D]², 1/|I| = 4, the unit square of area one: **the same three integrals, the same normalisations, the same A
and p_k, word for word**, for every trigonometric polynomial of degree D in place of the record's convolution (F̂(k) =
a_k). The inner integral is the real Bochner integral of the real function ‖A‖² (`space` : ℝ; the proof passes through
the complex cast by `integral_complex_ofReal` and injectivity, which gives back the real integral). Integrability is
proved at both levels as separate theorems (`inner_integrable` on `square` = Ico×Ico, `outer_integrable` on I); the
identity itself is evaluated exactly per t (no Fubini): as in my derivation (FIRST §2), only finite sums are exchanged.

**My derivation** (FIRST §2) gives the identity for any complex a_k, any real β (either sign, zero), any D, H ≥ 1; at
H = 0 both sides are 0 by totalised division (formal, as the notes say). Computed:
- **Spatial identity exactly** (`spatial_exact.out`): |A(t,·)|² evaluated POINTWISE from the definition at the q² nodes,
  q = 2D + 1 > 2D (exact integral of a degree-2D polynomial), in Q(ζ_M) with M ≤ 1500, zero test modulo Φ_M: **492/492
  exact equalities** (D = 0, 1, 2; H = 1..4; t ∈ {1/2, 3/5, 2/3, 5/8, 7/10} and t = 1/3, −3/4 outside I; β ∈ {1/3,
  −2/5, 0, 3/7, −1/6, 5/4}; random Gaussian-integer a). Degenerate cases exact: single mode, opposite modes ±(1, 2)
  (and p_{−k} = conj p_k exactly), F constant (26 = |5 − i|²), H = 1 and β = 0 (Parseval, 75 = Σ|a|²).
- **Time integrals** (`six_numeric.out` §1): composite Simpson with the rigorous bound (b − a)h⁴max|f⁗|/180,
  |(e^{iφ})⁗| ≤ A⁴ + 6A²B + 3B² for quadratic φ: 48 cases, 0 ≤ Q_k ≤ 1, Q_(0,0) = 1, Q_k = Q_{−k}; |n vs 2n| ≤ 7.3·10⁻¹⁰
  within the bound (below 10⁻¹⁴ the floating roundoff dominates the bound).
- **Both sides of `six`** (§2): LHS = 4·Simpson(n = 100) of a 20×20 Gauss–Legendre spatial integral of |A|² from
  `meanShift` (not a uniform grid), RHS = Σ|a|²Q_k: six mixed complex examples, D ≤ 2, H ≤ 5, β of both signs;
  differences 10⁻¹⁷ to 8.5·10⁻⁷ (the largest at H = 2, β = 1.13, inside the a-priori Simpson error of the LHS t-rule,
  ≈ 4·10⁻⁶). These small cases test the identity's shape and normalisation only.

## The glue with 326, 328, 330 (point (b))

Used, as printed in `Check326/328/330.log` and the merged sources: 326 `square` (= Ico(0,1) ×ˢ Ico(0,1), the set in
`space`), `mean` (complex set integral over `square`), `poly_integrable`, `poly_mean` (mean (poly L a) = a(0,0)); 328
`uniform f` = 4∫_{Ico(1/2,3/4)} f, `timeSpectrum` = Σ_{box(D+1)} ‖a k‖²·uniform(‖pulse‖²), `continuous_pulse`,
`continuous_diagonal`, `exchange` (uniform(diagonal) = timeSpectrum), `time_mean`; 330 `continuousPower` = 4∫_I‖pulse‖²
(definitionally the summand of `timeSpectrum`), `transfer`, `high`. Same sets (Ico square, Ico interval), same measure
(volume), same sample (`realAvg`/`empirical` over `window ξ N (1/2) (1/4)`, points `torus (curve R t)`), same D =
`cutoff`, β = `level`/N, H = `steps (b^(γi)) β`, same factor four. `time_mean` needs 0 < H and H·|β| ≤ b^(−(γi)):
from C4.92 `step_size` (H·|R/N| ≤ G⁻¹) after `rpow_neg`; `Small`, `Regular` are hypotheses of `measured` and are
passed unchanged. `test` uses C4.90's `bounded_test`, not 328's `reduction` (either would do).
**Commits**: the three commits of the notes' table (`bf707da8…`, `a9ae1ed1…`, `546419ca…`) and the base
`c4dce485…` are in the local object store; `git diff <commit> ea433b91 -- <topic>` is empty for each of the three
topics, and the recorded topics (paired-heads/TRANSFER.md, translated-test, sampled-diagonal, translation-square,
digit-centering) are unchanged from `c4dce485` to `ea433b91`; HEAD (`730e7fea`) equals `ea433b91` on all four topics.
**The merged sources are exactly the ones the notes built against.**

## `weighted_energy`: my constant against the Lean (point (c))

Mine (FIRST §3): ℰ = Σ|a_k|²Q_k, 0 ≤ Q_k ≤ 1; low box ≤ 16π²G⁻¹⁰·1, high part ≤ 3G⁻⁴·Σ|a|² ≤ 3G⁻⁴; ℰ ≤ 16π²G⁻¹⁰ +
3G⁻⁴. Lean: `split_sum` (C4.92) with S = box(cutoff + 1), U = box(radius b m + 1), f = continuousPower, f ≤ 1
everywhere (`unit_response`, needs H > 0: `step_size`), f ≤ B = 3b^(−4γi) on S∖U by `high` (k ∉ box(radius + 1),
i.e. |k|∞ > b^(m/3), every K, no upper cutoff); L + B = `upper`. **Identical constant.** No d ≤ b/10: the printed
hypotheses of `weighted_energy`, `high` and `record_params` lack it (confirmed). With rational π bounds (333/106,
355/113): upper ≤ 0.187501·G⁻³ for G ≥ 16, against C4.92's sampled (16π² + 833)G⁻³ ≈ 990.9G⁻³.

## `measured`, `prepared`, `test` (point (d))

`measured` = 328's `time_mean` with `timeSpectrum` rewritten as ℰ by `energy_eq`: constant (512π + 1) unchanged
(512π + 1 ∈ (1609.452, 1609.496)). `prepared`: C4.88's `prepared_test` gives F = `smooth q D f` = `poly D a` (used
right to left, `rw [← he]`), `Small F`, the Lipschitz bound (literally `Regular`), Σ_{box(D+1)}|a|² ≤ 1 and
Σ_{box(radius b m + 1)}|a|² ≤ 16π²b^(−10γi), with m = `splitIndex c i`, D = `cutoff`: **exactly** the hypotheses of
`weighted_energy` (hs, hu) and `measured` (hs, hf); conclusions 4 (a(0,0) = 0) and 7 (smoothing) are not used. `test`:
`bounded_test` (‖E_j U·V‖² ≤ E_j‖V‖² for |U| ≤ 1 on the same window) then linarith with both parts of `prepared`.
**End bound** 16π²G⁻¹⁰ + 3G⁻⁴ + (512π + 1)G⁻³ against C4.92's `translated_test` (16π² + 1024π + 837)G⁻³: G³·(C4.92 −
here) ≥ 512π + 833 > 2441 for every G ≥ 1 (exact rationals): smaller, G³×bound < 1609.69 at G = 16 against > 4211.81.
Why: the integrated high response decays like 3G⁻⁴ (330) where the sampled one was 833G⁻³ (C4.91 at a = G⁻³), and the
continuous unfreezing (328) costs (512π + 1) where C4.90's sampled route cost (1024π + 4). Both bound the same left
side |E_j U(t_j)A(t_j, Z_j)|² for the same F, window and U; C4.92 through the sampled spectrum Σ|a|²ρ_k, this one
through the integral ℰ(F): the same statement by two routes, this one with the smaller constant.

## What it is and is not (point (e))

It is: display (6) as an identity of Lebesgue integrals for every trigonometric polynomial (not only the record's
convolution: wider as an identity); the bound ℰ ≤ 16π²G⁻¹⁰ + 3G⁻⁴ under two coefficient hypotheses; the comparison of
the sample mean of |A|² with ℰ; and, for the finite smoother of C4.85/C4.88 applied to the Lean difference test, the
bound for the translated square. It is not: an identification of that smoother with the record's convolution F =
f*(F_D⊗F_D), nor of the Lean difference test with φ − Πφ (on paper, C4.88), nor of the corner mean with the area
average (claim 333, open); not the translation of the sample, not the square root, not (5), not (1); no constant
propagated to the original correlation or the iteration (as the notes say); nothing on conjecture 4 (OPEN).

## The nine common questions

1. **Proved as stated**: yes, all ten (derivation written first; 492 exact spatial cases; numeric six with stated
   error; constants exact). None fails. Given 326, 328, 330 (merged, not refereed) and C4.88–C4.92 as printed.
2. **The record's object**: same phase 2ut + 3vt² and 2π convention (`wave`), same A, p_k, square, interval, factor
   four, sample window and curve point Z_j = ({Rt²}, {Rt³}); the low set closed (|k|∞ ≤ b^(m/3), by `radius` = ⌊·⌋ and
   box(·+1)) and the high set open, as in C4.92. F is the finite node sum, not the record's F (see point (e)).
3. **Hypotheses** (as printed): b ≥ 2, 0 < c, 0 < γ, 100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ i, i ≤ d, d ≤ b/10
   (`measured`, `prepared`, `test`; not `weighted_energy`), b^((1−c+6γ)d) ≤ N; energy ≤ 1 and low sum (weighted);
   Small, Regular (measured); UnitTest φ, Flat(b^m) φ (prepared, test); |U| ≤ 1 on the window (test). They hold
   together: b = 10⁶, i = d = 10⁵, γ = 1/1000, c = 25001/200000, N = b^88100 (exact: 100γ = 1/10 < c = 0.125005 <
   1 − 4c; ⌈100/γ⌉ = 10⁵; d = b/10; (1 − c + 6γ)d = 176199/2 ≤ 88100), φ = 0. Record's sentences: §1 (scales, T =
   ⌈100/γ⌉, d ≤ b/10, N), §3 ("H = ⌊b^(−γi)/β⌋", "bounded by one", Σ|F̂|² ≤ 4 where C4.88 gives ≤ 1).
   **Range**: `measured`, `prepared`, `test` from b ≥ 500,010 and i ≥ 50,001; `weighted_energy` from b ≥ 2 with i ≥
   50,001 (γ < 1/500 forces i > 50,000). At b = 500,010, γi = 100 (G = b^100): 16π²G⁻¹⁰ ≈ 10^(−5696.78), 3G⁻⁴ ≈
   10^(−2279.11), (512π + 1)G⁻³ ≈ 10^(−1706.49) = the end bound (C4.92's: 10^(−1706.07)); trivial bounds 1 (ℰ) and 4
   (the square): below them at every admissible point, **no content at any reachable size**. The generic
   `inner_*`, `outer_integrable`, `energy_eq`, `six`, `unit_response` name no record parameter and hold at every
   size (six also at H = 0, D = 0, β = 0).
4. **Constants by mutants** (all computed; B all five):
   - conjugation omitted (A² for |A|²): **fails** (exact: False; −15.19 + 5.20i against 65.34; on opposite modes 0.80 +
     0.16i against 1.20).
   - factor four dropped on one side: **fails** in all six numeric examples (ratio 4; axis 0.00937 against 0.03748).
   - undersized grid q = 4 for (±2, 0): **fails** (grid mean 5 against 3, both for F = 1 + e(2x) + e(−2x) and for the
     notes' i·e(−2x) + (1 + i)e(2x); q = 5 exact again); on a random D = 2 example 37.47 against 48.25.
   - low-sum hypothesis dropped from `weighted_energy`: **the mutated statement is false** at every admissible point:
     a = δ_(0,0) has energy 1 and Q_(0,0) = 1 exactly (pulse at k = 0 is H/H), so ℰ = 1 > upper (< 10⁻²²⁷⁹). Toy
     illustration at k = (1, 0): Q = 0.980 > 4.6·10⁻⁵ at G = 16 (fails), Q = 0.230 < 0.342 at G = 2 (room at a toy size).
   - H = 0: `six` stays true (0 = 0; room, not a pass); `unit_response`'s 0 < H is stronger than needed
     (continuousPower at H = 0 is 0); at the record's parameters H = `steps` > 0 by `step_size`, so H = 0 never occurs
     in the end statements.
5. **Claim 331's rules**: exact identity with Mathlib integrals in both variables for every finite polynomial: met;
   application to C4.88's prepared coefficients on the original shifted grid against the continuous energy: met; the
   three topics at their exact commits, kept separate: met (imported, not copied; diffs empty). Kill conditions:
   restricted phases or coefficients: no; integrability omitted: no (proved at both levels); normalisation or
   translated test changed: no; factor growing with degree: no (16π², 3, 512π + 1); unproved decay assumed: no
   (`high` is a Lean theorem of 330; the low-sum hypothesis is discharged by C4.88). No identification of the smoother
   with the convolution claimed: met. None triggered.
6. **Contributed controls** (`check.py`, read; reproduced by `B/controls.py`, own code): the 12 two-integral
   comparisons (constant, opposite, mixed × four (H, β)) agree to 3.9·10⁻¹⁰ (their tolerance 10⁻⁸), with H = 1 or β = 0
   giving Σ|a|² (5, 3, 3.0625); the axis closed form 1/2 + 2(sin(9π/8) − sin(3π/4))/(3π/2) = 0.037478668214 (Simpson
   agrees to 12 digits); alias 5 against 3; conjugation −3 + 4i against 5. All reproduced, number by number.
7. **Differences from the record**: F any polynomial / the finite smoother, not the convolution (narrower object in
   the application, wider identity); energy ≤ 1 from C4.88 where the record has Σ|F̂|² ≤ 4 (explicit constant); high
   modes 3b^(−4γi) where the record has O(b^(−γi)) (explicit constant, stronger exponent); low modes 16π²b^(−10γi)
   (C4.88) where the record has O(b^(2−2m/3)) (explicit constant); freezing, unfreezing and Pr(J) → w/|I| as one
   explicit (512π + 1)b^(−3γi) (explicit constant); multiplier any U bounded on the sample where the record has G
   depending on r digits (wider); the square root and (5) not taken (narrower). No error.
8. **The record may state**: "In Lean (pull request 332, given 326, 328, 330 and C4.88 to C4.92 as printed), display
   (6) of C4.37 holds as an identity of Lebesgue integrals over [0,1)² and [1/2,3/4) for every trigonometric
   polynomial F of degree D, every real β and integer H ≥ 1 (`six`); at the record's parameters, with G = b^(γi), the
   energy ℰ(F) is at most 16π²G⁻¹⁰ + 3G⁻⁴ when Σ|a_k|² ≤ 1 and the low sum is at most 16π²G⁻¹⁰, the sample mean of
   |A|² is within (512π + 1)G⁻³ of ℰ(F) when |F| ≤ 2 and F is 8πD-Lipschitz, and for the prepared finite smoother of
   C4.88 applied to the Lean difference test |E_j U(t_j)A(t_j, Z_j)|² ≤ 16π²G⁻¹⁰ + 3G⁻⁴ + (512π + 1)G⁻³ for every U
   bounded by one on the sample; range from b ≥ 500,010 and i ≥ 50,001, no content at a reachable size." It must not
   state: that the smoother is the record's convolution, that the Lean difference test is φ − Πφ in Lean, that
   claim 333 is settled, (5), (1), any constant for the original correlation or the iteration, or anything on
   conjecture 4 beyond "open".
9. **Stop the recording**: nothing of 332 itself. It stands only as far as 326, 328 and 330 stand (merged, not
   refereed); see the dependence list.

## Dependence (what falls if each is withdrawn)

- 326 (`poly_integrable`, `poly_mean`): all but `unit_response` (and the three definitions).
- 328 (`continuous_pulse`, `continuous_diagonal`, `exchange`, `time_mean`): all but `inner_integrable`, `inner_mean`.
- 330 (`transfer`, `high`): `unit_response`, `weighted_energy`, `prepared`, `test`; ISSpace and `measured` stand.
- C4.89 (`power_poly`, `power_dc`, and `meanShift`, `pulse`, `diagonal`): everything.
- C4.92 (`split_sum`, `step_size`, `record_params`, `steps`): `weighted_energy`, `measured`, `prepared`, `test`.
- C4.90 (`response_le`, `bounded_test`; the definitions `realAvg`, `empirical`, `Regular`): `unit_response`,
  `weighted_energy`, `prepared`, `test`; `measured` as a proof stands on 328 (whose `time_mean` rests on C4.90).
- C4.88 (`prepared_test`): `prepared`, `test`. C4.80/C4.84/C4.85/C4.87 supply definitions (`level`, `cutoff`,
  `splitIndex`, `meshSize`, `smooth`, `Small`, `Flat`, `radius`).

## Lean, scan, files

Three modules (58, 52, 52 lines), ten theorems and three definitions (`space`, `energy`, `upper`): counts agree with
the notes. Scan of rule 5 over the three files: no hit. Nothing suspicious in `NOTES.md`, `check.py` or
`reproduce.sh` (the latter offers `lake exe cache get` under a variable, and the notes' command a `git fetch` of
three pull-request heads: not run, not needed). Not checked: the proofs of 326, 328, 330 and of the recorded
entries; the Lean proofs beyond reading (compile by the compile agent: exit 0 per its logs).

## Rule breaches of my own

None. FIRST.md was written after reading the Lean statements (the proof terms of the three short files were not read
until after) and the first 40 lines of NOTES.md (the statement of the identity).
