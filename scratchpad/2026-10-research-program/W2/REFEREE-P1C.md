# Referee report on W2/P1-COMPOSITE.md (P1C: the tree bound for composite bases)

*One independent referee, working alone. Written 2026-12-23, finished 15:35 UTC (`date -u`). Folder `W2/p1c-ref/`.
All computation on ivory under the IVORY-RULES wrapper, one process at a time; the M4 showed five busy niced processes
at each of three looks (15:27, 15:32, 15:34 UTC) and was not used. My own programs only (`rtree.c`, `t2scan.c`,
`ucalc.py`, `vclass.py`, `nodes.py`, `consts.py`, `compare.py`, `t1check.py`); I read none of the author's code.*

## Verdict per item

| Item | Verdict |
|---|---|
| Definitions (T_k as in TB.1 and TB.2) | the same object |
| Proposition 2 (T_1 for every base) | **proved as stated**; formula equals direct counts for every 3 ≤ b ≤ 1450 |
| Lemma 3 (square digit, TB.2 §2) | **proved as stated** |
| Lemma 4 (cube digit, unit class, 3 ∤ b) | **proved as stated** |
| Theorem 5 (T_k ≤ U_k, every b ≥ 3, 2 ≤ k ≤ ⌊b/2⌋) | **proved as stated**; U_k ≥ T_k in 94 exact pairs and U_2 ≥ T_2 for every b ≤ 1450 |
| Corollary 6 (i) | **proved**, with three numerical inputs that are computations (verified here) |
| Corollary 6 (ii) | **as worded, a computation, not a proof**; now **verified by exact rational computation** over the whole range |
| Corollary 6 (iii) and the nice-number bound | **proved**, given (ii) as now verified; c is the record's constant |
| §4 obstacle: construction, injectivity criterion | **proved as stated** |
| §4 counterexamples to the class-wise inequality | **confirmed**, with two wrong example residues (repair below) |
| §4 "no proof class by class can give the exact product" | **my judgement**, not proved (stated as fact in §0) |
| Conjecture 1 | **verified on every sample I counted; no counterexample** (i = 1 to b = 1450, i = 2 to b = 200) |
| Labels | four repairs, below |

## Repairs (exact)

1. §4, line 144: "b = 15, r₀ = 10 and b = 20, r₀ = 5" is wrong: both residues die at depth 1 (10² ≡ 10³ ≡ 10 mod 15;
   5² ≡ 5³ ≡ 5 mod 20). Read **"b = 15, r₀ = 5 and b = 20, r₀ = 15"**: these survive and have 15 and 20 children
   (`p1c-ref/nodes_out.txt`). The class counts (g = 5 at b = 15 and 20) are right; only the named residues are wrong.
2. Corollary 6 (ii) and §6 "Proved here: … Corollary 6": (ii) should be labelled **verified by computation**. Exact
   statement now available: for 7 ≤ b ≤ 400 and 2 ≤ k ≤ L, U_k(b) ≤ (8738303833/3439820800)·T_1(b)·∏_{1≤i<k}(b − 2i),
   the maximum 2.540336936… attained exactly at b = 42, k = 9 (`p1c-ref/exact_scan_7_400.txt`).
3. §0 line 3, "so no proof that works class by class can give the exact product": label **my judgement**. What is
   verified is that the class-wise inequality fails for gcd(r₀, b)-classes and (new here) also for the report's own
   valuation classes v (below); a proof by some other partition, or by a per-class inequality weaker than (b − 2i), is
   not excluded.
4. §4 DEAD-ENDS paragraph, "for b even with 3 | b or with n odd and not prime to b it costs one letter per level for
   ever": an unproved description of the method's σ-loss; label **my judgement**. Minor: §5.2 "Tightness: U_2/T_2 =
   1.054 at b = 55" is a correct value (1.0541) but not the extremum (1.0291 at b = 119 among composite
   non-prime-powers ≤ 120, 1.0268 at the prime 113).

## What stands as proved after my reading

