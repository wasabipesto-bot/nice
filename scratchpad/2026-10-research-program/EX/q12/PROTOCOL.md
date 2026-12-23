# Q12 protocol: numerical adversary for (CT_K)

Fixed 2026-12-23 18:26 UTC (`date -u`), before any search run. Program: `EX/q12/ctx.c` (my own code; the
referee's `EX/q10-ref/ct.c` was read as a description only). Changes after this time are listed at the end of this
file with their time and reason; nothing above that list is edited after the first search run.

## 1. The statistic (the small-base analogue)

As the referee's `ct.c` and the report's §§2, 5.1 define it, with the following choices.
- b ∈ {3, 5, 7, 9, 11}; L free (not ⌈b/5⌉); D ∈ {1, 2} (not ≥ (4K+1)b/ln b); μ = L − D − 3, ℓ₃ = 2L + 4D,
  ℓ₂ = L + 4D, M₃ = b^(L+5D+3), M₂ = b^(5D+3), R = S₀ = b^D, J = [b^(L−1), b^L) (the full interval; |J| = N₀).
- Shifts 1 ≤ r < R, 1 ≤ |s| < S₀, weights w_r w_s = (1 − r/R)(1 − |s|/S₀), Ω = Σ w_r w_s.
- One cube window function 𝔉 = ∏_j φ_j(d_j(·)) on ℤ/M₃ and one square window function 𝔊 = ∏ ψ_j on ℤ/M₂, the same at
  the four corners (conjugated at corners 2, 3), |φ_j|, |ψ_j| ≤ 1 (complex values in the closed unit disk).
- 𝓑_(r,s) = N₀⁻¹ Σ_(n∈J(r,s)) w_(r,s)(n) ∏_c 𝔉^(c)(X_c(n)); 𝓓_(r,s) the same with the common translate V uniform
  mod b^(ℓ₃), computed by a digit/carry transfer matrix and checked against brute force over V.
- **Statistic:** Δ := Ω⁻¹ Σ w_r w_s (𝓑_(r,s) − 𝓓_(r,s)), reported as |Δ|. Also reported: max over (r,s) of
  |𝓑_(r,s) − 𝓓_(r,s)| (pointwise form), |avg 𝓑|, |avg 𝓓|, and the split Δ = Δ_samp + Δ_carry defined in §6.
- What is scaled: L, D and b are far below the regime of (CT_K) (b ≥ b₀, L = ⌈b/5⌉, D ≥ (4K+1)b/ln b, D ≤ L/10⁴);
  J is the full interval; everything else is as stated.

## 2. Reproduction first

Before any search: reproduce at least two of the referee's values in `q10-ref/b1.out` with my own program, using a
re-implementation of the random generator his families are drawn from (as described in his file), and reproduce his
transfer-matrix check (DP = brute force over V) with my own brute force. If the values do not agree to 10⁻⁶ relative,
stop and find out why before searching.

## 3. Adversary classes

1. **General digit products**, all cube and square window values free in the closed unit disk: projected Adam
   gradient ascent on |Δ|² (exact Wirtinger gradient, analytic), from many random unimodular starts (seeds 1, 2, …
   written in the run files), plus starts from the families below.
2. **Indicator type:** random half-set indicators at every cube position; cylinders (one prescribed digit at k
   consecutive window positions, all else 1) at the bottom, middle and top of the window.
3. **Character type:** per-digit characters e(θ_j d) with random θ_j; additive characters of the whole window value
   e(a x / M₃) (a digit product); quadratic phases e(c_j d²/b).
4. **Projection of the referee's non-product example onto products:** the referee's g is 1 on the cube window values
   and random elsewhere; its digit-product shadow is the first-order (mean-field) family: F = 1 + t·h with h the
   direction of steepest first-order growth of Δ at F ≡ 1 (this is the digit-marginal deviation of the box corners
   from the translate), t scanned; then used as a start for class 1.
5. **Concentrated on the carry event:** φ = 1[d = b − 1] on the bottom k window positions (carry chains), random phases
   on the bottom k positions only, and the same at the top for comparison.

## 4. Bases, lengths, cost

D = 1: b = 3, L = 5 … 11 (as far as cost allows); b = 5, L = 4 … 7; b = 7, L = 4 … 5; b = 9, L = 4; b = 11, L = 4.
D = 2: b = 3, L = 5 … 9. Runs on the M4 (`~/claude/ex-q12/`) and eventeo (`~/research/ex-q12/`), one process each,
nice 19, sequential batches. Restarts and iterations per cell are written in the batch files; larger cells get fewer.

## 5. The null

The same optimiser, same iterations and starts, on Δ_null, where the box base points n³ are replaced by independent
uniform x mod b^(ℓ₃) (seeded), keeping each element's corner offsets E_c(n) = (n+h_c)³ − n³ and square weight. For
every fixed family E_x[𝓑_null] = 𝓓 exactly, so the truth of the null is "no structure": any |Δ_null| the optimiser
finds is overfitting of a finite sample. The real worst |Δ| is compared with the null worst |Δ| in every cell.

## 6. Decomposition reported for extremal families

For each element, X_c(n) = x₁ + q_c + κ_c(n) mod M₃ with x₁ = ⌊n³/b^μ⌋, E_c = q_c b^μ + ρ_c and κ_c the carry from
below μ. (Expected and checked in code: ρ₃ = 0, ρ₄ = ρ₂, so one carry bit κ(n) shared by corners 2 and 4.) Then
Δ_samp := Ω⁻¹Σ w(𝓑 − 𝓓|κ(n)) (the window value is sampled, the carry is the true one) and Δ_carry := Ω⁻¹Σ w(𝓓|κ(n) − 𝓓).
Structure of extremal families: per-position ablation (reset φ_j to 1, report the change of |Δ|), per-position
distance from constants, characters and quadratic phases, and where in the window the non-trivial positions sit.

## 7. What counts

- **Refutation** (of the analogue, and evidence against (CT_K) as stated): a family, written out exactly, with
  reproducible |Δ| that does not decay with L at fixed (b, D) (|Δ| at the largest L ≥ half its value at the smallest
  L of the same class, over at least three values of L), or a family that does not decay with D at fixed (b, L), AND
  whose |Δ| exceeds the null worst of its cell by a factor ≥ 3 at the largest L. Note that (CT_K)'s precision does
  not depend on L at all; in the real regime a non-decaying family of size ≥ e^(−4Kb)b^(−10)/2 refutes it; at small
  b every nonzero |Δ| exceeds that number, so the criterion above is the only meaningful small-base one.
- **Structural discrepancy short of refutation:** real worst ≥ 3 × null worst in a cell, while decaying.
- **No evidence either way:** real worst within a factor 3 of null worst, decaying at least like the null. This
  cannot support (CT_K): no reachable (b, L, D) is in its regime (D ≥ (4K+1)b/ln b ≥ 11b/ln b, and L ≥ 10⁴D).

## Changes after the first run

- **18:33 UTC (`date -u` 18:32:54), a second null added; the first is kept and reported.** Reason, seen in the first
  cells (b = 3, L = 5, 6): the null of §5 draws an independent x for every element (n, r, s), while in the real
  statistic all 2(R−1)(S₀−1) shift pairs share the same base point n³. The null of §5 therefore has about
  2(R−1)(S₀−1) times more independent samples than the real statistic and its optimum is biased low. **Null 2**
  (`NULLKIND=2`): one uniform x_n mod b^(ℓ₃) per n, shared by every pair, corners x_n + E_c(n). For every fixed family
  E[𝓑_null2] = 𝓓 still holds exactly. The comparison in §7 ("≥ 3 × null worst") is made against null 2, the fairer
  null; null 1 is reported alongside. Adversary settings for null 2 are those of the real run in the same cell.
- Also added after the first run (no effect on any statistic): mode `pairs` (per-pair B − D and the share of Δ by
  the carry bit κ, by n mod b and by the leading digit of n), for the structure section. The M4 and eventeo copies
  of `ctx.c` used for the first batches lack modes `pairs` and `NULLKIND`; all other code is identical.
- **18:40–18:53 UTC, the indicator class of §3 (2) widened; nothing removed.** Reason: in the first cells the
  bottom-position cylinder (one prescribed digit at window position 0) beat the unimodular gradient adversary at
  b = 3, L = 8, because a unimodular optimiser cannot reach values with zeros, and the cylinder's own null value was
  10–80 times smaller. Added: mode `cylscan` (all digit patterns on the bottom k and top k window positions,
  k ≤ K, each on the real data and on null 2), mode `setscan` (indicators of every digit set at window positions 0, 1
  and the top one; sets of size ≤ 2 at positions 0, 1 only for b = 7; not run for b ≥ 9), and the disk-valued
  adversary (UNIMOD=0) started from the best cylinder. Batches `batch4.sh` (M4 and eventeo). The refutation and
  "structural discrepancy" criteria of §7 are unchanged and apply to these families too, against null 2.
- **18:51 UTC: eventeo's first batch stopped** by its recorded PIDs after the real adversary of b = 7, L = 4 (its
  null-1 run and ablation were cut, to free the machine for null 2 and the scans; eventeo is shared with Lean builds
  and runs my process about 5 times slower than the M4). The cells b = 9, 11 and b = 5, L = 7 of §4 move to
  `batch4.sh` with fewer restarts (b = 11 and b = 5, L = 7 only if time allows).
