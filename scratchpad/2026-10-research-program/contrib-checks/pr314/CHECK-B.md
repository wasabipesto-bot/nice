# Check of pull request 314 (claim 313, `contrib/lumen/translated-test/`), referee B

Method B: `B/FIRST.md` was written from TRANSFER.md §§1 and 3, the entries C4.37, C4.88, C4.90, C4.91 and the
Lean statements only, before NOTES.md and the proofs were read; then own programs (exact integers and rationals for
every scale inequality; double precision, residuals stated, for the small analogues). Lean not compiled by me.
Contributed scripts read, not run. Files: `B/FIRST.md`, `B/scales.py|.out`, `B/generic.py|.out`, `B/controls.py|.out`,
`B/analogue.py|.out` (and `B/analogue_v1.out`, a degenerate first version, see §1).

## Verdict

**PROVED AS STATED (confirmed on every case computed).** No error, no gap, no counterexample, no hypothesis that
nothing satisfies, no difference between a Lean statement and my own derivation written first. All 15 theorems: the
statements are what FIRST.md §§2–4 says a sampled form at the record's parameters must contain (the same β = R/N in
`steps`, `on_sample`, `saving` and `meanShift`; the same window and normalisation in both `response`s; the low set
exactly C4.88's box |k|∞ ≤ ⌊b^(m/3)⌋; the high set its complement inside |k|∞ ≤ D). Every hypothesis of C4.91's
`saving` at a = b^(−3γi) and of C4.90's `on_sample` is now discharged IN LEAN at the record's parameters (it was on
paper in C4.90 (viii) and C4.91 (ix)). On the sample, not display (6). Conjecture 4 is OPEN; nothing here decides it.

## The fifteen theorems (verdict; what I tested)

