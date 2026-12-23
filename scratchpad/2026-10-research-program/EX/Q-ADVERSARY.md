# Q5: an adversarial numerical test of H1 at small bases

Written 2026-12-23 (times from `date -u`; final edit at TIME_FINAL UTC) by an agent of this program, alone. Code, data
commands and raw outputs: `EX/q5/`. All computation ran on the M4 (`~/claude/exq-q5/`, nice 19). Labels: **[comp]**
verified by computation (script, command, output named), **[read]** read in the named file, **[J]** my judgement.
Nothing here is a theorem.

## Verdict (five lines)

1. **No resonance at the level measured**, by the rule fixed before the main runs (`EX/q5/DECISION-RULE.md`, 14:46 UTC):
   in every cell the optimum found on the real roots is within 0.92–1.00 of the larger of the uniform model b^(−|S|/2)
   and the two noise controls; rules R1 (growth with |S| at b = 29) and R2 (growth with b) both fail; no secondary flag
   fires [comp].
2. The test has resolving power only where the model value stands above the overfitting floor: |S| = 1, 2 at b = 29,
   37, 53 (and |S| = 3 with cube-only factors at b = 29). There the optimum over ALL bounded single-digit factors at all
   other positions exceeds the plain average (factors ≡ 1) by no more than it does on data in which the flat digits were
   decoupled from the rest (C2): per configuration, the real-minus-C2 value from the same f ≡ 1 start is at most 2.0·10⁻⁴
   absolute (≤ 1.9 % relative, the largest in the cube-only |S| = 3 cell at b = 29) [comp].
3. |S| = 3, 4 at b ≥ 29 and everything at b = 13, 17 sit at the overfitting floor (b = 13: A_b has 36 roots, every
   optimum is 1.000; b = 17: 483 roots, optima 0.6–0.8) and say nothing about H1 beyond "no excess above the floor".
