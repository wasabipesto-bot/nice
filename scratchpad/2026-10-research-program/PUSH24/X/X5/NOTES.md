# X5 — where the odds are: notes (2026-12-12, 02:51–03:15 UTC)

Lens X5 of `PUSH24/X/BRIEF.md`. Sketch and kill criterion: `SKETCH.md`. Scripts here; outputs in `out/`.
Labels: **[P]** proved or plain arithmetic, **[M]** measured (exact enumeration or Monte Carlo with a stated
sample), **[J]** judged.

## Verdict: fails

**Production's work units at bases 64 and 65 carry equal odds per unit of work to within 1 %, so no order of them
gains anything; the real unevenness (odds per unit of work rise ×1.33–1.39 per extra certified leading digit of a
top, which puts ×1.25 the average in the lowest fifth of base 65's range) can only be reached by cutting a slice
along its leading digits, and that repeats the slice's parent preparation (≈ 7.7 % of a slice at base 65 on an
RTX 3060), which leaves at most ×1.01–1.02 for the first pass and costs +7.7 % on the whole base.** Base 64 barely
has the unevenness at all (×1.06 in the best 30 %).

## 1. The model and why odds per work vary [P]

Given the certified edge digits C of n (a top's certified leading digits of n² and n³, |S| = K, plus a bottom's 2k
certified low digits), the uniform-middle model (measured to 10⁻⁴ per digit given both ends at bases ≤ 62, N5.1)
gives P(nice | C distinct) = (b − |C|)!/b^(b−|C|). Per surviving top, with the bottom law uniform, the expected
number of nice n per n under it is F(K)·G(K + 2k) with F(K) = C(b−K, 2k)/C(b, 2k); the ratio for K + 1 against K is
exactly **b/(b − K)**: ×1.33 at K = 16, ×1.36 at K = 17, ×1.39 at K = 18 (b = 64, k = 10). The search's work per
surviving top is about constant (pairs tested ≈ tops × children; the chunk skip makes tops with more digits slightly
cheaper, which I ignore, conservatively). A second, smaller effect is the composition of S against the non-uniform
low-digit law (at b = 64 the frequency of a value among the 20 certified low digits ranges 0.27–0.40 against 0.31
uniform; value 1, the leading digit of n² at the bottom of base 64's range, is among the frequent ones).

## 2. Exact test at small bases (`exp1.py`, every n of the range) [M]

Shape (f0, k) = (2, 2), bases 20, 22, 24, 25 (L = 4–5); base 28 at (3, 3) in §2a. Units: **lead** = 100 contiguous
slices of the range (40 at b = 20), which fix leading digits as the old fields did; **mid** = the value of the middle
digit of n (digit 2), the analogue of production's coordinate. Statistic before searching: the model's odds per
unit of work (work = n with both certificates distinct). Proxy to validate it, since nice numbers are absent:
D(n) ≥ b − 5 distinct digit values (9,681–58,935 events per base), with its own model prediction from the same
certificates (occupancy of the b − |C| uniform middle digits).

Calibration: realized/predicted proxy total 0.968–0.999. Per lead unit χ²/dof 1.0–1.6; per mid unit 2.0–2.8 (a
small spread the model does not carry, realized CV 0.03–0.08; not predictable by the pre-search statistic).

Share of the odds in the best 10 / 30 % of the work, units ordered by the model's statistic:

| base | lead: nice (model) | lead: proxy, model | lead: proxy, **realized** | mid: nice (model) | mid: proxy, realized |
|---|---|---|---|---|---|
| 20 | 0.125 / 0.355 | 0.131 / 0.334 | 0.123 / 0.318 | 0.109 / 0.321 | 0.105 / 0.312 |
| 22 | 0.121 / 0.340 | 0.129 / 0.318 | 0.120 / 0.307 | 0.105 / 0.310 | 0.108 / 0.317 |
| 24 | 0.158 / 0.432 | 0.130 / 0.348 | 0.125 / 0.352 | 0.106 / 0.311 | 0.105 / 0.310 |
| 25 | 0.121 / 0.340 | 0.131 / 0.341 | 0.129 / 0.342 | 0.101 / 0.302 | 0.103 / 0.307 |

- **The model's ordering is borne out**: the realized proxy share under the model's order equals the model's
  predicted proxy share within 0.001–0.016 (statistic computed from certificates only, realized counts independent).
- **The K gradient itself is borne out** (`out/b2?m5s.txt`, by top-certificate size): realized proxy per work against
  the model's, at b = 25 for top sizes 3/4/5/6: 0.976/0.983/1.148/1.297 against 0.925/0.993/1.104/1.264; at b = 24 for
  3/4/5: 0.917/0.989/1.077 against 0.975/0.981/1.053.
- **Units fixing a middle digit are flat**: model gain at 30 % of work ×1.01–1.07, ×1.007 at b = 25.

### 2a. Base 28

Not obtained: the whole-range run (3.9 × 10⁷ n, shape (3, 3), units by digits 2–3) hit the 300 s limit
(`out/b28m6.txt`, exit 124). The script does not chunk; I did not split it, since bases 20–25 already agree with the
model to within the noise and base 28 would not change the verdict, which rests on §3–4.

## 3. Bases 64 and 65, the model (`exp2.py`, `exp3.py`, `splithalf.py`, `fields_spread.py`) [M, Monte Carlo]

Shape (4, 10) at both bases (the middle-out shape; at base 65 assumed the same). Tops sampled with exact
big-integer certificates; bottoms sampled for the low law.

**K among surviving tops:** b64 {15: 7.4 %, 16: 44.6 %, 17: 47.8 %, 14: 0.3 %}; b65 {15: 4.8 %, 16: 77.9 %,
17: 13.9 %, 18: 3.3 %}. Top survival 9–14 %.

**(a) Units that fix leading digits** (1,000 contiguous slices of the range, 2,000 tops each, ordered by one seed
and evaluated on an independent seed): share of the odds in the best 10 / 30 / 50 % of the work

| base | count only | with composition |
|---|---|---|
| 64 | 0.105 / 0.312 / 0.514 (×1.05 / ×1.04 / ×1.03) | 0.108 / 0.318 / 0.521 (×1.08 / ×1.06 / ×1.04) |
| 65 | 0.128 / 0.346 / 0.536 (×1.28 / ×1.15 / ×1.07) | 0.127 / 0.344 / 0.539 (×1.27 / ×1.15 / ×1.08) |

The structure is smooth along the range. Base 65, odds per work in 20 bins from the bottom of the range: 1.24 1.25
1.28 1.15 1.09 1.05 0.99 0.96 0.96 0.94 0.92 0.94 0.95 0.92 0.94 0.94 0.95 0.93 0.91 0.93. The reason: at the
bottom of base 65's range n³ has just gained a digit while the uncertainty of a top in n³ is smallest, so tops
there certify one more digit (mean K 17.0 against 15.9 above 40 % of the range). At base 64 the same happens to n²
(n = 2⁷⁵ … 2⁷⁶), but the extra digit there is a leading 1, a frequent low digit, and the composition effect cancels
most of it (count-only profile 1.05 → 0.95 across the range).

**Per top** (finest possible unit, from the K distribution): base 64 ×1.17 in the best 48 % (the K = 17 tops); base 65
×1.43 in the best 10 %, ×1.18 in the best 30 %; the tops with K ≥ 17 hold 23.5 % of the odds in 17.2 % of the tops.

**(b) Production's fields** (coordinate (4, 8, 5): digits 5–7 fixed, every other digit free, so every field spans
every leading digit and every low residue). 50 fields (5 special values: 0, 1, b/2, (b/2)(1+b+b²), b³−1, and 45
random), 3,000 surviving tops × 80,000 bottoms per field, two independent seeds:

| base | odds per work: CV per seed | split-half correlation | real CV (√cov) | P(bottom distinct): split-half corr |
|---|---|---|---|---|
| 64 | 0.018 / 0.017 | +0.05 | 0.004 | +0.03 |
| 65 | 0.013 / 0.013 | +0.04 | 0.003 | −0.15 |

No field-to-field variation is detectable; the 2σ bound on the real CV is about 1 %, worth ×1.01 at most in the best
30 % of the work. The special values of t are not special (all within 0.97–1.03 in both seeds).

## 4. Can the search reach the unevenness? [D: derived from measured stage times]

The atomic work in production is a slice (digits 4–8 fixed), and each slice spans all leading digits; its bottoms
(parents and children) are built once for all its tops. Ordering by leading digits or by K means running a slice's
tops in two passes, which builds the parents twice (the tops themselves are split, not repeated). At base 65 on the
RTX 3060 through CUDA the parents cost 1.73 ms per slice (measured, `B65/LEVERS-RESULTS.md` step 2) of 22.5 ms
(derived: 6.02 fs per admissible n there, 1.58 × 10¹⁶ admissible n and 4,225 slices per field): **p ≈ 7.7 %**. Not
measured on the RX 9070 XT. First-pass odds per unit of cost, relative to the unsplit average (1.00):

