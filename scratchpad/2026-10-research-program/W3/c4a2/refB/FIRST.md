# Referee B: first statement, written before reading §3 to §5 of C4-A2.md

Read before writing: S (contrib/lumen/low-sampler/NOTES.md) lines 14-157 and 361-505; C4-A2.md lines 28-63 only.
Written 2026-12-30 06:16 UTC (date -u). Marks: [P] my own argument, [L] read (place), [J] judgement.

## 1. The conditional law under a match [P]

Fix a good completed root, its ordered low list e_0..e_(m-1) (m = 2s, slot 2i = square digit at position i,
slot 2i+1 = cube digit), E its set of m distinct nonzero letters, C = [0,b) minus E (|C| = b-m, 0 in C).
Public: a uniform permutation of the b digits into (M ordered, d letters; Z, z letters; T, l letters).
Private: a uniform a-subset S of the m slots. Match: {e_j : j in S} = M[V] (the a requested markers, as a set)
and e_j in T for j not in S. Count, for a fixed S: a! ways to place E[S] on the a requested marker positions,
(l)_(m-a) ways to place E minus E[S] injectively into T, (b-m)! ways to place C on the rest. The count does not
depend on S. Hence, given a match: S is uniform, so V := E[S] is a uniform a-subset of E; and independently the
images of C form a uniform ordered partition of C into Z (size z), unused markers (d-a) and T0 := T minus E
(size k = l-m+a). pi = a!(l)_(m-a)/(b)_m. This agrees with S (7) and items 1, 2 [L S lines 426-438].

## 2. Mean of q for the four type pairs [P]

At depth i: A_M = R_i ∩ V, A_B = ((R_i minus V) ∪ T0) minus {0}; E_i is unavailable. For the line
x -> (l1(x), l2(x)) let f_XY = (1/p)#{x : l1 in X, l2 in Y, l1 != l2, both nonzero}, X, Y in {R_i, C}.
With alpha = a/m, kappa = k/(b-m), R = R_i:
- (M,M): E q = f_RR * a(a-1)/(m(m-1)).                                   (<= alpha^2 f_RR: sign favourable)
- (M,B): E q = f_RR * a(m-a)/(m(m-1)) + f_RC * alpha*kappa.               (a(m-a)/(m(m-1)) >= alpha(1-alpha): sign UNFAVOURABLE,
                                                                           excess alpha(1-alpha)/(m-1) <= 1/(4(m-1)))
- (B,M): symmetric, f_RR * a(m-a)/(m(m-1)) + f_CR * kappa*alpha.          (same unfavourable excess)
- (B,B): f_RR (m-a)(m-a-1)/(m(m-1)) + (f_RC+f_CR)(1-alpha)kappa + f_CC k(k-1)/((b-m)(b-m-1)).  (<= products)
The good-root tests give f_RR = H(i,i)-H(i,s)-H(s,i)+H(s,s) (+ zero/loop terms), f_RC = H(i,s)-H(s,s),
f_CR = H(s,i)-H(s,s), f_CC = H(s,s), each H within eps of w*lambda_j1*lambda_j2, w = 1 - (loop)/p, and
lambda_i - lambda_s = (m-2i)/b = |R_i|/b, lambda_s = (b-m)/b. So f_RR <= ((m-2i)/b)^2 + 4eps + O(1/p),
f_RC, f_CR <= ((m-2i)/b)((b-m)/b) + 2eps + O(1/p), f_CC <= ((b-m)/b)^2 + eps + O(1/p); summing,
E q <= tau(P1) tau(P2) + c*eps + O(1/p) + [1/(4(m-1)) in the mixed cases], tau_M = rho_i, tau_B = sigma_i
with alpha(m-2i)/b = rho_i and (1-alpha)(m-2i)/b + kappa(b-m)/b = sigma_i. My constant c: 4 alpha^2 for MM,
4 alpha(1-alpha) + 2 alpha kappa <= 4 for mixed; at most 4+4+1 weighted, so c <= 4 after using alpha + (1-alpha) = 1
and kappa <= 1 [to be checked against the report's 4eps + 3/p and 10eps].

## 3. Concentration plan and expected cost [P sketch]

Replace (V, T0) by independent colours: each letter of E in V with prob alpha, each letter of C in T0 with prob
kappa (Z handled the same way for E3: each letter of C in Z with prob z/(b-m)). The exact law is the independent law
conditioned on |V| = a, |T0| = k; since a and k are the integer means, each is a mode of its binomial, so
Pr[. | match] <= (m+1)(|C|+1) * P_ind[.] for E1, E2 (and (|C|+1) for the Z-colouring alone in E3).
- E1: q changes by <= 2/p per colour, at most 2p letters on a line matter: sum of squares <= 8/p; McDiarmid one-sided
  exp(-2 t^2/(8/p)) = exp(-p t^2/4), with t = eps = p^(-1/10): exp(-p^(4/5)/4). Union: s-1 lines (one per depth for a
  fixed root) times 4 type pairs; S's "every line" (Q^2 p per depth) is also affordable. Mean shift under the
  independent law vs exact law is O(1/m + 1/(b-m)).
- E2: |R_i ∩ V| is exactly hypergeometric under the match; |T0| = k exactly, so the background count needs no
  concentration in T0. Cost 1/b per colour, tail exp(-2 eps^2 b), negligible.
- E3: L(Z) has mean (z)_3/(b-m)_3 * L(C^3 part) <= (z/b)^3 w + O(eps); costs = atom masses; sum of costs <= 3w,
  max cost O(b^(-1/2)), so sum of squares O(b^(-1/2)) <= O(1/p) as b >= p^7.
Expected total: Phi of the form (m+1)(b-m+1) * (#tests) * exp(-c p^(4/5)), with #tests polynomial in b (b^23 triple
tests), so the shape b^24 exp(-p^(4/5)/4) is what I expect for the line part, with a larger exponent for E3.

## 4. Where I expect the sketch to fail [J]

1. The mixed-type correction: S says the joint probabilities "differ from the products by O(1/m + 1/(b-m))" without a
   sign; for (M,B) and (B,M) it is POSITIVE (a(m-a)/(m(m-1)) > alpha(1-alpha)), so an "upper bound by the product"
   argument would be false as stated; harmless only because 1/(4(m-1)) = O(1/b) is absorbed.
2. Lemma 1's use of the good-root tests: (3) must hold at deadline pairs (i,s) and (s,i) as well as (i,i), (s,s), on
   the very line the trial uses at depth i (not only lines "fixed before the root"). This is the step most likely
   to be stated loosely; the trial's line depends on u mod p^i, which is fine only because the tests include all lines.
3. The line itself (S §2 lines 121-127): slopes Q^(-i-1)(2u, 3u^2) = Q^(-i-1)(4, 12) need u == 2 mod p and the
   derivative k u^(k-1) p^i t mod p^(i+1), valid for i >= 1; the digit's bin is fixed by the earlier word. I expect
   it to hold; real instances must confirm it (my item 6).
4. Zero: 0 is in C, possibly in T0 or Z; the tests' S_s omit 0. Each such term costs <= 1/p or 1/b; a missed zero
   term would be a wrong constant, not a failing step.
