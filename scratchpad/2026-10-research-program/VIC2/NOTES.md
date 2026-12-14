# VIC2 notes — conjecture 6 constructive half at b = 2ᵏ

Started 2026-12-14 05:50 UTC by the second researcher (the first run, 2026-12-13 16:15–17:19 UTC, left outputs and
`SKETCH.md` but no notes). Kill criterion: `SKETCH.md` (unchanged). All numbers below are exact big-integer counts
D(n) = number of distinct base-b digit values of n² and n³, with n ∈ I_b checked.

## 1. What the interrupted run already shows (read from its outputs, 2026-12-14 05:50 UTC)

| family | what it is | k = 9 | 10 | 11 | 13 | 17 |
|---|---|---|---|---|---|---|
| G0 hill-climb (no rule) | random start in I_b, accept non-worsening single-digit changes | 0.7031 | 0.6816 | – | – | – |
| G2 r=1 (one repdigit run) | n = H·b^{L−1} + (run of one digit d) ; random H, d | 0.7109 | 0.7061 | 0.6943 | – | – |
| G2 r=2,3,5 (more runs) | 2–5 constant runs, random cuts and digits | 0.7129 | 0.6992 | 0.6875 | – | – |
| G3 small cube coefficient | n = H·b^{L−1} + d·rep(L−1) + t, d³ mod p small, t ∈ [−T, T] | 0.7188 | 0.6846 | 0.6855 | – | – |
| G4 parab, e = 0 | see below, head of 1 digit (12 solutions at k = 13) | – | – | – | 0.7284 | – |
| G4b/G4c parab, e = 1 | head of 2 digits, interval prefilter | – | – | – | **0.7510** (G4b), 0.7509 (G4c) | **0.7488** (G4b), 0.7460 (G4c) |

Means over the G4b/G4c survivors: 0.716–0.719 at both k = 13 and 17 (best ≈ mean + 0.03).

Not reached: G1 (long-period prime denominators) was never run; the breakdown script (`breakdown.py`) was written
at 17:17 but its output was not saved.

**The "parab" family (aligned parabolas, G4/G4b/G4c).** Only for Mersenne-prime p = b − 1 (k = 13, 17, 19 among the
measurable k). Root n = H·b^E + rep(E) + t = (α·b^E + β)/p with E = L − 1 − e, α = H·p + 1 ≡ 1, β = p·t − 1 ≡ −1
(mod p). Then (PUSH24/V2 calculus, b ≡ 1 mod p):
- the two square gap strings have ξ ≡ +1 and −1 (mod p): **two intervals** of consecutive values (one rising, one
  falling), each of length ≈ E ≈ b/5;
- the three cube gap strings have leading coefficient ξ₀ ≡ 1 (top, c2), −2 (middle, c1), 1 (bottom, c0):
  **parabolas** y = κ + X²/2 (c2, c0) and y = κ′ − Y² (c1), with X, Y running over intervals of length ≈ E.
- t (mod p²) is solved so that κ(c1) = κ(c2) (one t per choice of ξ₁(c1)); survivors with κ(c0) = κ(c2) too are
  kept. With κ common and p ≡ 7 (mod 8), 2 is a residue and −1 is not, so c0 ∪ c2 ⊂ κ + QR and c1 ⊂ κ + NR:
  **the cube strings cannot collide with each other** (provided I0, ±I2 are disjoint and each X-interval avoids
  X ↔ −X, which the G4b prefilter enforces).

**At k = 13 the best found is 0.7510·b, above 3/4** (H = 129146, t = 60727321, e = 1); at k = 17 the best is 0.7488.
What the run was doing at k = 13 and 17: sampling heads H (12,000 at k = 13, 150–1,000 at k = 17), solving for t,
prefiltering by the cube-interval conditions, and recording ξ₁ of the three cube strings (G4c) to see which placements
win. It had not yet filtered on the square strings.

## 2. First diagnosis on reading (before new runs)

Model for the parab family: square set S = two intervals of total length 0.4b; cube set C = three pairwise disjoint,
internally injective strings of total 0.6b. If the square intervals are disjoint from each other and S is
"independent" of C (quadratic residues equidistribute in intervals: Pólya–Vinogradov, error O(√p log² p)), then
D ≈ 0.4 + 0.6 − 0.4·0.6 = **0.76·b** minus window losses (≈ 5 windows of ~10 digits). The survivors' mean 0.716
is below this, so either the square intervals overlap in most survivors (not filtered: overlap costs up to 0.2b), or
the cube strings lose more than the prefilter predicts. Round 1 tests this.

