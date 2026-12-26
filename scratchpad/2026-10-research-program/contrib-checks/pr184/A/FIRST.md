# PR 184, referee A: first note

Written AFTER the first full read of NOTES.md (the assignment's reading order put the contribution before this note;
the brief's method asks for it before the proof: a breach of order, said here and in the report).

Statement in my words: for fixed a, c, z, kappa >= 0 with V = a+c+z+kappa < min(2/3, 1-c, (6-4a)/7) there is eta > 0
(depending on the four numbers only) and b0 such that for every admissible b >= b0, every class mod b-1 of I_b and A_b,
and every G: words -> C with |G| <= 1, |E_n G(cube word, square word, root word) - E_unif G| <= 2 N^(-eta).
Quantifier order: eta, b0 before b, the class, G.

Refutation would need: one class (or A_b) and one subset of words with probability off by N^(-o(1)) at large b; e.g. a
rational structure (n divisible by b^s, or by a large prime-power) forcing zeros in the cube word. Estimate:
n = 0 mod b^s forces the low 3s digits of n^3 to zero; this moves probability by about b^(-s) only when
s > L - A/2, i.e. by at most N^(-1+a/2): far below N^(-eta). Consistent.

Weakest places expected: the endpoint and truncation errors of the Poisson/stationary-phase step (5); the size and sign
of the fourth derivative on the whole dual interval (b-dependence); the passage from a sup bound over frequencies to a
sum over N^(V+2 eps) frequencies (counting and aliasing); the class indicator; the small-|r| square frequencies.
Small exact cases: none can test the theorem (b <= 30 gives N^(-eta) > 1 for any plausible eta); the analytic estimates
(2)-(6) can be tested in floating point at N = 10^5..10^7.
