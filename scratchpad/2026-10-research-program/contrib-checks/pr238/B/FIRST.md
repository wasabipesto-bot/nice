# PR 238, referee B: FIRST (written 2026-12-29 06:13 UTC, before reading any Lean proof)

Read so far: the record (C4.36 §4-§6, C4.44 §2 "Notation", §3.2), the C4.48 definitions `Family.Test`, `center`,
`temperature` and the two signed theorems, the C4.47 path order and `leftAt`/`statistic`/`exponentialTest`,
`observed`/`drawn`/`gap`, C4.49 `paid`/`history`, the #236 `across`/`exponential` statements, and NOTES.md (which
contains the sketch of the proof of (1); I read it, so my check of (1) is not blind to it).

Record indexing: i = LONGER depth. C4.44: H_i = mass of tuples with letter q in S_min(i, j_q); target
u_i = w prod_q lambda_min(i, j_q); at the step i-1 -> i only coordinates with j_q >= i can be lost at the last pair;
expected target loss 2k'u_j/(b lambda_j) + O(n^2 h/b^2), j = i - h. C4.36 §5: Z = delta_i(S_+) - delta_(i-1)(S_-),
centre lambda^a, no deadlines; §6 (6): nu_i V_i(t) <= nu_(i-1) V_(i-1)(t) + ..., same t at both depths, an upper
bound only; the single-exponential difference after dropping the last pair's survival is at most
E[J e^(sigma t delta_(i-1)(S_-)) (e^(sigma t Z) - 1)].

Statements to test (notes' indexing, i = shorter, step i -> i+1, j = i - n):
- (1) for all arity k, deadlines d_q, mass w in [0,1], 0 <= j <= i, 2(i+1) <= b:
  0 <= 2a u_j/(b lambda_j) - (u_i - u_(i+1)) <= 4 W a (k-1)(i+1-j)/b^2, a = k, W = 1 (ordinary) or
  a = #{q : d_q > i}, W = w (weighted); plus u_(i+1) = u_i (lambda_(i+1)/lambda_i)^a, and the two one-step bounds.
- H_i - H_(i+1) = L_i for every path and tuple family (repeats, illegal paths, deadlines 0, i, i+1).
- delta_i + Z = delta_(i+1) with Z = (u_i - u_(i+1)) - L_i; the exponential identity at the terminal depth.
- (3): V_(i+1) - V_i <= T + two projection-error sums; fixed/variable estimates with E^(1000N) <= 1/p^i.

What would refute: one exact rational case (k, deadlines, w, i, j, b) where either side of (1) fails; one path
where the loss differs from L_i; a hypothesis set of the two estimates that nothing satisfies.

Small exact tests: b in 4..40, k <= 4, deadlines in {0, j, inside, i, i+1, beyond}, w in {0, 1/3, 1}; enumerate
paths on tiny alphabets for the loss; mutants (deadline = i active, a = k always, ordinary centre with deadlines,
constant 2 for 4, reversed lower side, double hit twice, new centre on the old test).

Where I expect weakness: (i) the ordinary centre ignores deadlines while membership uses them, so an ordinary-centred
test with a deadline <= i has a drift of order (k - a)/b that (1) does not see: harmless only if every
ordinary-centred test has deadlines >= s, which C4.48's `Test` does not force; (ii) lambda_j >= 2/b is far from the
record's lambda_j >= 0.8 used where (4), (5) divide; (iii) the root average at j = 0 under natural subtraction;
(iv) whether T is the record's expectation (J_n placement, same t, delta at depth i evaluated on the long path);
(v) whether the hypotheses of the two estimates are jointly satisfiable and inside C4.36/C4.44's ranges.
