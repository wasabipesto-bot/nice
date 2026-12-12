# PUSH24 line III: conjecture 3, a first assessment — NOTES

Explorer, 2026-12-12 02:12–02:45 UTC, ivory, Python standard library at `nice -n 19`, every run under
`timeout 300`. Scripts and their raw outputs are beside this file (table at the end). Labels used below:
**[exact]** computed with exact integers over every case; **[sampled]** uniform sampling with a stated seed;
**[proved]** a short argument written here, or a citation of an existing proved lemma; **[sketch]** an argument
I believe but have not written out or had checked; **[heuristic]** model reasoning.

## 1. What it says

**His Lean (`Statements.lean` l.36–59 with `Basic.lean`, read literally).**
- `rootLen b = (b+3)/5 = L`; `A b` = the n < b^L with `len b (n^2) + len b (n^3) = b` and
  n² + n³ ≡ b(b−1)/2 (mod b−1). For b = 2^k the target is ≡ 0 (b/2 is an integer).
- `cubeMiddle b n` = the L digits `dig b (n^3) i`, L ≤ i ≤ 2L−1 (padded digit function; on I_b the cube has
  3L−2 … 3L digits, so these are genuine digits).
- `cubeExterior b n` = all `Nat.digits b (n^2)` followed by the cube digits at positions i < L or 2L ≤ i < ℓ(n³):
  ℓ(n²) + ℓ(n³) − L = **b − L letters** on I_b.
- `MiddleUsesLeftover b n` = (exterior has no repeated letter) ∧ (no middle letter occurs in the exterior).
- `conj3` = ∃B ∀b ∈ ℬ, B ≤ b → exp(−0.85·b)·|A_b| ≤ #{n ∈ A_b : MiddleUsesLeftover b n}. ℬ = {2^k : k ≥ 3, 4 ∤ k}.
  The expression `Real.exp (-(85 / 100) * b)` is elaborated in ℝ (the binop elaborator lifts the tree to ℝ, so
  85/100 is the real 0.85, not natural division to 0).

**In one formula.** For all large b = 2^k, 4 ∤ k:

  #{n ∈ A_b : X(n) has b − L distinct letters and {M(n)} ∩ {X(n)} = ∅} ≥ e^(−0.85b)·|A_b|,

X(n) = digits of n² ‖ digits of n³ at positions ∉ [L, 2L), M(n) = digits of n³ at positions [L, 2L).

**Prose vs Lean: they agree.** "The b − L output digits outside the middle third are distinct" is `Nodup` of
the exterior; "every middle-third digit is one of the L labels absent from that exterior (repeats allowed)" is
"no middle letter in the exterior", and when the exterior has b − L distinct letters exactly L labels are absent.
Two remarks, neither a mismatch: (a) the inequality is between a positive real and a natural number, so the
statement includes "at least one such root" for every large b ∈ ℬ; (b) the middle is a "third" of the cube, not
of the output: the leftover alphabet has L ≈ b/5 labels, **density 1/5** (not 1/3).

**The constant.** His prose: independent uniform letters give P = b!·L^L/(L!·b^b) = e^(−0.8b + o(b)) (exterior
distinct: b!/(L!·b^(b−L)); then each middle letter in the leftover set: (L/b)^L). 0.85 is 0.8 plus a margin of
e^(0.05b) for model error; I found no other source for it (the handoff note, `attack/h4-typical-coverage/
nice_number_handoff.md` item 7, says the same). [exact] ln P_model + 0.8b = 1.06, 1.35, 0.99, 1.19, 1.40, 1.00,
1.20 at b = 8, 32, 64, 128, 512, 1024, 2048: the o(b) is O(1) (≈ ln √5 plus the rounding of L).

Leading-order split of the exponent −0.8b ([heuristic], ∫₀^c ln(1−x)dx = −(1−c)ln(1−c) − c):