- **18:56 UTC: the M4's first batch stopped** by its recorded PIDs during the null-1 run of b = 3, L = 6, D = 2 (that
  null-1 run and the ablation of that cell were cut). The remaining cells run in `batch4.sh` (tag m4b): b = 3,
  L = 10 (2 restarts × 250), L = 11 (1 × 200), b = 5, L = 6 (1 × 200), b = 3, D = 2, L = 7 (1 × 200), and null 2 plus
  the scans for every earlier cell with that cell's own settings. b = 3, D = 2, L = 8 is dropped (its window top lies
  in the leading digits of n³, so it would measure the same edge effect as L ≤ 7).
- **19:15 UTC, plan for the rest (cost).** Null 2 is not run again for the cells b = 3, L = 5 … 9, b = 5, L = 4, 5
  and b = 3, D = 2, L = 5, 6 (their null-1 runs exist; where both nulls ran, b = 3 at L = 5 and the floor fit at
  L = 10, they agree within 5 %). For those cells `batch5.sh` mode `scan` runs only the cylinder scan, the set scan,
  the disk adversary from the best cylinder and `pairs`. b = 9, L = 4 moves from eventeo to the M4 (about five times
  faster there); eventeo keeps b = 7, L = 4 and L = 5.
- **19:16 UTC, correction.** With NR = 1 the adversary runs only restart 0, which starts from the mean-field family:
  the cells run so far with NR = 1 (b = 3, L = 11, real and null 2) therefore have no random-start (generic) search;
  their generic floor is given by the fit of §4 of the report, not measured. All later cells use NR = 2 (mean field +
  one random start): eventeo's batch ev4 was stopped at 19:16 by its shell PIDs 38356, 38357 (its last run, the disk
  adversary of b = 7, L = 4, left to finish), and b = 7, L = 5 runs in `batch5.sh` (tag ev5) with NR = 2, IT = 100.
