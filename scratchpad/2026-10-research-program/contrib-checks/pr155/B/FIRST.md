# PR 155 referee B: statement before the proof (written before reading NOTES.md §1–§3)

## Statement in my own words

Fix b ≥ 2, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, e = L − 2s, B = b^s, U = b^(s+e). Inputs: duplicate-free lists X of
(L−s)-digit integers (b^(L−s−1) ≤ x < U) and Y of integers 0 ≤ y < B (Dan's `JoinInput`). For n = xB + y define
the MODIFIED pass test P_{o,w}(x, y):

- n ∈ A_b (length ℓ(n²) + ℓ(n³) = b and the digit-sum congruence mod b − 1);
- the forced list F(x, y) = low_s(n²) ++ low_s(n³) ++ commonTop_s((xB)², (xB+B−1)²) ++ commonTop_s((xB)³, (xB+B−1)³)
  has no repeat;
- no element of F(x, y) equals a digit of n³ at positions L+o, …, L+o+w−1 (the window W_{o,w}(x, y)).

With o = 0, w = s this is Dan's `JoinPasses` exactly. Claim: for every (o, w) in a row of the table, there is a
deterministic algorithm and a polynomial p (one per row) such that for every b and every valid X, Y with
M = max(|X|, |Y|) ≥ B^(19/20), the algorithm outputs exactly {(x, y) ∈ X × Y : P_{o,w}(x, y)} at cost
≤ p(b)·(1 + M^(2−δ) + Z), Z the size of that set; δ = 1/16 when o = 0, w ≤ s/2; δ = 1/40 for any o with w ≤ s/3.

Remarks before reading. The low part of F depends on y only (bottom s digits of n², n³ are those of y², y³); the
top part on x only. So "F has no repeat" is a disjointness condition between a y-mask and an x-mask on b letters
(an Orthogonal-Vectors-shaped condition, but in dimension b, while log M ≥ (19/20)·s·log b ≈ 0.095·b·log b: the
dimension is O(log M / log b), the easy regime: 2^b ≤ M^(o(1))). The digit-sum and length conditions depend on
(x mod (b−1), y mod (b−1)) and on a comparison of n with b-adic thresholds (an interval in n). Only the window
couples x and y in a genuinely arithmetic way. w ≤ s/2 means the window has Q = b^w ≤ B^(1/2) values.

## What would refute it

- A pair where the algorithm, as described, outputs a non-passing pair or misses a passing pair (correctness).
- A cost step that is not M^(2−δ) + Z: e.g. a loop over all h for each (y, a), i.e. |Y|·U work ≈ M² on full lists;
  a per-candidate cost charged to Z although the candidate can fail (candidates ≫ Z); a grouping by types whose
  number of types is not ≤ M^(1−something) for all lists allowed (holes, one short list).
- A use of density stronger than M ≥ B^(19/20) (e.g. both lists dense, or the list X dense in each residue class).

## Small exact cases to test

- Bases 7 … 20 (L = 2 … 4, s = 1 … 2; o, w small: w ≥ 1 needs s ≥ 2 (w ≤ s/2) or s ≥ 3 (w ≤ s/3), so the table's
  rows are VACUOUS (w = 0 only) for b < 22 (s/2 ≥ 1 needs s ≥ 2, i.e. L ≥ 4, b ≥ 17; s/3 ≥ 1 needs L ≥ 6, b ≥ 27).
  Test the method itself at any (o, w) with o + w ≤ s, also beyond the table, at bases up to ~20, and the table
  rows where they are non-vacuous (b ≥ 17 for row 1).
- Full lists (X all (L−s)-digit x, Y all y < B), random dense subsets, very sparse lists (M just above or below
  B^(19/20)), one short list, lists that are the real search's surviving prefix/suffix lists (x from the top tree,
  y from the bottom tree: the y whose low s digits of y², y³ are distinct, the x whose common tops are distinct).
- Degenerate: w = 0 (window empty), o + w = s, e = 0 and e = 1, x at the bottom of its range, y = 0.

## Where I expect a proof of this shape to be weakest

1. The cost accounting: candidate pairs that survive a coarse filter (window value class) but fail the exact test
   are not output and cannot be charged to Z; the proof must bound them by M^(2−δ).
2. The affine step (§1 title, "make the cube affine without losing carries"): reading ⌊n³/C⌋ mod Q from
   (n₀³ + c·h) mod m is exact (no carry loss) only because the window is read from n³ mod m with m = CQ; check
   that m | (Bd)² really kills the h² and h³ terms: (a + dh)B + y = n₀ + Bdh, n³ = n₀³ + 3n₀²Bdh + 3n₀(Bdh)² + (Bdh)³.
   Needs m | (Bd)², i.e. L+o+w ≤ 2s + 2·log_b d, d = b^⌈(e+o+w)/2⌉: 2s + e + o + w ≤ 2s + 2⌈(e+o+w)/2⌉. OK.
3. The density hypothesis: the saving presumably comes from grouping many x (or y) with the same (a, type) and
   handling the h-progression with cost sublinear in N; with few elements per group the grouping saves nothing, so
   density is needed. Whether B^(19/20) is enough with "holes anywhere / one very short list" (M is the MAX, so the
   other list can be of size 1: then |X||Y| ≤ M and the trivial algorithm already costs M; fine).
4. Real lists at base 64: L = 13, s = 6, e = 1, B = 64^6 ≈ 6.9·10^10, B^(19/20) ≈ 2.2·10^10. Real lists are far
   smaller after tree pruning (to be read from EXPERIMENTS.md BX.2, BX.3, CEIL.1): if the real lists are below
   B^(19/20) the theorem does not apply to them at all.
