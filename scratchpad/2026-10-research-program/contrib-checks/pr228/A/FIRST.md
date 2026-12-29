# FIRST (referee A, pull request 228), written before reading any proof or Lean body

**The recorded step** (C4.36 = O, §2 and §3.4, equation (2); the same at C4.37 §2.1 and C4.44 §3.1 with other
block lengths). p prime (large), R prime to p, b = pR; root y uniform mod p^i in the class y ≡ 2 mod p
(C4.44: any start class u ≡ 2); words V_e = R^i·(R^(−i) y^e mod p^i), e = 2, 3, digits read units first, zeros
kept, square before cube. ν_i f = E_y[∏_c F_c(k_c) · 1_retained · f(S)], F_c(k) = p^k/(m_c)_k for k ≤ ⌊p/2⌋ and 0
above, m_0 = p − 1, m_c = p; retained = 2i digits distinct and nonzero. For d ≤ i ≤ s, m = ⌊i/100⌋ (C4.37:
⌊i/(100(A+1))⌋), r = i − m, every 1 ≤ l ≤ h, j = i − l: ν_i f = ν_j E_draw[1_survive f(S_end)] + O(ε_i), |O(ε_i)|
≤ ε_i = p^(−i/1000) (resp. p^(−i/(1000(A+1)))), for f = 1 and f = exp(±t(H − u)) with t ≤ C·p^(1/4) (C4.44:
t ≤ p^(.26)), summed over all tests. ν_j: weighted law at depth j, applied to an expression that may depend on the
lower root. The draw: l further pairs, each letter in the bin fixed by v + b^j C ≡ 0 mod R^(j+l), uniform among
the remaining nonzero letters of that bin, deleted; killed on exceeding the cap; then (O's last sentence) replaced
for l ≤ h by "the draw continued to the end without killing" with 1_survive.

**Two parts.** (E) the exact identification: projected law (top l pairs refreshed in their classes mod R^l,
independently, weight and payoff both on refreshed words) = ν_j E_draw. (Q) the error: ν_i f − projected law
is C4.46's `delta`/`timed`, bounded by its rates on C4.45's ranges.

**What would refute.** A small case (p = 5, R = 2, 3, 4, 6; i ≤ 4) where the two sides of (E) differ for some
payoff on paths; the kill placed one step off; the bin of zero with p letters; the cube's ratio using the history
without the new square; renormalisation by survival; the lower root with inverse c rather than R^l·c.

**Where a formal statement may fall short.** (1) `observed` may not be ν_i f literally (root law on a₀ + pt with
a₀ ≥ p, digit reading, the weight's cap); (2) F on the drawn side may be a function of the digits only, not of
the lower root itself: harmless if every later use is a function of digits; (3) the hypothesis j ≥ 1, R^i c ≡ 1
mod p^i (not "c the least inverse"), any a₀: check a₀ ≡ 0 mod p and l = 0, k = 0; (4) the killed recursion D_l
against O's "draw to the end without killing" (I expect them equal for every payoff by a two-line argument, but
the record must say which); (5) the rates: Lean thresholds (i ≥ 160900, 2l + 7 ≤ m, 100^(2000N) ≤ p³) against
the record's i ≥ d = ⌈p^(2/5)⌉, l ≤ h; the absence of a fixed-A = 9 rate at block ⌊i/1000⌋; "summed over
polynomially many tests" is NOT in a per-test statement (that is pull request 230); (6) 0 ∈ U.
