# CHECK-B: pull request 330, `continuous-response` (claim 329), referee B

Lean not compiled by me. Method B: `B/FIRST.md` (the record's continuous response, the shift identity, the rate
and gap arithmetic and the degenerate cases, derived from the recorded text and the recorded statements alone)
was written before any contributed proof, NOTES or script was read; then my own programs (`B/exact_b.py`,
`B/ctrl_b.py` on ivory, a second each; `B/quad_b.py`, `B/quad2_b.py` on the M4, under a minute each), outputs
`B/*.out`. The contributed `check.py` and `reproduce.sh` were read, not run. Conjecture 4 is OPEN and nothing here
bears on whether it is true.

## Verdict

**PROVED AS STATED**, given the recorded statements it uses (C4.91 `estimate`, `saving`; C4.92 `match_response`,
`steps_lower`, `record_params`; C4.87 `mem_radius`; C4.80 `split_upper`), exactly as their sources and the compile
logs print them. No error, no gap, no counterexample, no hypothesis that nothing satisfies, no difference between
a Lean statement and the recorded text that would make the record's sentence false.

| Theorem (module) | Verdict |
|---|---|
| `indices`, `exactly`, `continuous_shift` (`CRGrid`) | confirmed: own derivation (FIRST §2) and 2,220 + 357 exact window cases |
| `strip`, `average`, `transfer` (`CRAverage`) | confirmed: own derivation; 200 exact polynomial cases; 3 numerical cases on the true integrand to 3·10^(−15) |
| `auxiliary`, `pulse_transfer` (`CRBound`) | confirmed: n > max(2, 4HβK) meets C4.91's hypotheses; glue checked below |
| `bound`, `decay` (`CRBound`) | confirmed given C4.91 and `match_response`; 419 + 4 numerical cases, no violation |
| `length_term`, `oscillation_term`, `rate` (`CRRate`) | confirmed: own arithmetic (FIRST §3), 249 exact rational cases, given `steps_lower` |
| `radius_gap`, `high` (`CRRecord`) | confirmed: own arithmetic, exact edge cases, given `record_params`, `mem_radius`, `split_upper` |

Definitions (3, my count agrees with the notes and the compile log): `shiftedMean`, `edge`, `continuousPower`.
Theorems: 15 (my count agrees). The assignment lists `edge` among the declarations of `CRAverage`; it is a
definition, not a theorem.

## 1. Proved as stated? (question 1, and point (a))

**My shift identity against the Lean.** FIRST §2: for N′ = 4n and 0 ≤ x < 1 the window Ico ⌈2n − x⌉ ⌈3n − x⌉ is
{2n, …, 3n − 1}; L_n(x) = n^(−1)Σ_(j=2n)^(3n−1) f((j + x)/4n); ∫₀¹L_n = 4∫_(1/2)^(3/4) f by s = (j + x)/4n on n
abutting intervals; a bound on [0, 1) passes to the integral. The Lean matches each step:
- `indices`: `W (4n) ξ = Ico (2n) (3n)` for ξ ∈ [0, 1), any n (n = 0: both empty). My program: 2,220 cases
  (n = 1…60, 37 exact shifts incl. 0 and 1 − 10^(−9)) against brute-force membership, 0 mismatches.
- `exactly`: `realAvg (4n) ξ f = shiftedMean n f ξ`, where `shiftedMean n f x = Σ_(j<n) f((2n + j + x)/4n)/n` is my
  L_n after the reindexing j ↦ j − 2n (the card n is the divisor; n = 0 gives 0 = 0).
- At x = 1 (FIRST §2): the actual window is {2n − 1, …, 3n − 2} (17/17 and my 4 sizes), whose point set equals
  that at x = 0, while `shiftedMean n f 1` is the continuous extension with points (2n + 1 … 3n)/4n, a different
  set. Neither matters: `transfer` uses `integral_mono_on_of_le_Ioo`, the open interval only. Sound.
