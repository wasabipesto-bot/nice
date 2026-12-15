# PR 38 (eight-24), referee B: before reading the proof

## Statement in my words
For every prime P >= 400,000, with m = 8P, b = m + 1, and for every digit x with 1 <= x <= m - 1,
gcd(x^2, m) = 4 and x^3 = +24 or -24 (mod 4m): both J(x) < B(P) and K(x) < B(P), where
B(P) = min(13m/100, m/12 + 12 P^(3/4)). J, K are the ends of [C12] (XII-2 section 0; XII-14 section 0).

Unpacking the class: x = 2x', x' odd, P not dividing x'; 8x'^3 = +-24 (mod 32P) iff x'^3 = +-3 (mod 4P),
i.e. x' = 3 (mod 4) for +3 (x' = 1 (mod 4) for -3) and x' a cube root of +-3 mod P. So per base at most
3 digits per sign, 0 to 6 digits; the class is closed under x -> m - x (which swaps the signs).

Sizes: m/12 + 12P^(3/4) < 13m/100 iff P^(1/4) > 12/(1.04 - 2/3) = 32.14, i.e. P > about 1.07e6. So for
400,000 <= P < 1.07e6 the statement is "ends < 0.13 m"; above, "ends < m/12 + O(P^(3/4))". Compared with
what is already proved: XII-14 Corollary 8(a) gives ends <= m/8 + 1,029 < 0.13 m for P >= P0(8) = 1.892e6;
the new part is (i) 0.13 m for 400,000 <= P < 1.892e6, (ii) m/12 + 12P^(3/4) < m/8 + 1,029 from P^(1/4) > 36,
P > 1,679,616.

## What would refute it
One prime P >= 400,000 and one class digit with J or K >= the bound. Data already on file (XII-14 KT-0):
class (4,1,24) at d = 8 reached 0.08095 m (b = 310,137, below 400,000 for P), i.e. close to m/12 = 0.0833 m:
so the leading term m/12 looks right and the margin to the claimed bound is the remainder 12 P^(3/4)
(about 0.06 m at P = 4e5, 0.0037 m at P = 1e8). A digit with an end above m/12 + c*sqrt(P) for c large, or
a sign/end where the drift argument is asymmetric, would be the danger.

## Small exact cases
- All class digits of bases 8P + 1, P prime near 400,000 (and up to ~1e7): exact J and K by long division /
  b-adic division. Compare max end with m/12 and with the claimed bound; record (end - m/12)/P^(3/4).
- The ends J and K separately, both signs.
- Validate my J/K code on the XII-14 data: b = 310,137, x = 84,478, J = 25,106; b = 120,045, x = 120,042,
  J = 15,003, K = 15,012.
- The NOTES counterexample to dropping the frequency-P main term: reproduce it.

## Where a proof of this shape is weakest
- The count modulo 2P with both parities: the frequency P term (a main term of size comparable to the
  frequency-0 one) must be bounded with the correct sign/size; a factor of two lost or gained there changes
  the leading constant 1/12.
- The K end (forced digits start at z2 + 1, z3 + 1, offsets -3, -4; the high end's phases differ from the
  low end's).
- The remainder: completion of incomplete sums (Weil/Gauss bound on a quadratic exponential sum mod P gives
  sqrt(P) per frequency; with a triangular weight of length T the error is about T^? ...): exponent 3/4 and
  constant 12 must be recomputed, and the uniformity in the starting point of the window.
- Whether every digit of the class is covered (x' = 3 mod 4 vs 1 mod 4; t = +3 vs -3) and whether "the
  bar of XII-10 section 10" is the bar that matters for 8P: per XII-14 Corollary 8 the bar for (O8) is on
  digits OUTSIDE K8, so a bound inside K8 is not what (O8) asks.
