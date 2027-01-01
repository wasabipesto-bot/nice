# Pull request 330 (`continuous-response`, claim 329): referee A

Verdicts written 12:04 UTC on 2027-01-01 (clock read with `date -u`). Lean not compiled by me. Method A: the five
Lean modules read line by line as statements and proofs, each step re-derived by hand, each statement set beside
C4.37 §3 (the paragraph after display (6)); exact programs of my own in `pr330/A/` (run on the M4; one control run
on ivory, see the last section). `FIRST.md` was written before the contributed proofs were read.

## Verdict

**PROVED AS STATED, given the recorded statements it uses** (list below). No error, no gap, no counterexample, no
hypothesis that nothing satisfies. All 15 theorems and 3 definitions (counted in the sources: 15 `theorem`, 3
`def`: `shiftedMean`, `edge`, `continuousPower`; namespace `Lumen.ContinuousResponse` in all five files, as the
notes say). Differences from the recorded text: a different route (C4.91 averaged, not the record's
length-plus-change-of-variables argument), an explicit constant and a better exponent (3·b^(−4γi) against the
record's O(b^(−γi))), and a wider range (no upper cutoff on K, no d ≤ b/10, b ≥ 2). None is an error.

Rule-5 scan of the five `.lean` files (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`): no hit. Imports:
`TTModes` (C4.92) and `Mathlib.Analysis.SpecialFunctions.Integrals.Basic` in `CRGrid`; then a linear chain
`CRGrid` ← `CRAverage` ← `CRBound` ← `CRRate` ← `CRRecord`. `reproduce.sh` and `check.py` read, not run: they
compile and print only (the script offers `lake exe cache get` under `GET_CACHE=1`); nothing out of place.

## The 15 theorems, one by one

| Theorem (module) | What it says (Lean's letters) | Verdict |
|---|---|---|
| `indices` (CRGrid) | every n : ℕ, ξ ∈ [0,1): `W (4n) ξ` = Ico 2n 3n | proved as stated (n = 0 included: both empty) |
| `exactly` (CRGrid) | ξ ∈ [0,1): `Sampled.realAvg (4n) ξ f` = `shiftedMean n f ξ` = n⁻¹Σ_(j<n) f((2n+j+ξ)/4n) | proved as stated (n = 0: 0 = 0 by x/0 = 0) |
| `continuous_shift` (CRGrid) | f continuous ⇒ `shiftedMean n f` continuous | proved as stated |
| `strip` (CRAverage) | n > 0, any j, any f: ∫₀¹ f((2n+j+x)/4n) dx = 4n∫_(edge j)^(edge (j+1)) f | proved as stated (no integrability needed: both Mathlib lemmas are identities) |
| `average` (CRAverage) | n > 0, f continuous: ∫₀¹ shiftedMean = 4∫_Ico(1/2,3/4) f | proved as stated |
| `transfer` (CRAverage) | n > 0, f continuous, realAvg (4n) x f ≤ C for all x ∈ [0,1) ⇒ 4∫_Ico f ≤ C | proved as stated |
| `auxiliary` (CRBound) | ∃ n > 0 with 8 ≤ 4n and 16HβK ≤ 4n | proved as stated (n > max(2, 4HβK)) |
| `pulse_transfer` (CRBound) | a bound C for `HighLag.response H N ξ β k.1 k.2` for all N ≥ 8, 16HβK ≤ N, all ξ ⇒ `continuousPower H β k` ≤ C | proved as stated, given `match_response` |
| `bound` (CRBound) | β > 0, K > 0, H > 0, max(|u|,|v|) = K: Q ≤ 1/H + 832/√(HβK) | proved as stated, given `estimate` (C4.91) |
| `decay` (CRBound) | the same and a > 0, aH ≥ 1, a²HβK ≥ 1: Q ≤ 833a | proved as stated, given `saving` (C4.91) |
| `length_term` (CRRate) | G ≥ 16, β > 0, G⁵β ≤ 1, 1 ≤ 2G·Hβ, H > 0: 1/H ≤ 2/G⁴ | proved as stated (no recorded input) |
| `oscillation_term` (CRRate) | G ≥ 16, β > 0, 1 ≤ 2G·Hβ, 2G^14 ≤ K: 832/√(HβK) ≤ 1/G⁴ | proved as stated (no recorded input) |
| `rate` (CRRate) | G ≥ 16, β > 0, G⁵β ≤ 1, 2G^14 ≤ max(|u|,|v|): Q(steps G β, β, k) ≤ 3/G⁴ | proved as stated, given `steps_lower` (C4.92) and `bound` |
| `radius_gap` (CRRecord) | b ≥ 2, 100γ < c, 100 ≤ γi: 2(b^(γi))^14 ≤ b^(m/3), m = `splitIndex c i` | proved as stated, given `split_upper` (C4.80) |
| `high` (CRRecord) | the record's hypotheses (below) and k ∉ `box (radius b m + 1)`: Q(steps G β, β, k) ≤ 3·b^(−4γi), β = `level b i c`/N, G = b^(γi) | proved as stated, given `record_params` (C4.92), `mem_radius` (C4.87) |

Q = `continuousPower H β k` = 4·∫_(t ∈ Ico(1/2, 3/4)) ‖`pulse H β t k`‖² (Bochner integral, Lebesgue measure),
`pulse H β t k` = `Fejer.block H (β·slope k t)`/H, `block H x` = Σ_(a<H) e(ax), `slope k t` = u·2t + v·3t²,
e(x) = exp(2πix). This is the record's (1/|I|)∫_I|H^(−1)Σ_(h<H) e(hβ k·P′(t))|² dt with |I| = 1/4: the same
phase, the same 2π convention, H^(−1) inside the square, the factor four = 1/|I|, the half-open interval (a
null-set difference from [1/2, 3/4] in any case).

## (a) The averaging over the auxiliary shift (re-derived; exact checks 1 and 2)

- **Window.** `W N ξ` = `window ξ N (1/2) (1/4)` = Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉ (C4.76, C4.91), which is exactly
  {j : 1/2 ≤ (j+ξ)/N < 3/4}. For N = 4n, 0 ≤ ξ < 1: 2n − 1 < 2n − ξ ≤ 2n, so ⌈2n − ξ⌉ = 2n, and ⌈3n − ξ⌉ = 3n:
  the n integers 2n, …, 3n − 1. `indices` proves exactly this with `Int.ceil_eq_iff` and ξ ∈ [0,1). Exact
  enumeration (`exact_checks.out` §1): 4,640 rational shifts in [0,1) (denominators 2, 3, 7, 10, 97, and 0,
  10⁻⁹, 1 − 10⁻⁹), n = 1…40: Lean's ceiling form = direct membership = {2n, …, 3n−1} in every case.
- **The end x = 1.** At ξ = 1 the window is {2n−1, …, 3n−2} (n points, a DIFFERENT set: checked for n = 1…40);
  `shiftedMean` extends continuously to x = 1 but is no longer the sampled mean there. It does not matter:
  `transfer` uses `integral_mono_on_of_le_Ioo`, i.e. the pointwise bound only on the open (0, 1), and the
  hypothesis is asked only on [0, 1). Correct.
- **The identity.** t = (2n+j+x)/(4n), dt = dx/(4n): ∫₀¹ f((2n+j+x)/4n) dx = 4n∫ over [edge j, edge (j+1)], with
  edge j = (2n+j)/(4n); edge 0 = 1/2, edge n = 3/4; the n intervals abut (`sum_integral_adjacent_intervals`);
  dividing by n gives 4∫_(1/2)^(3/4) f, then Ico = Ioc = the interval integral (no atoms). Exact check
  (§2): 60 cases (five rational polynomials including the constant, n = 1…12), two independent exact routes
  (substitution with antiderivatives; expansion of L_n as a polynomial in x) both equal 4∫_(1/2)^(3/4) f in every
  case. Mutants: the factor four dropped fails 60/60; division by 4n in place of n fails 60/60; the x = 1 window
  used for all x fails 47/60 (equal: the 12 constant-f cases and 3/7 − 2t + 5t²/3 at n = 5, whose vertex 0.6 is
  the centre of [0.45, 0.75], a symmetry coincidence; `which_equal.out`); n + 1 points fails 48/60 (equal: the 12
  constant-f cases).
- **C4.91 as printed** (`compile-2026-12-31c/REPORT.md`, line 153, and the source): `estimate : 8 ≤ N → 0 < β →
  0 < K → 0 < H → 16 * (↑H * β * K) ≤ N → max |↑u| |↑v| = K → ∀ (ξ : ℝ), response H N ξ β u v ≤ 1/↑H + 832/√(↑H*β*K)`;
  `saving` the same with `0 < a → 1 ≤ a*↑H → 1 ≤ a^2*(↑H*β*K)`, conclusion 833a. Both hypotheses on N are
  non-strict; ξ is every real. With n > max(2, 4HβK): 4n > 8 and 4n > 16HβK, so both hold strictly. The "2" has
  room (n = 2 gives N′ = 8, still allowed); n is chosen after H, β, k are fixed and β does not depend on n.
- **Float controls on the real integrand** (`axis_control.out`, double precision): three axis modes with a closed
  form for Q, a mixed mode k = (−2, 1) with the stationary point t = 2/3 in I: ∫₀¹L_n = Q to ≤ 1.1·10⁻¹⁵ for the
  chosen n, for n = 137 and also for n = 2 (the identity needs no step condition; only C4.91 does). Resonant case
  H = 2, β = 1, k = (4, 0), n = 2: L₂(0) = 1 while ∫₀¹L₂ = Q = 1/2 (the sampled value at one shift is not the
  integral; averaging over the shift is what the proof uses).

## (b) `match_response` as used

`Translated.match_response H N ξ β k : Sampled.response H N ξ β k = HighLag.response H N ξ β k.1 k.2`, no
hypothesis (C4.92; `compile-2027-01-01/REPORT.md` line 66). Used once, in `pulse_transfer`, at N = 4n, ξ = x ∈
[0,1), the same H, β, k; the goal `Sampled.realAvg (4n) x (‖pulse H β · k‖²)` is `Sampled.response` by
definition (`change`). Conventions: `Sampled.response` averages ‖`Translate.pulse`‖² = ‖block H (β·slope k t)/H‖²
over `W`; `HighLag.response` averages ‖block H (speed β u v t)/H‖², `speed β u v t` = β(2ut + 3vt²) (C4.72) =
β·slope (u,v) t. Same window, same sample point (j+ξ)/N (C4.76), same normalisation, β real (positivity only in
`estimate`). Sound.

## (c) The rate, recomputed (exact check 3)

H = `steps G β` = ⌊G⁻¹/β⌋₊. `steps_lower` (C4.92, hypotheses G ≥ 16, β > 0, G⁵β ≤ 1): 1 ≤ 2G·Hβ, G³ ≤ H, H > 0.
(i) 1/H ≤ 2/G⁴ ⇔ G⁴ ≤ 2H ⇐ G⁴·Gβ = G⁵β ≤ 1 ≤ 2GHβ = 2H·Gβ (Gβ > 0): `length_term`, linear after multiplying by
Gβ. (ii) HβK ≥ Hβ·2G^14 = 2GHβ·G^13 ≥ G^13; (832G⁴)² = 832²·G⁸ ≤ G⁵·G⁸ = G^13 because 832² = 692,224 ≤ 16⁵ =
1,048,576 ≤ G⁵; so 832G⁴ ≤ √(HβK) and 832/√(HβK) ≤ 1/G⁴: `oscillation_term`. (iii) `rate`: `bound` with K :=
max(|u|,|v|) (`rfl`), K > 0 from K ≥ 2G^14 > 0, then 2/G⁴ + 1/G⁴ = 3/G⁴. Exact edges (`exact_checks.out` §3): G ∈
{16, 16 + 10⁻⁶, 33/2, 17, 1024}, y = G⁻¹/β ∈ {G⁴ (G⁵β = 1), G⁴ + 1 − 10⁻⁹, 2G⁴ − 10⁻⁹, 10G⁴ + 1/2}, K ∈ {2G^14,
⌈2G^14⌉}: every step holds; at G = 16, G⁵β = 1, K = 2G^14: H = 65,536, HβK = 2·16^13, the generic bound times G⁴
is 1.5745 ≤ 3. Thresholds: the proof's step 832² ≤ G⁵ needs G ≥ 14.7248; the inequality itself at K = 2G^14,
y = G⁴ still holds at G = 14.7 and fails at G = 12.

## (d) `radius_gap` and the boundary with the low box (exact check 4)

Goal after `rpow_mul_natCast`, 2 ≤ b, `rpow_add_one` and monotonicity in the exponent (b ≥ 1): 14γi + 1 ≤ m/3.
From `split_upper` (C4.80: ci < m + 1), c > 100γ and γi ≥ 100: m > ci − 1 ≥ 100γi − 1, and 100γi − 1 − 3(14γi + 1)
= 58γi − 4 ≥ 5,796 > 0. Exact edges: γi = 100 exactly (i = 50,001 and 10⁶), c = 100γ + 10⁻¹², ci an integer,
ci just below an integer, c at (1 − 100γ)/4 − 10⁻¹²: the inequality holds in all 16 cases, slack ≥ 1,932.33 in the
exponent. The certificate needs only γi ≥ 4/58: large room. The strict m > ci − 1 is what Lean uses.
**Boundary.** `mem_radius` (C4.87, as printed in `compile-2026-12-31b/REPORT.md` line 146): k ∈ box(radius b m + 1)
⇔ height k ≤ b^(m/3) (real). `high` assumes k ∉ that box, i.e. height k > b^(m/3) — exactly the record's
"K′ > b^(m/3)" and exactly the complement of C4.92's low box (`weighted`: k ∈ box(⌊b^(m/3)⌋ + 1)). Every k lies in
exactly one; exact check over b = 2…12, m = 0…18 at the heights around ⌊b^(m/3)⌋ (1,764 cases, perfect cubes
included: b = 8, m = 3: height 8 low, 9 high). Then K > b^(m/3) ≥ 2G^14 feeds `rate`. Sound.

## (e) What it is and is not

A bound for ONE continuous response Q(H, β, k), for every k outside the low box (no upper cutoff K ≤ D; `high`
needs no d ≤ b/10), at the record's β and H. It is not (6) as an identity (332), not the sum over k, not the
assembly of (5), and it changes nothing on a discrete grid (the sampled responses of C4.91/C4.92 keep their step
condition). It is about the trigonometric pulse only: nothing about the finite smoother or the record's
convolution, nothing about the identification of C4.94 (claim 333, open). Conjecture 4 is OPEN; nothing here
decides it.

## The nine questions

1. **Proved as stated**: yes, all 15 (table above), given the recorded statements listed under question 3.
2. **The record's object**: the same phase k·P′(t) = 2ut + 3vt², e(x) = exp(2πix), H^(−1) inside, 1/|I| = 4, I =
   [1/2, 3/4) half-open; the frequencies: the record's shell "K′ = |k|∞ > b^(m/3)" (strict, no upper end in the
   sentence) = `high`'s k ∉ box(⌊b^(m/3)⌋ + 1); m = ⌊ci⌋ = `splitIndex`; β = b^(i−m)/N = `level`/N (ℕ power, i − m
   ≥ 0 since c < 1); H = ⌊b^(−γi)/β⌋ = `steps`. Same object.
3. **Hypotheses.** `bound`: 0 < β, 0 < K, 0 < H, max |↑k.1| |↑k.2| = K. `decay`: those and 0 < a, 1 ≤ a·↑H, 1 ≤
   a²·(↑H·β·K). `rate`: 16 ≤ G, 0 < β, G⁵β ≤ 1, 2G^14 ≤ max |↑k.1| |↑k.2|. `high`: 2 ≤ b, 0 < c, 0 < γ, 100γ <
   min c (1−4c), ⌈100/γ⌉₊ ≤ i, i ≤ d, b^((1−c+6γ)d) ≤ N, k ∉ box(radius b (splitIndex c i) + 1). They hold together:
   e.g. b = 2, i = d = 50,001, γ = 100/50,001, c = 1/5 (100γ = 0.1999960 < 1/5 = min(c, 1−4c)), N =
   2^((1−c+6γ)d), k = (2^17,000, 0). The record's text gives each: §1 (b, c, γ, T, N, m, β), §3 (H, K′ > b^(m/3)).
   The Transfer's "b sufficiently large" and d ≤ b/10 are NOT needed by `high`. Recorded inputs used, with their
   hypotheses: `HighLag.estimate` (C4.91) in `bound` at N = 4n with 8 ≤ 4n, 16HβK ≤ 4n, every ξ ∈ [0,1);
   `HighLag.saving` (C4.91) in `decay`, the same plus a's three conditions; `Translated.match_response` (C4.92) in
   `pulse_transfer`, unconditional; `Translated.steps_lower` (C4.92) in `rate` (its first and third parts; H ≥ G³
   unused); `Translated.record_params` (C4.92) in `high` (fields `hg`, `hb`, `small`; `hn`, `wide` unused);
   `Parent.mem_radius` (C4.87) in `high`; `Saving.split_upper` (C4.80) in `radius_gap`. Definitions from C4.72
   (`wave`, `speed`), C4.74 (`Fejer.block`), C4.76 (`window`, `sample`), C4.78 (`box`, `height`), C4.80 (`level`,
   `splitIndex`), C4.87 (`radius`), C4.89 (`pulse`, `slope`), C4.90 (`realAvg`, `Sampled.response`), C4.91 (`W`,
   `HighLag.response`), C4.92 (`steps`). **What falls with each:** `estimate` → `bound`, `rate`, `high`; `saving`
   → `decay`; `match_response` → `pulse_transfer`, `bound`, `decay`, `rate`, `high`; `steps_lower` → `rate`,
   `high`; `record_params` or `mem_radius` → `high`; `split_upper` → `radius_gap`, `high`. Standing without any of
   them: `indices`, `exactly`, `continuous_shift`, `strip`, `average`, `transfer`, `auxiliary`, `length_term`,
   `oscillation_term` (these use only definitions and Mathlib).
4. **Constants** re-derived: 832 and 833 are C4.91's, carried unchanged (no factor lost in the averaging: the
   identity is exact); 3 = 2 + 1 from (i), (ii); 14 and the factor 2 in 2G^14 from (ii); 58γi − 4 in
   `radius_gap`. Mutants (A, from the assignment's list): **H = 1** — Q = 1 exactly; `bound` reads 1 ≤ 1 +
   832/√(βK) (true), `decay` has a ≥ 1 (true); in `rate` H ≥ G⁴ ≥ 65,536: stays true, no statement excludes or
   needs to exclude it (room, not a failure). **K = 0** — k = (0,0), Q = 1, the bound with Lean's x/0 = 0 reads
   1 ≤ 1/H: false for H ≥ 2, so 0 < K is necessary; k = (0,0) is in the low box, excluded from `high`: FAILS as it
   must. **n = 2** — allowed by 8 ≤ N′ but C4.91's step fails whenever HβK > 1/2; the identity itself still holds
   (float control); the resonant sample shows L₂(0) = 1 ≠ Q = 1/2: the mutant separates sample from integral, and
   `auxiliary` rightly ties n to HβK. **Factor four dropped** — the identity fails 60/60 (exact). **K just at
   b^(m/3)** — such k (b^(m/3) an integer) is in the low box and outside `high`; the rate would still hold there
   (2G^14 ≤ b^(m/3)): room. **G just below 16** — `rate` needs only G⁵ ≥ 832² (G ≥ 14.7248) in its proof; the
   inequality holds at G = 15.999 and 14.7, fails at G = 12 (K = 2G^14, y = G⁴): room, reported as room. Also K =
   2G^14/3 holds, 2G^14/4 fails at G = 16 (the K-threshold has a factor 3 of room).
5. **Rules of claim 329**, one by one: (i) no grid-size or nonresonance hypothesis in the final estimate — met
   (`bound`, `decay`: only β > 0, K > 0, H > 0, the height). (ii) no changed normalisation — met (H^(−1) inside, 4
   = 1/|I|). (iii) no extra factor growing in H or K — met (1/H + 832/√(HβK), C4.91's constants). (iv) β does not
   vary with the auxiliary mesh — met (n chosen after β; β appears only as given). (v) controls: H = 1 (check.py
   line 66), a resonant sample (lines 57–60), an axis mode with an exact integral (61–64), mixed signs with a
   stationary point ((−2, 1) at t = 2/3 ∈ I; (1, −1) has its vertex 1/3 outside I), wrong normalisation (line 65:
   `axis/4 − axis` is a trivial control, it cannot fail for a value of size 0.04), the endpoint x = 1 (line 18) —
   all present; all reproduced with my own code except the trivial one. Kill conditions: none occurred.
6. **check.py** (read, not run): 357 = 17 × 21 window cases and 17 endpoint controls — reproduced (my 4,640 cases
   include its denominators' role; same results at x = 1); 16 rate cases (G ∈ {16, 33/2, 100, 2^100}, four β) —
   reproduced in kind with my own edges (same conclusions; I did not recompute its exact 16 tuples); resonant
   values 1 and 1/2, axis closed form, H = 1 value 1, the six shift-average comparisons — reproduced with my own
   quadrature to ≤ 1.1·10⁻¹⁵ (its Simpson tolerance 10⁻⁷ is looser).
7. **Differences from the recorded text**: the route (the record bounds the small-derivative set by O(a) and
   changes variables; here C4.91's sampled bound is averaged over the shift) — different route, same object; the
   bound 3·b^(−4γi) against O(a + (1 + βK′)/(aβK′H)) = O(b^(−γi)) — **explicit constant**, and stronger; K′
   unbounded above, d ≤ b/10 not needed, b ≥ 2 — **wider**; none **narrower**; no **error**.
8. **The sentence the record may state** (below).
9. **Nothing should stop the recording.**

## The range

`high`'s hypotheses force γ < 1/500 (100γ < min(c, 1 − 4c) ≤ 1/5) and so i ≥ 50,001, but NOT b ≥ 500,010: `high`
has no d ≤ b/10, so its range begins at **b ≥ 2, i ≥ 50,001** (the assignment's expectation "b ≥ 500,010" is
wrong for `high`; it is right for statements carrying d ≤ b/10). Size at the smallest admissible point (γi = 100):
3·b^(−400) = 10^(−119.935) at b = 2, 10^(−2279.114) at b = 500,010, against the trivial bound 1 (Q ≤ 1 always). No
content at a reachable size of the record's parameters (i ≥ 50,001). Generic statements: `indices`, `exactly`,
`continuous_shift` for every n ∈ ℕ (n = 0 included); `strip` for n ≥ 1; `average`, `transfer` for n ≥ 1 and
continuous f; `auxiliary`, `pulse_transfer` for all H, β, K; `bound` below the trivial bound 1 exactly when
HβK > (832H/(H − 1))² (so H ≥ 2 and HβK > 692,224·(H/(H−1))²); `decay` below 1 only when a < 1/833, which forces
H ≥ 834 and HβK ≥ 833²; `length_term`, `oscillation_term`, `rate` for G ≥ 16 (3/G⁴ ≤ 3/65,536).

## The sentence the record may state

"In Lean (contributed by Lumen, pull request 330, compiled here unmodified, audited twice): for integers H ≥ 1 and
k = (u, v) with K = max(|u|, |v|) > 0 and real β > 0, the continuous response Q = 4∫_[1/2,3/4) |H^(−1)Σ_(h<H)
e(hβ(2ut + 3vt²))|² dt is at most 1/H + 832/√(HβK), and at most 833a when a > 0, aH ≥ 1, a²HβK ≥ 1, by averaging
C4.91 over the shift of an auxiliary grid of 4n points; at the parameters of C4.37 §1 (b ≥ 2, 100γ < min(c,
1 − 4c), ⌈100/γ⌉ ≤ i ≤ d, N ≥ b^((1−c+6γ)d)), with β = b^(i−m)/N and H = ⌊b^(−γi)/β⌋, Q ≤ 3·b^(−4γi) for every k
with |k|∞ > b^(m/3); given C4.80, C4.87, C4.91 and C4.92; one response only, not (6) as an identity, not the sum
over k, not (5); range i ≥ 50,001; nothing about conjecture 4." It must not state: display (6) or its assembly; a
bound on a discrete grid without C4.91's step condition; anything about the record's convolution or the
identification of C4.94; anything about conjecture 4 beyond "open".

## Compile comparison, controls, own rule breaches

Read at 12:06 UTC, after the verdicts: `compile-2027-01-01b/REPORT.md` did not yet exist; its logs did.
`logs/CRGrid.log` … `CRRecord.log`: exit 0 under warnings-as-errors, source sha256 prefixes 13dd28240bcc6f5c,
ee9c798378c56607, 0e524917aa8d4a2a, ce12937f1326d170, f83b7030795d0764 — equal to my hashes of the working copy.
`logs/Check330.log`: the three definitions and all 15 theorems print exactly as I read them above (hypotheses,
order, casts, `Set.Ico (1/2) (3/4)`, the `have β … have G …` in `high`, `3 * ↑b ^ (-4 * γ * ↑i)`); every one
depends only on `propext`, `Classical.choice`, `Quot.sound`; the cited `estimate`, `saving`, `match_response`,
`steps_lower`, `record_params`, `mem_radius`, `steps`, `pulse`, `W`, `HighLag.response`, `realAvg`, `height`,
`radius` print as I quoted them from the sources and the earlier reports. No difference.

Files in `pr330/A/`: `FIRST.md`; `exact_checks.py`, `exact_checks.out` (windows, identity, rate, radius_gap,
partition; exact rationals; "FAILURES: none"); `which_equal.py`, `which_equal.out` (the equal cases of two window
mutants); `axis_control.py`, `axis_control.out` (double precision). All run
on the M4 in this check's assigned folder there (busy count 0, 2 and 2 before the starts), outputs copied here;
nothing of mine is left running on the M4 or on ivory (every run ended inside its call).
**Own rule breach:** one first run of `exact_checks.py` on ivory (niced, 20-second cap, about a second, stopped by
its own size limit) was started with the load average at 4.08, above the 2.5 of `TOOLS/IVORY-RULES.md` rule 3 (I
read the load in the same command instead of before it); after that I ran everything on the M4. Not checked: the
Lean elaboration itself (not compiled by me); the proofs of C4.80, C4.87, C4.91, C4.92 (taken as printed).
