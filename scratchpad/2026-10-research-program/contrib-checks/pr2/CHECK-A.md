# PR-2 (Lumen, `c12-continuity`): referee A report

Written 2026-12-14, 18:41–19:32 UTC. Referee A worked alone and did not read referee B's report.
Contribution read from `/home/claude/.cache/nc-steward/pr2/contrib/lumen/c12-continuity/`. The sha256 of the four Lean files matches the copies compiled. My code and outputs are in `contrib-checks/pr2/A/`. Experiments and Lean ran on eventeo under `~/research/pr2-refA/`.

## Verdict

**I found no ERROR.** I would sign the theorem as stated, as a **non-effective** written proof. Neither B nor δ has a value. The four GAPs below are expository: each can be closed from the text, and I close each one here. The logical skeleton holds:

- every "take a subsequence" is an extraction from an arbitrary sequence;
- each dichotomy is exhaustive: fixed/free by (3), bounded/unbounded gcd, one run o(m) vs both long, fixed/free inverse;
- the extractions come in a non-circular order (§5 classification, then linear splitting, then inverse classification, then the common R, then the fixed-case constants C_s);
- compactness turns "no sequence with D/b → 1" into "D ≤ (1−δ)b for all b ≥ B".

Every exact formula I tested holds on real digits: 1,434 words in 35 bases, 0 failures. The asserted limiting laws (7) and (9) match empirical laws at b ≈ 10⁴ and 10⁵, with errors at noise level that shrink by about √10 between the two. Those laws include R ∤ m and the seam of the digit circle; the seam was checked up to b ≈ 10⁷. On real data D/b never comes near 1. The largest value for b ≥ 10³ is 0.714, and the values do not grow with b.

The proof stands or falls with the analytic §§3–4 (paper only). I re-derived those sections line by line. Their content is standard: Weyl's criterion with a van der Corput-type bound (6), applied to quadratic phases whose second difference has a reduced denominator tending to ∞ because gcd(X, m) is bounded and t is free.

## The theorem as I would sign it

Let D_b(n) be the number of distinct base-b digits of n² and n³. There exist δ > 0 and B (not computed) with the following property. For every b ≥ B and every n = [a]^u[c]^v with 1 ≤ a ≤ b−1, 0 ≤ c ≤ b−1, u, v ≥ 1 and u + v = ⌈b/5⌉, we have D_b(n) ≤ (1−δ)b. Consequently conjecture 12 has at most finitely many exceptions (b < B). (For b ≡ 1 mod 5 no two-run word can be nice anyway, because no L satisfies 5L−3 ≤ b ≤ 5L.)

### Chain of statements (as I re-derived it)

1. **§1 Reduction.** Suppose the theorem fails. Then there is a sequence with b → ∞, L/m → 1/5, D/b → 1. Total length is m + O(1), and excess and missing labels are o(m). Every label set is counted once up to o(m), uniformly in the set.
2. **§2 Segment formula (1).** It holds at all positions at least p+1 above the previous junction. Zero phases give labels 0 and m, so they are o(m) in number. Square segments are linear blocks (2). Cube segments with m | qX (q fixed) split into q linear blocks. A long linear block has bounded g = gcd(s, m), by its period M = m/g ≥ n₀ − o(m), and is injective after truncation.
3. **§3 Fixed or free X; joint laws.** For a long cube piece with bounded gcd(X, m), take a subsequence. On it X is either fixed (qX = P_m m + τ, τ ≠ 0) or free. The joint law of (w = F mod R, ℓ = ⌊F/m⌋ mod R, Y = {F/m}, and optionally tF/m mod 1 for a free t) is as follows:
   - Y, ℓ and tF/m are uniform and independent of each other and of the position.
   - In the fixed case, w on class s is the deterministic drift C_s − (τ/q)κ; in the free case, w is uniform.

   Hence (7), a continuous density in z = r − y.
4. **§4 Membership test (9).** A linear block's membership is {t(d−e−B)/m} < n₀/M (exact, (8)). Two cases:
   - free t: the acceptance rate is λ under both the label count and every quadratic law;
   - fixed t (jt = h + Jm, h ≠ 0): membership is a deterministic function of (r, y) with finitely many cuts.

   **Consequence:** a free long cube piece would meet the square block in positive mass, so every long bounded-gcd cube piece is fixed with τ ≠ 0.