| theorem | verdict | test (own programs) |
|---|---|---|
| `steps_le` | confirmed | 115 exact rational cases (`generic`), all record points (`scales`) |
| `steps_lower` | confirmed | 115 rational cases incl. G⁵β = 1 and floor transitions ±10⁻⁹; record points |
| `high_scale` | confirmed | 460 rational cases incl. K = 2G⁷ exactly; K_min ∈ [G⁷, 2G⁷] in all 115 |
| `depth` | confirmed | 498 exact exponent points (edges below); least room 99 in the exponent |
| `radius_lower` | confirmed | 498 points, worst base b = 2: least room 2632.3 in the exponent |
| `params` | confirmed | 36 exact cases at the smallest R = X³G³⁶, N = G⁵R |
| `record_params` | confirmed | 5 admissible points (+ the notes' example) × 3–4 values of N, exact integers |
| `match_response` | confirmed | definitional; both sides computed in `analogue`, `controls` |
| `step_size` | confirmed | 1,200 exact Params cases; record points |
| `mode` | confirmed | 1,200 exact Params cases: all seven hypotheses of `saving` |
| `high_mode` | confirmed | record points at K = ⌊b^(m/3)⌋ + 1 and K = D, exact |
| `split_sum` | confirmed | 3,000 exact random cases, overlapping / gapped / non-nested U, U ⊄ S |
| `weighted` | confirmed | composition of the above; analogues (split held in every case) |
| `translated_square` | confirmed | composition; constants recomputed; analogues |
| `translated_test` | confirmed | `bounded_test` with three multipliers in every analogue |

Sizes and exactness: the record points reach N with 231,383 to 286,597 decimal digits (and 528,597 digits in the
notes' example, `controls`); every comparison exact (Python integers, size limit 3–4·10⁶ bits); printed log_b values
are approximate and used for nothing. Lean statements read in full; scan of the five modules for the brief's rule-5
tokens: no hit.

## 1. Question 1: proved as stated?

Yes, each of the 15 (table). My FIRST.md derivation: (S1) 5γi + i − m < (1 − c + 5γ)i + 1 ≤ (1 − c + 6γ)d − (γd − 1)
from ci < m + 1, i ≤ d, γd ≥ 1; (S2) H = ⌊N/(GR)⌋ with Hβ ≤ G⁻¹ < (H + 1)β, Hβ > G⁻¹(1 − G⁻⁴) ≥ G⁻¹/2, H ≥ G³;
(S4) 16HβK ≤ 16K/G ≤ 16D ≤ N; (S6) a²HβK ≥ 1 ⇔ K ≥ G⁶/(Hβ) ∈ [G⁷, 2G⁷]. The Lean route is the same (`steps_lower`
uses 2G⁴β ≤ 1 for 2GHβ ≥ 1; `params` gets 16D ≤ N through C4.80's `Scale.short` (48D ≤ 4M) and `Scale.size`
(8M ≤ R ≤ N), which in fact give 96D ≤ N). `split_sum` is my FIRST.md §4 bound line for line (filter on U, then
Σ_{S∩U} ≤ Σ_U by nonnegativity, then B·Σ_{S\U} ≤ B·Σ_S ≤ B using B ≥ 0).
Record points (`scales.out`, all PASS, 19 exact checks each, at N₀ − 1, N₀, N₀ + 1 and N₀·b^997 + 12345, N₀ = b^E·⌈b^frac⌉
the least N of that form in range): A b = 500,010, i = d = 50,001, γi = 100 exactly, ci = 10,000.125 (the smallest
admissible point); B the cube base b = 80³ = 512,000 (b^(m/3) = 80^10000 an integer: radius exact); C b = 600,000,
i = d = 60,000, γ = 1/600, c = 11/60 (ci = 11,000 an integer) with **N = b^49600 = b^((1−c+6γ)d) exactly**; C2 ci =
10,999.875 (just below an integer); D i = 55,000 < d = 60,000, γi = 109; and (notes' example, `controls.out`) b = 10⁶
with N = 10^528597 = b^e exactly (e = 88,099.5). At every point: N₀ is a multiple of GR, so N₀ − 1 / N₀ are the two
sides of a floor transition of H (H drops by exactly one); H ≥ G³; 2GHβ ≥ 1; 16HβK ≤ N at K = radius, radius + 1
and D; a²HβK ≥ 1 at K = radius and radius + 1; ⌈G⁶/(Hβ)⌉ between G⁷ and 2G⁷ and below radius + 1.
Analogues (`analogue.out`, outside the range; double precision, phases reduced modulo one in exact rationals first):
five digit-test pipelines (b = 2, 3, 8; m = 3, 2, 1; D = 6; meshes q = 104 to 117; radius 2, cube and non-cube;
ξ negative, N rational; G < 1 so the high responses are 0.13 to 0.21, one case with HβK of order one) and two
generic polynomials with a large low mode: node sum = polynomial to 5.1·10⁻¹⁶; closed Fejér form = direct ρ_k to
1.7·10⁻¹³; E_j diag = spectrum to 1.4·10⁻¹⁷; grid mean of |A(t, ·)|² = diag to 7·10⁻¹⁷ (where computed: cases with
H ≤ 40, all of v1, the 18 controls); split held 7/7; `bounded_test` with three multipliers (1, aligned, random) 5/5.
Translated mean square at the curve minus spectrum: −2.2·10⁻⁴ to +3.2·10⁻³ (no bound is asserted at these sizes).
`analogue_v1.out` (an earlier version of the same program, D = 2, 3) is degenerate: the Fejér factor vanishes at
|k| = D, so its high set carried no energy; kept for the record, not counted.

## 2. Question 2: the record's objects

Phase e(hβ(2k₁t + 3k₂t²)) = e(hβ k·P′(t)), the record's; grid t_j = (j + ξ)/N on [1/2, 3/4) half-open (`window` =
Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉); H = ⌊G⁻¹/β⌋₊ = the record's ⌊b^(−γi)/β⌋ (G⁻¹ = b^(−γi) by `rpow_neg`, used in
`translated_square`); β = R/N > 0 so |β| = β; frequencies: the closed box |k|∞ ≤ D (box(D + 1)); low |k|∞ ≤ b^(m/3)
closed, high |k|∞ > b^(m/3), exactly the record's fifth/sixth-paragraph split (`mem_radius`: k ∈ box(⌊b^(m/3)⌋ + 1) ⇔
|k|∞ ≤ b^(m/3), for any b, cube or not). Normalisation: sample means (division by the window count), NOT the integral
over I of display (6). F is the finite node sum of C4.85, not the record's convolution. The record's a = b^(−γi);
here a = b^(−3γi) through C4.91's sharper per-lag bound (the record's shape (1 + βK′)/(aβK′H) would give only
b^(−γi) at a = b^(−3γi); C4.91's 1/H + 832/√(HβK) gives ≤ G⁻⁴ + 832√(2G/K) here).

## 3. Question 3: hypotheses

