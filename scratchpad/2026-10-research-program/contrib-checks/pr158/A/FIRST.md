# PR 158 (`tail-tree`), referee A: first notes

(Process note: written after a first pass through `NOTES.md` and `Tree.lean`, not strictly before reading the proof:
I read the contribution in full to locate the statements. The plan below is nevertheless fixed before any checking.)

## Statements, with every quantifier

T_k(b) = #{r ∈ [0, b^k) : the 2k values dig_i(r²), dig_i(r³), 0 ≤ i < k, are pairwise distinct} (zero-padded low digits).
F_j(u) = ∏_{1≤i<j}(1 − (2i − u)/b). L = ⌊(b + 3)/5⌋.

1. (Lean) For every prime b ≥ 3 and every k ≥ 1: T_k ≤ (b − 2)·∏_{0≤j<k−1}(b ∸ 2(j + 1)) (truncated subtraction);
   T_1 = b − 2; #{n ∈ I b : Nice b n} ≤ (b − 2)·∏_{0≤j<L−1}(b ∸ 2(j + 1)); for every b ≥ 2, n ∈ I b ∧ Nice b n ⇒
   n < b^L and n counted by T_L.
2. (Writing) For every prime power b = p^a (a ≥ 1) and 1 ≤ k ≤ b/2: T_k ≤ (b − p^⌊a/2⌋ − 1)·∏_{1≤i<k}(b − 2i);
   T_1 = b − p^⌊a/2⌋ − 1; for every valuation class v of the root and every i ≥ 1: T_{i+1}^{(v)} ≤ (b − 2i)·T_i^{(v)}.
3. (Writing) For every b ≥ 2 and 1 ≤ k ≤ b/2: T_k/b^k ≤ E[F_k(σ)/F_t(σ)] (valuation sum (3)); for 1 ≤ k ≤ L,
   T_k ≤ b^k((1 − π)F_k(0) + πF_k(1) + O(F_k(0)/b)) with an absolute O; T_L ≤ b^L·e^(−cb + O(1)),
   c = (0.4 + 0.6 ln 0.6)/2; a listing algorithm in time b^L·e^(−cb + O(log b)).

## What would refute them

- One base/depth with T_k above the stated product (prime power) or above the valuation sum (any base).
- A prime-power valuation class and a transition i with T_{i+1}^{(v)} > (b − 2i)T_i^{(v)}.
- T_1 ≠ b − p^⌊a/2⌋ − 1 at some prime power.
- A Lean statement that is not P1 (wrong definition of the counted set, product index shift, truncated subtraction
  biting inside P1's range, a hypothesis that makes it vacuous).

## Small exact cases

- Exact trees with per-class counts at b = 4, 8, 9, 16, 25, 27, 32, 49, 64, 81, 121, 125, 128 (depth as reachable);
  b = 16, r = 6 and b = 10, r = 82 followed through the grouping.
- The valuation sum (3) per class (Pr(E_k | class) ≤ F_k(σ)/F_t(σ)) at every b from 2 to ~40, small k.
- Odd squares mod 2^m uniform on 1 mod 8, four roots each (m = 3..20).
- The special first transition at b = 2^a, h = a − 2v ∈ {1, 2}: exact conditional probability vs 1 − 2^(4−h)/b.
- Constants: c to 30 digits with rigorous bounds; the absolute C of (4); the O(1/b) and O(1) constants made explicit.

## Expected weak points

- Composite bases: the claim that n mod J fixes the valuations and that the cube digits are fixed on the coset
  (the p = 2, n odd one-bit loss); whether E_i is constant on cosets; the cap v_p = k e_p.
- (4) for small j and many prime factors (Σ_p p^(−1/2) is unbounded: must be capped by 1).
- Uniformity in k of the O(F_k(0)/b) term; the passage F_k(1)/F_k(0) = O(1) only for k ≤ L.
- The first transition at b = 2^a for even roots (h = 1, 2).
