# Referee report on W2/P1T-LEVEL3.md (level 3 of Conjecture T for b = 2q)

*One referee agent of this program, working alone, 2026-12-23 (first `date -u` of this work: 17:31:37 UTC). Folder
`W2/p1t3-ref/`; M4 directory `~/claude/w2-p1t3ref/`. Nothing in `W2/P1T-LEVEL3.md`, `W2/p1t/` or the first report was
changed. Labels: **proved here**, **verified by computation**, **read**, **my judgement**.*

## Verdict per item

| item | verdict |
|---|---|
| 1 Statements, chain to T₄ ≤ (b − 6)T₃ | proved as stated, with two wording repairs (R1 notation clash n₁₁; R2 "depends only on parities") |
| 2 Parent flip θ, n₀ᵧ = n₁ᵧ | proved as stated, once n_xy is read per (r₀, w₁) (R1) |
| 3 Lb ≤ L | proved as stated |
| 4 Family bounds (Step 3), Lemmas | proved as stated; the cap (q + 1)/2 is attained (both m₁₁ and m₀₀) in the data |
| 5 Summation, threshold 79 | proved as stated; all 24 classes recomputed, every coefficient agrees |
| 6 Primes below 79 | verified by my own count, full agreement, 5 ≤ q ≤ 199 |
| 7 Proof's inequalities on data | no violation at any of the 44 primes 5 ≤ q ≤ 199 |
| 8a 2q² judgement | **wrong as stated** (Lemma 6 does not fail at 2q²); repaired: the proof carries over, level 3 for b = 2p² proved here for p ≥ 13, counts for p = 5, 7, 11 (R4) |
| 8b levels ≥ 5 judgement | partly wrong: the parent flip exists at every odd level (also 7), it is missing at every even level ≥ 6 (R5) |
| 8c non-quasi-polynomial | overstated: only degrees ≤ 4 and periods dividing 24 were tested (R6) |
| 9 Record | nothing of TB.4 restated as new or contradicted; two sentences below |

**Theorem E as it stands after this reading (proved; my check of every step).** For every prime q ≥ 79 and b = 2q,
Σ_{r ∈ R₃(b)} (Lb(r) − 6) ≥ 0, hence Σ_{r ∈ R₃(b)} (L(r) − 6) ≥ 0 (R₃ is good), hence T₄(2q) ≤ (2q − 6)·T₃(2q).
**Level 3 for b = 2q:** T₄(2q) ≤ (2q − 6)·T₃(2q) for every prime q ≥ 5 (q ≥ 79 by Theorem E; 5 ≤ q ≤ 73 by exact count,
recounted here; both ways for 79 ≤ q ≤ 199). With TB.4 (levels 1, 2, 4): T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i) for
k ≤ 5, every prime q ≥ 5.

**Added by this referee (proved here, §8a; not yet refereed itself).** For every prime p ≥ 13 and b = 2p²:
T₄(b) ≤ (b − 6)·T₃(b); for p = 5, 7, 11 by exact count (b = 50, 98, 242, verified by computation). With TB.4 levels 1,
2, 4 for 2p², the product bound to k ≤ 5 holds for b = 2p² as well.

## 1. Statements and the chain

Read in the report and TB.4 (`W2/P1-CONJECTURE-T.md` §1–§5): node, letters U, r₀, children, L = b − ch (§1); unit and
even nodes (Lemma 1); R₃ = all even depth-3 nodes (Theorem C at i = 3: m ≥ (i − 1)/2 = 1 is every even node); Π₂, Π₃
(Lemma 3′); special r₀ = 2s with 3s ≡ 1 (mod q) (one residue mod 2q). The level-3 report defines: the family F(p) of an
even depth-2 parent p, its letters W = (s₀, s₁, k₀, k₁), x = Π₂(p), y = Π₃(p), w₁, o = w₁ + x + y (Step 3 header); N,
n₁₁, n₀₀ as counts of surviving τ = t mod q (Step 1); Lb (Step 2); E (Step 3 (a)); Φ (Step 4); n_xy (Step 5). All are
defined. Theorem E's quantifiers are complete (every prime q ≥ 79, b = 2q).

