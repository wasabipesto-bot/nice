# PR 98, referee A: before reading the proof (05:50 UTC)

Statement in my words. For every integer m >= 16,000,000 with 5 not dividing m and m not 2 mod 4, every x with
1 <= x < m, g = gcd(m, x^2) > 1, and J(x) >= ceil(m/10) or K(x) >= ceil(m/10): there exist integers Q, A, tau with
Q x^3 = g m A + tau, gcd(A, Q) = 1, 1 <= Q <= 64, 1 <= |tau|/g <= 300 (tau a multiple of g). No upper bound on m.

What would refute it: one non-unit digit with a long end at some m >= 1.6e7 such that ||q X/(g m)|| > 300/m for every
q <= 64 (branch (ii) of C12.66 but not (i)).

Small exact tests: the ledger is finite (7 rows x directions x r); the analytic lemmas (sum of shifted Fejer kernels
over D residues = D^2/sin^2, sinc log-concavity, Poisson periodisation of the tent) can be tested numerically; the
determinant/separation lemma on random small data.

Where I expect weakness: (a) the per-alias payment on the exceptional line (alias numerators, parity shift for even D);
(b) "one peak per block" needing |P| <= B uniformly in the block and (2) at |2j| <= 64; (c) the tail beyond the blocks
and k > 64 on the line; (d) a margin under one part in a thousand; (e) completeness of the (L, N, r) list relative to
the proved caps; (f) §6's change of test (lattice covolume, main term).
