# PR 34 referee A: first notes (written 2026-12-15 ~09:27 UTC)

Breach, recorded: I read PROOF.md once in full before writing this file (method step 1 asks for this file first).
What follows is the statement and my plan of attack, not influenced by a verification of the proof.

## Statement, every quantifier
For every prime P >= 36,000,000, with m = 4P, b = m + 1, and every digit x with 1 <= x <= m - 1:
- if x is even: J(x) < P/2 + 140 and K(x) < P/2 + 140;
- if x is odd:  J(x) < 3P/10 - 150 and K(x) < 3P/10 - 150.
J, K as in [C12] (XII-14 §1). Consequence claimed: no nice two-run number in base 4P + 1.

## Consequence check (before the proof)
Nice [a]^u[c]^v: u <= K(a), v <= J(c), u + v = L = ceil((4P+1)/5) > 4P/5. Corollary 4 (from [X2.5]): one of a, c is odd.
Endpoints: c = 0 gives v <= 0 (impossible); c = m (even) gives v <= 1, then a must be odd (Cor. 4), u <= K(a) <
3P/10 - 150, sum < L. a = m gives u <= 2, c odd, v < 3P/10. Otherwise one end < 3P/10 - 150, the other < P/2 + 140
(odd digits also satisfy this), sum < 4P/5 - 10 < L. So the bars suffice, and are those of (O4) with m/8 = P/2,
3m/40 = 3P/10. Both J and K are needed for odd digits (the odd digit may be a or c) -- the claim gives both.
Why ends far above m/10 suffice: Corollary 4 removes even-even pairs (the real end-passing pairs of the data).

## What would refute it
An even digit of a base 4P+1 (P >= 3.6e7) with an end >= P/2 + 140, or an odd digit with an end >= 3P/10 - 150.
Data in XII-14 §6: m - 2 has K = (P+13)/2 (below P/2 + 140); no odd digit reaches m/25 at m <= 2.4e6.

## Small exact tests
- Even digits: the class Y = h^3 = Pa + eps (x = 2h): x = 2(P +- 1), x = m - 2, digits near the lifts; check ends.
- The reflection identity (4) of §2.1 and the separation formula on real digits.
- Odd digits: x = 1, x = m - 1 (the explicit collisions in §3.3), x with x^3 = mA + tau, |tau| small.
- Bases 4P+1 with P at and just above 36,000,000 cannot be done on all digits cheaply (m = 1.44e8); use classes.

## Where a proof of this shape is weakest
- The Fourier inequality (1): which constants of XII-5 are re-used with T ~ P/4 instead of XII-5's own window; the
  "median cost" bounds .022 and .12 depend on T, b and r-bounds; check each numerically.
- Exhaustiveness of the frequency classification: h = jP for j = 1..7 only (and P not dividing h); is h in (0, 2m)
  so j up to 8 - 1? h < 2m = 8P means j <= 7: ok; and h = 4P = m (j = 4) for odd digits.
- The even-q arc argument §2.3-2.4: Lemma R of XII-7 applied with new weights; the "bad z" count.
- The special cases s' = 1 mod P and x = 1, m - 1.
