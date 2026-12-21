# PR 158, referee B: the claims before reading the proof

Definitions. b ≥ 2, k ≥ 1. T_k(b) = #{r ∈ [0, b^k) : the 2k values d_0(r²),…,d_{k−1}(r²), d_0(r³),…,d_{k−1}(r³)
are pairwise distinct}, d_i = i-th base-b digit (zero padded). F_j(u) = ∏_{1≤i<j} (1 − (2i − u)/b). L = ⌊(b+3)/5⌋.

(1) (Lean, not my part beyond reading.) Prime b ≥ 3, 1 ≤ k ≤ b/2: T_1 = b − 2, T_k ≤ (b − 2)∏_{1≤i<k}(b − 2i).

(2) For every prime power b = p^a (p prime, a ≥ 1) and every 1 ≤ k ≤ b/2:
    T_k(b) ≤ (b − p^⌊a/2⌋ − 1) · ∏_{1≤i<k} (b − 2i);  with equality at k = 1 ("first factor exact").
    Sub-claim: with G_k(v) = nodes at depth k with v_p(r) = v and C_k(v) their children,
    C_k(v) ≤ (b − 2k)·G_k(v) for every v ("ratio bound after grouping"), although single nodes can exceed b − 2k.

(3) For every b ≥ 2, uniformly in 1 ≤ k ≤ L: T_k ≤ b^k((1−π)F_k(0) + πF_k(1) + O(F_k(0)/b)), π = 0 (b odd), 1/2
    (b even), the O-constant absolute (it must not depend on b or k); hence T_L ≤ b^L·exp(−c·b + O(1)),
    c = (0.4 + 0.6 ln 0.6)/2.

What would refute them. (2): one prime power b, one k ≤ b/2 with T_k above the product; or T_1 ≠ b − p^⌊a/2⌋ − 1;
the sub-claim: one (b, k, v) with C_k(v) > (b − 2k)G_k(v). (3): a family of bases where T_k/(b^k·main) − 1 is not
O(1/b) at k ≈ L (for instance a ratio that stays a fixed constant above 1 or grows with k/b), or where an odd
composite b behaves like F_k(1) rather than F_k(0) (non-unit r_0 with a non-injective square-digit map).

My own derivation of the first factor: r is counted at k = 1 iff r²(r − 1) ≢ 0 (mod b). For b = p^a, the zeros are
r ≡ 1 and v_p(r) ≥ ⌈a/2⌉, i.e. 1 + p^⌊a/2⌋ residues (disjoint): T_1 = b − 1 − p^⌊a/2⌋. In general by CRT
T_1 = b − ∏_{p^a ∥ b}(1 + p^⌊a/2⌋). So "exact" is plausible; tested below.

Mechanism. For a node r (mod b^i) and t ∈ Z/b, the child r + t·b^i has new square digit (d_i(r²) + 2r_0 t) mod b and
new cube digit (d_i(r³) + 3r_0² t) mod b (r_0 = r mod b). Only r_0, the two current digits and the used set U
(|U| = 2i) matter. For a node at depth ≥ 1, r_0 ∉ {0, 1} and r_0²(r_0 − 1) ≢ 0, so v_p(r) = v_p(r_0) < ⌈a/2⌉.
When gcd(2r_0, b) = g > 1 the square map is g-to-1 onto a coset of gZ/b, so a single node may have up to
b − 2i + (something) children: the per-node step fails; any proof must show that the cosets hit across a
group are on average no emptier of U than a random coset. That is exactly where I expect the weakness: the
coset of the new square digit is a function of lower digits (d_i(r²) mod g is forced by r mod b^i through the
p-adic structure), and U contains earlier square digits in correlated cosets, so the average over a group need not
equal the average over all cosets.

Small exact tests. T_k for every b in 4..~40 at every depth reachable in minutes, 49, 64, 81 as far as feasible;
per (b, k, gcd(r_0, b)) the node count and child count (grouped ratios); single nodes b = 10, r = 82 (children
8 > 6 at depth 2) and b = 16, r = 6 (16 > 14 at depth 1) followed through the grouping; the ratio
T_k/(b^k·((1−π)F_k(0)+πF_k(1))) at every depth, and its behaviour in b at k = L and fixed k/b.

Weakest point expected. (2): the grouped ratio for v ≥ 1 at p = 2 (π = 1/2 says even nodes behave as if one
letter fewer is used: F_k(1), which would give MORE than b − 2k children per even node on average, so the grouped
step for v ≥ 1 can only hold if it is compensated elsewhere: watch the even group at b = 2^a). (3): "O(F_k(0)/b)
uniformly in k ≤ L": a per-level relative error O(1/b) compounds over L ≈ b/5 levels into a constant factor, so
a stated additive error of relative size 1/b needs a per-level error O(1/b²) or an exact identity; and the
passage to exp(−cb + O(1)) needs only a constant factor, so the conclusion may survive while the error term is
misstated.