- **19:26 UTC, two extra runs (M4, `m4c.sh`).** Reason: at b = 3 the best edge |Δ| is 0.037, 0.026, 0.026 at
  L = 9, 10, 11 (cylinder at L = 9 and 11, set indicator at L = 10), which meets the L-clause of §7 by its letter over
  three values of L, a plateau that the period-3 pattern of the bottom digit marginal predicts (L = 10 and 11 both
  see digit 7 of n³). To test it: the cylinder and set scans at b = 3, L = 12 (μ = 8); and, for the second condition
  of §7 (≥ 3 × the null worst), one random-start adversary at b = 3, L = 11 on the real data and on null 2 (seed 2,
  150 iterations), since the L = 11 runs had only the mean-field start.
- **19:28 UTC:** the M4's batch m4b was stopped by its PIDs 19979, 24558, 24559 during the disk-valued run of b = 3,
  L = 11 (redone at the end of m4c); `m4c.sh` (PID 24859, 19:28:26 UTC, busy count 2 before the start) runs the two
  extra runs of 19:26 first, then the scans and lite cells of the 19:15 plan. Also at 19:27–19:28 the set scans of
  b = 3, L = 5 … 9 were run on ivory (a few seconds each; `cyl/set_b3L*D1_ivory.out`) to see the edge series
  before the M4 reaches them; the M4 repeats them in m4c.
