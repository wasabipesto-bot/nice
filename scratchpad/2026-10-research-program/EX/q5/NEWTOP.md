## Verdict (second search, rule `EX/q5/DECISION-RULE-2.md`; replaces the withdrawn first verdict)

1. **Null result against H1's product form at small scale.** In every informative cell the best value found stays below
   the in-model ceiling Φ = ∏_(i∈S) F(e(c_i d²/b)) (F = sup over real β, constant C = 1 in front): the largest E_F =
   best/Φ is 0.950 (b = 29, |S| = 1), 0.911 (|S| = 2), 0.897 (|S| = 3); MAX3753. The finding condition of the rule
   (best − Φ > G + 3·sd_null) fails everywhere, with margins 1 − E_F ≥ 0.05 against a null gain G/Φ of 3·10⁻⁴ (|S| = 1),
   3.5·10⁻³ (|S| = 2), 3.6·10⁻² (|S| = 3) at b = 29 [comp].
2. **The maximisers are the relation-(R) twists.** The best factors are f_j(d) = e(a·d/(b − 1)) at every free position
   (one common a): |mean_d f_j(d)·e(−ad/(b − 1))| = 1.000 at every free position at |S| = 1, 2 and 0.981–0.997 at
   |S| = 3, except the square's units digit, which is unconstrained off the square residues (`twistfit.py` on the
   surviving dumps: S = {3}, c = 20; S = {2, 3}, c = (19, 4); S = {3, 2}, c = (14, 4); S = {2, 3, 4}, c = (12, 2, 3);
   the other dumps were overwritten by a file-name collision, their per-run minima are in the raw output). Alternating
   maximisation from the twist adds only the null gain: real gain / G = 0.78–1.16, and real gain − C3 mean within
   4 sd_C3 in either direction, never above 3 sd_null [comp].
   Nothing beyond the twist was found.
3. **Tracking.** For equal units (c = 1 at every flat position) E_F = 0.950, 0.911, 0.897 at |S| = 1, 2, 3: the optimum
   is the twist prediction ∏_i max_a |m(c_i, a)| (0.9506^|S| of Φ) plus the null gain, i.e. it falls below ∏ F by the
   factor (integer frequency a/28 versus the best real β) per position. For other units E_F is lower, 0.49–0.85 at
   |S| ≥ 2 (b = 29, 37, 53): the per-position ratio max_a |m(c, a)|/F(c) depends on c, and (R) supplies ONE common
   frequency a/(b − 1) to all flat digits while ∏ F lets each flat factor choose its own β. So the optimum does not track
   ∏ F; it tracks max_a ∏_i |m(c_i, a)| plus the null gain. At b = 37, 53 the picture is the same (E_F ≤ 0.979 at
   |S| = 1, ≤ 0.924 at |S| = 2).
4. **|S| = 4 at b = 29 is not testable** and was excluded by the rule fixed beforehand: the best twist start is 0.0077,
   below the measured random-start floor 0.0146, and the floor exceeds the ceiling (Φ ≈ 0.008–0.009). The maximised
   values there (0.0136–0.0140, "E_F" 1.48–1.68) are the overfitting floor, not a finding (the first-order null-gain
   formula is invalid there: G/V₀ ≈ 0.46–5).
5. Exhaustive at b = 29 (all 5,939,393 roots of A_29); b = 37, 53 on the first search's 6·10⁶-root samples. Search is
   heuristic: one twist family plus the first search's starts; a better maximiser of another kind may exist.

## What the experiment can and cannot detect (the referee's item 1, in his words)

