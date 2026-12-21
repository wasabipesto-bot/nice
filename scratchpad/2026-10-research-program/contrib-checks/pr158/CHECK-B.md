# PR 158 (`contrib/lumen/tail-tree/`, issue 156, P1): referee B

## Verdict

- **Prime-power bound (claim 2): PROVED AS STATED.** For every prime power b = p^a and 1 ≤ k ≤ b/2,
  T_k ≤ (b − p^⌊a/2⌋ − 1)·∏_{1≤i<k}(b − 2i), with equality at k = 1. The grouped form holds as well: within
  each valuation class v = v_p(r) the depth-(i+1) count is at most (b − 2i) times the depth-i count.
- **Every-base bound (claim 3): PROVED AS STATED.** Uniformly for 1 ≤ k ≤ L:
  T_k ≤ b^k((1−π)F_k(0) + πF_k(1) + O(F_k(0)/b)), with an absolute O-constant. Hence
  T_L ≤ b^L·exp(−c·b + O(1)). The constant is not given. Measured, it is large (about 90 near b = 100; see §3).
- **Lean (claim 1):** read only, Lean not compiled. The scan is clean (the only hits are four `#print axioms`
  lines). The statements are referee A's subject.

The record may say this: for every prime power b = p^a and 1 ≤ k ≤ b/2,
T_k(b) ≤ (b − p^⌊a/2⌋ − 1)∏_{1≤i<k}(b − 2i), and T_1 = b − p^⌊a/2⌋ − 1. For every b ≥ 2 and 1 ≤ k ≤ L,
T_k ≤ b^k·E[F_k(σ)/F_t(σ)] (the finite valuation sum (3)), which is at most
b^k((1−π)F_k(0) + πF_k(1)) + C·b^(k−1)F_k(0) with an absolute C that is not computed. So T_L ≤ b^L e^(−cb+O(1)),
with c = (0.4 + 0.6 ln 0.6)/2. Both statements are proved in writing, checked by one referee here, and agree with
the exact counts below.

## 1. My own derivation (written in `B/FIRST.md` before I read the proof, then completed)

Notation: a node is a residue r mod b^i whose 2i low digits are distinct; r₀ = r mod b. The child r + t·bⁱ has new
square digit (d_i(r²) + 2r₀t) mod b and new cube digit (d_i(r³) + 3r₀²t) mod b.

**First factor.** A residue survives at depth 1 iff r²(r − 1) ≢ 0 (mod b). For b = p^a the failures are r ≡ 1 and
v_p(r) ≥ ⌈a/2⌉. These are disjoint and number 1 + p^⌊a/2⌋. In general, by CRT,
T_1 = b − ∏_{p^a∥b}(1 + p^⌊a/2⌋). **It is exact:** the formula holds at every base counted (4–40, 49, 64, 81 and 16
prime powers up to 1024). The PP bound is therefore an equality at k = 1. Every surviving residue has
v_p(r) = v_p(r₀) < a/2, so the valuation class is fixed at depth 1.

