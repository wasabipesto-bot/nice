# PR 168 (short-windows), referee A: the statement before the proof

Statement (NOTES lines 12-21), in my words. For all integers b with 2 <= b <= 209, all s >= 1, B = b^s, all
finite sets X of integers in [B, bB), Y of integers in [0, B), with n = |Y| >= 2, m = |X| >= 1: if for every y in Y
the value W(x, y) = floor((xB + y)^3 / (b B^2)) mod B is the same for every x in X, then m*n <= 1000 b^(1/3) B.

This is (W*) at e = 1 as in W3/C4-Q §1 (to confirm against that file): window of B digits, no fibre hypothesis.

Where it is empty: trivially m <= (b-1)B and n <= B, so m n <= (b-1) B^2; the claim is empty when
(b-1) B <= 1000 b^(1/3). At s = 1 this is b(b-1) <= 1000 b^(1/3), true for b <= 62 or so (to compute exactly).
For b = 2 it is empty for B <= 1260 (s <= 10). Data can bite at s = 1 for b >= about 63, at s = 2 for small b
around 7 to 10 and beyond, etc.

What would refute it: a rectangle X x Y with the window constant in x for every y and m n > 1000 b^(1/3) B.
Since a rectangle is closed under taking subsets, the extremal objects are: for each pair (x, x'), the set of y
with W(x, y) = W(x', y); a large X needs a large common agreement set. Small exact tests: b in [63, 209] at s = 1;
b <= 30 at s = 2.

Where a proof of this shape should be weakest: (i) uniformity in b of the "analytic estimate" constants, especially
the selector gcd for composite b with three prime factors; (ii) small s (s = 1, 2, 3) where an asymptotic argument
in B is weak and a finite check may be silently assumed; (iii) the absorption of error terms into 1000 at small B;
(iv) the step from "a pair 400 places apart" (pigeonhole on X) to the bound on n, which needs m > 400 or so; the
case m <= 400 must then be handled by n <= B... which gives m n <= 400 B <= 1000 b^(1/3) B. Check that this
split is what is done.
