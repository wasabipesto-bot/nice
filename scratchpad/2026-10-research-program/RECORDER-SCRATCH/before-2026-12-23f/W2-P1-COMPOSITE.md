# P1C: the tree bound for composite bases (wave 2, assignment P1C)

Repairs of the referee's report (`W2/REFEREE-P1C.md`) applied, Wed Dec 23 03:37:22 PM UTC 2026.

*One agent of this program, working alone. Started 2026-12-23 15:00 UTC; times from `date -u`. Folder `W2/p1c/`; M4
directory `~/claude/w2-p1c/`.*

## 0. Verdict in five lines

1. The first factor for a general base is derived and **proved here**: T_1(b) = b − ∏_{p^a ∥ b}(p^⌊a/2⌋ + 1) (§2). It
   is b − 2 for primes and b − p^⌊a/2⌋ − 1 for prime powers (TB.1, TB.2), and smaller for every other base.
2. The exact statement that the counts support is the per-level inequality **T_{i+1}(b) ≤ (b − 2i)·T_i(b) for every
   b ≥ 3 and every i ≥ 1**, hence T_k(b) ≤ T_1(b)·∏_{1≤i<k}(b − 2i) (Conjecture T, §3). **Verified by computation** at
   every base 3 ≤ b ≤ 120 to depth 3 or 4 and at the 36 composite non-prime-power bases 6 ≤ b ≤ 63 to depth 5 to 10
   (table in §3), and by the referee at i = 1 for every b ≤ 1450 and at i = 2 for every b ≤ 200 (`W2/p1c-ref/t2_all.txt`,
   `k3_ratios.txt`); it never failed. The ratio T_{i+1}/((b − 2i)T_i) at i = 1 tends to 1 as b grows (0.99817 at
   b = 1450, the referee's figure); the scale-free margin b·(1 − ratio) is smallest at b = 78 (1.774, his figure).
3. **Not proved.** The obstacle is exact (§4): for every composite b that is not a prime power there are surviving
   nodes, already at depth 1, whose square and cube digits both move in proper cosets (zero divisors 2r₀ and 3r₀²);
   they can have all b children, and the inequality then fails on whole classes (b = 12, class r₀ ≡ 3; b = 42, class
   gcd(r₀, 42) = 7 at depth 2), so (**my judgement**, not proved) no proof that works class by class can give the exact product — what is verified is
   that the class-wise inequality fails for gcd-classes and for the valuation classes v of §5 (§4); the slack must come
   from the cube condition on the other classes, which no per-node argument supplies.
4. **Proved here instead (§5, Theorem 5):** T_k(b) ≤ U_k(b), an explicit finite valuation sum (a sharpened form of the
   contributor's inequality (3) of TB.2), and from it (Corollary 6), for every b ≥ 7 and 2 ≤ k ≤ L = ⌊(b + 3)/5⌋,
   **T_k(b) ≤ 2.55·T_1(b)·∏_{1≤i<k}(b − 2i)**, with 2.55 replaced by 1.2910·(1 + 180/b) ≤ 1.871 for b ≥ 400; hence
   **#{nice n} ≤ T_L(b) ≤ b^L·e^(−c·b + 1.55)** for every b ≥ 7 (e^(−cb + 1.25) for b ≥ 400), c = ½(0.4 + 0.6 ln 0.6) =
   0.0467523…: the every-base bound of P1 with an explicit constant.
5. The 2.55 is attained by the method at b = 42, k = 9 (2.540); the method's constant falls to 1.32 at 251 ≤ b ≤ 400
   and tends to at most √(5/3) = 1.291; in every count made the constant 1 suffices (Conjecture T).

## 1. The statement worked on

Quoted from the record (`AGENDA/CHECK-B.md` §1.1, `PUBLIC/OPEN.md` item P1): for b ≥ 2 and k ≥ 1, a residue r mod bᵏ;
"the low k digits of r²" are the base-b digits at positions 0..k − 1 of r² mod bᵏ, zero-padded, likewise r³;
**T_k(b) = #{r mod bᵏ : these 2k digits are pairwise distinct}**. L = ⌊(b + 3)/5⌋ (`rootLen`). E_i(n) denotes "the
2i low digits (i of n², i of n³) are pairwise distinct"; it depends on n mod bⁱ, and #{n mod bᵏ : E_i} = b^(k−i)·T_i.
Write b = ∏_{p|b} p^(a_p), δ_p = 1 if p = 2 and 0 otherwise, F_k = ∏_{1≤i<k}(1 − 2i/b).

P1 as posed: the exact product bound (b − 2)·∏_{1≤i<k}(b − 2i) for composite b that are not prime powers ("it held in
every count made"), and an explicit constant in the every-base bound T_L ≤ b^L e^(−cb + O(1)) (TB.2).

Nearest earlier items: TB.1 (`AGENDA/CHECK-B.md`; the digit recursion §1.2 (a), the per-node step and its failure at
b = 10, 12, 16 in §3); TB.2 (`../../niceness-conjectures/contrib/lumen/tail-tree/NOTES.md` §2–§4, checks
`contrib-checks/pr158/`): the grouping of residues mod J = bⁱ/D, inequality (3), and the asymptotic every-base bound
with an unstated O(1). Lemma 3 below is TB.2's grouping step, re-proved; Lemma 4, the choice between square and cube,
the start at Pr(E_1), Theorem 5's explicit form and Corollary 6's constant are new here.

## 2. The first factor (proved here)

**Proposition 2.** For every b ≥ 2, T_1(b) = b − s_b with s_b = ∏_{p^a ∥ b}(p^⌊a/2⌋ + 1).

*Proof.* r mod b dies at depth 1 iff r² ≡ r³ (mod b) iff b | r²(r − 1). By the Chinese remainder theorem the number of
such r is ∏_p N_p with N_p = #{x mod p^a : p^a | x²(x − 1)}. Since x and x − 1 are not both divisible by p,
p^a | x²(x − 1) iff p^a | x − 1 or p^a | x², i.e. x ≡ 1 (mod p^a) or p^⌈a/2⌉ | x; these are disjoint and number
1 + p^(a − ⌈a/2⌉) = 1 + p^⌊a/2⌋. ∎

Values: b prime: b − 2; p^a: b − p^⌊a/2⌋ − 1 (TB.2's factor); b squarefree with ω prime factors: b − 2^ω; b = 10, 12,
30, 60: 6, 6, 22, 48. **Verified by computation**: equal to the counted T_1 at every b ≤ 120 (`table.py`, no
mismatch). s_b = 2 iff b is prime, so **T_1(b) = b − 2 iff b is prime**, and T_1(b) < b − 2 for every other
b ≥ 3: for those bases the bound of Conjecture T below is strictly stronger than P1's (b − 2)·∏.

Also used below: s_b/b = ∏ f(p^a), f(p^a) = (p^⌊a/2⌋ + 1)/p^a, with f(2) = 1, f(4) = 3/4, f(3) = 2/3 and f(q) ≤ 1/2 for
every other prime power q; so s_b/b ≤ 1/2, i.e. **b/T_1 ≤ 2, for every b ≥ 7** (the bases built from 2, 3, 4 alone are
2, 3, 4, 6, 12, and s_12/12 = 1/2).

## 3. The exact conjecture and the counts

**Conjecture T.** For every b ≥ 3 and every i ≥ 1 with 2i < b: T_{i+1}(b) ≤ (b − 2i)·T_i(b). Consequently, for
1 ≤ k ≤ ⌊b/2⌋, T_k(b) ≤ T_1(b)·∏_{1≤i<k}(b − 2i) = (b − s_b)·∏_{1≤i<k}(b − 2i).

It is a theorem for primes (TB.1: per node) and for prime powers (TB.2: per valuation class, "the ratio bound holds at
every transition after grouping by the valuation of r"; checked twice, not re-checked here). It is my judgement that
the per-level form, not only the product, is the right statement: it is what both proofs give, and it is what the
counts show with margin at every level (the margin is smallest at i = 1: b·(1 − ratio) ≥ 1.774, minimum at b = 78, over every b ≤ 1450 — the referee's figure,
`W2/REFEREE-P1C.md` D6; primes give about 3).

**Verified by computation.** Programs: `W2/p1c/ptree.c` (depth-first tree, my own; children by the linear digit
formula of CHECK-B §1.2 (a); in check mode every child's two digits and the unchanged low digits are recomputed by full
128-bit arithmetic and compared), (`W2/p1c/t23.c`, a direct enumeration of n mod b² with full arithmetic, was
written for a wider check at i = 1 and not run: see §7). Agreement with the record first: ptree reproduces T_k at b = 7, 11, 13, 17 to full depth and 19, 23
to k = 5 in check mode (`out_primes.txt` of check-B), and at b = 10, 30, 32 the composite counts of
`check-B/out_composite.txt` (32 to k = 7). Runs on the M4 (`run1.sh`, `run2.sh`; outputs `out1.txt`,
`out2.txt`; tables `counts1.txt`, `counts2.txt`, `table.txt` by `table.py`). Check mode
(no mismatch) at every composite non-prime-power b ≤ 63 to k = 4, b ≤ 12 to full depth.

Composite bases that are not prime powers, every one from 6 to 84 that was counted (b ≤ 63 deep; 65–84 to k = 4 or 3);
B_k = T_1·∏_{1≤i<k}(b − 2i); "max ratio" = max over the counted i of T_{i+1}/((b − 2i)T_i), at i = 1 unless noted:

| b | T_1 | deepest k | T_k there | max_k T_k/B_k | max ratio |
|---|---|---|---|---|---|
| 6 | 2 | 3 (full) | 1 | 0.500 | 0.500 |
| 10 | 6 | 5 (full) | 22 | 0.750 | 0.750 |
| 12 | 6 | 6 (full) | 42 | 0.750 | 0.750 |
| 14 | 10 | 7 (full) | 675 | 0.808 | 0.808 |
| 15 | 11 | 7 (full) | 4,906 | 0.769 | 0.769 |
| 18 | 10 | 9 (full) | 17,869 | 0.781 | 0.781 |
| 20 | 14 | 10 (full) | 191,957 | 0.909 | 0.909 |
| 21 | 17 | 8 | 9,796,123 | 0.898 | 0.898 |
| 22 | 18 | 8 | 23,473,281 | 0.839 | 0.839 |
| 24 | 18 | 8 | 97,571,570 | 0.831 | 0.831 |
| 26 | 22 | 7 | 94,382,112 | 0.903 | 0.903 |
| 28 | 22 | 7 | 214,793,445 | 0.913 | 0.913 |
| 30 | 22 | 7 | 453,231,878 | 0.940 | 0.940 |
| 33 | 29 | 7 | 1,517,818,473 | 0.904 | 0.904 |
| 34 | 30 | 7 | 2,131,601,229 | 0.927 | 0.927 |
| 35 | 31 | 7 | 2,895,196,324 | 0.927 | 0.927 |
| 36 | 24 | 7 | 2,816,243,359 | 0.893 | 0.893 |
| 38 | 34 | 6 | 396,817,197 | 0.922 | 0.922 |
| 39 | 35 | 6 | 479,025,063 | 0.902 | 0.902 |
| 40 | 34 | 6 | 546,122,371 | 0.895 | 0.895 |
| 42 | 34 | 6 | 796,848,802 | 0.919 | 0.919 |
| 44 | 38 | 6 | 1,200,509,854 | 0.914 | 0.914 |
| 45 | 37 | 6 | 1,384,866,818 | 0.926 | 0.926 |
| 46 | 42 | 6 | 1,834,570,901 | 0.933 | 0.933 |
| 48 | 38 | 6 | 2,095,234,682 | 0.894 | 0.894 (i = 2) |
| 50 | 38 | 6 | 2,889,754,562 | 0.940 | 0.940 |
| 51 | 47 | 5 | 127,218,468 | 0.946 | 0.946 |
| 52 | 46 | 5 | 137,635,800 | 0.952 | 0.952 |
| 54 | 46 | 5 | 162,165,781 | 0.931 | 0.931 |
| 55 | 51 | 5 | 202,211,980 | 0.957 | 0.957 |
| 56 | 50 | 5 | 207,655,111 | 0.928 | 0.928 |
| 57 | 53 | 5 | 246,346,385 | 0.947 | 0.947 |
| 58 | 54 | 5 | 274,855,134 | 0.953 | 0.953 |
| 60 | 48 | 5 | 290,568,422 | 0.970 | 0.970 |
| 62 | 58 | 5 | 405,194,843 | 0.952 | 0.952 |
| 63 | 55 | 5 | 406,276,804 | 0.934 | 0.934 |
| 65–84 (15 bases) | | 4 (3 for 82, 84) | | ≤ 0.978 | ≤ 0.978 (84) |

(Full depth = ⌊b/2⌋, where T is 0 beyond; "deepest k" is the deepest k ≤ b/2 counted.) In every row T_k/B_k is largest
at k = 2 and then falls; T_k/B_k ≤ 1 everywhere, so a fortiori T_k ≤ (b − 2)·∏ (P1's form) everywhere. Over all bases
3 ≤ b ≤ 120 (primes and prime powers included, depth 4 for b ≤ 80, 3 above): no T_{i+1} > (b − 2i)T_i; largest ratio
0.9782 (b = 84, i = 1) for b ≤ 120 (the ratio at i = 1 tends to 1 as b grows: 0.99817 at b = 1450, referee's
count; no ratio ≥ 1 at i = 1 for b ≤ 1450 nor at i = 2 for b ≤ 200, his `W2/p1c-ref/t2_all.txt`, `k3_ratios.txt`); at primes the ratio at i = 1 is close to the model (b − 3)/b (b = 101: 0.9706 against 0.9703).

## 4. Where the per-level step fails, exactly (the obstacle)

**The mechanism (proved here; it is CHECK-B §1.2 (a) read prime by prime).** Let r be a node at depth i ≥ 1, r₀ = r mod
b, U its 2i letters. Its children r + t·bⁱ (t mod b) have new letters d₂(t) = c + 2r₀t, d₃(t) = c′ + 3r₀²t (mod b). So
d₂ runs over the coset c + g₂ℤ/b, each value g₂ times, g₂ = gcd(2r₀, b), and d₃ over c′ + g₃ℤ/b, g₃ = gcd(3r₀², b);
t ↦ (d₂, d₃) is injective iff gcd(g₂, g₃) = 1. The node has more than b − 2i children only if U meets one of the two
cosets in fewer than its share, which needs g₂ > 1 **and** g₃ > 1 (if g₂ = 1, at most b − 2i children have d₂ ∉ U;
likewise g₃). For a prime b this never happens at a surviving node (r₀ ∉ {0, 1}); for b = p^a, TB.2 repairs it by
grouping residues with the same valuation. For any other b it happens at depth 1:

Construction: b has two distinct primes, one of them odd, q say, and another, p. Take r₀ ≡ 0 (mod p^(a_p)) and
r₀ ≡ 2 (mod q^(a_q)) (Chinese remainder theorem). Then q^(a_q) ∤ r₀²(r₀ − 1) (it would divide 4·1, but q^(a_q) ≥ 3 is
odd), so r₀ survives depth 1, while p | 2r₀ and p | 3r₀². (Also: if 6 | b, every unit r₀ has g₂ ≥ 2 and g₃ ≥ 3, at
every depth.) So every composite b that is not a prime power has surviving nodes with g₂, g₃ > 1 at depth 1. Exact instances (**verified by computation**, `out1.txt`, class lines): b = 12, r₀ = 3: letters (9, 3),
d₂ = 6t ∈ {0, 6}, d₃ = 2 + 3t ∈ {2, 5, 8, 11}: both cosets miss U and never meet each other, so **all 12 children
survive** against b − 2 = 10; b = 15, r₀ = 5 (letters 10, 5; d₂ = 1 + 10t ∈ {1, 6, 11}, d₃ = 8 constant) and b = 20, r₀ = 15 (letters 5, 15;
d₂ = 11 + 10t ∈ {1, 11}, d₃ = 8 + 15t ∈ {3, 8, 13, 18}) likewise (15 and 20 children; checked by hand, and the
referee's `W2/p1c-ref/nodes_out.txt`; the residues named in the first version died at depth 1); TB.1's b = 10, r = 82
(8 > 6 at depth 2) and b = 16, r = 6.

**The class-wise inequality fails, so the obstacle is not only per node (verified by computation).** Split T_k by
g = gcd(r₀, b), a class fixed along each branch. Then T^{(g)}_{i+1} > (b − 2i)·T^{(g)}_i happens: at i = 1 for (b, g) =
(12, 3), (12, 4), (15, 5), (20, 5), (21, 7), (24, 6), (24, 8), (28, 7), (30, 5), (30, 6), (30, 10), (33, 11), (35, 7),
(36, 9), (39, 13), (40, 8), (40, 10) and others: 35 classes at i = 1 among the composite b ≤ 63 (excess 2 to 10
children; `W2/p1c/class_excess.txt`), and at **i = 2 for (b, g) = (42, 7)**: T^{(7)} = 1, 42, 1638 at k = 1, 2, 3 and
1638 > (42 − 4)·42 = 1596. The referee (`W2/REFEREE-P1C.md` D5) found more: at i = 2 also (b, g) = (78, 13), (114, 19),
(150, 25); and the failure persists for the valuation classes v of §5, not only gcd-classes: at b = 12, v = (v_2, v_3) =
(0, 1) every survivor keeps all 12 children (#E_2 = #E_1 = 96 at final depth 3), with further such classes at b = 15,
20, 30, 42 (`W2/p1c-ref/vclass_out*.txt`). A proof of Conjecture T must therefore transfer slack between classes: the bad classes are paid for by
the good ones, whose children lose more than 2i letters because of the cube digit and the collisions d₂ = d₃. That
slack is real on average (the model gives (b − 2i)(b − 2i − 1)/b children, not b − 2i), but per node only the 2i
square losses are guaranteed: the cube losses can fall on the same children (my judgement: at a unit r₀ of a prime-like
coset structure the cube letter is an affine image x ↦ λx + γ of the square letter, and nothing forces λU + γ ≠ U), so
it must be shown on average over nodes with the same letters' coset structure, which is a statement on the joint
distribution of the residues of old letters modulo p | b, i.e. on digits, not on residues. I found no way to make that
exact for every b.

**For DEAD-ENDS.md (one paragraph).** *The exact product bound for composite b by per-level bijection or by grouping
residues:* at every composite b that is not a prime power some depth-1 survivors have both coefficients 2r₀ and 3r₀²
non-invertible mod b (zero divisors), their new square and cube digits move in proper cosets of ℤ/b, and they can keep
all b children (b = 12, r₀ = 3). Grouping by valuation (TB.2's device) repairs this only after a level t that grows
with the valuation, and for b even with 3 | b or with n odd and not prime to b it costs, in this method, one letter per level for ever (**my judgement**: a description of the
method's σ-loss, not a proof that no grouping avoids it)
(the cube's top digit moves by b/2 inside the group). The class-wise inequality is false (b = 12, class r₀ ≡ 3 at the
first level), so any exact proof must move slack from the good classes, which per-node arguments do not provide. What
the route gives is Theorem 5 / Corollary 6 below (a constant 1.29·(1 + O(1/b)) times the exact product).

## 5. The proved substitute

### 5.1 Two transition lemmas

Fix the final depth k ≥ 2 and n uniform mod bᵏ. For p | b put v_p(n) = min(ord_p N, a_p k) for any representative N
(well defined), and call v = (v_p)_p the class of n. μ(v) = Pr(class v); by the Chinese remainder theorem the v_p are
independent with Pr(v_p = v) = (1 − 1/p)p^(−v) for v < a_p k and p^(−a_p k) for v = a_p k.

**Lemma 3 (square digit; TB.2 §2, re-proved).** Let 1 ≤ i ≤ k − 1 and let v be a class with a_p·i ≥ 2v_p + 1 + 2δ_p
for every p | b. Put σ = 1 if b is even and v_2 = 0, else σ = 0, and E′_j = "the square digits 0..j − 1 and the cube
digits 0..j − 1 − σ are pairwise distinct" (E′_j = E_j if σ = 0). For σ = 1 and i ≥ 2 let E″_j = E′_j ∩ E_1. Then
Pr(E′_{i+1} ∧ v) ≤ (1 − 2i/b)·Pr(E′_i ∧ v) if σ = 0, and Pr(E″_{i+1} ∧ v) ≤ (1 − (2i − 1)/b)·Pr(E″_i ∧ v) if σ = 1, i ≥ 2.

*Proof.* D = ∏_p p^(v_p + δ_p) divides bⁱ (v_p + δ_p ≤ a_p i), J = bⁱ/D, H = bⁱ/D². H is an integer and every p | b
divides H, since ord_p(H) = a_p i − 2v_p − 2δ_p ≥ 1. ord_p(J) = a_p i − v_p − δ_p ≥ v_p + 1 > v_p, and v_p < a_p i < a_p k
(no cap), so ord_p(n) = ord_p(r) for every n ≡ r (mod J): the class is a union of cosets r + Jℤ in ℤ/bᵏ. On such a coset
write n = r + Ju, u uniform mod bᵏ/J = b^(k−i)·D, hence u mod b uniform (k − i ≥ 1). c₀ = 2r/D is an integer prime to b
(ord_p(2r) = δ_p + v_p exactly). Then
  n² = r² + 2rJu + J²u² = r² + bⁱ(c₀u + Hu²),
so n² ≡ r² (mod bⁱ) and ⌊n²/bⁱ⌋ = ⌊r²/bⁱ⌋ + c₀u + Hu², whose residue mod b is φ(u mod b), φ(u) = c + c₀u + Hu². φ is a
permutation of ℤ/b: φ(u) − φ(w) = (u − w)(c₀ + H(u + w)) and the second factor is prime to b. So the square digit i is
uniform on ℤ/b over the coset. Cube: n³ = r³ + 3r²Ju + 3rJ²u² + J³u³; J² = bⁱH ≡ 0 (mod bⁱ); ord_p(3r²J) ≥ a_p i + v_p − δ_p,
which is ≥ a_p i unless p = 2 and v_2 = 0 (then ≥ a_2 i − 1 ≥ a_2(i − 1)). So n³ ≡ r³ mod b^(i−σ). Hence E′_i (and E_1
when i ≥ 2, since it uses square digit 0 and cube digit 0 ≤ i − 2) is constant on the coset, and E′_{i+1} (resp. E″_{i+1})
implies E′_i (resp. E″_i) and "square digit i avoids the 2i − σ distinct letters of E′_i", which has probability
(b − 2i + σ)/b on the coset. Sum over the cosets of the class. ∎

**Lemma 4 (cube digit, unit class).** If 3 ∤ b and v = 0 (n prime to b), then for 1 ≤ i ≤ k − 1,
Pr(E_{i+1} ∧ v) ≤ (1 − 2i/b)·Pr(E_i ∧ v).

*Proof.* The class depends on n mod b. Fix r mod bⁱ in it; n = r + bⁱt, t uniform mod b^(k−i). n³ = r³ + 3r²bⁱt +
3rb²ⁱt² + b³ⁱt³, and 2i ≥ i + 1, so the low i digits of n² and n³ are those of r², r³ and the cube digit i is
(⌊r³/bⁱ⌋ + 3r²t) mod b; 3r² is prime to b, so it is uniform. E_{i+1} needs it outside the 2i letters. ∎

(For b odd the unit class is covered by Lemma 3 with t = 1, σ = 0: this is TB.1's step.)

### 5.2 The bound

For a class v define: if v = 0 and (b odd or 3 ∤ b): t(v) = 1, σ(v) = 0. Otherwise σ(v) = [b even and v_2 = 0] and
t(v) = min{i ≥ 1 : a_p i ≥ 2v_p + 1 + 2δ_p for all p | b} = max_p ⌈(2v_p + 1 + 2δ_p)/a_p⌉. s(v) = t(v) if σ(v) = 0,
max(t(v), 2) if σ(v) = 1. Π(v) = ∏_{i=s(v)}^{k−1}(1 − (2i − σ(v))/b) (= 1 if s(v) ≥ k). P_1(v) = Pr(E_1 | v) =
1 − ∏_p d_p(v_p), with d_p(v) = 1 if v ≥ 1 and 2v ≥ a_p, 0 if v ≥ 1 and 2v < a_p, and p^(−a_p)/(1 − 1/p) if v = 0
(the factor at p of "b | n²(n − 1)", as in Proposition 2).

**Theorem 5 (proved here).** For every b ≥ 3 and 2 ≤ k ≤ ⌊b/2⌋,
  **T_k(b) ≤ U_k(b) := bᵏ·Σ_v μ(v)·P_1(v)·Π(v).**

*Proof.* Pr(E_k) = Σ_v Pr(E_k ∧ v); show Pr(E_k ∧ v) ≤ μ(v)P_1(v)Π(v) = Pr(E_1 ∧ v)·Π(v). Every factor of Π is ≥ 0 since
2i − σ ≤ 2(k − 1) ≤ b − 2. If s(v) ≥ k: E_k ⊂ E_1. If σ(v) = 0 and s < k: the hypothesis of Lemma 3 (or Lemma 4 for
the cube case) holds for every i ≥ t(v) (it is monotone in i), so chaining i = s..k − 1 gives Pr(E_k ∧ v) ≤
Π(v)·Pr(E_s ∧ v) ≤ Π(v)·Pr(E_1 ∧ v). If σ(v) = 1 and s < k: E_k ⊂ E″_k, chain Lemma 3 for i = s..k − 1 (s ≥ 2):
Pr(E″_k ∧ v) ≤ Π(v)·Pr(E″_s ∧ v) ≤ Π(v)·Pr(E_1 ∧ v). Sum over v. ∎

It reduces to TB.1 at primes: the only class with P_1 ≠ 0 is v = 0, with mass (b − 1)/b, P_1 = (b − 2)/(b − 1), t = 1,
so U_k = (b − 2)∏(b − 2i). In general U_k/bᵏ = (T_1/b)·F_k plus the losses of two kinds of class: the transient ones
(t(v) > 1: the start is paid without the factor F_{t}) and the σ-classes (one letter fewer per level).

**Checked by computation against every exact count** (`W2/p1c/ubound.py check`, exact rational arithmetic): U_k ≥ T_k
at all 210 pairs (b, k), 2 ≤ k ≤ b/2, of `counts1.txt` and all 462 pairs of `counts2.txt` (every b ≤ 120, primes and prime powers included; `check1.txt`, `check2.txt`): no failure. Tightness:
U_2/T_2 = 1.054 at b = 55 (a value, not the extremum: 1.0291 at b = 119 among composite non-prime-powers ≤ 120,
referee's figure); at b = 30 the ratio U_k/(T_1∏) is 1.07, 1.24, 1.43, 1.77, 2.09 for k = 2..6, at b = 60 it is
1.03, 1.09, 1.14, 1.19 for k = 2..5; at small b and deep k it is large (b = 10, k = 5: 13.5), because a transient class
(at b = 10 the even residues, t = 5) is charged without decay for its first t − 1 levels.

### 5.3 The explicit constant

**Corollary 6 ((i) and (iii) proved here; (ii) verified by computation).** For every b ≥ 7 and 2 ≤ k ≤ L = ⌊(b + 3)/5⌋:
(i) for every b ≥ 7: T_k(b) ≤ U_k(b) ≤ 1.2910·(1 + 1371/b)·T_1(b)·∏_{1≤i<k}(b − 2i), and for b ≥ 400 the same with
1371 replaced by 180;
(ii) for 7 ≤ b ≤ 400: U_k(b) ≤ 2.5404·T_1(b)·∏_{1≤i<k}(b − 2i) (maximum 2.540337 at b = 42, k = 9);
(iii) hence for every b ≥ 7: T_k(b) ≤ 2.55·T_1(b)·∏_{1≤i<k}(b − 2i) ≤ 2.55·(b − 2)·∏_{1≤i<k}(b − 2i), and with
c = −∫_0^{1/5} ln(1 − 2x)dx = ½(0.4 + 0.6 ln 0.6) = 0.0467523…,
  #{nice n in base b} ≤ T_L(b) ≤ 2.55·b^L·e^(−c·b + 0.613) ≤ b^L·e^(−c·b + 1.55),
and ≤ 1.871·b^L·e^(−cb + 0.613) ≤ b^L·e^(−cb + 1.25) for b ≥ 400.

*Proof.* Put G_j = 1/F_j (G_1 = 1) and H = ∏_{1≤i<k}(1 + 1/(b − 2i)).
(a) For every v: Π(v)/F_k ≤ G_{min(s(v),k)}·H. Indeed if s ≥ k, Π = 1 and Π/F_k = G_k; if s < k,
Π/F_k = G_s·∏_{i=s}^{k−1}(1 − (2i − σ)/b)/(1 − 2i/b) and each factor is 1 or 1 + 1/(b − 2i).
(b) Hence U_k/(bᵏF_k) ≤ H·Σ_v μ(v)P_1(v)G_{min(s,k)} ≤ H·(Σ_v μP_1 + Σ_v μ(G_{min(s,k)} − 1)) (P_1 ≤ 1, G ≥ 1), and
Σ_v μP_1 = T_1/b. By summation by parts Σ_v μ(G_{min(s,k)} − 1) = Σ_{j=1}^{k−1} Pr(s > j)(G_{j+1} − G_j), and
G_{j+1} − G_j = G_j·2j/(b − 2j). So U_k/(T_1∏_{1≤i<k}(b − 2i)) ≤ H·(1 + (b/T_1)·Σ_{j=1}^{k−1} Pr(s > j)G_j·2j/(b − 2j)).
(c) k ≤ L ≤ (b + 3)/5, so b − 2k ≥ (3b − 6)/5 and, as 1/(b − 2x) increases, Σ_{i=1}^{k−1} 1/(b − 2i) ≤
∫_1^k dx/(b − 2x) = ½ ln((b − 2)/(b − 2k)) ≤ ½ ln(5/3): H ≤ (5/3)^(1/2) = 1.29100.
(d) For j ≤ k − 1 ≤ (b − 2)/5: 2j/(b − 2j) ≤ (10/3)(j/b); and −ln(1 − x) ≤ (−ln 0.6/0.4)x = 1.27707x on [0, 0.4] (convexity),
so ln G_j ≤ 1.27707·j(j − 1)/b ≤ 1.27707(j − 1)/5 < 0.2555(j − 1).
(e) Pr(s > j) ≤ 1 for j = 1, 2. For j ≥ 3: s > j forces t(v) > j (s = max(t, 2) or t) and v is not the cube unit class;
t > j means a_p j < 2v_p + 1 + 2δ_p for some p, so v_p ≥ (a_p j − 2δ_p)/2 ≥ (j − 2δ_p)/2, of probability ≤ p^(−(j−2δ_p)/2).
So Pr(s > j) ≤ 2^(1 − j/2) + Σ_{p odd prime} p^(−j/2) ≤ 2^(1 − j/2) + 3^(−j/2)(1 + Σ_{p≥5}(3/p)^(3/2)) ≤
2^(1 − j/2) + 2.6·3^(−j/2), using Σ_{p≥5} p^(−3/2) ≤ 0.3078 (0.30324 over p < 2·10⁵, **verified by computation**, plus
the tail Σ_{n≥2·10⁵} n^(−3/2) ≤ 0.0045).
(f) With b/T_1 ≤ 2 (b ≥ 7, §2): the sum in (b) is ≤ (10/3b)·(1 + 2e^0.2555 + S), S = Σ_{j≥3} j·e^(0.2555(j−1))·(2^(1−j/2)
+ 2.6·3^(−j/2)) = 202.06 (the series converges: e^0.2555/√2 = 0.913; computed to j = 5000 in log space), and
2·(10/3)(1 + 2e^0.2555 + 202.06) = 1370.93 ≤ 1371. This gives (i) for b ≥ 7. For b ≥ 400 use in (d) also
ln G_j ≤ 1.27707·j(j − 1)/b ≤ 1.27707·j(j − 1)/400, i.e. ln G_j ≤ min(1.27707 j(j − 1)/400, 0.2555(j − 1)); every term then
decreases in b, and the same sum evaluated at b = 400 (to j = 6000; terms beyond k − 1 only enlarge it) is
C(400) = 179.13 ≤ 180 (`const400.txt`); 1.2910·(1 + 180/400) = 1.872, and 1.2910·(1 + 180/b) ≤ 1.871 for b ≥ 401 (at
b = 400 itself (ii) applies).
(ii) is **verified by computation**, not proved: the referee's scan of 7 ≤ b ≤ 400, 2 ≤ k ≤ L, in exact rational
arithmetic, gives the maximum 8738303833/3439820800 = 2.540336936… at b = 42, k = 9 (`W2/p1c-ref/exact_scan_7_400.txt`);
my own evaluation agrees: finite sums U_k(b) by `ubound.py scan` (double precision; each U_k is a sum of a few
thousand positive terms, relative rounding error far below 10⁻⁶, against the margin 2.5404 − 2.540337): output
`W2/p1c/scan400.txt` (maxima 2.540337 for b ≤ 120, 1.727766 for 121–250, 1.318938 for 251–400). (iii) combines (i)
for b > 400 with (ii).
(g) For the second: T_1 ≤ b − 2, and (b − 2)∏_{i=1}^{L−1}(b − 2i) = b^L(1 − 2/b)∏_{i=1}^{L−1}(1 − 2i/b). With
f(x) = ln(1 − 2x) decreasing, Σ_{i=1}^{L−1} f(i/b) ≤ b∫_0^{(L−1)/b} f. L ≥ (b − 1)/5 gives (L − 1)/b ≥ 1/5 − 6/(5b), so
∫_0^{(L−1)/b} f ≤ −c + (6/(5b))·|ln 0.6| ≤ −c + 0.613/b. Finally #{nice} ≤ T_L for every b ≥ 2 (TB.1 §1.3, in Lean
in TB.2). ∎

So P1's every-base bound holds with an explicit constant: T_L ≤ b^L e^(−cb + 1.55) for every b ≥ 7. The weak link
is the transient classes at small b (the even residues at b = 42 with v_2 = 1 or 2 are charged for up to five levels
without decay); the σ-classes cost at most the factor √(5/3).

## 6. Status

- **Proved here:** Proposition 2 (T_1 for every b); Lemmas 3, 4; Theorem 5 (T_k ≤ U_k); Corollary 6 (i), (iii) (explicit constant 2.55, given (ii)). **Verified by computation:**
  Corollary 6 (ii) (exact rational scan by the referee).
- **Verified by computation:** Conjecture T at the bases and depths of §3; U_k ≥ T_k at every counted pair; T_1 formula
  for b ≤ 120.
- **Open, sharpest form:** Conjecture T for one composite non-prime-power base at all depths; the first case is the
  level i = 1 at b = 2q (q prime), where the bad class is the even residues (transient, levels 1–4 for v_2 = 1), and
  in the counts no gcd-class ever exceeded its share there (b = 10, 14, 22, 26, 34, 38, 46, 58, 62 have no positive
  class excess) — the most promising family for a first exact proof. **My judgement**, not a result.
- Not done: the prime-power bound in Lean (outside this assignment); no literature search (none asked).

## 7. Process

- Files in `W2/p1c/`: `ptree.c`, `t23.c` (not run), `ubound.py`, `table.py`, `run1.sh`, `run2.sh`, `run3.sh` (not run),
  outputs `out1.txt`, `out2.txt`, `counts1.txt`, `counts2.txt`, `table.txt`, `class_excess.txt`, `check1.txt`,
  `check2.txt`, `scan400.txt`, `const400.txt`. M4: `~/claude/w2-p1c/` (copies of the programs and the two outputs).
- M4: two batch scripts, one process at a time, `nice -n 19`, each run under `timeout`, started 15:01 and 15:10 UTC,
  both finished (run2 about 15:15). The first launch attempt failed (exec bit) and produced nothing. When the
  coordinator's corrected count arrived it showed 5 busy processes with run2 among them; run2's remaining runs (a few
  minutes) were left to finish. `run3.sh` (t23 at i = 1 to b = 600, i = 2 to b = 150) was never started: the corrected
  count stayed at 5 (others' runs) at every look until the end. Nothing of mine runs on the M4 (checked 15:23 UTC).
- ivory: only light work under the IVORY-RULES wrapper: the exact U-checks (0.1 s), the constant scans (≤ 2.5 s each),
  two one-line constant evaluations. One earlier scan (`ubound.py scan 1500`) ran into its 280 s timeout on ivory, longer
  than the coordinator's "few seconds"; it ended by the timeout before the coordinator's message (nothing to kill).
  Two foreground `sleep`s of 2–3 s were used once around a launch on the M4 (rule 2: no foreground sleep), not repeated.
  Nothing under /tmp. Nothing of mine runs on ivory (`ps` at 15:23 UTC).
- Rules not followed: the two short sleeps and the long ivory scan above. Nothing pushed or sent; no existing file
  changed outside `W2/p1c/` and this report.

## Author's reply

I accept every point of `W2/REFEREE-P1C.md`; no disagreement. The two residues were confirmed by hand (above).
