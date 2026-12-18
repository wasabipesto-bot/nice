# PR 62 (smooth-bridge), referee B: before reading the proof

Written after reading only the statement and §1 notation of PROOF.md (and XII2 §0 for the definitions of J, K).

## Statement in my words

For every m = 2^i·3^j with i ≥ 3, j ≥ 3 and 16,000,000 < m < 10^16 (b = m + 1), put E = ⌈0.0888·m⌉. Then for EVERY
digit x with 0 ≤ x ≤ m: J(x) < E and K(x) < E, where
- J(x) ≥ E iff the low E b-adic digits of x²/m² and of −x³/m³ (2E values) are pairwise distinct;
- K(x) ≥ E iff the forced high digits, digits z₂+1 … E−3 of (x/m)² and z₃+1 … E−4 of (x/m)³ (z₂, z₃ the numbers of
  leading zeros), are pairwise distinct.
Consequence claimed: no nice two-run number [a]^u[c]^v in these bases (via [C12]: u + v = L = ⌈b/5⌉, u ≤ K(a),
v ≤ J(c), so max(K(a), J(c)) ≥ ⌈L/2⌉ ≥ ⌈(m+1)/10⌉ ≥ E).

Family: 591 values of m (my enumeration), smallest 17,006,112 = 2^5·3^12, largest 9,882,774,340,543,152 = 2^4·3^31;
i = 3 members from 38,263,752 = 2^3·3^14; j = 3 members from 28,311,552 = 2^20·3^3. b ≡ 1 (mod 5) would need 5 | m:
impossible. 97 members with i, j ≥ 3 lie at or below 16,000,000.

## What would refute it

One base of the family and one digit x whose low window (2E values) or high forced window is free of repeats.
A gap in the proof: a class of digits (unit, e = 2, e = 3, i = 3 with y even, g = 8, digits with small x, x near m,
gcd cases) not covered by either list, or a list whose necessary condition is derived from a window wider than the
end actually supplies.

## Small exact tests

- Digit formulas (square: H(k) = b^k x² mod m², digit = A + [A + s ≥ m]; cube: G(k) = b^k x³ mod m³ in base-m
  digits, digit = A + carry) against big-integer n², n³ for n = x·R_v at small bases, both ends.
- All-digit brute force of both ends against ⌈.0888 m⌉ at every member 2^i 3^j (i, j ≥ 3) I can afford below
  16,000,000, and at the smallest members of the range (17,006,112; 17,915,904; maybe 20,155,392): which digits
  survive below the range, and whether the contribution's necessary conditions contain them.
- Independent certifier at ~20 bases across the range: every listed digit at small bases, random samples at large.

## Where I expect a proof of this shape to be weakest

1. Completeness of the case table (e, g): g ≤ 11 from E − 4 ≤ m/g needs the square progression to be strictly
   inside the window and needs gcd(s, m) vs g handled (period of p ↦ p·s mod m is m/gcd(s,m), not m/g).
2. The unit part: "subgroup weights" is a count/heuristic shape; a necessary condition for a unit must be proved,
   and the eleven directly enumerated bases are exactly where the estimate fails: is the threshold right?
3. Non-units: the reflection forms (XII16 Cor 5) at qD = 2 (false form with c ∓ 2qD), size hypotheses 6|τ|qD² ≤ m
   at the lower bar .0888, and the step from "a repeat at one of the pairs" to "those positions lie in the window".
4. The Dirichlet step and denominator change: finite intervals must cover every y, uniformly in m across 591 bases.
5. The reduction to 301,581,546 digits: symmetries must preserve both ends (x ↦ m − x maps ends to ends only with
   care: the low/high ends are not symmetric in general).
