# PR 228, referee B: first reading (written before the contribution's proofs were read)

**The recorded step (O = C4.36 §2, §3.2, §3.4, equation (2)).** p prime (large), R ≥ 1 prime to p, b = pR,
d ≤ i ≤ s, m = ⌊i/100⌋, r = i − m, 1 ≤ l ≤ h = n+1, j = i − l. Root y uniform mod p^i with y ≡ 2 mod p; words
V_e = R^i·(R^(−i)y^e mod p^i), e = 2, 3, read units first, zeros kept, in pairs (square, cube). ν_i f = E_y of
∏_s F_s(q_s)·f(S), F_s(q) = p^q/(m_s)_q for q ≤ ⌊p/2⌋ and 0 above, m_s = p − 1_{s=0}, on prefixes with 2i distinct
nonzero digits (0 otherwise). Π_l: average over T² (T = b^(m−l)R^l·Z mod b^m) of the two upper m-digit words,
applied to weight and payoff together. Exact part of (2): E_y Π_l[weight·f] = ν_j E_draw[1_survive f(S_end)],
where ν_j is the weighted law of the root at depth j (its own inverse R^(−j) ≡ R^l·R^(−i) mod p^j), the payoff
may depend on the lower root, and E_draw exposes l pairs from the low end, square before cube, each letter
uniform among the remaining nonzero letters of the bin fixed by the class condition v + b^j·C ≡ 0 mod R^(j+l),
the letter deleted; O states it for the draw to the end without killing, with the survival indicator.
Quantitatively |ν_i f − E_y Π_l[weight·f]| ≤ ε_i = p^(−i/1000) for f = 1 and the exponential tests (§3.3).

**What would refute the exact part.** One small (p, R, a₀, i, k, l) and one path whose two sides' masses differ;
since the claim is for every payoff, compare the two sides as measures on whole digit paths (x, v′).

**Small exact cases.** p = 5, 7; R = 1, 2, 3, 4, 6 (composite included); a₀ = 2 and another unit (3), and a
non-unit a₀ = 0 for the "any a₀" claim; i = 2..4 with k = 0, 0 < k < m, l = 0 and l = m (m = i − r, r ≥ 1 so
that j ≥ 1). Enumerate all p^(i−1) roots, all p^(2l) offset pairs; build the drawn side from roots at depth j with
the inverse R^l·c. p = 5 (⌊p/2⌋ = 2) and small R make the cap and the bin of zero bite.

**Where a formal statement may fall short.** (1) The payoff F(x, v) is a function of the digits only: the
lower-root dependence O allows may be lost (harmless if every later use is a digit function). (2) The killed
recursion D_l against O's unkilled law with the survival indicator: equal on every payoff when the unkilled law
exists (counts only increase, the step probabilities agree until the first violation), so a remark; but the
unkilled law needs ⌊p/2⌋ + 2l ≤ p − 1 in a bin and is not defined in general. (3) The cap convention (kill
when q_s ≥ ⌊p/2⌋ before the letter, i.e. a count above ⌊p/2⌋) and m_s = p − 1 in the bin of zero. (4) The
rates: the size hypotheses (100^(2000N) ≤ p³, i ≥ 160900) are astronomically far from any computable case, so
the rates are untested by computation; the question is only whether they are the recorded ε_i on the recorded
ranges, or carry a condition the record does not meet. (5) The redraw with carries: adding b^k·R^l·a modulo b^m
shifts the top l digits with carry out of the word dropped, which is the coset of O §3.2 exactly.
