# PR 114, referee B: before reading the proof

Statement (own words). For every k >= 353 with 4 not dividing k, b = 2^k, and for EVERY residue class r mod b-1
with r^2(r+1) = 0 (mod b-1) (the classes making up A_b), among n in I_b (len_b(n^2)+len_b(n^3) = b) with
n = r (mod b-1), the fraction whose combined digit word (all digits of n^2 and n^3, leading digits included) has
exactly b/2 digits < b/2 is >= 0.79/sqrt(b). Hence the same on A_b.

Refutation would be: one such k and class where the fraction is below 0.79/sqrt b (impossible to test directly at
k >= 353), or, more practically, a false lemma: an inverse estimate with a counterexample, an "envelope" bound on
|phi_f(t)| (or the two-digit product) exceeded at some t, a numerical margin at k = 353 that fails.

Small exact tests: the envelope against the exact phi_f(t) for b = 2^k, k small, on a mesh and at adversarial t
(dyadic, near b^-i, near 1/3, near carry points); the spacing / inverse lemmas on exact rationals; the true
proportion on A_b at k = 1,2,3,5,6 (expected ~ sqrt(2/(pi b)) ~ 0.798/sqrt b, so 0.79 is close to the limit:
at small k the true value may sit below 0.79/sqrt b, which says nothing against the theorem).

Expected weak points: (a) a two-digit envelope: |phi(t)| depends on all of t, not just two digits; any bound in
terms of digits a_{i+1}, a_{i+2} must handle the boundary (a_{i+1} = b/2-1, b/2, b-1 and carries from lower
digits); "dependence is one step" may hide a correlation through the third digit. (b) Inverse estimate with
radius depending on the denominator q: losses when q is large; constants at k = 353 are tight because
0.79 is within 1% of sqrt(2/pi). (c) The short-length ranges: the minor-arc bound may only use the edge D = 4096
positions, which at k = 353 (b huge) is fine, but the counting of h with small denominators must be uniform.
(d) Propagation from k = 353 to all larger k: monotonicity.