For every b ≥ 2: T_1(b) = b − ∏_{p^a∥b}(p^⌊a/2⌋ + 1). For every b ≥ 3 and 2 ≤ k ≤ ⌊b/2⌋: T_k(b) ≤ U_k(b) (the
valuation sum of §5.2). For every b ≥ 7 and 2 ≤ k ≤ L = ⌊(b + 3)/5⌋: U_k ≤ 1.2910·(1 + 1371/b)·T_1∏_{1≤i<k}(b − 2i),
with 180 in place of 1371 for b ≥ 400; together with the exact computation for 7 ≤ b ≤ 400:
T_k(b) ≤ 2.55·T_1(b)·∏_{1≤i<k}(b − 2i), and #{nice n in base b} ≤ T_L(b) ≤ b^L·e^(−c·b + 1.55) for every b ≥ 7
(e^(−cb + 1.25) for b ≥ 400), c = ½(0.4 + 0.6 ln 0.6) = 0.0467523…. The proof is written in full in the report; the
part 7 ≤ b ≤ 400 and the three constants of (e), (f) are computations (labels above). The step from T_L to nice numbers
is TB.1 §1.3 / TB.2's Lean `prime_nice` inclusion (**read**, `contrib/lumen/tail-tree/NOTES.md` §1: "The inclusion of
nice roots in the depth-L tree holds for every b ≥ 2"; not re-checked).

## Details

## D1. Definitions (read)

TB.1 (`AGENDA/CHECK-B.md` §1.1): "For a residue r mod bᵏ, 'the low k digits of r²' are the base-b digits at positions
0..k − 1 of r² mod bᵏ, zero-padded …; likewise for r³. T_k(b) = #{r mod bᵏ : these 2k digits are pairwise distinct}."
TB.2 (`niceness-conjectures/contrib/lumen/tail-tree/NOTES.md`, Results): "Let T_k count r mod b^k for which the k low
digits each of r² and r³ are all distinct, padding by zeros." The report's §1 quotes TB.1 verbatim. Same digits (base-b
positions 0..k − 1 of r², r³ mod bᵏ), same survival notion (all 2k distinct), same tree (children r + t·bⁱ). TB.2's σ
("b even and n odd") and t (min(k, 1 + max_p⌊(2v_p + 2δ_p)/e_p⌋)) coincide with the report's σ(v) and t(v) (the latter
capped at k, which Π makes immaterial). My counter `rtree.c` implements this definition directly (every digit from
128-bit modular arithmetic; a brute-force mode enumerating all r mod b³ agrees at b = 10, 12, 30).

## D2. Proposition 2 (proved here, re-derived; verified by computation)

Re-derivation: r dies at depth 1 iff r² ≡ r³ (mod b) iff b | r²(r − 1). By CRT the count of dying r is ∏_p N_p. Since
gcd(x, x − 1) = 1, p^a | x²(x − 1) iff p^a | x² or p^a | x − 1; p^a | x² iff p^⌈a/2⌉ | x (p^(a−⌈a/2⌉) = p^⌊a/2⌋
residues); the two sets are disjoint (x ≡ 1 is a unit); N_p = p^⌊a/2⌋ + 1. Correct. The auxiliary claims hold: s_b = 2
iff b prime (one factor equal to 2 needs a = 1 and a single prime); b/T_1 ≤ 2 for b ≥ 7 (f(q) ≤ 1/2 except
q ∈ {2, 3, 4}; bases built from these: 2, 3, 4, 6, 12, and s_12/12 = 1/2).
**Verified by computation:** `t2scan.c` counts T_1 directly; `t1check.py t2_all.txt`: formula = count for all 1448
bases 3 ≤ b ≤ 1450, and T_1 = b − 2 iff b prime (`t1check_out.txt`).

## D3. Lemmas 3, 4 and Theorem 5 (proved here, every step re-done)

