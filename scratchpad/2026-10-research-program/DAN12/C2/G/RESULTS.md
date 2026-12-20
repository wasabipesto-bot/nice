# Angle G, first experiment: results (written 2026-12-20 18:39 UTC)

Plan and criterion: `PLAN.md` (fixed before the first run; addendum fixed before the second). Programs: `gcert.c`
(counts, all exact integers; the pair-weight minimisation in double precision, value re-evaluated directly as a sum
of squares with compensated summation), `vk.py` (exact rationals), `vk_check.py` (the same values by exact normal
equations: equal on the four sets tried, `out/vk_check.out`). Raw outputs: `out/out_b<b>_<set>.txt`, histograms of
X: `out/hist_b<b>_<set>.txt`. Machine: the M4 (directory `c2-assess` of the agents' area), one process at `nice -n 19`; runs
18:31:36–18:31:38 (bases 12–20), 18:31:57–18:33:06 (22–25), 18:34:16–18:35:24 (28, 29), 18:38:11–18:38:12 UTC
(check), by `date -u` there. Every set has 0 members with X = 0 (no nice number), as it must.

Columns: V_CS = main term + Parseval bound (closed form); V_pair = best smoothed count with one free weight per pair
of positions (K = b(b − 1)/2 weights); k_min = least degree k of a polynomial q, q(0) = 1, with Σ q(X)² < 1;
J_3, J_4 = exact minimum junta counts over all triples and quadruples of positions; d_greedy = length of the greedy
junta path until the count is 0. μ = model mean.

## P = A_b (the search's own candidate sets)

| b | \|P\| | K | μ | V_CS | V_pair | V_pair/\|P\| | k_min | J_3 | J_4 | d_greedy | d_greedy/b |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 12 | 33 | 66 | 1.5·10⁻³ | 10^5.06 | 0 | 0 | 2 | 11 | 6 | 7 | 0.58 |
| 13 | 36 | 78 | 6.3·10⁻⁴ | 10^5.64 | 0 | 0 | 2 | 19 | 12 | 8 | 0.62 |
| 14 | 62 | 91 | 4.2·10⁻⁴ | 10^6.33 | 0 | 0 | 3 | 33 | 23 | 9 | 0.64 |
| 17 | 483 | 136 | 1.8·10⁻⁴ | 10^8.59 | 46.6 | 0.097 | 5 | 329 | 254 | 12 | 0.71 |
| 18 | 1,112 | 153 | 1.6·10⁻⁴ | 10^9.40 | 115.2 | 0.104 | 6 | 534 | 427 | 13 | 0.72 |
| 20 | 10,638 | 190 | 2.2·10⁻⁴ | 10^11.18 | 1,297.2 | 0.122 | 11 | 6,552 | 5,434 | 17 | 0.85 |
| 22 | 80,406 | 231 | 2.4·10⁻⁴ | 10^12.96 | 8,369.8 | 0.104 | 14 | 58,478 | 44,157 | 18 | 0.82 |
| 24 | 98,707 | 276 | 4.2·10⁻⁵ | 10^14.37 | 9,043.4 | 0.092 | 14 | 56,957 | 42,142 | 19 | 0.79 |
| 25 | 1,606,456 | 300 | 2.6·10⁻⁴ | 10^15.68 | 140,312.2 | 0.087 | 21 | 1,116,961 | – | 22 | 0.88 |
| 28 | 5,749,318 | 378 | 4.9·10⁻⁵ | 10^18.11 | 428,872.9 | 0.075 | 24 | 4,022,391 | – | 24 | 0.86 |
| 29 | 5,939,393 | 406 | 1.9·10⁻⁵ | 10^18.84 | 423,147.0 | 0.071 | 22 | 5,116,214 | – | 24 | 0.83 |

(A_15, A_19, A_23 are empty; 16 and 21 have no candidates.) At bases 12–14 the candidates are fewer than the
weights and V_pair = 0: the 33 (36, 62) collision vectors are independent, so weights exist with Σ λ_pq·[collision]
= 1 on every candidate. That is an interpolation of the list, not a certificate one could compute without it.

## P = I_b

| b | \|P\| | V_CS | V_pair | V_pair/\|P\| | k_min | J_3 | J_4 | d_greedy | d_greedy/b |
|---|---|---|---|---|---|---|---|---|---|
| 12 | 186 | 10^5.44 | 25.5 | 0.137 | 6 | 66 | 45 | 9 | 0.75 |
| 13 | 212 | 10^6.02 | 26.4 | 0.125 | 5 | 138 | 102 | 11 | 0.85 |
| 14 | 405 | 10^6.74 | 48.8 | 0.120 | 5 | 208 | 152 | 11 | 0.79 |
| 15 | 2,006 | 10^7.68 | 302.2 | 0.151 | 9 | 1,208 | 908 | 12 | 0.80 |
| 17 | 7,720 | 10^9.19 | 1,264.3 | 0.164 | 12 | 5,492 | 4,224 | 14 | 0.82 |
| 18 | 9,459 | 10^9.87 | 1,282.9 | 0.136 | 12 | 4,534 | 3,652 | 15 | 0.83 |
| 19 | 18,941 | 10^10.66 | 2,310.9 | 0.122 | 11 | 14,305 | 11,802 | 16 | 0.84 |
| 20 | 101,055 | 10^11.67 | 11,763.0 | 0.116 | 16 | 62,233 | 51,575 | 17 | 0.85 |
| 22 | 422,139 | 10^13.32 | 44,908.9 | 0.106 | 19 | 307,007 | 231,829 | 19 | 0.86 |
| 23 | 546,240 | 10^14.06 | 52,208.2 | 0.096 | 18 | 433,697 | 373,142 | 20 | 0.87 |
| 24 | 1,135,124 | 10^14.90 | 106,790.9 | 0.094 | 22 | 654,979 | 484,631 | 21 | 0.88 |
| 25 | 6,425,828 | 10^15.98 | 560,960.4 | 0.087 | 25 | 4,467,846 | – | 22 | 0.88 |

## The polynomial sieve at fixed degree (A_b): the value grows with the set

| b | V_1 | V_5 | V_10 |
|---|---|---|---|
| 17 | 91.9 | 0.94 | 0.0066 |
| 20 | 1,813 | 66.1 | 1.06 |
| 24 | 12,180 | 431 | 9.5 |
| 25 | 187,000 | 11,480 | 346 |
| 28 | 525,800 | 30,760 | 1,316 |
| 29 | 505,600 | 22,010 | 725 |

## Against the criterion

- First run (bases 12–25), by the letter: **K2 holds** (k_min ≥ 3 from base 17: 5, 6, 11, 14, 14, 21 on A_b and
  12, 12, 11, 16, 19, 18, 22, 25 on I_b; mean over {22, 24} = 14 against 2.3 over {12, 13, 14} on A_b, 19.7 against
  5.3 on I_b). **K3 holds** (d_greedy/b between 0.58 and 0.88). **K1 holds on I_b at every base and on A_b from
  base 17, and fails on A_b at bases 12, 13, 14** (V_pair = 0 by interpolation). No "survives" clause is met.
  **Outcome by the letter: undecided.** The criterion should have restricted K1 to b ≥ 17; it was not changed.
- Confirmation run (A_28, A_29; predictions fixed after the first data and before the run): V_pair ≥ 0.05·|P|:
  0.075 and 0.071, **holds**; k_min ≥ 20: 24 and 22, **holds**; d_greedy ≥ 0.8·b: 24 ≥ 22.4 and 24 ≥ 23.2, **holds**.

## Reading

- The phase-blind aggregate (V_CS) is 10⁵ to 10¹⁹, as Lemma 2b predicts (it is at least the per-mode value).
- At a fixed order the best smoothed count is a fixed share of |P|: V_pair/|P| is 0.9 to 1.6 times the model value
  2/(b + 2). Since |P| grows like b^(b/5), so does the certificate.
- The order at which a smoothed count falls below 1 grows with the base: k_min is 0.8 to 1.6 times ln |P| from base
  17 (on A_b the ratio itself rises), and 4·k_min exceeds the number of positions; a junta needs 0.7 to 0.9 of all
  positions. The best juntas of 2 to 4 positions are made of the units digits and the leading digits of the two
  powers, the positions the digit trees certify.
- Each of these certificates is evaluated from joint collision counts over P of its order. For middle positions
  those counts are sums of type (H) of the assessment: no method below one operation per candidate.