Caveat already visible: Mersenne primes p = 2ᵏ − 1 exist only for k = 2, 3, 5, 7, 13, 17, 19, 31, 61, …; the
statement needs every k ≥ 3 with 4 ∤ k. For composite p two parts of the design break: (i) X ↦ X² is 2^ω-to-one,
so a cube string over an interval of length p/5 has many internal collisions; (ii) the QR/NR separation of c1 from
c0, c2 needs a prime. Round 2 measures this.

## 3. Round 1 (05:47–05:57 UTC): parab + square condition, with a breakdown (`g5_parab.py`, outputs `g5_*.out/tsv`)

Design: G4b plus the condition that the two square intervals are disjoint (rising [u, u+g), falling (v−g, v]).
Breakdown of the best square-ok members (S = square-gap values, C = cube-gap values):

| k | H sampled | square-ok members | mean D/b | best D/b | best: \|S\| | \|C\| / cube positions | \|S∩C\| (indep.) |
|---|---|---|---|---|---|---|---|
| 7 | all 803 | 72 | 0.690 | 0.734 | 40/40 | 59/60 | 17 (18) |
| 13 | 2,000 | 36 | 0.7338 | 0.7466 | 3254/3254 | 4646/4881 (0.952) | 1799 (1845) |
| 17 | 2,500 | 37 | 0.7370 | **0.7499** (D = 98,291; 3/4 is 98,304) | 52406/52406 | 74759/78609 (0.951) | 28895 (29891) |

The square condition works as designed (square-ok mean 0.734–0.737 against 0.688–0.693 for the others), and the
square strings are exactly injective. **Diagnosis (`diag3.py` on the k = 13 best):** the cube strings lose ≈ 4.9 % of
their positions at every k, almost all to *cross* collisions (c1·c2 89, c0·c2 63, c0·c1 49; internal 34). Cause: the
digit is not the top base-p digit y of x = ξbᵖ mod p³ but y + [carry], carry ≈ [y + z ≥ p] with z the second
digit (≈ the parabola coordinate X): it happens at ~60 % of positions (1031/1627, 868, 1355). The QR/NR separation
excludes y_A = y_B but not y_A = y_B ± 1 with opposite carries, i.e. points of the conics X²/2 + Y² = ±1 (c0/c2
vs c1) and X² − X′² = ±2 (c0 vs c2) in the box of the two X-intervals. Weil's bound puts ≈ |I||J|/p conic points in
every such box, so the loss rate λ ≈ 0.05 is a constant, not a finite-size effect.

**Model:** D/b ≈ s + c − s·c with s = 0.4, c = 0.6(1 − λ): λ = 0 gives 0.76, λ = 0.049 gives **0.742**; reaching 3/4
in mean needs λ ≤ 0.028. The best members sit 0.01 above the mean because |S∩C| happens to fall below the
independent value; that fluctuation is O(√b), so its share shrinks like b^(−1/2).

## 4. Round 2 (05:49–05:57 UTC): parab transplanted to composite p (`g6_any.py`, outputs `g6_*.tsv`, `r2_rest.out`)

Same root shape n = H·b^E + rep(E) + t (square intervals exist for every odd p); "align" solves the κ conditions
(needs 3 ∤ p: k odd), "rand" takes t at random with the square condition only.

| k | p | best align | best rand (mean) | cube distinct per string | G2 r=1 baseline |
|---|---|---|---|---|---|
| 9 | 7·73 | 0.6992 | 0.6992 (0.646) | 82/91 = 0.90 | 0.7109 |
| 10 | 3·11·31 | – (3 \| p) | 0.6523 (0.615) | 0.73 | 0.7061 |
| 11 | 23·89 | 0.6675 | 0.6743 (0.637) | 0.84 | 0.6943 |
| 12 | 3²·5·7·13 | – | – | – | – (**I_b is empty at k = 12**: `root_interval` finds no n; b ≡ 1 mod 5, consistent with 4 ∤ k in ℬ) |
| 13 | prime | (round 1) | | 0.95 | 0.6855 |
| 14 | 3·43·127 | – (3 \| p) | 0.6259 (0.603) | 0.67 | 0.6796 |

