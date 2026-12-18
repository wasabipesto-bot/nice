# PR 82 (seven-dyadic), referee A: before reading the proof

Written after reading only the claim paragraph of PROOF.md and the assignment.

Statement. For every i with 22 ≤ i ≤ 43, b = 7·2^i + 1, m = b − 1, E = ⌈.09m⌉, L′ = ⌈.092m⌉: for every digit
0 ≤ x ≤ m (x a digit of the square/cube label sequences in the sense of XII2 §0 / XII5), the high end and the low
end of x (the longest run of positions, adjacent to the radix point, on which the labels of the square digits and
the cube digits are pairwise distinct) both have length < L′; and every end has length < E except possibly the
low end of x = 122,067,316,497 at i = 36. Consequence: no nice two-run number [a]^u[c]^v (a ≠ c, a ≠ 0) in these
22 bases, because u + v = ⌈b/5⌉ and 2(L′ − 1) < m/5 forces one of u, v ≥ L′.

What would refute it: a single digit x in one of the 22 bases with an end ≥ L′ (or, for the stronger sentence,
≥ E other than the named one); i.e. a digit missing from the necessary list whose end is long, or a listed digit
whose window has no repeated label. Also: an error in the reduction (u + v vs 2(L′ − 1) at the 22 m), or the
range 7·2^21 / 7·2^44 boundaries not covered by the recorded results.

Small exact tests: all digits at m = 7·2^i for small i (i ≤ 12 by exact long division, to ~21 by label formulas)
against the bar ⌈.09m⌉: which digits reach it, and does the list rule (§§1–4 of the proof) contain all of them;
the exceptional end at i = 36 by exact long division or exact label formulas; label formulas against big-integer
division at small m.

Expected weak points: completeness of the necessary list (the subgroup/frequency inequality costs at the smallest
m = 7·2^22 where margins are thinnest; the two-centre step with the step m/28 and the (2,6) multiplier choice, where
"q·D = 2" style mistakes are known to occur, see XII16 §0 item 2); the size bound on |t| in the congruences that
generate the list; the 7 | y row (Z divisible by 7, d = 7) where the cube labels have a different period.