End statements (as the source reads; the compile printout compared in §10): b ≥ 2, 0 < c, 0 < γ, 100γ < min(c, 1 − 4c),
⌈100/γ⌉₊ ≤ i, i ≤ d, d ≤ b/10 (natural division), b^((1−c+6γ)d) ≤ N, any ξ, `UnitTest φ`, `Flat (b^m) φ`; for
`translated_test` also U with ‖U(t_j)‖ ≤ 1 on the window. They hold together (points A to D). `record_params`,
`high_mode`, `weighted` do not take d ≤ b/10 (their range starts at b ≥ 2, i ≥ 50,001). Which statement proves each
hypothesis of C4.91 (point (a)): N ≥ 8 `params` (8M ≤ R ≤ N, M ≥ 1); β > 0 `Params.hb`; K > 0 from 2G⁷ ≤ K in `mode`;
H ≥ 1 `steps_lower`; 16HβK ≤ N `mode` from `steps_le`, G⁻¹ ≤ 1, K ≤ D, `Params.wide`, for EVERY K ≤ D; aH ≥ 1
`steps_lower` (H ≥ G³); a²HβK ≥ 1 `high_scale` for K ≥ 2G⁷, reached by `radius_lower` + `mem_radius` for every K >
b^(m/3). Of C4.90's `on_sample`: 0 < H and H|β| ≤ b^(−γi) `step_size` (same β, absolute value taken); `Small`,
`Regular` the 2nd and 3rd conclusions of `prepared_test` (the 3rd is literally `Regular` unfolded: the Lipschitz
hypothesis of C4.90 IS discharged for this F). Point (b): `steps G β` = ⌊G⁻¹/β⌋₊; Hβ ≤ G⁻¹ < (H + 1)β; H ≥ G³ ≥ 1.

## 4. Question 4: constants and mutants

833 = C4.91's; 16π² from C4.88's low sum, 16π²b^(−10γi) ≤ 16π²b^(−3γi) (b ≥ 1); 833·b^(−3γi) times energy ≤ 1;
(16π² + 833) + (1024π + 4) = 16π² + 1024π + 837 (point (e); 837 + 1024π = 833 + (1024π + 4) exactly). Values:
990.91 and 4211.90. Mutants (the assignment's five, all run):
- **low set dropped**: FAILS as it must: a²HβK ≥ 1 fails at K = 1 and K = G⁷ − 1 at every record point (the bound
  of `saving` is not available for low K), and the bound itself is false there: ρ_(0,0) = 1 for every H ≥ 1, and
  ρ_(1,0) ≥ cos²(2π·3.2·G⁻¹) ≈ 1 at the record's sizes, against 833·b^(−3γi). The analogue form "spectrum ≤ max high
  ρ" held in my seven analogues (energies well below one: room at those sizes); the contributed control with
  a(0, 0) = 0.9i fails by 0.804743 (reproduced, §6).
- **a = b^(−4γi)**: HOLDS at every record point (aH ≥ 1 and a²HβK ≥ 1 both hold: H ≥ G⁴·b^(≥99), K > b^(m/3) ≥ b^3333):
  room, not a pass. It fails only in the generic `Params` form: aH ≥ 1 fails in 6 exact cases with G⁵β = 1 and G⁴ not
  an integer (G = 33/2, 49/3). The coordinator's expectation that a hypothesis fails at the record's parameters is
  wrong: at the record's sizes a could go down to about b^(−16γi); the end bound would not improve (C4.90's freezing
  term (1024π + 4)b^(−3γi) dominates).
- **H one larger than `steps`**: FAILS as it must: (H + 1)β > G⁻¹ strictly at every point, so C4.90's
  H|β| ≤ b^(−γi) fails (16HβK ≤ N and the others would still hold).
- **K at the boundary assigned to the other set**: K = ⌊b^(m/3)⌋ moved to the high set: a²HβK ≥ 1 still holds at
  every point (room: `high_scale` needs only K ≥ 2G⁷ ≪ b^(m/3)); K = ⌊b^(m/3)⌋ + 1 moved to the low set: C4.88's
  low-sum bound is stated for box(⌊b^(m/3)⌋ + 1) only, so `weighted`'s hypothesis `hu` would no longer be supplied
  by `prepared_test` (a statement gap, not a numerical failure). `split_sum` itself holds for every U (in the generic
  analogues the split at radius − 1 and radius + 1 held: it cannot fail).