- `strip`: ∫₀¹ f((2n + j + x)/4n) dx = 4n·∫_(edge j)^(edge (j+1)) f, edge n j = (2n + j)/4n: my substitution.
- `average` (n > 0, f continuous): (1/n)·Σ_j 4n·∫(adjacent) = 4∫_(1/2)^(3/4) f; edge n 0 = 1/2, edge n n = 3/4; the
  set integral over Ico equals the interval integral (endpoints null). Exact check: 200 random rational
  polynomials of degree ≤ 8, n ∈ {1, 2, 3, 7, 12}: identity exact in all; on the true integrand (H, β, k) =
  (8, 3.7, (−2, 1)), (5, 20, (−9, 5)), (16, 1, (1, 1)): agreement to 1.7·10^(−16), 2.9·10^(−15), 1.1·10^(−16).
- `transfer`: C for every x ∈ [0, 1) ⇒ 4∫f ≤ C. Integrability from `continuous_shift`. Sound.

**`auxiliary` against C4.91's hypotheses as printed** (`8 ≤ N`, `0 < β`, `0 < K`, `0 < H`, `16*(H*β*K) ≤ N`,
`max |u| |v| = K`, `∀ ξ`): n natural with n > max(2, 4HβK) gives 4n > 8 and 4n > 16HβK, strictly (C4.91 needs ≤:
room). Any n ≥ max(2, 4HβK) would do. No hypothesis on H, β, K in `auxiliary` itself; n is chosen AFTER H, β, K.

## 2. The glue with C4.91 and C4.92 (question 2, point (b))

- `continuousPower H β k = 4∫_(Ico 1/2 3/4) ‖pulse H β t k‖²`, `pulse H β t k = block H (β·slope k t)/H`,
  `slope k t = k₁(2t) + k₂(3t²)`, `block H x = Σ_(a<H) e(ax)`: exactly Q of the claim and of display (6)
  (1/|I| = 4 with Lebesgue measure; e(x) = exp(2πix) from C4.72). Same pulse, same speed β(2ut + 3vt²), same
  window [1/2, 3/4) half-open, same normalisation (mean over the window; H^(−1) inside the modulus).
- `pulse_transfer`: `Sampled.response H (4n) x β k` is by definition `realAvg (4n) x (‖pulse‖²)`; `match_response`
  (C4.92, printed: `Sampled.response H N ξ β k = HighLag.response H N ξ β k.1 k.2`) is used left to right, so
  C4.91's bound at (k.1, k.2) and the real shift x applies; β is the SAME β in the integral and in the sample
  (claim rule "β does not vary with the auxiliary mesh": met). C4.91's "every real ξ" is used only on [0, 1).
- `bound`, `decay`: `estimate`, `saving` with the same hk `max |(k.1:ℝ)| |(k.2:ℝ)| = K`, the same H, β, K, a.
- `rate`: H = `steps G β` = ⌊G^(−1)/β⌋₊ (C4.92), `steps_lower` gives 1 ≤ 2G(Hβ) and 0 < H; hk is `rfl`.
- `high`: β := `level b i c / N` = b^(i−m)/N (natural subtraction in the exponent, m = ⌊ci⌋₊ ≤ i since c ≤ 1),
  G := b^(γi) (rpow); `record_params` gives `Params G (level) N (cutoff)`, whose fields hg, hb, small are G ≥ 16,
  0 < R/N, G⁵·(R/N) ≤ 1: literally the hypotheses of `rate` with β = R/N. `mem_radius` turns
  k ∉ box(radius b m + 1) into b^(m/3) < |k|∞ (strict), the record's "K′ > b^(m/3)".

## 3. Hypotheses (question 3)

