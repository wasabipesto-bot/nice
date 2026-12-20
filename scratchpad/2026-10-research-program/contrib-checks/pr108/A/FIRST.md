# PR 108 (o8), referee A: first notes, written before reading the proof (head and §1 setup only read)

Statement in my words. For every prime P with 1,890,000 ≤ P < 200,000,000, put m = 8P, b = m + 1. For every digit
x with 1 ≤ x ≤ m − 1 (x = 0, m handled by [C12] trivially) that is NOT in
𝒦₈ = {x : gcd(x², m) = 4 and x³ ≡ 8, −8, 24 or −24 (mod 4m)},
both ends satisfy J(x) < .5994P and K(x) < .5994P (J, K as in XII2 §0: the largest v ≤ L − 1 such that the 2v
low b-adic digits of x²/m², −x³/m³ are distinct; K the analogue on forced high digits).

Refutation: one prime P in range and one digit x ∉ 𝒦₈ with an end ≥ .5994P (e.g. ≥ E = ⌈2997P/5000⌉).

Small exact tests: the statement itself cannot be tested exactly at small P (the claim is only for P ≥ 1.89e6, and
the ends are long, ~0.06m); exact ends at a few P near 1.89e6 are B's job. Testable here: the enumeration of the
families (root counts, multiplicities) against brute force at small P, the certificate logic (a collision inside the
windows forbids an end ≥ E) against exact ends at small analogues, the rational margins at P = 1,890,019.

Expected weak points: (i) the reduction of even x to finitely many families — a lost family (a sign, a residue of
Q mod 4, a lift mod 4m) is invisible to the computation; (ii) the certificate windows: off-by-one at the window
edges, carries at the leading/trailing positions, leading zeros on the high end; whether the hit is checked on both
ends; (iii) the margin of the Fourier bound at the smallest P (the constants .5994 vs 2997/5000 are close); (iv) the
run record: no clean full run of the corrected program.