**Re-derived (proved here).** T₄ = Σ_{depth-3 r} ch(r) = Σ (b − L(r)) = b·T₃ − Σ L, so T₄ ≤ (b − 6)T₃ iff
Σ_{all} (L − 6) ≥ 0 iff Σ_{R₃}(L − 6) ≥ −Σ_{unit}(L − 6). TB.4 Lemma 2 (every depth i ≥ 1, b = 2q, q ≥ 5; it needs only
that 3r₀² is a unit mod b and that the 2i letters are distinct) gives L ≥ 6 at unit depth-3 nodes, so the right side is
≤ 0: used within its proved range. The chain Theorem E ⇒ Σ_{R₃}(L − 6) ≥ Σ_{R₃}(Lb − 6) ≥ 0 ⇒ level 3 is correct.

**R1 (notation, required).** The report uses n₁₁, n₀₀ in Steps 1–4 for *members* of one family (counted by τ) and
n_xy in Step 5 for *parents* with residue r₀. Write m₁₁(p), m₀₀(p) for the former. In Step 5 define
n_xy(r₀, w₁) = #{even depth-2 nodes p : p ≡ r₀ (mod b), w₁(p) = w₁, (Π₂(p), Π₃(p)) = (x, y)}; the three displayed sums
are over these classes. This is what the proof uses (the table depends on w₁), and it holds because θ preserves W.
**R2 (wording).** "Lb depends only on parities" should read "Lb depends only on the parities of the six letters, on
(Π₂, Π₃) of the node, and on whether r₀ is special".

## 2. The parent flip (proved as stated)

Checked line by line. θ(p) = p + 2q² (mod b²) is TB.4 Theorem B (i) at i = 2 (h = 2^{i/2}q^i = 2q², 2i = 4 < b), whose
Y₂ is the set of all even depth-2 nodes (every even node is ≡ 0 mod 2). By Lemma 5: θ(p) is a node, b | h so r₀ is kept,
the letters W are kept (hence w₁), v₂(h(2R + h)) = 2 = i so Π₂ flips, v₂(h(3R² + 3Rh + h²)) ≥ 3 > i so Π₃ is kept.
θ is injective on ℤ/b² and maps the set into itself, so it is a bijection of the even depth-2 nodes with fixed (r₀, W)
that exchanges the classes (0, y) and (1, y): n₀ᵧ(r₀, w₁) = n₁ᵧ(r₀, w₁) for every r₀ and w₁. The objects counted are
**depth-2 parents, by their own (Π₂, Π₃)**, i.e. by the parities of their children's new letters s₂, k₂; θ says
nothing about the children individually and the proof does not need it: it only needs that the family bound of the
table is a function of (special(r₀), w₁, x, y). Proposition D concerns R_i with i ≥ 3; at depth 2 there is no
residual set (Theorem B covers all even nodes), so it does not block θ.

Step 1 (members t and t + q): Lemma 5 with h = q·b² = 4q³: q³ | h, b | h, v₂(h(2R + h)) ≥ 4 and
v₂(h(3R² + 3Rh + h²)) ≥ 4, both > 3: same letters, same parities; survival depends only on τ (Lemma 3′ (a) at depth 2).
Correct; verified at every family (column step1viol = 0).

## 3. Lb ≤ L (proved as stated)

Re-derived case by case from TB.4: Π₂ ≠ Π₃: Corollary 4, L ≥ 2·max(e, o). Π₂ = Π₃ = Π with u = |U ∩ E_Π| (u = e for
Π = 0, u = o for Π = 1; e ≥ 2 always as s₀, k₀ are even, so u ≤ 1 forces Π = 1): u ≥ 3: L ≥ 2|S| = 2u; u = 2: Lemma 6
(covers special nodes); u ≤ 1, not special: |C| = 1 (Lemma 3′ (c)), L ≥ 2; u = 1, special: C = ℤ/q gives L = b, C = ∅
gives |S| = |K| = 1 and S ≠ K (a τ in S ∩ K would have d₂ = d₃ = the odd letter, i.e. lie in C), so L ≥ 4; u = 0,
special: L ≥ 0. The list of Lb − 6 values in Step 2 is right (I recomputed every entry: o = 0: +6 / −4 / −6;
o = 1: +4 / −4 / −2; o = 2: +2, 0 for (1,1); o = 3: 0; o = 4: +2, 0 for (0,0); o ≥ 5 impossible).
**Verified by computation:** Lb ≤ L at every even depth-3 node, every prime 5 ≤ q ≤ 199 (column Lbviol = 0), and the
identities Φ = 6N − 10m₁₁ (o = 0), 4N − 8m₁₁ (o = 1), 6N − 12m₁₁ / 4N − 6m₁₁ (special) hold exactly at every family
(phiexactviol = 0).