As the compile log prints them (`logs/Check330.log`):
- `bound`: `0 < β → 0 < K → 0 < H → max |↑k.1| |↑k.2| = K → continuousPower H β k ≤ 1/↑H + 832/√(↑H*β*K)`.
- `decay`: the same and `0 < a → 1 ≤ a*↑H → 1 ≤ a^2*(↑H*β*K) → … ≤ 833*a`.
- `rate`: `16 ≤ G → 0 < β → G^5*β ≤ 1 → 2*G^14 ≤ max |↑k.1| |↑k.2| → continuousPower (steps G β) β k ≤ 3/G^4`.
- `high`: `2 ≤ b → 0 < c → 0 < γ → 100*γ < min c (1-4*c) → ⌈100/γ⌉₊ ≤ i → i ≤ d → ↑b^((1-c+6*γ)*↑d) ≤ N →
  k ∉ box (radius b (splitIndex c i) + 1) → continuousPower (steps G β) β k ≤ 3*↑b^(-4*γ*↑i)` with β, G as above.

They hold together: b = 2, γ = 1/501, c = 1/5 (100γ = 0.19960 < 1/5 = min(1/5, 1/5)), i = d = 50,100 (γi = 100),
N = 2^((4/5 + 6/501)·50,100), any k with |k|∞ > 2^(3333 1/3) (m = 10,000). Record's sentences: §1 ("Fix 0 < c < 1/4
and γ > 0 such that 100γ < min(c, 1 − 4c)", "T ≤ d", "N ≥ b^((1−c+6γ)d)", "T = ⌈100/γ⌉", the step T ≤ i ≤ d, m, r,
R_*, β), §3 ("H = ⌊b^(−γi)/β⌋", "For K′ = |k|∞ > b^(m/3)"). d ≤ b/10 is NOT needed (the notes say so: true).

**The range.** `high` carries the record's hypotheses without d ≤ b/10: from b ≥ 2 and i ≥ 50,001 (γ < 1/500 from
100γ < min(c, 1 − 4c) ≤ 1/5, so i ≥ ⌈100/γ⌉ > 50,000). At the smallest point (b = 2, γi = 100) the bound is
3·2^(−400) ≈ 1.16·10^(−120) against the trivial bound 1 (Q ≤ 1 always): a statement with content at that point,
but at parameters (N ≈ 2^40,680, i ≥ 50,001) beyond any computation. Generic lemmas: `indices`, `exactly`,
`continuous_shift` for every n; `strip`, `average`, `transfer` for n ≥ 1; `auxiliary`, `pulse_transfer` for all
H, β, K; `bound` for H ≥ 1, β > 0, K > 0, below the trivial bound only when HβK > (832H/(H − 1))² (≥ 692,224·4 at
H = 2; never at H = 1); `decay` below 1 only for a < 1/833; `length_term`, `oscillation_term`, `rate` for G ≥ 16
(arithmetic true from G ≥ 14.7248, below: room), `rate`'s bound 3/G⁴ ≤ 4.6·10^(−5); `radius_gap` for b ≥ 2,
100γ < c, γi ≥ 100.

## 4. Constants re-derived and mutants (question 4, points (c), (d))

