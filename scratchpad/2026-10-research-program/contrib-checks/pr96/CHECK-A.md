# PR 96 (`contrib/lumen/nonunit-box/`, working copy 973a8c0): referee A

Written 2026-12-19 00:29 UTC. My working files are in `contrib-checks/pr96/A/`. The eventeo runs were in `~/research/contrib-check-pr96-a/`.

## Verdict: PROVED AS STATED (a partial result)

The cited inputs are taken as they were checked before:

- XII15 Lemmas A–C and G;
- SL = `spaced-lifts` §§1–2, formulas (6) and (7), accepted in C12.63;
- the rank lemma of `divisor-ranks` §1.

Both points I was asked to check (the normalisation as Z varies, and the clipped payment on the exceptional line) hold. All seven margins are positive beyond doubt. The direction caps I recomputed are the same as or tighter than those stated.

## Recordable statement

Let m = b − 1 ≥ 16,000,000, with 5 ∤ m and m ≢ 2 (mod 4). Let 1 ≤ x < m, X = x³, g = gcd(m, x²) > 1, d = gcd(m, X) and Z = m/d. Let R be the inverse of x²/g modulo m/g. Then (g, d) is one of the seven rows (3,3), (4,4), (4,8), (7,7), (8,8), (9,9), (9,27). If J(x) or K(x) ≥ ⌈m/10⌉, then at least one of the following holds:

- **(i)** QX = gmA + τ with gcd(Q, A) = 1, 1 ≤ Q ≤ 64 and 1 ≤ |τ|/g ≤ 300;
- **(ii)** for one of the listed (l, |n|) below, with either sign of n, r = Z/gcd(Z, l + nR) is at most the listed cap. Equivalently, Z divides r(l·x²/g + n).

My caps, computed with the referee's lower bound on μ (`full16M.out`), as (l,|n|): r:

- (3,3): (1,1) 222, (1,2) 96, (1,3) 38, (1,4) 3, (1,5) 3, (1,6) 6, (1,7) 4, (2,1) 24, (2,3) 3, (3,1) 4, (3,2) 2, (4,1) 1
- (4,4): (1,1) 252, (1,2) 90, (1,3) 6, (1,4) 10, (1,5) 10, (1,6) 1, (2,1) 32, (3,1) 6, (3,2) 2, (4,1) 2, (5,1) 1
- (4,8): (1,1) 336, (1,2) 138, (1,3) 12, (1,4) 20, (1,5) 19, (1,6) 3, (1,7) 1, (1,8) 2, (2,1) 60, (2,5) 1, (3,1) 14, (3,2) 4, (4,1) 5, (5,1) 2, (6,1) 1
- (7,7): (1,1) 210, (1,2) 4, (1,3) 18, (1,4) 1, (2,1) 27, (2,3) 1, (3,1) 6, (4,1) 2
- (8,8): (1,1) 198, (1,2) 30, (1,3) 5, (1,4) 2, (2,1) 24, (3,1) 6, (4,1) 2
- (9,9): (1,1) 140, (1,2) 32, (2,1) 16, (3,1) 3, (4,1) 1
- (9,27): (1,1) 272, (1,2) 100, (1,3) 2, (1,4) 3, (1,7) 1, (1,8) 1, (2,1) 64, (3,1) 20, (3,2) 4, (4,1) 8, (5,1) 3, (6,1) 1, (7,1) 1

Every pair with l or |n| above 64 is excluded (checked). All pairs have l ≤ 7 and |n| ≤ 8, and every cap is ≤ 340, as claimed.

I also ran the same search with the contributor's printed μ (`capsTheirs.out`). It gives the same set of pairs, with these differences:

- (4,4): (1,1) 256;
- (4,8): (1,6) 4;
- (9,9): (1,1) 142;
- (9,27): (1,1) 276.

The largest r per row is then 222, 256, 336, 210, 198, 142, 276. The contributor states 222, 260, 340, 210, 198, 142, 276. Theirs is cruder by at most 4: they bound the k > 64 tail by 1/(πkN) and round differently.

So the stated caps are valid as upper caps. I did not run `cap.py`, so I have not seen its full dictionaries. The lists above are mine.

## The seven rows (interval arithmetic, millionths)

Method: fixed-point intervals at 2⁻¹²⁸ with outward rounding (`A/ledger.py`).

- π is bracketed by alternating Machin series.
- sin uses alternating Taylor series, with rounding directed term by term.
- log₂ uses atanh series with a geometric remainder.
- The lower end of μ uses envelope tails (x_j ≤ 1/(π²hj²), y_i ≤ Y/i², ζ(3/2) tail ≤ 2/√N, and the block envelopes of §5). The upper end uses truncations.
- The slopes C_P are the exact chords (E_P − B_P)/U_P.
- θ is minimised exactly over the breakpoints {max C_P} ∪ {H_q}.

