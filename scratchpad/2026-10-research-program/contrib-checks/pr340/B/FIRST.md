# pr340, referee B: FIRST (written 2027-01-01 18:06 UTC, before reading the contributed NOTES, Lean or script)

Sources read for this: cube-lifts/NOTES.md §5 (lines 265-326); EXPERIMENTS C4.95, C4.96, C4.97 (and C4.83 via the
sources); recorded Lean: `Redraw.cost` (CRRecord of clean-redraw), `CleanStep.prob`, `factor`, `choices`, `step`
(CSMean, CSRecord, CSCount), `Endpoint.normalizer`, `normalizer_lower`, `chance` (EPFactor, EPLoss),
`UniformTransfer.C`, `ratio`, `startBase`, `accumulate`, `next_mass`, `normalize`, `relative`, `rate`, `event`,
`prob_eq`, `A`, `bound` (UT*); `density`, `wide`, `good`, `lowerCount` of grid-rows/GRSample.lean (taken as given);
claim 339; the assignment's one-paragraph account of the statements.

## Objects (as the sources define them)
- n = #Z, p_i = normalizer b n i = (n)_(2i)/b^(2i) (Nat.descFactorial, real division).
- factor b n i = choices n (2i)/b^2, choices z k = (z-k)(z-k-1) in NATURAL subtraction. Identity (recorded,
  `next_mass`, every n, i): p_(i+1) = factor b n i * p_i. So factor(i-1) = p_i/p_(i-1) whenever p_(i-1) > 0.
- cost(b,i,g) = C * b^(-g i/2), C = (64+36pi^2)+(32+40pi+36pi^2)+sqrt(16pi^2+1024pi+837) (~997.17); the same C as
  `UniformTransfer.C`. ratio = 16/b^(g/2). 4^i*cost*4^i = C*ratio^i (`cost_eq`).
- C4.96 `step`: for ANY Z subset of range b (no 75 % condition), b >= 2, c, g > 0, 100g < min(c,1-4c),
  ceil(100/g) <= i <= d <= b/10, N >= b^((1-c+6g)d), any xi: |prob_i - factor(i-1) prob_(i-1)| <= 4^i cost(b,i,g),
  prob = chance on window [1/2, 3/4). So the ONLY place 4#Z >= 3b enters C4.97 is p_i >= 4^(-i) (C4.83).
- 338: wide N xi = Ico ceil(N/2 - xi) ceil(199N/200 - xi); good b s Z N xi = wide filtered by event b s Z at the
  sample (j+xi)/N; lowerCount b s L N: for all Z subset range b with 7s <= #Z and all xi in [0,1), L <= #good.

## What has to be true (my own derivation)
Fix b, s, N, xi, Z with n = #Z; write a_i = #good_i/#wide (depth-i event on the wide window), q = ratio.
1. Normaliser lower bound. (n)_(2d) >= (b/2)^(2d) if every factor n-j, j < 2d, is >= b/2, i.e. the last one:
   n-2d+1 >= b/2  <=>  b + 4d <= 2n + 2  ("room"). It is monotone in d, so room at d gives p_i >= 4^(-i) for all
   i <= d. Sharp: at b + 4d = 2n+2 the last factor equals b/2 exactly.
   With b = 10s, n >= 7s, d <= s: b + 4d <= 14s <= 2n < 2n+2. In general 7b <= 10n and d <= b/10 give
   10(b+4d) <= 14b <= 20n, so b + 4d <= 2n: even room with 2n (or 2n+1) in place of 2n+2 follows. One digit
   fewer than 7b/10 at b = 10d (n = 7d-1): 2n+2 = 14d = b+4d, passes with equality; two fewer fails.
   d = b/10 + 1 at b = 10d', n = 7d': 14d'+4 > 14d'+2, fails. 2b <= 3n (n ~ 2b/3): 2n+2 ~ 4b/3+2 < 1.4b for b > 30.
2. One step normalised. If |a_i - factor(i-1) a_(i-1)| <= M 4^i cost_i and p_i >= 4^(-i), p_(i-1) > 0:
   |a_i/p_i - a_(i-1)/p_(i-1)| = |a_i - factor(i-1)a_(i-1)|/p_i <= M 4^i cost_i 4^i = M C q^i.
