# PR 108, referee B: the statement before reading the proof

**Statement (own words).** For every prime P with 1,890,000 ≤ P < 200,000,000, with m = 8P, b = m + 1:
for every digit x with 0 ≤ x ≤ m and x ∉ 𝒦₈ = {x : gcd(x², m) = 4, x³ ≡ ±8 or ±24 (mod 4m)},
J(x) < 0.5994·P and (for 1 ≤ x ≤ m) K(x) < 0.5994·P, where J and K are the low and high ends of [C12]
(XII2 §0, XII14 §1): J(x) = largest v ≤ L − 1 with the low v b-adic digits of x²/m² and −x³/m³ forming 2v distinct
values; K(x) = largest u ≤ L − 1 with the forced digits z₂+1 … u−3 of (x/m)² and z₃+1 … u−4 of (x/m)³ distinct,
K ≥ 7 by convention.

**Against (O8) (XII14 §6).** (O8) asks every x ∉ 𝒦₈ to have J, K < L − m/8 − 1029 = L − P − 1029, L = ⌈(8P+1)/5⌉.
L − P − 1029 ≥ 0.6P + 0.2 − 1029, and 0.6P − 1029 > 0.5994P iff P > 1,715,000: holds on the whole range.
Combined with Corollary 8 (which needs only J for the c-role digit and K for the a-role digit) this closes the
interval; above 200,000,000 the recorded C12.30 is cited.

**What refutes it.** One prime P of the range and one digit x ∉ 𝒦₈ with J(x) ≥ ⌈0.5994P⌉ or K(x) ≥ ⌈0.5994P⌉.

**Small exact tests.** Exact J, K from the definitions (b-adic long division for the low end, real long division
for the high end; no use of the phase formulas) for every digit at the smallest primes of the range (both
residues mod 3), and for digit classes q·x³ ≡ τ with small q, τ at larger primes. Validation of the program on
small bases against `PUSH24/XII11/data/elines_1001_1e6.txt`.

**Where a proof of this shape is weakest.** (i) the reduction of all even digits to a finite list of families
(a lost family = a digit never examined); (ii) the finite computation (no recorded clean full run); (iii) the
Fourier bound being uniform at the bottom of the range where the margin .6P − 1029 vs .5994P is thin
(0.0006P − 1029 ≈ 105 at P = 1.89·10⁶); (iv) the multiplicities by quotient parity in the enumeration.