| g,d | loss | base | axis | tail | joint | μ (interval) | μ printed | fails at M ≈ |
|---|---:|---:|---:|---:|---:|---|---:|---|
| 3,3 | 64.0 | ≤4001.8 | ≤41.8 | ≤1210.1 | 8895.0 | [4787.3, 4876.6] | 4778 | 6.44–6.57·10⁶ |
| 4,4 | 93.5 | ≤3408.0 | ≤52.7 | ≤1103.3 | 9784.5 | [4558.1, 4635.4] | 4549 | 6.55–6.68·10⁶ |
| 4,8 | 93.5 | ≤2409.8 | ≤147.0 | ≤1354.9 | 12097.7 | [2897.1, 3002.9] | 2886 | 8.98–9.18·10⁶ |
| 7,7 | 195.0 | ≤2393.5 | ≤108.1 | ≤829.6 | 10472.1 | [5001.6, 5069.1] | 4992 | 5.65–5.74·10⁶ |
| 8,8 | 236.6 | ≤2319.9 | ≤135.7 | ≤822.1 | 10475.5 | [5010.2, 5075.9] | 5001 | 5.63–5.72·10⁶ |
| 9,9 | 284.3 | ≤2121.3 | ≤168.4 | ≤746.0 | 9748.2 | [5931.8, 5994.0] | 5924 | still > 0 at 5,000,001 |
| 9,27 | 284.3 | ≤1224.8 | ≤972.4 | ≤1032.4 | 13466.2 | **[2019.9, 2108.9]** | 2009 | 10.69–10.89·10⁶ |

Notes on the table:

- The main term wa²/g = .018999995 in every row.
- The "fails at M" column comes from replacing M = 16,000,000 by a smaller M throughout (`thresh.out`, bisection to 10⁻⁴). The two numbers are:
  - the largest M where even the upper end of μ is ≤ 0;
  - the smallest M from which the lower end is > 0.
- Below 5·10⁶ the trapezoid no longer fits the arc (w + h < g(.1 − 5/M) fails).
- The tight row is (9,27), and it fails only near M ≈ 1.07–1.09·10⁷.

**The smallest margin is positive beyond doubt.** μ(9,27) ≥ 0.0020199 rigorously, against the contributor's 0.002009. Their value is about 11 ppm lower, which comes from their cruder joint widening (13477 against my 13466).

To lose this margin takes an error of more than 2,020 ppm. That is more than 10 % of the main term, or 15 % of `joint`, or a doubling of `tail` + `axis`. The fixed-point roundings at 10⁻¹² (theirs) and 2⁻¹²⁸ (mine) move nothing above 1 ppm. Only a mathematical error in a cost could matter, not arithmetic.

## Line-by-line points

- **§1, Lemma C use.** The text uses max(S, α + b₀) = S + [α − s]₊ with S = √Z₀/T₀ and b₀ = 1/(4√T₀).
  - r ≥ T: √r/T ≤ √(m/d)/(m/20 − 3), which decreases in m.
  - r < T: r^{3/2}/(4T²) < 1/(4√T).
  - T ≥ m/20 − 3 holds because (⌈m/10⌉ − 5)/2 has denominator 2.
  - Rounding S and b₀ up consistently is valid.
  - The axis bound r(i,0), r(0,j) ≥ Z/|index| holds (R is a unit mod Z).
- **Loss.**
  - The Fejér kernel is ≤ 1/(4T²‖θ‖²), which gives (M/(600T₀))², monotone in m.
  - The weight of the nonconstant origin terms is w(Y₀ − a²/g) by (7).
  - The tail beyond 64 is 2g³/(3π⁴a²64³).
  - Recomputed.
- **Item (4) of the assignment.**
  - The (g,d) list follows from Lemma B(c) (g ≤ 10 for m > 440) and Lemma G (v_p(d) = min(3a, e)). I rederived it: g even forces 4 | g because m ≢ 2 mod 4. The rows are exactly the seven.
  - Failing (i) gives ‖jβ‖ > 300/m for 1 ≤ j ≤ 64. The contrapositive: τ = gm(jβ − A) has g | τ. Reducing by e = gcd(j, A) keeps g | τ/e (because e | τ is forced). τ ≠ 0 because Z ∤ Q for Q ≤ 64 < M/27. This is exactly as used. A = 0 is harmless.
  - The eleven classes of C12.63 all have Q ≤ 3 and t = |τ|/g ≤ 8, with the same normalisation as SL (1). So they all lie in branch (i).
- **§§2–3, derived independently.**
  - α(P) = Z^{(e−1)/2} ≤ Z₀^{(e−1)/2} with e = log_Z G_P, so t_P is right.
  - f_P is convex (a positive part of a convex function).
  - The chord bound B_P + C_P t_P holds also for t_P > U_P.
  - The θ part is θ·log₂Z·(log₂Z₀/log₂Z) = θ log₂Z₀. The excess part has a factor ≤ 1.
  - For q > 8192 = 2IJ, |Ln′ − L′n| ≤ 2·64·64 leaves one pair per class (q = 8192 itself is included in the sum).
  - Pairs with p | L or p | n never hit.
  - Both signs of n are paid; when the two classes coincide (only q = 2), both are added, which is correct.
  - Normalisation as Z varies: correct.
