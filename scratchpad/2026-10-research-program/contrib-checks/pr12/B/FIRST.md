# PR 12 referee B: statement before reading the proof (written before PROOF.md §1 onward)

**Statement.** For every base b with m = b - 1 >= 10^8000000, every a in [1, m], c in [0, m], every u, v >= 1
with u + v = L = ceil(b/5), the word n = [a]^u [c]^v (base b; a = c allowed) satisfies
D_b(n) <= (1 - 10^-700000) b, where D_b(n) = #distinct digit values among the base-b digits of n^2 and n^3 together.
No hypothesis on the factorisation of m, on gcd(a, c, m), or on u/v.

**Refutation** would be one such (b, a, c, u) with more than (1 - delta) b distinct digits; impossible to search at
this size, so only a step of the proof can fail.

**Small exact tests.** The digit formula (label = floor(b {F_p(k)/m}) from the expansion of (mn)^p); the excess
bookkeeping (padded lengths <= b + 4); lemma-level finite Fourier inequalities (Young, spacing) at small m; the
niceness length implication (lengths of n^2, n^3 sum in [5l-3, 5l] so total b forces l = ceil(b/5)).

**Expected weak points.** (i) uniformity in m of any "bounded" quantity (gcd of steps with m, number of blocks,
period truncation counts summed across all blocks); (ii) the integer complement in the chain rule: number of
edits vs. delta b, constants hidden; (iii) the l^(1+1/100) estimate, its constant and whether the exponent ledger
closes with delta = 10^-700000 against m = 10^8000000 (log ratio ~ 11.4); (iv) cutoffs that need m-scale spacing.

Niceness length: n^2 has 2l-1 or 2l digits, n^3 has 3l-2..3l; total in [5l-3, 5l]; b in that range gives
b/5 <= l <= (b+3)/5, an interval of length 3/5, so l = ceil(b/5). Consistent with pr2/pr4 checks.