| first pass | odds share | cost x(1 − p) + p | odds per cost | break-even p |
|---|---|---|---|---|
| lowest 20 % of the range | 0.25 | 0.262 | 0.95 | 6.3 % |
| lowest 30 % | 0.345 | 0.354 | 0.97 | 6.4 % |
| lowest 50 % | 0.546 | 0.538 | 1.01 | — |
| tops with K ≥ 17 (17.2 % of tops) | 0.235 | 0.236 | 0.995 | 7.6 % |
| all tops but K = 15 (95 %) | 0.966 | 0.954 | 1.01 | — |

The best split gains ×1.01–1.02 in its first pass and costs +7.7 % on the whole base (the parents built twice). A
coordinate that fixes leading digits instead of digits 5–7 is the same split made permanent, at the same cost. If
base 65 is finished, order is worthless anyway; if it is not, its whole odds are 3.17 × 10⁻⁴ (YIELD.2). The chunk
skip (ignored above) acts inside a slice and would make high-K tops somewhat cheaper; it could move the K-split's
0.995 a few percent up, not to ×1.1.

## 5. What is proved, measured, judged

- [P] The per-digit factor b/(b − K) and the formula for the odds of a surviving top under the model.
- [M] Bases 20–25 exact: the model's per-unit ordering and its K gradient are matched by the realized near-nice
  proxy; middle-digit units are flat. Bases 64/65: the Monte Carlo numbers above (two seeds each, split-half).
- [J] That the K-gradient of the proxy transfers to niceness itself at bases 64/65 (it is the same mechanism, and
  the middle's uniformity given both ends is measured only to base 62). That base 65 uses the (4, 10) shape. The
  parent share p (one measured kernel time over a derived slice time). The chunk skip is ignored (it would make
  high-K tops cheaper and raise the gradient, but not change the slice-level conclusion: it acts within a slice).

## For the dead-ends file

- **Ordering the work by where the odds are** (X5, 2026-12-12; `PUSH24/X/X5/NOTES.md`): [M] under the uniform-middle
  model the odds per unit of work rise by b/(b − K) per extra certified leading digit of a top (×1.33–1.39 at bases
  64/65), which puts ×1.25 the average odds in the lowest fifth of base 65's range (base 64: ×1.06 in the best 30 %),
  and the realized near-nice counts at bases 20–25 follow the model's per-unit ordering within 0.016. But
  production's fields fix digits 5–7, so every field spans every leading digit and their odds per unit of work are
  equal to within 1 % (split-half, 50 fields); reaching the leading-digit structure means splitting slices, which
  builds their parents twice (≈ 7.7 % of a slice at base 65 on an RTX 3060), so the best split gains ×1.01–1.02
  in its first pass and costs +7.7 % on the whole base.
