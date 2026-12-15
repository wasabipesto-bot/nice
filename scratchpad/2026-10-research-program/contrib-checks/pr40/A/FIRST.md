# PR 40 (four-bridge), referee A -- FIRST.md (written before reading the proof beyond its statement)

Statement (own words). For every prime P >= 4,000,000, with m = 4P, b = m + 1, and for every digit x with
1 <= x <= m - 1 (J, K the low/high "ends" of [C12], XII-14 Sec. 1):
  - x even  =>  J(x) < P/2 + 140 and K(x) < P/2 + 140;
  - x odd   =>  J(x) < 3P/10 - 150 and K(x) < 3P/10 - 150.
Consequence claimed: no nice two-run number in base 4P + 1 for any prime P >= 4,000,000 (via XII-14 Cor. 4:
a nice word has an odd digit; [C12]: u + v >= ceil(b/5); max even end + max odd end < P/2+140 + 3P/10-150 < 4P/5,
and the endpoint conventions J(0)=0, J(m)<=1, K(m)=2 are smaller).

What would refute it: one prime P >= 4e6 and one digit x with an end at or above the bound (e.g. an even digit with
end >= P/2+140, the observed record being x = m-2 with K = (P+13)/2, margin ~ 133 -- tight in the additive constant;
or an odd digit with an end >= 3P/10-150, observed max < m/25 = P/25*4 = 0.16P, so large margin).
Also: the reduction to "no nice number" failing (sum of ends vs ceil(b/5)).

Small exact tests: real bases 4P+1 with P the first primes above 4,000,000 (4,000,037 is prime? check); compute J, K
for the digits singled out (x = m-2, x = 2(P+-1) (the s' = 1 class, h = P+-1), x with Y = Pa +- 1, odd x with
x^3 = +-1 mod m, x = 1, m-1), both ends, by exact digit computation of D(k) and squares. A full scan of all x for
one P of size 4e6 is 1.6e7 digits x ~ P/2 each: too much for the budget except restricted classes.

Where a proof of this shape should be weakest: the numerical margins that were set by P >= 36e6 and are now
claimed at 9x smaller P: the median costs 2b sqrt(P)/T^2 (scales like P^{-1/2}: x3 bigger), the lift constants
|t| <= 12 / |tau| <= 110 (scale like P^{1/2}... actually like b/T constant -- fine), the counting lemma (6)
(H/P)(S/P)M sqrt(P) > 1 + 8/sqrt(P) which scales like sqrt(P): at P = 4e6 sqrt(P) = 2000, so the product
.025*.249*.13*2000 ~ 1.6 -- this is likely the binding inequality; the new "parity saving" must reduce the odd
median cost (.12 -> ?) since 2b sqrt(m)/T^2 at P = 4e6 would be ~ 2*26.7^2/ (sqrt(4P)) = 1425.8/4000 = .356.
Check: is the parity saving valid at both ends, for both parities, and is the sine weight compatible with
inequality (1) (the weight extension flagged in the PR 34 checks).
