# PR 60, referee A: statement before reading the proof (written 2026-12-18 ~02:46 UTC)

## Statement in my words

For all integers i ≥ 3, j ≥ 3 with m = 2^i·3^j ≥ 10^16, base b = m + 1, E = ⌈0.0888·m⌉ (0.0888 = 111/1250):

(1) For every digit x with 1 ≤ x < m (0 and m excluded via XII5 §0): if J(x) ≥ E or K(x) ≥ E
    (J, K the low/high ends of [C12], XII2 §0), then 3 | x, x = 3y with gcd(y, m) = 1, and y³ ≡ +1 or y³ ≡ −1 (mod m/6).
    Consequence: g = gcd(x², m) = 9, d = gcd(x³, m) = 27, and x³ = 27y³ ≡ ±27 (mod 9m/2), i.e. x³ ≡ ±27 or ±27 + m/2 (mod m).
(2) There is no nice number n = [a]^u[c]^v with u, v ≥ 1, a ≠ c, a ≠ 0.

## What would refute it

(1): a single (i, j, x) in range with an end ≥ E and x not of that form. (2): a nice two-run number.
Lower-m members (m < 10^16) are outside the claim; violations there refute nothing but show which hypothesis needs size.

## Small exact cases

- Digit formulas (XII5 Lemma 1) for J, K against big-integer expansions at small m = 2^i 3^j.
- All-digit end computation at m = 2^i 3^j up to ~10^6–10^7 (both ends, bar ⌈.0888 m⌉): list long-end digits,
  compare with x = 3y, y unit, y³ ≡ ±1 (mod m/6).
- The digits x = 3y with y³ ≡ ±1 mod m/6 at real family members ≥ 10^16: count them (number of cube roots of ±1 mod m/6,
  times lifts mod m), compute their ends by modular digit formulas.
- §5: for a = 3y, c = 3y': check that both runs ≥ E is forced and the digit-sum congruence mod 32 / 243.

## Where I expect weakness

- Lowering the bar from 1/10 to .0888 at m = 10^16 for unit digits (XII15 needed 2·10^17 at 1/10): the binding inequality.
- Reflection lemmas of XII16 with q·D = 2 (false form c ∓ qD, c ∓ 2qD).
- §4: extension of a finite interval-certificate table to all (i, j): periodicity in exponents is not obvious;
  the residue orbit of 2^i 3^j modulo something; "step and span bounds" may hide m-dependence.
- §5: "both runs ≥ E": L = ⌈b/5⌉, u + v = L, u ≤ K(a), v ≤ J(c); if K(a) < E then u < E, so v > L − E ≈ m/5 − .0888m
  ≈ .111m > m/9: need the square-period bound J(c) < m/9 + const for x = 3y (period of l_p is m/g = m/9). So both
  ends long. Check ceilings and the "+4" carefully. The sign alignment and digit-sum step are the novel parts.