Lemma 3. With a_p i ≥ 2v_p + 1 + 2δ_p: ord_p(J) = a_p i − v_p − δ_p ≥ v_p + 1 + δ_p > v_p and v_p < a_p i ≤ a_p(k − 1),
so no cap and the class is a union of full cosets r + Jℤ in ℤ/bᵏ (J | bⁱ | bᵏ). u is uniform mod bᵏ/J = b^(k−i)D, so
u mod b is uniform. ord_p(2r) = v_p + δ_p = ord_p(D) for each p | b, so c₀ = 2r/D is an integer prime to b. 2rJ = c₀bⁱ,
J² = bⁱH with ord_p H ≥ 1 for every p | b; so ⌊n²/bⁱ⌋ = ⌊r²/bⁱ⌋ + c₀u + Hu² exactly and φ(u) − φ(w) =
(u − w)(c₀ + H(u + w)) with a unit second factor: φ is a permutation of ℤ/b. Cube: the J² and J³ terms are multiples of
bⁱ; ord_p(3r²J) ≥ a_p i + v_p − δ_p ≥ a_p i except p = 2, v_2 = 0 where it is ≥ a_2 i − 1 ≥ a_2(i − 1). Hence n³ ≡ r³
mod b^(i−σ), E′_i (and E″_i) is constant on each coset, has 2i − σ distinct letters, and the new square digit avoids them
with probability exactly (b − 2i + σ)/b. Correct. (For i ≥ 2, E″_i = E′_i, since E′_i already contains square digit 0
and cube digit 0; harmless.)

Lemma 4. v = 0 iff gcd(n, b) = 1, a condition on n mod b; for n = r + bⁱt the low i digits of n², n³ are those of r², r³
(2i ≥ i + 1) and cube digit i = (⌊r³/bⁱ⌋ + 3r²t) mod b with 3r² a unit when 3 ∤ b: uniform. Correct.

The zero-divisor question asked for. No step of Lemma 3 or 4 lets a digit move in a proper coset: Lemma 3 coarsens the
grouping to n mod J exactly so that the linear coefficient c₀ is a unit and H is divisible by every p | b (the
quadratic term then cannot break bijectivity), and Lemma 4 is applied only to the unit class with 3 ∤ b. Every class
whose coefficients are zero divisors at a level (2v_p + 1 + 2δ_p > a_p i for some p) is simply charged without decay
until its start level t(v); no independence or uniformity is claimed there. The only probability used outside the
lemmas is P_1(v) = Pr(E_1 | v): E_1 fails iff every local event A_p = {p^(a_p) | n²(n − 1)} holds; A_p and v_p are
functions of n mod p^(a_p k), and these components are independent by CRT, so Pr(fail | v) = ∏_p Pr(A_p | v_p), and
Pr(A_p | v_p) = p^(−a)/(1 − 1/p) (v_p = 0), 1 (v_p ≥ 1, 2v_p ≥ a, cap included), 0 otherwise. Correct.

Theorem 5. The chain is valid: the Lemma 3 hypothesis is monotone in i; s(v) ≥ 2 when σ = 1; E_k ⊂ E″_k; E_s ⊂ E_1 and
E″_s ⊂ E_1; factors of Π are ≥ 0 for k ≤ ⌊b/2⌋. Correct.

**Verified by computation (exact).** `ucalc.py` evaluates U_k from the report's §5.2 definitions three ways (explicit sum
over all classes `naive`; cumulative-product `fact`; integer `fact2`): identical on all 841 pairs 3 ≤ b ≤ 60,
2 ≤ k ≤ ⌊b/2⌋ (`cmp_31_60.txt`, and the cmp/cmp2 runs). `compare.py` against my own counts (`counts_*.txt` from
`./rtree b K`): U_k ≥ T_k at all 94 pairs counted: b = 6, 10, 12, 14, 15, 18, 20 at full depth; 21, 24, 30 to k = 6;
36, 42, 48 to k = 5; 60, 64, 72, 81, 84, 90, 96 to k = 4; 100, 120, 210 to k = 3 (`compare_out.txt`). This includes
bases with three distinct primes (30, 42, 60, 84, 90, 210 = four), high prime powers (64, 81, 96 = 2⁵·3, 48 = 2⁴·3,
72 = 2³·3²). Also U_2 ≥ T_2 for every 4 ≤ b ≤ 1450 (`u2_out.txt`). U equals TB.1's product at primes (b = 13, ratio 1
at every k) and TB.2's at b = 64, 81. My values reproduce the report's U/B figures (b = 10, k = 5: 13.52; b = 30:
1.07, 1.24, 1.43, 1.77, 2.09; b = 60: 1.03, 1.09, 1.14), and my T_k equal the author's `counts1/2.txt` on all 110
common pairs.

