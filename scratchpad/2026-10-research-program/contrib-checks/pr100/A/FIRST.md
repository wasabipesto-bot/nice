# PR 100 referee A: before reading the proof

Statement (own words). For every integer m >= 16,000,000 with 5 does not divide m and m != 2 mod 4, every x with
1 <= x < m and g = gcd(m, x^2) > 1, put X = x^3, d = gcd(m, X). If some end J(x) or K(x) is >= ceil(m/10), and there
exist integers Q, A, u with Q*X/g = m*A + u, gcd(A, Q) = 1, 1 <= Q <= 64, 1 <= |u| <= 300, then (g, d, Q, |u|)
belongs to the table at the head of PROOF.md (7 (g,d) rows with step and per-Q caps on t, plus (Q,t)=(6,12) at g=4,
d in {4,8}).

Refutation: an (m, x) in range with a long end and a cube relation (1) whose quadruple is outside the table
(e.g. a (g,d) pair not in the 7 rows, a Q not a multiple of the step, t above the cap).

Small tests: the complete data below 16e6 (elines, exact run) as controls of the pattern only (the hypotheses
need m >= 16e6). The finite computation: enumerate all (g,d,Q,t) inputs (claimed 43,456), recompute O of (2)
exactly / with directed bounds, and the elimination of §4.

Expected weak points: the origin bound (2) (sinc lower bound, tail beyond 4096 integrated), whether NB's clipped
inequality used its own origin estimate anywhere else; the vanishing polynomial test (§4/§5): the zero polynomial
cases and parity sieve; the "preceding upper bound" ordering (circularity); the number 14,617,908 < 16e6.
Also whether Q in (1) is taken minimal / whether several (Q,u) for one x matter (the conclusion is for every
such (Q,u), so every relation must be handled).
