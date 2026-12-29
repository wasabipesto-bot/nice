# FIRST (referee A, pull request 256), written 2026-12-29 18:30 UTC

Written after reading the assignment, the record's (4) (C4.36 §§5-6, C4.44 §3.2) and the contribution's NOTES.md
(which I read in one pass, so its short "Proof and statement audit" paragraph was seen too); before reading any
Lean file, any cited Lean source, `check.py` or the compile reports.

## The statement, my words

For all coprime p, R >= 1, b = pR; all r, k, n, m with k + n + 1 <= m; j = r + k, i = j + n; every frozen history
(r lower pairs, k pairs of two words) whose 2j letters are nonzero, distinct, each bin used <= floor(p/2) times;
with 3(floor(p/2) + 2(n+1)) <= 2p, R <= p^n, 2(i+1) <= b; for every test (arity a, weights w_v >= 0, sum w <= 1,
letters d_vq, deadlines t_q) and either centre (weighted w*prod_q lambda_min(l,t_q), ordinary lambda_l^a,
lambda_l = 1 - 2l/b); Z = delta_(i+1) - delta_i along the continued square-first draw of n+1 pairs (no killing):
1. if every coordinate value carries mass <= M/p (summed over atoms), then |Z| <= 2a(M+1)/p on every path;
2. E|Z| <= (2 + 4*9^(n+1)) a / b, no mass hypothesis;
3. |E[J Z]| <= G (D + 1/p)/b, J = survival through the first n new pairs; for D >= 1/10 free, for D < 1/10 under
   Balanced, WordTests, Windows, |delta_j| <= D, a <= n, distinct letters per atom, ordinary deadlines > i.
Papers: longer depth is i (= Lean i+1), Z = delta_i(S+) - delta_(i-1)(S-); record's (4) has one unnamed C.

## My expected derivation (to compare)

Z = (centre drop) - (atom loss), both >= 0. Loss at the last pair <= charge(square letter) + charge(cube letter),
charge(y) = sum_q sum_(v: d_vq = y) w_v <= aM/p, so -2aM/p <= Z. Centre drop: product of factors in [0,1] (needs
lambda_(i+1) >= 0, i.e. 2(i+1) <= b), each moving factor drops by 2/b, so 0 <= drop <= 2a/b. Hence
|Z| <= max(2aM/p, 2a/b) <= 2a(M+1)/p. Mean: E[loss] <= sum over two slots of sum_q sum_v w_v Pr(slot = d_vq)
<= 2 a w c with c = 2*9^(n+1)/b (C4.53), plus 2a/b: (2 + 4*9^(n+1)) a/b exactly the claimed C if w <= 1.
D >= 1/10: |E[JZ]| <= E|Z| <= C/b <= 10C(D + 1/p)/b. D < 1/10: rests wholly on `Tuple.uniform_drift`.

## What would refute it / small cases

- A path with an atom lost through a coordinate whose deadline has passed (should not count as loss) or a
  repeated letter inside an atom (charged twice: harmless upper bound, but a lost-atom count could exceed it?).
- M = 0 ordinary centre arity 1 at R = 1: |Z| = 2/p, so P without +1 fails. A per-atom mass bound with many atoms
  sharing a letter: loss up to w, not O(1/p).
- Small exact enumerations (p = 5..13, R = 1, 2, n = 0, 1) of the continued draw: both centres, deadlines inside
  the block, zero arity, zero letters, equal final offsets.

## Where I expect the weak points

(i) the mask index (`mask x (k+n)` inside a run started at k: survival through n new pairs or n - 1 or n + 1);
(ii) the centre in `four`'s small branch: uniform_drift may be stated for one centre convention or one deadline
pattern only, or for a different Z (depth j-relative centre); (iii) |delta_j| <= D for THIS test while the record's
D is a max over all tests: harmless as an extra hypothesis only if uniform_drift asks no more; (iv) F_n = rateK n
equal to the notes' formula; (v) C4.53's hypotheses vs the ones listed (room, cap at the start); (vi) whether
2(i+1) <= b, R <= p^n are actually used or only carried; (vii) earlier_block: same frozen prefix, n steps of P/p,
deadlines inside the block.