| piece | letters | exponent / b |
|---|---|---|
| exterior distinct (E1) | 4L = 0.8b | −0.4781 |
| of which: the 2L letters the two digit trees can reach (low s and top L − s digits of n) | 0.4b | −0.0935 |
| of which: the other 2L exterior letters (n² positions ≈ s…2L−s, n³ positions s…L−1 and 2L…3L−s) | 0.4b | −0.3846 |
| middle letters in the leftover set | L = 0.2b | −0.3219 |
| total | | −0.8000 |
| (for comparison) fixing the leftover set to one prescribed L-set loses C(b, L) | | −0.5004 |

## 2. Calibration

### 2.1 Exact counts at small admissible bases [exact] (`exact_small.py`, `out_exact_*.txt`)

Every n ∈ I_b; pruning on the low digits of n² and n³ (exterior letters depending on n mod b^k) is exact.
E1 = exterior distinct; E = the full event (`MiddleUsesLeftover`). Model = |·|·P.

| b | L | \|I_b\| | \|A_b\| | E1 on I (model) | E1 on A (model) | E on I (model) | E on A (model) | e^(−0.85b)\|A_b\| |
|---|---|---|---|---|---|---|---|---|
| 8 ∈ ℬ | 2 | 7 | 2 | 0 (0.54) | 0 (0.15) | 0 (0.034) | 0 (0.0096) | 0.0022 |
| 10 | 2 | 53 | 24 | 2 (0.96) | 1 (0.44) | **1** (0.038) | **1** (0.017) | 0.0049 |
| 12 | 3 | 186 | 33 | 0 (2.88) | 0 (0.51) | 0 (0.045) | 0 | 0.0012 |
| 13 | 3 | 212 | 36 | 1 (1.60) | 0 (0.27) | 0 (0.020) | 0 | 0.0006 |
| 14 | 3 | 405 | 62 | 0 (1.45) | 0 (0.22) | 0 (0.014) | 0 | 0.0004 |
| 17 | 4 | 7,720 | 483 | 7 (11.55) | 1 (0.72) | 0 (0.035) | 0 | 0.0003 |
| 18 | 4 | 9,459 | 1,112 | 2 (6.73) | 0 (0.79) | 0 (0.016) | 0 | 0.0003 |
| 20 | 4 | 101,055 | 10,638 | 15 (15.63) | 2 (1.65) | 0 (0.025) | 0 | 0.0004 |
| 22 | 5 | 422,139 | 80,406 | 40 (59.68) | 5 (11.37) | 0 (0.036) | 0 | 0.0006 |
| 24 | 5 | 1,135,124 | 98,707 | 25 (35.04) | 3 (3.05) | 0 (0.014) | 0 | 0.0001 |
| 25 | 5 | 6,425,828 | 1,606,456 | 73 (91.33) | 15 (22.83) | 0 (0.029) | 0 | 0.0009 |
| 28 | 6 | 38,807,894 | 5,749,318 | 185 (238.92) | 19 (35.40) | 0 (0.023) | 0 | 0.0003 |
| 29 | 6 | 83,151,498 | 5,939,393 | 259 (236.55) | 22 (16.90) | 0 (0.019) | 0 | 0.0001 |
| 30 | 6 | 494,386,079 | 34,095,592 | 515 (644.89) | 36 (44.47) | **1** (0.041) | 0 (0.0028) | 0.0003 |
| 32 ∈ ℬ | 7 | 2,335,175,978 | 150,656,514 | 2,204 (2,866.23) | 138 (184.92) | 0 (0.069) | 0 (0.0044) | 0.0002 |

(b = 4, 5, 9 are in `out_exact_a.txt`: nothing.) The E hit at b = 10 is n = 69 (nice ⇒ E). The E hit at b = 30
is in I_30 but not in A_30.

