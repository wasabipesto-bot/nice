# Pull request 232, referee A: FIRST (written 2026-12-29 00:14 UTC, before any proof or Lean body was read)

Read so far: the assignment, O (`offset-words/NOTES.md`) §2 to §7, C4.37 §2.1–2.2, C4.44 §3–§3.2, both
reports on 228 and the 228 compile report's statement section. Not yet read: anything in `adjacent-draws/`.

**The steps, from the record.** Fix p, R coprime, b = pR, a depth i, h = n + 1, j = i − h, block widths
m_i = ⌊i/100⌋ (or ⌊i/(100(A+1))⌋) and m_(i−1) at depth i − 1 (equal, or one less). For EVERY lower root
y mod p^j (with weight M_j computed with ANY inverse of R^j; 228 uses R^(m−k)c):
- (S6) O §6 / C4.44 §3.1: the draw (2) at (i, h) and the draw (2) at (i − 1, n) start at the same prefix
  (same 2j letters, same M_j), and for every payoff g of the first n new pairs (the 2(j+n) = 2(i−1) letters),
  E_long[J·g] = E_short[J′·g] where J = survival through n pairs of the long draw and J′ = survival of the
  short draw (through all its n pairs). Quantifiers: every p, R coprime, every root, every split r/k on each
  side, both cases m_i = m_(i−1) and m_i = m_(i−1)+1, g complex, no conditioning on survival.
- (S7) O §7: for f = 1, short mass − long mass at each root = E_long[J·(1 − 1_{last pair survives})] ∈
  [0, M_j]; it is 0 when the root has D < 1/10 ("both have mass one": needs p large so that no cap is reachable
  in h pairs: (λ_j − D)p − (count spent) > ⌊p/2⌋ − 2h roughly); hence ν_i 1 ≥ ν_(i−1) 1 − ν_j[D ≥ 1/10] − 2ε_(i−1).
- (S5) O §5 / C4.44 §3.2 need more: E over the long draw with J through n pairs and the LAST pair drawn
  WITHOUT killing (the unkilled kernel), which is not D_n of any killed payoff.

**What would refute or weaken.** (1) The long side defined as the killed draw stopped after n pairs, which is
E[J·g] with J inserted — fine for (S6), but then it is NOT ν_i, only an intermediate; the link to ν_i 1 must be
"long killed draw through h pairs = through n pairs then one more killed pair" (mass ≤). (2) Survival of the
last pair included before comparing (breaks equality). (3) The slack: in h = n+1 pairs a bin can receive up to
2(n+1) letters (both words in one bin), so the no-cap condition is k_v + 2(n+1) ≤ ⌊p/2⌋; n+1 would be wrong.
(4) The event {∃ bin s: λ_j − H_s ≥ 1/10} must sit inside O's {D ≥ 1/10}: O's bin test is "each bin sampled
uniformly among its p letters" (so the bin of zero has p in the denominator, H_0 ≤ (p−1)/p), centre λ_j^1,
D = max |H − λ_j| — a one-sided bin event is contained, provided normalisations agree. (5) λ_j ≥ 3/4 and
20(n+1) ≤ p must give slack exactly: H_s > λ_j − 1/10 ≥ 0.65 means spare > 0.65p, used < 0.35p (bin 0: used
≤ p−1−0.65p), and 0.35p + 2(n+1) ≤ 0.35p + 0.1p = 0.45p ≤ ⌊p/2⌋ needs care with floors at small p.
(6) Inverse convention: the short root's inverse at depth j must be R^n c′ and the long R^(n+1) c; any
two inverses of R^j mod p^j give the same depth-j word, so this should not matter, but a Lean statement
might fix one. (7) ε in the step theorems: the record has 2ε_(i−1) = 2p^(−(i−1)/1000N); a theorem with ε
bounding both gaps at q and q+1 by ε^(1000N) ≤ p^(−q) is that (e_(q+1) ≤ p^(−(q+1)/1000N) ≤ p^(−q/1000N)).

**Where I expect the formal statement to fall short.** (a) The long side as an object: a stopped killed draw,
not 228's `drawn` at depth i, so "ν_i 1" may enter only through the last-pair mass inequality. (b) The
unkilled last-pair kernel (S5) is probably absent: then 228's open passage stays open for (4) and (6), and
only §7's mass step (f = 1, where killing and indicator agree) is delivered. (c) E_j is not bounded (concentration
stays written). (d) Ranges: n = 800 with widths ⌊q/100⌋, ⌊(q+1)/100⌋; the C4.37 range A = 9, n = 1129 must be
an instance of the variable theorem (R ≤ p⁹, widths ⌊a/1000⌋), and the width conditions 2n+7 ≤ m must hold
at i ≥ d₀.
