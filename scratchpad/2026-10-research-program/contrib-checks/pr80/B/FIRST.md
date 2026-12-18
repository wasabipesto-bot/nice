# PR 80 (six-classes), referee B: first notes, written before reading the proof

## The statement in my words
For every m = b − 1 with m > 16,000,000, 5 ∤ m, m ≢ 2 (mod 4); for every digit 1 ≤ x < m with X = x³,
g = gcd(x², m) and an integer A with Q·X = g·m·A ± T where (g, Q, T) is one of
(3,1,9), (4,1,8), (4,2,16), (4,1,16), (7,1,49), (8,1,64);
for EVERY integer a (negative included) there exist integers i < j in [a, a + 49m/500) with Z(i) = Z(j),
Z(k) = ⌊b·{F(k)/m}⌋, F(k) = X(C(k,2) + k/m + 1/m²) (XII16 §1),
unless (row, shape of m) is an excepted pair: (3,1,9): m = 3P or 3·2^i; (4,1,8),(4,2,16): 4P, 8P, 2^i, 3·2^i;
(4,1,16): 4P; (7,1,49): 7·2^i; (8,1,64): none. P prime, i ≥ 0.
Equivalently: outside the exceptions, every run of consecutive positions on which Z is injective has length
< #(integers in [a, a+49m/500)) = ⌈49m/500⌉ (both cases of integrality agree).
Consequence via (E): J ≤ ⌈49m/500⌉ − 1, K ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉ (needs ⌈49m/500⌉ + 5 < ⌈m/10⌉,
i.e. m/500 > ~6: fine for m > 1.6·10⁷).

It is CLASS-CONDITIONAL: it says nothing about digits outside these classes, so below the threshold of the
classification (Theorem S at 10¹⁴ via joint-cutoff, 9·10¹² if PR 76 holds) it closes no base by itself.

## What would refute it
A modulus m in range, outside the excepted shape for that row, a class digit x, and a window start a with Z
injective on [a, a + 49m/500). Most likely places: shapes adjacent to the exceptions where one wall divisor is
missing or too big: 3·P·2^k (k ≥ 2), 3·P·q, 12P, 24P, 16P, 4·P·3, 8·P·3, 9·2^i (g = 3? impossible: v3(m)=1 forced
for g=3; g = 4 at 9·2^i possible), 7·P, 7·2^i·3, 7·2^i·q, 8·P (g=8: v2(m)=3 exactly), prime powers P^k·G,
balanced products G·P·P′ with P ≈ P′, m with only small prime factors (many divisors, few large ones).

## Exact tests
Own C program: class digits by CRT of cube roots of ±T/Q modulo g·m (selecting gcd(x², m) = g), Z by the
recursion N(k+1) = N(k) + X(k m² + m) mod m³ in 128-bit, longest Z-injective run by a last-occurrence
two-pointer over long stretches incl. negative k (all starts in the stretch), and sampled starts far away.
Controls: excepted shapes (3P, 4P, 8P, 2^i, 3·2^i, 7·2^i) must show runs ≥ 0.098m for some digits; the exact
run's ends (g = 3 at 3P, g = 4 at 4P/8P) reproduced at a few bases ≤ 1.6·10⁷ against end-run lengths.

## Where I expect a proof of this shape to be weakest
The choice of the divisor D for EVERY m outside the table (a small cofactor q beside a large prime; m with only
small primes where no D gives N = m/(gD) both large enough (H ≥ 2(c+2)²) and the spacing small); the
uniformity of the wall bound in the size of m just above 1.6·10⁷ (XII16 L₀ needed 1.02·10¹⁰); the zero-residue
case H | a₀; the scaled placement; the q·D = 2 pitfall (pairs c ∓ qD, c ∓ 2qD false).