3. Sum. For q <= 1/2: |a_d/p_d - a_T/p_T| <= M C sum_(T<i<=d) q^i <= M C q^(T+1)/(1-q) <= 2 M C q^(T+1).
   startBase g <= b gives b^(g/4) >= 16, q <= b^(-g/4) <= 1/2, and for i >= ceil(100/g): q^i <= b^(-25).
   So |a_d/p_d - a_T/p_T| <= 2MC q^(T+1) <= 2MC/b^25 (in fact <= MC/b^25 since q^(T+1) <= q^T/2; 2 is room).
4. Threshold. b >= ceil((4MC/delta)^(1/25)) gives b^25 >= 4MC/delta, i.e. 2MC/b^25 <= delta/2.
   With a_T/p_T >= delta: a_s/p_s >= delta/2 (d = s).
5. Count. #wide = ceil(199N/200 - xi) - ceil(N/2 - xi), which lies strictly between 99N/200 - 1 and 99N/200 + 1.
   #wide >= N/4 holds once 99N/200 - 1 >= N/4, i.e. N >= 200/49 ~ 4.08; N >= 5 is enough. Integer effects: at
   N = 4 still #wide >= 1 = N/4, but at N = 4.02, xi = 0, #wide = 1 < N/4: a mutant N >= 4 must fail there.
   #good_s = a_s #wide >= (delta/2) p_s #wide >= (delta/2) 4^(-s) (N/4) = delta N/(8 4^s) >= floor(delta N/(8 4^s)).
   Constants: 8 = 2 (from delta/2) * 4 (from #wide >= N/4). Nothing else.
   Lean division by zero: a_i = #good/#wide is 0 if #wide = 0; N >= 5 excludes that.
6. Range. startBase g = ceil(16^(4/g)) and g < 1/500 give b > 2^8000; b = 10s gives s > 2^8000/10, T >= 50,001.
   At N = 5 (allowed), L = floor(5 delta/(8 4^s)) = 0 for delta <= 1: the conclusion lowerCount with L = 0 is
   trivially true. L >= 1 needs N >= 8*4^s/delta. With the record's N = density b p s = b^s/((b-1)p^(2s)) and
   p <= b^(1/8 - eps) this is ~b^((3/4+2eps)s - 1), astronomically larger than 4^s: non-trivial there.

## What the hypotheses of wide_lower ask (to check against the printout)
- start: for EVERY Z with 7s <= #Z and EVERY xi in [0,1): delta <= a_T/p_T. This is C4.41 §5 (1) discretised:
  a lower bound uniform in the alphabet and in the shift, at depth T with p_T ~ 0.7^(2T) or larger. The
  discretisation costs O(b^T/N) in a_T, i.e. O(b^T/(N p_T)) <= O((4b)^T/N) in a_T/p_T; at T << s and
  N ~ b^(3s/4) this is negligible, so any continuous uniform start c_0 > 0 would give delta ~ c_0 (claim 343, open).
- increments: for every such Z, xi, T < i <= s: |a_i - factor(i-1) a_(i-1)| <= M 4^i cost(b,i,g). This is the
  TYPE of C4.96 `step` (same factor, same cost, same 4^i) with (a) window [1/2,199/200) instead of [1/2,3/4),
  (b) a free constant M instead of 1, (c) no c, no N >= b^((1-c+6g)d), no d <= b/10 other than through d = s.
  Because the hypothesis is at a fixed N, a later proof on the wide window would need to deliver exactly this.
  M cannot be used to make it trivially true: trivial M ~ 2 b^(g s/2)/(4^s C), then threshold needs
  b^25 >= 4MC/delta, false for large s.
- Weakest places expected: (i) whether `original` really avoids 4#Z >= 3b (it must reprove C4.97's
  `normalize`/`lower` with room, and call C4.96 `step` directly); (ii) the last increment at i = d = b/10 (room at
  d must give p_d >= 4^(-d), which it does with equality allowed); (iii) the two roundings of #wide (the ceilings,
  an empty wide, the half-open right end); (iv) whether share in Lean is #good_i/#wide with `good` of 338 at each
  depth i (and not the C4.97 window); (v) whether the start and increments are quantified per (Z, xi) and inside
  the lowerCount quantifier the same way; (vi) the real 25th root and ceiling; delta <= 0 or M = 0 degenerate cases.
- What would refute: a Z with 7s digits and room failing; a case where the chain 1-5 breaks (e.g. #wide < N/4 at
  N >= 5); the notes using q <= 1/2 without startBase, or a window other than 338's `wide`.