4. Fixed test added after the rule (coordinator's request): Q_full of `EX/Q-ROUTES.md` Prop. T3 has EMPTY support at
   every base tested (no root of A_b has distinct exterior digits AND all middle digits among the unused labels; exact
   at b = 13, 17, 29), so Q_full = 0 there; its relaxations sit at the noise floor [comp].
5. Exhaustive: A_b at b = 13, 17, 29 (36; 483; 5,939,393 roots). Sampled: 6·10⁶ roots of A_b at b = 37 and 53. The
   maximisation is heuristic (alternating, 3 restarts × 4 (S, c) configurations per cell), so "optimum" means the best
   value found, never a certified maximum.

## Setup (what was computed, exactly)

Definitions as in `EX/CONFIGURATION.md` and `EX/CONDITIONAL.md` §0 (reused, not re-derived) [read]. b an admissible
prime, L = ⌈b/5⌉, I_b = the L-digit n with len(n²) + len(n³) = b (an interval; both lengths are constant on it,
asserted for every root generated), A_b = {n ∈ I_b : n²(n + 1) ≡ b(b − 1)/2 mod (b − 1)}. Digit positions: the len₂
square digits and the len₃ cube digits (b positions in all). Middle = cube positions L + i, 0 ≤ i < L. Flat positions:
L + i with .01L ≤ i < .99L, which at these sizes means 1 ≤ i ≤ L − 1. Exterior = every square position and every cube
position outside [L, 2L).

Admissible primes ≤ 31 are 5, 13, 17, 29 (7, 19, 23 are 3 mod 4; 11, 31 are 1 mod 5). b = 5 has L = 1 and no flat
index. Sampled bases: 37 (L = 8) and 53 (L = 11), the next admissible primes with a band.

Data (`EX/q5/gen.c`) [comp]:
- b = 13: A_b exhaustive, 36 roots (|I_b| = 212). b = 17: 483 roots (|I_b| = 7,720).
- b = 29: A_b exhaustive, 5,939,393 roots (|I_b| = 83,151,498; both counts equal EX-A's).
- b = 37, 53: 6,000,000 roots uniform with replacement from A_b (uniform on I_b, rejection on the residue).

Objective, for a flat set S (|S| = k) and units c_i:
V = |mean_n ∏_(i∈S) e(c_i·d_(L+i)(n³)²/b) · ∏_(j free) f_j(digit_j(n))|, |f_j| ≤ 1.
Alternating maximisation (`EX/q5/opt.c`): given the others, the optimal f_j is conj(T_j(d))/|T_j(d)|, T_j(d) the sum
over roots with digit_j = d of the product of the other factors; the value after the update is Σ_d |T_j(d)|/M, so V
never decreases. One sweep updates each free position once; stop after a sweep gaining < 10⁻⁶ relative, or 40 sweeps.
The final V is recomputed in double precision from the factors.

Per (b, k): four (S, c) configurations, fixed by seed: (0) a centred block of k consecutive flat indices, all c = 1;
(1) the same block, random units; (2) a random set (k = 1: the low edge i = 1), random units; (3) a set containing both
edges i = 1 and i = L − 1 (k = 1: the high edge), random units. Three restarts each: one from f ≡ 1, two from independent
uniform random phases. Restrictions: **all** (every non-S position free), **cube** (only cube positions free), **ext**
(only exterior positions free); non-free positions carry 1.

Controls (same configurations, restarts, sweep budget): **C1** = i.i.d. uniform digits at all b positions, same M;
**C2** = the real roots with the k flat columns permuted jointly across roots (one permutation per configuration). C2
keeps the law of the flat digits and of all the other digits and kills every dependence between them, so what the
optimiser gains on C2 is overfitting; from f ≡ 1 its starting value equals the real one exactly.

Decision rule (fixed before the main runs; full text `EX/q5/DECISION-RULE.md`): Q, C1, C2 = maxima over the cell's
runs; M0 = b^(−k/2); E = Q / max(M0, C1, C2). R1: at b = 29, E(4) > 1.25 and E strictly increasing over k = 1..4 with
every step ≥ 1.10. R2: for some (k, restriction) at ≥ 3 bases, E > 1.25 at the largest and increasing in b with every
step ≥ 1.10. Resonance iff R1 or R2. Flags: E > 1.5; C2 > 1.5·max(M0, C1). Informative iff M0 ≥ max(C1, C2)/2.

## The table

TABLE_MAIN

Rule application (`python3 summarize.py main*.out`, output in `EX/q5/summary.txt`) [comp]:

RULE_LINES

No E > 1.5 flag and no C2-marginal flag. **Verdict: no resonance at the level measured.**

## What the informative cells show

- **The optimum is the plain average.** In every informative cell the best run is the one started from f ≡ 1, and it
  moves little: at b = 29, |S| = 1 the plain values (factors ≡ 1, four configurations) are 0.1851–0.1860 against the
  Gauss-sum model 0.1857 (sampling scale M^(−1/2) = 4.1·10⁻⁴), and the optimiser adds 10⁻⁵–10⁻⁴. The same climb happens on C2: per configuration, real/C2 from
  f ≡ 1 is at most 1.0002 (|S| = 1), 1.0037 (|S| = 2) at b = 29; 1.0001 and 1.0070 at b = 37; B53_LINE [comp,
  `summarize.py` supplement].
- **Description of a maximiser** (`EX/q5/analyze.c` on `best_b29_k2_a.txt`, |S| = 2, S = {1, 5}, all positions free)
  [comp]: every free factor has 1 − |mean_d f_j(d)| ≤ 0.003, i.e. is constant to within 0.3 %, except the square's
  units digit (0.966, a meaningless value: that digit takes only the (b + 1)/2 square residues, so f there is
  unconstrained on the other labels); removing any single free factor changes V by at most 1.3·10⁻⁴ of 3.55·10⁻². No
  position, block or edge carries a correlation with the quadratic phases. Edge configurations (S ∋ 1 or L − 1) give the
  largest real-minus-C2 gains, but these are of the size of the sampling noise (10⁻⁴).
- **The floor cells** (|S| = 3, 4 at b = 29, |S| = 3 at 37 (and 53 where run)): the best value comes from a random
  start and equals the C1/C2 level within 0.92–1.00; the maximiser at b = 29, |S| = 4 has every free factor moderately
  non-constant (1 − |mean| = 0.02–0.42) and each contributes a drop of 0.6–6·10⁻³: the spread-out signature of fitting
  noise, identical in shape on C1 [comp].
- The overfitting floor is about 1.2·√(b²/M) for all-free factors (b = 29: 0.0146 against √(841/5.94·10⁶) = 0.0119),
  lower with fewer free positions (cube-only 0.0105). With |A_b| ≈ 6·10⁶ it hides every model value below about 10⁻²:
  |S| ≥ 3 at b = 29 is below it (cube-only |S| = 3 is just inside the "informative" definition and shows E = 1.00).

## Addition after the rule was fixed: the fixed statistic Q_full (`EX/Q-ROUTES.md` Prop. T3)

Requested by the coordinator after the decision rule was fixed; it is not part of the rule. Definition as read in
`EX/Q-ROUTES.md` lines 103–110 [read]: Q_full(c) = E_(n∈A_b)[1_(X_D)·∏_(i<L) 1_D(z_i)·e(c z_i²/b)], X = the b − L
exterior digits pairwise distinct, D = D(n) the L unused labels, z_i the middle cube digits (all L of them, i = 0..L−1);
summed over D it is the average over roots in X ∩ Y (Y = every z_i ∈ D(n)). Computed by `EX/q5/qfull.c`, output
`EX/q5/qfull.out` [comp], every c, with two relaxations: U = unmasked full middle (all roots), and Y′ = middle digits
avoid every exterior digit (exterior not required distinct; D(n) = complement of the exterior's digit set). Model for a
masked conditional average: |mean over the event of ρ_c(n)^L|, ρ_c(n) = mean_(a∈D(n)) e(ca²/b). Noise = (event size)^(−1/2).

| b | roots M | \|X\| | \|Y′\| | \|X ∩ Y\| | Q_full | U: max_c (model b^(−L/2); noise M^(−1/2)) | Y′-cond: max_c (noise \|Y′\|^(−1/2); model max_c) |
|---|---|---|---|---|---|---|---|
| 13 | 36 (all A_b) | 0 | 4 | 0 | 0 exactly | 2.6e−1 (2.1e−2; 1.7e−1) | 7.3e−1 (5.0e−1; 1.1e−1) |
| 17 | 483 (all) | 1 | 25 | 0 | 0 exactly | 5.9e−2 (3.5e−3; 4.6e−2) | 3.2e−1 (2.0e−1; 2.1e−2) |
| 29 | 5,939,393 (all) | 22 | 59,793 | 0 | 0 exactly | 7.8e−4 (4.1e−5; 4.1e−4) | 6.6e−3 (4.1e−3; 2.5e−4) |
| 37 | 6·10⁶ sampled | 1 | 14,808 | 0 | 0 in sample | 6.4e−4 (5.3e−7; 4.1e−4) | 1.2e−2 (8.2e−3; 1.7e−5) |
| 53 | 6·10⁶ sampled | 0 | 1,394 | 0 | 0 in sample | 7.8e−4 (3.3e−10; 4.1e−4) | 6.0e−2 (2.7e−2; 3.1e−6) |

Reading [J]: Q_full cannot be tested at these sizes: its event X ∩ Y has probability about Pr(X)·(L/b)^L (b = 29:
22/5.9·10⁶ · (6/29)⁶ ≈ 3·10⁻¹⁰), so no exhaustive base and no feasible sample contains a single root; a test needs a
sampler conditioned on X ∩ Y, which this assignment did not build. The relaxations are at the noise floor: the maxima
over c of U and of the Y′-conditional average are 1.5–2.2 times the per-c noise scale, which is the expected maximum of
(b − 1)/2 independent complex Gaussians (U and −c give the same modulus), so no c stands out; U at b = 29 reproduces EX-A's
7.8·10⁻⁴ [comp; read `EX/CONFIGURATION.md` §3]. Nothing here bears on the e^(−(1+δ)L) rate of T3.

## Validation

- Brute force at the smallest base [comp]: `validate.py` enumerates every L-digit n with Python big integers, applies
  the band and residue conditions itself, reads digit positions straight from n² and n³ and evaluates the product of the
  dumped factors. Against `opt` at b = 13 (I_b, 212 roots, three restrictions × |S| = 1, 2, unsaturated values 0.45–0.74)
  and b = 17 (A_b, |S| = 1, 2, 3): all nine values agree to the 7 printed digits, before and after the inner loop was
  rewritten (commands in `EX/q5/COMMANDS.md`).
- Counts: |I_17| = 7,720, |I_29| = 83,151,498, |A_29| = 5,939,393 equal EX-A's [comp; read].
- The memory-lean build (`optI`, used for nothing in the table) reproduces `opt` exactly on a b = 17 cell (all modes).
- Model sanity: at |S| = 1 the plain averages (`opt A<b>.bin 1 1 a 1 0 r 1`, no sweep) sit within 1.5·M^(−1/2) of the
  Gauss-sum value b^(−1/2) at b = 29, 37, 53 (largest deviations 6.2, 4.6, 5.0·10⁻⁴) [comp].

## Exactly what was exhaustive and what was sampled

Exhaustive over A_b: b = 13, 17, 29 (all cells). Sampled (6·10⁶ roots with replacement, seeds 37 and 53): b = 37
(|S| = 1, 2, 3, all three restrictions) and b = 53 (|S| = 1, 2, restriction "all" only; the planned "cube", "ext" and
|S| = 3 cells at b = 53 were stopped part-way to free machine time, partial outputs kept as
`EX/q5/partial53*-ace.out` and not used in the rule). The optimisation itself is a heuristic search; nothing is a
certified maximum over the factor space. I_b at b = 29 (83 M roots, a floor 3.7 times lower) was not run.

## What this can and cannot say [J]

It can exclude a gross, low-order resonance: a product of single-digit factors that correlates with one or two quadratic
middle phases far beyond the uniform model at b ≤ 53. There is none; the factors that maximise are the constants. It
cannot speak to H1's actual regime (τL ≥ 1 flat positions, saving e^(−Kb), b → ∞): at these sizes the overfitting floor
(≈ b/√|A_b|) lies above the model value from |S| = 3 on, and the number of middle digits is 3–11. A resonance that only
appears for many flat positions, or only conditioned on the rare event X ∩ Y (Q_full), is invisible here.

For DEAD-ENDS (proposed, if wanted): "Adversarial search for a resonance of H1 at small bases (Q5, 2026-12-23):
alternating maximisation over all bounded single-digit factors at all other positions, |S| ≤ 4 quadratic middle phases,
A_b exhaustive at b = 13, 17, 29, sampled at 37, 53, with i.i.d. and column-permutation controls: the optimum equals the
larger of the uniform model and the overfitting floor in every cell (ratio 0.92–1.00); the maximising factors are
constants. Q_full has empty support at these sizes. Says nothing about the regime τL flat positions."

## Processes and rules

PROC_LINES
