# X1 (lattices): notes (2026-12-12, 02:32–02:55 UTC)

Labels: **[P]** proved or plain computation, **[M]** measured here, **[J]** judged. Scripts and outputs are in
this directory; run with `nice -n 19 timeout 300 python3 -I <script>`.

## Starting point

A1 (`BX/a1-progressions/NOTES.md`, D1/E5) closed *prescribe-and-solve*: one solver call per allowed prescription
of a window's w digits, plus one per returned n. That costs one digit of cut per prescribed digit, so it loses to
the tree whatever the solver costs. Two questions are left that are specific to lattices:

1. **One call.** How long must a prescribed interior block be, relative to the unknown part, before lattice
   reduction finds its solutions faster than enumerating x? (This is the brief's Coppersmith question.)
2. **Many prescriptions per call.** A lattice call can solve "x in a box and a polynomial of x in a *convex* set
   mod M", so one call can cover an interval of window values, or a box in the window's digit coordinates. The
   counting identity becomes cost ≥ #calls + #{x whose window falls in the union of the call sets}. Can the
   allowed set (window digits pairwise distinct and not among the digits the ends already certified) be covered
   by few convex pieces that are nearly tight? Answering this is not covered by D1.

## E1. One call: exact LLL on the linearised lattice (`e1_single_call.py`, `out_e1_*.txt`) [M]

Setup: f(x) has degree δ, x ∈ [0, X = b^u), the window is digits s … s+w−1 with W = b^s and M = b^(s+w), and one
solution x₀ is planted. The lattice is built in the monomials x, …, x^δ and the error y, using exact rational LLL
(dimension δ + 2) followed by a search over small combinations. Hit rate of x₀ at b = 10, s = 3:

| generic coefficients | w/u at which the hit rate reaches ≥ 0.95 | linearisation bound |
|---|---|---|
| δ = 2, u = 2 / 4 / 6 | 2.5–3.0 / 3.0–3.5 / 3.0 | w > 3u |
| δ = 3, u = 2 / 3 | 4.5–5.0 / 5.7 | w > 6u |

- [M] One call succeeds once the block is about (δ(δ+1)/2)·u digits long, minus a constant slack. That is the
  linearisation's volume bound X^(1+…+δ)·W < M. [J] Coppersmith shifts can lower this to about δ·u (the W = 1
  case is X^δ < M). [P] No method that returns all solutions in polynomial time can go below w ≈ u, because the
  call has X·W/M solutions.
- [P] Consequence: a call that pays off needs w ≥ δu ≥ 2u. The calls alone then number b^w·P_w ≥ b^(2u)·P_(2u),
  which exceeds the tree's leaves b^u·P_(2u) by a factor of b^u. So a faster single call makes things worse: it
  only works for blocks so long that the number of prescriptions explodes.
- [M] The coefficients that actually occur are not generic. For n = n₀ + x·b^r the coefficient of x^j is
  C(δ,j)·n₀^(δ−j)·b^(jr), so with r = 0 the top coefficient is 1 (`shift` mode). There the linearised lattice
  contains a trivially short vector (z + 1, y + 1), and LLL fails beyond the bound (`out_e1_b10_u6.txt`, hit rate
  ≤ 0.15 at w = 4u). The honest reading of that structure is [P]: above the x^δ zone the window is affine in x,
  so a 2-D lattice (three-distance) enumerates it output-sensitively, and that is the overlap join, the tree
  continued (DEAD-ENDS §1). Inside the zone, the x^δ term widens each prescription into about
  b^(top of zone − s) affine pieces. No regime is left where one call beats the tree.

## E2. Many prescriptions per call: exact covers against the tree (`e2_covers.py`, `out_e2_*.txt`) [M]

Join setting: a top T (t digits) and a bottom R (r digits) whose certified digits are distinct, with a gap x of g
digits. U is the set of certified digits. For every pair the script computes these costs exactly:

- the tree on x: plain (every child generated), and **ideal-skip**, which pays 1 per expanded node plus 1 per
  passing child. Ideal-skip is the same unit-cost generosity the lattice gets, and is A1 D3's child skipping.
- **interval covers** of the allowed window values. The cover is chosen from U alone: two allowed runs are merged
  when the gap between them holds fewer than one expected x, which is optimal in expectation.
- **digit-box covers**: each constrained window digit lies in a run of the free digits. This relaxes
  distinctness and costs R^k calls.