- **Numerical control of (3)** (`testjoint.out`, floating point, not a certificate). For rows (9,27) and (4,8) I tried 9 real Z ≥ Z₀ of awkward shapes:
  - shapes: 2²⁰, 2²¹, 3¹³, 7⁷, products of 7–8 small primes, smooth CRT shapes, a prime;
  - R: CRT-adversarial (each prime power at its heaviest class) and 20 random units.
  
  The actual clipped box cost never exceeded 0.385 × joint.
- **§4.**
  - Exceptional vectors lie on one line: r r′|det| < Z₀ ≤ Z.
  - An exceptional multiple implies an exceptional primitive vector, since α(kP) ≤ √k α(P).
  - Leaders: clipped α ≤ A(i²+j²)^{1/4} ≤ A(√|i|+√|j|).
  - The rank lemma (`divisor-ranks` §1) is pure algebra (a Vandermonde argument, G₁G₂G₃ | Z·Δ). Its letters must differ by integers. That holds through gcd(Z, i+jR) = gcd(Z, j+iR⁻¹) (blocks in j) and directly for blocks in i. Block diameter B − 1 ≤ B. Nothing in §1 uses 9·10¹²: its only size condition, m ≥ Q² max(d, g⁴/d), is not used here, because Z ≥ Z₀ is used directly. So it is threshold-free as used.
  - The clipped payment on the exceptional line holds:
    - inside the box, the exceptional P has t_P > U_P, so the clipped cost is f_P(U_P), and `excess` adds [√(gcd(k,r)/r) − √k c_P]₊;
    - outside the box the full α is added on top of the clipped tail payment, which overpays.
  
  So (4) holds.
- **Envelope tails in §5** (U, V beyond 4096: C(1 + 4096/B)/4096² and C(1 + 8192/B)/(4096·64); u, H, K, axis tails). Recomputed. Correct.

There are no gaps. One wording slip, which changes nothing: §5 says "B = 32 or 64". `price.py` also lists 128 and 256, but these are inadmissible since 4032 is not a multiple of them, so the effect is nil.

## Lean (`Charge.lean`, sha256 e1c51602…)

- **Scan:** the only hits are the three `#print axioms` lines.
- **Compile:** on eventeo, Mathlib fc4f59e (the contributor's pin), `-DwarningAsError=true`, in a systemd scope (MemoryMax 7500M). Charge exit 0; my AxCheck exit 0. The axioms are [propext, Classical.choice, Quot.sound] for `det`, `charge` and `excess`.
- **What it proves:**
  - the determinant divisibility;
  - the interchange of sums, Σ_P slope·Σ_q hit·mass ≤ θ Σ mass + Σ extra·mass, given mass ≥ 0 and the per-q inequality;
  - the positive-part excess inequality.
- **Statement audit:** each is used exactly in this form (hit = 1_{q|G_P}, mass = log₂p, extra = [H_q − θ]₊ or 0 for q > 2IJ).
- **Not in Lean:** the logarithm expansion, convexity and chords, the Fourier setup, every numerical bound, and the dichotomy itself.

## Planning measurement (`count.out`, exact, using the caps with the contributor's μ)

The table gives the number of non-unit digits per (g,d), then branch (i), branch (ii), and (ii) not (i):

| m | (g,d): digits / (i) / (ii) / (ii) not (i) |
|---|---|
| 20,020,392 = 2³·3³·7·13241 | (4,8): 2,859,840 / 2,376 / 2,144 / 1,764; (7,7): 953,280 / 1,164 / 336 / 336; (8,8): 2,859,840 / 2,808 / 1,344 / 1,068; (9,27): 1,906,560 / 1,638 / 1,824 / 1,566 |
| 22,309,287 = 3·7·11·13·17·19·23 | (3,3): 4,561,920 / 6,156 / 2,432 / 2,210; (7,7): 1,520,640 / 1,332 / 0 / 0 |
| 50,400,612 = 2²·3²·1400017 | (4,4): 16,800,192 / 8,334 / 200 / 148; (9,9): 8,400,096 / 4,026 / 96 / 84 |

So each row leaves roughly 10³–10⁴ candidates per base, of which the open branch (ii) not (i) is 0–2·10³. Branch (ii) is small when Z has few small divisors. Over the roughly 10⁹ bases of the gap that is about 10¹²–10¹³ candidates. Checking each one's end exactly, at O(m) digit operations per candidate, does not look within reach. Doing that by direct computation would need a further structural reduction of (ii).

## What was not checked

- I did not run or copy any contributed script, so I have not seen `cap.py`'s full dictionaries.
- SL (6)–(7) and XII15 Lemma B(d) are taken as cited.
- I did not do referee B's controls against the data below 16,000,000.

## Rule breaches

None. Nothing was written under /tmp. Every eventeo process was single, niced and PID-recorded, and is gone. Nothing is left running on ivory or eventeo.
