# Reading R4 of pull request 220: FIRST.md (written before opening CHECK-A.md or CHECK-B.md)

Read: O = offset-words/NOTES.md §2 to §7 whole; paired-heads/NOTES.md §2.1; low-sampler/NOTES.md §2 and §3.
Notation of the low-sampler notes: b = pQ, p^6 <= Q <= p^A, k0 = A+1, t0 = (A+1)k0 + A + 2,
n = (A+1)t0 + A + 10, h = n + 1, d0 = ceil(p^(2/5)), m0 = floor(i/(100(A+1))), lambda_j = 1 - 2j/b.
So n = (A+1)^3 + (A+1)(A+2) + A + 10 (A = 7: k0 = 8, t0 = 73, n = 601, h = 602).

## 1. What O proves, and for exactly which tests

- O§3.1 (unweighted, no test): law of (a, W2, W3) = (root mod p^m, top m digits of both words) within
  p^(-i/20) of uniform. Uses only: interval indicators have Fourier L1 norm O(log N); one unit solution of a
  linear congruence (R a unit at p); number of boxes b^(2m).
- O§3.2, (1): |E G(x)(phi - Pi_l phi)(W(y))| <= p^(-i/400) for ANY complex G (function of the root mod p^r,
  i.e. of the lower r digit pairs) and phi (function of the top m digit pairs), both bounded by one. Uses: the
  line formula (2r >= i, r >= m), §3.1, Parseval, l < m.
- O§3.3: (1) extends to the weighted functional "weight prod_c F_c(k_c) x distinct nonzero x [U subset S_i]"
  at cost 4^i 16^(2i) (fair signs per digit; random unit Z_c per bin with E Z_c^k = 16^(-k) F_c(k)), and to
  f = exp(sigma t (H(S) - u)) at a further cost e^(2t), H a mixture of indicators [tuple subset S_i].
  Property used of a test: after Taylor expansion it is a mixture (total mass <= e^(2t)) of products over
  POSITIONS of indicators bounded by one, so that it splits at the cut r.
- O§3.4, (2): nu_i f = nu_j E_draw[1_survive f(path)] + O(eps_i): the projected law is the
  draw-from-remaining-letters process in the dictated bins with kill at the cap. Uses: the class of the
  refreshed l-digit word is fixed by the lower root; exposure letter by letter is uniform in the bin.
- O§5, (4): for each test H of the family (bins, ordinary and narrow n-classes, all evaluated at the CURRENT
  set S), |Z| <= C/p, E|Z| <= C/b, |E JZ| <= C(D+1/p)/b. Uses: atom O(1/p) and repeat O(1/p) per test
  (O§4); density <= 3^(2n) on the first n pairs; narrow-class proportion R^(-1)(1+O(R/p^n)); for D < 1/10,
  no cap, density lambda^(-2n)(1 + O(D + 1/p)); the hit estimate (5); double hits O(1/(bp)).
- O§6, §7: potential with t ~ p^(1/4), charge (7) with log of number of tests, delayed sum; then mass.
  Use: (6) for every test in the family at once; the number of tests enters only through L* = log N*.
O proves these for tests WITHOUT deadlines (all evaluated at S_i) and with n = 800 fixed.

## 2. My list of every place where n, h, k0, t0 enter a constant

1. Number of class tests Q^n + Q^(n+1): enters L (log of the count) only: in the union over tests in the
   projection error, in the charge (7), in the initial potential e^L and in the delayed-sum factor exp(cKL).
2. Refreshing l' <= h pairs: needs m0 - h large (projection error p^(l'-m0)).
3. Pattern bounds O§4 at (v,t) = (n,t0),(t0,k0); next-letter bound for v >= k0 + 1; atoms O(1/p) with an
   absolute constant; repeats O(n^2/p); test mass w = 1 - O(n^2/p).
4. |Z'| <= (#coordinates) x 2 x (atom): factor n.
5. Density 3^(2n) on the first n pairs: exp(O(n)).
6. Density lambda^(-2n)(1 + O(...)): telescoping over 2n factors: n 4^n or n 3^(2n); and lambda^(-2n)
   multiplying an additive error O(D + n^2/p) of the reference probability: up to 1.25^(2n).
7. Narrow proportion Q^(-1)(1 + O(Q/p^n)).
8. Avoidance set of length <= n: O(n^2/p).
9. Target change over the block: O(n h / b) and O(n^2 h / b^2).
10. Prefactor replacement over 2h deletions: exp(O(t n h /p)).
11. Drift constant C_n -> K -> t_i <= p^(1/4) e^(K/10) and delayed factor exp(O(K(L+1))).
12. Initial discrepancy at d0: O(n d0 / p).
Places that do NOT see n: the sign cost 4^i, the bin-moment cost 16^(2i), the Taylor cost e^(2t), the box
count b^(2 m0) (sees A, not n), the summation of e_i.

## 3. What would refute the part under review

- A step whose constant is b^n, p^(cn), Q^n or n! (not its logarithm) multiplied against 1/p, 1/b or e_i.
- A deadline test that does not split at the cut (a condition coupling lower and upper positions other
  than per-position membership), or a projected path on which the deadline cannot be read.
- In (4): a coordinate lost inside the block (deadline inside) that is miscounted at the last pair; killing
  at the cap that the sandwich ignores; the third bound needing D small where only D < 1/10 is available.
- In the first display of §3.3: a sign error in dropping the kill (it must be dropped only where it raises
  the right side), or a second-order term that needs t^2/p small with t larger than p^(1/2).
Where I expect the weakest point: item 6 (the relative error when C_n D is not small), item 1 (count of
tests no longer polynomial in p) and the projection margin of item 2.