- **γi just below 100** (point E: γi = 99, outside the hypothesis ⌈100/γ⌉ ≤ i): every scale inequality still HOLDS:
  room. The new lemmas need only γi ≥ 4 (C4.80's `record_scale`), γd ≥ 1 (`depth`) and 79γi ≥ 4 (`radius_lower`);
  γi ≥ 100 is inherited from the record and C4.88/C4.90. At the excluded edge 100γ = c: `depth`, `radius_lower` hold
  for γi ∈ {100, 99, 4}; `depth` fails at γi = 1/19 (expected: it needs γd ≥ 1).
- `split_sum` mutants (exact, `generic.out`): B < 0 fails 1194/3000; ρ > 1 on S∩U fails 2906/3000; the low energy
  dropped (L = 0) fails 64/3000; total energy ≤ 2 instead of 1 never failed in 3000 (my data had B ≤ 1 on S\U with
  Σ_U large: room in my sample, not a pass).

## 5. Question 5: the rules of claim 313 (issue read; closed as delivered)

1 target O(b^(−γi)) for the squared correlation at β = R/N, H = ⌊b^(−γi)/β⌋, the C4.88 polynomial, any multiplier
bounded by one, under the hypotheses of `prepared_test`: met, with b^(−3γi). 2 initial shift and (5) kept separate:
met (NOTES "Scope"; nothing of 316/318 used). 3 "kill rules before proof": cannot be checked. 4 both sides of floor
transitions, the lowest high mode, the inclusive cutoff D, a negative shift, complex data with a large low mode: met
in `check.py` (N = b^88100 ± 1 with H = b^500 − 1 / b^500; K = radius + 1 and D; ξ = −2, −1/7; a(0, 0) = 0.9i) and
reproduced by me. 5 spectral decomposition by direct averaging with the real sample counts: met (spatial grid mean
over the actual window). 6 control for a missing low-mode term: met (0.804743). 7 stop conditions (a floor needing
extra asymptotics; a loss depending on the number of modes; a response not matching): none triggered (every floor
is exact at the record's parameters; no mode count enters; `match_response`). 8 #310, #312 pinned: the notes name
commits; not checked by me beyond the merged folders being the recorded ones.

## 6. Question 6: the contributed controls

`check.py` read, not run; reproduced with own code (`controls.py`). The record example b = 10⁶, i = d = 10⁵,
γ = 1/1000, c = 25001/200000 (ci = 12,500.5, m = 12,500, e = 88,099.5, radius 10^25000 = b^(m/3) exact): at
N = b^88100 − 1, b^88100, b^88100 + 1, H = b^500 − 1, b^500, b^500 and 9 exact checks pass each; I added N = b^e =
10^528597 exactly (H = 10^2997): also all pass. Its 18 rational floor cases: my 115 (`generic` §1) contain the same
three G and both sides of each floor. Its 18 small spectral cases: the same sample sizes (8 to 10 points); largest
|spectrum − spatial-grid mean| 1.44·10⁻¹⁵ (theirs 1.11·10⁻¹⁶: double precision, not reproduced digit for digit);
split 18/18; the "omitting the low energy" gap 0.804743 reproduced to six digits. What the controls test: the exact
identities E_j diag = spectrum and the grid mean, and the split, at small sizes; not the record's sizes and not the
translated mean square at the curve points.

## 7. Question 7: differences from the recorded text

On the sample, not display (6) (different route; "narrower" than the record's integral claim, offered in its place);
F the finite node sum (different object from the record's convolution); explicit constants 16π² + 833 and
16π² + 1024π + 837; exponent −3γi where the record has −γi (stronger, through C4.91); the step condition 16HβK ≤ N
(not the record's; now proved in Lean at its parameters); the record's unfreezing, Pr(J) → w/|I| and change of
variables do not occur (C4.90, C4.91). The Lean f is the record's φ − Πφ on paper only (C4.88). No error.

## 8. Question 8: what the record may state, and must not

**May state** (given a clean compile, which the compile report gives, and given C4.80, C4.87, C4.88, C4.90 and C4.91
as recorded): "Proved in Lean (contributed, pull request 314): at the parameters of C4.37 §1 and §3 (b ≥ 2, c, γ > 0,
100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), any ξ; m = ⌊ci⌋, R_* = b^(i−m), β = R_*/N,
D = ⌈b^(m+γi)⌉, H = ⌊b^(−γi)/β⌋) the hypotheses of `on_sample` (C4.90) and, at a = b^(−3γi) for every frequency with
b^(m/3) < |k|∞ ≤ D, of `saving` (C4.91) hold; hence, for the finite node-sum polynomial F of the difference test of
C4.88 (φ bounded by one and constant on the half-open squares of side b^(−m)) with coefficients a_k,
Σ_{|k|∞≤D}|a_k|²ρ_k ≤ (16π² + 833)·b^(−3γi) with ρ_k the sample mean of |p_k(t_j)|², the sample mean of
|A(t_j, Z_j)|² is at most (16π² + 1024π + 837)·b^(−3γi), and so is |E_j U(t_j)A(t_j, Z_j)|² for every U bounded by one
on the sample. On the sample, not display (6); range b ≥ 500,010, i ≥ 50,001; no content at a reachable size."
**Must not state**: display (6) or its integral; the translation of the sample F(Z_j) → A(t_j, Z_j) or its Taylor
error (claim 315); (5), (1), the stable form, a threshold; the record's convolution F; the Lean f as the record's
φ − Πφ in Lean (paper, C4.88); a bound with content at a reachable size; anything on conjecture 4 beyond "open".
What changes in C4.37 §3's list "NOT in Lean before this batch": the hypotheses of C4.91 at the record's parameters
and the assembly of the sampled form leave it (for this finite F, on the sample).

## 9. Question 9: anything that should stop the recording

Nothing. Doubts about earlier links: none beyond C4.88's on-paper identification of f (recorded there).

## 10. Points beyond the nine, the compile report, range, dependence

- **(a) the boundary.** `weighted` puts exactly box(⌊b^(m/3)⌋ + 1) = {|k|∞ ≤ ⌊b^(m/3)⌋} in the low set, the same box
  as C4.88's low sum, and applies `high_mode` to k ∈ box(D + 1) \ box(⌊b^(m/3)⌋ + 1); `mem_radius` makes the test
  |k|∞ ≤ b^(m/3) exact for every b (so with b^(m/3) an integer, K = b^(m/3) is low and K + 1 high; point B checks
  both, exactly). Each frequency of the box is in exactly one set; no nesting of U in S is used (`split_sum`:
  tested with overlaps, gaps and U ⊄ S, 3,000 exact cases). K = ⌊b^(m/3)⌋ would also satisfy the high hypotheses.
- **(b)** `steps G β` printed `⌊G⁻¹ / β⌋₊`; Hβ ≤ G⁻¹ < (H + 1)β, H ≥ G³ ≥ 1 (exact at all points, both floor sides);
  `step_size` gives H·|R/N| ≤ G⁻¹ with the same β (|β| = β since β > 0), rewritten to b^(−(γi)) for `on_sample`.
- **(c) `match_response`**: β·slope k t = β(2k₁t + 3k₂t²) = `KL.speed β k₁ k₂ t` (ring); `HighLag.W` is an abbrev for
  the same `window ξ N (1/2) (1/4)`; both divide a real sum by the same card (printed definitions agree). Stated for
  all H, N, ξ, β, k, no hypothesis (at H = 0 both sides are 0).
- **(d) `depth`, `radius_lower`** with exact rationals (`generic` §4, 498 points: γi ∈ {100, 101, 150, 1000},
  i from 50,001 to 10⁸ + 7, d ∈ {i, i + 1, 2i}, c at both edges ±10⁻¹², ci an integer and ci − 1/8): all hold; least
  room 99 (depth) and 2632.3 (radius, b = 2). The notes' "1 + 7γi ≤ m/3" is what the proof needs (b ≥ 2).
- **(e)** constants: §4. **(f)** `he : poly D a = smooth q D f` (1st conclusion of `prepared_test`) is used as
  `rw [← he]`, turning `smooth` in the goal into `poly`, where `on_sample` applies: the right direction. `Small` and
  `Regular` are the 2nd and 3rd conclusions (`Regular` unfolded literally): the Lipschitz hypothesis of C4.90 is
  discharged for this F. Conclusions 4 (a(0, 0) = 0) and 7 (smoothing) of `prepared_test` are not used.
- **(g) What the end statements are**: a bound on the sample for the translated average of the prepared polynomial of
  the difference test, at the ORIGINAL sample's curve points, and for its correlation with any U bounded by one on
  the sample. **Not**: the translation of the sample (316), (5) (318), display (6) as an integral, (1).
- **Range and size.** End statements: b ≥ 500,010, i ≥ 50,001 (through d ≤ b/10). `record_params`, `high_mode`,
  `weighted`: b ≥ 2, i ≥ 50,001. At the smallest point (b = 500,010, γi = 100): spectrum bound 990.91·b^(−300) ≈
  10^(−1706.70), mean-square bound 4211.90·b^(−300) ≈ 10^(−1706.07). Trivial bounds 1 (energy ≤ 1, ρ ≤ 1) and 4
  (|F| ≤ 2): both beaten at every admissible point (b^(3γi) ≥ 2^300 > 1053); content at every admissible point, none
  at a reachable size (the sample has more than b^40600 points). Generic lemmas: `steps_le` all G, β > 0;
  `steps_lower` G ≥ 16, G⁵β ≤ 1; `high_scale`, `split_sum`, `match_response` all sizes; `params` any `Scale`
  (R ≥ 16³⁶); `mode` any `Params`, bound 833G⁻³ ≤ 0.2034 < 1, non-vacuous only when D ≥ 2G⁷ ≥ 536,870,912 (so N ≥ 16D
  ≥ 8.6·10⁹).
- **Stronger than needed (room, not defects):** γi ≥ 100 (the new lemmas need γi ≥ 4, γd ≥ 1, 79γi ≥ 4); 100γ <
  1 − 4c (`record_scale` needs 36γ ≤ 1 − 4c); d ≤ b/10 (only through `prepared_test`, `on_sample`); `wide` 16D ≤ N
  (96D ≤ N is available); K ≥ 2G⁷ (K ≥ ⌈G⁶/(Hβ)⌉ ∈ [G⁷, 2G⁷] suffices); 16HβK ≤ N (holds up to K ≈ NG/16 ≫ D);
  a = G⁻³ (G⁻¹⁶ would do at the record's sizes, with no gain in the end bound); c ≤ 1 in `depth`.
- **Dependence** (statements used, with the hypotheses met as in §3): C4.80 `splitIndex`, `level`, `cutoff`,
  `split_upper`, `split_le`, `record_scale` (with 36γ ≤ 1 − 4c, γi ≥ 4), `Scale` and its `r_pos`, `g_pos`,
  `one_le_g`, `count_pos`, `short`, `size`, `width`; C4.78 `box`, `height`, `mem_box`; C4.87 `radius`, `mem_radius`;
  C4.88 `prepared_test` (conclusions 1, 2, 3, 5, 6), `differenceTest`, `UnitTest`; C4.84–C4.86 `meshSize`, `smooth`,
  `Flat`, `Small`, `coeff` (definitions); C4.89 `meanShift`, `pulse`, `slope`; C4.90 `response`, `spectrum`,
  `realAvg`, `empirical`, `response_le`, `on_sample`, `bounded_test`; C4.91 `response`, `W`, `saving` (not
  `estimate`); C4.72 `speed`, C4.76 `window`, `sample`, C4.81 `poly`, `torus`, `curve` (definitions). If withdrawn:
  C4.91 `saving` → `mode`, `high_mode`, `weighted`, both end statements fall; C4.90 `on_sample` → the second half of
  `translated_square` and `translated_test` fall, `weighted` stands; C4.88 → both end statements fall, `weighted`
  stands; C4.80 `record_scale` → `record_params` and everything after it fall, `params` stands; C4.87 `mem_radius` →
  `high_mode` onward. `steps*`, `high_scale`, `depth`, `radius_lower`, `split_sum`, `match_response` need only
  definitions and Mathlib.
- **The compile report** (`compile-2027-01-01/REPORT.md`, present at my one look; its header still carries the
  placeholder "@@TIME@@") and `logs/Check314.log`: 15 theorems, 1 definition, 1 structure; all exit 0, no warning,
  standard axioms. `steps`, `Params`, `translated_square`, `translated_test` and the cited `on_sample`, `saving`,
  `bounded_test`, `response_le`, both `response`s, `spectrum`, `realAvg`, `empirical`, `radius`, `window`, `Scale`
  as printed agree with my reading of the sources: no difference.
- **Not checked**: the Lean proofs beyond reading; anything at the record's sizes beyond the exact scale
  inequalities (the time sample cannot be enumerated; the spectrum, the responses and the translated mean square
  were computed only in analogues far outside the range); `on_sample`, `saving`, `prepared_test` themselves (taken
  as recorded). Own rule slip: of five busy-count readings on the M4, one was made in the same call as a file copy
  rather than in a call of its own (it read 0; a separate reading, also 0, preceded the start). A first run of
  `scales.py` stopped on a print error (integer-to-string limit); its error file was read with the home path
  masked and deleted there; the corrected script is the one in `B/`.
