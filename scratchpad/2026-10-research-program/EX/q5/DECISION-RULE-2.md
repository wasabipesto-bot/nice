Q5 decision rule 2, fixed 2026-12-23 16:05 UTC, before any run of the second search (replaces the first rule for the
verdict; the first rule and its results are kept as "first search, superseded").

Yardstick. For a configuration (S, c), the ceiling is Phi(S, c) = prod_{i in S} F(e(c_i d^2/b)), with
F(phi) = sup over real beta of |mean_{d<b} phi(d) e(beta d)| (EX/CONDITIONAL.md section 0, beta = 0 included), computed
by a grid of 200,000 beta in [0, 1) refined to 1e-9 around the best grid point. This is the uniform-digit-model value of
H1's product test with constant C = 1 in front: H1 itself (bound e^(-Kb) for b >= b0, b0 ineffective, c*L < 1 here)
makes no numerical assertion at b <= 53, so C = 1 in front of prod F is the in-model statement it rests on (its remark (b)).

Search per configuration (restriction "all": every non-flat position free): starts (i) f = 1 and two random-phase starts
(first search, values reused from main*.out), (ii) the relation-(R) twists f_j(d) = e(a d/(b-1)) at every free position for
EVERY a in 0..b-2 (start value computed exactly), and alternating maximisation (40 sweeps, same stop rule) from the two
best a. best(S, c) = largest value over all of these.

Null level. At the twist start of the best run, V0 = its start value, N = number of roots, b_j = number of distinct digit
values at free position j: null gain G = sum_j (b_j - 1)/(4 V0 N), sd_G = (2 sum_j (b_j - 1))^(1/2)/(4 V0 N) (referee's
derivation, EX/REFEREE-Q5.md section 2). Empirical check: C3 = the flat block permuted jointly WITHIN strata of
(sum_{i in S} z_i mod (b-1)), which keeps relation (R) on every root (the total digit sum mod b-1 is unchanged) and the
law of the flat block, and kills every other dependence; five C3 permutations, each maximised from the same twist a.
sd_null = max(sd_G, standard deviation of the five C3 gains).

Statistic. E_F(S, c) = best(S, c) / Phi(S, c); per cell (b, |S|) report the configuration with the largest E_F and the
others.

Rule.
  Finding against H1's product form at small scale: some configuration has best - Phi > G + 3 sd_null AND its real
  gain over the twist start exceeds the mean C3 gain by more than 3 sd_null.
  Otherwise: null result, reported as the margin 1 - E_F (with G/Phi and sd_null/Phi for scale).
  Tracking (reported, not a verdict): E_F for |S| = 1, 2, 3 (and 4) at b = 29, and whether best/Phi stays near the
  twist prediction prod_i max_a |m(c_i, a)| / Phi or drifts.
Cells: b = 29 (exhaustive A_b) |S| = 1, 2, 3, and 4 only if the best twist START value at |S| = 4 is at least 0.0146 (the
first search's measured random-start floor) and its G is at most a quarter of it; b = 37, 53 (existing 6e6 samples)
|S| = 1, 2 if machine time allows (budget: about one hour of M4 time in total). Configurations: the same four (S, c) per
cell as the first search (taken from main*.out).
