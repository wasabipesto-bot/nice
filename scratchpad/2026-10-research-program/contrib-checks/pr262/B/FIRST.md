# Referee B, pull request 262: what I expect, from the record alone

Written before reading the contribution beyond the statement in `NOTES.md` lines 1 to 85. Sources: C4.36 §2, §3.4,
§4 to §6 (`offset-words/NOTES.md`), C4.44 §2, §§3.1 to 3.3 (`low-sampler/NOTES.md`), entries C4.45 to C4.52, C4.61,
C4.62 of `EXPERIMENTS.md`. Index of the pull request: i the SHORTER depth, step i -> i + 1, j = i - n, h = n + 1 new
pairs (the record writes i for the longer depth and j = i - h; same j).

## The objects

- b = pR, gcd(p, R) = 1. **Original roots at depth l**: y = a0 + p*a, 0 <= a < p^(l-1) (l = 0, 1: one root), uniform,
  so the normalisation is p^(l-1) (C4.36 §2: y uniform mod p^l given y = 2 mod p; C4.44 §2: N = p^(s-1) roots).
  Words V_(e,l) = R^l*(c_l*y^e mod p^l), R^l c_l = 1 mod p^l, e = 2, 3; digits base b from the units, zero kept; the
  path d is the 2l letters (square digit, cube digit) at positions 0..l-1. The words reduce compatibly: V_(e,l') mod
  b^l = V_(e,l) for l <= l' (unique integer in range, 0 mod R^l and y^e mod p^l), for ANY inverse c_l' of the right
  modulus; so the long path agrees with the lower path through 2j letters whenever both inverse conditions hold.
- **Mass** W_l = mass(d, 2l): zero for a zero letter, a repeat, or a bin used more than floor(p/2) times; else
  prod_c p^(k_c)/(m_c)_(k_c), m_0 = p - 1, m_c = p. Sequentially: the product over the 2l letters of p/(m_c - k_c)
  with k_c the earlier uses of that letter's bin, zero at the first illegal letter (C4.47, C4.49: rates).
- **Measure** nu_l f = p^(-(l-1)) * sum_a W_l(d_a) f(d_a) (natural subtraction in the exponent).
- **Tests** (pull request 258's family, used as a statement here): bins c mod R at deadlines t = 0..s (H = (1/p)
  #{letters of bin c in S_min(l,t)}, weighted centre lambda_min(l,t)), ordinary words (R^n classes) and narrow words
  (R^(n+1) classes) on 0 <= x < b^n, deadline s, weight 1/|W| on words with n distinct digits all in S_l, centre
  lambda_l^n; b^40 extra slots, `vacant` padding with delta = 0. S_l: nonzero letters not on the first 2l letters;
  lambda_l = 1 - 2l/b. delta_(z,l) = H_(z,l) - u_(z,l).
- **Potential** V_l(t) = sum over slots z and sigma = +1, -1 of exp(sigma t delta_(z,l)); each slot once per sign
  (padding included: a vacant slot contributes 2). **Discrepancy** D_l = max_z |delta_(z,l)| at the SAME root, all
  slots, extras included.
- **Signed term** (C4.52): T = sum_(z, sigma) nu_j[ E_draw[ J_n * e^(sigma t delta_(z,i)(S_-)) (e^(sigma t Z) - 1) ] ]
  with the continued draw (C4.51) of n + 1 pairs from the depth-j path (each letter uniform among the spare letters of
  the bin fixed by the next divisibility condition, square before cube, no cap kill), J_n survival of the cap through
  the first n new pairs, Z = delta_(z,i+1)(S_+) - delta_(z,i)(S_-). Since e^(x)(e^(y) - 1) = e^(x+y) - e^(x), each
  term is a formal exponential polynomial in t with rational coefficients: exactly computable.

## The one-step inequality (6) I expect

nu_(i+1) V_(i+1)(t) <= nu_i V_i(t) + (C/b) nu_j[(1 + |t| D_j) V_j(t)] + 2E, E >= 0, E^N <= p^(-i), N = 1000 (fixed,
n = 800) or 1000(A + 1) (growing); 0 < t <= p^0.26 (C4.44) or C_* p^(1/4) (C4.36); C = C_n = exp(O(n^2)) in the record,
independent of the number of tests (the sum over z, sigma of e^(sigma t delta_j) IS V_j, so no count factor); D_j
inside nu_j, read at the root; no factor 2 for signs (both signs are in V_j). Error term: the two projection errors of
C4.48 at depths i, i + 1 (record's 2 eps_(i-1)).

From C4.52 (V_(i+1) <= V_i + T + 2E) and a per-slot Taylor bound (pull request 260:
|E[J e^(th delta_i)(e^(th Z) - 1)]| <= e^(th delta_j) K (1 + |t| D)/b, at each root, |t| small) the bound on T is a
sum: T <= (K/b) nu_j[(1 + |t| D_j) V_j]. Nothing else should be needed.

## Where I expect a formal statement to fall short

1. The per-slot hypotheses: ChargeBound with M >= 4 (narrow words have letter mass up to 4/p), arity <= n, and in the
   fine branch (W > 0, D_j < 1/10) Balanced / WordTests / Windows / distinct / aligned. These must come from 258 for
   EVERY slot at EVERY root, extras included; the extras need their own hypothesis (Ready at i).
2. aligned: an ordinary-centred test with a deadline <= i drifts with no loss (C4.52 (iii)); word tests have deadline
   s, so i < s is needed; bins must carry the weighted centre.
3. The measure: index p^(l-1) with natural subtraction (l = 0 and l = 1 coincide: a mutant p^l vs p^(l-1) cannot fail
   at l = 0), the sequential mass against the bin product, and `original` for every split width and inverse.
4. The temperature: |t| <= p^0.26 from the schedule needs (1 + K/b)^s <= e^(Ks/b) <= p^(1/800) from 8s <= b and
   K <= ln p/100; then |t|^3 <= p and ((n+1) 2n(M+1))^2 <= p for Small. The depth cut i >= p^(2/5).
5. Exchanging the signed sum and the average (finite sums: exact), D_j and V_j at the same root as the draw's start;
   the padding counted in V_j but contributing 0 to T (so "padding left out of V_j" cannot fail an upper bound).
6. Sizes: C = coeff 800 4 near 10^775: (6) is vacuous at every reachable size; the hypotheses
   ((n+1)2n(M+1))^2 <= p and ln p >= 76,140,000 exclude every enumerable case. What can be evaluated exactly: the
   identities (mass, original, agreement, the two orders of summation), and the inequality of bound_T OUTSIDE its
   hypotheses (where it should hold with enormous room, and its mutants with a factor 2 or p^j can be made to fail only
   on the identities, not on a bound with room 10^775).
