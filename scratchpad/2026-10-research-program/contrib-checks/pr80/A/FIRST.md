# PR 80 (six-classes), referee A: statement before reading the proof (written 2026-12-18 ~12:52 UTC)

**Statement in my words.** For every integer m > 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), b = m + 1, every digit
1 ≤ x < m with X = x³ and g = gcd(x², m), and every row (g, Q, T) of {(3,1,9), (4,1,8), (4,2,16), (4,1,16), (7,1,49),
(8,1,64)} such that Q·X = g·m·A ± T for SOME integer A (and that row's g equals gcd(x², m)): if m is NOT of the
exceptional form of that row, then for EVERY integer a (positive or negative) there exist integers i < j with
a ≤ i < j < a + 49m/500 and Z(i) = Z(j), where Z(k) = ⌊b·{F(k)/m}⌋, F(k) = X(C(k,2) + k/m + 1/m²).
Consequence via XII16 (E): J ≤ ⌈49m/500⌉ − 1, K ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉.
Exceptions: (3,1,9): m = 3P or 3·2^i; (4,1,8),(4,2,16): 4P, 8P, 2^i, 3·2^i; (4,1,16): 4P; (7,1,49): 7·2^i; (8,1,64): none.

Class-conditional: x is ASSUMED to be in the row; no classification of digits in 1.6·10⁷ < m < 10¹⁴ is supplied.

**What would refute it.** A modulus m > 1.6·10⁷ in the allowed congruence classes, not of an excepted shape, a class
digit x and a window [a, a + 49m/500) on which Z is injective. Near-misses expected at shapes adjacent to the
exceptions: 3·P·2^k with k ≥ 2 small (e.g. 12P), 9·2^i-type moduli for g = 3? (no: g = 3 needs v₃(m) = 1),
16P, 24P, 4·3·P, 7P, 7·2^i·3, 3·P·Q with P, Q both ≈ √m, 4P² etc.

**Small exact tests.** Lemma-level: pair identities and the two-pair criterion at small m (already tested in XII16).
Statement-level: the exact ends recorded by the exact run (ends_by_class.txt) just below 1.6·10⁷ at non-excepted
shapes; my own brute force of collision-free window lengths at moduli 1.6·10⁷ … 10⁹ for each class (sampled a),
and all a at small moduli (the statement is not claimed there, but the mechanism is).

**Where I expect it to be weakest.** (1) The choice of the divisor D for EVERY m outside the table: the wall
argument needs N = m/D large enough (N ≥ 2(4|τ|+2)²-type conditions) and the period N₀ (or N₀/2) ≤ ~0.098m minus
the span λ = O(r·Q·D); at m just above 1.6·10⁷ with D ~ m/10, λ = 6rQD could be large relative to slack
0.098m − N₀/θ. Shapes with small cofactor (m = g·2^i·P with i small, 3P·2^2 = 12P with N₀ = 4P/… ) are where the
slack is thin. (2) The zero-residue case (ω = 0), where the walls translate. (3) q·D = 2 (the false data form of
[W-D]). (4) Gaps between Lean (local identities) and the written choice of D (the global case analysis).
