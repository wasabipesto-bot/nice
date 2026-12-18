# PR 78 (nine-translates), referee B: statement before reading the proof (2026-12-18 12:52 UTC)

## Statement in my words
For all integers m > 16,000,000 with 5 ∤ m and m/9 an integer that is composite and has a prime factor p ∉ {2, 3};
for all digits 1 ≤ x ≤ m − 1 with gcd(x², m) = 9; for all (Q, T) in {(1,27),(1,54),(2,27),(2,54),(3,27)}, e = ±1 and
integers A with Q·x³ = 9mA + eT; for ALL integers a (negative included): there exist integers i < j in
[a, a + m/12) with Z(i) = Z(j), where Z(k) = ⌊b·{F(k)/m}⌋, F(k) = X·C(k,2) + X·k/m + X/m², X = x³, b = m + 1.
Consequence by (E) of XII16 §1: J(x) ≤ ⌈m/12⌉ − 1, K(x) ≤ ⌈m/12⌉ + 5.
It is CLASS-CONDITIONAL: it says nothing about digits outside these five classes, and it classifies nothing.

## What refutes it
One admissible (m, x, class, a) and a run of ⌈m/12⌉ consecutive positions a, …, a + ⌈m/12⌉ − 1 on which Z is
injective. Equivalently: the longest Z-injective run (anywhere) ≥ ⌈m/12⌉.

## Exact tests
- Z exactly: r(k) = X·(C(k,2)m² + km + 1) mod m³, Z(k) = ⌊b·r(k)/m³⌋; incremental second differences; validate
  against big-integer division.
- Digits: x = 3y with Q·27y³ ≡ eT (mod 9m) ⇔ (m/3) | Q·y³ − e·T/27; enumerate y by CRT of cube roots.
  Note: (Q, T) = (3, 27) forces 9y³ = mA ± 3 with 9 | m: impossible, so that class is empty (to confirm by code).
- Longest injective run by a two-pointer sweep with a bitset over a contiguous block of starts around 0 (both signs)
  and at random far starts; all starts over a full period only at small m (below the range, information only).
- Shapes of m/9: 2P, 3P, P·P′, P², 2^i3^jP, large·small, many small primes; m even and odd.

## Where a proof of this shape should be weakest
- The certificate choice when D (2,3-part of m/9) = 1 or tiny, and H small (H ≤ 1333 branch): m/9 = P·P′ with both
  primes large, m/9 = P², m odd.
- Uniformity over a: a congruence-based wall exists in every window only if its modulus (N ~ m/D) fits in m/12,
  i.e. D ≥ 12-ish or a second mechanism; the "zero residue" case.
- m just above 1.6·10⁷ where size conditions (H·something ≤ m) are tightest.