**Coset lemma (the contribution's §2, re-derived).** Fix the valuations v_p. Put D = ∏p^(v_p+δ_p) (δ_2 = 1) and take
i with e_p·i ≥ 2v_p + 2δ_p + 1 for every p | b. Then J = bⁱ/D and H = bⁱ/D² are integers, H is divisible by every
prime of b, and c₀ = 2r/D is a unit mod b. The identity (r + Ju)² = r² + bⁱ(c₀u + Hu²) holds. So the low i square
digits are constant on the coset r + JZ, and the new square digit is a bijection of u mod b, because
(u − w)(c₀ + H(u + w)) is a unit times u − w. In the cube, the J² and J³ terms are multiples of bⁱ, and
v_p(3r²J) ≥ e_p·i + v_p − δ_p. So the low i cube digits are constant, except the top one when b is even and r is odd
(σ = 1). Then Pr(E_{i+1} | class) ≤ (1 − (2i − σ)/b)·Pr(E_i | class), and (3) follows. I checked every step,
including the fullness of the coset: ord_p(J) > v_p, so r mod J fixes the class, and b | b^k/J because i < k.
Exact test: `B/coset.py` checks the lemma (constant old digits, every new square digit hit equally often) on
**75,968 cosets** at b = 4, 6, 8, 9, 10, 12, 16, 18, 20, 24, 25, 27, 36, 48, 64, for every depth i with b^(i+1) ≤ 3·10⁵.
**0 failures.**

**Prime powers.**
- Odd p: 2v < a gives a·i ≥ 2v + 1 for every i ≥ 1, so the lemma applies from depth 1 with σ = 0, and the class-wise
  ratio bound follows at every transition. In node terms, the p^v parents with the same r mod J have identical digit
  strings, and together they have at most p^v(b − 2i) children.
- p = 2, odd r: 3r₀² is a unit, so the cube digit is a bijection of t. This gives at most b − 2i children per node,
  with no grouping needed.
- p = 2, v ≥ 1: the lemma applies from i = 2 (2a ≥ 2v + 3). At i = 1 the only class needing attention is
  h = a − 2v ∈ {1, 2}. Write n = 2^v u. The two old labels are 2^(2v) and 0 (8 when a = 4, v = 1). The next square
  label is (u² − 1)/2^h mod b, uniform on the multiples of 2^(3−h), because odd squares mod 2^m (m ≥ 3) cover the
  class 1 mod 8 four times each. Both old labels are multiples of 2^(3−h) because a ≥ 3. So the factor is
  1 − 2^(4−h)/b ≤ 1 − 2/b.

I checked each line, including 2a − v ≥ a + h and the exception at a = 4. Summing over the classes gives
T_k ≤ T_1∏(b − 2i).

**Every base (§4).**
- E[F_k(σ)] = (1−π)F_k(0) + πF_k(1), exactly.
- The remainder is at most F_k(1)·E[1/F_t(0) − 1].
- log(F_k(1)/F_k(0)) ≤ Σ1/(b − 2i) = O(1) for k ≤ L.
- Pr(t > j) ≤ Σ_{p|b} p^(−⌈(je_p − 2δ_p)/2⌉) ≤ C·2^(−j/2). For j ≥ 4 the sum over all integers n ≥ 2 gives the
  constant 2 + 4(π²/6 − 1). For j ≤ 3 the bound 1 is used; that matters, because Σ_{p|b}p^(−1/2) is unbounded in b.
- −log(1 − 2x) ≤ 5 log(5/3)·x on [0, 1/5] (the chord; i ≤ L − 1 < b/5), so 1/F_t(0) ≤ e^(λt) with
  λ = log(5/3)/2 < log(2)/2.

Hence E[t²e^(λt)] is bounded and E[1/F_t(0) − 1] = O(1/b). The decay margin is narrow: 0.3466 − 0.2554 per level.
**The error term is as stated: an absolute constant times F_k(0)/b, uniform in 1 ≤ k ≤ L.** My worry in FIRST.md
was per-level error compounding over L levels. It does not arise, because (2) is an exact product per level and the
only loss is the start depth t.

The passage to exp(−cb + O(1)) is right: ∫₀^{1/5} log(1 − 2x)dx = −c, the integrand's derivative is bounded, and
L/b = 1/5 + O(1/b). The listing-time claim and the "O(k)·max(F_k(1), 2^(−k/2))" remark (log-convexity of
2^(−j/2)/F_j(1)) were read and look right, but they are referee A's subject.

## 2. Exact counts (own code: `B/tk.c`, `B/tk2.c`; run on the M4 in `~/claude/contrib-check-pr158-b/`)

**Method.** Depth-first search of the digit tree with the leaf level counted, not descended. Per depth and per
class g = gcd(r₀, b) (for b = p^a this is p^v), the program records nodes, children, the largest number of
children and the number of nodes over b − 2k.
- Validated against brute-force enumeration from the definition for every b^k ≤ 2·10⁷.
- tk2 agrees with tk at b = 16, 27, 49, 81 (k ≤ 4).
- At b = 32 the totals to k = 7 and the per-valuation split to k = 6 equal the contribution's table.
- Checker: `B/post.py` (exact fractions). Outputs: `B/post_out.txt`, `B/post2_out.txt`; raw data in `B/out/`, `B/out2/`.

**Ranges.**
- **Full depth** (every k up to the first k with 2k > b or T_k = 0): b = 4–25.
- **Depth reached for the larger bases:** 26–27 to k = 9; 28–31 to k = 8; 32–40 to k = 7; 49 to 6; 64 to 6;
  81 to 5.
- **Large prime powers:** 121, 125, 128, 169, 243, 256 to k = 4, and 289, 343, 361, 512, 529, 625, 729, 841, 961,
  1024 to k = 3.

**Violations: none.**
- The PP bound is never exceeded.
- The class-wise ratio bound for prime powers is never exceeded: 161 class rows at b ≤ 81 plus the large set.
- The valuation sum (3), computed exactly per (b, k) for every k ≤ b/2 counted, is never exceeded.
- T_1 equals the formula at every base.
- TB.1's observation (b − 2)∏(b − 2i) also held at every composite counted.

**Where the PP bound is tight.** It is an equality at k = 1 only. At k ≥ 2 the largest ratio T_k/bound is at k = 2
and rises towards 1 with b: 0.844 (19), 0.958 (81), 0.9749 (121), 0.9883 (243), 0.9958 (625), 0.99711 (1024). At
k = 3, b = 1024 it is 0.99224. The bound is sharp to first order and never crossed.

**Grouped ratios** (children/(nodes·(b − 2k)) per class at each transition).
- Prime powers: the largest at b ≤ 81 is 0.9677 (b = 64, k = 1, v = 2). In the large set the largest is 0.99862
  (b = 729, k = 1, g = 9), with 0.99804 (512, g = 8) and 0.99737 (1024, g = 2). All are ≤ 1.
- Single prime-power nodes over the per-node limit are common: 41 class rows contain such nodes, 89,773,622 nodes in
  all. The extreme is b = 27, depth 8, v = 1: a node with all 27 children against a limit of 11, while its class
  ratio is 0.370.
- For composite non-prime-power b, grouping by gcd(r₀, b) alone does NOT give the ratio bound: 17 classes exceed it,
  all at k = 1. Examples: b = 12, g = 3 and g = 4, one node with 12 children each against 10; b = 15, g = 5; b = 20,
  g = 5. The contribution makes no such claim: for those bases (3) gives up the levels below t.

**The two failing nodes, followed through.**
- **b = 16, r = 6, depth 1:** 16 children against 14. Its square map hits only {2, 6, 10, 14}, which misses the used
  {4, 8}. Its class (v = 1: r₀ ∈ {2, 6, 10, 14}) is one coset of the special first transition. The four nodes have
  0, 8, 8, 16 children, total 32. The proof's bound is (1 − 4/16)·64 = 48, and the per-node limit is 4·14 = 56.
- **b = 10, r = 82, depth 2:** 8 children against 6. The node r = 82 has used labels {4, 2 | 8, 6}, and its children
  take square digits in {1, 3, 5, 7}. b = 10 is not a prime power. In (3) this class has v_2 = 1, v_5 = 0, so
  t = min(k, 5): no per-level saving is claimed for it below depth 5. Its gcd class at depth 2 (14 nodes) has
  56 children ≤ 84.

**Every-base main term (k ≤ L, 183 rows).**
- T_k ≤ b^k((1−π)F_k(0) + πF_k(1)) in every row: max T/M = 0.946 (b = 37, k = 1). So b(T_k − M)/(b^k F_k(0)) is
  negative in every row computed (max −2.0, at b = 5 and 37, k = 1).
- The bound's own excess W = b(B3 − M)/(b^k F_k(0)) reaches 37.6 (b = 34, k = 7).
- `B/errconst.py` (floats, checked against the exact column at b = 10, 12, 15, 16, 21, 24) computes
  S(b) = b·E[1/F_t(0) − 1] and W at k = L:
  - for every b ≤ 3000 and a grid to 40,000: the maximum is **S = 88.9 at b = 102**. The largest values are all
    b ≡ 2 (mod 4) near 100, where the 2-adic cost is largest (t ≥ 3 for every odd n, t = 2v + 3 for even n).
  - at b = 30030 and 510510: S ≈ 30.7. At 2²⁰ and 3¹²: below 0.01.

  So the O-term is bounded, as proved. Near b = 100, however, it is about as large as the main term: (3) is not
  close to the main term at moderate bases.

## 3. Gaps, slips, remarks (none changes a verdict)

1. **The error constant is not explicit** (§4 "for an absolute C"). Measured, sup_b S(b) ≈ 89, attained near
   b = 102 (computed for b ≤ 3000, a grid of b to 40,000, and 7 large bases). The constant implied by the written
   chain (union bound, the factor 2 for p = 2, the chord bound, e^λ/√2 ≈ 0.913 per level) is much larger. A reader
   needs the constant for any finite-b use.
2. The "ratio bound after grouping by valuation" holds for prime powers only. For other composites the gcd classes
   fail it at k = 1 (§2). The notes place the sentence under prime powers, which is correct. The record must not
   generalise it.
3. §2 "u uniform mod b^k/J, in particular uniform mod b" needs i < k. This is stated (t ≤ i < k) but used silently.
   §4's j ≤ 3 case needs the trivial bound Pr ≤ 1, which "smaller j cost a constant" covers.

## 4. Not checked

- The Lean file is not compiled, and its statements are not set against Dan's definitions (referee A's subject).
- The listing-time accounting was read only.
- Depth k = L is reached in the counts at b ≤ 36. It is not reached at b = 37–40 (L = 8, depth 7 reached), nor at
  49, 64, 81 (L = 10, 13, 16).
- The contributed `check.py`, `count.cpp` and `reproduce.sh` were read, not run.

## 5. Process and rule breaches

- No contributed code was run or copied.
- Computation ran on the M4, one process at a time, `nice -n 19`, in `~/claude/contrib-check-pr158-b/`.
  - The first and second count passes ran 17:53–18:21 UTC.
  - I stopped the second pass by its recorded PIDs (driver 16456, child 18320) to run the large prime powers
    (18:22–18:23 UTC).
  - The third pass ran 18:22–18:35 UTC.
  - Nothing is left running there (checked 18:35:11 UTC).
- On ivory: short `nice -n 19 ionice -c3`, `ulimit -v 1500000` checks only (post.py, coset.py, nodes.py, errconst.py).
- **Breach:** one errconst.py call (`timeout 280`) exceeded the tool's 120 s limit. The harness moved it to the
  background, and the harness itself wrote an (empty) output file under `/tmp/claude-1000/…/tasks/` on ivory. My
  program's output went to `B/errconst_out.txt`, and it finished within its own 280 s limit.
- No foreground or background wait loops ran on ivory. The waits were remote loops on the M4 inside foreground ssh
  calls.
- Nothing is running on ivory.
