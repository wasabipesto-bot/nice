# Pull request 314 (`translated-test`, claim 313), referee A

Written 06:10 UTC on 2027-01-01. Method A: every Lean statement and proof term read line by line, each set beside the recorded
sentence or the recorded Lean hypothesis it serves, every inequality and constant recomputed by hand and in exact
arithmetic (`A/a_checks.py`, output `A/a_checks.out`; integers and fractions, floats only where marked). Lean not
compiled by me. `A/FIRST.md` was written before `NOTES.md` was read. Nothing of the other referee read.

## Verdict

**PROVED AS STATED**, all fifteen theorems, given the compile and the statements of C4.78, C4.80, C4.87, C4.88,
C4.90 and C4.91 as printed. No error, no gap, no counterexample, no hypothesis that nothing satisfies. The hinge
(points (a) and (f)) is sound: the low set of `weighted` is exactly the set of C4.88's low-sum bound, every other
frequency of the box gets the `saving` bound with all nine of its hypotheses proved, and the function equality of
`prepared_test` is used in the right direction. Differences from the recorded text: none is an error; the end
statements are SAMPLED statements in place of display (6), with explicit constants and a stronger exponent.

Per theorem: `steps_le`, `steps_lower`, `high_scale`, `depth`, `radius_lower`, `params`, `record_params`,
`match_response`, `step_size`, `mode`, `high_mode`, `split_sum`, `weighted`, `translated_square`,
`translated_test`: each PROVED AS STATED (the exact steps under question 1).

