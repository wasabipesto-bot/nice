# C6T notes: why k = 11, 14, 15 resist, and a designed root (line C6T)

## Where I am (update at every step)

- 2026-12-15 04:49 UTC: **FINISHED.** Witnesses at k = 11, 14, 15 stored and verified (section 3); calibration at
  k = 9, 10, 13; exact ceilings of the C6M family (`collide.out`, section 1); PLAN line written. Nothing of mine is
  running on ivory or eventeo (checked 04:48-04:49 UTC). eventeo `~/research/c6t/` holds only copies of the code and
  the hex files; it can be deleted.
- 2026-12-15 04:47 UTC: **WITNESS at k = 15: D = 24913 >= 24576** (`witness_k15.txt`, `witness_k15.verify.txt`).
  Frame (5383 b^6553 - 17730)/137, h = 2181, 1500 completions: mean 24795.7 (model: 24796), sd 37.0, min 24676.
  eventeo: `python3 -I tri2.py run 15 137 5383 -17730 1 1500 2 w15_a.hex 330` (251 s).
  ALL THREE EXPONENTS HAVE WITNESSES. Remaining: write-up (section 3), calibration rows k = 9, 13, PLAN line,
  process check on both machines.
- 2026-12-15 04:42 UTC: **WITNESS at k = 14: D = 12486 >= 12288** (`witness_k14.txt`, `witness_k14.verify.txt`).
  Frame (54493 b^3276 + 10768)/107, h = 1089, 3000 completions: mean 12401 (model: 12400), sd 26.6, min 12322.
  eventeo: `python3 -I tri2.py run 14 107 54493 10768 1 3000 2 w14_a.hex 240` (128 s). Next: k = 15.
- 2026-12-15 04:39 UTC: **WITNESS at k = 11: D = 1580 >= 1536** (`witness_k11.txt`, `witness_k11.verify.txt`).
  Frame (447 b^409 + 1159)/35, h = 133, 3000 completions: mean 1557, sd 9.7, min 1538 (every one a witness).
  eventeo: `python3 -I tri2.py run 11 35 447 1159 1 3000 2 w11_a.hex 120` (7.7 s). Next: k = 14 (scan frames, run),
  then k = 15. Nothing running anywhere.
- 2026-12-15 04:38 UTC: D1 WORKS at k = 10 on the first try (ivory, 0.1 s): frame (1236 b^204 - 13378)/23, D = 777 >= 768
  (`w10.hex`, `verify.py`: WITNESS=YES; model predicted 770, measured mean 761 sd 7 over 40 completions).
  Code: `tri2.py` (scan / run), `verify.py` (independent). Next: eventeo `~/research/c6t/`: scan frames and run at
  k = 11, then 14, 15. Nothing running anywhere.
- 2026-12-15 04:36 UTC: analysis done on paper (see "Design D1" below); writing `C6T/tri.py` (frame + triangular
  greedy on a low block + sampling of the volatile digits). Next: test at k = 9, 10 on ivory (seconds), then k = 11,
  14, 15 on eventeo `~/research/c6t/`. Nothing running anywhere.
- 2026-12-15 03:34 UTC: notes file created (session started 03:11 UTC). Read IVORY-RULES, C6S/BRIEF+NOTES, C6M/PROOF, C6A/PROOF, Lumen's notes.
  Next: read OPEN 2(b) and the C6C family definitions, then derive digit structure of (alpha b^E + beta)/d roots.
  Nothing computed yet; nothing running anywhere.

## Compute tally (eventeo, ~/research/c6t/, one process, nice 15)

| when (UTC) | what | core-s |
|---|---|---|
| 12-15 04:38 | scan k = 11 (3,000 frames) | 3 |
| 04:39 | run k = 11 (greedy + 3,000 completions) | 8 |
| 04:39 | scan k = 14 (1,500 frames) | 19 |
| 04:40 | run k = 14 (greedy + 3,000 completions) | 128 |
| 04:42 | scan k = 15 (1,200 frames) | 39 |
| 04:43 | run k = 15 (greedy + 1,500 completions) | 251 |
| 04:47 | scan k = 13 (8 s), run k = 13 (22 s), rerun k = 11 for determinism (8 s) | 38 |
| | **total** | **486 core-s = 0.14 core-h** (limit 2) |

