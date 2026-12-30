# Pull request 262, referee A: what I expect before reading the proofs (written 2026-12-29 23:51 UTC)

## The record's step, in my words (indices of the notes: i shorter, i + 1 longer, j = i - n)

C4.36 §6 (6), with the tests and temperatures of C4.44 §§3.1 to 3.3: for every depth with i + 1 > d (d = ceil(p^(2/5))),
j = i - n, and every temperature 0 < t <= C_* p^(1/4) (C4.44: t <= p^0.26),

  nu_(i+1) V_(i+1)(t) <= nu_i V_i(t) + (C/b) nu_j[(1 + t D_j) V_j(t)] + 2 eps_i,

where nu_l f is the expectation over y uniform mod p^l with y = a0 mod p of the weight prod_c F_c(k_c) times f of the
remaining set (F_c(k) = p^k/(p - [c = 0])_k up to the cap floor(p/2), zero beyond, zero for a repeated or zero letter);
V_l(t) = sum over every test H of the family and both signs of exp(sigma t delta_(H,l)); D_j = max over ALL tests of
|delta_(H,j)| at the same root; C independent of C_* (and, in C4.44, C = C_n = exp(O(n^2))); eps_i the projection
error of (2) (C4.48: p^(-i/(1000 N))). The proof: two applications of (2) at (i+1, n+1) and (i, n) with the same lower
depth j; drop the last pair's survival in the positive term (C4.51); per root and per signed test a Taylor step with
the third estimate of (4) (C4.61, C4.62) and the prefactor moved to depth j; then the sum over tests and signs, which
is where V_j appears with one common factor (1 + t D_j), NOT a count of tests.

## What would refute it / what a formal version can get wrong

- A coefficient that hides the number of slots or signs (it must not: the sum over slots is absorbed by V_j itself).
- D_j taken at a different root from V_j, or as a maximum over a subfamily (bins and words only) while V_j sums over the
  extras too; the Taylor step needs D of the WHOLE family because the third estimate of (4) needs Balanced from D.
- The normalisation of nu: p^(l-1) roots y = a0 + p a; at l = 0 an empty or one-element index; the weight at l = j
  computed on a path built with a different split or a different inverse (the lower path of the long split must agree
  with the original path through 2j letters, which needs R^j c ≡ 1 at j for both inverses).
- The temperature: the per-slot bound of PR 260 needs Small (|t| small against p); the schedule t = p^(1/4)(1+K/b)^(s-u)
  must satisfy it on the whole range of u, with K <= log p/100; e^K = p^(1/100) and |t| <= p^0.26 needs |t|^3 <= p.
- Hypotheses no instance satisfies together: i >= exp(2 log p/5) = p^(2/5) and i < s, 8s <= b, so p^(2/5) < b/8: fine
  for large p. ((n+1) 2n (M+1))^2 <= p with n = 800, M = 4: about 4.1e13 <= p, implied by log p >= 7.6e7. Extras Ready
  at depth i for EVERY i (the same extras at every depth): an ordinary-centred extra needs all deadlines beyond i, so
  beyond s - 1; plausible but must be checked against the claim that the extras may be arbitrary.
- The (6) of the record is stated for the record's family (C4.36 §4, C4.44 §3); here the family is PR 258's `family`
  with arbitrary Ready extras. Differences in centre (zero bin), repeats at weight zero, padding by `vacant` change V_l
  (vacant slots add 2 per slot to V: harmless in (6) as a constant multiplicity, but they count in N_* of (7)).

## Where I expect a proof of this shape to be weakest

1. The exchange of the signed sum over slots with the average over lower roots (sum_changes): the index set of the
   long root (p^(i) values) against the lower root (p^(j-1)), the factor between them, and the identification of the
   long path's lower part with the original lower path at the SAME root (needed for both D_j and V_j).
2. The branch split of PR 260's per-slot bound at D < 1/10 and W > 0: whether the hypotheses that 258 discharges
   (Balanced, WordTests) are discharged at depth j with D = D_j of the whole family (extras included), and whether
   `FineInputs` asks for something at depth j that holds only at depth i (deadlines, Ready "at i").
3. One-sided against two-sided: T is an upper bound only; the Taylor bound is |.|, so fine, but the sign conventions
   of Moving.changes (positive term long, negative term short) must be the ones C4.52 bounds V_(i+1) - V_i by.
4. The common error E for both projections (C4.52's estimates give 2E with E^N <= p^(-i)); depth cutoff i >= p^(2/5)
   versus i >= exp(2 log p/5) (equal), and whether i or i + 1 is the depth where (2) is applied.
