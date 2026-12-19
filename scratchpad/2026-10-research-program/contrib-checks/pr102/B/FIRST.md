# PR 102, referee B: first notes

(Written at 06:12 UTC, after a first reading of `PROOF.md`: the statement and the proof are in one file and I read
it whole before writing this. Deviation from the brief's order, recorded in the report.)

Statement, every quantifier. For every m with 16,000,000 ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), every digit 1 ≤ x < m with
g = gcd(m, x²) > 1, d = gcd(m, x³), and every integer triple (Q, A, u) with Q·x³/g = m·A + u, gcd(Q, A) = 1, t = |u| > 0,
such that (g, d, Q, t) is in the 7-row input table (+ (4, d, 6, 12) for d = 4, 8): IF J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉
THEN (g, Q, t) is one of the eleven classes or (3, 1, 6), (4, 1, 6), (9, 4, 3).

Refutation: one real (m, x) in range with an in-table quadruple outside the eleven and the three residuals and an
exact end ≥ ⌈m/10⌉.

Small exact tests: exact ends from the definitions of [C12] at real moduli of every shape for digits of the 161
excluded triples; the §5 family m = hN, x = z + aN directly (every residue of N mod 4h³); the §5 identities in
exact rationals; the arithmetic of §2 (B, e, e±, Z, r(i, j)) and (5).

Expected weak points: the transfer of NB's joint prime-power bound to the progression (modulus changes from m/d to
m/e); the lift/address bookkeeping of the §5 certificate (whether each real digit lands in a certified case); tight
margins (.00266); the residual triples, where the end-length law (g − 2Q)/(g·t) puts the longest ends at 1/12, 1/18,
1/27 of m, so no argument with a 1/10 bar and losses of order f can be very far from failing.