## 1. Why the structured roots stall at k = 11, 14, 15 (derived; exact numbers from `collide.py` -> `collide.out` below)

Notation: p = b - 1, L = root length, E ~ L - 3 ~ p/5 the string length.

- Roots n = (alpha b^E + beta)/p (C6M type): square digits are two linear strings (slopes +-c^2, c the repdigit
  digit), cube digits are three strings whose pre-carry value is y_i(r) = K_i + a_i X_i(r)^2 mod p,
  a = (1/2, -1, 1/2) c^3, X_i a translate of r. For prime p, y_i is injective on an interval shorter than p/2 away
  from the vertex. For composite p = g1 g2, X^2 = X'^2 has the extra solutions X' = e X with e = +-1 mod g1,
  -+1 mod g2: X' - X = g1 u, X' + X = 0 mod g2. In an interval of length l this has about
  sum_u (l - g1 u)/g2 ~ l^2/(2p) solutions per sign pattern, and it cannot be avoided by placing the vertex once
  2l > max(g1, g2). k = 11 (23*89, l = 407): 38 + 32 = 70 colliding pairs per cube string (random map: 40);
  k = 14 (3*43*127): 4 unavoidable patterns, 2 l^2/p = 1,310 pairs per string of 3,276 (40 %); k = 15
  (7*31*151): 6 patterns, 3 l^2/p. Also the image of X -> X^2 is only p/2^omega values, so the three aligned
  parabolas, which for prime p are kept apart by quadratic character, share 4 (k = 11) or 8 classes of p/4, p/8
  values: strings 1 and 3 always fall in the same class (ratio a1/a3 = 1).
- Block-reset roots (C6A): windows and length loss cost about 59 b/m with m rows per block and need m^2 << p/180:
  no room below k ~ 25.
- Rational roots with d^2 ~ b (C6C.3 family): square strings injective (b W/d^2 with W an orbit of b mod d^2), cube
  strings random-like (d^3 ~ b^1.5 residues on b digits): D ~ 0.70 b. d | p with d < p gives period d in the
  square strings (b = 1 mod d): useless; k = 14 has 127^2 = 0.984 b but ord(b mod 127^2) = 127.

## 2. Design D1: rational frame + exact triangular control of a low block + sampling of the volatile digits

Frame n0 = Q/d, Q = a b^m + r sparse. Perturb n = n0 + d^2 H, H = sum_{t<h} x_t b^t. Exact identities:

  n^2 = n0^2 + 2da H b^m + (2dr H + d^4 H^2)
  n^3 = n0^3 + 3a^2 H b^{2m} + (6ar H + 3d^3 a H^2) b^m + (3r^2 H + 3d^3 r H^2 + d^6 H^3)

Bottom-up, digit x_t of H fixes exactly (given x_0..x_{t-1}) the digit at FIVE positions: t and m+t of n^2, and t,
m+t, 2m+t of n^3, each as an affine function of x_t mod b: (c_w + kappa_w x_t) mod b with
kappa = (2 n d^2, 2da, 3 n^2 d^2, 6a(r + d^3 x_0), 3a^2) mod b. This holds as long as the nonlinear terms stay below
the next window: 3h + 7 < m (cube), so h ~ m/3. Position classes (fractions of the b positions, h = m/3):
  C (controlled, 5h = b/3): made pairwise distinct and distinct from F by choosing x_t among b values
     (about b (1-f)^5 valid choices at used fraction f: > 1 until f ~ 1 - b^{-1/5} = 0.78 at k = 11);
  F (frame digits never touched, 2m = 0.4 b): upper third of the low square string, upper two thirds of the top
     square string, upper third of the middle cube string, upper two thirds of the top cube string;
  R (volatile, 4h = 0.267 b): upper halves of H^2 (square low string, cube middle string), upper two thirds of H^3
     (cube low string); every digit of R changes with the last x_t, so R is re-drawn for each completion.
Prediction: D ~ F_dist + b/3 + (2b/3 - F_dist)(1 - e^{-0.267}); with square F digits distinct (0.2 b) and cube F
digits random (0.145 b new): 0.753 b before any selection; a better frame or selection over completions adds to it.
Earlier searches (single-monomial moves scored by total D) could not see this because every move re-draws R, whose
noise (sd ~ 0.25 sqrt b) hides the 5 controlled digits.

**Exact numbers for the C6M family (`collide.py`, all window positions, E = L - 3):**

