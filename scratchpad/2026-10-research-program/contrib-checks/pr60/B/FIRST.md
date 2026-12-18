# PR 60 (smooth-interior), referee B: before reading the proof (written 2026-12-18 02:45 UTC)

## Statement in my words

For every base b = m + 1 with m = 2^i·3^j, i ≥ 3, j ≥ 3 and m ≥ 10^16, put L = ⌈b/5⌉ and E = ⌈0.0888·m⌉.

(1) For every digit 0 ≤ x ≤ m: if J(x) ≥ E or K(x) ≥ E (J, K the low and high ends of [C12], XII2 §0), then
3 | x, and y = x/3 satisfies gcd(y, 6) = 1 and y³ ≡ +1 or −1 (mod m/6).

(2) There are no a ≠ c, a ≠ 0, u, v ≥ 1 with n = [a]^u[c]^v nice in base b.

## What would refute it

- (1): one digit at one family member ≥ 10^16 with an end ≥ E that is not of the form 3y, y³ ≡ ±1 (mod m/6).
  (Not reachable by enumeration; only by a flaw in the argument, or by a pattern seen at small members that the
  argument does not exclude for a reason that depends on m.)
- (2): a nice two-run number; equivalently a pair with K(a) + J(c) ≥ L that also passes the full niceness test.
  (2) follows from (1) only with more: if u + v = L, max(u, v) ≥ L/2 > E, so at least one digit is special; the
  other run must also be shown to be long, and then the pair (a, c) from 12 special residues excluded.

## Small exact tests

- Case table: g = gcd(x², m) ≤ 11 from the square period; with i, j ≥ 3 this leaves g ∈ {1, 4, 8 (i = 3 only),
  9}. I derive this independently.
- Digit formulas (square low/high; cube D(k) = ⌊b{F(k)/m}⌋) against big-integer b-adic and long division.
- All-digit computation of J, K at family members m = 2^i 3^j, i, j ≥ 3, up to ~10^7 with my own C program; list
  digits with an end ≥ ⌈.0888 m⌉ and compare with the claimed form.
- Count of the special digits: y³ ≡ ±1 (mod 2^(i−1) 3^(j−1)) has 3 roots for each sign mod 3^(j−1) (j − 1 ≥ 2)
  and 1 mod 2^(i−1): so 6 classes mod m/6, 12 digits x = 3y < m.
- At real members ≥ 10^16: exact modular digits of random digits of each class and of the 12 special digits, ends
  up to a cap.
- §5 congruences mod 32 and 243 by direct enumeration of residues.

## Where a proof of this shape is weakest

- The lower bar .0888 against 1/10 of XII15 at the same M = 10^16 (units needed 2·10^17 there): what pays.
- A finite table of interval certificates claimed to cover every (i, j): the periodicity in i, j has to be real
  (residues of 2^i 3^j modulo what?), uniform in m, with the step/span bounds explicit.
- Reflection forms with q·D = 2 (the known false form c ∓ qD, c ∓ 2qD).
- §5: "both runs above the bar" uses u + v = L and u, v ≤ m/9 + c (square period of a g = 9 digit): needs
  L − (m/9 + 4) ≥ E with ceilings: m/5 − m/9 = 4m/45 = 0.08889 m; margin 0.0000889 m, positive at 10^16.
  The sign alignment and the digit-sum congruence must be checked for every combination.
