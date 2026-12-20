# PR 136 (seven-row), referee B: before reading the proof

Written after reading only the claim in the assignment, `F12S/Defs.lean` and the fields of `F12S/Remaining9.lean`.

## The statement in my words

For every i with 22 ≤ i ≤ 43, with m = 7·2^i and b = m + 1: for every integer x with 0 ≤ x ≤ m, neither end of x
is long, i.e. there is no v with ⌈m/10⌉ ≤ v ≤ ⌈b/5⌉ − 1 such that the low v base-b digits of x²/m² and of −x³/m³
(b-adic) are 2v distinct values, and there is no u with max(8, ⌈m/10⌉) ≤ u ≤ ⌈b/5⌉ − 1 such that the forced
high digits of (x/m)² and (x/m)³ up to u are distinct. This is to hold given the six fields c12_64, c12_65b, c12_67,
c12_68, c12_69, c12_63i (my guess for "the six", to be confirmed), as stated in `Remaining9`; from it the
package's reduction gives NoTwoRun(7·2^i + 1), which is the field c12_58.

## Derivation of the candidate digits from the six statements alone (my own, before the proof)

m = 7·2^i, i ≥ 22: Adm m holds (5 ∤ m, m ≡ 0 mod 4); 16,000,000 ≤ m; m < 10⁹ iff i ≤ 27.

Units (x odd, 7 ∤ x): c12_64 gives either t₀ ≤ 20 and a Z with exactly the hypothesis of the 2nd/4th disjunct of
c12_65b (so not long), or t₀ ≥ 21 and (x² ≡ ±N mod m, N ≤ 5, or an H_Z bound that c12_65b kills). x odd gives
x² ≡ 1 (mod 8), so only x² ≡ +1 (mod m) survives; then (x−1)(x+1) ≡ 0 mod 2^i with one factor ≡ 2 (mod 4), so
H_Z ≤ m/2^(i−1) = 14 for Z = 1 or −1: killed by c12_65b. **Expected: no long unit.**

Non-units: g = gcd(m, x²) ∈ {4^a·7^ε}; c12_67 + c12_68 force InTable(g, d, Q, |u|), only rows g ∈ {3,4,7,8,9};
here g = 4 (x = 2w, w odd, 7 ∤ w, d = 8, row (4,8)) or g = 7 (x = 7w, w odd, d = 7, row (7,7)).
Then c12_69 (i ≤ 27) or c12_63i (i ≥ 28) restrict to the classes:
- g = 4, Q = 1, τ = ±8: w³ ≡ ±1 (mod 7·2^(i−1)): 3 cube roots mod 7 per sign → 6 digits;
- g = 4, Q = 2, τ = ±16 (A odd): w³ ≡ ±1 + 2^(i−2) (mod 2^(i−1)), w³ ≡ ±1 (mod 7) → 6 digits;
- g = 4, Q = 1, τ = ±16: w³ ≡ ±2 (mod 2^(i−1)) impossible for odd w;
- g = 4, Q = 1, τ = ±24 (residual, i ≤ 27 only): w³ ≡ ±3 (mod 7) impossible (cubes mod 7 are 0, ±1);
- g = 7, Q = 1, τ = ±49: 7w³ ≡ ±1 (mod 2^i) → 2 digits.
**Expected: 14 digits per exponent, 308 in all.**

## What would refute it

A digit x of the row with J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉ (impossible if the fields hold, unless my list is
incomplete); or a digit allowed by the six statements that the cover lemma omits; or a certificate whose
claimed repeat is not a repeat of the ends as defined in `Defs.lean` (wrong index range, lead0, cap L − 1).

## Tests

1. Mechanical application of the six statements to EVERY x in [1, m) for the smallest exponents (i = 22, maybe
   23, 24) by a C scan: list every x that the statements do not exclude; compare with the CRT list.
2. CRT enumeration for all 22 exponents; compare with the 308 certified digits.
3. For each of the 308 digits: J and K computed exactly from the definitions (b-adic digit recursion for J,
   long division for K), first repeat, against ⌈m/10⌉.
4. Small-i analogues of the counting (no fields apply there; arithmetic only).

## Where I expect weakness

- The cover lemma (a missing class, e.g. g = 28, 16, 64…, or the residual (4,1,6) at i ≤ 27, or using c12_69
  at i ≥ 28 where it does not apply, or c12_63i at i ≤ 27).
- The units: whether c12_62 is used (it is not one of the six) or the c12_64/65b route is done correctly.
- Off-by-one in the ends: index ranges of HighOK (lead0), the cap Lw − 1, the "K ≥ 7" convention.