**Rate** (FIRST §3, `exact_b.out` (3)): 2GHβ ≥ 1 ⇒ 1/H ≤ 2Gβ ≤ 2G^(−4) (using G⁵β ≤ 1); HβK ≥ 2G^14·Hβ ≥ G^13 ≥
(832G⁴)² iff G⁵ ≥ 832² = 692,224 ≤ 16⁵ = 1,048,576; so Q ≤ 2G^(−4) + G^(−4) = 3G^(−4). 249 exact rational cases
(G ∈ {16, 33/2, 17, 20, 64, 1000}, β at G⁵β = 1 and on both sides of floor transitions of H, K ∈ {⌈2G^14⌉, +1,
10G^14}): 0 failures. The smallest K the bound itself needs (worst case 1/H = 2G^(−4), Hβ = 1/(2G)) is
2·832²·G⁹ = 1,384,448·G⁹; 2G^14 exceeds it once G⁵ ≥ 692,224.
**Gap** (`exact_b.out` (4)): 2G^14 ≤ b^(m/3) ⟸ 1 + 14γi ≤ m/3 (b ≥ 2), and m > ci − 1 > 100γi − 1 ≥ 3 + 42γi when
γi ≥ 2/29. Edge cases (γi = 100, c just above 100γ, c near (1 − 100γ)/4, ci just below an integer, b ∈ {2, 3, 10,
500,010}): 0 failures, smallest slack m/3 − 14γi = 1933.28 (1 needed). At b = 2, γi = 100, m = 10,000: log₂ of
b^(m/3), 2G^14, 2·832²G⁹ = 3333.3, 1401, 920.4. The Lean proof of `radius_gap` is this argument (2 ≤ b,
`split_upper`: ci < m + 1, 100γi ≤ ci).
**Boundary** (`exact_b.out` (5)): k ∈ box(⌊b^(m/3)⌋ + 1) iff |k|∞ ≤ b^(m/3), exact via cubes, 405 cases (b ∈
{2, 3, 5, 7, 10}, m = 1…12, heights around the radius, exact cubes included): 0 disagreements; every k is in
exactly one of C4.92's low box and `high`'s set.

**Mutants** (all of the assignment, B):
- H = 1: Q = 1 exactly (numerically 1 to 10^(−13) in 60 cases); `bound` reads 1 ≤ 1 + 832/√(βK): TRUE, `decay`
  needs a ≥ 1: TRUE. Nothing excludes H = 1 and nothing needs to; at the record's scales H ≥ G³. Room, not a pass.
- K = 0: Q = 1 while Lean's bound reads 1/H (832/√0 = 0): FAILS for H = 2, 5, 16 (1 > 0.5, 0.2, 0.0625). The
  hypothesis 0 < K is needed and present; in `rate`/`high` it follows from K ≥ 2G^14.
- n = 2: C4.91's step condition 16HβK ≤ 8 fails in all three of my cases (947.2, 14,400, 256); the contributed
  resonant case (H = 2, β = 1, k = (4, 0)) gives the sample mean 1 at x = 0 against Q = 1/2 exactly (`ctrl_b.out`):
  FAILS as it must; the choice of n is needed in kind.
- Factor four dropped: exact polynomial identity fails in every nonzero case (0 of 200 hold), numerically Q/4
  against ∫₀¹L_n: FAILS.
- K just at b^(m/3) (3 | m): such k is in the LOW box (`mem_radius`), so `high` says nothing of it; the arithmetic
  2G^14 ≤ b^(m/3) = K would still give 3G^(−4): the strict inequality is ROOM, not a pass.
- G just below 16 (15.999, β = G^(−5), K = ⌈2G^14⌉): every inequality still holds: ROOM (only `Params.hg` and the
  hypothesis 16 ≤ G are violated; the oscillation step needs G ≥ 14.7248, fails at G = 14 in the worst case).
- Own: N′ = 4n + 1: window sizes vary with x ({n, n + 1}); ∫₀¹(sample mean) = 259/676 ≠ 19/48 = 4∫t² (n = 3):
  FAILS, so the multiple of four is needed for the exact identity.

## 5. Numerical values of Q (question 1; small cases, shape and normalisation only)

