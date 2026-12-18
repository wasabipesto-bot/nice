# PR 66 (heavy-nine), referee A: statement before reading the proof (written 2026-12-18 ~05:35 UTC)

Statement (my words). For every integer m = b - 1 >= 10^16, let H = m / (2^{v2(m)} 3^{v3(m)}). If 7 <= H <= 31,886
and x is an integer, 1 <= x < m, with gcd(x^2, m) = 9, then J(x) < ceil(m/10) and K(x) < ceil(m/10)
(J, K the ends of [C12]).

Consequences of the hypotheses: 9 | m, 3 | x, 3 does not divide x/3 ... (gcd(x^2,m)=9 exactly: v3(x)=1 if v3(m)>=2,
and every other prime of m does not divide x; in particular x odd if m even). m = 9RH with R = 2^e 3^(f-2).
R >= m/(9*31886) >= 3.48e10 >> 50,000 H (needs m >= 450,000 H^2, max 4.58e14 < 10^16). So R >= 2 and 6 | (2 or 3 | R).

What would refute it: a base b, m >= 10^16 of that shape, and a digit x with gcd(x^2,m)=9 whose cube-digit sequence Z
is injective on ceil(m/10) consecutive positions on the low side (positions -1..-v) or the forced high side.
Not testable directly (m >= 10^16); the mechanism (collision Z(l)=Z(l+2R) inside any window of length m/20) is
testable at small m = 9RH with R >= 50,000H only for m >= 9*50000*49 ~ 2.2e7 (H=7), affordable for single digits.

Small exact tests: Z(l) vs Z(l+2R) at real m = 9RH (R = 2^e 3^f, H in {7, 11, 13, 35, ...}) for digits of the five
g = 9 classes, positions both negative and positive, windows starting at arbitrary a.

Where weakest (expected): (i) the five classes come from [S](a) which needs a long end - fine; but Nine.lean's
hypotheses vs the class equation Q X = 9 m A + tau with Q in {1,2,3}: whether all five classes satisfy what the
Lean theorem assumes; (ii) the case 9 || m with R = 2^e only, and v3(m) >= 3 (x = 3y, gcd forces 3 not | y);
(iii) the "quadratic phase" step at small H (H = 7) where the window m/20 must contain a collision for every a;
(iv) translation from Lean's integer Z to XII16's Z(k) = floor(b * {F(k)/m}) at negative k.