## 4. Family bounds (proved as stated)

Step 3 (a): a τ dies iff s₂ ∈ W, k₂ ∈ W or s₂ = k₂; τ ↦ s₂, τ ↦ k₂ are bijections onto E_x, E_y (Lemma 3′ (a) at depth
2), so the first two conditions remove |W ∩ E_x| and |W ∩ E_y| values; the collision removes one value if x = y and r₀ is
not special, none or all if special (Lemma 3′ (c)). So N ≥ q − E, E as stated, with the alternative N = 0 for special
r₀, x = y. E's maximum is 9 (w₁ = 0, (0, 0), not special). The alternative N = 0 occurs (verified by computation:
emptyspecial = 1 or 2 at most q, e.g. b = 22, parent P = 118, r₀ = 8); the report's (b) covers it.
Step 3 (c) (the cap): Lemma 8 (i = 2) gives Π₂(member) = 1 iff s₂ ≢ C (mod 4), C = ⌊P²/b²⌋; C ≡ c ≡ x (mod 2)
(b even), so s₂ ≡ C or C + 2 (mod 4); the q values of parity x in [0, 2q) split (q + 1)/2 and (q − 1)/2 between the two
classes mod 4 (2q ≡ 2 mod 4). Hence m₁₁ ≤ #{Π₂ = 1} ≤ (q + 1)/2 and likewise m₀₀. Proved. **Attained?** (verified by
computation) m₀₀ = (q + 1)/2 occurs (e.g. q = 11, 19, 59) and m₁₁ = (q + 1)/2 occurs (q = 79, 103, 163, 167, 199): the cap is
sharp at some primes, so Step 3 (c) cannot be improved uniformly by this counting alone.
The lemmas used (TB.4 Lemmas 2, 3′, 5, 6, 8, Corollary 4, Theorem B (i)) are refereed there (`W2/REFEREE-P1T.md`);
I re-read Lemma 6 and Lemma 8 and agree (and Lemma 6 holds more generally, §8a).

## 5. The summation (proved as stated)

I enumerated all 24 classes (special or not) × (w₁ = 0, 1, 2) × (x, y) and recomputed each bound
α(q − E) − βA, A = (q + 1)/2, with (α, β) = (6, 10), (4, 8), (6, 12), (4, 6) for o = 0, 1 (non-special, special),
Φ ≥ 2(N − m) ≥ 0 for o = 2, 4 and Φ ≥ 0 for o = 3. Every table entry agrees: q − 59, −20, q − 3, −32, q − 9, q − 11,
q − 11, −54, q − 19, q − 27; the rows marked ≥ 0 are ≥ 0. With n₁₀ = n₀₀ and n₀₁ = n₁₁ (§2):
not special, w₁ = 0: (q − 59 − 20)n₀₀ + (q − 3 − 20)n₁₁ = (q − 79)n₀₀ + (q − 23)n₁₁; w₁ = 1:
(q − 41)n₀₀ + (q − 9)n₀₁ + (≥ 0)n₁₁; w₁ = 2: all rows ≥ q − 11; special, w₁ = 0: (q − 73)n₀₀ + (q − 19)n₀₁;
special, w₁ = 1: (q − 27 + q − 9)n₀₀ + … ≥ 0 for q ≥ 27; special, w₁ = 2: ≥ 0 for q ≥ 9. The binding inequality is
the pairing of a non-special (0,0) parent with all-even letters (bound q − 59) with its θ-image (1,0) (bound −20):
q ≥ 79. **Verified by computation** (`W2/p1t3-ref/table.py`, output `table_out.txt`: the 24 bounds and the six class
sums as linear forms in n₀₀ = n₁₀ and n₀₁ = n₁₁, recomputed from E, A and the Lb − 6 values): all coefficients ≥ 0 for
every prime q ≥ 79 and not for q = 73; for 2p² (§8a) from p = 13 on. Since n_xy ≥ 0, each class sum is ≥ 0 for q ≥ 79, and summing over r₀ gives Σ_{R₃}(Lb − 6) = 2ΣΦ ≥ 0.
**Verified by computation:** the per-class combinations hold on data at every prime 5 ≤ q ≤ 199 (combviol = 0), and
every r₀'s ΣΦ is ≥ 0 at every such q (negr0 = 0), also below 79 where the proof does not guarantee it.

