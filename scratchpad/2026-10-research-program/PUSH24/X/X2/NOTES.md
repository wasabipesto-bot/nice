# X2 (the two ends together): notes and verdict (2026-12-12, 02:32–02:51 UTC)

Files: `SKETCH.md`; `structure.py` → `structure.out` (exact check of the formula); `common.py`; `gain.py` →
`gain_small.out` (bases 10–22), `gain_23.out`, `gain_24.out`, `gain_25.out`. Run as
`nice -n 19 timeout 300 python3 -I gain.py <bases>`. Labels: [P] proved or exact computation, [M] measured,
[J] judged.

## 1. The structure of a two-ended digit [P]

Overlap join: bottom list Y (residues y mod b^s, 2s low digits distinct), top list X (prefixes, certified leading
digits distinct, covering positions ≥ s_h, s_h ≤ s). For a pair write n = y + b^s·e + b^(p+1)·(…), where e is
the k = p+1−s digits of the top just above the bottom's depth. For k ≤ s,

    n^r mod b^(p+1) = ( y^r mod b^(p+1) + b^s · (r·e·c_r(y) mod b^k) ) mod b^(p+1),   c_r(y) = y^(r−1) mod b^k,

so **every** output digit of n² (and of n³) at positions s…p is a digit of (A_r(y) + t_r) mod b^k with the
single bilinear residue t_r = r·e·c_r(y) mod b^k. When 2y is a unit, t₃ = λ(y)·t₂ with λ = 3y/2 mod b^k. A unit
multiplier maps residue classes mod b^i onto residue classes mod b^i, so it is an automorphism of the residue
trie of e. Checked on every n of the nice range at bases 10–18, every s and every k ≤ s with s + k ≤ L:
0 mismatches in 200,000+ checks (`structure.out`). The high view is the mirror image (the top's next digits
are a linear function of the bottom's digits just below s_h).

Consequences [P]:
- The "bilinear structure in (low, high)" of the middle digits is exactly a product of a k-digit piece of the
  top with a k-digit piece of the bottom, modulo b^k. Grouping the tops by e (or by any unit multiple of e) is
  grouping them by the next k digits of n: **a batch test on a two-ended digit is the bottom tree deepened by
  k levels, with the new digits taken from the other side**, or the top tree deepened by j levels from the
  bottom's digits; for a digit p of n², k + j ≈ L − overlap + 1, so the cheapest digit inside the uncertified
  band needs one level and the middle needs about (L − overlap)/2. This is the round-2 "affine middle = tree
  continued" collapse, now with both views and both powers in one formula.
- The only refinement is a non-unit c_r(y): then t_r depends on e modulo b^k/gcd(r·c_r, b^k), fewer digits.
  These are the ramified slices p^j | n already listed as "an exception without use".
- Counting by Fourier over one side (the e-histogram's DFT, D3-type expansion of the digit interval) needs all
  b^k frequencies per y to be exact, which is the deepening's cost; a truncation has error of order
  |X_key|·log(b^k)/b-ish, never below 1, so it certifies no zero [J, standard tail bound; not run].

## 2. The experiment [M, exact]

Real overlap-join lists at every base 10–25 that has a range, every shape (top depth D, bottom depth s,
overlap ≥ 0) whose pair count fits, unit costs (one child evaluated, one trie node, one pair test × w; w = 1
and w = 1/64 for the search's 64-pair words). Schemes:

- **LAZYBOT k / LAZYTOP j**: deepen one tree only along extension strings that occur among the other side's
  entries of the same key (the bilinear batch in its best form: a node test rejects every partner below it at
  once). Pair counts and survivor sets are asserted equal to the plain deeper shape's (they are, at every shape).
- **MULT k**: scheme 1 of the sketch, one n² digit at p = s+k−1 answered as intervals of t from tops sorted by
  c·e mod b^k, then the remaining pairs tested.

Best cost of everything (plain ∪ lazy ∪ mult) against the best plain shape:

| base | L | best plain, w=1 (D,s): pairs | all schemes / best plain, w=1 | best plain, w=1/64 | all schemes / best plain, w=1/64 | best MULT / best plain (w=1; w=1/64) |
|---|---|---|---|---|---|---|
| 10 | 2 | (1,1): 36 | ×1.040 (lazy top, range clipping) | (1,1) | ×1.000 | ×0.71; ×0.36 |
| 12 | 3 | (2,1): 78 | ×1.029 (same) | (2,1) | ×1.000 | ×0.66; ×0.33 |
| 13 | 3 | (2,1): 187 | ×1.033 (same) | (2,1) | ×1.000 | ×0.90; ×0.14 |
| 14 | 3 | (2,1): 270 | ×1.036 (same) | (2,1) | ×1.000 | ×0.77; ×0.25 |
| 15 | 3 | (1,2): 990 | ×1.000 | (2,1) | ×1.000 | ×0.86; ×0.27 |
| 17 | 4 | (3,2): 3,542 | ×1.000 | (2,2) | ×1.000 | ×0.93; ×0.28 |
| 18 | 4 | (3,2): 2,859 | ×1.000 | (2,2) | ×1.000 | ×0.97; ×0.34 |
| 19 | 4 | (3,2): 9,013 | ×1.000 | (2,2) | ×1.000 | ×0.88; ×0.26 |
| 20 | 4 | (3,3): 25,024 | ×1.000 | (2,2) | ×1.000 | ×0.84; ×0.36 |
| 22 | 5 | (4,3): 85,694 | ×1.000 | (3,2) | ×1.000 | ×0.88; ×0.40 |
| 23 | 5 | (4,3): 147,309 | ×1.000 | (3,2) | ×1.000 | ×0.82; ×0.27 |
| 24 | 5 | (4,3): 200,035 | ×1.000 | (3,2) | ×1.000 | ×0.89; ×0.41 |
| 25 | 5 | (4,4): 768,393 | ×1.000 | (2,3) | ×1.000 | ×0.71; ×0.64 |

At w = 1 from base 15 on, the best lazy scheme reaches the best plain shape's final lists at exactly the same
cost (its trie walk visits every child the deeper tree would build); at w = 1/64 the best lazy scheme is
×0.95 (base 25) to ×0.25 of the best plain shape, which is shallower.

What the numbers say:
- At the best shape the lazy deepening visits **every** child the full deeper tree would build (ratio of lazy
  nodes to the full extension = 1.000 at the optimum): the partner side's key group is large enough to contain
  every extension string. Lazy deepening saves nodes only at shapes with small key groups (median ratio
  0.20–0.64 over all shapes), and those shapes are never optimal because their lists are the expensive part.
- It never changes the pair term: by construction (and asserted) a lazily deepened shape has exactly the pairs
  and survivors of the plain deeper shape. So the best it can gain is the build share at a non-optimal shape.
- MULT (one middle digit answered as intervals of the bilinear residue) loses at every base: ×0.14–0.64 at
  w = 1/64, ×0.66–0.97 at w = 1, because one digit passes ≈ (b − |mask|)/b of the pairs, which still need their
  pair test, and the sorting costs |X_key| per distinct multiplier.
- Sanity: every plain shape finds exactly the nice numbers (69 at base 10, none elsewhere).

## 3. Verdict: **fails**

Kill criterion (a) is met by proof and (b) by measurement: the best two-ended scheme gains ×1.000 over the best
plain overlap join at every base 15–25 (×1.03–1.04 only at bases 10–14, from range-boundary clipping).

**For the dead-ends file:** *A middle output digit of a pair (low part y, high part x) is, exactly, a digit of
A(y) + r·e·c(y) mod b^k with e the k digits of x just above the bottom's depth (mirror form from the top), so the
"bilinear structure in (low, high)" is a k-digit product and every batch test on it (sorting by unit multiples,
lazy deepening along the other side's digits, Fourier over one side) is one of the two trees deepened by k
levels. Measured exactly at bases 10–25 on real lists, the best such scheme gains ×1.000 over the best-shaped
overlap join (it never changes the pair term and at the optimum it builds every child the deeper tree builds),
and a one-digit interval test loses (×0.14–0.97) (`PUSH24/X/X2/NOTES.md`).*

What is proved, measured, guessed: the formula and the "batch = deepening" equivalence are [P] (algebra and an
exhaustive check); the gains are [M] at bases ≤ 25 with L ≤ 5, where lists are small and shapes are coarse;
that the same holds at base 64 is [J]: the argument (pairs unchanged, saving bounded by the build share at a
shape with full key groups) does not depend on the base, and at production the bottom side is already shared
by b units and generated from affine digits (G2), so the build share is smaller still.