Count of the sources: 15 theorems (3, 4, 4, 2, 2), one definition (`steps`), one structure (`Params`), as the
assignment says. Rule-5 scan of the five files (the brief's list plus `set_option`, `attribute`, `private`): no hit.

The statements as I read them agree word for word with `Check314.log` (last section); they are quoted in the
assignment and in ordinary mathematics below.

## The nine questions

**1. Proved as stated.** Each proof followed step by step:
- `steps_lower`: G ≥ 16 ⇒ 2G⁴ ≤ G⁵ ⇒ 2G⁴β ≤ 1 ⇒ 2Gβ ≤ 1 (G ≥ 1); floor: G⁻¹ < (H+1)β ⇒ 1 < GHβ + Gβ ≤
  GHβ + 1/2 ⇒ 2GHβ > 1; then 2GβH ≥ 1 ≥ 2G⁴β ⇒ H ≥ G³ ≥ 1. `high_scale`: HβK ≥ Hβ·2G⁷ = G⁶·(2GHβ) ≥ G⁶.
- `depth`: exponent 5γi + (i − m) (cast of the natural difference by `split_le`, m ≤ i as 0 ≤ c ≤ 1) and
  −m < 1 − ci (`split_upper`) give 5γi + i − m < (1 − c + 5γ)i + 1 ≤ (1 − c + 6γ)i ≤ (1 − c + 6γ)d (γi ≥ 1,
  1 − c + 6γ ≥ 0, i ≤ d); b ≥ 1 makes b^x monotone.
- `radius_lower`: 2b^(7γi) ≤ b^(7γi+1) (b ≥ 2) and m/3 > (ci − 1)/3 > (100γi − 1)/3 ≥ 7γi + 1 ⇔ 79γi ≥ 4.
- `params`: R ≤ G⁵R ≤ N (G ≥ 1); 8 ≤ 8M ≤ R ≤ N (`size`, M ≥ 1); 48D ≤ 4M (`short` unfolded), so
  16D ≤ 96D ≤ 8M ≤ N; G⁵(R/N) ≤ 1 ⇔ G⁵R ≤ N. `record_params`: γi ≥ 100 from ⌈100/γ⌉₊ ≤ i; c ≤ 1 and
  36γ ≤ 1 − 4c and 4 ≤ γi from 100γ < 1 − 4c, γi ≥ 100: exactly the hypotheses of `record_scale` (C4.80).
- `match_response`: β·slope k t = β(2k₁t + 3k₂t²) = `KL.speed β k.1 k.2 t` by `ring`; then both sides are the
  mean over `window ξ N (1/2) (1/4)` of ‖block H(·)/H‖², the same `W` (reducible), same division: `rfl`.
- `mode`: the nine hypotheses of `saving` in its order (see point (a)). `weighted`: `split_sum` with
  S = box(cutoff+1), U = box(radius+1), f = ρ (≤ 1 by `response_le`, needing H > 0 from `step_size`),
  B = 833(b^(γi))⁻³ ≥ 0; then 833((b^(γi))³)⁻¹ = 833b^(−3γi) and b^(−10γi) ≤ b^(−3γi) (b ≥ 1, γi ≥ 0).
- `translated_square`: see point (f). `translated_test`: `bounded_test` (same sample mean on both sides) with
  U as the multiplier and V = the translated average, then the second conjunct.

**2. The objects.** Phase e(x) = exp(2πix) throughout; grid t_j = (j + ξ)/N, j ∈ [⌈N/2 − ξ⌉, ⌈3N/4 − ξ⌉), i.e.
t_j ∈ [1/2, 3/4) half-open; shift hβ(2t, 3t²) = hβP′(t), h < H; β = R/N with R = b^(i−m); H = ⌊b^(−γi)/β⌋ exactly
the record's (G⁻¹ = b^(−γi) as rpow); frequencies [−D, D]² with D = ⌈b^(m+γi)⌉, inclusive; low set
height ≤ b^(m/3) (closed), high set height > b^(m/3) (open), as in the record's fifth and sixth paragraphs;
every average divides by the count of the window (an empty window gives 0; here N ≥ 8 so it is not empty).
The object is NOT the record's: F is the finite node smoother of C4.85/C4.86 (not the convolution), ρ_k is a mean
over sample points (not the integral over I of (6)), and the multiplier U is any function of t bounded by one on
the sample (the record's G depends on the first r digits: wider).

**3. Hypotheses.** Those of `translated_*`: 2 ≤ b, 0 < c, 0 < γ, 100γ < min(c, 1 − 4c), ⌈100/γ⌉₊ ≤ i, i ≤ d,
d ≤ b/10 (natural division), b^((1−c+6γ)d) ≤ N, any ξ, `UnitTest φ`, `Flat (b^m) φ` (and for `translated_test`
‖U(t_j)‖ ≤ 1 on the window). They hold together (e.g. b = 500010, i = d = 50001, γ = 100/50001, c = 1/5; checked
exactly). They are the record's own §1 hypotheses with §3's φ ("bounded by one and constant on the half-open
squares of side b^(−m)"); N ≥ b^((1−c+6γ)d) is display-(1)'s condition. No "b sufficiently large" is added.

**4. Constants, re-derived.** 16π² + 833 = 990.914 (16π²b^(−10γi) ≤ 16π²b^(−3γi) plus 833b^(−3γi)·1);
(16π² + 833) + (1024π + 4) = 16π² + 1024π + 837 = 4211.905 (833 + 4 = 837 exactly). 833 = `saving`'s constant;
1024π + 4 = `on_sample`'s. Room: 16D ≤ N is derived as 96D ≤ N; H ≥ G³ while H ≥ G⁴/2 holds (139/139 exact cases).

**5. Rules of claim 313**, one by one. Target (squared O(b^(−γi)) under `prepared_test`'s hypotheses, any
multiplier bounded by one): met, with b^(−3γi). Initial shift and (5) kept separate: met. Both sides of floor
transitions: met (`check.py`; `A/a_checks.py` §1, §6). Lowest high mode and inclusive cutoff D: met (K = r, r + 1,
D). A negative shift: met as negative ξ; β = R/N > 0 at the record and ρ is even in β (measured 2.2e-16). Complex
data with a large low mode, direct averaging with the real sample counts, a missing-low-mode control: met. Stop
conditions: none triggered (no extra asymptotic assumption for any floor or ceiling; no loss in the number of
modes, `split_sum` uses total energy ≤ 1 only; the response matches the finite smoother by `match_response` and
`prepared_test`'s equality). #310/#312 pinned at the two commits the notes name: not checked by me.

**6. Contributed controls** (`check.py` read, not run; reproduced with own code, `A/a_checks.out` §6):
- Record instance (b = 10⁶, i = d = 10⁵, γ = 1/1000, c = 25001/200000, N = b^88100 − 1, b^88100, b^88100 + 1):
  H = b^500 − 1, b^500, b^500; all inequalities hold at K = r + 1 and K = D (and at K = r). Reproduced.
- 18 rational floor cases: 18/18 hold. Reproduced. 18 spectral cases: max |S − direct| = 2.22e-16 (notes: 1.11e-16; both rounding, floats); S minus the
  largest high response up to 0.804743 (notes: 0.804743). Reproduced. This tests S = E_t(torus mean of
  |A(t,·)|²) (C4.89's `grid_mean`), not the freezing error of `on_sample`.

**7. Differences from the recorded text** (C4.37 §3, paragraphs three to six):
- H: the record's floor, same: none.
- Low modes: the record's O(|k|∞b^(1−m)) coefficients, total O(b^(2−2m/3)); here C4.88's 16π²b^(−10γi) on the
  same closed set: **explicit constant** (stronger exponent).
- High modes: the record takes a = b^(−γi), changes variables in an integral, and gets O(b^(−γi)). Here C4.91's
  sampled bound is used with a = b^(−3γi), under its step condition 16HβK ≤ N (absent from the record; met here
  from HβK ≤ D and 16D ≤ N): **different route, narrower object (sampled), explicit constant**.
- Energy: the record's Σ|F̂|² ≤ 4; here Σ|a|² ≤ 1 (C4.88): **explicit constant**.
- (6) is an integral over I; here a sample mean: **narrower**, a sampled statement in place of (6).
- The multiplier: any U bounded on the sample: **wider**.
- The record's "H ≫ b^(4γi)": Lean proves H ≥ G³ only. Sufficient here, and not an error.

**8. What the record may state** — see "Sentence" below. It must not state (5), the translation of the sample,
display (6) as an integral, the record's continuous high-mode argument, (1), or anything about conjecture 4.

**9. Anything that should stop the recording:** nothing found. The compile report itself was not yet written
when I looked (below).

## Points (a) to (g)

**(a) The hypotheses of `saving` at the record's parameters**, a = (G³)⁻¹ = b^(−3γi), for exactly the k with
k ∈ box(cutoff+1) and k ∉ box(⌊b^(m/3)⌋ + 1):
- N ≥ 8: `Params.hn` (`record_params` ← `params` ← C4.80 `size`).
- β > 0: `Params.hb`.
- K > 0: from 2G⁷ ≤ K.
- H > 0: `steps_lower`.
- 16HβK ≤ N: in `mode`, from Hβ ≤ G⁻¹ ≤ 1, K ≤ D (box membership, `mem_box`) and `Params.wide`; so for every
  K ≤ D.
- max(|k₁|, |k₂|) = K: the cast of `height`.
- a > 0: positivity.
- aH ≥ 1: `steps_lower` (H ≥ G³).
- a²HβK ≥ 1: `high_scale` from 2GHβ ≥ 1 and K ≥ 2G⁷; K ≥ 2G⁷ comes from `radius_lower` and K > b^(m/3).

The boundary: `mem_radius` (C4.87, proved) reads k ∈ box(⌊x⌋ + 1) ⇔ height k ≤ x with x = b^(m/3). So
height ⌊x⌋ is LOW, in C4.88's box, with bound ρ ≤ 1. Height ⌊x⌋ + 1 > x is HIGH, with K > x ≥ 2G⁷, and the bound
is valid. This holds whether x is an integer or not: 1404 exact cases, 247 of them exact cubes, no mismatch.
At the record size:
- b = 10⁶, m = 12500 (x an integer): r = x.
- b = 10⁶ + 1 (x not an integer): r³ ≤ b^m < (r + 1)³.
- In both, 2G⁷ ≤ r.

So the low set of `weighted` IS C4.88's set, and no frequency of the box is left without a valid bound.
`split_sum` needs no nesting: 400 exact trials with U overlapping S and spilling outside it, nested, disjoint
(a gap) or empty, f in [−1, 1] (negative values included): no violation. The proof uses only
Σ_{S∩U} ≤ Σ_U (nonnegative terms) and Σ_{S∖U} ≤ Σ_S.

**(b) `steps`**, as printed: `fun G β => ⌊G⁻¹ / β⌋₊`. Hβ ≤ G⁻¹ < (H + 1)β, H ≥ G³ ≥ 1: 139 exact cases on both
sides of integer transitions of G⁻¹/β (G from 2 to 1000/7, β = G⁻⁵ included), no failure. `on_sample` asks
H·|β| ≤ b^(−(γi)) with the same β = level/N. `step_size` gives H·|R/N| ≤ G⁻¹ (|R/N| = R/N as R/N > 0), and
`rpow_neg` turns G⁻¹ into b^(−(γi)). Same β, same sign.

**(c) `match_response`**: phase identity β·(k₁2t + k₂3t²) = β(2ut + 3vt²) with (u, v) = (k₁, k₂). Same window,
same division, in ℝ. Stated for every H (H = 0 gives 0 = 0), N, ξ, β, k.

**(d) `depth`, `radius_lower`**, exact rationals at 228 edge points (γi = 100 exactly, i = d, d = i + 1, 2i; ci an
integer and 10⁻¹⁵ below one; c at 100γ + 10⁻¹² and (1 − 100γ)/4 − 10⁻¹²):
- The smallest depth slack (1 − c + 6γ)d − (5γi + i − m) is 99.0 = γi − 1, at i = d and {ci} → 1.
- The smallest radius slack m/3 − (1 + 7γi) is 2632.33, against (79γi − 4)/3 = 2632 predicted.
- What the two need: depth needs only γi ≥ 1 − {ci}; at γi = 1/2 with ci just below an integer the slack is
  −0.5. radius_lower needs only 79γi ≥ 4.

**(e) Constants:** see question 4. Recomputed.

**(f) The function equality.** `prepared_test`'s first conjunct is `poly D a = smooth q D f`. The proof destructs
⟨he, hs, hl, _, hu, hw, _⟩ and, after `on_sample` has given |realAvg(‖meanShift H β (poly D a) …‖²) −
spectrum| ≤ (1024π + 4)b^(−3γi), rewrites the GOAL with `← he`, i.e. smooth q D f ↦ poly D a. That is the right
direction: the goal's `smooth` becomes C4.90's `poly`. `hs` is `Small (poly D a)`. `hl` is literally the body of
`Sampled.Regular D (poly D a)` (∀ z w, ‖F z − F w‖ ≤ 8πD(|z₁ − w₁| + |z₂ − w₂|)), D = cutoff, accepted by
unfolding. So C4.90's Lipschitz hypothesis is discharged for this F, as C4.88's bracket anticipated. `hu` and
`hw` are exactly the two energy hypotheses of `weighted` (same boxes: box(cutoff+1), box(Parent.radius b m + 1)).
The 4th and 7th conjuncts (a(0,0) = 0, the smoothing bound) are not used.

**(g) What the end statements are:** for the prepared polynomial of the difference test of a flat unit test, at
the record's H: the weighted spectral sum on the sample, the sample mean of |A(t_j, Z_j)|², and the squared
correlation with any multiplier bounded on the sample, all at most explicit constants times b^(−3γi). They are
NOT:
- the translation F(Z_j) → A(t_j, Z_j) with its end loss and Taylor error (316);
- the smoothing error or (5) (318);
- display (6) as an integral, or the record's continuous argument;
- the identification of the Lean f with φ − Πφ (on paper, C4.88);
- (1), the stable form, or any threshold.

## Mutants (exact, `A/a_checks.out`)

- **H one larger than `steps`:** H·β ≤ G⁻¹ fails in 139/139 cases (strict floor), so `on_sample`'s hypothesis
  fails. FAILS, as it must.
- **a = b^(−4γi):** under `Params` alone it fails. aH < 1 in 8/139 cases (witness G = 33/2, β = G⁻⁵: H = 74120,
  aH = 0.99999916). a²HβK < 1 at K = ⌈2G⁷⌉ in 139/139 (witness 0.0073). So `mode` cannot give it. At the record's
  parameters both hold: H ≥ ⌊b^(5γi−1)⌋ ≥ G⁴, and K > b^(m/3) ≥ 2G⁹ (record instance: aH ≥ 1 and
  a²HβK ≥ 1 at K = r + 1, true). So the record itself leaves room, unused here because `on_sample`'s error is
  already of order b^(−3γi). Fails in the Lean chain, holds at the record: room, not a defect.
- **The low set dropped:** FAILS. At the record k = (0,0) has K = 0 (`saving` needs K > 0), k = (1,0) has
  K = 1 < 2G⁷; `split_sum` with U = ∅, L = 0: conclusion false in 47/400 exact trials; the control by 0.804743.
- **K at the boundary to the other set:** height ⌊b^(m/3)⌋ moved to the high set keeps a valid bound (2G⁷ ≤ r at
  the record): cannot fail, room. Height ⌊b^(m/3)⌋ + 1 moved to the low set: C4.88's low sum (box(r+1)) does not
  cover it, so `hu` of `weighted` has no source: FAILS in the chain.
- **γi just below 100** (γi = 99.99, i = 50001, c = 1/5): depth slack 99.79, radius slack 2632.40. No inequality
  of 314 fails; only the formal hypothesis ⌈100/γ⌉ ≤ i (shared with C4.88, C4.90) is lost. Cannot fail: room.

## Hypotheses stronger than needed

- `steps_lower`: 16 ≤ G (2 ≤ G suffices).
- The threshold γi ≥ 100 for 314's own lemmas. `depth` needs γi ≥ 1. `record_scale` needs γi ≥ 4 and
  36γ ≤ 1 − 4c. `radius_lower` needs 79γi ≥ 4.
- `Params.wide`: 16D ≤ N (96D ≤ N is available).
- H ≥ G³ (H ≥ G⁴/2 is provable).
- d ≤ b/10 is used only through `prepared_test` and `on_sample`. `record_params`, `high_mode` and `weighted` do
  not take it.

## Dependencies: exactly which recorded statements, and what stands without each

- **C4.80:** `record_scale`; the fields and lemmas of `Scale` (`hg`, `g_pos`, `one_le_g`, `r_pos`,
  `count_pos`, `short`, `size`); `split_upper`, `split_le`; definitions `splitIndex`, `level`, `cutoff`,
  `width`.
  Without it: `depth`, `radius_lower`, `params`, `record_params`, `high_mode`, `weighted`, `translated_*` fall.
- **C4.78:** `box`, `height`, `mem_box` (in `mode`).
- **C4.87:** `radius`, `mem_radius` (in `high_mode`). Without it: `high_mode`, `weighted`, `translated_*` fall.
- **C4.88:** `prepared_test` (conjuncts 1, 2, 3, 5, 6), `differenceTest`, with H₂, `UnitTest φ`,
  `Flat (b^m) φ`. Without it: only `translated_*` fall; `weighted` keeps its energies as hypotheses.
- **C4.89:** the definitions `meanShift`, `pulse`, `slope`.
- **C4.90:** `on_sample` (H = steps > 0, H|β| ≤ b^(−γi), `Small`, `Regular`), `response_le` (H > 0),
  `bounded_test`; definitions `response`, `spectrum`, `realAvg`, `empirical`. Without it: `weighted` (through
  `response_le`) and `translated_*` fall.
- **C4.91:** `saving` (hypotheses as in (a)), the definition `response`. `estimate` is not used. Without it:
  `mode`, `high_mode`, `weighted`, `translated_*` fall.
- Definitions only: C4.84–C4.86 (`meshSize`, `smooth`, `coeff`) and C4.72 (`KL.speed`).
- Stand without every one of them: `steps_le`, `steps_lower`, `high_scale`, `split_sum`. `step_size` needs only
  `Params`. `match_response` needs only the definitions.
- C4.87 itself is not used as a low-frequency estimate: its bound enters only through C4.88's sixth conjunct.

## The range and the size

- The end statements `translated_*` carry the full hypotheses. 100γ < min(c, 1 − 4c) ≤ 1/5 forces γ < 1/500,
  hence i ≥ 50001 and b ≥ 10d ≥ 500010.
- The smallest admissible point is (b, i, d, γ, c) = (500010, 50001, 50001, 100/50001, 1/5), admissible exactly;
  b = 500009 is not. There γi = 100, and b^(−3γi) is largest.
  Mean square bound 4211.905·500010^(−300) = 10^(−1706.07), spectral bound 10^(−1706.70); trivial bounds 4 and 1.
  No content at a reachable size.
- `record_params`, `high_mode`, `weighted` lack d ≤ b/10: they hold from b ≥ 2, still with i ≥ 50001.
- Generic lemmas: `steps_le` all G, β > 0; `steps_lower` G ≥ 16; `high_scale`, `split_sum`, `match_response` all
  sizes; `depth`, `radius_lower` any b ≥ 2 with γi ≥ 100; `mode` any `Params` (833G⁻³ ≤ 0.204 < trivial 1).

## Sentence the record may state

"The entry for pull request 314 (`contrib/lumen/translated-test/`, namespace `Lumen.Translated`), in Lean. Hypotheses:
those of display (2): b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d).
Parameters: m = ⌊ci⌋, R = b^(i−m), D = ⌈b^(m+γi)⌉, β = R/N, and the record's H = ⌊b^(−γi)/β⌋. Then:
- H ≥ 1 and Hβ ≤ b^(−γi);
- the hypotheses of C4.91's `saving` with a = b^(−3γi) hold at every frequency of [−D, D]² with |k|∞ > b^(m/3);
- for the prepared polynomial F of C4.88 of a flat unit test, with ρ_k the sample response:
  Σ_k|a_k|²ρ_k ≤ (16π² + 833)b^(−3γi) and E_j|A(t_j, Z_j)|² ≤ (16π² + 1024π + 837)b^(−3γi);
- |E_j U(t_j)A(t_j, Z_j)|² ≤ (16π² + 1024π + 837)b^(−3γi) for every U bounded by one on the sample.

Given C4.78, C4.80, C4.87, C4.88, C4.90 and C4.91. On the sample, a statement in place of display (6), not (6)
itself. Range from b ≥ 500,010 and i ≥ 50,001. Not the translation of the sample, not (5), not (1). Nothing about
conjecture 4, which is OPEN."

## Compile and files

- At 06:07 UTC `compile-2027-01-01/` held no `REPORT.md` (I did not wait), but the logs were there. The five module logs `TT*.log` end in rc 0 under warningAsError. Their source sha256 equal those of the
  working copy (first 16 hex: 19528e0c…, 4f4646c2…, c842b69c…, 9fa868d8…, a0596808…).
- `Check314.log` prints the statements as I read them: `steps` = `fun G β => ⌊G⁻¹ / β⌋₊`; `Params` with the five
  fields above; `translated_square`, `translated_test`, `weighted`, `high_mode` and `mode` word for word as
  quoted. No difference from my reading.
- 15 axiom lines, each [propext, Classical.choice, Quot.sound].
- My files: `A/FIRST.md`, `A/a_checks.py`, `A/a_checks.out`. Nothing run on the M4 or on eventeo. One script on
  ivory, niced, under 20 s. The first attempt hit the 20 s limit (a slow cube root) and was rewritten.
  Nothing of mine is left running.