**Reading.** (1) The full event cannot be calibrated by exact counts at small bases, in principle: the model's
expected number of E-roots, |A_b|·P, *decreases* until b ≈ 60 (|A_b| ≈ b^(b/5)/b against e^(−0.8b)), is below
0.01 at every base from 12 to 32, and is ≈ 0.75 at b = 64 and e^17.8 at b = 128 [exact, `out_model.txt`]. The
observed 2 hits at b ≤ 30 against a summed model of ≈ 0.35 (on I) are within Poisson noise for so few. (2) E1
does calibrate: summed over b = 17–30 the observed/model ratio on I_b is 1121/1340.3 = **0.84**; per base it
ranges 0.30 (b = 18) … 1.09 (b = 29); at b = 32 ∈ ℬ it is 2,204/2,866 = **0.77** on I_32 and 138/184.9 = 0.75 on A_32 (12 parts, all completed, `out_exact_32.txt`). The deficit is the edge effect measured in 2.2 (an O(1) factor, shrinking
with b). (3) The conditional middle event is on the model: over the E1 roots at b = 25, 28, 29 the number of
middle letters in the leftover set follows Binomial(L, L/b) (`out_exact_hist.txt`; e.g. b = 29: 66/100/68/24/1
against 64.5/100.9/65.8/22.9/4.5).

### 2.2 Stage calibration at b = 32 … 2048 [sampled] (`sample_pairs.py`, `out_pairs_*.txt`)

