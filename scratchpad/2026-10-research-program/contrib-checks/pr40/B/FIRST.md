# PR 40 (four-bridge), referee B: before reading the proof

(Written after reading PR 34's PROOF.md, both PR 34 reports, XII-2 §0, XII-14 §§0, 1, 6, and the first 25 lines of
the PR 40 PROOF.md: the statement and the first paragraph of its §1, which I saw by printing a fixed line range.)

## Statement, in my words

For every prime P ≥ 4,000,000, with m = 4P, b = 4P + 1 and J, K the [C12] ends: for every digit 1 ≤ x ≤ m − 1,
if x is even then J(x) < P/2 + 140 and K(x) < P/2 + 140; if x is odd then J(x) < 3P/10 − 150 and K(x) < 3P/10 − 150.
Consequence (with XII-14 Corollary 4 and [C12]'s J(0) = 0, J(m) ≤ 1, K(m) = 2): no nice two-run number in base 4P + 1.

## What would refute it

A prime P ≥ 4·10⁶ and a digit with an end at or above its bar. The known extremal digit x = m − 2 has
K = (P + 13)/2 (data, P ≤ 3.6·10⁷): margin 133.5 below P/2 + 140, constant in P. Odd digits: observed ends ≈ .035P
at P = 30,011 and falling, so the odd bar has huge real room; the question is only the proof's margins.

## Small exact cases

Exact ends at P = 4,000,037 (and the smallest prime above 4·10⁶) for: x = m − 2, 2P ± 2, all even digits in the
classes qY ≡ t (mod 2P) (q ≤ 7, |t| ≤ 12, Y = (x/2)³), all odd digits in classes I/II (q ≤ 7 odd, |τ| ≤ 110), x = 1,
3, m − 3, m − 1. Per-digit formulas validated against big-integer b-adic expansions at small P.

## Where a proof of this shape is weakest

All Fourier costs in PR 34 scale as 1/√P, so going from 3.6·10⁷ to 4·10⁶ multiplies every "median/smooth cost" by 3.
At 36·10⁶ the odd median cost was .1187 (needs + 7·.05 < .5) and the odd smooth cost .089 (Case I needs
cost + .123 < .245, Case II cost + .143 < .245); tripled these are .356 and .267: both fail as written. So the odd
side must get a genuinely new saving (factor ≳ 2.6 in the smooth mass, or new case constants), and also
49·70³ + 8³·110² = 23,002,200 < P fails at P = 4·10⁶: the separation radius 70 or the τ bound must shrink.
Even side: median 128/√P = .064 at 4·10⁶ (fine with .05·7); §2.2 |t| ≥ 4 total .4314 + .064 = .4954 < .5 (thin);
§2.4 (H/P)(S/P)M√P ≈ 1.67 > 1 (fine). Expected weakest: the claimed "exact halving" of the alias mass by
frequency parity (does it hold for both parities of h and of the alias, at both ends, with the λ = b/m dilation?),
and any constant that is quoted from PR 34 unchanged but secretly depended on P ≥ 3.6·10⁷.
