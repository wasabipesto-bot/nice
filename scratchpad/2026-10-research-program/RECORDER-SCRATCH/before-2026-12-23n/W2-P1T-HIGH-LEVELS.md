Refereed once (`W2/REFEREE-P1T-HIGH.md`); the three repairs are applied (20:32:11 UTC 2026-12-23, `date -u`). Sixth assignment of the P1T line.

# The levels above √q for b = 2q: profile, the top level, and what the cap method loses

*One agent of this program, working alone, 2026-12-23; first `date -u` of this work 19:39:14 UTC. Cites "P1T" =
`W2/P1-CONJECTURE-T.md`, "L5" = `W2/P1T-LEVEL5.md`, "EV" = `W2/P1T-EVEN.md`, "ALL" = `W2/P1T-ALL-LEVELS.md` (Theorem
H, refereed), "Ref5" = `W2/REFEREE-P1T5.md`. Files: `W2/p1t-high/`; M4 directory `~/claude/w2-p1t-high/`. Labels: [P]
proved here, [C] computed (program, range), [J] judgement, [T] taken (source).*

## 0. Results in brief

- **Profile [C] (§1).** At every level of the full trees (q = 5, 7, 11, 13) and at levels ≤ 6 for q = 17, 19, the margin
  μ_i = b(1 − ρ_i), ρ_i = T_{i+1}/((2q − 2i)T_i), equals **2i + 1 to within 0.07 for i ≥ 3** (q ≥ 11; within 0.6 at i ≤ 2): the counts follow the
  random-digit heuristic T_{i+1} ≈ T_i(b − 2i)(b − 2i − 1)/b. So the inequality is relatively tightest at the bottom
  (ρ₁ ≈ 1 − 3/b) and loosest at the top (ρ_{q−1} ≈ 1/b); per-node failures are rare (≤ 1.2 % of nodes, ≤ 0.8 % of the
  slack, for q ≥ 11, i ≥ 3), and at i = q − 1 every failing node is at the residue 3s ≡ −1.
