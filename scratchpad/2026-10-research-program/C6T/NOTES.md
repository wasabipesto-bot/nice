# C6T notes: why k = 11, 14, 15 resist, and a designed root (line C6T)

## Where I am (update at every step)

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
- 2026-12-15 03:20 UTC: started. Read IVORY-RULES, C6S/BRIEF+NOTES, C6M/PROOF, C6A/PROOF, Lumen's notes.
  Next: read OPEN 2(b) and the C6C family definitions, then derive digit structure of (alpha b^E + beta)/d roots.
  Nothing computed yet; nothing running anywhere.

## Compute tally (eventeo, ~/research/c6t/, one process, nice 15)

| when (UTC) | what | core-s |
|---|---|---|
| 12-15 04:38 | scan k = 11 (3,000 frames) | 3 |
| 04:39 | run k = 11 (greedy + 3,000 completions) | 8 |
| 04:39 | scan k = 14 (1,500 frames) | 19 |
| 04:40 | run k = 14 (greedy + 3,000 completions) | 128 |

## 1. Why the structured roots stall at k = 11, 14, 15 (derived; numbers to be confirmed by `collide.py`)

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