## D4. Corollary 6

(a)–(b): Π/F_k ≤ G_{min(s,k)}·H and the summation by parts are correct (G_{j+1} − G_j = G_j·2j/(b − 2j); b^kF_k =
b∏_{i<k}(b − 2i)). (c): 1/(b − 2i) ≤ ∫_i^{i+1}, b − 2k ≥ (3b − 6)/5, H ≤ √(5/3) = 1.2909944 ≤ 1.2910. (d): j ≤ k − 1 ≤
(b − 2)/5 gives 2j/(b − 2j) ≤ (10/3)(j/b); the convexity slope −ln 0.6/0.4 = 1.2770641, /5 = 0.2554128 < 0.2555.
(e): t > j forces v_p ≥ ⌈(a_p j − 2δ_p)/2⌉ for some p, Pr(v_p ≥ m) = p^(−m); Σ_{5≤p<2·10⁵} p^(−3/2) = 0.3032395, tail
≤ 2/√(199999) = 0.0044721, total 0.3077116 ≤ 0.3078, and 1 + 3^(3/2)·0.3077116 = 2.59892 ≤ 2.6 (tight but correct).
(f): S = 202.05661 (unchanged from j = 5000 to 20000; ratio e^0.2555/√2 = 0.91295), 20/3·(1 + 2e^0.2555 + S) =
1370.9255 ≤ 1371; C(400) = 179.12885 ≤ 180; 1.2910·1.44888 = 1.87050 ≤ 1.871 at b = 401; the monotonicity in b of the
min-bound is right. (g): f(i/b) ≤ b∫_{(i−1)/b}^{i/b} f for decreasing f; L ≥ (b − 1)/5; 6/5·|ln 0.6| = 0.61299 ≤ 0.613;
ln 2.55 + 0.613 = 1.54909 ≤ 1.55; ln 1.871 + 0.613 = 1.23947 ≤ 1.25; ∫_0^{1/5} ln(1 − 2x)dx = −0.04675231 (closed form and
midpoint rule agree). All constants **verified by computation** (`consts.py`, `consts_out.txt`, double precision; every
margin is ≥ 5·10⁻⁵ relative, far above rounding). c = ½(0.4 + 0.6 ln 0.6) = 0.0467523… is exactly the constant of TB.1
and TB.2 (**read**, both records).

(ii): a double-precision evaluation with an unproved error remark is enough in substance (margin 2.5·10⁻⁵ relative
against rounding of order 10⁻¹³) but it is a computation and also rests on the correctness of the author's code, so it
cannot carry the label "proved". **My recomputation covers everything:** `python3 ucalc.py scan2 7 400` (exact
rationals, every b with 7 ≤ b ≤ 400 and every 2 ≤ k ≤ L, 2.7 s): maximum exactly 8738303833/3439820800 =
2.540336936… at b = 42, k = 9; per-range maxima 1.727766 (b = 126, k = 25) on 121–250 and 1.318938 (b = 258, k = 52) on
251–400, all as reported. A sanity extension 401 ≤ b ≤ 520: maximum 1.233544 at b = 402 (`exact_scan_401_520.txt`),
below the analytic 1.871.

## D5. §4 (verified by computation)