- the **hybrid** (D1's internal nodes, generalised): the ideal-skip tree to depth d, then a cover at every
  survivor, with the best d.

Every call costs 1. Every window of n² and n³ lying in uncertified positions (w ≤ 4) is tried. "Fair" means the
mean over windows of the best w; "oracle window" means the minimum over windows (biased, shown as a ceiling).
"+k" means k synthetic random digits were added to U to reach production-like fractions p = |U|/b.

| base, t/r/g | pairs | p | fair box / skip-tree | fair hybrid / skip-tree | oracle-window box / skip-tree |
|---|---|---|---|---|---|
| 18, 1/1/2 | 30 | 0.11 | 1.52 | 1.42 | 1.24 |
| 18, 1/1/2, +6 | 30 | 0.44 | 4.83 | 2.45 | 3.06 |
| 20, 1/1/2 | 30 | 0.11 | 1.31 | 1.26 | 1.06 |
| 20, 1/1/2, +6 | 30 | 0.40 | 3.94 | 2.38 | 2.48 |
| 24, 2/1/2 | 30 | 0.17 | 1.89 | 1.51 | 1.18 |
| 24, 2/1/2, +6 | 30 | 0.42 | 3.81 | 2.41 | 2.09 |
| 30, 2/2/2 | 20 | 0.20 | 1.94 | 1.63 | 1.14 |
| 30, 2/2/2, +6 | 20 | 0.40 | 3.62 | 2.33 | 1.58 |
| 22, 1/1/3 (w ≤ 3) | 6 | 0.09 | 2.65 | 1.69 | 2.38 |
| 22, 1/1/3, +8 (w ≤ 3) | 6 | 0.45 | 10.9 | 2.73 | 9.24 |

Interval covers are always worse than boxes (fair interval / skip-tree 1.47–11.5). **No pair, in any
configuration, has a fair hybrid cheaper than the ideal-skip tree (0 of 232).** Against the *plain* tree the
covers do win by up to ×1.4 (fair hybrid / plain tree 0.65–0.93 at p ≈ 0.4). That gain is entirely child
skipping: the best hybrid applies its cover to the last digit at the window just above the certified low digits,
which is the tree's own next level. A1 D3 already prices this at ≤ ×1.2 per base. The loss grows with p and
with g, as the model below predicts.

## E3. The same model at production bases (`e3_model.py`, `out_e3_model.txt`) [derived, uniform-digit model]

This uses the best digit-box cover over k with unit calls and the stronger (distinct) output factor, so it is
generous. R = b·p(1 − p) runs of the free digits. Ratio box / ideal-skip tree:

- b = 64: 1.20–1.22 at p = 0.1 for every g; 1.98 / 2.60 / 3.54 at p = 0.25 (g = 2/3/4); 3.4–12.7 at p = 0.4;
  6.5–49 at p = 0.55. b = 48 and b = 100 are similar. It never falls below 1.
- The only wins in the model are artefacts of small bases with small U: b = 20, p = 0.1, where R ≈ 1.8, so a
  "box" means all digits but two. E2 at those bases did not show them, because windows are short.
- [P, uniform model] The reason: matching the tree's outputs needs k ≥ 2g constrained digits (the tree certifies
  two per level), and then the calls number R^(2g) = (b·p(1 − p))^(2g). The tree's work is about b^g·(1 − p)^(2g).
  The ratio is (b·p²)^g, which is greater than 1 whenever p > b^(−1/2). At b = 64 that means p > 0.125, which
  holds for every node below the first level or two.

## Verdict: **fails**

What is established:

- [P] The counting identity (D1) extends from single prescriptions to any family of convex call sets. Intervals
  in V and boxes in digit space both pay one call per run of the free digits per constrained digit. Since the
  used digits are uniform, that is about b·p(1 − p) calls per digit against the tree's two certified digits per
  level.
- [M] Exact covers at bases 18–30 lose to an equally idealised tree in 232 of 232 pairs, by ×1.3–11 on the fair choice of window. Even the minimum over windows, which is biased, loses by ×1.06–9.2.
- [M] One lattice call on a generic quadratic or cubic needs a block about 3u or 5–6u long. [J] Coppersmith
  might lower that to δu. [P] Any polynomial-time method needs at least u. Every one of these bounds puts the
  number of calls above the tree by b^u or more.
- [J] Not tested: convex call sets that are slanted in digit space (a lattice could follow U's arithmetic
  structure if it had any). U is measured to be random (DEAD-ENDS §1, "hidden structure"), so I do not expect
  this to matter.

**For the dead-ends file (§1 table):**

| **Lattice calls covering many prescriptions** (Coppersmith/CVP on an interior window; one call per interval of window values or per box in the window's digit coordinates, instead of per prescription) | [P/M] A convex call set must stay inside runs of the free digits, so a call covers only about 1/(b·p(1 − p)) of a digit's choices. Matching the tree's two certified digits per level then needs (b·p²)^g times the tree's work. Measured exactly at bases 18–30, 232 of 232 pairs lose to an equally idealised tree by ×1.3–11. One call on a generic quadratic or cubic needs a block of about 3u or 6u digits (u = unknown digits), so its prescriptions outnumber the tree by b^u | `PUSH24/X/X1/NOTES.md` |