`quad_b.out`: Q by composite 10-point Gauss–Legendre on the closed-form Fejér square (P and 2P panels, ≥ 80 nodes
per feature) and independently by the lag form with closed-form cosine integrals for v = 0: 419 cases, H ∈ {1, 2,
3, 5, 8, 16, 32}, β ∈ {0.01, 0.1, 1, 3.7, 20}, k ∈ {(±1, 0), (0, 1), (−2, 1), (−3, 2), (−9, 5), (5, −3), (3, −2),
(1, 1), (7, −1), (−20, 11), (40, 0)} (interior stationary points t = 2/3, 0.6, 5/9, 20/33; endpoint t = 1/2 for
(−3, 2), (3, −2)). Error estimate (P vs 2P) ≤ 5.1·10^(−13), methods agree to 4.0·10^(−13). No violation of `bound`
or of `decay` (a = max(1/H, (HβK)^(−1/2))). Largest implied constant (Q − 1/H)·√(HβK) = 3.31 (H = 32, β = 20,
(−9, 5)) against 832. `quad2_b.out`: four cases where the bound is below 1 (β = 10⁶, H ∈ {2, 3}; (−2, 1), (−9, 5),
(5, −3), all stationary inside): Q = 0.500211, 0.500258, 0.333273, 0.499730 against 0.916, 0.696, 0.673, 0.763
(error ≤ 4·10^(−13)); for (−2, 1) stationary phase predicts 1/2 + 2·(6β)^(−1/2)·cos(−5π/12) = 0.500211: agrees.
These are double precision, not 50 digits; the smallest margin (0.34) exceeds the stated error by 10^11. They test
the statement's shape and the normalisation (factor four, H^(−1), window) only; nothing at the record's sizes.

## 6. The rules of claim 329 (question 5)

- Transfer C4.91 by integrating over shifts of an auxiliary grid, β > 0 real and H ≥ 1 fixed: met.
- Target 4∫|pulse|² ≤ 1/H + 832/√(HβK) and 833a under C4.91's conditions on a: met (`bound`, `decay`, same a
  conditions aH ≥ 1, a²HβK ≥ 1).