5. **§5 Every long cube coefficient is fixed.**
   - Ends: gcd(x³, m) divides gcd(x², m)², which is bounded by the square's period. So by step 4, x³ is fixed with τ ≠ 0.
   - One run o(m): the long coefficients are x³, −2x³, x³.
   - Both runs long: one of the mixed pieces X₁, X₇ has bounded gcd, because V²(27U−8V) and U²(27V−8U) are not both 0. That gives a ≠ 0 multiple of ac² and of a²c, so all four monomials are fixed, and so are all their integer combinations.
6. **§6 Contradiction.** Every long piece is a linear block or a fixed quadratic block. The total quadratic density f is continuous on [0, R], with 0 < ∫f < R. On every cut-free J₀, Q + ρ|J₀| = |J₀| and ρQ = 0, so f ∈ {0, 1} there. Continuity then contradicts 0 < ∫f < R (intermediate value theorem).

## Findings

### ERROR

None.

I looked for an ERROR specifically at the following points. None holds up.

- **The (r, r−1) seam.** It is an exact identity of the formula in z. Empirically it holds in the limit (see §4 data below).
- **The case R ∤ m.** The quotient ℓ = ⌊F/m⌋ mod R is genuinely needed. With it, (7) fits the data; the uniform law is off by 0.5–0.6 in TV.
- **The fixed-inverse address.** {td/m} = {(hy + Jr)/j} is exact, with h ≠ 0 for M → ∞.
- **Free inverse against a fixed quadratic block.** The second difference is 4qR(h + jRt)τ/m mod 1. Its denominator tends to ∞ by freeness of t.
- **The joint (w, F/(Rm)) law.** w is a function of F/(Rm) mod 1 at every finite m. Even so, the joint characters (l, h) ≠ (0, 0) average to 0, because the l-term's second difference is an integer on classes mod 2R. The product law in the limit is therefore legitimate.
- **Exhaustiveness in §5.** This includes c = 0 or a constant square block: gcd(x², m) = m contradicts the period bound immediately. It also includes a = c, where Z_v = 0 is kept as a junction.

### GAP

**G1 — §3, fixed case.** The text says that w on class s "has the law of a uniform real on an interval of positive length … independent of Y". Literally, w is a deterministic function of κ = k/m on the class. Independence follows only by applying the Weyl criterion on each fixed subinterval J of I (where w varies by at most |τ||J|/q) and taking a Riemann sum. The text says this in one clause ("independence of the uniform coordinates from k/m by interval subdivision").
*Closure:* for each fixed subinterval and class, the empirical law of (Y, ℓ, tF/m) tends to uniform by (6). Then w ∈ [C_s − (τ/q)κ₁, C_s − (τ/q)κ₀]. Let the mesh tend to 0.

**G2 — §§3–4, finite-m constants versus limits.** C_{m,s}, n₀/M, {tB/m}, t/m and β converge only along the subsequence. The rounding cuts move with m. The text disposes of this in one sentence ("deleting arbitrarily small neighbourhoods of these boundaries").
*Closure:* every limiting event is a finite union of boxes in (r, y, w) whose boundaries have limit measure 0. The convergence of the constants is uniform. So for fixed ε an ε-neighbourhood of the limiting cuts captures every finite-m discrepancy for large m, and its mass is O(ε).

**G3 — §4, (9) second line, free inverse.** Uniformity of {td/m} under a quadratic law uses (5) with the correction (t/m)(Y − {w+Y}), replacing t/m by its limit θ. The text does not say that (t/m − θ)·O(1) → 0 uniformly. That is immediate, since |Y − {w+Y}| ≤ 1.

**G4 — The Lean modelling of §5 (`cubicClosure`).** The hypotheses h₁/h₇ are written as implications `SmallGcd m X → Fixed m X` on the same sequence. The paper obtains Fixed only after a further extraction.
*Closure:* apply the Lean lemma to the extracted subsequence. Bounded gcd and the fixed relations of a³, c³ persist under extraction. Nothing is lost, but the Lean statement is not literally the paper's step.

### SLIP

