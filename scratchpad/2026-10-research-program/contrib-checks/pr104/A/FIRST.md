# PR 104, referee A: statement before the proof (written 2026-12-19 ~11:55 UTC)

Statement (L), my words. For every integer m > 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), b = m + 1, every digit
1 ≤ x < m, X = x³, g = gcd(m, x²), and every triple of integers (Q, A, τ) with Q·X = g·m·A + τ where
(g, Q, |τ|) ∈ {(3,1,18), (4,1,24), (9,4,27)} (no gcd(Q, A) condition), unless m is of the excepted shape of that
row (3P | 4P, 8P, 2^i | 9P, P prime): for every integer a there exist integers a ≤ i < j < a + 49m/500 with
Z(i) = Z(j), Z(k) = ⌊b·{F(k)/m}⌋, F(k) = X·C(k,2) + X·k/m + X/m² (all integers k, negative included).
Consequence via XII16 (E): J(x) ≤ ⌈49m/500⌉ − 1, K(x) ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉.

Refutation: a base m of admissible shape (not excepted), a digit at one of the triples, and a window of
⌈49m/500⌉ consecutive k on which Z is injective; equivalently an exact end ≥ ⌈m/10⌉ at such a digit.
Or: an admissible m whose odd/cofactor part U has a shape for which no factor choice D, H in §4 meets (2)/(3).

Small exact tests: (2)/(3) at the smallest admissible m of each shape; `placed` hypotheses on small m (noncubes
allowed: X any integer with qX = mB + Gh); window repeat search by brute force at moderate m (10⁵–10⁷) for
digits at the triples and for synthetic X.

Expected weak points: (i) the shape exhaustion — U with all prime factors large but U not prime (P·P′, P²),
U with small prime factor 7, 11, … where H = U/D might be too small, the 2-power row with small odd part;
(ii) "c = 4|h|+1" against 4|h|b ≤ cm (needs b ≤ m(1+1/(4|h|)), fine) and the window length 3cqD + H vs 49m/500
when D is large (D close to √U); (iii) Lean Z definition sign/offset for negative k (Int floor/mod);
(iv) the synthesis: the 9P row's recorded range (C12.13 from P ≥ 4,775,437; m > 16·10⁶ gives P ≥ 1,777,778:
hole 1,777,778 ≤ P < 4,775,437 unless a bridge covers it); likewise 3P (C12.16 from 3,700,000 with bridge, need
P ≥ 5,333,334: ok), 4P (C12.32 from 4·10⁶, need P > 4·10⁶: ok), 8P (C12.34 from 2·10⁶, need P ≥ 2,000,000: ok),
2^i (C12.37 range?).
