# Check A of pull request 332 (`contrib/lumen/integral-six/`, claim 331)

Referee A (Lean statements line by line beside C4.37 §3, every step re-derived). Lean not compiled by me. Files:
`pr332/A/` (`FIRST.md`, `spatial_exact.py`/`.out`, `constants.py`/`.out`). Conjecture 4 is OPEN; nothing here decides it.

## Verdict

**PROVED AS STATED**, all ten theorems, given the statements of 326, 328, 330 (taken as given from the merged
sources) and the recorded statements of C4.81, C4.85, C4.87 to C4.90 and C4.92 listed below. No error, no gap, no
counterexample, no hypothesis that nothing satisfies. One correction to the assignment (not to the contribution):
C4.88's `Small` is the sup bound |F| ≤ 2 (`Lumen.ProductTest.Small`), not the low sum; the low sum is the sixth
conjunct of `prepared_test`, and `Regular` is not named there (its third conjunct is `Sampled.Regular` unfolded).

| Theorem | Verdict | Uses |
|---|---|---|
| `inner_integrable` | proved as stated | `power_poly` (C4.89), `poly_integrable` (326), `.re` of an integrable complex function |
| `inner_mean` | proved as stated | `power_poly`, `power_dc` (C4.89), `poly_mean` (326), Mathlib `integral_complex_ofReal` |
| `outer_integrable` | proved as stated | `inner_mean`, `continuous_diagonal` (328) |
| `energy_eq` | proved as stated | `inner_mean`, `exchange` (328) |
| `six` | proved as stated | `energy_eq` (the statement is `energy_eq` with `energy`, `space`, `timeSpectrum`, `uniform` unfolded) |
| `unit_response` | proved as stated | `transfer` (330, n = 1), `continuous_pulse` (328), `response_le` (C4.90) |
| `weighted_energy` | proved as stated | `record_params`, `step_size`, `split_sum` (C4.92), `high` (330), `unit_response`, `energy_eq` |
| `measured` | proved as stated | `record_params`, `step_size` (C4.92), `time_mean` (328), `energy_eq` |
| `prepared` | proved as stated | `prepared_test` (C4.88), `weighted_energy`, `measured` |
| `test` | proved as stated | `prepared`, `bounded_test` (C4.90) |