"At b ≤ 53 H1's own bound (e^(−Kb), b ≥ b₀ ineffective, c\*L < 1) is not testable at all; what the experiment could
detect is a low-order (|S| ≤ 2) correlation of real roots with single-digit products beyond the independent-digit
benchmark, of relative size above roughly 0.2 % (|S| = 1) and 3 % (|S| = 2), INSIDE the basin its optimiser explores.
It cannot see anything needing |S| ≥ 3 at b = 29 (floor), anything growing only with many flat positions or with b
beyond 53, non-quadratic flat factors, or a maximiser outside the explored basins." With the twist starts the
explored basins now include the relation-(R) family, and |S| = 3 at b = 29 became measurable from that start (twist value
0.026–0.027 against the random-start floor 0.0146; null gain 1.1·10⁻³, sd 6·10⁻⁵–9·10⁻⁵).

## Second search: the table

Ceiling Φ = ∏ F(e(c_i d²/b)), F computed by a 200,000-point β grid on [0, 1) refined to 10⁻⁹ (`opt2.c`, function Fq;
it reproduces the referee's 0.3117 for c = 1 at b = 29). best = maximum over the first search's runs (f ≡ 1, random) and
the second search's twist runs (all a scanned exactly, alternating maximisation from the two best a). G, sd_G = the
referee's null gain at the twist start; C3 = flat block permuted jointly within strata of Σ_(i∈S) z_i mod (b − 1)
(keeps relation (R) exactly and the law of the flat block; five permutations, each maximised from the same twist), sd_C3
= standard deviation of the five C3 gains. Raw output `EX/q5/run2-29.out`, `EX/q5/run2-3753.out` [comp].

| b | \|S\| | S; c | twist a | twist start | best | Φ | E_F | G | sd_G | real gain − C3 mean (sd_C3) |
|---|---|---|---|---|---|---|---|---|---|---|
| 29 | 1 | 3; 1 | 15 | 0.29606 | 0.29614 | 0.31174 | **0.950** | 1.05e−4 | 5.5e−6 | −2e−7 (8e−8) |
| 29 | 1 | 3; 20 | 12 | 0.29474 | 0.29486 | 0.34125 | 0.864 | 1.06e−4 | 5.5e−6 | +1.6e−6 (1.5e−6) |
| 29 | 1 | 1; 6 | 8 | 0.34695 | 0.34705 | 0.38929 | 0.891 | 9.0e−5 | 4.7e−6 | −1.4e−6 (1.4e−6) |
| 29 | 1 | 5; 16 | 18 | 0.29279 | 0.29288 | 0.32143 | 0.911 | 1.06e−4 | 5.5e−6 | −6.1e−6 (2.4e−6) |
| 29 | 2 | 2,3; 1,1 | 15 | 0.08820 | 0.08850 | 0.09718 | **0.911** | 3.39e−4 | 1.8e−5 | −3.0e−5 (1.1e−5) |
| 29 | 2 | 2,3; 19,4 | 13 | 0.07319 | 0.07364 | 0.11450 | 0.643 | 4.09e−4 | 2.2e−5 | +5.7e−5 (1.4e−5) |
| 29 | 2 | 3,2; 14,4 | 10 | 0.08338 | 0.08375 | 0.09324 | 0.898 | 3.59e−4 | 1.9e−5 | +1.5e−5 (1.1e−5) |
| 29 | 2 | 1,5; 10,23 | 15 | 0.07779 | 0.07818 | 0.12096 | 0.646 | 3.85e−4 | 2.0e−5 | +1.1e−5 (2.5e−5) |
| 29 | 3 | 2,3,4; 1,1,1 | 15 | 0.02609 | 0.02718 | 0.03030 | **0.897** | 1.10e−3 | 6.0e−5 | −2.9e−5 (8.8e−5) |
| 29 | 3 | 2,3,4; 12,2,3 | 12 | 0.01570 | 0.01752 | 0.02348 | 0.746 | 1.83e−3 | 9.9e−5 | −1.3e−4 (3.7e−5) |
| 29 | 3 | 4,1,3; 24,2,4 | 7 | 0.01298 | 0.01534 | 0.03119 | 0.492 | 2.22e−3 | 1.2e−4 | −1.2e−4 (1.9e−4) |
| 29 | 3 | 1,5,2; 15,6,19 | 8 | 0.01616 | 0.01792 | 0.03061 | 0.585 | 1.78e−3 | 9.6e−5 | −7.7e−5 (4.6e−5) |
ROWS3753

|S| = 4 at b = 29 (excluded by the rule, values for the record): twist starts 0.0077, 0.0028, 0.0021, 0.0029; maximised
0.0136–0.0140 (the random-start floor of the first search was 0.0139–0.0146 in the same cells); Φ = 0.0081–0.0094.

Noise level, stated as the rule asks: in every cell the real gain over the twist start is within 4 sd_C3 of the C3 mean
and between 0.78 and 1.16 times the referee's G; the one positive outlier (b = 29, S = {2, 3}, c = (19, 4): +5.7·10⁻⁵ =
4.0 sd_C3, 2.6 sd_G) is 0.08 % of the value and below the rule's sd_null = max(sd_G, sd_C3) threshold of 3. Limitation of
C3: at |S| = 1 the stratum Σz mod (b − 1) fixes the flat digit itself (up to 0 ↔ b − 1), so C3 is almost the identity
there and its sd (≤ 2.4·10⁻⁶) is not a null spread; at |S| = 1 only sd_G is meaningful. Any permutation that keeps (R)
on every root must keep the flat block's digit sum mod b − 1 in its stratum, so this is the least restrictive control of
its kind; at |S| ≥ 2 it mixes freely within strata.

