# R3, FIRST.md (written before opening any check report; clock 03:49 UTC 2026-12-28 by date -u)

## What O§3.2 to §3.4 prove, and for what

Setting (O§2): y uniform mod p^i in one unit class mod p; two words V_{2,i}, V_{3,i} of i base-b digits
each; bins = residues mod R; nu_i f = E_y[ 1_ret(y) * prod_c F_c(k_c) * f(S) ], with 1_ret = "2i letters
distinct, nonzero, each bin used <= floor(p/2) times", F_c(k) = p^k/(m_c)_k below the cap, 0 above,
m_c = p - 1_{c=0}. Block m = floor(i/100), cut r = i - m, refresh l <= h top digits of each word.

- O§3.2 (1): for ANY complex G(x) (x = y mod p^r, i.e. a function of the 2r lower letters) and ANY phi(W)
  (W = the two top-m words), both of modulus <= 1: |E G(x)(phi - Pi_l phi)(W(y))| <= p^(-i/400).
  Uses of the test: only |G|, |phi| <= 1 and the product form G(lower) * phi(upper). Nothing about weights.
- O§3.3: the weighted integrand 1_ret * prod F_c(k_c) * 1[U in S] is rewritten as
  4^i 16^(2i) E_{signs, Z}[ G_sZ(lower) phi_sZ(upper) ] with |G|,|phi| <= 1, so (1) costs 4^i 16^(2i) p^(-i/400).
  Properties used:
  (a) the letter test is a product over letters of a per-letter condition (nonzero, not in U) plus pairwise
      distinctness; distinctness across the cut is produced by fair signs (prob 4^(-i) that the 2i distinct
      values carry the required signs, 0 if a lower letter equals an upper letter);
  (b) the weight is a product over bins of a function of the TOTAL count k_c = k_c^low + k_c^up only;
  (c) the weight sequence F_c(k) has F_c(0) = 1, F_c(k) >= 0, F_c(k) <= 3^k, so that the trigonometric
      density 1 + 2 sum_k F_c(k) 16^(-k) cos(kt) is >= 1 - 2 sum (3/16)^k > 0 and has moments
      E Z^k = 16^(-k) F_c(k) for all k >= 0 (zero above its degree, which encodes the cutoff);
  (d) sum_c k_c = 2i, so the moment factors multiply to 16^(-2i) whatever the bins: no per-bin factor.
  For general f: Taylor into mixtures of U-tests, cost e^(2t), absorbed for i >= d. epsilon_i = p^(-i/1000).
- O§3.4 (2): the projected quantity is E over the lower root at depth j = i - l and over two independent
  words uniform in their classes mod R^l (class fixed by the lower word); exposing letters low-to-high,
  each letter has a determined bin and p equiprobable values. Multiplying by the weight ratio, each
  allowed letter has mass p/(m_c - k_c) * 1/p and the number of allowed letters in the bin is exactly
  m_c - k_c, so the step multiplier is 1 below the cap and 0 above. Uses: the weight is a product of
  per-letter ratios depending only on the count in the letter's bin; the projection is test-independent.

## What the markers step needs (to be checked)

Test: 2i letters distinct and all in F (|F| = 2s, F avoids 0 and I, each bin of F has m_c <= .21p).
Weight G_c(k) = prod_{j<k} p/max(m_c - j, .01p) for k <= m_c, 0 above. Only f = 1.
(a) holds: "in F" is a per-letter condition; distinctness by signs. (b) holds. (c) needs a new base:
G_c(k) <= 100^k, base 512, 2 sum (100/512)^k = 50/103 < 1. (d) holds: cost 4^i 512^(2i) = 2^(20i).
Combined: 2^(20i) p^(-i/4000) <= p^(-i/10000) iff p^(3/20000) >= 2^20, i.e. p >= 2^(400000/3): a
condition on p only, at every depth where the unweighted error holds (i >= d_0).
Step multiplier under the final-pair projection: r/p allowed values times ratio p/max(r, .01p) gives
r/max(r, .01p) <= 1 (r = m_c - k_c = remaining F-letters in the bin), the cube letter conditionally on the
square letter likewise (independent words; r updated). So M_i <= M_{i-1} + p^(-i/10000); the multiplier
is NOT 1 here (it is < 1 when r < .01p), which is why only an upper bound results.
Start: weight <= 100^(2i) pointwise gives M_{d_0} <= 100^(2 d_0) = exp(O(p^(2/5))) = exp(o(s)).

## Where I expect weakness

- Whether the unweighted error input is quoted for l = 1 at every i > d_0 (needs l <= m_0 - something).
- The final weight at depth s: every bin used exactly m_c times only because |F| = 2s; the per-letter
  average and its monotonicity in m_c (smaller bins must give a smaller average, not a larger one).
- That P_F is the expectation of the test at depth s under the same root law as the measure.
- Nothing in the step depends on F beyond m_c <= p; I expect it to hold uniformly in F.
