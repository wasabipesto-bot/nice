# PR 36 referee A: statement before the proof (written after reading PROOF.md lines 1-50 and XII-14 §0, §1, §6 only)

Statement. For every prime P >= 200,000,000, with m = 8P, b = m+1, L = ceil(b/5), and for every digit
1 <= x <= m-1 with x not in K8(m) = {x : gcd(x^2, m) = 4, x^3 = ±8 or ±24 (mod 4m)}: J(x) < 0.5999 P and
K(x) < 0.5999 P. (x = 0, m: J(0) = 0, J(m) <= 1, K(m) = 2 from [C12]; 0, m are not in K8.)

Consequence claimed. 0.5999P < L - P - 1029 iff (since L >= 1.6P + 0.2) roughly P > 1.029e7: holds for P >= 2e8.
So (O8) holds for P >= 2e8, and Corollary 8(c) gives no nice two-run number in base 8P+1.

Tension resolution (from XII-14 §6 only). Corollary 8 (b) excludes pairs with both digits in K8 (via [X8.4] and
(a)); (c) uses only (a) (Prop E: every digit, in class or not, has ends <= m/8 + 1029) for the other digit.
So "outside K8 below L - m/8 - 1029" alone gives the exclusion, conditional only on XII-14's own citations
(Prop E, [X8.4] = XII-8 Thm 3 + XII-2 M2, [C12]), NOT on any inside-class question. The ±24 class matters only
for improving the inside bound, which Corollary 8 does not need.

What would refute it. A digit x outside K8 (e.g. gcd(x^2,m) = 4 with 2x^3 = ±16 mod 4m, or gcd = 8 classes,
gcd = 1 digits, gcd = 16, 64, or P | x) with an end >= 0.5999P at some prime P >= 2e8. Data in XII-14: largest
end outside K8 observed 0.0676 m = 0.54 P (class 2x^3 = ±16), margin to 0.5999 P is ~10%.

Small exact tests. At P ~ 2e8 the ends themselves (computable with ends.c-like code only up to the first repeat;
a 0.6P window is 1.2e8 digits: feasible for a few digits in compiled code, not in Python in one core-hour) —
so test the lemmas: the formula for the square digits y_p, the reduction to residues of l + p s mod m,
the claim P does not divide x, the two exceptional digits, and the classes, on small analogues and directly
at P = 200,000,033 for selected x.

Weakest place expected. (i) The two exceptional digits; (ii) the factor-two issue between square modulus P and 2P
(gcd(s, m) for even x); (iii) uniformity of the analytic minorant constant over all x outside K8 (the 0.5999
margin over the observed 0.54 is small; an exponential-sum bound must be explicit); (iv) whether "outside K8"
includes x with gcd(x^2,m)=4 and x^3 = ±16 mod 4m, whose observed end is the largest.