n uniform in A_b; mean number of equal letter pairs in the exterior against the model (#position pairs)/b; "edge"
= the low ⌊L/2⌋ and top ⌊L/2⌋ digits of each power that are exterior; "mid" = the rest.

| b | N (seed) | pairs edge–edge obs/model | edge–mid | mid–mid | all: obs − model (excess pairs) | middle letters in exterior set, obs/model |
|---|---|---|---|---|---|---|
| 32 | 40,000 (1) | 2.688/2.063 = 1.303 | 1.018 | 1.008 | 10.105 − 9.375 = **+0.73** | 0.9990 |
| 32 | 40,000 (2) | 1.299 | 1.009 | 0.995 | +0.65 | 0.9989 |
| 64 | 40,000 (1) | 1.085 | 1.001 | 0.998 | **+0.36** | 1.0008 |
| 128 | 40,000 (1) | 1.015 | 1.000 | 0.999 | **+0.14** | 0.9994 |
| 512 | 10,000 (1) | 1.002 | 1.002 | 1.004 | +0.37 (sd ≈ 0.13) | 1.0003 |
| 2048 | 1,000 (1) | 1.001 | 1.001 | 1.001 | +0.62 (sd ≈ 0.8) | 1.0008 |

The only departure from the model is a surplus of collisions among the edge letters (the units digits of n² and
n³ coincide with probability ≈ b^(−1/2) for b = 2^k, not 1/b; the leading digits are Benford-distributed), worth
O(1) expected pairs, decreasing with b; middle-regime letters and the middle-vs-exterior hits are on the model to
0.1 %. [heuristic] By the Poisson approximation P(E1) ≈ P_model·e^(−excess), so the model is right to a factor
e^(O(1)): **the exponent 0.8 is right, and 0.85 is generous by e^(0.05b + O(1))** — about e^7.6 ≈ 2,000 at
b = 128 and e^27 at b = 512 in expected count over the bound (`out_model.txt`, last column). Under the model the
statement holds from b = 128 on with overwhelming room, b = 64 is a coin flip (expected 0.75 roots against a
required ≥ 1), and b = 32 almost surely fails (expected 0.0044): "sufficiently large" is needed and B = 128 is
the model's guess.

[sampled] Middle-digit tail at a fixed interval T = [0, t): the number of middle letters in T follows
Binomial(L, t/b) down to the joint event "all L in T" (b = 32, t = 16: 3,096 vs 3,125; t = 7: 7 vs 9.6;
b = 64, t = 32: 51 vs 48.8 with N = 400,000) (`out_middle_sample_*.txt`).

## 3. What our tools give

### 3.1 Prescribing digits (the trees)

**Low end [exact/sampled, `tree_rate.py`, `out_tree_*.txt`].** T_k = residues r mod b^k whose low k digits of r²
and r³ are 2k distinct letters; P_k = #T_k/b^k. Exact for k ≤ 3 at b = 32 (27, 709, 16,811 nodes), sequential
importance sampling beyond (unbiased).

| b | k | ln P_k (tree) | ln ∏_{i<2k}(1 − i/b) (model) | difference |
|---|---|---|---|---|
| 32 | 3 / 7 = L | −0.667 (exact) / −3.543 | −0.498 / −3.358 | −0.17 / −0.19 |
| 128 | 13 = L/2 / 26 = L | −2.779 / −12.049 | −2.727 / −12.121 | −0.05 / +0.07 |
| 512 | 51 ≈ L/2 / 103 = L | −10.811 / −48.426 | −10.800 / −48.232 | −0.01 / −0.19 |

The tree has the model's density to within e^(O(1)) (the offset is the units-digit coincidence) all the way to
k = L. So the low s digits of n buy 2s distinct letters at rate ∫₀^(2s/b) ln(1−x)dx: e^(−0.0215b) for s = L/2,
e^(−0.0935b) for s = L.

**What is proved [proved: D4.10 / C6 Lemma 2.4 + CRT].** At each step at most 10k + 5 children are excluded in
the subtree r ≡ −1 (mod b) (attained), so #T_s ≥ ∏_{1≤j<s}(b − 10j − 5) for s ≤ b/10; since A_b is a union of
residue classes mod b − 1 (coprime to b^s) of length ≫ b^s, at least
**|A_b|·b^(−1)·∏_{1≤j<s}(1 − (10j+5)/b)·(1 − o(1)) ≥ e^(−0.1b − O(log b))·|A_b|** roots of A_b have their low
s = ⌊b/10⌋ digits of n² and n³ (2s ≈ L letters) pairwise distinct. The worst-case floor loses against the true
density (e^(−0.0215b)) but is far above e^(−0.85b).

**High end [heuristic].** The top j digits of n fix the top ≈ j digits of n² and n³ up to a carry, and choosing
the next digit moves the next output digit by ≈ 2(n/b^(L−1))·d resp. 3(n/b^(L−1))²·d; an analogous greedy step
excluding O(k) choices is plausible (with a constant loss per step for carries) but is not written; the sampled
edge–edge pair rates (1.015 at b = 128, 1.002 at 512) say the top letters behave like the model.

**The ceiling of prescription.** Low s and top t digits of n with s + t ≤ L reach at most 2(s + t) ≤ 2L = 0.4b
output letters, all exterior. The other 2L exterior letters and the L middle letters depend on both ends ("middle
regime"). So the best the trees can give is a root set of density ≈ e^(−0.0935b) (model; rigorously e^(−0.1b)
from the low end alone) on which the **edge half** of the exterior is distinct. The remaining event costs
e^(−0.3846b) (the other 2L exterior letters distinct and avoiding the edge letters) times e^(−0.3219b) (the
middle): **88 % of the exponent 0.8 lies in the middle regime**, beyond prescription. This is the kill criterion
of the line written in PLAN.md: an event of probability e^(−0.71b) on 3L = 0.6b middle-regime digits.

### 3.2 The middle event given the exterior

**Yes, it is a digit-product function once the exterior letter set is fixed.** On E1 with exterior set X(n) = E
(|E| = b − L), 1[M(n) ∩ E = ∅] = ∏_{L≤i<2L} 1_{E^c}(digit_i(n³)), a product of single-digit indicators of one set
of L labels (density 1/5). So 1[E] = Σ_{E} 1[X(n) is a permutation of E]·∏_i 1_{E^c}(digit_i n³).

**What that makes possible: the middle half for a structured leftover set [sketch].** For a fixed T that is a
union of k intervals, |T| = τb:

  #{n ∈ A_r : digit_i(n³) ∈ T for L ≤ i < 2L} = τ^L·M_r·(1 + o(1))  when  k(ln b + 3)/τ < b^(1/4 − ε).

Route: the exact digit-product expansion (C10 Lemma 2.1) with f_i = 1_T on the window and 1 elsewhere. The
positions above the window force the frequency to α = h/b^(2L); the positions below telescope into one Dirichlet
kernel of length b^L (ℓ¹ mass O(L ln b), not a power); the window contributes per digit the envelope mass of 1_T,
≈ k(ln b + O(1)) (computed below). For |h| < b^L the cubic coefficient h(b−1)³/b^(2L) of the phase on A_r = {n₁ +
(b−1)m} has reduced denominator q > b^L > M_r (gcd(b−1, b) = 1), so Weyl's inequality gives |S| ≪ M^(3/4+ε) with
no major arcs; for the Dirichlet tail (‖α‖ > b^(−L)) the weight is ≤ 1/(b^L‖α‖), which kills the rational α of
small denominator. Main term τ^L = 5^(−L) against error (5k(ln b + 3))^L·M^(−1/4+ε): wins once
5k(ln b + 3) < b^(1/4−ε), i.e. for b beyond roughly 2^21–2^40 with k = 1 (Weyl's constants not tracked). This is
a restricted-digit statement for a window of cubes (cf. Maynard's restricted digits, where few digits are
excluded; here 4/5 of the alphabet is excluded but only in a window, and the base grows). Not written, not
checked: the tail bookkeeping and an explicit Weyl constant are the work.

**Why it does not extend to conjecture 3's leftover sets [exact numbers, `middle_fourier.py`, `out_mass.txt`].**
Envelope ℓ¹ mass per digit, divided by the main coefficient |T|/b:

| b | interval T = [0, L) | random T, \|T\| = L | b^(1/4) (Weyl saving per digit) |
|---|---|---|---|
| 32 | 9.7 | 15.4 | 2.38 |
| 128 | 13.7 | 29.9 | 3.36 |
| 256 | 15.7 | 40.5 | 4.00 |
| 2048 | 16.9 (lattice) | 80.6 (lattice) | 6.73 |

Interval: ≈ 5(0.4 ln b + 1.5), logarithmic, beaten by b^(1/4) for large b. Random set: ≈ 1.8√b; even square-root
cancellation (a saving b^(−1/2) per digit, which no Weyl bound gives) leaves (1.8)^L. And the leftover set of a
root is a generic L-subset. Restricting to structured leftover sets (polynomially many, or e^(o(b)) many unions of
few intervals) costs the factor C(b, L) = e^(0.5004b): with the model's 0.8 that is e^(−1.30b), far below the
e^(−0.85b) required, whatever the margin.

**The distinctness half has no product handle [exact, `distinct_mass.py`, `out_distinct_mass.txt`].** The ℓ¹
Fourier mass of 1[x₁,…,x_m pairwise distinct] on (Z/b)^m, divided by its mean, is ≈ m! (ratios 21.9–23.3 for m = 4,
92–94 for m = 5, against 24 and 120; Möbius inversion on the partition lattice gives ≤ m! exactly). For the 2L
middle-regime exterior letters that is ≈ (0.4b/e)^(0.4b) = b^(0.4b − o(b)), against a total exponential-sum budget
of at most b^(L/4) = b^(0.05b) (Weyl) or b^(0.1b) (square-root cancellation over |A_b| ≈ b^L). Short by
b^(0.3b) at least. Every other route I can see to "2L middle-regime letters pairwise distinct" (disjoint letter
blocks per position: costs b^(−Θ(b)); bounded-order statistics: excluded by H4, which builds laws matching all
< L-point marginals with no such outcomes) fails the same way. C6's machinery (j ≤ 4, or any bounded j, jointly
equidistributed for almost every root) controls first-order and moment statistics, not an event of probability
e^(−0.38b); C10's local-limit method controls a sum statistic at probability scale b^(−1/2) with additive error
b^(−2) — useless at e^(−0.8b) without relative errors.

## 4. Verdict: (iii) out of reach for the statement; (ii) weaker statements available

**Obstacle, precisely.** Conjecture 3 needs, at relative precision, an event of probability e^(−0.71b) on the 3L
middle-regime output digits (positions that depend on both ends of n): 2L of them pairwise distinct and avoiding
the edge letters, and L of them in the complement of a root-dependent generic L-set. Prescription reaches only
0.4b edge letters (12 % of the exponent). The middle half is a digit-product function, and for interval-like
leftover sets the Fourier/Weyl route works; but the leftover set is generic (ℓ¹ mass ≈ √b per digit, beyond any
exponential-sum saving) and fixing it costs e^(−0.5b); the distinctness half has ℓ¹ mass ≈ m! = b^(0.4b), against a
budget b^(0.05b). This is the line's kill criterion (PLAN.md), met. The statement itself looks true: the model's
exponent 0.8 is confirmed to e^(O(1)) by every calibration available, and 0.85 leaves e^(0.05b).

**What can be stated and proved (ii).**
- **W1 [proved, from D4.10]:** for every b ≥ 16 with b mod 5 ≠ 1 and s ≤ b/10, at least
  b^(−1)∏_{1≤j<s}(1 − (10j+5)/b)·|A_b|·(1 − o(1)) ≥ e^(−0.1b−O(log b))|A_b| roots in A_b have their low s
  digits of n² and of n³ pairwise distinct (2s letters).
- **W2 [sketch, §3.2]:** for b large and T a union of k intervals with k(ln b + 3)/τ < b^(1/4−ε): the number of
  n ∈ A_b whose L middle-third cube digits all lie in T is (1 + o(1))·τ^L·|A_b|. With τ = 1/5: e^(−0.32b)|A_b|.
- **W1 ∧ W2 [sketch]:** both at once for s ≤ εb with the low letters prescribed outside T (for b = 2^k and
  T = [0, L), the greedy step at depth k excludes ≤ 2(L/2 + 1 + 2k) + (L + 2k) + 1 = 2L + 6k + 3 children: the
  square digit is 2-to-1 onto one parity class, the cube digit 1-to-1, gcd(5, b) = 1; so s up to ≈ (b − 2L)/6 is
  available), with the
  low part fixed and Weyl run on n = a + b^s(…) (denominator ≥ b^(L−3s), saving ≥ b^(−(L−3s)/4)).
  "The middle third of the cube avoids the bottom digits and stays in a prescribed fifth of the alphabet, for the
  model's share of roots." It is the cube-window analogue of a restricted-digits theorem and new as far as I know
  (no literature search made here).

None of these implies conjecture 3: the missing piece is exactly the 2L middle-regime exterior letters.

**If anyone reopens it (not a plan I recommend now):** the lemma that would be needed is a relative-error count of
roots whose ≈ 0.6b middle-regime digits form a prescribed *pattern of equalities* (a set partition) — not a digit
product. Kill criterion for such an attempt: no decomposition of 1[distinct on m letters] into digit-product terms
with total ℓ¹ mass b^(o(b))·(mean) — I see none, and m! is attained in the small cases computed.

## Files

| file | what |
|---|---|
| `SKETCH.md` | plan, written first |
| `exact_small.py`, `out_exact_a.txt`, `out_exact_b.txt`, `out_exact_c.txt`, `out_exact_32.txt` | exact counts (b = 32 in 12 parts by the units digit of n) |
| `exact_hist.py`, `out_exact_hist.txt` | the middle letters of the E1 roots against Binomial(L, L/b) |
| `sample_pairs.py`, `out_pairs_a.txt`, `out_pairs_b.txt` | sampled pair and hit rates, b = 32 … 2048 |
| `tree_rate.py`, `out_tree_32.txt`, `out_tree_big.txt` | low-end tree density, exact and SIS |
| `middle_fourier.py`, `out_mass.txt`, `out_middle_sample_a.txt`, `out_middle_sample_b.txt` | Fourier mass of leftover sets; sampled middle tails |
| `distinct_mass.py`, `out_distinct_mass.txt` | Fourier mass of the distinctness indicator |
| `model_numbers.py`, `out_model.txt` | model exponents, \|A_b\| on ℬ, expected counts vs the bound |
