# PR 92 (`contrib/lumen/unit-list/`), referee B: controls from the definitions and the structural steps

Work 2026-12-18 23:52 – 2026-12-19 (end time in the last section), UTC. Working files `contrib-checks/pr92/B/`
(`FIRST.md` written before the proof was read). Computation on the M4 only (`~/claude/contrib-check-pr92-b/`, one
process at `nice -n 19`); ivory for reading, writing and one 1-second Python pass over a data file. No contributed
program was run or copied (`check.py` and `Spacing.lean` were read; `fourier.py`, `phase.py`, `test.py` not opened
beyond their names). Lean not compiled (B does not compile).

## Verdict

**NOT REFUTED.** Re-derived here: the spacing lemma (5) and its use in the row maximisation of §2 (the integrand,
the upper-sum integration, the terminal cutoff I² + J², the cutoffs i² + j² > Mt⁴ and D(|i| + |j|) > Mt²), the tail
structure of §3, the logic of §4 (relation (6), the zero line, the surcharge, r = H_Z, gcd(r, 10) = 1), the origin
bounds O of §4 and §5, the reduction r = 1 ⇒ x² ≡ −n of §5, the coherence step of §6 ((7), one sign, H_Z = rq), and
the exhaustiveness of the alternatives. The caps 231, 159 and the §5 caps (36, 26, 20, 14, 10, 7, 5, 3, 2, 1; L = 2:
2, 1) come out exactly from (4) in floating point at the stated μ. NOT re-derived: the numerical ledger (the W
columns, C, the tails, the 865 phase cases of §6 and the ratio .975107) and TL §3 (8)–(10) as used in §6: those are
referee A's part. No control contradicts the claim; every control is far from the bar.

## Recordable statement (as supported here, conditional on A's ledger)

