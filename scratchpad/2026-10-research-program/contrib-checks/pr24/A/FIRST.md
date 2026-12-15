# PR 24 (c12-bridge), referee A — before reading the proof

Written after reading only the theorem statement (PROOF.md lines 1–8).

## Statement in my words
For every integer b with m = b − 1 ≥ 10^72000, put L = ⌈b/5⌉. For every pair of digits a ∈ [1, m], c ∈ [0, m]
(a = c allowed) and every split u, v ≥ 1, u + v = L, the number n = [a]^u [c]^v (base b, a repeated u times
then c repeated v times) satisfies D_b(n) ≤ (1 − 10^−12000)·b, where D_b(n) is the number of distinct base-b digit
values occurring in the (unpadded) digits of n² and n³ together. Uniform over all factorisations of m.
Corollary claimed: no nice two-run number in such bases (a nice number has n²,n³ digit-length sum exactly b with
all digits distinct, forcing digit length L = ⌈b/5⌉ — to be checked — and D = b).

## What would refute it
A base b with m ≥ 10^72000 and a two-run root with D > (1 − δ)b, δ = 10^−12000: not testable directly. Refutation
must come from a failed step: a bound not uniform in m/factorisation, an error absorbed by something that can be
smaller, a miscounted exponent. Also the corollary: does nice ⇒ length L exactly (the digit-length of n² + n³ is
5L − {0,1,2,...}; check which lengths give b).

## Small exact cases
- The model of CD §1 (digits of (mn)^p near low positions given by floor(b·{F_p(i)/m})) can be tested on exact
  small bases b = 11…200 with explicit two-run words: compare true digits to the model away from boundaries.
- Count of exceptional positions (phase zero, omitted places) on small words.
- Any finite lemma about congruences / Fourier coefficients can be tested numerically at small m.
- The constants: recompute 72000 / 12000 exponent ledger exactly with integer/log arithmetic.

## Where a proof of this shape is weakest
- The inverse estimate "scaled by length": an L∞/L² inverse theorem whose constant depends on block length; if
  blocks can be short (e.g. many split classes mod d when m | dX with d large), the length-scaling may fail.
- Regimes depending on the size of the step's denominator: the regime boundary has to be uniform in m.
- "Square locates the terminal coefficient": cancellation over complete periods may make the lift small when the
  period divides the length; the claim it can't must be checked for all a, c, u, v (including a = c, c = 0, c = m).
- Exponent ledger: δ = 10^−12000 vs m ≥ 10^72000 → a 6× ratio; any loss like δ^−k with k > 6 would break it.
