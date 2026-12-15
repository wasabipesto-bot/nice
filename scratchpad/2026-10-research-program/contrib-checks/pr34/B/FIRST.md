# PR 34 (cofactor-four), referee B: before reading the proof

Written after reading only the theorem statement (contribution PROOF.md lines 1-20) and the foundations
(XII-14 §0, §1, §6; XII-2 §0, §1 Lemma 5; KT-0 summary for d = 4).

## The claim in my words

For every prime P >= 36,000,000, with m = 4P, b = m + 1, and every digit x with 1 <= x <= m - 1:
- if x is even: J(x) < P/2 + 140 and K(x) < P/2 + 140;
- if x is odd:  J(x) < 3P/10 - 150 and K(x) < 3P/10 - 150.
J, K are the ends of [C12] as in XII-14 §1 (both capped at L - 1, K >= 7 by convention).
Consequence claimed: base 4P + 1 has no nice two-run number.

## What (O4) needs (my own account, from the foundations)

[C12]: n = [a]^u [c]^v nice => u + v = L = ceil(b/5) >= (4P + 2)/5, u <= K(a), v <= J(c); J(0) = 0, J(m) <= 1, K(m) = 2.
Corollary 4 (= [X2.5], XII-2 Lemma 5): if 4 | m and a, c both even then v2(m) is odd >= 3; v2(4P) = 2, so at least
one of a, c is odd. I re-derived Lemma 5: b odd => n == au + cv (mod 2) so n even; n^2 + n^3 == m/2 (mod m) from the
digit sum; mod 4: n^2(n+1) == 2 (mod 4) but n even gives n^2(n+1) == 0 (mod 4). Correct, and 0 counts as even.
So the cases are:
- c = 0: v <= 0, impossible.  a = m (even): u <= 2, c odd, need J(c) < L - 2.  c = m (even): v <= 1, a odd, need K(a) < L - 1.
- a, c in [1, m-1], at least one odd: need K(a) + J(c) < L for (even, odd), (odd, even), (odd, odd).
With bars E_even = P/2 + 140 and E_odd = 3P/10 - 150 (strict): mixed sum < 4P/5 - 10 < L; odd+odd < 3P/5 - 300 < L;
edge cases need 3P/10 - 150 < L - 2. All hold for every P >= 1. So the bars are of the right shape and constants:
any pair E_even + E_odd <= 4P/5 (+ slack) works; the even bar may be FAR above m/10 because an even-even pair is
killed by Corollary 4 regardless of length. The data's 20 end-passing pairs at d = 4 are all even-even (classes
gcd(x^2, m) = 4), hence killed by Corollary 4; nothing in the data contradicts the bars (largest even end
(P + 13)/2 = P/2 + 6.5; no odd digit reaches m/25 = 0.16P in 29 bases).
Note: (O4)(a) in XII-14 asks m/8 + O(1) = P/2 + O(1) for even digits and (b) 3m/40 - O(1) = 3P/10 - O(1) for odd:
the claim is exactly of that form with explicit O(1) = 140 and 150, and 150 >= 140 is what makes the mixed sum fit.

## What would refute it

A prime P >= 3.6e7 and a digit with an end at or above its bar. Not reachable by exact computation here (the
all-digit program stops at m = 1.6e7, i.e. P = 4e6). Lemmas can be tested at small P.

## Small exact tests planned

- Ends of all digits of several bases 4P + 1, P small (own code, from the definitions of [C12]): max even end - P/2,
  max odd end / P; reproduce KT-0's K(m - 2) = (P + 13)/2 at d = 4 and some end-passing pairs.
- Any identity in the proof with small instances (square digit formula y_p, D(k) formula, collision lemmas).

## Where I expect a proof of this shape to be weakest

1. Odd digits: 3P/10 is far below every wall (Lemma W gives P + 4qd; XII-9's half wall needs odd G). A bound
   0.3P needs an equidistribution / exponential-sum count with explicit constants; the threshold 3.6e7 must
   come out of it. Uniformity in q, tau (from [X5.C]: q <= 4*rho - 2 = 14, |tau| < 259*4^{3/4}) is where to look.
2. Even digits, even q: the even classes end near P/2 (coset law m/8); the "matched arc" reduction and the
   q = 1 / square-step-one case must be exhaustive.
3. Case split exhaustive: digit parity x parity of q (and tau), and P | x digits (x = P, 2P, 3P).
4. The K end's offset (forced digits start at z3 + 1, z3 <= 2) and the cap at L - 1.
