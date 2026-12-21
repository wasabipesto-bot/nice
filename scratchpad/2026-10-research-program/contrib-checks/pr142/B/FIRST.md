# PR 142 (unit-pairs), referee B: statement before the proof

## Statement in my words

`wide`: for every integer m ≥ 16,000,000, every x with 1 ≤ x < m and gcd(x, m) = 1, every Z ∈ ℤ with
m | x³ − Z³, put H = m / gcd(m, x − Z). If 65 ≤ H and either (|Z| = 1 and H ≤ 231) or (|Z| = 2 and H ≤ 159),
then in base b = m + 1 neither end of x is long: J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉, where J is the low
(b-adic) end of y = x²/m², z = −x³/m³ (largest v ≤ L − 1 with the low v digits of y and z all 2v distinct) and K
the high end (largest u ≤ L − 1 with fractional digits z₂+1 … u−3 of x²/m² and z₃+1 … u−4 of x³/m³ distinct).

`no_long`: the same conclusion from: m = D·H with H odd, x³ = m·A + v with v = ±u, and (u = 1, 65 ≤ H ≤ 231) or
(u = 8, 65 ≤ H ≤ 159). (H here is any odd divisor; no gcd condition linking H with x.)

`c12_65b h`: the field `Remaining10.c12_65b` follows from `Ordinary`, which is the field with the two disjuncts
carrying the cube congruence deleted (|Z| = 1, H ≤ 100) or (|Z| = 2, H ≤ 64), everything else unchanged.

## What would refute it

A single m ≥ 16·10⁶, unit x with x³ ≡ ±1 (resp. ±8) mod m and H in range whose J or K reaches ⌈m/10⌉. For
`no_long` even any odd divisor H of m in range with x³ ≡ ±1 / ±8 (mod m).

## Exact tests

Own C (128-bit) on the M4: for m ≥ 16·10⁶ with a nontrivial cube root of unity ζ mod m, x = Zζ mod m, compute
J and K exactly (first repeat among the digits), compare max(J, K) to ⌈m/10⌉. H at 65 and the top of each range,
m with H a prime, a product of primes ≡ 1 (mod 3), with a factor 3 (from 9 | m), m prime-power-heavy and
composite; also below 65 to see whether the limit is needed; also `no_long`'s "some odd divisor" form where H is
not HZ.

## Where I expect weakness

Constants in the failure interval (154/625)·T versus the spacing of the four pairs, the binding case at H = 65
(smallest step) and u = 8 at H = 159; the "some odd divisor" generality (x need not be ≡ Z mod m/H); the
symmetric use of both ends (Blocked.short needs repeats at BOTH ends?) and its hypothesis 10(q+5) ≤ m.
