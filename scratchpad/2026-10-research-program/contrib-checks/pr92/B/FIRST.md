# PR 92, referee B: statement before reading the proof (2026-12-18 23:53 UTC)

Statement in my words. For every integer m ≥ 16,000,000 (b = m + 1, any factorisation) and every digit x with
1 ≤ x < m, gcd(x, m) = 1: if J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉ (J, K the ends of [C12] as defined in XII15 §1), then,
with t₀ = min(x³ mod m, m − x³ mod m):
- if t₀ ≤ 20: there is Z ∈ {±1, ±2} with x³ ≡ Z³ (mod m) AND m/gcd(m, x − Z) ≤ 231 (|Z| = 1) or ≤ 159 (|Z| = 2);
- if t₀ ≥ 21: x² ≡ ±N (mod m) for some 1 ≤ N ≤ 5, OR there is Z ∈ {±1, ±2} with m/gcd(m, x − Z) ≤ 100 (|Z| = 1)
  or ≤ 64 (|Z| = 2).
(The headline list, caps 231/159 without the t₀ split, is the union and is implied.)

What refutes it: one m ≥ 16,000,000 and one unit x with an end ≥ ⌈m/10⌉ outside the list; or (for the refined
form) a unit with a long end and t₀ ≤ 20 but x³ ≢ Z³, or with t₀ ≥ 21 and H_Z between 101 and 231 only.

Tests. (a) Below the range the claim says nothing, but the complete data (elines for b ≤ 10⁶, the exact run to
16,000,000) shows which unit digits really have long ends and how close to the list they are; the last m with a
unit long end outside the list is a measure of how much room the argument has. (b) Above 16,000,000: exact ends
(own long-division digits, 128-bit) of units of the list shapes and just outside the caps, and of random units, at
moduli of several shapes; the longest unit end as a fraction of m. (c) The row-weight optimisation of §2 against
brute force.

Where a proof of this shape is weakest: a Fourier ledger at m only 1.6·10⁷ (the earlier ledgers failed below
6·10⁸): any constant that absorbs an error term proportional to a power of 1/m, the infinite tails, the
"best row weight" maximisation (is the maximum really over all configurations allowed, or over a convenient
family), and the step "all zero resultants share one denominator" (a choice that might only be valid for one
resultant at a time). Exhaustiveness of the final list (a digit failing every test must have a short end).
