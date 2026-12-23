Q5 decision rule, fixed 2026-12-23 14:46 UTC, before any main-experiment run (only timing and validation runs may precede it).

Objects. b admissible prime; L = ceil(b/5); roots n in A_b (exhaustive for b = 13, 17, 29; uniform samples with
replacement from A_b for b = 37, 53, M = 6,000,000). Positions j = the b digit positions of (n^2, n^3) on the legal
interval. Flat set S of cube positions L + i, i in [.01L, .99L) (so 1 <= i <= L - 1 at these sizes), units c_i.
Objective V = |mean_n prod_{i in S} e(c_i d_{L+i}(n^3)^2 / b) * prod_{j free} f_j(digit_j)|, |f_j| <= 1, maximised by
alternating maximisation (f_j <- conjugate phase of the conditional sum), from f = 1 and from random phases.
Restrictions: "all" (every non-S position free), "cube" (free only on cube positions), "ext" (free only on exterior
positions: all square positions and cube positions outside [L, 2L)). Positions that are not free carry factor 1.

Per cell (b, |S|, restriction), the same list of (S, c) configurations and the same number of restarts are run on:
  Q  = real data;
  C1 = i.i.d. uniform digits at all b positions, same number of points M (fresh seeded data);
  C2 = real data with the |S| flat columns permuted jointly across roots (kills dependence between S and the rest,
       keeps the joint law of the S digits and of the other digits).
Each of Q, C1, C2 is the maximum over the cell's configurations and restarts. M0 = b^(-|S|/2) (uniform model).
Reference F = max(M0, C1, C2); excess E = Q / F.

Rule.
  R1 (growth with |S|): at b = 29 (largest exhaustive base) for some restriction, E(4) > 1.25 and E increases strictly
     over |S| = 1, 2, 3, 4 with every consecutive ratio >= 1.10.
  R2 (growth with b): for some (|S|, restriction) tested at three or more bases, E > 1.25 at the largest base tested and
     E increases with b over those bases with every consecutive ratio >= 1.10.
  Verdict "resonance" if R1 or R2 holds (then the maximising factors are described: positions, structure). Otherwise
  "no resonance at the level measured".
  Secondary flags (reported, never a verdict by themselves): any cell with E > 1.5; any cell whose C2 exceeds
  1.5 * max(M0, C1) (a marginal effect of the S digits themselves, not a correlation with the free factors).
  Resolving power: a cell is called informative only if M0 >= max(C1, C2) / 2; cells where the model sits far under
  the overfitting floor are reported but say nothing about H1 beyond "no excess above the floor".