`rtree` with gcd-class split (`k3/c_*.txt`, every 6 ≤ b ≤ 200 to k = 3) and `class_excess_ref.txt`: b = 12, class
g = 3: T^(3) = 1, 12 (> 10); r₀ = 3 has all 12 children (`nodes_out.txt`); b = 42, class 7: 1, 42, **1638 > 1596** at
i = 2. The 35 classes at i = 1 among composite non-prime-power b ≤ 63 are identical, line by line, to the author's
`class_excess.txt`. Beyond the report: at i = 2 also (78, 13), (114, 19), (150, 25) for b ≤ 200 (b = 6q pattern; 207
classes at i = 1 for b ≤ 200); for b = 2q (q odd prime, 10 ≤ b ≤ 200) no class excess at i = 1, 2, as the report says
for b ≤ 62. Also b = 10, r = 82 (8 > 6 children at depth 2) and b = 16, r = 6 (16 > 14) confirmed.

New: the failure is not an artefact of the coarse gcd classes. With the report's own valuation classes v (final depth
k = 3, n mod b³; `vclass.py`, `vclass_out*.txt`): b = 12, v = (v_2, v_3) = (0, 1): #E_2 = #E_1 = 96 (every survivor keeps
all 12 children); likewise 7 more classes at b = 12, 3 at b = 15, 3 at b = 20, 33 at b = 30 and 42 combined at i = 1,
and at i = 2 e.g. b = 42, v = (0, 0, 1): 1428 > 1512·38/42. None at b = 10. So TB.2's grouping cannot give the exact
product class by class either (consistent with Theorem 5 charging these classes without decay).

## D6. Conjecture 1 (verified by computation; no counterexample)

Full depth, every level: b = 6, 10, 12, 14, 15, 18, 20; my T_k equal the table (22, 42, 675, 4906, 17,869, 191,957).
Larger rows: 30 to k = 6, 36/42/48 to k = 5, 60/72/84/90/96 to k = 4: every ratio T_{i+1}/((b − 2i)T_i) < 1; b = 48's
maximum is at i = 2 (0.8943 vs 0.8942), as the table says (`compare_out.txt`). i = 2 for every 6 ≤ b ≤ 200: maximum
0.97519 (b = 200), b(1 − ratio) ≥ 4.17 (`k3_ratios.txt`). **i = 1 for every 3 ≤ b ≤ 1450** (`t2scan`, direct
enumeration mod b², `t2_all.txt`): no ratio ≥ 1. The raw ratio tends to 1 (largest 0.998174 at b = 1450; 0.978150 at
b = 84 is the largest only for b ≤ 120, as the report's range says). The scale-free margin b(1 − ratio) is smallest at
composite b = 78 (1.774), then 60 (1.789), 30 (1.802), 20 (1.825), 84 (1.835); above 700 it is ≥ 2.52. Primes give
≈ 3 (model (b − 3)/b). The 2.5/b of §3 is "about" right; the true minimum is 1.77/b.

## D7. Labels

Proved statements that are computations: Corollary 6 (ii) (repair 2); the constants S, C(400), the prime sum (labelled
as computed in (e), (f); fine). Judgements stated as facts: §0 line 3 and the DEAD-ENDS clause (repairs 3, 4). "Every
base" claims checked on a range only: none mislabelled — Conjecture 1 is labelled a conjecture, and "T_1 formula for
b ≤ 120" is ranged; "It is a theorem … for prime powers" (§3) is a source's claim (TB.2), correctly flagged "not
re-checked here".

## Not checked

The deeper rows of the table (k = 6–8 at b ≥ 21, k = 7 at 30, the 65–84 block beyond k = 4) — the M4 was full at every
look; the inclusion nice ⊂ tree (read only); the author's scripts (not needed: no disagreement).

## Process and rules

Every run on ivory with `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`, load1 ≤ 0.4 before each. Rule not
fully followed: four runs exceeded "a few seconds" (8.8 s `ucalc.py cmp 31 60`; 7.9 s and 8.1 s scans 61–160 before I
rewrote the evaluator; 5.3 s for the k = 3 loop 111–200). No `/tmp`, no sleep, no M4 use, nothing pushed or sent;
nothing changed outside `W2/p1c-ref/` and this file. `ps -u $USER` at 15:34 UTC: nothing of mine running.