For every m ≥ 16,000,000 (any factorisation) and every x with gcd(x, m) = 1, if J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉
then, with t₀ = m‖x³/m‖: if t₀ ≤ 20, x³ ≡ Z³ (mod m) for some Z ∈ {±1, ±2} and H_Z = m/gcd(m, x − Z) ≤ 231 (|Z| = 1),
≤ 159 (|Z| = 2); if t₀ ≥ 21, x² ≡ ±N (mod m) for some 1 ≤ N ≤ 5, or H_Z ≤ 100 (|Z| = 1) or ≤ 64 (|Z| = 2) for some Z.
(The non-cube residues t₀ ∈ {2, …, 7, 9, …, 20} have no long unit end at all, by §4's B = 20 row.)

## 1. §2, the layer integration (attack point 1)

- The cost of a mixed mode off the line is [α + b₀ − S]₊ with α = r(i, j)^(−1/2) (Lemma C: √r/T ≤ √m/(m/20 − 3)
  ≤ S for m ≥ M since the function decreases; r^(3/2)/(4T²) ≤ 1/(4√T) ≤ b₀ for r < T). The layer-cake identity
  [α − (S − b₀)]₊ = ∫_{S−b₀}^∞ 1[α > t] dt gives W = ∫ Σ_i Y_i · (Σ_{j: α(i,j) > t} x_j) dt; S − b₀ > 0 here.
- **What is maximised in a row:** for fixed i the set {j : r(i, j) < t⁻²}. Pair: m | a₁(u₀ + p), m | a₂(u₀ + q) ⇒
  m | a₁a₂(q − p) ⇒ q − p ≥ m/(a₁a₂) > mt⁴ ≥ Mt⁴. Triple: the Vandermonde determinant of the rows
  (a_k, a_k(u₀ + p_k), a_k(u₀ + p_k)²) has its last two columns divisible by m (the third because
  a_k(u₀ + p_k)² = (u₀ + p_k)·a_k(u₀ + p_k)), so m² | a₁a₂a₃(q − p)(z − q)(z − p), and with (q − p)(z − q) ≤ (z − p)²/4
  this gives (z − p)³ > 4m²t⁶. Both are right, strict, and translation-invariant in u₀ = ix²; r(i, j) =
  m/gcd(m, ix² + j) = m/gcd(m, i + jR) because R is a unit. Only consecutive pairs and consecutive triples of the
  sorted set need checking (non-consecutive spans are larger), so the DP over (last, second-last) is exact.
- **Cutoffs:** off the selected line r ≥ √m/|v| (two non-parallel vectors below that bound would give
  r₁r₂|det| < m against (2)), so α > t forces i² + j² > mt⁴ ≥ Mt⁴; and off the line r(i, j) ≥ m/(r·max(L, N)·(|i| + |j|)),
  so α > t forces D(|i| + |j|) > Mt². Both are monotone in |j|, so the allowed set is a suffix in |j| on both sides.
  The polynomial test of §4 uses |i³t₀² + j³| ≤ B²|i|³ + |j|³, valid for both signs of i and j.
- **Integration:** the set and the constraints only weaken as t decreases, so charging each step [t, 1.03t] at its
  left height is an upper sum; `check.py`'s loop condition is `M t⁴ < (I² + J²)` in scaled integers, so the last step
  reaches Mt⁴ ≥ I² + J², above which no box position survives. **The terminal cutoff I² + J² is the right one.**
  Beyond the box (|j| > J for every i; |i| > I with |j| ≤ J) §3 charges two leaders per block at
  A(√|i| + √|j|) and the rest at V(B) (three positions with α > t in a block of diameter B would need span³ > 4M²t⁶):
  derived and correct, including the K and v sums over all i ≠ 0 (so |i| > I, |j| > J is covered once).
- `best` in `check.py` (read only) implements exactly that recurrence (penultimate index < #{z ≤ z_k − d},
  antepenultimate < #{z ≤ z_k − e}, singleton and empty set included). d = 1 + ⌊Mt⁴⌋ and the least e with
  e³ > 4M²t⁶ are the least integers allowed by the strict inequalities.
- **Brute force (6)(iii)** (`B/rows.py`, `B/rows.out`): (a) my own O(n²) DP against exhaustive subset enumeration on
  the real weights x_j (w = .07, h = .029999) for every (d, e, jmin) with J ≤ 7, plus 300 random-weight instances:
  4,024 instances, 0 mismatches. (b) real gcd rows at 14 moduli of my choice (2,003 … 120,120: primes, 2^k, 3^8,
  23³, highly composite), random units, rows i ≤ 8 and four random i ≤ 512, thresholds r < T for 14 fixed and 4
  random T: 18,138 (row, height) pairs; spacing (5) violated 0 times, actual row weight above the DP maximum 0 times
  (tightest ratio 1.0000, a singleton row).
- **`Spacing.lean`, statement audit (not compiled):** `two_gap` assumes M ≤ m, x < y, a, b > 0, m | a(u + x),
  m | b(u + y), a·t² < s², b·t² < s² and concludes M·t⁴ < (y − x)·s⁴: this is (5) for the pair with height t/s
  (α > t/s ⇔ a(t/s)² < 1). `three_gap` likewise concludes 4M²t⁶ < (z − x)³s⁶. Exactly the forms used; the passage
  from (5) to the integers d, e and the DP are in writing/code only. Scan: the only hit is `#print axioms` (twice).

## 2. §4, the surcharge (attack point 3)

- (6): modulo g′ = m/r(i, j), ix² ≡ −j, so i³x⁶ ≡ −j³, and x⁶ = X² ≡ t₀² for either sign of X ≡ ±t₀; hence
  m | r(i, j)(i³t₀² + j³). Independent of the end (ε does not enter r) and of the sign of X. Zero only on the line
  j = −c²i with t₀ = c³ (c = 1, 2 for t₀ ≤ 20).
- When the selected line is not (1, −c²), `layers(small)` wrongly removes the zero-line points by the height test;
  the surcharge charges every point (k, −c²k), both signs of k, at its excess, bounded by α ≤ A(1 + c⁴)^(1/4)√|k|
  (valid off the selected line), with Y_k ≤ Y/k²: 2YA(1 + N′²)^(1/4) Σ x_{kN′}k^(−3/2). Since b₀ < S, α bounds the
  excess. The tail beyond k = 128 uses x_j ≤ 1/(πj) and ∫ k^(−5/2) (with 128·11 < 128^(3/2), an over-estimate):
  correct. **The surcharge is enough in every case, both signs, both ends.** When the selected line is the zero line
  those points are on it and (4) charges them: no surcharge needed, as stated.
- After the resultant step: X ≡ Z³ (Z = ±c) and the line is (1, −c²), r = m/gcd(m, x² − Z²); x²(x − Z) =
  (X − Z³) − Z(x² − Z²) gives H_Z | r, and gcd(m, x − Z) | gcd(m, x² − Z²) gives r | H_Z: **r = H_Z**. r | x² + Zx + Z²
  (gcd(r, (x − Z)/(m/r)) = 1); for p = 5 cubing is a bijection mod 5 so x ≡ Z and 3Z² ≢ 0; for p = 2 the quantity
  x² + Zx + Z² is odd (x odd, Z = ±1 odd or Z = ±2 even): **gcd(r, 10) = 1** holds (also for Z = ±2, where the text's
  "x, Z both units mod p" is not literally true at p = 2, but the conclusion is). Recomputed caps (`B/caps.py`, float,
  orientation only, from the stated μ = 2898 and 2274 ppm): largest r with gcd(r, 10) = 1 passing (4) is **231**
  (c = 1) and **159** (c = 2); without the restriction they would be 300 and 180, so the restriction is used and valid.

## 3. §§5–7, caps and exhaustiveness (attack point 4)

- O of §5: ξ = 0 gives wa²; ξ = ±1 a linear phase of slope X/m with ‖X/m‖ ≥ 21/m, Fejér ≤ (m/(42T))² ≤ (M/(42T₀))²,
  charged on the whole off-zero mass Y₀ − a²; ξ = ±2 at H(2) ≈ 2/M²; |ξ| ≥ 3 by ∫₂^∞. My float value .0159377 against
  the stated ≥ .015937. O of §4: w(2a² − Y₀) = .0116667 against ≥ .011666.
- §5 caps from (4) at the last μ = 7759 ppm (float): L = 1, N = 1 … 10: 36, 26, 20, 14, 10, 7, 5, 3, 2, 1; L = 2: N = 1 → 2,
  N = 3 → 1; L = 3 and N = 11: none. **Identical to the text.** r = 1 with L = 1 means m | x² + n: x² ≡ −n, |n| ≤ 5.
- §6 coherence: a zero of l³t² + n³y² needs n < 0 and N/l a rational square, so l = 1, N = c² (c ≤ 3); then t = yZ³,
  m | y(X − Z³); with m | r(x² − Z²) this gives m | h·x²(x − Z) for h = lcm(r, |y|): r | H_Z | h, (7) is right. Two
  signs (or both c = 1 and c = 2) with H ≤ 1500 would force m ≤ 4·1500² = 9·10⁶ < M (the text's 6·1500² is a looser
  true bound). With r fixed by the selected line, exceptions occur only at y with q = H_Z/r dividing h/r: the maximum
  over q of the summed increases covers the unknown H_Z. **The "shared denominator" step is sound.** The values
  100 and 64 are hypotheses of §6 confirmed by the ledger, not computed caps; I did not recompute the ledger.
- Exhaustiveness: t₀ = 0 is impossible for a unit; 1 ≤ t₀ ≤ 20 is §4 (non-cubes: contradiction; t₀ = 1, 8: X ≡ Z³ and
  H_Z ≤ cap); t₀ ≥ 21: a selected line with r above its cap contradicts (4); (L, N) beyond 64 are discarded by the
  two summed bounds; r = 1, L = 1, N ≤ 5 is alternative 1; every other (L, N, r, u₀) is §6, where the ratio < 1 is a
  contradiction unless an exception occurs, i.e. H_Z ≤ 100/64. **The alternatives are exhaustive**, granted the
  ledger.
- (5) Cited at new parameters: XII15 Lemma B(d) needs w + h < .1 − 5/m; .099999 < .1 − 5/M ≤ .1 − 5/m. The tent
  a = 1/2 − 1/M keeps z in (1/M, 1 − 1/M) ⊂ (1/b, 1 − 1/b) for m ≥ M. TL (1)–(3) and the line selection (TL (4) /
  XII15 Lemma D) are free of TL's threshold 10⁹; T = ⌊(E − 5)/2⌋ and 2T − 1 ≤ E − 6 fit the window.

## 4. Controls from the definitions (attack point 6)

Program `B/ends.c` (own): J and K exactly as defined in [C12] (XII15 §1), digits by long division in 128-bit
integers (high digits r ← b·r mod m^k; b-adic digits d = p·m^(−k) mod b with m^(−1) ≡ −1, p ← (p − dq)/b), valid to
m ≈ 1.8·10⁹. Validated against `PUSH24/XII11/data/elines_1001_1e6.txt` for every base 1,001 ≤ b ≤ 4,001: 497 E lines,
identical (and 13 identical at 1,005 … 1,061 first).

**(i) Below the range.** `elines` (1,001 ≤ b ≤ 10⁶, 5 ∤ m): **0 unit digits** with a long end (`B/units_data.out`).
The exact run (10⁶ < b ≤ 16·10⁶, 5 ∤ m, ends ≥ ⌈L/2⌉, which can exceed ⌈m/10⌉ by one): all 932,898 E lines are in
non-unit classes (`RESULT.md`): no unit line. My all-digit run m = 3 … 4,000 (every m, 5 | m included): 7,099 unit
digits with a long end, **the last at m = 900** (x = 31, K = 91); outside the stated list (headline or refined) 446
resp. 3,483, **the last at m = 758** (x = 541, K = 77, H_{±1} = 379). The data therefore control nothing near the
claim's range: unit long ends die out below 10³. All-digit scans at m = 65,536, 100,003, 131,072, 177,147, 255,255,
510,510, 999,983, 1,048,576: the longest unit end is 711, 995, 1,120, 1,245, 1,666, 2,226, 3,434, 3,359, i.e.
**≈ 2.8–3.5·√m**, and no unit end reaches m/20.

**(ii) Above 16,000,000** (`B/ctrl_summary.txt`): 15 moduli: primes 16,000,057 and 987,654,323; 16,000,000 = 2¹⁰5⁶;
3P 16,000,041; 4P 16,000,148; 2¹⁰P 16,004,096; 2⁶P 999,936,064; squares 4001² and 31013²; 2⁶3³·7·11·13·17 =
29,405,376; 4·3·7·…·23 = 89,237,148; 2·3·5·…·23 = 223,092,870; 2²⁹; 3¹⁸; 999,999,999. At each: all roots of
x² ≡ ±N (N ≤ 5) and of x³ ≡ τ (|τ| ≤ 20), all units x = Z + a·m/h for h | m up to 300 (|Z| = 1) and 200 (|Z| = 2),
i.e. well beyond the caps, and 300 random units; 26,592 digits, both ends exact. **No end reaches m/10; the longest
unit end is 11,775 = 0.000736·m** (m = 16,004,096, x = 8,689,723, J; an R-family digit with H_{−1} = 256, outside the
list). The longest end of a list digit is 9,832 = 0.000615·m (m = 16,000,000, x = 10,559,999, H_{−1} = 50). At 10⁹ the
largest is 98,607 = 0.000099·m (m = 999,999,999, x = 664,666,666, x³ ≡ −8, H_{−2} = 1,001,001, J). Ends scale like 3√m, list shape
or not. [A complete all-unit scan at the prime m = 16,000,057 (about an hour on one core) was started and then stopped by
its recorded PID after about two minutes, because I had to hand back. It produced no result and is not part of this
report.]

## 5. Planning measurement ("how large is what remains")

Exact counts of units satisfying the necessary condition (`B/count.py`, `B/count.out`; roots by CRT and lifting,
the R family by divisors h | m):

| m | shape | headline list | refined list |
|---|---|---:|---:|
| 16,000,057 | prime | 16 | 16 |
| 16,004,096 | 2¹⁰·P | 260 | 132 |
| 29,405,376 | 2⁶3³·7·11·13·17 | 4,856 | 1,584 |
| 223,092,870 | 2·3·5·…·23 | 3,624 | 1,270 |
| 999,999,999 | 3⁴·37·333,667 | 640 | 324 |

400 random m in [1.6·10⁷, 10⁹): headline mean 342, median 230, 10 % quantile 12, 90 % 788, max 2,452; refined mean 152.
For the 229 with 5 ∤ m, m ≢ 2 (mod 4): headline mean 283, refined mean 127 (max 600). So about 5.9·10⁸ open bases ×
~130–280 digits ≈ 0.8–1.7·10¹¹ digits. With my exact code (both ends, first collision near 3√m) a digit costs
0.24 ms at 1.6·10⁷, 1.8 ms at 2.2·10⁸, 4.7 ms at 10⁹ on the M4, mean ≈ 2.7 ms: **≈ 6·10⁴ core-hours (refined list)
to 1.3·10⁵ (headline)**. That is two to four times the spare Anvil allocation (~3·10⁴ core-hours): an exact
computation over every base in the gap is within reach only with a digit code several times faster than 128-bit
long division (64-bit digit formulas of X5.1), or after 94 removes the R family by proof; per base the list is small
(tens to a few thousand digits), the cost is the number of bases.

## 6. Not checked

The numerical ledger in exact arithmetic (C, the W columns of §§4–5, `tails`, `determinant(D)`, the 865 phase cases
of §6, the ratio .975107 and where it fails below 16·10⁶); TL §3 (8)–(10) as used in §6 and the summation tails of
§6; `fourier.py`'s directed bounds; Lean compile. My caps use the text's μ values in floating point.

## 7. Rule breaches

One: an orientation script (`B/caps.py`, first version with 20,000 terms) was started on ivory under the prescribed
`nice/ionice/ulimit/timeout 120` wrapper and was killed by its own timeout after 120 s; it should have gone to the M4
from the start (it then ran there in 1.7 s). Nothing was written under /tmp or /dev/shm.