## 6. Recount (verified by computation)

My program `W2/p1t3-ref/ref3.c` (written for this reading; not derived from `lev3.c`, `tk.c`, `famcheck.py`, `rcount.c`)
enumerates the depth-2 nodes P < b², their children P + t·b² and, for each depth-3 node, its b children r + u·b³; mode D
computes every child's square and cube mod b⁴ by direct 128-bit products, mode I by exact addition of 2r·b³ and 3r²·b³
mod b⁴ (an identity; D and I agree at b = 10, 14, 22, 26, 50 and 146). It computes T₂, T₃, T₄, units, R₃, Σ(L − 6),
Σ(Lb − 6) (my own implementation of Step 2), and per family every check of Steps 1–5.
Runs: ivory (full IVORY-RULES form, load ≤ 0.55): b = 10–46, 50, 98 (0.8 s). M4 (`run_m4.sh`, one process, nice 19,
PID 87353, started 17:35:08 UTC): mode D for every prime 5 ≤ q ≤ 73, mode I for every prime 79 ≤ q ≤ 199, mode I for
b = 242, 338. Outputs `W2/p1t3-ref/m4out/out_D_5_73.txt`, `out_I_79_199.txt`, `out_2q2.txt`; comparison
`compare.py`, output `compare_out.txt`.
Agreement: T₃, T₄, (b − 6)T₃ − T₄, units, Σ(L − 6) on units and on R₃, |R₃|, Σ(Lb − 6) on R₃ equal `lev3_5_149.txt` at
every one of its 33 primes (0 mismatches); T₂, T₃, T₄ equal TB.4's `m4out/tk_3_200_K4.txt` and the first referee's
`p1t-ref/m4out/r_3_200_K4.txt` at every b = 2q ≤ 200 and at b = 50, 98. The inequality itself, T₄ ≤ (b − 6)T₃, holds at
every prime 5 ≤ q ≤ 199 (column ok = 1; smallest excess 357 at q = 5), and R₃ is good at every one of them (Σ_{R₃}(L − 6) > 0; with q ≥ 79 this also settles the
first referee's open statement for every q ≥ 5). Mode D and mode I give identical output files at b = 10, 14, 22, 26, 50
(`ivory_D.txt`, `ivory_I.txt`) and the same line at b = 146.
How the report's counts were validated against the first report's: the report says its T₃, T₄ equal `tk` for q ≤ 97;
I confirm this independently (my counts equal both `tk` and `rcount`, and `lev3` at all 33 primes).

## 7. The proof's inequalities on data (verified by computation)

At every prime 5 ≤ q ≤ 199 (44 primes, 25 of them ≥ 79), at every even depth-2 parent and every r₀: Step 1 (t, t + q
same letters, parities, Lb, survival), Lb ≤ L, N ≥ q − E (or N = 0 for special x = y), m₁₁, m₀₀ ≤ (q + 1)/2, Φ ≥ the
table bound (or N = 0), θ(p) a node with the same letters, opposite Π₂, same Π₃, n₀ᵧ = n₁ᵧ per (r₀, w₁), the per-class
combinations, ΣΦ ≥ 0 per r₀. No violation of any. No counterexample.

## 8. The judgements

**8a. 2q² (the report's obstruction is wrong in one of its three points; the proof carries over).** The report says
Lemma 6 "can fail when C = ∅ and S = K: two letters exchanged by d₃∘d₂⁻¹". It cannot (proved here):

*Lemma 6 for b = 2Q, Q = p², p ≥ 5 prime.* Let r be an even node (p ∤ s, TB.4 §4a), Π₂ = Π₃ = Π, U ∩ E_Π = {α, β}.
In the coordinate y = (z − c)/2 mod Q on E_Π, d₂(τ) ↔ y = 2sτ and d₃ = φ∘d₂ with φ(y) = 3s·y + w′ (mod Q),
w′ = (c′ − c)/2, 3s a unit mod Q. If S ≠ K, |S ∪ K| ≥ 3. If S = K, φ maps {α, β} to itself. If φ fixes both, both
preimages lie in C, so |C| ≥ 2; C is the solution set of a linear congruence mod p², so |C| ∈ {0, 1, p, p²}, hence
|C| ≥ p ≥ 5 and L ≥ 10. If φ swaps them, (3s + 1)(y_α − y_β) ≡ 0 (mod p²) with y_α ≢ y_β, so p | 3s + 1, so
p ∤ 1 − 3s (else p | 2): the node is not p-special and |C| = 1; then TB.4's argument applies (τ_c ∉ S gives three
elements; τ_c ∈ S makes d₂(τ_c) a fixed point of φ in {α, β}, impossible for a swap). So L ≥ 6. ∎
**Verified by computation:** no even depth-3 node with Π₂ = Π₃, u = 2, L < 6 at b = 50, 98, 242, 338 (L6fail = 0).

*Level 3 for b = 2p² (proved here; not yet refereed).* Put Q = p², A = (Q + 1)/2, call r₀ = 2s **p-special** if
p | 1 − 3s (p residues r₀ mod 2Q). Every step of the report goes through with q replaced by Q, except the collision count:
- Lb ≤ L with "special" := p-special: the cases of §3 hold (u ≤ 1 non-special: |C| = 1 as 2s(1 − 3s) is a unit mod Q;
  u = 1, p-special: |C| ≥ p gives L ≥ 10, C = ∅ gives |S ∪ K| = 2 by the argument of §3; u = 2: the lemma above).
  TB.4 §4a supplies Lemmas 2, 3′ (a), (b), 5, Corollary 4, Theorem B for 2p²; Lemma 8 needs only b ≡ 2 (mod 4).
- Step 1 with h = Q·b² (Q³ | h); Step 3 (a): E = |W ∩ E_x| + |W ∩ E_y| + [x = y]·(1 if not p-special, p if
  p-special), or N = 0 (when |C₂| = Q); Step 3 (c): m₁₁, m₀₀ ≤ A; θ(p) = p + 2Q² (Theorem B (i) for 2p²).
- Table, non-p-special rows: those of the report with q → Q. p-special rows: (0,0), w₁ = 0: 6(Q − 8 − p) − 12A =
  −54 − 6p; mixed, w₁ = 0: Q − 19; (1,1), w₁ = 0: ≥ 0; (0,0), w₁ = 1: 4(Q − 6 − p) − 6A = Q − 4p − 27 (or 0); mixed,
  w₁ = 1: Q − 9; o ≥ 2 otherwise: ≥ 0.
- Sums per (r₀, w₁): non-p-special (Q − 79)n₀₀ + (Q − 23)n₁₁, (Q − 41)n₀₀ + (Q − 9)n₀₁, ≥ 0; p-special, w₁ = 0:
  (Q − 6p − 73)n₀₀ + (Q − 19)n₀₁; w₁ = 1: ≥ (min(Q − 4p − 27, 0) + Q − 9)n₀₀ ≥ 0 for p ≥ 7. All ≥ 0 once
  p² − 6p − 73 ≥ 0, i.e. **p ≥ 13**.
Hence T₄(2p²) ≤ (2p² − 6)T₃(2p²) for every prime p ≥ 13. **Verified by computation** for p = 5, 7, 11:
b = 50: excess (b − 6)T₃ − T₄ = 436344; b = 98: 4466241; b = 242: 82162073; also b = 338 (p = 13): 233431172. Every check of §7
(with p-special and the collision term p) passes at b = 50, 98, 242, 338. Of the report's three listed facts, the
unique collision and "special = one residue" do change (p special residues, collision sets of size p), and the change
costs only the −6p and −4p above; Lemma 6 does not change.

**8b. Levels ≥ 5 (partly wrong).** The parents of R_i for odd i ≥ 3 are exactly the nodes of Y_{i−1} (proved here: a
child has m ≥ (i − 1)/2 iff its parent is ≡ 0 mod 2^{(i−1)/2}, since 2^{(i−1)/2} | b^{i−1}), and Theorem B (i) flips Π₂
on Y_{i−1} keeping Π₃ (cube valuation ≥ 3(i − 1)/2 > i − 1). So the parent flip exists at **every odd level**, level 7
included; the report's "levels 6 and 7 … would have to be paired some other way" is wrong for 7. For even i ≥ 6 the
parents of R_i = X_{i, i/2−1} lie in X_{i−1, i/2−1} ⊂ R_{i−1}, locked by Proposition D: the flip is missing at every even
level ≥ 6. Whether the family bounds close at odd i ≥ 5 (2i letters, more deficit classes u < i) is open; the report's
"natural next target: level 5" is reasonable (my judgement).

**8c. Non-quasi-polynomial (overstated).** `qpoly.py` (read) fits degrees 2, 3 (T₂) and 3, 4 (T₃) through the first
d + 1 primes of each class mod M ∈ {1, 3, 4, 8, 12, 24} and finds wrong predictions. That refutes only these degrees and
periods, and a fit through the *smallest* primes cannot refute eventual (quasi-)polynomiality from some q₀ on. I added
the tail test (`W2/p1t3-ref/qtail.py`, output `qtail_out.txt`, the first report's `tk` data to q = 293): fits through
the d + 1 *largest* primes of each class, degrees 2–4 (T₂) and 3–5 (T₃), periods 1, 3, 4, 8, 12, 24, predict none of
the next smaller primes (0 correct of 3–26 per case). Repair (R6): "T₂(2q), T₃(2q) are not polynomials of degree ≤ 3 (resp. ≤ 4) on any residue class of q modulo a
divisor of 24 [V]"; the general claim "not quasi-polynomials" is my judgement only (plausible: the counts involve the
carries ⌊r²/b^j⌋).

## 9. Wording and the record

Nothing of TB.4 is restated as new: Lemmas 2, 3′, 5, 6, 8, Proposition D, Theorem B are cited as P1T's; the new parts are
Step 2's Lb (a case table assembled from TB.4's lemmas), Step 3 (c) (new, short), Step 5 (the use of θ at the parents,
new) and the summation. Nothing contradicts TB.4 or its referee: TB.4's judgement that a proof must compare nodes with
different letters is borne out (θ-paired families have members with different letters), and TB.4's finding that the
crude per-member bounds fail family by family (q = 29, 31) is consistent, since the new proof pairs families across θ.
Repairs: R1, R2 (§1), R4 (§8a), R5 (§8b), R6 (§8c). None of them touches the proof of Theorem E.