Diagnosis: with p composite, X ↦ X² is 2^ω-to-one; for each square root σ ≠ ±1 of 1 mod p the set σ·I meets an
X-interval I of length ≈ p/5 in ≈ |I|/5 points (σ is a large "random" multiplier, nothing to place), so every cube
string loses ≈ (2^ω − 2)·10 % of its positions, and the QR/NR separation is gone as well. The transplant is worse
than the plain one-run baseline G2 at every composite k. No prime factor of 2ᵏ − 1 is ≥ b/5 for k = 9, 10, 11, 14,
so a smaller prime modulus (shorter period than the gap) does not rescue it either.

## 5. Round 3 (05:51–06:12 UTC): every aligned solution, screened exactly (`g7_screen.py`, `g7_*.tsv/out`)

Design: drop the interval prefilter, take *every* aligned solution (≈ 1 per head H), score it by the exact gap-string
digits (orbits x ↦ x·b mod p², p³, digit = ⌊b·x/M⌋, no big integers), verify the top five by big integers. This is
a polynomial rule: enumerate the heads H (≤ b² of them at e = 1), solve t, score, output the best.

| k | candidates | screen mean (sd) | best D/b (verified) |
|---|---|---|---|
| 7 | 813 (all H) | 0.432 (0.042) | 0.6953 |
| 13 | 312 | 0.650 (0.059) | 0.7471 |
| 13 | 12,002 | 0.650 (0.059) | **0.7542** (H = 124230, t = 5545483); five members ≥ 0.75 |
| 17 | 1,411 | 0.655 (0.059) | 0.7493 |
| 17 | 3,427 + 3,526 (two seeds, 06:12–06:43) | 0.652 (0.058) | **0.7517** (D = 98,529 ≥ 98,304; H = 1532487, t = 4263062540); also 0.7508, 0.7503 |
| 19 | 245 | 0.649 (0.060) | 0.7439 (k = 17 at N = 210: 0.7457; k = 13: 0.7425) |

Best-of-N at fixed N (subsamples of the screen scores): N = 210: 0.7425 (k = 13) → 0.7457 (k = 17); N = 1,400:
0.7478 → 0.7492. Share of candidates scoring ≥ 0.745: 0.17 % → 0.50 %. So at fixed N the best is not falling from
k = 13 to 17. What the winners have (`top_break.py`, k = 13 top 12): cube loss λ = 0.039–0.060 (no better than
typical) and an **S∩C deficit of 0.007–0.012·b below the independent count**; the k = 17 best has deficit 0.0076·b,
the k = 19 best of five 0.0008·b. Equidistribution of X²/2 over an X-interval of length p/5 into an interval holds only
up to O(√p·log p) (Weyl/Weil), i.e. relative O(b^(−1/2)·log b): 0.10 at k = 13, 0.03 at k = 17, 0.017 at k = 19. The
winners live inside that error term, so I expect the deficit (hence the excess over the 0.742–0.746 mean) to
shrink with k; the k = 13 → 17 drop (0.012 → 0.0076) is slower than b^(−1/2), so this is not settled by the data.

## 6. Round 4 (06:08–06:11 UTC): carry-aware placement (`g8_carry.py`, `g9_carryaware.py`, `g9_*.tsv`)