| k | p | E | distinct X^2 in a window of E: max / mean | image of squaring | cube ceiling, aligned (strings 1, 3 share one class) | D ceiling with NO square-cube overlap |
|---|---|---|---|---|---|---|
| 11 | 23*89 | 407 | 338 (0.830 E) / 308.7 | 540 = 0.264 p | 540 + 338 = 878 = 0.429 b | 0.826 b (with the usual 40 % overlap: 0.65 b) |
| 13 | prime | 1636 | 1636 / 1472.7 | 4096 = p/2 | 3E = 0.599 b | (C6M reaches 0.751 b) |
| 14 | 3*43*127 | 3274 | 2204 (0.673 E) / 2021.1 | 2816 = 0.172 p | 2816 + 2204 = 5020 = 0.306 b | **0.706 b < 3/4** |
| 15 | 7*31*151 | 6551 | 4005 (0.611 E) / 3735.4 | 4864 = 0.148 p | 4864 + 4005 = 8869 = 0.271 b | **0.671 b < 3/4** |

So at k = 14 and 15 a root (alpha b^E + beta)/p with aligned parabolas cannot reach 3b/4 whatever its parameters
(square strings give at most 2E = 0.400 b; the few unclean positions do not matter), and at k = 11 it would need a
square-cube overlap below 0.12 b where the pseudo-random overlap is 0.17 b. Without alignment the three cube strings
are bounded by 3 * max = 0.495 b, 0.404 b, 0.367 b before any cross collision. This is the structural reason: the
loss is in the cube strings (squaring is 2^omega-to-one mod p and every prime factor is far below E), not in the
squares; it is a ceiling of the family, not of the search.

## 3. Results (all exact; every witness checked by `verify.py`, which shares no code with `tri2.py`)

`tri2.py scan k N seed` draws N frames (d odd, 0.5 b <= d^2 <= b; a odd in the range that puts n0 in I_b; r = -a b^m
mod d plus a multiple of d, |r| < d^2) and ranks them by the number of distinct digits on the F positions.
`tri2.py run k d a r seed nsamp tail file` runs the bottom-up choice (first x_t, in a pseudo-random order, whose five
digits are new; the formula is compared with the exact powers at every step: no mismatch occurred in any run) and
then re-draws the last `tail` = 2 digits of H nsamp times, keeping the best D.

| k | frame (a b^m + r)/d | h | F positions / distinct | F + C distinct | model mean | measured mean, sd, min, max over completions | need | file |
|---|---|---|---|---|---|---|---|---|
| 9 | (39 b^102 - 286)/17 | 31 | 210 / 193 | 347 (one step short of five) | 388 | 387.2, 4.1, 377, **396** (1,500) | 384 | `w9.hex` |
| 10 | (1649 b^204 - 213)/23 | 65 | 416 / 380 | 705 | 782 | 778.7, 2.5, 776, **781** (1,500) | 768 | `w10.hex` |
| **11** | (447 b^409 + 1159)/35 | 133 | 827 / 738 | 1,403 | 1,556 | 1,557.0, 9.7, 1,538, **1,580** (3,000) | 1,536 | `witness_k11.txt` |
| 13 | (1229 b^1638 + 2164)/75 | 543 | 3,282 / 2,877 | 5,592 | 6,203 | 6,202.3, 18.1, 6,153, **6,252** (1,500) | 6,144 | `w13.hex` |
| **14** | (54493 b^3276 + 10768)/107 | 1,089 | 6,560 / 5,735 | 11,180 | 12,400 | 12,401.0, 26.6, 12,322, **12,486** (3,000) | 12,288 | `witness_k14.txt` |
| **15** | (5383 b^6553 - 17730)/137 | 2,181 | 13,115 / 11,452 | 22,357 | 24,796 | 24,795.7, 37.0, 24,676, **24,913** (1,500) | 24,576 | `witness_k15.txt` |

