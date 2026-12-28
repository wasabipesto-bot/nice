# R2, FIRST.md: where the size of R (or of b against p) enters O §2 to §7

Written after reading O whole and before opening any check report or later contribution
(`date -u` at start: Mon Dec 28 03:42 UTC 2026). O = `contrib/lumen/offset-words/NOTES.md`.
Notation: R ≤ p^A, so b = pR ≤ p^β with β = A+1; O has A = 7 (β = 8), the wider range A = 9 (β = 10).
s = ⌊⌊(b+3)/5⌋/2⌋ ≤ b/10, so i ≤ s ≤ p^β/10. n = 800, h = 801, m = ⌊i/100⌋, D = ⌊i/4⌋, d = ⌈p^{2/5}⌉.

| # | O line | as O states it | what changes at R ≤ p^9 (A = 9, β = 10) |
|---|---|---|---|
| 1 | L12 | p^6 ≤ R ≤ p^7 | hypothesis; becomes p^6 ≤ R ≤ p^9 (lower bound unused in §2–§7) |
| 2 | L92–106 (§2) | d = ⌈p^{2/5}⌉, ≤ 4l+3 exclusions, cap automatic, ν_i1 = 1+O(d²/p) | none: per-step count is per bin, R-free |
| 3 | L158–160 (§3.1) | "b^{2m} ≤ p^{16m} boxes ... since i ≥ d and i ≤ p^8" | b^{2m} ≤ p^{20m}. Exponents with m = i/100, D = i/4: first term 2mβ − D = i(20−25)/100 = −i/20 (no margin for (log N)^2 and floors); second term m(2β+1) − i/2 + D = i(21−25)/100 = −i/25 > −i/20. **The claim TV ≤ p^{−i/20} fails**; what holds is p^{−i/25 + O(log i)}, e.g. ≤ p^{−i/30}. Positivity needs m < i/(4(2β+1)) = i/84: m = i/100 still fine. i ≤ p^8 becomes i ≤ p^{10}: harmless (p^{−ci} with i ≥ d absorbs (i log p)^2 for any i). |
| 4 | L183, L200 (§3.2) | (1) ≤ p^{−i/400} from sqrt(4p^{−i/20} + p^{l−m}) | with §3.1 at p^{−i/30}: sqrt(4p^{−i/30} + p^{h−⌊i/100⌋}) ≤ p^{−i/400} for i ≥ d, large p. Survives; dominated by p^{l−m}. Depends on m, not on R otherwise. |
| 5 | L207, L245–248 (§3.3) | cost 4^i 16^{2i}; ε_i = p^{−i/1000} "even summed over polynomially many choices" | the number of choices is N_* = 2|H| ≤ 6R^{n+1} ≤ 6p^{9(n+1)} (was p^{7(n+1)}): still polynomial, absorbed because i ≥ d = p^{2/5}; threshold for p moves. Needs (p^{3/2000}/1024)^i ≥ N_* e^{2t}. |
| 6 | L288 (§3.4) | p−1−⌊p/2⌋ choices per bin, l ≤ h | R-free |
| 7 | L303–304 (§4) | narrow count p^n/R + O(1); ≤ R + R^n + R^{n+1} tests, "polynomial in p" | p^{n−9} still large; tests ≤ 3p^{9(n+1)}: L_* grows by factor 9/7, still O(log p) |
| 8 | L315–319 (§4) | "At positions u < n−8, v ≥ 9 ... at most p^{v−1}/R + 1 continuations, so O(1/p)" | needs p^{v−1}/R ≳ 1, i.e. v ≥ A+1. At A = 7, v ≥ 9 gives p^{v−1}/R ≥ p. **At A = 9, v = 9 gives p^8/R ≥ p^{−1} only, denominator p^v/R − 1 can be 0: fails.** Need v ≥ 10, i.e. the "last eight" become the last nine. |
| 9 | L324–330 (§4) | (p^v/(Rb^t)+1)/(p^v/R−1) ≤ 3/b^t "for (v,t) = (800,80) and v ≥ 80, t = 8, using R ≤ p^7, b ≤ p^8" | holds iff p^v/R ≥ (b^t+3)/2; sufficient v − A ≥ βt. A = 7: 793 ≥ 640, 73 ≥ 64. **A = 9: 791 ≥ 800 false; 71 ≥ 80 false. Both fail.** |
| 10 | L321–336 (§4, the tiers) | top 80 digits ≤ 3× uniform; repeats earlier/top-eight via conditioning on first n−80 digits | tiers at general A: small tier t₁ = A (v ≥ A+1); middle tier needs continuation v ≥ (A+1)t₁ + A = A²+2A; top block T ≥ (A+1)² = 100 and n ≥ (A+1)T + A. **At A = 9 this needs n ≥ 1009; n = 800 gives only T ≤ 79.** The pair (P₁, P₂) with P₂ in the top nine and P₁ in [n−99, n−80] is not covered with n = 800 by O's argument (shorter continuations do not equidistribute their top digits). Repair: n ≥ 1009 (e.g. n = 1009 or larger, T ≥ 100, t₁ = 9), or another argument. |
| 11 | L349 (§4, (3)) | proportion R^{−1}(1+O(R/p^n)) | R/p^n ≤ p^{9−n}: fine |
| 12 | L356 (§5) | 3/4 ≤ λ_j up to pinned depth | λ ≥ 1 − 2s/b ≥ 4/5: R-free |
| 13 | L387–393 (§5.1) | density ≤ 3^{2n}; offset O(1/R); letter 3/p ⇒ O(1/b) | R-free except through n (constants grow if n grows) |
| 14 | L399–444 (§5.1) | D < 1/10 ⇒ no cap; density λ^{−2n}(1+O(D+1/p)); offset R^{−1}(1+O(D+1/p)) | uses §4's narrow-test estimates (items 8–10) and the narrow tests of (3); R/p^n ⊂ O(1/p). Constants depend on n via (3/4)^{−2n} |
| 15 | L461–462 (§5.2) | λ_{i−1}^a − λ_i^a = 2aλ_j^{a−1}/b + O(b^{−2}), h fixed | R-free |
| 16 | L475 (§6) | N_* = 2|H|, L_* = log N_* = O(log p) | L_* ≤ 9(n+1) log p + O(1) (was 7(n+1)) |
| 17 | L509 (§6) | (t+t²)/p ≤ 1 eventually | R-free |
| 18 | L523 (§6.1) | t_i ≤ e^K p^{1/4} for i ≤ s | uses s ≤ b (s ≤ b/10): R-free |
| 19 | L545 (§6.1) | 2ε_{i−1} ≤ 1/b eventually | silent b against p: needs p^{(d−1)/1000} ≥ 2b, b ≤ p^{10}: holds for large p, threshold moves |
| 20 | L546, L568–571 (§6.1–6.2) | c = O((1+log p)/b); A_i ≤ M exp(ci); M = O(hN_*); max A_i ≤ p^{O(1)} | c·s = O(L_*·s/b) = O(log p) uses s ≤ b/10; M = O(h p^{9(n+1)}); the O(1) exponent grows with A and n |
| 21 | L559–560 (§6.2) | small depths D = O((2d+1)/p + d/b), t_iD = o(1) | R-free |
| 22 | L581, L589 (§7) | mass where D ≥ 1/10 ≤ p^{O(1)} e^{−p^{1/4}/10}; per-step loss | exponent O(1) is the one from item 20 |
| 23 | L592 (§7) | "There are at most p^8 steps" | at A = 9 at most p^{10}/10 steps; p^{10}·p^{O(1)}e^{−p^{1/4}/10} = o(1); Σ 2ε_{i−1} ≤ O(p^{−d/1000}/log p) independent of the step count |
| 24 | L593–595 (§7) | p^{s−1} roots, weight ≤ 3^{2s} | R-free |
| 25 | L19–20, L49–52 | "threshold asymptotic, uniform in this range"; constants depend on n, h | every "sufficiently large p" threshold depends on A (items 5, 19, 20, 23) and on n |

Expected outcome before reading §2.1: O's own constants fail at A = 9 in §3.1 (exponent i/20 only; harmless
downstream) and in §4 (items 8, 9, 10: the thresholds 8, 80 and the block length n = 800 itself). A correct
§2.1 must change n (to at least 1009 with O's tiered argument), the small tier (8 → at least 9), the top block
(80 → at least 100), and restate §3.1's exponent; with n changed, h = n+1, the condition m > h (i ≥ 100(h+1)),
the density 3^{2n}, λ^{−2n} and L_* all move with it but stay constants.
