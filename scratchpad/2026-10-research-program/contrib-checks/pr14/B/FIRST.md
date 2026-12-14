# FIRST.md (referee B, PR 14), written after reading the statement (and, by slip, the first page of §2; noted in the report)

Statement in my words. Fix k >= 1. There exist eps > 0, delta > 0, B such that for every base b >= B and every
integer n whose base-b expansion has exactly L = ceil(b/5) digits (leading digit nonzero): if the k longest
maximal constant runs of the digit word of n cover at least (1-eps)L positions, then the number D of distinct
digit values appearing in n^2 and n^3 (written in base b) together is at most (1-delta)b.
eps, delta, B depend on k only; nothing explicit.

Consequence: nice n has D = b and 5L-3 <= b <= 5L (power lengths), so L = ceil(b/5); hence for b >= B_k, a nice
root has its k longest runs covering < (1-eps_k)L, so more than k runs; runs -> infinity.

What would refute it: a family of bases b -> inf with roots of length ceil(b/5), boundedly many constant runs covering
1-o(1) of the word, and D/b -> 1. E.g. the near-repdigit / 2-run families of conj 12; any family where the cube
coefficient X has gcd(X,m) and m/gcd both large (m = b-1) and the digit labels spread uniformly.

Small exact tests: the formula m n = sum (a_{j+1}-a_j) b^{L-j}; the model (2) d = floor((m+1){F_p/m}) for a long
gap vs actual digits of n^2, n^3 for words with 1-3 runs in moderate b; the high-end coefficient X = x^p (3) including
x = 0 (leading run of zeros after a nonzero prefix) and t = 0; projection of a mixed gap onto (i mod q, digit) and its
uniform marginal; the §6 counterexample on exact digits.

Expected weakest points: the uniformity of "bounded" quantities (g or q constant along a subsequence, but other
parameters such as W, P mod m drifting); a gap where gcd and order both diverge contributing "uniform density" —
this needs equidistribution of i*X/m-type phases on intervals of length proportional to m, which fails if q is
small relative to the gap...no: q -> inf but q could be o(gap) or >> gap; the count over a block being replaced by a
count over a marginal; the compactness step (diagonal subsequences, constants depending on the subsequence); the
leading prefix being unselected so the first retained run could be digit 0 (then X = 0 on the first gap: degenerate).