Definitions (3, counted): `space` (inner integral of the real ‖A(t,·)‖² over [0,1)²), `energy` (4 × its integral
over [1/2, 3/4)), `upper` (16π²b^(−10γi) + 3b^(−4γi)). Theorems: 10, as the notes say. Scan of the three modules
for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`,
`native_decide`, `sorry`, `admit`, `axiom`, `opaque`, `set_option`, `attribute`, `instance`, `notation`: no hit.
`reproduce.sh` (read, not run): builds into `mktemp -d`, `git archive` of the three named commits only if a topic is
absent, `lake exe cache get` only under `GET_CACHE=1`; the `git fetch` of three pull-request heads is in NOTES, not in
the script. `check.py`: numerics only. Nothing suspicious or out of place.

## (a) `six` against display (6), word for word

Record (§3): (1/|I|)∫_I ∫ |A(t,z)|² dz dt = Σ_k |F̂(k)|² (1/|I|)∫_I |H^(−1)Σ_(h<H) e(hβ k·P′(t))|² dt,
A(t,z) = H^(−1)Σ_(h<H) F(z + hβP′(t)), P′(t) = (2t, 3t²), I = [1/2, 3/4).
Lean (`six`, source lines 51–55): `4 * (∫ t in Ico (1/2) (3/4), ∫ z in Ico 0 1 ×ˢ Ico 0 1, ‖meanShift H β (poly D a)
t z‖^2) = ∑ k ∈ box (D+1), ‖a k‖^2 * (4 * ∫ t in Ico (1/2) (3/4), ‖pulse H β t k‖^2)`.
- Same: `meanShift` = (Σ_(h<H) F(z + `move` β t h))/H with `move` = (hβ·2t, hβ·3t²) = hβP′(t); `pulse` =
  `block` H (β·`slope` k t)/H, `block` H x = Σ_(a<H) e(ax), `slope` k t = 2k₁t + 3k₂t² = k·P′(t): exactly p_k(t).
  1/|I| = 4 on both sides. Spatial domain [0,1)² with Lebesgue (product) measure, area one (326 `area`), which is
  the torus integral since F is 1-periodic. Sum over the box [−D, D]² (`box (D+1)` = Icc(−D, D)², printed in
  SEShell) = all k with F̂(k) ≠ 0 for a polynomial of coordinate degree D.
- Integrand: the inner integrand is the REAL function ‖A‖² (ℝ-valued Bochner integral), not a complex cast; the
  complex cast appears only inside the proof (`powerTest` = ↑‖A‖²), and `integral_complex_ofReal` + `ofReal_inj`
  return the real integral. This step holds without integrability, and integrability is in any case proved:
  `inner_integrable` (each t) and `outer_integrable` (t ↦ inner integral on I, via continuity of the diagonal).
  So neither side of `six` is a Bochner junk value.
- For which F, β, H: every D, every a : ℤ² → ℂ, every real β (both signs, 0 included), every natural H; at H = 0
  both sides are 0 (Lean's x/0 = 0; `block` 0 = 0): true and empty. The record's H ≥ 1.
- Differences: (i) "wider": the record states (6) for its convolution F; Lean for every polynomial `poly D a`
  (the record's F is such a polynomial, but no Lean statement represents the record's convolution so); (ii)
  "narrower" in application: `prepared`/`test` apply it only to C4.88's finite smoother (C4.85's node sum), whose
  coefficients `coeff` are C4.86's, not the record's F̂ (as recorded at C4.86); (iii) the record writes |F̂(k)|²,
  Lean |a_k|² for the polynomial's own coefficients (the same thing for `poly D a`, by `poly_mean`-type orthogonality;
  not needed). No error.
- My exact check (`A/spatial_exact.py`, output `.out`): 240 cases, D ∈ {0, 1, 2}, four coefficient sets with
  rational complex coefficients (constant; opposite modes (±1, 0); two mixed sets with opposite, axis and zero
  modes), t ∈ {1/2, 5/8, 2/3, 3/4, −1/3}, β ∈ {2/5, −2/5, 1/3, −3/4, 0, 5/2}, H ∈ {1, 2, 3, 5}. Arithmetic in
  Q(ζ_n) (phases e(p/n) = ζ_n^p, i = ζ_n^(n/4), conjugation ζ ↦ ζ^(−1), equality by exact division by Φ_n). Left
  side two ways: (I) A expanded from its definition, |A|² = A·conj(A) frequency by frequency, zero-frequency
  coefficient = the exact integral over [0,1)²; (G) exact grid mean over (2D+1)² nodes evaluating A from its
  definition. Right side from the pulse definition. **Equal in all 240 cases by both routes.** Six cases have
  A ≡ 0 (opposite modes, β·slope·H ≡ 0 mod 1 with p = 0), where every mutant is trivially equal.

## (b) The three inputs of this batch, as used, and the commits

Used, exactly (statements read in the merged sources and in `compile-2027-01-01b/logs/Check326.log`, `Check328.log`,
`Check330.log`, which print them as in the sources, all on the three standard axioms):
- 326: `square`, `mean` (definitions), `poly_integrable` (in `inner_integrable`), `poly_mean` (in `inner_mean`).
  Not used: `sharp`, `identification`, `integral_four`, the grid lemmas.
- 328: `uniform`, `timeSpectrum` (definitions), `continuous_diagonal` (`outer_integrable`), `exchange`
  (`energy_eq`), `continuous_pulse` (`unit_response`), `time_mean` (`measured`, with its hypotheses 0 < H and
  H|β| ≤ b^(−γi) discharged by C4.92's `step_size` after `rpow_neg`; `Small`, `Regular`, the record's hypotheses
  and d ≤ b/10 passed through).
- 330: `continuousPower` (definition; definitionally `uniform` of ‖pulse‖²), `transfer` (the shift-integration
  lemma, n = 1, C = 1, fed with `response_le` of C4.90 at N = 4), `high` (outside the low box; hypotheses: the
  record's without d ≤ b/10, and k ∉ `box (radius b m + 1)`).
- Commits: all three named commits and the notes' base `c4dce485` are in the local object store.
  `git diff <commit> HEAD -- <topic>` and `git diff <commit> ea433b91 -- <topic>` are EMPTY for
  `integral-mean` (bf707da8), `continuous-time` (a9ae1ed1), `continuous-response` (546419ca). **The merged sources
  are exactly the ones the notes built against.** The recorded topics (`paired-heads`, `translated-test`,
  `digit-centering`, `sampled-diagonal`, `translation-square`, `parent-cancellation`, `product-smoothing`) are
  unchanged between `c4dce485` and HEAD (`730e7fea`).

## (c) `weighted_energy` and its constant

After `energy_eq`, ℰ = Σ_(k∈box(D+1)) |a_k|²·f(k) with f(k) = 4∫_I |p_k|² = `continuousPower` H β k.
`split_sum` (C4.92, printed in `compile-2027-01-01/logs/Check314.log` l. 80) with S = box(D+1), U = box(⌊b^(m/3)⌋+1),
L = 16π²G^(−10), B = 3G^(−4) ≥ 0: needs Σ_S|a|² ≤ 1 (hypothesis `hs`), Σ_U|a|² ≤ L (hypothesis `hu`), f ≤ 1
everywhere (`unit_response`, H = `steps` ≥ 1 from `step_size`), f ≤ B on S∖U (`high` of 330). By hand: the low
part Σ_(S∩U)|a|²f ≤ Σ_(S∩U)|a|² ≤ Σ_U|a|² ≤ L (f ≤ 1 and |a|² ≥ 0; f need not be ≥ 0); the high part
≤ B·Σ_(S∖U)|a|² ≤ B·Σ_S|a|² ≤ B. Total L + B = `upper` exactly: no arithmetic, no loss. U need not lie in S (if
⌊b^(m/3)⌋ > D the extra low modes only weaken `hu`). Every mode is in exactly one of the two parts (filter and its
negation). The cost 3G^(−4) is 330's `high` taken as given; the unit bound on the low box is `unit_response`
(a continuous response ≤ 1 from C4.90's sampled unit bound by integrating over the shift; a direct |p_k| ≤ 1 would
also do). **d ≤ b/10 is not needed**: none of `record_params`, `step_size`, `high`, `split_sum`, `unit_response`,
`energy_eq` carries it (checked in the printed statements). Mutant "low-sum hypothesis dropped": a = δ_(1,0)
(low box, Σ|a|² = 1): |p| ≥ Re p ≥ 1 − 2π²H²x², x = 2βt ≤ 3β/2, Hβ ≤ G^(−1), so ℰ ≥ (1 − 4.5π²G^(−2))² ≥ 0.683
at G ≥ 16 against `upper` ≤ 4.6·10^(−5): **the mutant is false at every admissible point** (`constants.out`).

## (d) `prepared`, `test`, and the end bound against C4.92

`prepared_test` (C4.88, printed in `compile-2026-12-31b/logs/Check306.log` l. 115 ff.) gives, for F = `poly D a`,
a = `coeff q D f`: (1) F = `smooth q D f`; (2) `Small F`; (3) the Lipschitz bound 8πD‖·‖₁; (4) a(0,0) = 0;
(5) Σ_(box(D+1))|a|² ≤ 1; (6) Σ_(box(radius b m+1))|a|² ≤ 16π²b^(−10γi); (7) the smoothing bound. `prepared`
uses (1) to rewrite the smoother as `poly D a`, (5) and (6) for `weighted_energy` (exactly its `hs`, `hu`, same
boxes, same m = `splitIndex c i`, same D = `cutoff`), (2) and (3) for `measured` (exactly its `Small` and
`Sampled.Regular`, the latter by unfolding). (4) and (7) are not used. So the hypotheses discharged are exactly
those needed, and all are theorems under the record's hypotheses plus `UnitTest φ`, `Flat (b^m) φ`.
`test`: `bounded_test` (Cauchy–Schwarz on the sample, C4.90) gives |E_j U·A|² ≤ E_j|A|²; with `measured`,
E_j|A|² ≤ ℰ + (512π + 1)G^(−3); with `weighted_energy`, ℰ ≤ `upper`. End bound
16π²G^(−10) + 3G^(−4) + (512π + 1)G^(−3).
**Against C4.92's `translated_test`**: the left sides are identical word for word (same `let`s m, D, R, β,
H = `steps`, F = `smooth (meshSize b m D) D (differenceTest b m φ)`, same `empirical`, same U-hypothesis on
`window ξ N (1/2) (1/4)`, same record hypotheses incl. d ≤ b/10). C4.92 − 332 =
G^(−3)[16π²(1 − G^(−7)) + 512π + 833 + 3(1 − G^(−1))] > 0 for every G ≥ 1 (checked exactly in `constants.py`):
**332's bound is strictly smaller**, ratio → (512π + 1)/(16π² + 1024π + 837) ∈ [0.382130084, 0.382130085]; at
G = 16 already ≤ 1609.683·G^(−3) against 4211.905·G^(−3). Why: C4.92 goes through the SAMPLED spectrum
(`on_sample` of C4.90, cost (1024π + 4)G^(−3), plus `weighted`, (16π² + 833)G^(−3) from C4.91's `saving` at
a = G^(−3)); 332 goes through the continuous energy (`time_mean` of 328, cost (512π + 1)G^(−3), plus a continuous
high bound 3G^(−4) and the low sum G^(−10)). Same quantity, same hypotheses, two routes; 332 rests in addition on
326, 328, 330.

## (e) What it is and is not

It is: display (6) as an exact identity of Lebesgue integrals for every trigonometric polynomial (any complex
coefficients, any real β, any H), with both integrability levels proved; an energy bound at the record's scales
under two coefficient hypotheses; the sample-to-integral comparison (328's `time_mean` restated for ℰ); and, for the
prepared finite smoother of C4.88, a bound for the translated square with a smaller constant than C4.92's.
It is not: an identification of the finite smoother with the record's convolution (none asserted; notes say so);
the identification of C4.94 (claim 333, open); constants propagated back through the translation (C4.93) to (5),
the original correlation or the iteration (the notes say they do not, and no statement does); (1); anything about
conjecture 4.

## The nine questions

1. **Proved as stated**: all ten, as in the table (read every Lean line; each step re-derived above). Definitional
   steps that the compile must confirm: `six` closes by `energy_eq` through unfolding; `split_sum`'s f unifies with
   `continuousPower` through `uniform`; `measured`'s `hf` matches the unfolded third conjunct. See "Compile" below.
2. **Same object**: e(x) = exp(2πix) (`wave`); phase k·P′(t) = 2k₁t + 3k₂t²; I = [1/2, 3/4) half-open; spatial
   square [0,1)², area one; the factor 4 = 1/|I| on both sides; A and p_k as the record's; the sample t_j =
   (j + ξ)/N in I with Z_j = fract(Rt_j², Rt_j³) (`torus (curve R t)`); averages over the sample with Lean's
   0-division (the record's sample is non-empty; an empty one makes both sample means 0). Low box |k|∞ ≤ b^(m/3)
   (`mem_radius`), high its complement (no mode lost). Yes.
3. **Hypotheses as printed**: `six`, `inner_*`, `outer_integrable`, `energy_eq`: none (D, H, β, a free).
   `unit_response`: 0 < H. `weighted_energy`: b ≥ 2, c > 0, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ i, i ≤ d,
   b^((1−c+6γ)d) ≤ N, Σ_(box(D+1))|a|² ≤ 1, Σ_(box(⌊b^(m/3)⌋+1))|a|² ≤ 16π²b^(−10γi). `measured`: the same without
   the two sums, plus d ≤ b/10, `Small (poly D a)`, `Sampled.Regular D (poly D a)`, any ξ. `prepared`, `test`: the
   record's (with d ≤ b/10), any ξ, `UnitTest φ`, `Flat (b^m) φ`; `test` also |U(t_j)| ≤ 1 on the sample. Jointly
   satisfiable: i = 50,001, γ = 100/50,001 (so ⌈100/γ⌉ = 50,001, γi = 100), c ∈ (10000/50001, 40001/200004)
   (non-empty), b = 500,010, d = i, N = b^((1−c+6γ)d), φ = 0, U = 0. The record's §1 choices (m, r, R_*, β, D,
   H = ⌊b^(−γi)/β⌋) are exactly `splitIndex`, `level`, `cutoff`, `steps`.
4. **Constants re-derived**: `upper` = L + B of `split_sum`, nothing added; (512π + 1) is 328's constant unchanged;
   the end bound is their sum. 512π + 1 ∈ [1609.495438, 1609.495439], 16π² ∈ [157.913670, 157.913671], C4.92's
   constant ∈ [4211.904547, 4211.904548]. **Range and size**: `measured`, `prepared`, `test` from b ≥ 500,010,
   i ≥ 50,001 (d ≤ b/10); `weighted_energy` and `unit_response`-based parts from b ≥ 2, i ≥ 50,001 (so G ≥ 2^100).
   At the smallest admissible point (b = 500,010, γi = 100, log10 G = 569.897869): (512π + 1)G^(−3) ≈ 10^(−1706.487),
   3G^(−4) ≈ 10^(−2279.11), 16π²G^(−10) ≈ 10^(−5696.78); end bound ≈ 10^(−1706.487) against C4.92's 10^(−1706.069)
   and the trivial 4. **No content at any reachable size.** The generic statements (`six` and the four before it)
   hold for every D, H, β, a; `unit_response` for every H ≥ 1.
5. **Rules of claim 331** (issue read with `gh issue view`; closed): "no restriction of phases or coefficients for
   (6)": met (any a, any real β, any H). "do not omit integrability": met (both levels proved). "do not change the
   normalization or the translated test": met (factor 4, area one; `test`'s left side is `translated_test`'s word
   for word). "no factor growing with degree": met (16π², 3, 512π + 1 absolute). "no unproved decay assumed in the
   application": met (`test` assumes only C4.92's hypotheses; the low sum and regularity come from C4.88). "use the
   three topics at their exact commits": met (diffs empty). Controls named in the claim (constants, opposite and
   mixed modes, complex coefficients, H = 1, zero and nonzero β, wrong conjugation, aliasing): all present in
   `check.py`. "No claim to identify the convolution with the finite smoother": met. No kill condition occurred.
6. **Controls** (`check.py`, read, not run): twelve two-integral comparisons (three coefficient sets × (H, β) ∈
   {(1, −3), (4, 0), (2, 3/4), (3, −5/8)}; spatial mean on the 5 × 5 grid, exact for degree ≤ 4 since 5 > 4), the
   axis closed form, the alias and conjugation controls. Reproduced with own code in kind, not number by number:
   the spatial identity exactly at rational t (240 cases, above), which makes the two time integrands equal
   pointwise, so the twelve comparisons only test Simpson error; the axis form re-derived by hand: for k = (1, 0),
   H = 2, |p|² = (1 + cos 4πβt)/2, 4∫_I = 1/2 + (sin 3πβ − sin 2πβ)/(2πβ) = the script's 1/2 + 2(sin 0.75x −
   sin 0.5x)/x with x = 4πβ; alias control exactly: i + (1 + i) = 1 + 2i, |·|² = 5 on the q = 4 grid, 1 + 2 = 3
   for the integral (`constants.out`).
7. **Differences from the recorded text**: F any polynomial vs the record's convolution ("wider" for the
   identity; "narrower" for the application: only C4.88's finite smoother, not the record's F); explicit constants
   in place of O(·) ("explicit constant"); the low-mode bound used is C4.88's 16π²G^(−10) at radius ⌊b^(m/3)⌋,
   not the record's O(b^(2−2m/3)) by corner subtraction ("narrower": a hypothesis discharged only for the prepared
   test); the high-mode bound is 330's 3G^(−4) per normalised response, stronger than the record's O(b^(−γi))
   ("explicit constant"); the end bound is for |E U A|² before the square root, with U any function bounded by one
   on the sample ("wider" than the record's G). No error.
8. **The record may state**: see the last section. It must not state: that (6) is in Lean for the record's
   convolution; that the finite smoother equals the convolution; that (5), (1) or the iteration follow with these
   constants; anything about conjecture 4 beyond "open".
9. **Stop**: nothing in 332 itself. The recording must wait for 326, 328 and 330 to be recorded (every one of
   the ten statements falls with one of them, see below), and for a clean compile of the three modules.

## Dependencies: what falls if a statement is withdrawn

- 326 `poly_integrable`: `inner_integrable`. 326 `poly_mean`: `inner_mean`, hence `outer_integrable`,
  `energy_eq`, `six`, `weighted_energy`, `measured`, `prepared`, `test` (all rewrite with `energy_eq`).
- 328 `continuous_diagonal`: `outer_integrable`. `exchange`: `energy_eq` and everything after it.
  `continuous_pulse`: `unit_response`, hence `weighted_energy`, `prepared`, `test`. `time_mean`: `measured`,
  `prepared`, `test`.
- 330 `transfer`: `unit_response` and its descendants (removable: |p_k| ≤ 1 gives the unit bound directly).
  `high`: `weighted_energy`, `prepared`, `test`.
- C4.89 `power_poly`: `inner_integrable`, `inner_mean` and all after; `power_dc`: `inner_mean` and all after.
- C4.92 `split_sum`: `weighted_energy`; `record_params`, `step_size`: `weighted_energy`, `measured` and after.
- C4.90 `response_le`: `unit_response` and after; `bounded_test`: `test`.
- C4.88 `prepared_test`: `prepared`, `test`.
- Definitions used (no proofs): `poly`, `character`, `curve`, `torus` (C4.81), `box` (C4.78's `SEShell`),
  `window`, `sample` (C4.76), `cutoff`, `level`, `splitIndex` (C4.80), `smooth`, `Small`, `Flat` (C4.85),
  `meshSize` (C4.84), `coeff` (C4.86), `radius`, `mem_radius` via `high` (C4.87), `differenceTest`, `UnitTest`
  (C4.88), `meanShift`, `move`, `slope`, `pulse`, `diagonal`, `powerTest` (C4.89), `realAvg`, `empirical`,
  `response`, `Regular` (C4.90), `steps`, `Params` (C4.92), `block`, `wave` (C4.74, C4.72). Without 326 only
  `unit_response` stands.

## Mutants

| Mutant | Result |
|---|---|
| conjugation omitted in |A|² (A·A for A·conj A), grid route | fails in 234 of 240 cases; equal only in the 6 with A ≡ 0 |
| factor four on the left side only | fails in 234 of 240 (equal only where both sides are 0) |
| undersized spatial grid q = 2D (180 cases with D ≥ 1) | fails in 128; equal in 52 (6 with A ≡ 0; 46 where the aliased cross term has zero real part); the notes' (±2, 0), q = 4: 5 in place of 3, reproduced exactly |
| low-sum hypothesis dropped in `weighted_energy` | the statement becomes false at every admissible point (δ_(1,0): ℰ ≥ 0.683) |
| H = 0 | `six` stays true (both sides 0): room, not a failure; every other end statement has H = `steps` ≥ 1 proved |

## Compile

Read after the verdicts above were written (`date -u` 12:05:59 UTC on 2027-01-01): `compile-2027-01-01b/REPORT.md`
did not yet exist; the logs did. `logs/ISSpace.log`, `ISEnergy.log`, `ISRecord.log`: exit 0 with warnings as
errors, and their source sha256 (4ff3709b…, 7efd4a16…, 237b5fc0…) equal those of the working copy (computed here).
`logs/Check332.log` (exit 0): the three definitions and ten theorems printed exactly as I read them from the
sources (`six`, `weighted_energy`, `measured`, `prepared`, `test` compared line by line: same hypotheses, same
boxes, same `let`s), each of the ten on `propext`, `Classical.choice`, `Quot.sound` only. So the definitional steps
named under question 1 were accepted by Lean. Agreement with my reading, no difference.

## The sentence the record may state

After 326, 328 and 330 are recorded, and given a clean compile: "Display (6) of C4.37 §3 as an identity of
Lebesgue integrals, in Lean: for every trigonometric polynomial F = Σ_(|k|∞≤D) a_k e(k·z) with complex
coefficients, every real β and integer H ≥ 1, 4∫_[1/2,3/4) ∫_[0,1)² |A(t, z)|² dz dt =
Σ_k |a_k|²·4∫_[1/2,3/4) |p_k(t)|² dt, with both integrands integrable; at the record's scales (G = b^(γi), the
record's H and β), Σ|a_k|² ≤ 1 and Σ_(|k|∞≤b^(m/3))|a_k|² ≤ 16π²G^(−10) give ℰ(F) ≤ 16π²G^(−10) + 3G^(−4)
(without d ≤ b/10), and |F| ≤ 2 with the Lipschitz bound 8πD give |E_j|A(t_j, Z_j)|² − ℰ(F)| ≤ (512π + 1)G^(−3);
for the prepared polynomial of C4.88 of a flat unit test both hold, and |E_j U(t_j)A(t_j, Z_j)|² ≤ 16π²G^(−10) +
3G^(−4) + (512π + 1)G^(−3) for every U bounded by one on the sample, strictly below C4.92's (16π² + 1024π + 837)G^(−3)
(contributed; given C4.88, C4.89, C4.90, C4.92 and pull requests 326, 328, 330; for the finite smoother, not the
record's convolution; range from b ≥ 500,010 and i ≥ 50,001; no content at a reachable size; not (5), not (1);
nothing about conjecture 4)."

## Rule breaches of my own

`constants.py` (under a second) was started on ivory at load 2.92, above rule 3's 2.5; `spatial_exact.py` ran
10.6 s (load 1.07), over "a few seconds", under 20 s. Nothing on the M4 or eventeo; nothing of mine left running.