- Kill: a grid-size or nonresonance hypothesis in the final estimate: none (met). A changed normalisation: none
  (4∫ over [1/2, 3/4) = (1/|I|)∫_I, the record's (6)). An extra factor growing in H or K: none (832, 833, 3).
  β varying with the auxiliary mesh: no (n chosen after β; the same β on both sides). All met.
- Controls asked (H = 1, a resonant sample, an axis mode with exact integral, mixed signs with a stationary point,
  wrong normalisation or endpoint): done with my own code (above and `ctrl_b.out`); all behave as stated.
- "No claim on the spatial integral": respected (nothing of the z-integral of (6)).

## 7. The contributed controls (question 6)

Reproduced with my own code: the 357 window cases and 17 endpoint changes (357/357, 17/17); the resonant example
(sample 1 at x = 0, Q = 1/2: exact, by sin(12π) = sin(8π) = 0); the axis mode H = 2, β = 3/8, k = (1, 0): Q =
0.037478668213559 by my closed form (the same formula as the notes'), and Q/4 differs by 0.028; H = 1 gives 1; the
16 rate cases are covered by my 249 (not the same points); the six Simpson shift-average comparisons replaced by my
three exact-integrand comparisons (to 3·10^(−15)) and 423 quadrature cases, not digit for digit. `check.py`
computes only (Fractions, cmath); `reproduce.sh` writes under `mktemp -d`, pins Mathlib by hash, offers
`lake exe cache get` under GET_CACHE: nothing out of place for a mathematical contribution. Lean scan (the brief's
rule 5 list) over the five files: no hit.

## 8. Differences from the recorded text (question 7, point (e))

- Route: the record's sixth paragraph removes a set of length O(a) and changes variables; here C4.91's sampled
  bound is averaged over the shift of an auxiliary grid N′ = 4n. Different route, same object (Q_k of (6)).
- Explicit constant: 1/H + 832/√(HβK), 833a, 3·b^(−4γi) in place of O(a + (1 + βK′)/(aβK′H)) = O(b^(−γi)).
- Stronger: exponent 4γi where the record needs γi; explicit range b ≥ 2 (i ≥ 50,001) in place of "b sufficiently
  large"; `decay` needs aH ≥ 1 where the record's shape needs a²H ≳ 1.
- Wider: every K′ > b^(m/3) with no upper cutoff D; no d ≤ b/10; the step condition of C4.91 is gone (n free).
- Narrower: none found. Not error anywhere.
- What it is: a bound for ONE continuous response Q_k, every k above the radius. What it is not: not the high-mode
  sum (no Σ|F̂|² weight), not display (6) as an identity of integrals (332), not the spatial integral, not the
  assembly of (5) or (1); it changes nothing on a prescribed discrete grid; the finite smoother is not identified
  with the record's convolution (claim 333 open); nothing about counting heads or conjecture 4.

## 9. Recorded statements used, and what falls without each

- C4.91 `estimate` (hypotheses as printed, at N = 4n, ξ = x ∈ [0, 1), u, v = k.1, k.2): without it `bound`, `rate`,
  `high` fall. `saving`: without it `decay` falls (nothing else uses `decay`).
- C4.92 `match_response` (all H, N, ξ, β, k): without it `pulse_transfer` and `bound`, `decay`, `rate`, `high`.
  `steps_lower` (G ≥ 16, β > 0, G⁵β ≤ 1; first and third conclusions): without it `rate`, `high`. `record_params`
  (the record's hypotheses without d ≤ b/10; fields hg, hb, small): without it `high`. `steps`: definition.
- C4.87 `mem_radius` (b, m = splitIndex c i, k): without it `high` only; `radius` definition.
- C4.80 `split_upper` (ci < ⌊ci⌋₊ + 1): without it `radius_gap`, `high`; `level`, `splitIndex` definitions.
- Definitions only: C4.72 `wave`, `speed`; C4.74 `block`; C4.76 `window`, `sample` (C4.91's `W`); C4.78 (shell
  energy) `box`, `height`; C4.89 `pulse`, `slope`; C4.90 `realAvg`, `response`.
- Standing with no recorded theorem: `indices`, `exactly`, `continuous_shift`, `strip`, `average`, `transfer`,
  `auxiliary`, `length_term`, `oscillation_term` (Mathlib and definitions only).
Doubts about earlier links: none.

## 10. Comparison with the compile

`compile-2027-01-01b/REPORT.md` did not exist when this report was written; `logs/Check330.log` (exit 0) did and
was read after my computations: the 3 definitions and 15 theorems print exactly as I read them from the sources
(hypotheses, normalisation, `let` of β and G in `high`), all on propext, Classical.choice, Quot.sound; the cited
`estimate`, `saving`, `match_response`, `steps_lower`, `record_params`, `mem_radius`, `radius`, `steps`, `pulse`,
`W`, `realAvg`, `HighLag.response`, `height` print as in the compile reports of C4.91, C4.92 and C4.87. The
sha256 of `CRAverage.lean`, `CRBound.lean` in the logs equal those of the working copy.

## 11. What the record may state (question 8)

"In Lean (contributed, compiled here unmodified, audited twice), given C4.91 and C4.92 (and C4.80, C4.87): for
integers H ≥ 1, k = (u, v) with K = max(|u|, |v|) > 0 and real β > 0, the continuous response
Q = 4∫_[1/2,3/4) |H^(−1)Σ_(h<H) e(hβ(2ut + 3vt²))|² dt satisfies Q ≤ 1/H + 832/√(HβK), and Q ≤ 833a when a > 0,
aH ≥ 1, a²HβK ≥ 1 (C4.91's sampled bound averaged over the shift of an auxiliary grid of 4n points, with no step
condition); under the record's hypotheses without d ≤ b/10, with m = ⌊ci⌋, β = b^(i−m)/N, H = ⌊b^(−γi)/β⌋,
Q ≤ 3·b^(−4γi) for every k with |k|∞ > b^(m/3) (range from b ≥ 2 and i ≥ 50,001). One response per frequency;
not the high-mode sum, not (6) as an identity, not (5) or (1); the finite smoother is not the record's
convolution; nothing about conjecture 4."
Must not state: the sixth paragraph's SUM or display (6) in Lean on the strength of this entry alone; (5); (1);
a bound on a prescribed discrete grid; anything on conjecture 4 beyond "open".

## 12. Anything that should stop the recording (question 9)

Nothing. Rule breaches of my own: none (the numerical work is double precision with a stated error, not 50 digits;
said in §5).
