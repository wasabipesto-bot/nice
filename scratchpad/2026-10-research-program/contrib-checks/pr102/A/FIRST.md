# PR 102, referee A: first notes (written after reading the head and §1 only once; the method asks for this
before the proof, and I read the proof in the same pass, so these notes are not "blind")

Statement, with every quantifier: for every m = b − 1 with 16,000,000 ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), every
x with 1 ≤ x < m, g = gcd(m, x²) > 1, d = gcd(m, x³), J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉, and every triple of
integers (Q, A, u) with Q·x³/g = m·A + u, gcd(Q, A) = 1, t = |u| > 0 such that (g, d, Q, t) is in the input table
(267 quadruples, 175 triples (g, Q, t)): (g, Q, t) is one of the eleven classes or (3,1,6), (4,1,6), (9,4,3).

What would refute it: a base m in range and a digit x with a long end whose relation (Q, A, u) lies in the table
outside the eleven and the three. Exact small tests: the divisibility of §1 (Lemma G steps), the identities of §5
(substitution x = z + a·N), the reduction modulo 4h³, the polynomial (5) on real digits.

Expected weak points: (a) completeness of the 199 rows against the table split by d; (b) the transfer of the NB
machinery (clip, joint prime-power slopes, exceptional line, rank-three tail) to the progression denominator
Z = m/e with Z₀ = M/e₊; (c) the r ≤ 2 diagonals, where the analytic route fails and everything rests on the
finite certificate; (d) whether the cover of λ = 1/m is closed at both ends and every residue (N mod 4h³, B mod h,
both signs and both ends) is enumerated.
