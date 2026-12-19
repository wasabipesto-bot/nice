# PR 104, referee B: FIRST (written before reading the proof, 2026-12-19 ~11:55 UTC)

Statement (L), my words. For every m = b-1 > 16,000,000 with 5 ∤ m, m ≢ 2 (mod 4); every digit 1 ≤ x < m with
X = x³, g = gcd(m, x²); every triple of integers Q, A, τ with Q·X = g·m·A + τ, where (g, Q, |τ|/g) is one of
(3,1,6), (4,1,6), (9,4,3); unless m has the excepted shape of its row (3P; 4P, 8P, 2^i; 9P; P prime):
for EVERY integer a (negative included) there are a ≤ i < j < a + 49m/500 with Z(i) = Z(j),
Z(k) = ⌊b{F(k)/m}⌋, F(k) = X(C(k,2) + k/m + 1/m²). Consequence via (E): J ≤ ⌈49m/500⌉ − 1, K ≤ ⌈49m/500⌉ + 5 < ⌈m/10⌉.

Refutation: an admissible (m, x) off the exception shapes and an a with Z injective on [a, a+49m/500);
or exact J or K ≥ ⌈m/10⌉ at such x.

Small exact tests: the local statement is about Z only, so it can be tested at any m of the shapes,
including m below 16,000,000 (the hypotheses of the engine theorems are about H, c, R, not m directly);
noncube X allowed in the engines. Exact J, K by digit computation at real bases just above 1.6e7.

Expected weak points: (i) the exhaustion at the smallest m of a shape (balanced factors U = P·P′, P², 7P,
where H = U/D is smallest relative to m); (ii) shapes with tiny odd part (4·2^j·U with U small composite)
between the engine of §2 and of §3; (iii) the sign/position conventions (negative k, the +5/+6 at the high
end); (iv) the synthesis: whole-base exclusions of 3P/9P etc. used below their recorded P ranges.
