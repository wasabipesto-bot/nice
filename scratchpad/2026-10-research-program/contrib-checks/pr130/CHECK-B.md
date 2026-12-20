# PR 130 (`finite-square`), referee B (written 2026-12-20, finished 14:44 UTC)

## Verdict: PROVED, WITH THE GAPS FILLED BELOW

The two gaps are small and are filled below: gcd(d, m) = 1 is used but never stated, and Lemma C is cited
from #124. I re-derived Lemma C independently in both ranges, with its exact constants. I found no false step and
no constant that is too optimistic. My own code built 445 real pairs and found no long end.

**Recordable statement.** For every m ≥ 16,000,000 and 1 ≤ x < m with gcd(x, m) = 1, if m | x² − d for an
integer d with 1 ≤ |d| ≤ 10 and t₀ = min(x³ mod m, m − x³ mod m) ≥ 20, then with b = m + 1 neither end of x is long:
J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉ (the package's `JGe`, `KGe`, `Long`). Its specialisation to |d| ≤ 5, t₀ ≥ 21 is,
as mathematics, exactly the field `c12_65a` of `Remaining6`. Referee A checks the Lean types and the compile.

**Remark on the hypothesis t₀ ≥ 20 (new, proved here).** t₀ ≡ ±dx (mod m), so t₀² ≡ d³ (mod m). For
m ≥ 16·10⁶ and t₀ ≤ 3999 this forces t₀² = d³. So the only pairs with t₀ < 4000 are x ≡ ±1 (d = 1, t₀ = 1),
x ≡ ±2 (d = 4, t₀ = 8) and x ≡ ±3 (d = 9, t₀ = 27). Pairs with t₀ exactly 20, or near it, do not exist. Under the
other hypotheses, t₀ ≥ 20 and t₀ ≥ 21 both say only "x ≢ ±1, ±2". Every other pair has t₀ = 27 or t₀ ≥ 4000.

## The proof re-derived (§§1–4 of `PROOF.md`)

**§1 (labels).** I derived the high digit j of (x/m)² as ⌊b{x²(1 + m(j−1))/m²}⌋, with address a = j − 1.
Digit k ≥ 2 of x²/m² is ⌊b{x²(−1 + m(k+1))/m²}⌋, with a = k + 1. Here b^(j−1) ≡ 1 + (j−1)m (mod m²), and
XII5 Lemma 1(a) applies: no carry passes digit 1. Since lead0 ≤ 1 for squares and ≤ 2 for cubes, a high end
u ≥ E gives addresses 1 … E−4 and at least E − 6 cube positions. A low end v ≥ E gives addresses 3 … E−2 and
the cube positions −1 … −v.

With x² = d + mn I derived ⌊b{w}⌋ = (⌊bεx²/m² + ad/m⌋ + ad) mod b. The window has centre B = A + 2L − 1 and
s = ±L chosen with sd of the right sign. The perturbation |(s+i)d/m| ≤ (2L−1)|d|/m < 1/2 moves c away from the
nearer integer, because 2L|d| ≤ m/2 (this needs |d| ≤ 10 and L ≤ m/40). So the floor is constant, and all
Y + di (|i| < L) are square labels. This holds for both signs of d and both ends. The addresses used,
A … A+4L−2, lie in the block (4L ≤ E − 8). The cube window has 2T − 1 ≤ E − 6 positions.

**§2 (cyclic test).** V(k)/N = F(k)/m − (Y + 1/2)/b holds exactly. If a summand of G_N(V(k)) is nonzero, then
bF/m ∈ (Y + di + bq, Y + di + bq + 1) because |j| < K, so the cube label equals Y + di (mod b). G_Q = Σ_h W_Q e(vh/Q)
by finite orthogonality, and W_Q is a product of two Fejér kernels over Q, so W_Q ≥ 0. G_N(0) = 1 because
|Di + j| ≤ 20K(L−1) + K − 1 < N, and |j| < K < |D| forces i = j = 0. Writing h = mj gives exactly G_P/m.

**§3 (lower side).** f(u) = max(0, 1 − (P/K)‖u‖) with P/K = 2b/m, because 2K < P leaves at most one
representative. u advances by X/m per step. Three points on a circle have pairwise distances summing to at
most 1. These give f_i + f_{i+h} ≥ 2(‖hβ‖ − 1/m), and the mean is at least (1 − h/T)(‖hβ‖ − 1/m). In every case
‖hβ‖ ≥ 3/10 or ≥ 2/5. In the third case h ≤ m/50 + 1 ≤ 0.4000075·T at m = 16·10⁶; this is where t₀ ≥ 20
enters, and the threshold is t₀ ≳ 19.5. The exact worst mean is 0.2399994 ≥ 0.239. Then Σ B_L = L.

**§4 (upper side).** The translation estimate uses offsets (i, j) = (j, 2m²dj), since P − 2K = 2m². It gives
G_N(Pdj) ≥ (1 − j/L)(1 − 2|d|j/m), and m ≤ 41L for m ≥ 4920. The tail bound is Σ_{m∤h, n_h ≥ B} W ≤ 61(H−1)/m < 61/B,
using |Σ_{j<H} e(jα)| ≤ 1/(2‖α‖) ≤ H/2. Write r = m/gcd(h, m). Then α_h = dh/m has a denominator dividing r and
is nonzero mod 1. That needs gcd(d, m) = 1 (gap 1), so m ≤ n_h r.

**Lemma C, re-derived independently.** Expand e(θn(n−1)/2) in additive characters of period R: R = r for
odd r. For even r the function is antiperiodic with period r, so only odd ℓ occur, and |G| = √(4r) for the
Gauss sum modulo 2r. Summing the Fejér transform over ℓ gives exactly r·Σ_{n≡0 (r)} w(n). This yields √r/T
when T ≤ r, and 1/√r + r√r/(4T²) when T > r, because T + 2Σ_t (T − tR)₊ ≤ T²/R + R/4. The constants are
exact as cited.

**The common bound.** √m/T ≤ 4000/799,997 = 0.00500002 ≤ 0.005001. For √n_h ≥ 18,
√n_h/4000 + 1/(4·894) ≤ 0.005001 + (⌊√n_h⌋ − 17)/4000, since 18/4000 + 0.00027964 = 0.00477964. For
√n_h < 18 the bound is immediate. Σ_{j≥0} (18+j)⁻² < 1/17.

## Margins, in exact arithmetic

| Quantity | Value |
|---|---|
| Proven upper bound | 5001/10⁶ + 61/68,000 = 100,267/17,000,000 = 0.00589806 |
| Upper bound below 59/10000 | 33/17,000,000 ≈ 1.94·10⁻⁶ |
| Proven lower bound, worst m = 16·10⁶ | 0.239·399,998/16·10⁶ = 0.00597497 |
| Lower bound above 59/10000 | ≈ 7.50·10⁻⁵ |
| Lower bound with the exact mean 0.2399994 | 0.0059999 |
| Total slack between the proven sides | ≈ 1.0·10⁻⁴ (1.7 %) |

The slack is set by the first Lemma C case, 20/√m. Asymptotically the upper side is 23.59/√m and the lower
side is 0.006. They cross at m ≈ 1.55·10⁷, so the threshold of 16·10⁶ has about 3 % room. Nothing degrades as
m grows: the proven upper side falls like 1/√m and the lower side tends to 0.24/40.

## Computation (M4, `~/claude/contrib-check-pr130-b/`; copies in `pr130/B/`)

`fs.c` is my own program, with exact 128-bit integers.

**Ends (all pairs).** It computes the ends from the definitions:
- low digits by Hensel division of x² by m² and of −x³ by m³ (mod b^v);
- high digits by long division, with lead0 as defined;
- the climb stops at the first repeat, J and K are capped at ⌈b/5⌉ − 1, and K ≥ 7.

**Label checks (all pairs).** It checks the §1 and Lemma 1 label identities on the first 3000 digits of all
four streams. It also checks the floor reduction of §1 on 572 addresses for each pair, both ε.

**The two sides (pairs with a scan).** For every Y in [0, b) and the centres z = T + 2 and z = −T − 1, it computes:
- A(Y) = avg G_N(V(k)), exactly, by second differences;
- S0 = (1/m)·avg G_P (the multiples of m), binned (error ≤ about 5·10⁻⁶);
- rest = A − S0 (the actual sum over the other frequencies), at four values of Y.

**Pairs.** 445 pairs (`gen.py`, `gen2.py`, `gen3.py`):
- m from 16,000,001 to 999,999,998, every d in ±1 … ±10;
- 33 pairs with x = ±3, d = 9, t₀ = 27 (the minimum possible);
- 177 "small x" pairs, m = (x² − d)/j, where t₀ = |d|x is the next-smallest scale;
- 120 pairs from divisors of x² − d for random x;
- 46 CRT pairs, including nontrivial roots of 1, 4, 9;
- 16 pairs with t₀/m nearest to 1/7 … 1/2;
- 64 pairs with x ≡ ±√d mod m/q, q = 3, 5, 7, which put t₀/m within O(1/m) of k/q, the worst case for §3.

**Results.**
- **No long end.** The longest end relative to m is 4.23·10⁻⁴ (m = 16,003,680, x = 6929, d = 1, K = 6764),
  against the bar 0.1. The longest absolute end is 52,886, at m = 900,025,778.
- **Label checks:** 0 mismatches in 5,339,110 digit comparisons, and 0 in the reduction checks.
- **The two sides:** 249 pairs were scanned at 498 centres, with m up to 2.44·10⁸.

| Quantity | Actual | Proven bound |
|---|---|---|
| min over Y of A | 0.011335 | > 0 |
| S0 (multiples of m) | 0.01142 to 0.01358 (0.0125 generically) | > 0.0059 |
| max \|rest\| (other frequencies) | 3.55·10⁻⁴ | < 0.0059 |

- The minimum of S0 comes from the q = 3 pairs. It matches the predicted 4/9 mean of the tent over three
  equally spaced points.
- The real lower side is 1.9 times the proven one. The real upper side is 17 times below its bound.
- max |rest| falls with m: 3.55·10⁻⁴ below 2·10⁷, at most 1.9·10⁻⁴ above 4·10⁷.

## Gaps and slips

1. **Gap (filled).** §4 "m does not divide hd" needs gcd(d, m) = 1. This follows from gcd(x, m) = 1 and
   x² ≡ d, but the text does not say so.
2. **Gap (filled).** Lemma C is cited, not proved. My derivation above confirms both bounds, for every r, every
   centre and every lower coefficient.
3. **Slip.** §3 states the mean as 0.239. The exact worst case is 0.2399994, so the claim is safe.
4. **Imprecision.** §2's condition "|D|L + K ≤ N" is stronger than needed: |D|(L−1) + K − 1 < N suffices, and both hold.

## Not checked

- Lean: I did not compile it or read it (that is referee A's task).
- The windows of #128 as formalised. I checked the window statement as mathematics and on the digits.
- rest is evaluated at four Y values per centre, not every Y. A itself is evaluated at every Y.
- Scans above m = 2.44·10⁸.
- The contributed `check.py` and `reproduce.sh` were not run.

## Rule breaches

None. All computation ran on the M4 under `nice -n 19`, one process at a time. On ivory I used only Python
for two text edits. Nothing of mine is left running on the M4 (`run.sh`, `run2.sh` and `run3.sh`, PIDs 29016,
29983 and 30099, all ended with ALLDONE) or on ivory.