**Two sentences for P1 of `PUBLIC/OPEN.md`:** "Level 3 of Conjecture T, T₄(b) ≤ (b − 6)·T₃(b), holds for every base
b = 2q with q ≥ 5 prime (ours: a written proof for q ≥ 79, refereed once, not in Lean; exact counts for 5 ≤ q ≤ 73,
recounted independently to q ≤ 199), so T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i) for k ≤ 5; for b = 2q² the referee wrote a
proof for q ≥ 13 (with exact counts at q = 5, 7, 11) that has not itself been refereed. Conjecture T remains open at
every level i ≥ 5 for these bases and at every level for every other composite base that is not a prime power."

## 10. Not checked; process

Not checked: the step from nice numbers to the tree; TB.4's lemmas beyond re-reading 6 and 8 (refereed there);
`lev3.c` and `famcheck.py` code (compared by output only); levels ≥ 5; b = 2p² beyond p = 13 by computation.
Process: ivory: every compile and run in the full IVORY-RULES form, load read first (≤ 0.55); all runs under 2 s; nothing under /tmp.
M4: busy count read in a separate call before each start (3 before the compile and an 8-second foreground timing run
of `ref3` on b = 146, 194; 2 before the detached run, PID 87353); compiles under nice 19. Rules not followed: none
known.