Model: D = F_dist + 5h + (b - F_dist - 5h)(1 - exp(-R/b)), R = b - (F positions) - 5h. It is within 1.3 of the measured
mean at k = 11, 13, 14, 15. At k = 11, 14, 15 EVERY completion drawn was a witness (minimum above the need).
Witness lines: `witness_k<k>.verify.txt` (WITNESS=YES; D = 1580, 12486, 24913; D/b = 0.7715, 0.7621, 0.7603).
Reproduction (deterministic, checked for k = 11 by a second run and `cmp`), on eventeo in `~/research/c6t/`:
`python3 -I tri2.py run 11 35 447 1159 1 3000 2 w11_a.hex 120`,
`python3 -I tri2.py run 14 107 54493 10768 1 3000 2 w14_a.hex 240`,
`python3 -I tri2.py run 15 137 5383 -17730 1 1500 2 w15_a.hex 330` (the last argument is a time box: a slower machine
that hits it draws fewer completions and may keep a different, still valid, best; the stored files are the result).
Earlier bests: 1,521 (C6S), 11,260 and 22,208 (Lumen).

## 4. What is proved, what is computed, what a proof would need

- **Computed, exact, part of the result:** the three integers in `witness_k11.txt`, `witness_k14.txt`,
  `witness_k15.txt` lie in I_b and have 4 D >= 3 b (`verify.py`: range, the two lengths, D by repeated division).
  A kernel-checked version is the same work as the existing contributed Lean witnesses (bit-mask digit count,
  `decide +kernel`), on numbers of 4.5, 46 and 98 kbit.
- **Proved here (elementary, section 2):** the two identities and the affine rule for the five digits; hypotheses
  used: 1 <= t < h, 3h + 7 < m, d odd; the carry statements ("a carry from the low block does not cross the frame
  digits below the next window") were not written as a lemma: instead every step was compared with the exact powers.
- **Not proved:** that the bottom-up choice always finds five new digits (a union bound gives it only while the used
  fraction is below 1/5; the runs need it up to 0.68 and it held at every step for k = 11, 13, 14, 15, with one
  short step at k = 9), and the size of the volatile contribution. So D1 is a demonstrated poly(b) procedure whose
  output is checked, not a theorem for all k. With the proved ranges (C6A: k >= 27; C6M) and the stored witnesses,
  no exponent of the family is left for the constructive form: 11, 14, 15 were the last three.
- **Limit of D1 as k grows (model):** F_dist/b -> 0.2 + 0.8 (1 - e^{-0.2}) = 0.345 for a frame with injective squares
  and random cubes, so D/b -> 0.345 + 1/3 + 0.3217 (1 - e^{-4/15}) = 0.7537: above 3/4 by 0.0037 b, and frame
  selection adds O(sqrt b). The margin is thin; it comes from the 0.4 b frame digits costing nothing.

## 5. Ceilings of the families examined, and what to try next

| family | ceiling at composite p | why |
|---|---|---|
| (alpha b^E + beta)/p, aligned parabolas (C6M) | 0.706 b (k = 14), 0.671 b (k = 15) provable; at k = 11 best measured 0.694 b (C6C.1), ceiling 0.826 b only with no square-cube overlap | squaring is 2^omega-to-one mod p; table of section 1 |
| block reset (C6A) | 0.37 b / 0.62 b / 0.57 b measured at k = 11 / 14 / 15 (`C6A/PROOF.md` section 8) | needs m^2 << p/180 and loses about 59 b/m |
| rational frame alone, d^2 ~ b | about 0.70 b (best 1,445 of 24.8 M at k = 11, C6S) | cube strings random: 0.4 + 0.6 (1 - 0.8^3) = 0.69 |
| frame + single-monomial moves scored by D (Lumen, C6S) | seed + 70 at k = 11 (1,521) | each move re-draws the volatile digits; their noise hides the controlled ones |
| **D1: frame + triangular low block + completions** | **0.7537 b in the model, 0.760-0.772 b measured** | 1/3 of all positions made distinct exactly, 0.4 b frame digits kept |

Not explored (in the order I would try them if a larger margin were wanted, e.g. for a uniform proof):
1. A second block chosen top-down at the top of H: alone it controls the same five windows; together with the low
   block the cross term d^4 H_lo H_hi lands exactly on two windows of each, so the gain needs a frame with a zero gap
   there; the count I derived is no gain for good frames (square F digits are already distinct).
2. Frames whose cube F digits avoid the square F digits by design (the cube F part is 0.2 b positions, of which
   random placement loses 28 %): a Mersenne-type frame at prime p, or cube strings with slope 0 mod one prime factor.
3. A proof of the greedy step by a second-moment count of the valid x_t (five affine maps mod 2^k against a set of
   density f): would turn D1 into a theorem with an explicit failure probability per step.
