# Assignments, 2027-01-01, second batch (pull requests 324, 326, 328, 330 and 332; merged 11:43 to 11:44 UTC on 2027-01-01, public repository at `ea433b91`; written 11:46 UTC on 2027-01-01)

Brief: `contrib-checks/BRIEF-CHECK.md`. **The opening paragraph of `contrib-checks/ASSIGNMENTS-2026-12-31c.md`
(its lines 3 to 8, with the parts of the earlier files it names: machines and rules, formalisations, the two
referees' methods, `FIRST.md`, the compile report, "What is recorded", "Verdicts") is in force word for word**,
with two changes: up to nine other referees share the M4 in this batch (the busy count decides, not this
sentence), and the compile report of this batch is `contrib-checks/compile-2027-01-01b/REPORT.md` (the statements
as Lean prints them are in its `logs/Check324.log` to `Check332.log`); if it exists when your verdicts are
written, compare it with your reading and say so; do not wait for it.

| Pull request | Claim | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|---|
| 324 | 323 | `uniform-transfer` | `NOTES.md` (154), eight Lean modules (374: `UTSum` 42, `UTLetters` 42, `UTNorm` 48, `UTRate` 40, `UTEvent` 50, `UTGrid` 55, `UTBound` 55, `UTRecord` 42), `check.py` (117), `reproduce.sh` (89) | `contrib-checks/pr324/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr324-a/`, `-b/` |
| 326 | 325 | `integral-mean` | `NOTES.md` (108), four Lean modules (193: `IMWave` 35, `IMSquare` 56, `IMGrid` 68, `IMRecord` 34), `check.py` (66), `reproduce.sh` (68) | `contrib-checks/pr326/…` | `~/claude/contrib-check-pr326-a/`, `-b/` |
| 328 | 327 | `continuous-time` | `NOTES.md` (143), six Lean modules (348: `CTWeights` 60, `CTMid` 55, `CTIntegral` 50, `CTDiagonal` 59, `CTScale` 64, `CTRecord` 60), `check.py` (90), `reproduce.sh` (83) | `contrib-checks/pr328/…` | `~/claude/contrib-check-pr328-a/`, `-b/` |
| 330 | 329 | `continuous-response` | `NOTES.md` (126), five Lean modules (243: `CRGrid` 52, `CRAverage` 49, `CRBound` 45, `CRRate` 48, `CRRecord` 49), `check.py` (73), `reproduce.sh` (83) | `contrib-checks/pr330/…` | `~/claude/contrib-check-pr330-a/`, `-b/` |
| 332 | 331 | `integral-six` | `NOTES.md` (146), three Lean modules (162: `ISSpace` 58, `ISEnergy` 52, `ISRecord` 52), `check.py` (52), `reproduce.sh` (117) | `contrib-checks/pr332/…` | `~/claude/contrib-check-pr332-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.** Where this file names a case as "failing" or "holding", or gives
a number or a namespace, that is the coordinator's expectation and may be wrong: find out and say which it is.

## What is recorded, in addition

The first part of the section of this name in `contrib-checks/ASSIGNMENTS-2026-12-31c.md` (its lines 19 to 47) and
the section of this name in `contrib-checks/ASSIGNMENTS-2027-01-01.md` (its lines 24 to 72, with "before this
batch" read as "before the batch of 05:48 UTC") are in force: the nine questions are answered by both referees
for each pull request, each in a section of its own. Recorded since (read the entries C4.92 to C4.96 of
`EXPERIMENTS.md`, each with its limits, and the statements printed in
`contrib-checks/compile-2027-01-01/REPORT.md` before the Lean of this batch): C4.92 (314, `translated-test`,
`Lumen.Translated`: the record's scales and the sampled form for the translated polynomial), C4.93 (316,
`sample-shift`: the translation of the sample in a finite form), C4.94 (318, `paired-replacement`: display (5) in
a corner-mean form; the identification of the corner mean with the area average is NOT in Lean: claim 333, open),
C4.95 (320, `clean-redraw`: from (5) to the joint clean indicator at cost 4^i), C4.96 (322, `clean-step`: the
one-step recursion on the digit words with an explicit constant). Earlier entries this batch stands on: C4.83
(296, `stable-endpoint`: the cost of the stability requirement), C4.81 (`polynomial-tests`: display (4) for
polynomial tests, with `torusMean` defined as a limit of grid means), C4.89 (`translation-square`), C4.90
(`sampled-diagonal`), C4.91 (`high-lags`).

**State of the record on C4.37 before this batch.** In Lean, on the sample and for a finite smoother that is not
the record's convolution: §2 to display (4) for polynomial tests (C4.76 to C4.82), the stable endpoint's cost
(C4.83), §3 on the sample through display (5) in a corner-mean form (C4.84 to C4.94), §4's redraw and one-step
recursion (C4.95, C4.96). NOT in Lean before this batch: the summation of the one-step recursion to display (1)
with its normalisation and the stable form, and any threshold for it; the integral in (4) (the record's own
`torusMean` is a limit of grid means); display (6) as an identity of integrals, the passage from the sample to
continuous time, the continuous responses; the identification in C4.94. **Conjecture 4 is OPEN and nothing here
decides it. No referee writes that conjecture 4 is proved, disproved, refuted or false, or that anything here
bears on whether it is true.**

**What this batch offers.** 324: display (1) of C4.37 on the shifted grid, ordinary and stable, with one explicit
base threshold, from C4.96 and C4.83. 326: the integral over the unit square in place of `torusMean` in (4), and
the exact size of grid from which a grid mean equals it. 328: from the frozen comparison to a continuous time
integral (the right side of (6)). 330: a bound for one continuous response at high frequency. 332: display (6) as
an identity of three integrals, and a bound for the translated square of the prepared test. **The chain:** 324
imports `CSRecord` (C4.96) and `EPFactor`, `EPCarry` (C4.83); 326 imports `PTTest` (C4.81) and two Mathlib
modules; 328 imports `STRecord` (C4.90); 330 imports `TTModes` (C4.92); 332 imports `IMRecord` (326), `CTRecord`
(328), `CRRecord` (330) and `TTSpectrum` (C4.92). **All five are merged and NOT refereed and NOT recorded.** Each
referee has ONE pull request and takes the end statements of the earlier links AS GIVEN, exactly as their Lean
sources state them (read those statements, not their proofs; do not referee them; a doubt about an earlier link
is one line of your hand-back). The referees of 332 take the statements of 326, 328 and 330 as given in the same
way, from the merged sources. Every referee says exactly which recorded statements and which statements of
earlier links their pull request uses, with which hypotheses, and which of its statements would stand if each
were withdrawn.

**What stays outside Lean, by the notes' own account (check each on paper and say so plainly):** (i) 324 proves
display (1) "subject to the cited inputs": which inputs, and is any of them a hypothesis of `bound` or `uniform`
that the record's text does not grant (the condition z ≥ 3b/4 on the alphabet; the window [1/2, 3/4); the sample
of integers j with (j+ξ)/N in the window)? Does the event of `A` and `stableA` say what the record's (1) says
(initial fractional digits of t² and t³, all 2i distinct and in Z; stability on the CLOSED interval
[t, t + b^(−s)])? (ii) 326, 328, 330, 332 are about trigonometric polynomials and the finite smoother: nothing
identifies the finite smoother with the record's convolution; the identification of C4.94 stays open (claim 333);
332 says it propagates no constants back to the original correlation or the iteration. (iii) Nothing in this
batch is the application to counting heads or conjecture 4.

**The range.** The end statements of 324, 326 (`integral_four`), 328, 330 (`high`) and 332 carry the record's
hypotheses (b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10 where stated, N ≥ b^((1−c+6γ)d)):
their range begins at b ≥ 500,010 and i ≥ 50,001. 324 has besides its own threshold B₀ = ⌈16^(4/γ)⌉ (the notes:
2^8192 at γ = 1/512; since γ < 1/500 it is above 2^8000 always: check) and B(γ, η): say plainly what the
statement is worth below that size (the coordinator expects: nothing; the bound K/b^25 is then not stated), and
give the size of each bound at the smallest admissible point. The generic lemmas name no record parameter: say
for each from which sizes it holds.

## Pull request 324, `uniform-transfer` (claim 323: display (1) of C4.37 on the shifted grid, ordinary and stable, with a uniform base threshold)

Public declarations (namespace `Lumen.UniformTransfer`; 23 theorems by the notes, 9 definitions by a count of the
sources: count them yourself): `C`, `ratio`, `C_pos`, `cost_eq`, `accumulate` (`UTSum`); `remove`, `place`,
`written`, `read_eq` (`UTLetters`); `next_mass`, `lower`, `normalize`, `relative` (`UTNorm`); `startBase`,
`scale`, `ratio_bounds`, `rate` (`UTRate`); `event`, `event_iff`, `prob_eq` (`UTEvent`); `A`, `stableA`,
`ratio_identity`, `ordinary`, `endpoint` (`UTGrid`); `K`, `K_pos`, `defined`, `bound` (`UTBound`); `baseFor`,
`threshold_bound`, `uniform` (`UTRecord`). **As the notes read:** with T = ⌈100/γ⌉, T ≤ d ≤ b/10, N ≥
b^((1−c+6γ)d), any ξ, any Z with |Z| = z ≥ 3b/4, p_i = (z)_(2i)/b^(2i), C = 96 + 40π + 72π² + √(16π² + 1024π +
837), K = 2C + 9π², B₀ = ⌈16^(4/γ)⌉: for b ≥ B₀, |A_d/p_d − A_T/p_T| ≤ K/b^25 and the same with the stable
A_d^(s), s ≥ 2d real (`bound`); for η > 0 and b ≥ max(2, B₀, ⌈(2K/η)^(1/25)⌉) both are < η (`uniform`).

Points beyond the nine:
- (a) **The event.** `written`, `event`, `A`, `stableA` as Lean prints them against the record's (1): which
  digits (fractional digits of t² and t³ after the point? the first i of each? leading zeros kept?), "distinct
  and in Z" as a cardinality test, the order square/cube, the window, the sample; `prob_eq` against `prob` of
  C4.96 (`Lumen.CleanStep`): the same probability on the same window, for every i ≤ d? The stable event against
  `Endpoint.stable` of C4.83: closed interval, both strings, the real s.
- (b) **The normaliser.** p_(i+1) = `factor`(b, z, i)·p_i with natural subtraction (what if 2i + 2 > z: is p_i
  then zero, and is division by p_i excluded or totalised?); `lower`: p_i ≥ 4^(−i) needs z ≥ 3b/4 and i ≤ b/10:
  recompute at the edges (z = ⌈3b/4⌉, i = ⌊b/10⌋). `defined`: the sample non-empty and p_i > 0 through d.
- (c) **The summation.** `accumulate`: for 0 ≤ q ≤ 1/2 and increments at most C·q^i for T < i ≤ d:
  |f(d) − f(T)| + 2Cq^(d+1) ≤ 2Cq^(T+1): by induction, check the empty range and the off-by-one (the notes' own
  mutant: the bound started one term late fails). `relative`: the one-step error of C4.96 divided by p_i costs
  4^i·4^i = 16^i against b^(−γi/2): q = 16/b^(γ/2): recompute the exponent and the constant from C4.96's printed
  statement (`cost_eq`).
- (d) **The threshold.** b ≥ B₀ gives b^(γ/4) ≥ 16, q ≤ b^(−γ/4) ≤ 1/16, and q^i ≤ b^(−25) from γi ≥ 100 at
  i = T + 1 and at i = d: check each inequality with exact rationals, and the strictness in `threshold_bound`
  (b^25 ≥ 2K/η gives K/b^25 ≤ η/2 < η). Is b ≥ B₀ compatible with d ≤ b/10 and N ≥ b^((1−c+6γ)d) (no hidden
  emptiness: exhibit one admissible tuple in exact arithmetic, however large)?
- (e) **The stable endpoint.** `endpoint`: the extra normalised loss at d at most 9π²·q^d, "by enlarging the
  numerator 4 to 16" in C4.83's bound: recompute from C4.83's printed statement; which of its hypotheses (4n ≥
  3b, s ≥ 2d) are used and are they those of `bound`?
- (f) **What (1) is in the record** (`contrib/lumen/paired-heads/TRANSFER.md` §§1 and 4 at the commit the notes
  name, and the entry C4.37): the same two ratios, the same T, the same stable form? The record's (1) is an
  asymptotic statement; this is an explicit one: say exactly what is stronger, what is weaker, and what the
  record's later use of (1) needs (read only).
- (g) **What the end statements are and are not**: display (1) on the sample for the digit event; from C4.96 and
  C4.83 as they stand (so on the chain C4.84 to C4.96 with its finite smoother and the corner-mean form of (5):
  does `bound` inherit any hypothesis from there, or are they all discharged inside Lean? which statements of the
  chain are theorems without hypotheses beyond the record's?); not the count of heads, not conjecture 4.
Mutants (B all, A at least two): z = ⌈3b/4⌉ − 1; the sum started one term late; q = 4/b^(γ/2); B₀ = ⌈16^(2/γ)⌉;
the stable interval half-open; s just below 2d; γi just below 100.

## Pull request 326, `integral-mean` (claim 325: the integral in display (4) and the exact grid size)

Public declarations (namespace `Lumen.IntegralMean`; 15 theorems by the notes, 3 definitions by a count):
`mode`, `frequency`, `mode_integral` (`IMWave`); `square`, `mean`, `area`, `mode_pair`, `square_integrable`,
`character_continuous`, `poly_integrable`, `poly_mean` (`IMSquare`); `grid_sum`, `grid_exact`, `aliases`, `sharp`
(`IMGrid`); `grid_limit`, `identification`, `integral_four` (`IMRecord`). **As the notes read:** for g(z) =
Σ_(k ∈ [−L, L]²) a_k e(k·z): `torusMean` g = ∫_([0,1)²) g = a_(0,0) (Bochner integral, volume restricted);
for q ≥ 1 the grid mean over q² nodes equals the integral for EVERY such g iff q > L (`sharp`);
`integral_four`: display (4) of C4.81 with ∫ g_s in place of `torusMean` g_s, error b^(−5γi) unchanged.

Points beyond the nine:
- (a) **The integral** as Lean prints it: which measure, which set (half-open square: does it matter?), the
  normalisation (area one), integrability proved and not assumed; `mean` against `torusMean` of C4.81 (a
  `limUnder`: what is it when the limit does not exist, and is convergence proved here for every polynomial?).
- (b) **`sharp`**: both directions. For 1 ≤ q ≤ L the mode (q, 0) is one on every node and integrates to zero;
  for q > L every non-zero mode has a coordinate of absolute value below q, so its geometric sum vanishes: check
  the case of a mode with one zero coordinate, negative coordinates, L = 0, q = 1. Is "for every g" quantified
  over all coefficient families (so `sharp` is a statement about the class, not about one g)?
- (c) **`integral_four`** against `PolyTest.equation_four` of C4.81 as printed: the same hypotheses word for word,
  the same `observed`, weights p_s and error; only the target rewritten. L = 2D there: is the degree bound of
  the tests the one C4.81 states?
- (d) **The Mathlib lemmas used** (`integral_exp_mul_complex`, `setIntegral_prod_mul`): name them as the source
  does; nothing to check in them.
- (e) **What it is not**: no general Riemann-sum theorem, no continuous time, no weights replaced by lengths, not
  (6).
Mutants (B all, A at least two): q = L in `sharp`; the closed square; division by q in place of q²; a mode with
frequency (q, q); `torusMean` of a function whose grid means do not converge (what would `limUnder` give).

## Pull request 328, `continuous-time` (claim 327: from the frozen comparison to a continuous time integral, the right side of (6))

Public declarations (namespace `Lumen.ContinuousTime`; 19 theorems by the notes, 3 definitions by a count):
`cell_error`, `weight_error`, `replace_weights` (`CTWeights`); `center`, `center_dist`, `freeze`, `diagonal_abs`
(`CTMid`); `uniform`, `adjacent`, `midpoint` (`CTIntegral`); `timeSpectrum`, `continuous_pulse`,
`continuous_diagonal`, `exchange`, `unfreeze`, `from_target` (`CTDiagonal`); `absorb`, `combined`, `total`
(`CTScale`); `comparison`, `time_mean`, `reduction` (`CTRecord`). **As the notes read:** under the hypotheses of
C4.90 (`on_sample`: H ≥ 1, H|β| ≤ b^(−γi), |F| ≤ 2, the Lipschitz bound 8πD for F = `poly D a`), with S =
4∫_([1/2,3/4)) E(t) dt = Σ_k |a_k|²·4∫|p_k(t)|² dt: |E_j|A(t_j, Z_j)|² − S| ≤ (512π + 1)·b^(−3γi) (`time_mean`)
and |E_j G(t_j)A(t_j, Z_j)|² ≤ S + (512π + 1)·b^(−3γi) for |G(t_j)| ≤ 1 (`reduction`).

Points beyond the nine:
- (a) **The weights.** `cell_error`, `weight_error`, `replace_weights`: |n_s − 4wn| ≤ 1 + 4w ≤ 2, n ≥ N/8, each
  weight error ≤ 16/N, the sum ≤ 4/(Nw), the weighted sum ≤ 16/(Nw) for values bounded by four: recompute with
  exact rationals, non-integral N, any shift, cells at both ends of the window (the notes' own cases N = 24, 28).
  Which hypotheses (Mw = 1/4, Nw ≥ 2, 0 < R ≤ N) and where does each come from at the record's parameters?
- (b) **Freezing and unfreezing.** The modulus B(r) = 256πDH|β|r of C4.90 (`power_change`, `diagonal_change`):
  used at distance w/2 twice; the integral of a continuous function against its midpoint value on each cell
  costs at most w·B(w/2)… the notes say "at most wB" per cell and B in total after the factor four: check the
  bookkeeping, and that the two midpoint costs total B(w).
- (c) **The constant.** 16/(Nw) = 64M/N ≤ Y^(−5) with Y = b^(γi); frozen 4Y^(−5) + counts Y^(−5) = 5Y^(−5) ≤
  Y^(−3) (needs Y² ≥ 5: from Y ≥ 16); B(w) ≤ 512π·Y^(−3) by C4.90's `scaled_cost`: total (512π + 1)·Y^(−3):
  recompute; compare with C4.90's own (1024π + 4)·b^(−3γi) and say why this one is smaller.
- (d) **The integral** as printed: `timeSpectrum`, the factor four, the half-open interval, `exchange` (sum and
  integral), continuity proved.
- (e) **What it is**: the sample mean of |A|² against the TIME integral of the diagonal, for a polynomial F with
  the two regularity hypotheses; the spatial integral of (6) is not here (332); no response is bounded (330).
Mutants (B all, A at least two): equal weights in place of 4w on an unequal example; the factor four dropped; the
midpoint replaced by the left endpoint (which constant changes); Nw just below 2; H|β| just above b^(−γi).

## Pull request 330, `continuous-response` (claim 329: one continuous response at high frequency)

Public declarations (namespace `Lumen.ContinuousResponse`; 15 theorems by the notes, 3 definitions by a count):
`shiftedMean`, `indices`, `exactly`, `continuous_shift` (`CRGrid`); `edge`, `strip`, `average`, `transfer`
(`CRAverage`); `continuousPower`, `auxiliary`, `pulse_transfer`, `bound`, `decay` (`CRBound`); `length_term`,
`oscillation_term`, `rate` (`CRRate`); `radius_gap`, `high` (`CRRecord`). **As the notes read:** Q(H, β, k) =
4∫_([1/2,3/4)) |H^(−1)Σ_(h<H) e(hβ(2ut + 3vt²))|² dt, k = (u, v), K = max(|u|, |v|) > 0, H ≥ 1, β > 0: Q ≤ 1/H +
832/√(HβK) (`bound`); Q ≤ 833a if a > 0, aH ≥ 1, a²HβK ≥ 1 (`decay`); at the record's parameters with β =
b^(i−m)/N, H = ⌊b^(−γi)/β⌋ and every K > b^(m/3): Q ≤ 3·b^(−4γi) (`high`).

Points beyond the nine:
- (a) **The averaging over the auxiliary shift.** For N′ = 4n and 0 ≤ x < 1 the window holds exactly the n
  integers 2n, …, 3n − 1 (`indices`, `exactly`; what happens at x = 1 and why it does not matter); ∫₀¹ L_n(x) dx =
  4∫_([1/2,3/4)) f (`average`): the change of variables and the n abutting intervals; `transfer` carries a bound
  valid for every shift in [0, 1) to the integral. C4.91's `estimate` and `saving` as printed: for every real
  shift, N′ ≥ 8, N′ ≥ 16HβK: is the chosen n > max(2, 4HβK) enough (N′ = 4n ≥ 16HβK strictly or not)?
- (b) **`match_response`** of C4.92: the pulse and speed conventions of C4.91 against the integrand here (the
  phase 2ut + 3vt², the normalisation, β real positive): used for which H, β, k.
- (c) **`rate`**: G ≥ 16, β > 0, G⁵β ≤ 1, K ≥ 2G^14, H = ⌊G^(−1)/β⌋: 1/H ≤ 2/G⁴ (from 2GHβ ≥ 1 and G⁵β ≤ 1),
  HβK ≥ G^13 ≥ (832G⁴)² (832² ≤ 16⁵ = 1,048,576: 692,224, true), so Q ≤ 2/G⁴ + 1/G⁴: recompute.
- (d) **`radius_gap`**: 1 + 14γi ≤ m/3 from m > ci − 1, c > 100γ, γi ≥ 100, so 2G^14 ≤ b^(m/3): with exact
  rationals at the edges (γi = 100, ci an integer and just below, c near 100γ). The boundary K > b^(m/3) against
  the low box of C4.92's `weighted` (K ≤ ⌊b^(m/3)⌋): every K is in exactly one of the two (`Parent.mem_radius`).
- (e) **What it is**: a bound for ONE continuous response, every K above the radius with no upper cutoff; it
  needs no d ≤ b/10; it is not the assembly (332) and changes nothing on a discrete grid.
Mutants (B all, A at least two): H = 1 (the integrand is one: which statement excludes it or stays true); K = 0;
n = 2; the factor four dropped; K just at b^(m/3); G just below 16.

## Pull request 332, `integral-six` (claim 331: display (6) as an identity of integrals, and the translated square of the prepared test)

Public declarations (namespace `Lumen.IntegralSix`; ten theorems by the notes, 3 definitions by a count): `space`,
`energy`, `inner_integrable`, `inner_mean`, `outer_integrable`, `energy_eq`, `six` (`ISSpace`); `unit_response`,
`upper`, `weighted_energy`, `measured` (`ISEnergy`); `prepared`, `test` (`ISRecord`). **As the notes read:**
`six`: ℰ(F) = 4∫_I ∫_S |A(t, z)|² dz dt = Σ_(k ∈ B_D) |a_k|²·(4∫_I |p_k(t)|² dt) for every polynomial F of degree
D, real β, H ≥ 1 (formally also H = 0); `weighted_energy`: Σ|a_k|² ≤ 1 and the low sum ≤ 16π²G^(−10) give ℰ(F) ≤
16π²G^(−10) + 3G^(−4); `measured`: |F| ≤ 2 and the Lipschitz bound give |E_j|A(t_j, Z_j)|² − ℰ(F)| ≤ (512π + 1)
G^(−3); `prepared` discharges both sets of hypotheses for the finite smoother of C4.88 applied to the difference
test; `test`: for |U(t_j)| ≤ 1, |E_j U(t_j)A(t_j, Z_j)|² ≤ 16π²G^(−10) + 3G^(−4) + (512π + 1)G^(−3), G = b^(γi).

Points beyond the nine:
- (a) **`six` as printed against display (6) of the record** (`TRANSFER.md` §3): the same three integrals, the
  same normalisations (area one; the factor four for the interval of length 1/4), the same A and p_k; stated for
  which F, β, H. Fubini is not needed by the notes' account (the inner integral is evaluated exactly for each t,
  then `exchange` of 328 for the outer): check that the inner integral is the real integral of |A|² and not of a
  complex cast, and that integrability is proved at both levels.
- (b) **The three inputs of this batch** (`poly_integrable`, `poly_mean` of 326; `exchange`, `time_mean`,
  continuity of the diagonal of 328; `high` and the shift-integration lemma of 330): taken as given from the
  merged sources; say exactly which statement is used where, and compare the commits the notes name with the
  merged files (the table of three commits in the notes; the merged tree is `ea433b91`): are the merged sources
  the ones the notes built against (compare the files, say so).
- (c) **`weighted_energy`**: `split_sum` of C4.92 on the low box and its complement, `high` of 330 outside the low
  box at cost 3G^(−4) times energy at most one, `unit_response` (every normalised continuous response ≤ 1) on
  the low box against the hypothesis on the low sum: recompute the constant; the notes say it does not need
  d ≤ b/10: check.
- (d) **`prepared`, `test`**: C4.88's `prepared_test` supplies the polynomial representation of the smoother and
  the hypotheses `Small` (the low sum ≤ 16π²G^(−10)) and `Regular` (|F| ≤ 2, Lipschitz): are they exactly the
  hypotheses of `weighted_energy` and `measured`? C4.90's `bounded_test` on the same shifted window. Compare the
  end bound with C4.92's `translated_test` ((16π² + 1024π + 837)·b^(−3γi)): which is smaller and why; do the two
  say the same thing by different routes (the sampled spectrum there, the integral here)?
- (e) **What it is and is not**: (6) as an identity for polynomials and a bound for the prepared finite smoother;
  no equality between that smoother and continuous convolution; no constants propagated to the original
  correlation or the iteration; nothing about conjecture 4.
Mutants (B all, A at least two): conjugation omitted in |A|²; the factor four dropped on one side only; an
undersized spatial grid in a numerical control (the notes: q = 4 for frequencies (±2, 0) gives five in place of
three); the low-sum hypothesis dropped; H = 0.

## The compile (report `contrib-checks/compile-2027-01-01b/REPORT.md`)

The twenty-six contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`,
in the separate folder `sep264/` where the modules of C4.72 to C4.96 were built (count its modules and those of
the common folder before and after, and say so if a number differs from your last report). READ the five
`reproduce.sh` (do not run them or any contributed script; each offers `lake exe cache get` under a variable:
never that; the one of 332 also offers a `git fetch` of three pull-request heads: never that either; the three
topics are merged and in the working copy). The scan of the brief's rule 5 over the twenty-six files first, and a
check that no new module name collides with one already built in either folder. Read the import lines first.
**Three files import Mathlib modules by name** (`IMWave`, `CTIntegral`, `CRGrid`:
`Mathlib.Analysis.SpecialFunctions.Integrals.Basic`; `IMSquare`: `Mathlib.MeasureTheory.Integral.Prod`): their
compiled files must already exist in our copy; if one does not, stop and hand back: nothing of Mathlib is built
or fetched. **`EPFactor` and `EPCarry` (imported by `UTSum`, `UTEvent`, `UTLetters`) are modules of the recorded
contribution `contrib/lumen/stable-endpoint/` (C4.83), built in an earlier batch:** find where their compiled
files are; if they are on the path your `sep264/` compiles use, use them after comparing source hashes with the
working copy; if not, compile them and what they import, unmodified from the working copy, into `sep264/` in
import order and report it; if a name would then collide with a different module, stop and hand back. One file at
a time under `flock ~/research/pr-lean.lock`, warnings as errors, each in the foreground with a timeout under ten
minutes, each in a call of its own. Imported built modules (`CSRecord`, `PTTest`, `STRecord`, `TTModes`,
`TTSpectrum` and whatever else the files import): source hashes compared with the working copy. Order: `UTSum`,
`UTLetters`, `UTNorm`, `UTRate`, `UTEvent`, `UTGrid`, `UTBound`, `UTRecord` (324); `IMWave`, `IMSquare`, `IMGrid`,
`IMRecord` (326); `CTWeights`, `CTMid`, `CTIntegral`, `CTDiagonal`, `CTScale`, `CTRecord` (328); `CRGrid`,
`CRAverage`, `CRBound`, `CRRate`, `CRRecord` (330); `ISSpace`, `ISEnergy`, `ISRecord` (332) (correct the order if
the import lines require it; say so); then `Check324.lean`, `Check326.lean`, `Check328.lean`, `Check330.lean`,
`Check332.lean`: `#check` and `#print axioms` of every public theorem (23, 15, 19, 15 and 10 by the notes: count
them yourself and say so if a number differs) and `#print` of every definition and structure, and besides
`#print` or `#check` of the cited declarations (the namespaces are the coordinator's guesses: give each with the
namespace Lean reports): for 324 `Lumen.CleanStep.prob`, `passAt`, `choices`, `factor`, `full`, `step`,
`Lumen.Endpoint.stable`, `normalizer_lower` and the end statements of `EPFactor`; for 326
`Lumen.PolyTest.torusMean`, `equation_four`, `block_zero`, `observed`, `target`, `Lumen.KL.wave`, `wave_int`; for
328 `Lumen.Sampled.on_sample`, `power_change`, `diagonal_change`, `scaled_cost`, `bounded_test`, `Regular`,
`empirical`, `realAvg`, `spectrum`, `Lumen.Translate.frozen`, `meanShift`, `curve`, `torus`; for 330
`Lumen.HighLag.estimate`, `saving`, `Lumen.Translated.match_response`, `steps`, `steps_lower`, `record_params`,
`Lumen.Parent.mem_radius`; for 332 `Lumen.Translated.split_sum`, `step_size`, `weighted`, `translated_test`,
`prepared_test`, `differenceTest`, `smooth`, `coeff`, `meshSize`, `Small`, `power_poly`, `power_dc`. No example
file in this batch (no NOTES ends with a Lean block: say so if you find one). Hold file
`~/research/keep-up.compile-2027-01-01b` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES counted with its blank lines, one
section per pull request: one line per file (exit code, warnings, seconds, first 16 hex digits of the sha256,
the full hashes going to the hash lists); versions; axioms (one line if all are subsets of the three standard
ones, every exception by name); **in full as Lean prints them: `C`, `K`, `startBase`, `baseFor`, `event`, `A`,
`stableA`, `bound`, `uniform`; `square`, `mean`, `poly_mean`, `sharp`, `identification`, `integral_four`;
`timeSpectrum`, `time_mean`, `reduction`; `continuousPower`, `bound`, `decay`, `high`; `space`, `energy`, `six`,
`weighted_energy`, `measured`, `prepared`, `test`**; every other public declaration in one line of ordinary
mathematics (check every index range, floor, ceiling, natural subtraction, denominator and normalisation against
the printout before writing it); differences from the notes' own accounts. The full printouts of all are in the
logs `Check324.log` to `Check332.log` in any case: say in the report which are only there. Names that occur in
more than one namespace (`bound`, `uniform`, `mean`, `mode`, `rate`, `test`, `A`, `C`, `K`, `high`, `event`,
`square`, `energy`): print the namespace wherever you mention one. Never `lake update`, never
`lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's files or work on that machine, and
no other project's files there. If the harness declines the write of the report, the report is returned as text
and not written another way.

**Added by the research coordinator at 12:01 UTC on 2027-01-01, after the compile agent's question.** The module name
`CRRecord` is used twice in the contributed tree: by `clean-redraw` (pull request 320, recorded, already built
in `sep264/`) and by `continuous-response` (pull request 330). The import closure of pull request 324 holds the
first one (through `UTSum`, `CSRecord`, `CSClean`); the closures of 330 and 332 hold the second and not the
first. So pull requests 330 and 332 (eight modules, `Check330.lean`, `Check332.lean`) are built in a new folder
`~/research/compile1228d/sep330/`, its `build/` first on the search path, then `sep264/build`, then the common
folder; `sep264/` is not touched. The report gives the collision a section of its own and says which file each
`CRRecord` was resolved from. Pull requests 324, 326 and 328 were compiled in `sep264/` before this note
(24 files, exit 0). The referees read the sources and are not affected; the referees of 332 read `CRRecord` as
the module of pull request 330.

