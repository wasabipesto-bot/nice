# PR 78 referee A: first notes (written 2026-12-18 ~12:55 UTC)

Note (own breach): I read NOTES.md in full (including the argument sketch) before writing this file; the brief asks
for it before the proof. Recorded in the report.

## Statement in my words

For all integers m, x, A, e, Q, T, a with: m > 16,000,000; 5 ∤ m; 9 | m; m/9 composite and having a prime factor
p ∉ {2, 3}; 1 ≤ x < m; gcd(x², m) = 9; e ∈ {±1}; (Q, T) ∈ {(1,27),(1,54),(2,27),(2,54),(3,27)};
Q·x³ = 9mA + eT — there exist integers i < j with a ≤ i < j < a + m/12 and Z(i) = Z(j), where b = m + 1,
X = x³, F(k) = X·k(k−1)/2 + Xk/m + X/m², Z(k) = ⌊b·{F(k)/m}⌋ (XII16 §1), for all integers k incl. negative.
Consequence via XII16 (E): J(x) ≤ ⌈m/12⌉ − 1, K(x) ≤ ⌈m/12⌉ + 5.

## What would refute it

A modulus m in range, a class digit x, and a window [a, a + m/12) on which Z is injective. Or a shape of m in the
claim for which the written divisor choice (D, H) violates a Lean hypothesis (H ≥ 7, H prime to 6, D ≥ 2,
H ≤ 1333 ⇒ (2|D or 3|D) and gcd(H, D) = 1; 2 | D ⇒ X odd).

## Small exact cases

Real moduli 1.6·10⁷ … 10⁹ in each branch: H ≤ 60, 61 ≤ H ≤ 1333, H ≥ 1334 (w ≠ 0 and w = 0), the D = 1 branch
(m/9 prime to 6: P·P′, P²). Class digits x found by solving Q·x³ ≡ eT (mod 9m) with gcd(x², m) = 9. Windows a
random and some negative a.

## Where weakest

The written divisor choice (not in Lean); whether Lean's Z equals XII16's Z at negative k; whether the Lean
theorem's hypotheses (Bézout certificates) are really satisfiable for every m in the claim; the w = 0 branch;
placement bounds at m just above 1.6·10⁷ (D·H = m/9 ≈ 1.78·10⁶).
