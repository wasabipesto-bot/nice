# pr170 referee B: before reading the proof

Object (our record, W3/C4-PROVE.md §1 and §3.4), at e = 1: L = 2s + 1, B = b^s, U = bB, x in [B, bB), y in [0, B),
n = xB + y, W(x, y) = floor(n^3 / (b B^2)) mod B (digits 2s+1 .. 3s of n^3).

WQ: input b; a b-bit mask F; a suffix y < B; a range [x', x''); a sorted array A of distinct prefixes in [B, bB).
Output: the x in A, x' <= x < x'', with no digit of W(x, y) (positions 0..s-1, leading zeros included) in F.

Theorem K hypothesis (H): there are delta0 in (0,1], c, k0 and ONE algorithm such that for every b, every A:
preprocessing <= c b^k0 |A|^(2-delta0); every query on A <= c b^k0 (1 + |A|^(1-delta0) + out).

Claim to check (pr170): (H) restricted to (i) one fixed forbidden digit F = {f}, or (ii) one fixed suffix y,
already implies a deterministic O(N^(2-eps)) algorithm for bichromatic OV in dimension d = c' log N for every c'
(eps depending only on delta0); i.e. (H) refutes the OV conjecture (hence SETH).

What would refute the implication / where a proof of this shape is weakest:
- the gadget: for vectors u, v in {0,1}^d, prefixes x_u and suffixes y_v (or masks F_v) with
  "W(x_u, y_v) has a digit in F" <=> <u, v> != 0, for EVERY pair; failure modes: carries from the lower part of n^3
  (the terms 3 x y^2 / (bB), y^3/(bB^2) and the fractional part crossing the cut), carries between window digits,
  digits above the window that wrap mod B, a cross term 3x^2y/b with x^2 not controlled, leading-zero digits (0 in F?).
- legality: x_u in [B, bB), distinct (A must have distinct entries; equal vectors collide), y_v < B.
- the base: b must grow with d (s >= d window positions, s = floor(floor((b+3)/5)/2)); is b^k0 then N^o(1)?
  b = Theta(log N) gives polylog: fine. If the gadget needs b ~ d^2 or 2^d it breaks. Also e = 1 restricts b mod 10.
- accounting: |A| = N, N queries each N^(1-delta0) => N^(2-delta0) polylog; output term: detection must stop at the
  first nonempty answer (otherwise out sums to N^2); preprocessing N^(2-delta0).
- one fixed suffix: then all of v must go into F (|F| <= b digits) and all of u into x; one suffix gives one query
  per v, fine.
Small exact tests: every pair (u, v) in {0,1}^d for d up to about 6-8, at the smallest legal bases, W computed from
its definition with big integers; a mutant (a shifted digit or a dropped spacer) must make the test fail.
