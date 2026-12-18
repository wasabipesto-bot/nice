# PR 64 (four-sixteenth), referee A: statement before reading the proof

Written after reading only the statement block of PROOF.md and XII16 §§0-1 for the definitions.

## Statement in my words
For every integer m >= 10^16 and every integer x with 1 <= x < m such that gcd(x^2, m) = 4 and there exist an odd
integer A and eps in {+1, -1} with 2x^3 = 4mA + 16 eps (equivalently x^3 = 2mA + 8 eps; class (g;Q;|tau|) = (4;2;16)):
J(x) < m/16 + 100 sqrt(m) and K(x) < m/16 + 100 sqrt(m), with J, K the two ends of [C12] (XII2 §0).
Consequences: 4 | m (x = 2y, y^3 = (m/4)A + eps, so (m/4)A odd-or-even constraint: m A = 4(y^3 - eps)), and since
gcd(x^2,m)=4: v2(x)=1 when v2(m)>=3; every odd prime of m is prime to x. No restriction on the odd cofactor.

## What would refute it
One m >= 10^16 and one such x with an end >= m/16 + 100 sqrt(m) (out of reach directly). At reachable m the claim says
nothing, but data with ends well above m/16 + c sqrt(m) for moderate c, growing linearly beyond m/16, would make a
proof suspect (the law would not be "m/16 + O(sqrt m)").

## Small exact tests
- Construct the class digits by CRT (cube roots of +-1 mod m/4 with parity/A-odd condition) at m = 4P, 8P, 16P, 2^e,
  2^e * H, with cofactors having nontrivial cube roots of unity (primes = 1 mod 3), and compute J, K exactly from the
  [C12] definitions (b-adic low digits of c^2/m^2, -c^3/m^3; high forced digits of (a/m)^2, (a/m)^3) up to m ~ 1e8-1e9.
- Test every finite lemma: the digit formulas (S(p), C(k)), the list of possible R, each gap argument (equal cube digits
  at distance m/(2R), m/18), the interval table recomputed exactly.

## Where I expect weakness
1. The two-dimensional step of XII15 used at bar 1/16, below 1/10 and 3/40 for which XII15 is proved: the ledger must
   close at m = 10^16 with rigorous arithmetic, and every XII15 lemma used must be valid at the new alpha.
2. Completeness of the list of R (bounded odd denominator) and uniformity in the odd cofactor.
3. R = 1 (tight, uses the 100 sqrt m allowance) and R = 7: the square-cube interval table: does it cover every m,
   both signs, both ends, or only a finite family of residue patterns?
4. Whether the argument only assumes an end >= E = ceil(m/16 + 100 sqrt m) (never an end of length m/10).