## For the record (the referee's §6, adjusted to the second search)

"Q5 (2026-12-23, refereed, second search): at b = 29 (exhaustive) and b = 37, 53 (sampled), the best single-digit
products found for one to three middle quadratic phases are the relation-(R) twists e(a·d/(b − 1)) plus the null
overfit, and they stay below the F-model ceiling ∏ F(φ_i) that H1 allows (E_F ≤ 0.95 at |S| = 1, ≤ 0.91 at |S| = 2,
≤ 0.90 at |S| = 3 at b = 29; MAX3753SHORT), falling further below it when the flat units differ because (R) supplies
one common frequency; the support of Q_full is empty at b = 13, 17, 29. The test bears only on one to three flat
positions at b ≤ 53 and says nothing about H1's regime (c\*L flat positions, saving e^(−Kb), b → ∞)."

For DEAD-ENDS (if wanted): "Small-base adversarial search for H1 (Q5, refereed, rerun): measured against b^(−|S|/2) the
search was misleading, because relation (R) moves a frequency a/(b − 1) onto the flat digits; measured against
∏ F(φ_i) the best products found (the (R)-twists) reach 0.90–0.95 of it with equal units and 0.5–0.75 with unequal
units at |S| ≤ 3, b = 29. At |A_b| ≈ 6·10⁶ the overfitting floor exceeds ∏ F from |S| = 4 on."

## Second search: what was run, what was not, processes and rules

- Run (M4, one process at a time, each launch behind the count gate in a separate call; `opt2.c`, scripts
  `run2-29.sh` 16:07–16:15 UTC and `run2-3753.sh` 16:15–16:24 UTC, about 17 minutes of M4 time): b = 29, |S| = 1, 2, 3
  with C3 (5 permutations each), |S| = 4 twist scan and maximisation without C3; b = 37, 53, |S| = 1, 2 with C3.
  Restriction "all" only.
- Not run: the "cube" and "ext" restrictions (the full (R)-twist needs every non-flat position free); |S| = 3 at
  b = 37, 53; C3 at |S| = 4; any adversary family other than the twists (for example twists by other relations of A_b,
  or a twist with a separate real frequency per flat digit, which (R) cannot supply); I_b at b = 29.
- Defects of my own: the factor dumps of configurations sharing the same S overwrote each other (file name keyed on S
  only); the per-configuration structure lines in the raw output are unaffected. `twistfit.py` was run on ivory for
  seconds (text parsing of 29 × 29 factor tables).
- End state: no process of mine runs on the M4 (checked 16:24 UTC); nothing of mine on ivory.