- **19:36 UTC (eventeo, cost):** b = 7, L = 5 runs about 8 s per iteration there. The batch shell (PID 48476) was
  stopped; its real adversary (PIDs 48487/48488, mean field + one random start, 100 iterations) is left to finish,
  then only the cylinder scan (k = 1) and the set scan run for that cell; its null 2 and disk runs are dropped, and
  its generic null is taken from the floor law (§4 of the report), stated as such.
- **19:47 UTC (time):** to finish today, the eventeo set scan for b = 7, L = 5 is dropped (`ev6.sh` runs only the
  cylinder scan and `pairs`), and the M4 batch m4c will be stopped after b = 5, L = 6; b = 9, L = 4, b = 3, D = 2,
  L = 7 and the disk run of b = 3, L = 11 are then not run. b = 9 and 11 are therefore not covered.
- **19:51 UTC (eventeo, time):** the b = 7, L = 5 real adversary (PIDs 48487/48488) was stopped after 33 minutes
  without having finished its first restart; b = 7, L = 5 is covered only by the cylinder scan (`ev6.sh`, PID 57692,
  19:51:55 UTC), its `pairs` step has no family to read and does nothing.
- **20:00 UTC (M4, time):** m4c stopped by its PIDs 24859, 26490, 28496, 28497 at the start of b = 9, L = 4 (after
  b = 5, L = 6 had finished); in its place `batch5.sh` mode scan for b = 9, L = 4 (tag m4d, PID 28584, 20:00:08 UTC,
  busy count 2): cylinder scan (k = 1) and the disk adversary from the best cylinder (60 iterations), no adversary
  from random starts and no null runs. eventeo: ev6 finished 19:59; hold file `~/research/keep-up.ex-q12` removed at
  19:59:42 UTC; no process of mine left there.
- **20:01 UTC (M4):** after b = 9, L = 4, one more scan (`batch5.sh` mode scan, tag m4e): b = 5, L = 7 (cylinder
  scan k = 1, set scan, no adversary), to test the factor-5 drop of the b = 5 edge class predicted from the digit
  marginals (the b = 5 edge series meets the L-clause of §7 by its letter on L = 4, 5, 6).
- **Notes added at the end (20:05 UTC), correcting earlier entries by later data, nothing else changed:** the 19:26
  entry's series 0.037, 0.026, 0.026 was cylinders only; with the set scans the b = 3 edge series at L = 9, 10, 11 is
  0.109, 0.026, 0.050, and the clause is met by its letter on L = 10, 11, 12 instead (report §0). The 19:47 entry's
  "b = 9 not covered" is superseded by the 20:00 entry (b = 9, L = 4 by its cylinder scan and disk run).
- **20:15 UTC (M4):** m4e stopped by its PIDs 29076, 31592, 31593 after its cylinder and set scans had finished (its
  remaining steps, a 0-iteration disk run and `pairs`, add nothing). No process of mine runs on the M4 or eventeo.