- **S1.** NOTES lists (4) under "proved in Address.lean". Lean has only d = ⌊F+Y⌋ − m⌊F/m⌋ (`carry`). The mod-R form and |d/m − Y| ≤ 1/m are not in Lean; both are one-line consequences, and both were tested here.
- **S2.** §1 says "hence L = ⌈b/5⌉". For b ≡ 1 mod 5 no L exists, so that case is vacuous.
- **S3.** NOTES' table calls `obstruction` the proof of §6 "given … the stated limit hypotheses". In fact `LocalLaw` and `Bounds` *are* the whole analytic content of §§3–4. The Lean theorem is a 30-line real-analysis lemma (IVT plus open set). That is correctly disclosed, but it should not be read as Lean support for the limits.
- **S4.** §3 uses "D" both for the period in (6) and for D_b(n) in §1.

## Lean audit

All four files were read in full before compiling. A keyword scan found none of `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, and no `sorry`. They were compiled on eventeo with Lean 4.36.0 and the prebuilt Mathlib v4.36.0 oleans (`lean -DwarningAsError=true`, LEAN_PATH set directly; no lake). **All exit 0.**

Axioms printed:

| Theorem | Axioms |
|---|---|
| `carry`, `correction`, `inverse`, `rationalAddress`, `separated` | [propext, Classical.choice, Quot.sound] |
| `interval` | [propext, Classical.choice, Quot.sound] |
| `obstruction` | [propext, Classical.choice, Quot.sound] |
| `cubicClosure` | [propext, Classical.choice, Quot.sound] |
| `cubeGcd`, `fixedOrSplit` | [propext, Quot.sound] |

Statement-by-statement comparison with the use in PROOF.md:

| Lean | PROOF use | Match? |
|---|---|---|
| `carry` | (4) first identity | yes, any real F, m ≠ 0 |
| `correction` | (5) | yes (with w + Y replaced by F + Y; same fractional part) |
| `inverse` | (8) index from label | yes (N − B = g·k after undoing the lift) |
| `rationalAddress` | §4 fixed inverse {td/m} = {(hy + Jr)/j} | yes; hypothesis r ≡ d mod j is what R a multiple of j provides |
| `separated` | §3 "denominator → ∞" | yes. Needs gcd(X, m) constant (paper fixes d₀ on a subsequence) and `Free` (= paper's freeness: for fixed (a, b) ≠ 0, eventually m ∤ a + bt). K absorbs T² as stated. |
| `interval` (6) | §3 cancellation | yes. Hypotheses hold in the application: unit values; recurrence for all n (polynomial phase on a class, extended to ℕ); z^{Rm} = 1 because the second difference has numerator integer over Rm; N ≤ m ≤ D = Rm; distinct first H powers once the order (→ ∞) is ≥ H. **R ∤ m changes nothing here.** |
| `cubeGcd`, `mixedDivisor`, `transfer`, `oneSide` | §5 algebra | yes (`mixedDivisor` exhibits the factorisation q³c⁴(9a² + 6ac + 4c²)) |
| `cubicClosure`, `fixedOrSplit` | §5 / §6 | yes up to G4 (subsequence) |
| `obstruction` | §6 | logically yes, but see S3 |

On `obstruction` specifically:

- `Bounds` says Q is the integral of the strip profile f.
- `LocalLaw (v−u) (Q u v)` says quad → Q, lin → ρ|J|, hits → ρQ, quad + lin → |J|, hits → 0.

These are exactly (9) summed over blocks plus the near-permutation counts. "Every interval contains a LocalLaw subinterval" is what §4 provides (cut-free subintervals). The Strip form `weight·max(0, min(hi, z+shift+1) − max(lo, z+shift))` is literally the displayed summand in §3. Nothing assumed in Lean is stronger than what §§3–4 claim.

## Step 2: exact parts by computation (own code)

`A/segcheck.py` is my own expansion of (mn)^p by the multinomial formula, compared against Python big-integer digits. I had not read the contribution's code for this.

- **Words:** 1,434 words in 35 bases, 50 ≤ b ≤ 5,000. Base shapes: prime m, 2^i 3^j, smooth, and products with large factors. Word types: balanced and unbalanced splits; u = 1 and v = 1; u = v, u = 2v, v = 2u (coincident junctions); a = c (zero coefficient at v); c = 0; a = m; a or c equal to the largest proper divisor of m; c = rad(m), so c³ ≡ 0 and the cube end is degenerate.
- **Tests, all with 0 failures:**

| Test | Count |
|---|---:|
| (1) at nonzero phases, squares | 411,628 |
| (1) at nonzero phases, cubes | 628,410 |
| zero phases, label ∈ {0, m} | 362,882 |
| (4) carry identity and |d/m − Y| ≤ 1/m | at every tested position |
| (4) residue identity (R random in 2..40 and 7, 8, 12, many R ∤ m) | 4,160,152 |
| (5) with random t | 1,040,038 |
| (2) lift ∈ {0, 1} and progression, squares | 407,761 |
| (2) lift ∈ {0, 1} and progression, cubes with m \| qX, q ≤ 12 | 252,166 |
| square slope s = −X mod m | every square piece |
| (8) index-from-label (integer and fractional forms) | 397,494 |
| §5 mixed coefficients X₁, X₇ on [v, v+w₀) and [2L+v−w₀, 2L+v), with no exponent inside | 156,152 positions |
| collapsed coefficients x³, −2x³, x³ for a short run | 996,843 positions |

- **Margins:** of the 53,960 positions within p of a junction, (1) fails at 4,253. The margin in §2 is necessary, and sufficient in every test.
- **gcd and Bézout claims:** gcd(x³, m) | gcd(x², m)² and d₁ | V²(27U − 8V) hold as Lean theorems for all integers. I re-derived both by hand.

## Step 3: D/b on real data

Exact D comes from `A/dcount.c`: long division of the sparse polynomial ∑Z_e b^e by m^p, with a zero-remainder self-check. It agrees with Python big integers on 300 random words (0 mismatches; 69 in base 10 gives D = 10).

| Set | Bases | Words | max D/b | mean D/b |
|---|---|---:|---:|---:|
| Exhaustive (every a, c, split), L = ⌈b/5⌉ | 12–29 | all | 0.941 (b = 17) | per-base max 0.886 |
| | 30–59 | all | 0.902 (b = 41) | 0.836 |
| | 60–99 | all | 0.836 (b = 61) | 0.801 |
| | 100–149 | all | 0.812 (b = 101) | 0.781 |
| | 150–200 | all | 0.789 (b = 166) | 0.767 |
| Slow-class search (q·x³ ≡ τ, q ≤ 3, \|τ\| ≤ 12, neighbours x ± 1, 6 random digits; all pairs; all or 22 splits) | 34 bases, 1,001–29,010 | 43–46 k each | 0.714 (b = 1,025, 2^i 3^j) | — |
| XII-6 `W` lines (all words through the congruence) | 10⁵–10⁶ | 578 | 0.6975 (b = 888,562) | 0.654 |
| XII-6 `P` lines (each of the 24,235 end-passing pairs: u = K, u = L − J, middle) | 10⁵–10⁶ | 72,702 | 0.7015 | 0.647 |

Maxima of the slow-class search by shape of m:

| Shape of m | max D/b |
|---|---:|
| prime | 0.714 |
| 3·prime | 0.702 |
| 4·prime | 0.701 |
| 6·prime | 0.687 |
| 8·prime | 0.694 |
| 9·prime | 0.689 |
| 12·prime | 0.690 |
| 2^i 3^j | 0.714 |
| smooth | 0.699 |

The P/W words by b range:

| b range | P words: max | P words: mean | W words: max |
|---|---:|---:|---:|
| 1–2·10⁵ | 0.693 | 0.646 | 0.686 |
| 2–4·10⁵ | 0.694 | 0.647 | 0.690 |
| 4–7·10⁵ | 0.698 | 0.647 | 0.693 |
| 7·10⁵–10⁶ | 0.702 | 0.647 | 0.698 |

**No family approaches 1.** Values fall from about 0.94 at b ≈ 17 to about 0.70 for b ≥ 10³. The mean of about 0.65 is close to the random-label value 1 − e^{−1} ≈ 0.632. The slow-class search is not exhaustive. The data suggest δ ≈ 0.25–0.3 for large b, with no evidence of a trend toward 1.

## Step 4: limiting laws, empirically

`A/lawtest.py` handles every cube piece of length ≥ m/40 of each word, with moduli R chosen as follows: R | m, gcd(R, m) > 1 with R ∤ m, and R coprime to m as a control. For each it compares the observed cell counts of (d mod R, ⌊8d/b⌋) with three predictions:

- **TVpos:** the position-wise prediction (exact w_k, with Y and ℓ independent uniform), i.e. (4) plus the independence claim.
- **TVlim:** the limiting (7): uniform w on each class's affine image, with C_s and slope −τ/(qm); uniform in the free case.
- **TVunif:** uniform, as a power control.

It also tests the product law (9) against the actual images of the long square pieces, computing ρ_A per cell from labels. Errors are ∑|obs − pred|/N.

| | b ≈ 10⁴ (N ≈ 10³/piece) | b ≈ 10⁵ (N ≈ 10⁴/piece) |
|---|---|---|
| Fixed pieces, R \| m: TVlim / TVunif | 0.16–0.20 / 0.60–1.01 | 0.05–0.07 / 0.54–0.99 |
| Fixed pieces, gcd(R, m) > 1, R ∤ m | 0.22–0.23 / 0.52–0.58 | 0.07 / 0.52–0.57 |
| Free pieces (noise level) | 0.18–0.22 | 0.06–0.07 |
| (9) product law, fixed t: mean / max | 0.0002–0.065 / 0.19 | 0.0000 / 0.0001 |
| (9) product law, free t: mean / max | 0.05–0.07 / 0.18 | 0.015–0.028 / 0.098 |

Notes on the table:

- The bases were b = 10000, 10008, 10009, 9217 and 100000, 100004, 100009, 98305. Word types: generic; fixed c (c³ ≡ τ); both fixed, balanced and 4:1; degenerate c³ ≡ 0; large gcd; negligible run v = 2.
- The fitted errors are at noise level and fall by about √10. The uniform law is clearly rejected wherever (7) predicts structure.
- Pieces my threshold labelled "free" but with TVlim ≫ TVpos are in fact fixed with |τ| just above my cut-off (2X ≡ −18 and X ≡ −14). TVpos fits them as well.
- Degenerate (split) pieces fail (7) by design. They are linear blocks; §2 handles them, and their (2)/(8) were checked in step 2.

**Seam of the digit circle** (`A/seam.py`, `seamk2.py`). The test is on the low cube end with c³ ≡ 1, R = 9 | m, top and bottom 1/128 of the digit range. The predicted density at (r, y→1) equals that at (r−1, y→0). In the family c³ = b with c = 46, 100, 217, the summed |obs − pred|/mass is:

| b | c | |obs − pred|/mass | noise |
|---|---:|---:|---:|
| 97,336 | 46 | 0.35 | 0.28 |
| 10⁶ | 100 | 0.126 | 0.062 |
| 10,218,313 | 217 | 0.021 | 0.019 |

- At b = 10⁶ there is an excess in residue 0 near y = 0 (335 observed vs 247 predicted). It is not clustered in position, and it disappears at 10⁷: a finite-size effect, o(m), not a failure of the limit.
- With the pairing (r, r) or (r, r+1), errors are 2–4 times larger, so the test discriminates.
- For R = 8 | m, the class constants make f nearly constant, so the seam is trivially continuous there.

**Atom in the carry.** In every fixed piece the drift was exact: w(k+T) − w(k) = −Tτ/(qm) mod R at every position. Zero drift occurred only for τ = 0, where the piece is a linear split as the proof says.

## What I re-derived and what I only read

- **Re-derived:** all of §§1–6 line by line, including:
  - (1)'s error bound;
  - (2) and injectivity;
  - the P(k+T) − P(k) ≡ 0 mod R computation for T = 2R and 2qR;
  - the drift formula for w;
  - the second-difference denominators for all joint characters (l, h, j);
  - the proof of (6);
  - (7)'s derivation from (4);
  - (8) and the fixed/free inverse cases;
  - X₁, X₇ and the collapsed coefficients;
  - the divisibility and transfer algebra;
  - the §6 endgame;
  - the order of extractions.
- **Only read:** the Weyl/Stone–Weierstrass criterion for finite samples (standard).

## What I did not check

- No effective B or δ: the proof gives none, and I did not attempt one.
- Exhaustive search only for b ≤ 200. The search for 10³–3·10⁴ is restricted to slow classes plus random digits, and to ≤ 22 splits for larger L.
- The P lines were sampled at three splits per pair, not every split.
- Empirical laws only at 10⁴–10⁵, plus the seam to 10⁷. Pieces with unbounded but o(m) gcd (an "intermediate gcd") were not stress-tested empirically; §5 excludes them algebraically.
- I did not run the contribution's `check.py`, `measure.py` or `reproduce.sh`. I read them; the Lean files were compiled directly.