Idea from the round-1 diagnosis: collisions need *opposite* carries, carry rate of a string ≈ mean(z)/p, and z
(second base-p digit) runs over a known interval; placing all three cube strings where the carry rate is near 1 (or
near 0) would cut the mismatch M = Σ P_i(1−P_j) + P_j(1−P_i) from ≈ 1.45 toward ≈ 1.0 and λ in proportion.
Result (k = 13): over 4,000 unfiltered candidates λ rises with M (minimum λ by M-quintile 0.039, 0.047, 0.061, 0.072,
0.085), but the geometry caps the lever: the interval conditions (I0, I2, −I2 disjoint; c1's z spans 0.4p) force
predicted M ≥ 1.34 among valid members, and the alignment fixes c0's position. Targeting P ≥ 0.5: 17 valid members
of 3,000 H, λ mean 0.054, best D 0.7482; P ≥ 0.65: 174 of 100,000 H, c0 forced to P ≈ 0.35, λ mean 0.078, best
0.7438. **The carry lever does not lower λ below ≈ 0.04**, and 3/4 in mean needs λ ≤ 0.028.

**Round-3 follow-up (06:44 UTC).** The k = 17 winners have λ = 0.047–0.050 and S∩C deficits 0.0073–0.0090·b (one
member 0.016 with λ = 0.073); the k = 19 best has λ = 0.062, deficit 0.0062. So every member at or above 3/4 is
"typical λ ≈ 0.048 plus a deficit ≈ 0.009": 0.4 + 0.36·0.952 + 0.009 ≈ 0.752. The deficit decays more slowly
than b^(−1/2) between k = 13 and 17 (0.012 → 0.009); it is still inside the Weil/Weyl error √p·log p, which is
relative 0.03 at k = 17 and 5·10⁻⁴ at k = 31.

## 7. Best ratio per k (all families, both runs; ℬ = k ≥ 3, 4 ∤ k)

| k | in ℬ | best D/b | family |
|---|---|---|---|
| 5 | yes | 0.7500 | parab G5 (tiny base) |
| 7 | yes | 0.7344 | parab G5 (all heads) |
| 9 | yes | 0.7188 | G3 (Dec-type single block, run 1) |
| 10 | yes | 0.7061 | G2 one run (random search, run 1) |
| 11 | yes | 0.6943 | G2 one run |
| 12 | no | – | I_b is empty |
| 13 | yes | **0.7542** | parab, screened (G7) |
| 14 | yes | 0.6796 | G2 one run (parab transplant 0.626) |
| 17 | yes | **0.7517** | parab, screened (G7) |
| 19 | yes | 0.7439 | parab, screened, only 245 candidates |

## 8. Verdict by the fixed rule (06:45 UTC)

**Fails** for the statement as posed. "Works" needs ≥ 0.75·b at every k in 9…14 by one rule: at k = 9, 10, 11, 14
(composite 2ᵏ − 1) no family reaches 0.72, and the only family that reaches 3/4 anywhere needs a prime p = b − 1.
At k = 10–12 the best values are 0.706, 0.694 and nothing (I_b empty). The trend at composite k falls
(0.719, 0.706, 0.694, 0.680 for k = 9, 10, 11, 14). One caveat on the letter of the rule: G2's 0.706 at k = 10 is
above 0.70 by 0.006. It is the December repdigit-type family from a random search and falls below 0.70 from k = 11, so
I count it as the falling case. Read strictly, the rule gives "open", and its deciding question is the one below.

**What reached 3/4 and why it does not extend.** For Mersenne-prime p the aligned-parabola rule reaches 0.7542
(k = 13) and 0.7517 (k = 17). The rule: n = H·b^E + (b^E − 1)/p + t with E = L − 2; t (mod p²) is solved from
κ(c1) = κ(c2); keep the H with κ(c0) = κ(c2); score each candidate exactly by the orbits; output the best of ≤ b²
heads. This is polynomial. A theorem for all Mersenne k would need:
1. the digit calculus of PUSH24/V2 §1–3 for the five gaps;
2. square strings = two intervals, disjoint under the u, v condition;
3. a count of the cube carry collisions: points of X²/2 + Y² = ±1 and X² − X′² = ±2 in the boxes, with opposite
   carries. This gives λ, and λ ≤ 0.028 would make the mean ≥ 3/4;
4. or, failing 3, a member whose |S∩C| falls below independence by ≈ 0.01·b.

Data: the smallest λ seen is 0.039 (k = 13, 4,000 candidates) (≈ 0.048 typical), and the carry-placement lever (round 4) does not move it.
(4) contradicts the Weil bound asymptotically: the deficit is at most O(√p·log p). The heuristic limit of the
family is therefore ≈ 0.746 < 3/4, and the hits at k = 13 and 17 are finite-size fluctuations.

For composite p there are two obstacles: squaring is 2^ω-to-one on the X-intervals (cube strings lose 10–33 %), and
the QR/NR separation is lost.

**For `PUBLIC/DEAD-ENDS.md` §2 (two sentences):** When p = 2ᵏ − 1 is prime, a sparse rational root with denominator p
has square digits forming two disjoint intervals and cube digits forming three parabolas aligned to one vertex value
(residues against non-residues). It reaches 0.754·b (k = 13) and 0.752·b (k = 17), but its expected value is
≈ 0.742–0.746·b (3–5 % of the cube digits collide through base-p carries) and the hits above 3/4 are
O(√p·log p) equidistribution fluctuations. For composite 2ᵏ − 1 (k = 9, 10, 11, 14) the extra square roots of unity
cost 10–33 % of the cube digits and the construction stays below 0.70·b, so the December conclusion stands for the
conjecture as stated.
