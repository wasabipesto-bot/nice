# XII-2 kill test: hole (v), c = m − 2 at the low end with m/4 = 2P (written 2026-12-12 04:12 UTC)

**Outcome: passed. No killing word.** Every end-passing word in the family has at least 21 values shared between the
three mirrored middle square segments and the forced low digits of m − 2, in every base up to 20,000.

## What was run (`kt.py`, `kt_all_check.py`; my own library `xlib.py`, validated in `v0_validate.py`)

Bases b = 8P + 1 (m = 8P, M = m/4 = 2P, P prime, b mod 5 ≠ 1). Low digit c = m − 2, high digit a either in the family
(a = 2r, r³ ≡ t mod 2M; only t = ±1 occurs since M is even) or, in the second run, **every** a ≠ c. End-passing means
u ≤ K(a), v = L − u ≤ J(m − 2); **no digit-sum filter**. Exact n² and n³ (big integers). Forced low digits: positions
2 … v − 3 of n² and of n³. Mirrored square segments of n²: S1′ = [L+v, 2L), S2′ = [max(2v, L), L+v), S3′ = [v, min(2v, L)),
5 positions trimmed at each boundary. Also every segment of n² and n³ above position v.

| run | bases | end-passing (a, m − 2) pairs | words | min shared values, mirrored segments | min, all segments | words with none |
|---|---|---|---|---|---|---|
| family a, `kt_400_6000.out` | 117 bases, 400–6,000 | 13 | 1,183 | 21 (b = 3,513) | 55 | **0** |
| family a, `kt_6001_12000.out` | 107 bases | 17 | 3,708 | 255 | 855 | **0** |
| family a, `kt_12001_20000.out` | 128 bases | 12 | 4,608 | 98 | 1,480 | **0** |
| every a ≠ m − 2, `kt_all_400_3000.out` | 59 bases | 98 (6 in the family) | 1,638 | (> 0 in all) | | **0** |
| every a ≠ m − 2, `kt_all_3001_6000.out` | 58 bases | 36 (7 in the family) | 2,245 | (> 0 in all) | | **0** |

Every family partner a of m − 2 in these pairs has p_a odd (p = (r³ − t)/(2M)), as the parity rule predicts for
M ≡ 2 (mod 4). 7 of the 9,499 family words also pass the digit-sum congruence, so Lemma 5 alone does not close the
hole (v₂(m) = 3 is allowed); the middle segments do, in this range.

Below 400 (`kt_100_2000.out`, b = 105 only): 11 words with no mirrored collision, all at L = 21, where trimming 5
positions at each end leaves the segments empty; these are degenerate, not counterexamples (and b = 105 is inside
the exhaustive verification to 100,000).

## Independent re-checks of the two checks the dialogue's verdict rests on

**(i) Factorisation rule** (`r1_factor.py`, outputs `r1_factor_*.out`; my J from the b-adic inverse c²·m⁻², my K
from long division of (a/m)², (a/m)³, not the carry recurrences): every family digit, both ends, every base
1,000–18,000 with 4 | m, b mod 5 ≠ 1 (51,148 ends). **Reproduced exactly:** 2,365 runs ≥ 0.075·m, M prime in 1,667,
M = 2·prime in 698, none otherwise. Max run/m for any other M: 0.069 (1,000–5,000), 0.064, 0.063; for M a power of 2:
≤ 0.025. Every long run with M ≡ 2 (mod 4) has p odd (194 + 289 + 215 = 698 of 698); p even occurs only with M odd.

**(ii) Cross-end curve** (`r2_conic.py`, `r2_conic_400_2999.out`): all end-passing triples (b, a, c), both digits in
the family, 400 ≤ b ≤ 2,999: **190 triples (as the liaison)**; actual cross cube–cube coincidences counted from the
digits themselves, conic classified from the normal form I derived (PROOF.md §2). **Reproduced:** the only triple with
a singular anisotropic conic for an admissible h is b = 693 (a = 690, c = 668), for every one of its 18 allowed u, with
0 coincidences; among the 74 triples with predicted volume ≥ 10 at the middle allowed u, actual/volume is 0.54–1.47
except b = 693 (0.00). (The liaison had 77 triples, 0.54–1.46, with a different choice of u.)

So the kill test does not kill the approach; I go on to the proof.
