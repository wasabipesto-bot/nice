# PR 82 (seven-dyadic), referee B: first notes (written before reading the proof's argument in detail)

Statement. For every i with 22 <= i <= 43, m = 7*2^i, b = m + 1, and every digit 0 < x < m: the high end K(x) and the
low end J(x) of [C12] (XII2 §0) are both < L' = ceil(.092 m); moreover both are < E = ceil(.09 m) except possibly the
low end of x = 122,067,316,497 at i = 36. Since 2(L' - 1) < m/5 <= L = ceil(b/5), and the endpoints 0, m have tiny
ends (XII5 §0), no two-run word [a]^u[c]^v (u + v = L, u <= K(a), v <= J(c)) is nice in these 22 bases.

Refutation: one digit x (any residue, any row, either end) at one of the 22 exponents whose labels (forced digits)
are pairwise distinct over a window of length L'. Or a coverage hole: the row 7*2^i with i <= 21 not inside the exact
run (b <= 16,000,000), or i = 44 not inside C12.53 (m >= 10^14).

Small exact tests: all digits at 7*2^i for i <= 23 by brute force over the label sets (my own program, labels by
mixed-radix arithmetic validated against big-integer long division / b-adic inversion at small bases). At i = 22, 23
this tests the claim itself with no analysis; at i <= 21 it is a control of the necessary list (which digits reach
ceil(.09 m), and are they in the list (1) u (2)?).

Weakest points expected: (i) completeness of the necessary list (the Fourier selection: subgroup masses, the caps
u_k, the inversion constants 164 / 46 and the even-r bounds), which fails silently; (ii) the two-centre step for
d = 7 at qD = 2 (the XII16 pair-choice pitfall) and its size conditions at i = 24; (iii) the special low end at
i = 36 (an end that needs L' rather than E); (iv) the row restriction g <= 11 (period m/g >= E - 4).
