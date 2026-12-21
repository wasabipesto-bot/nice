# PR 152 (window-ov), referee B: first notes

Procedural note: the forbidden set is defined only at the end of the proof section of NOTES.md (line 111), so
the statement could not be read without the proof text; these notes were written after one reading of NOTES.md
and before any computation, and before reading `window.py` or `Window.lean`.

## Statement in my words

For every d >= 1 put c = 10d+1 (+2 if 3 | c), b = 30(c*ceil(2c/30)+1), s = b/10, B = b^s, L = rootLen b.
For every pair of Boolean vectors u, v in {0,1}^d, with x = B/3 + P(u) + F(|u|), y = c + Y(v), n = xB + y:

1. b^(s-1) <= x < b^s and y < b^s (JoinInput shape), L = 2s; u -> x and v -> y injective.
2. n in A_b (Dan's `A b`: n < b^rootBound, len(n^2)+len(n^3) = b, n^2+n^3 = b(b-1)/2 mod b-1).
3. gcd(n, b) = 1.
4. The joinWindow of (x, y) (cube digits at positions L .. L+s-1) contains no digit of
   S_d = {c^2 + 6ci : 1 <= i <= d} if and only if <u,v> = 0; moreover the lowest window digit is c^2 + 6c<u,v>.
5. n mod b^3 = c, c^2 < b, so digits 1 and 2 of n^2 are 0 and `JoinPasses b x y` is false for every pair.

Then: an algorithm for "list pairs with n in A_b and window avoiding a given set S" of cost
poly(b)(1 + M^(2-delta) + Z) would give OV in dimension C log M in time M^(2-delta) polylog M.

## What refutes it

A pair (u, v) where the window meets S_d with u.v = 0, or misses it with u.v > 0; a pair with n not in A_b;
a carry into the window from below (the fractional part >= 1) or an internal carry inside the window.

## Small exact tests

d = 1..5 (b = 360, 1410, 2820, 3720, 6390): every pair; exact n^3; the s window digits; A_b membership by Dan's
definition; gcd; digits of n^2 at positions 0..2; injectivity; also d = 6 if cheap.

## Expected weak points

The carry bound from below the window (the terms 3B(R + F y^2) + y^3 < B^2); whether the F digit and the u-block
interact with the square terms; whether the modified problem is stated precisely (is S an input?); the cost model
(OV is a word-RAM conjecture; Dan's RAM is logarithmic cost with linear-cost multiplication); the size of b
relative to M (b = Theta(log^2 M)), so the hard instances are far from the real join regime.