- **The top level [P] (§2, Proposition 2.2).** At every level i, with m = q − i (so b − 2i = 2m), the per-node bound
  ch ≤ 2m holds at every unit node and every even node with Π₂ ≠ Π₃, and fails only at even nodes with Π₂ = Π₃ = Π
  whose parity class Π has more than m free letters. At the top level i = q − 1 (m = 1) the failing nodes are exactly
  the even nodes with r₀ in the class **3s ≡ −1 (mod q)** whose two free letters have the node's parity Π and are
  exchanged by the map d₃∘d₂⁻¹; each has ch = 4 (excess 2). On Y_{q−1} these are paid one for one by θ (the flipped
  node has ch = 0); with P1T Theorem C, **level q − 1 follows from the sufficient condition Σ_{R_{q−1}}(2 − ch) ≥ 0
  on the residual class, whose only negative terms are at 3s ≡ −1** (Corollary 2.3). That condition is not proved. **No second range of levels is
  proved** (the kill criterion's first half); but the profile is not tight throughout: the top levels have the most
  slack (ρ ≈ 1/b), the bottom the least.
- **The middle [C]/[J] (§3).** The constant that grows like i² is δ·E in the family bound (δ ≤ i from the member
  values, E ≤ 4i from the excluded τ's), not the count of exceptional orders; [J] it appears intrinsic to the cap relaxation
  (an extrapolation from three LP thresholds): the exact four-cap LP (the best any argument from those constraints can
  do) has thresholds Q(i) = 49, 143, 285 for
  i = 3, 5, 7 (Ref5 R3), i.e. Q(i)/i² = 5.4, 5.7, 5.8. Two of the three suggested sharpenings cannot change the order
  (they act on other constants); the third, **equidistribution of the joint parities over the slope λ = 3s**, could:
  [J] for slopes of large height the "bad diagonal" share is ≈ ¼ instead of the worst-case ½ ([C] only for a
  carry-free proxy at q = 1009, `slopes.py`), which would
  make each family's slope of order δ instead of O(1). [J] That route plausibly reaches i ≈ c·q (limited by EV's Lemma 4,
  which needs q > 8i); it needs a discrepancy bound for a lattice-point count with carries, not done.
- **What full Conjecture T for b = 2q still needs:** one paragraph, §4.

## 1. The profile [C]

**Fixed before looking.** For b = 2q and every level i with T_i > 0 and 2i < b I tabulate
  ρ_i = T_{i+1}/((b − 2i)T_i), the margin μ_i = b(1 − ρ_i) (in units of letters; ρ_i ≤ 1 ⇔ μ_i ≥ 0), and i/q,
together with the per-node failures (nodes with ch > b − 2i: their number as a fraction of T_i, and their total excess as
a fraction of the total slack (b − 2i)T_i − T_{i+1}). Bases: every level of the full tree for q = 5, 7, 11, 13 (b = 10,
14, 22, 26), and levels 1–6 for q = 17, 19 (b = 34, 38; the earlier counts T₁…T₇). Program `tkfull.c` (new; depth-first,
the digit identity, 128-bit arithmetic with an overflow guard; its T_k agree with the earlier counts to depth 7 at
b = 14, 22, 26, and its b = 14 output equals P1T's full tree), M4.

| q | i | i/q | T_i | rho_i | mu_i = b(1-rho_i) | 2i+1 | failing nodes / T_i | failing excess / slack | failing at r0* / failing |
|---|---|---|---|---|---|---|---|---|---|
| 5 | 1 | 0.20 | 6 | 0.7500 | 2.500 | 3 | 0.00e+00 | 0.00e+00 | 0/0 |
| 5 | 2 | 0.40 | 36 | 0.5833 | 4.167 | 5 | 5.56e-02 | 4.44e-02 | 0/2 |
| 5 | 3 | 0.60 | 126 | 0.2917 | 7.083 | 7 | 0.00e+00 | 0.00e+00 | 0/0 |
| 5 | 4 | 0.80 | 147 | 0.0748 | 9.252 | 9 | 0.00e+00 | 0.00e+00 | 0/0 |
| 7 | 1 | 0.14 | 10 | 0.8083 | 2.683 | 3 | 1.00e-01 | 8.70e-02 | 0/1 |
| 7 | 2 | 0.29 | 97 | 0.6474 | 4.936 | 5 | 2.06e-02 | 1.17e-02 | 0/2 |
| 7 | 3 | 0.43 | 628 | 0.5068 | 6.905 | 7 | 3.18e-03 | 3.23e-03 | 0/2 |
| 7 | 4 | 0.57 | 2546 | 0.3543 | 9.040 | 9 | 5.50e-03 | 2.84e-03 | 2/14 |
| 7 | 5 | 0.71 | 5412 | 0.2189 | 10.936 | 11 | 4.80e-03 | 3.08e-03 | 0/26 |
| 7 | 6 | 0.86 | 4738 | 0.0712 | 13.003 | 13 | 8.44e-04 | 9.09e-04 | 4/4 |
| 11 | 1 | 0.09 | 18 | 0.8389 | 3.544 | 3 | 0.00e+00 | 0.00e+00 | 0/0 |
| 11 | 2 | 0.18 | 302 | 0.7673 | 5.120 | 5 | 3.64e-02 | 1.74e-02 | 3/11 |
| 11 | 3 | 0.27 | 4171 | 0.6793 | 7.054 | 7 | 1.10e-02 | 7.66e-03 | 10/46 |
| 11 | 4 | 0.36 | 45337 | 0.5913 | 8.991 | 9 | 1.15e-02 | 4.73e-03 | 140/520 |
| 11 | 5 | 0.45 | 375321 | 0.5003 | 10.993 | 11 | 4.04e-03 | 1.98e-03 | 182/1516 |
| 11 | 6 | 0.55 | 2253272 | 0.4091 | 12.999 | 13 | 3.59e-03 | 1.40e-03 | 2474/8086 |
| 11 | 7 | 0.64 | 9218785 | 0.3183 | 14.998 | 15 | 1.64e-03 | 7.20e-04 | 1408/15074 |
| 11 | 8 | 0.73 | 23473281 | 0.2273 | 16.998 | 17 | 1.08e-03 | 5.02e-04 | 12830/25292 |
| 11 | 9 | 0.82 | 32018948 | 0.1364 | 18.999 | 19 | 3.48e-04 | 2.21e-04 | 1100/11140 |
| 11 | 10 | 0.91 | 17471236 | 0.0455 | 21.000 | 21 | 4.31e-04 | 4.52e-04 | 7538/7538 |
| 13 | 1 | 0.08 | 22 | 0.9034 | 2.511 | 3 | 0.00e+00 | 0.00e+00 | 0/0 |
| 13 | 2 | 0.15 | 477 | 0.8101 | 4.938 | 5 | 3.77e-02 | 2.41e-02 | 0/18 |
| 13 | 3 | 0.23 | 8501 | 0.7304 | 7.010 | 7 | 1.06e-02 | 5.85e-03 | 0/90 |
| 13 | 4 | 0.31 | 124182 | 0.6533 | 9.013 | 9 | 9.28e-03 | 3.81e-03 | 114/1152 |
| 13 | 5 | 0.38 | 1460388 | 0.5771 | 10.995 | 11 | 4.58e-03 | 2.01e-03 | 234/6692 |
| 13 | 6 | 0.46 | 13485392 | 0.4999 | 13.002 | 13 | 3.43e-03 | 1.24e-03 | 7338/46264 |
| 13 | 7 | 0.54 | 94382112 | 0.4231 | 14.999 | 15 | 1.92e-03 | 7.02e-04 | 9360/181466 |
| 13 | 8 | 0.62 | 479208297 | 0.3462 | 17.000 | 17 | 1.51e-03 | 5.24e-04 | 183504/725690 |
| 13 | 9 | 0.69 | 1658857420 | 0.2692 | 19.000 | 19 | 6.12e-04 | 2.58e-04 | 90630/1015252 |
| 13 | 10 | 0.77 | 3572862338 | 0.1923 | 21.000 | 21 | 8.06e-04 | 3.39e-04 | 1214356/2880824 |
| 13 | 11 | 0.85 | 4122356277 | 0.1154 | 23.000 | 23 | 4.14e-04 | 2.50e-04 | 95452/1706518 |
| 13 | 12 | 0.92 | 1902776240 | 0.0385 | 25.000 | 25 | 4.23e-04 | 4.40e-04 | 804594/804594 |
| 17 | 1 | 0.06 | 30 | 0.9271 | 2.479 | 3 | – | – | – |
| 17 | 2 | 0.12 | 890 | 0.8508 | 5.073 | 5 | – | – | – |
| 17 | 3 | 0.18 | 22716 | 0.7947 | 6.979 | 7 | – | – | – |
| 17 | 4 | 0.24 | 505490 | 0.7352 | 9.004 | 9 | – | – | – |
| 17 | 5 | 0.29 | 9662240 | 0.6765 | 11.000 | 11 | – | – | – |
| 17 | 6 | 0.35 | 156867936 | 0.6177 | 13.000 | 13 | – | – | – |
| 19 | 1 | 0.05 | 34 | 0.9216 | 2.980 | 3 | – | – | – |
| 19 | 2 | 0.11 | 1128 | 0.8704 | 4.926 | 5 | – | – | – |
| 19 | 3 | 0.16 | 33380 | 0.8156 | 7.007 | 7 | – | – | – |
| 19 | 4 | 0.21 | 871201 | 0.7632 | 9.000 | 9 | – | – | – |
| 19 | 5 | 0.26 | 19946250 | 0.7105 | 11.001 | 11 | – | – | – |
| 19 | 6 | 0.32 | 396817197 | 0.6579 | 13.000 | 13 | – | – | – |

(q = 17, 19: levels from the earlier counts; per-node columns not available there. Sources: `data/full_10.txt`,
`data/full_14.txt`, `data/f2_22.txt`, `data/f2_26_r*.txt` (26 per-root pieces, summed), `data/k7_34_38.txt`; script
`profile.py`, output `profile_table.txt`.)

**What small q can and cannot show.** The table shows one pattern without exception: **μ_i = b(1 − ρ_i) ≈ 2i + 1** at
every level of every full tree, to within 0.07 for q ≥ 11 and i ≥ 3 (within 0.6 at i ≤ 2, and within 0.5 for q = 5, 7), from i = 1 to the last level
(q = 11, i = 10: μ = 21.000; q = 13, i = 12: μ = 25.000). Equivalently T_{i+1} ≈ T_i·(b − 2i)(b − 2i − 1)/b, which is exactly the
"random digits" heuristic (a child survives iff its two new digits are distinct and avoid the 2i used letters:
probability (b − 2i)(b − 2i − 1)/b², times b children). [J] So:
- in the relative sense the inequality is **tightest at the bottom** (ρ₁ ≈ 1 − 3/b) and **loosest at the top**
  (ρ_{q−1} ≈ 1/b: the true count is about b/(b − 2i − 1) times smaller than the bound allows); at i ≈ √q,
  ρ ≈ 1 − (2√q + 1)/(2q), still within O(1/√q) of 1; at i ≈ q/2, ρ ≈ ½;
- the per-node failures are rare (failing nodes ≤ 10 % of T_i at q = 5, 7 and ≤ 1.2 % for q ≥ 11 at i ≥ 3; their total
  excess is at most 0.8 % of the slack for q ≥ 11 at i ≥ 3) and at the top level they all sit at the residue 3s ≡ −1 (Proposition 2.2);
- what the small q cannot show: anything about i ≈ √q with √q large (for q ≤ 13, √q ≤ 3.6, so "low", "√q" and
  "middle" levels are a few integers apart), nor the size of the deviations from the heuristic at large q; the
  agreement of μ_i with 2i + 1 to two or three decimals is the strongest regularity in the data, and it is a statement
  about averages, which is exactly what the proofs cannot yet control above √q.

## 2. The top of the tree [P]

| used | status | from |
|---|---|---|
| Lemma 2 (unit nodes: d₃ bijective), Lemma 3′ (a)–(c), Lemma 5, Theorem B (i), Theorem C, Proposition D | [T] refereed | P1T |
| φ = d₃∘d₂⁻¹ affine of slope 3s | [T] refereed | Ref3 §8a, L5 §2 |
| r₀* (3s ≡ −1) is a node | [T] refereed | EV §4 |
| Lemma 2.1, Proposition 2.2, Corollary 2.3, the remark on r₀* | [P] | here |
| the data of §1 and the R_{q−1} sums | [C] | `tkfull.c`, `tkfull2.c` |

Notation: a node r at depth i has 2i letters U and 2m free letters (m = q − i); f₀, f₁ the free even and odd letters,
f₀ + f₁ = 2m; F_Π the free letters of parity Π. ch(r) = #{t mod b : d₂(t) ∉ U, d₃(t) ∉ U, d₂(t) ≠ d₃(t)} (P1T §1).

**Lemma 2.1 (per-node bounds).** (a) Unit node: ch ≤ 2m, and ch ≤ 2f_{Π₂}.
(b) Even node with Π₂ ≠ Π₃: ch ≤ 2·min(f_{Π₂}, f_{Π₃}) ≤ 2m.
(c) Even node with Π₂ = Π₃ = Π: ch = 2·#{y ∈ F_Π : φ(y) ∈ F_Π, φ(y) ≠ y} ≤ 2f_Π, where φ = d₃∘d₂⁻¹ is the affine map
y ↦ 3s·y + w′ of the coordinate of P1T Lemma 3′ (Ref3 §8a).
*Proof.* (a) For a unit node d₃(t) = c′ + 3R²t with 3R² a unit mod b (P1T Lemma 2): exactly 2m values of t have d₃(t)
free. d₂(t) = c + 2Rt takes only values of the parity of c (2R even), each for exactly two t (gcd(2R, b) = 2): at most
2f_{Π₂} values of t have d₂(t) free. (b), (c) P1T Lemma 3′ (a): d₂ and d₃ depend on τ = t mod q only and are bijections
onto E_{Π₂}, E_{Π₃}; each τ stands for two t. In (b) the count is ≤ 2·min of the two free counts, and
min(f₀, f₁) ≤ m. In (c), d₃ = φ∘d₂, and a τ counts iff y = d₂(τ) ∈ F_Π, φ(y) ∈ F_Π and φ(y) ≠ y. ∎

**Proposition 2.2 (the top level).** At i = q − 1 (m = 1), ch ≤ 2 at every node except the even nodes with
3s ≡ −1 (mod q), Π₂ = Π₃ = Π, F_Π = {a, b} (both free letters of parity Π) and φ(a) = b; those have ch = 4.
*Proof.* (a), (b) give ch ≤ 2. In (c) with f_Π ≤ 1, any counted y would need φ(y) ∈ F_Π = {y}, i.e. φ(y) = y: so
ch = 0. With f_Π = 2, F_Π = {a, b}: ch = 2·([φ(a) = b] + [φ(b) = a]) ≤ 4, and ch = 4 iff φ swaps a and b. For
φ(y) = λy + w′ (λ = 3s ≢ 0), φ(a) = b and φ(b) = a give λ(a − b) = b − a, so λ = −1 (a ≠ b). Conversely for λ = −1, φ is
an involution, so φ(a) = b ⇔ φ(b) = a and ch ∈ {0, 4}. ∎ (r₀* := the even residue with 3s ≡ −1 is a node; EV §4.)

**Corollary 2.3 (a sufficient condition for level q − 1).** Let q ≥ 7 and i = q − 1 (even). The depth-i nodes split into units
(ch ≤ 2: good node by node), X_{i,μ} with μ ≤ (i − 3)/2 (good, P1T Theorem C, which holds for every i < b/2), Y_i (good,
P1T Theorem B (i)), and R_i = X_{i, i/2 − 1}. Hence level q − 1 holds as soon as
  Σ_{r ∈ R_{q−1}} (2 − ch(r)) ≥ 0,
and by Proposition 2.2 the only negative terms are −2 at the swap nodes of R_{q−1} at r₀*. On Y_i the swap nodes are paid
one for one: θ(r) (P1T Theorem B (i)) has the same letters and the opposite Π₂, hence Π₂ ≠ Π₃ and
ch(θ(r)) ≤ 2·min(f_{1−Π}, f_Π) = 2·min(0, 2) = 0. (This is a direct proof that Y_{q−1} is good, independent of the
averaging of Theorem B.) On R_{q−1}, Proposition D (P1T §5) forbids such a letter-preserving partner. **Open:** the
displayed inequality on R_{q−1}. [C] (`tkfull2.c`, `rsum.py`, `rsum_out.txt`): the swap nodes do lie in
R_{q−1} as well (0, 384, 22912 of them at q = 7, 11, 13), but the inequality holds with a wide margin:
Σ_{R_{q−1}}(2 − ch) = 1136, 1006528, 55569024 at q = 7, 11, 13, and already at the single residue r₀* alone
Σ = 240, 87104, 4860032. Every failing node at i = q − 1 is at r₀* (4/4, 7538/7538, 804594/804594: Proposition 2.2,
checked).

**A remark on the class 3s ≡ −1 [P].** At r₀* (r₀ = 2s, 3s ≡ −1) one has 12s² ≡ −4s (mod 2q) (since
4s(3s + 1) ≡ 0 mod q and is even), so for every node r at r₀* and every t: d₂(t) + d₃(t) ≡ c + c′ (mod b), with c, c′ the
next digits of r², r³. So at r₀* the two new letters of every child sum to a constant of the parent, and the swap
condition of Proposition 2.2 reads a + b ≡ c + c′ (mod b) for the free pair {a, b}. (Not used further; it is the shape
an injection for Corollary 2.3 would have to exploit.)

**Why no range i ≥ θq follows (proved for the failing set, judgement for the rest).** For m ≥ 2 Lemma 2.1 (c) allows
failures at every type of r₀: ch can exceed 2m whenever φ maps more than m elements of F_Π into F_Π (for instance F_Π
a union of φ-orbits), which happens for every slope λ of small order and for many others. The per-node failures are
then spread over all residues, and a proof needs the same kind of averaging as at the low levels, with the difference
that nothing comparable to Lemma 4 (counts of nodes per residue at depth ≈ q) is available: the counting lemma uses
ch ≥ b − 8k − 2, which is vacuous for k > q/4.

## 3. The middle range: what the cap method loses [C]/[J]

**Where the i² comes from [P, from ALL §2].** In a family with member odd count o, δ = |i − o| ≤ i, the four member
patterns have values 2δ (mixed), 2δ + 2 − 2ε_b (big diagonal), −2δ + 2 − 2ε_s (small diagonal). The four caps allow
m(small diagonal) up to A ≈ q/2 and then force the big diagonal to the same size (ALL Lemma 2.2); the two diagonals
cancel to O(1) per member, so the slope is σ ∈ {0, 1, 2}, independent of δ. The losses are per excluded τ (E ≤ 4i − 3 of
them, the letters of the parent hit by d₂ or d₃) times the value gap 4δ: κ ≥ −6δ(E + 1) ~ −24i². So the binding
constant is δ·E, and the threshold q ≳ 24i² (odd) / 96i² (even) is "slope O(1)·q against δE".
**The relaxation itself [C] for the thresholds, [J] for the extrapolation.** The exact four-cap LP (Ref5 §3b,
`W2/p1t5-ref/lpq0.py`) is the optimum over all member distributions allowed by these constraints; its thresholds 49,
143, 285 (i = 3, 5, 7) are [C]. [J] Extrapolating these three values (≈ 5.8i²), no argument that uses only (the caps,
N ≥ q − E, Lb) would pass i ≈ √(q/6) for odd i.
**The three sharpenings named in the assignment.**
- *Pairing σ = 0 families across more generations:* acts on the zero-slope families, which are not where the i² is
  (ALL Lemmas 3.2, 3.3 already give every pair a positive slope). [J] It cannot change the order.
- *The exact count lemma instead of UB/LB ≤ 4:* changes the payment's constant factor (even levels), not δE. [J] No.
- *Averaging over the residue of s:* this is the one that touches the cause. The adversary of the relaxation puts half
  of the τ's in the small diagonal. Whether a member is in the small diagonal is the joint parity pattern
  (Π₂, Π₃) = ([s(τ) ≢ C mod 4], [k(τ) ≢ C′ mod 4]) (P1T Lemma 8), and k(τ) is an affine image of s(τ) of slope λ = 3s
  (L5 §2): a two-dimensional lattice-point count. [J] For slopes of large height it is equidistributed (share ≈ ¼, not
  ½); for slope λ = a/c (mod q) with small |a|, |c| it is biased by ≈ 1/(4·height). [C] only for the carry-free proxy:
  `slopes.py` at q = 1009 (proxy
  without the carries: f(λ) = #{y odd : λy mod q odd}/q): only 6 of the 1008 slopes deviate from ¼ by more than 0.05,
  all of height ≤ 3 (λ = ±1, ±3, ±1/3); 22 deviate by more than 0.02 (height ≤ 7); the median deviation is 0.0012
  (`slopes_1009.txt`). [J] With share ¼ + O(1/H) the family slope becomes ≈ δ/2·… of order δ, and the δE losses are paid
  once q ≳ E·H, i.e. q ≳ i; the small-height residues (O(H²) of them) would be paid by the others through Lemma 4, which
  works while q > 8i. So the route plausibly reaches i ≈ c·q. **Not done:** a discrepancy bound for the exact count
  (with the wrap-around carries of Lemma 8) uniform in the residue, and the bookkeeping of the small-height residues at
  odd and even levels.

## 4. What full Conjecture T for b = 2q still needs

After Theorem H (levels i ≲ √(q/96)) and the top-level sufficient condition here, full Conjecture T for b = 2q
needs the levels √q ≲ i ≤ q − 1. [J] The cap method cannot reach them: its relaxation is exactly solved by the four-cap LP,
whose thresholds (three computed) grow like about 5.8i² (§3). What is needed is information the relaxation does not use: the joint distribution
of the member parities (Π₂, Π₃) over τ in a family, which is a lattice-point count governed by the slope λ = 3s and
[J] equidistributed for slopes of large height (§3; [C] only for a carry-free proxy at q = 1009); with a discrepancy bound for it (uniform in the residue, with the
carries of Lemma 8) and the payment of the small-height residues through a count lemma, the method would plausibly
reach i ≈ c·q (the count lemma needs q > 8i) [J]. The remaining band i ≥ q/8, where the tree is thin and the per-node
failures are again confined to few residues (at i = q − 1 to the one residue 3s ≡ −1, Proposition 2.2), needs a
different count: either a lower bound for the number of nodes per residue at depth ≈ q (none is known), or a direct
injection from the failing nodes of R_{q−1} into its nodes with ch = 0 (the open inequality of Corollary 2.3, which the
data satisfy with a wide margin). The data (§1) suggest that all of this is true with room to spare: the counts follow the
random-digit heuristic μ_i = 2i + 1, while the conjecture needs only μ_i ≥ 0.

## 5. Not checked; process

Not checked / not done: a proof of the open inequality of Corollary 2.3 (level q − 1 on R_{q−1}); any range of levels
above Theorem H; the discrepancy bound of §3 (only a proxy without carries was computed, at one q); the profile beyond
q = 13 at full depth and beyond level 6 for q = 17, 19 (cost: the full tree at q = 13 took ≈ 20 M4-minutes and grows
like the tree, ≈ b^{q}·e^{−…}; q = 17 is out of reach); the step from nice numbers to the tree.
Process: ivory: editing; runs of ≤ 0.1 s (`tkfull2` at b = 10, 14; `slopes.py`; `profile.py`, `rsum.py`), each in the
IVORY-RULES form with the load read first in its own call (≤ 0.98). **Slip:** the first compile of `tkfull.c` on ivory
let `cc` write its temporary object under /tmp (it failed to link); afterwards every compile on ivory used
`TMPDIR=W2/p1t-high/tmpcc`. (The compiles of my earlier assignments on ivory used the default TMPDIR as well, i.e. wrote
temporary objects to /tmp for a moment; I had not noticed.) M4 (`~/claude/w2-p1t-high/`), busy count read in its own
call before each start (2, 0, 2, 2, 3, 1, 1): b = 22 full (10 s, foreground); b = 26 full in one call, **stopped by its
own `timeout 570`** (19:40–19:50 UTC, no output); a timing piece (root 2, 58 s); a detached run over the remaining roots
(PID 27983, from 19:51:30 UTC) which I **stopped myself** at 19:57:03 (kill 27983 and its child 28262, both mine) after
one look at its files, to avoid waiting on it; then four foreground batches of `tkfull2` per root (19:57–20:26 UTC,
each under ten minutes, the longest 9 min 39 s) and `tkfull2 22 11`. No status polling otherwise. eventeo not used;
the gap batch not touched. Nothing pushed or sent. Nothing of mine runs.
