# C4QD: conjecture 4, the counting statement (Q_S): assessment and design

Brief: `W3/BRIEF-C4QD.md`. Files: `W3/c4qd/`. Labels: [P] proved here in writing, [L] cited with its place,
[J] judgement or model, [C] computed (script and output named). Notation of `W3/C4-Q.md` §1 and §3 throughout.

## State and next step

- (05:51 UTC) Started; read the brief, `TOOLS/IVORY-RULES.md`, `W3/C4-Q.md` whole, the referee's verdict table and
  defects (`W3/C4-Q-REFEREE.md` §§1–2), `W3/C4-REFUTE.md` §§0–2, 6.1, 8, the pinned `conj4` (`Statements.lean` 112–122),
  EXPERIMENTS C4.5, C4.6, TB.13, TL.5, TL.6 and the TL.6 notes (`contrib/lumen/all-tails/NOTES.md`).
- (06:00 UTC) Step 0 done: (Q) for infinitely many bases does NOT refute the pinned statement (§1).
- (06:09 UTC) Structure lemmas written and checked on the M4 (§3, §6); design and verdict written (§7, §8).
- **Finished** (06:11 UTC). Verdict: the continuation condition of the kill criterion is NOT met (§8).

## Running processes

**None.** On the M4 (folder `w3-c4qd`): driver `run_tree.sh` PID 73590, started 06:01:50 UTC, marker `tree.done`, ended
by itself before 06:04:23 UTC (one look); the other runs were foreground calls under `timeout` (§6). Nothing ran on ivory.

## 0. Result in short

1. **[P, from the pinned text] Step 0: (Q) decides nothing about conjecture 4.** The pinned bound
   C·b^k·(1 + M^(2−δ) + Z) pays for the output Z, and an all-pass rectangle has Z = |X|·|Y|: a yes to (Q) contradicts
   nothing. (Q) is a NECESSARY condition for a pointwise reduction from Orthogonal Vectors (Lemma R [L]); a refutation
   needs the Orthogonal Vectors conjecture and a sampler (Proposition E with Theorem I [L]), which (Q_S) does not give.
   The brief's sentence "would decide it without any hardness assumption" is not true of the record (§1).
2. **[P] Structure on Proposition F's families (§3).** The s low digits of y² (and of y³) for y ∈ F_y are the s
   base-b digits of the fraction w/P^s, w = Q^(−s)y² mod P^s (Lemma D): the suffix tree has branching P, not b; each
   label splits as (offset c ∈ [0, Q), fixed by the parent) + Q·(quotient a ∈ [0, P), set by the new P-adic digit of y).
   P = 2 forces a repeat in every E(y) (Y_Z = ∅); P = 3 forces y ≡ 2 (mod 3) and its cube labels carry no free
   digit. Inside a block of K levels above level K the labels are affine in the new digits (Lemma BL), the analogue
   of TL.6's W = C(x) + (2a, 3a²)z. At e = 0, s even, the prefix square list is the s-digit expansion of the integer
   P^(3s)·j² (Lemma X2). No product set of duplicate-free tuples carries one entry in the model (Lemma PB).
3. **[C] The suffix tree follows the model (§6).** Exact counts of η mod P^d with 2d distinct labels, P = 3 at seven
   bases (57 ≤ b ≤ 150, to d = s) and P = 5 at three: after the forced level 0 (ratio 1/3, resp. 3/5) the ratio to the
   model P^d·(b)_(2d)/b^(2d) freezes (0.40–0.56 for P = 3, 0.68–0.72 for P = 5), as ρ_d does in TL.6. No forced
   repetition beyond level 0 shows.
4. **[J] Design (§7): five lemmas, three of them open.** The suffix half needs a P-adic tail law (L2, method: TL.6
   transferred, complete Gauss and cubic sums modulo P^m in place of Proposition TV, Lemma BL in place of the linear
   structure; obstacle: the survival bound needs P above an absolute constant, and the early levels sit on P-adic
   grids) and a window count (L3, method: Weyl sums against one interval per digit after a block design of Z;
   obstacle: major arcs from the divisibility of the coefficients). The prefix half (L4) has NO method: at least
   3s/2 of its 2s labels have no free digit, [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): read "no method in the record that reaches a positive proportion of the labels": the record has top-digit methods (SL.3, `W2/P4T2-BAND-JOINT.md`; the WeylTop sums of LEAN610.6; C10.0/EX.12), which reach about (ln b)³/ln ln b labels or stop at a band of leading digits; referee §3. The same reading applies to "no method" throughout §§0, 5, 7, 8.] the only distinctness counter in the record is the tail-tree recursion,
   and product targets cannot work (Lemma PB).
5. **Verdict:** the line does not meet its continuation condition (three open lemmas, one with no method). [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): "no method in the record that reaches a positive proportion of the labels", referee §3.] It also
   does not meet the closing condition literally (no forced repetition empties every family; one lemma, not three,
   lacks a method). With step 0, I recommend closing: even a proof of (Q_S) would not bear on conjecture 4. Paragraph
   for the record in §8.

## 1. Step 0: the logic, with exact citations

- **The pinned statement** (`Z12/src-df752ab/.../Statements.lean` lines 116–122 [L]): `conj4` = there are δ > 0, a RAM
  program and C, k such that for every b ≥ 2 and valid X, Y (`JoinInput`), the program lists the passing pairs at cost
  at most C·b^k·(1 + max(|X|, |Y|)^(2−δ) + Z), Z = |`joinOutput`|. `W3/C4-REFUTE.md` §2 [L]: no artifact of the
  model helps either side; a refutation may assume δ ≤ 1.
- **Why (Q) does not contradict it.** On an all-pass rectangle Z = |X|·|Y| ≥ M², so the allowed cost is at least
  C·b^k·M²: the trivial join (M² tests of poly(b) each, `W3/C4-REFUTE.md` §2) meets it. Output size alone contradicts
  nothing, at any exponent and any range of M against b. [P]
- **What (Q) is.** `W3/C4-REFUTE.md` §6.1, Lemma R [L, refereed, C4.4]: a pointwise reduction u ↦ x_u, v ↦ y_v with
  "passes iff orthogonal" contains an all-pass rectangle of sides 2^⌊d/2⌋, 2^⌈d/2⌉; with b ≤ poly(d) these are
  ≥ 2^(b^c). So (Q) "yes" is necessary for such a reduction, and §8 there [L] calls it "the narrowest open statement" of
  the refuting ROUTE, adding "Nothing here, and nothing in C4.1, bears on `conj4` itself".
- **What would refute the pinned statement.** Unconditionally: a lower bound for a problem in P on a word RAM above
  input-plus-output size, which no known technique gives [J]. Conditionally: Proposition E plus Theorem I of
  `W3/C4-QS.md` §1 [L, refereed, C4.5 report 2]: E and `conj4` together contradict the Orthogonal Vectors conjecture.
  E asks for samplers of success 2^(−o(b)) at b = O(d) placing prescribed markers; (Q_S) is a pure count and is far
  weaker. Under two modelling assumptions E fails on every separated family (`W3/C4-QE.md`, C4.5 report 4 [L]).
- **(Q_S) ⇒ (Q)** is Corollary P′ of `W3/C4-Q.md` §3 [L, referee: proved as stated].

## 2. (Q_S) written out

- **Parameters** (fixed by b alone): L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, e = L − 2s ∈ {0, 1}, B = b^s, U = b^(s+e);
  s ≥ (b − 6)/10. Valid prefixes: U/b ≤ x < U (s + e digits); suffixes 0 ≤ y < B.
- **Proposition F's family** [L]: b = P·Q, gcd(P, Q) = 1, P, Q ≥ 2; g = ⌊(s+e)/2⌋, h = s + e − g,
  γ = ⌈(2s + e − g)/2⌉; Mx = P^(2s+e)·Q^g (support: every prime of b), My = Q^γ (support: the primes of Q); s/2 ≤ γ ≤ s,
  so 2γ ≥ s and 3γ ≥ s. F_x = {x valid : Mx | x}, |F_x| ≥ (1 − 1/b)Q^h/P^s − 1; F_y = {y < B : My | y},
  |F_y| = P^s·Q^(s−γ). Write x = Mx·j and y = Q^γ·η with η < P^s·Q^(s−γ).
- **Classes:** x ≡ r₁, y ≡ r₂ (mod b − 1) with (r₁ + r₂) mod (b − 1) ∈ R_b = {r : r² + r³ ≡ b(b − 1)/2}; Mx and My are
  prime to b − 1, so these are classes of j and of η modulo b − 1. Interval I = {x : n_lo ≤ xB, xB + B − 1 < n_hi},
  [n_lo, n_hi) the length interval of A_b.
- **Lists:** D(x) = commonTop((xB)², (xB+B−1)², s) ++ commonTop((xB)³, (xB+B−1)³, s), at most 2s leading digits;
  E(y) = the s low digits of y² ++ those of y³ (zeros counted); win(y) = the s digits of ⌊y³/b^L⌋ (Lemma S [L]);
  S(y) = set E(y) ∪ set win(y). Since y³ < b^(3s), ⌊y³/b^L⌋ < b^(s−e): **for e = 1 the top window digit is 0**, so
  0 ∈ S(y) for every y, and 0 ∉ E(y), 0 ∉ Z are forced [P, one line].
- **X_Z** = {x ∈ F_x ∩ I : x ≡ r₁, D(x) duplicate-free, set D(x) ⊆ Z}; **Y_Z** = {y ∈ F_y : y ≡ r₂, E(y) duplicate-free,
  win(y) ∩ E(y) = ∅, S(y) ∩ Z = ∅}. **(Q_S):** c > 0 and infinitely many b with a family, Z, r₁, r₂ and
  |X_Z|, |Y_Z| ≥ 2^(b^c).
- **Digits against the alphabet:** |Z| ≥ |D(x)| (up to 2s); b − |Z| ≥ 2s + (window digits outside E(y)), up to 3s.
  Both fit: 5s ≤ 5L/2 ≤ (b + 3)/2 < b for b ≥ 4, so the alphabet size is not the constraint [P].

## 3. Structure on the family [P]

**Lemma D (suffix labels).** Let b = PQ, gcd(P, Q) = 1, Q^γ | y with 2γ ≥ s. For 0 ≤ k < s put
m_k = (Q^(−(k+1))·y²) mod P^(k+1) (inverse modulo P^(k+1)). Then (a) y² mod b^(k+1) = Q^(k+1)·m_k; (b) the digit k of y²
is ⌊Q·m_k/P^k⌋ = c_k + Q·a_k with a_k = ⌊m_k/P^k⌋ ∈ [0, P) (the top P-adic digit of m_k) and
c_k = ⌊Q·(m_k mod P^k)/P^k⌋ ∈ [0, Q); (c) the s low digits of y² are the digits of Q^s·w, w = m_(s−1), that is the
first s base-b digits of the fraction w/P^s. The same holds for y³ when 3γ ≥ s.
*Proof.* (a) Q^(k+1) | Q^(2γ) | y², so N = y² mod b^(k+1) is a multiple of Q^(k+1) below P^(k+1)Q^(k+1): N = Q^(k+1)m with
0 ≤ m < P^(k+1), and Q^(k+1)m ≡ y² (mod P^(k+1)) gives m = m_k. (b) N < b^(k+1), so the digit k is
⌊N/b^k⌋ = ⌊Q^(k+1)m_k/(P^kQ^k)⌋ = ⌊Q·m_k/P^k⌋; split m_k = (m_k mod P^k) + P^k·a_k. (c) k = s − 1 in (a), and
Q^s·w = b^s·(w/P^s). ∎

*Consequences* [P]. (D1) c_k depends only on y mod P^k (equivalently η mod P^k): the offset of level k is fixed by the
parent, the new P-adic digit of η moves only the quotient a_k; for P prime and y a unit mod P it moves a_k
bijectively (Hensel: the k-th digit of y² moves by 2y·Q^γ·t, of y³ by 3y²·Q^γ·t, t the new digit). [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): the hypothesis is "P prime, P ∤ 6"; as written the bijectivity is false at P = 2 (square step 2y·Q^γ·t) and P = 3 (cube step 3y²·Q^γ·t), the cases (D2), (D3) treat; referee §1.] E(y) depends only on
η mod P^s (this is the twin remark of `W3/C4-Q.md` §3). (D2) Level 0: c_0 = 0, so the bottom digits of y² and y³ are
Q·(Q^(−1)y² mod P) and Q·(Q^(−1)y³ mod P); they coincide iff P | y²(y − 1). **For P = 2 every y ∈ F_y has a repeat in
E(y)** (y² ≡ y³ mod 2), so Y_Z = ∅ for every Z; for prime P the class y mod P must avoid {0, 1}. (D3) **P = 3:** for
k ≥ 1, (y + 3^k u)³ ≡ y³ (mod 3^(k+1)), so the cube label of level k is fixed by η mod 3^k: one free digit per level
serves only the square label. With P = 3 only y ≡ 2 (mod 3) survives level 0.

**Lemma BL (block linearity).** In Lemma D write f_k(y) = m_k/P^(k+1) ∈ [0, 1) (digit k = ⌊b·f_k⌋), and f′_k for y³.
Let η = η₀ + P^K·t (K ≥ 1, t ≥ 0), y₀ = Q^γ·η₀, and K ≤ k ≤ min(2K, s) − 1. Then, with Q̄ ≡ Q^(−(k+1)) (mod P^(k+1)),
f_k(y) ≡ f_k(y₀) + t·2Q̄y₀Q^γ/P^(k+1−K) and f′_k(y) ≡ f′_k(y₀) + t·3Q̄y₀²Q^γ/P^(k+1−K) (mod 1).
*Proof.* f_k(y) ≡ Q̄y²/P^(k+1) (mod 1). y² = y₀² + 2y₀Q^γP^K t + Q^(2γ)P^(2K)t²; the last term over P^(k+1) is an integer
because k + 1 ≤ 2K. For the cube the terms with t², t³ carry P^(2K), P^(3K). ∎ So a block of up to K levels above level
K moves along a line in t with slopes (2y₀, 3y₀²)·Q^γ·Q̄/P^(·), as TL.6's upper block W = C(x) + (2a, 3a²)z does
(`NOTES.md` §2 [L]).

**Lemma X2 (prefix square list).** Proposition F with e = 0 and s even, x = Mx·j with x ≤ (B − 1)/2. Then
(xB)² = N·b^(3s) with N = P^(3s)·j², and if N ≥ b^(s−1) the first `commonTop` list of D(x) is the s-digit expansion of N.
*Proof.* g = s/2, Mx = P^(2s)Q^(s/2), x² = P^(4s)Q^s j² = b^s·N, so (xB)² = x²b^(2s) = N·b^(3s). Then
(xB + B − 1)² − (xB)² = (B − 1)(2xB + B − 1) < (2x + 1)B² ≤ b^(3s), so (xB + B − 1)² = N·b^(3s) + δ, 0 < δ < b^(3s): the two
squares have the same length 3s + len(N) and the same digits at positions ≥ 3s; with len(N) = s the common leading
digits, capped at s, are the digits of N. ∎ By (a) of Lemma D with P and Q exchanged (P^(3s) | N), the low digits of N
form a Q-ary tree in j (labels ⌊P·m*/Q^k⌋); since j < (b/P³)^(s/2) < Q^(s/2), j has fewer than s/2 Q-adic digits and the
upper half of N is fixed by them. The cube list is the top of x³/b^(2s) = P^(4s)j³/Q^(s/2), not an integer: archimedean.

**Lemma PB (product targets).** If A₁, …, A_m ⊆ [0, b) and every tuple of A₁ × … × A_m has distinct coordinates, the A_i
are pairwise disjoint and ∏|A_i| ≤ (b/m)^m. Hence for any candidate set F, |F|·∏(|A_i|/b) ≤ |F|·m^(−m). For F = F_x
(|F_x| ≤ b^(s+1)) and m = 2s this is at most b·(b/(4s²))^s < 1 for every b ≥ 100 (s ≥ (b − 6)/10); for F = F_y
(|F_y| ≤ b^s) likewise. *Proof.* a ∈ A_i ∩ A_j would give a tuple with a in coordinates i and j; then Σ|A_i| ≤ b and
AM–GM. At b = 100, s ≥ 9.4: s·ln(4s²/b) ≥ 11.9 > ln b, and the left side increases with b. ∎ [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): degenerate case: if some A_i is empty the product set is empty and "pairwise disjoint" need not hold; the bound ∏|A_i| ≤ (b/m)^m holds anyway (the product is 0); referee §1.]
*Meaning:* no count of the form "#{x ∈ F : D(x) ∈ A} ≈ |F|·|A|/b^(2s)" with a product target A of duplicate-free tuples
(the form of digit-cylinder Fourier counts) can give one entry of X_Z or Y_Z; distinctness must be counted as a
non-product event.

## 4. The suffix half against the tail law, step by step

**(a) What My | y forces** (brief item 2(a)) [P, Lemma D and (D1)–(D3)]: the low digits of y², y³ are not confined to
multiples of a power of Q digit by digit; each label is c + Q·a with c ∈ [0, Q) an archimedean offset and a ∈ [0, P)
the only digit-level freedom. Forced repeat: P = 2 (every y); P = 3 restricts level 0 to one class of three and leaves
the cube labels without a free digit. Proposition F's family with P = 3 (the asymptotic choice of `W3/C4-Q.md`) avoids
the repeat through y ≡ 2 (mod 3); `family.py`'s filter (`W3/C4-Q.md` §5) excludes P = 2. [C] checked at b = 57, 141,
201 (P = 3) and 70 (P = 7) (§6).

**(b) What TL.6's proof survives** (`contrib/lumen/all-tails/NOTES.md`; EXPERIMENTS TL.6 [L]), restriction by
restriction:
- *Alphabet (avoid A):* built in (V_i(A), ρ_i(A), |A| + i ≤ b/2, NOTES §1). Survives; a larger A (needed in §7's
  block design, |A| ≈ 2b/3) changes only the normalisation p_i(A) ≥ (const)^(−2i) [J].
- *Progression (Q^γ | y):* **fails at the projection (2).** Proposition TV needs the root uniform mod b^r; here
  a = y mod B ≡ 0 (mod Q^γ), so for every frequency whose denominator is supported on Q the character is constant in z
  ("constancy requires p^β | a(2u + 3v′a)" holds for every p | Q): the survival probability is 1, not ≤ 4J^(−k/2).
  More basically (Lemma D) the tree has P children per node, and M_d = (b)_(2d)/b^d is the wrong normalisation. **The
  smallest new lemma** is a P-adic tail law (L2 of §7). Transfer, step by step [J]: the sign separation and the exact
  identity (3) are combinatorial and survive; the linear upper block is Lemma BL; Proposition TV is replaced by the
  equidistribution over parents η₀ mod P^K of the offsets f_k(y₀), whose Fourier coefficients are complete sums
  Σ_(η mod P^m) e((H₂y² + H₃y³)/P^m), Gauss and cubic sums modulo prime powers with square-root cancellation off the
  critical points; the survival step becomes "P^(n′) | y₀(2u + 3v′y₀)", probability about 4P^(−n′/2), which beats the
  model costs (16e²)^i·e^(40i) only if P exceeds an absolute constant (with TL.6's constants, about e^1500).
  The early levels need their own count: there the offsets lie on the grids {⌊Q·r/P^k⌋} and coincide across levels
  (c_0 = 0 for both lists; r = 0 at level 1 gives offset 0 again), the analogue of TL.1's small-denominator obstruction.
- *The window (s more digits, ⌊y³/b^L⌋):* outside every tree; no root digit acts on it at its scale. Inside a twin
  class η = η₀ + P^s·t (t < Q^(s−γ)) it is the top of the cubic Q^(3γ)(η₀ + P^s t)³/b^L: a Weyl-sum count (L3).

## 5. The prefix half

- **Designable and governed** (brief item 3) [P for the structure, J for the counts]: by Lemma X2 (e = 0, s even) the
  square list is all of N = P^(3s)j²: its lower half is a Q-ary tail tree in j (one free Q-adic digit of j designs one
  label, Hensel), its upper half and the whole cube list are fixed by j archimedeanly. j has fewer than s/2 free
  Q-adic digits, so **at least 3s/2 of the 2s labels have no free digit**. In general families the same count holds in
  the mean: the family conditions remove about s + 2e/3 of the 2s + e free digits (Proposition T, C4.5 report 4 [L]),
  and one free digit designs at most one of the two labels it moves (the line of `W3/C4-REFUTE.md` §3 [L]).
- **The slack** 2^(b^c) against e^(Θ(b ln b)) reduces the number of entries needed, not the number of labels without
  a free digit: fixing designable labels spends digits of j; each entry still needs ≥ 3s/2 undesigned labels
  distinct and inside Z, an event of model probability e^(−Θ(b)) whose count needs a theorem at that precision.
- **Equidistribution** (Weyl sums for (x², x³) at the scales that matter) gives product targets, excluded by Lemma PB.
  **Explicit construction** with no equidistribution: closed forms for leading digits repeat between the two lists
  (`W3/C4-REFUTE.md` §4, route (5) of §8 [L]); sparse j give zeros in P^(3s)j² (repeats). I found no construction. [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): the record's top-digit methods (SL.3; the WeylTop sums of LEAN610.6; C10.0/EX.12) control the joint top digits of n², n³ but reach only about (ln b)³/ln ln b labels, not the ≈ 3s/2 that L4 needs; so: no method in the record that reaches a positive proportion of the labels; referee §3.]
- **Literature** [J, not verified at a source in this leg]: results on digits of polynomial values (Mauduit–Rivat on
  digit sums of squares; Maynard on polynomial values with restricted digits in large bases) prescribe few excluded
  digits or digit sums, product conditions; none prescribes distinctness of a positive proportion of digits. [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): [from memory, not checked at a source]. In the record Mauduit–Rivat appears only in EX.12 ("the double van der Corput method of Mauduit–Rivat and Drmota–Mauduit–Rivat along squares", its referee's words, the papers marked "not checked"); Maynard's work on restricted digits does not appear in our files; referee §3.]

## 6. Numbers [C] (the M4, folder `w3-c4qd`; script `W3/c4qd/qd.py`, outputs copied to `W3/c4qd/`)

- **Lemma D and (D2), (D3)** (`qd.py lemmaD`, `checks.out`): digit formula on 3,000 random η per base, both powers, all s
  digits: 0 failures at b = 57, 141, 201 (P = 3) and 70 (P = 7); P = 3 lag: 0 failures; level-0 survivors y ≡ 2 (P = 3),
  y ≡ 2…6 (P = 7). **Lemma X2** (`qd.py lemmaX`, `checks.out`): b = 57, 141, 201 (e = 0, s even): 0 failures among
  2,266 / 2,535 / 2,609 samples with len(N) = s (the rest had len(N) = s − 1, outside the lemma). [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): at b = 57 the admissible j are only 1…4 (at b = 60, 1…5), so the samples there repeat at most five cases (sampling with replacement); only b = 141 (j up to 52,961) is a real test of Lemma X2; referee §1.] **Lemma BL**
  (`qd.py lin`, `lin.out`): 0 failures in 4,620 / 9,834 / 6,864 / 4,698 checks at (b, P) = (57, 3), (150, 3),
  (110, 5), (70, 7). No mutation test was run.
- **The P-ary suffix tree** (`qd.py tree`, driver `run_tree.sh`; `tree3.out`, `tree5.out`, `tree150.out`): T_d = #{η mod
  P^d : the d low digits of y² and of y³ are 2d distinct labels}, y = Q^γη, γ of Proposition F; model P^d·(b)_(2d)/b^(2d).
  Exhaustive (depth-first over P-adic digits). Ratio T_d/model:

| b | P | s | d = 1 | d = 3 | d = 6 | d = 9 | d = s | T_s |
|---|---|---|---|---|---|---|---|---|
| 57 | 3 | 6 | 0.339 | 0.438 | 0.562 | — | 0.562 | 118 |
| 60 | 3 | 6 | 0.339 | 0.431 | 0.481 | — | 0.481 | 108 |
| 69 | 3 | 7 | 0.338 | 0.417 | 0.552 | — | 0.546 | 290 |
| 93 | 3 | 9 | 0.337 | 0.393 | 0.435 | 0.418 | 0.418 | 1,415 |
| 105 | 3 | 10 | 0.337 | 0.386 | 0.401 | 0.416 | 0.411 | 3,513 |
| 120 | 3 | 12 | 0.336 | 0.378 | 0.475 | 0.480 | 0.477 | 21,521 |
| 129 | 3 | 13 | 0.336 | 0.375 | 0.435 | 0.406 | 0.400 | 42,681 |
| 150 | 3 | 15 | 0.336 | 0.369 | 0.416 | 0.417 | 0.419 | 268,049 |
| 60 | 5 | 6 | 0.610 | 0.714 | 0.710 | 0.713 | 0.710 | 3,417 |
| 90 | 5 | 9 | 0.607 | 0.692 | 0.682 | 0.682 | 0.682 | 215,217 |
| 110 | 5 | 11 | 0.606 | 0.671 | 0.695 | 0.697 (d = 9) | — | — |

  (For P = 5 the runs stop at d = 9: below s at b = 110, beyond s at b = 60.) **What it shows:** level 0 costs exactly the forced
  share (1 of 3 classes, 3 of 5); after it the ratio rises by a factor 1.1–1.7 over the first few levels and then stays
  flat to the last level computed, as TL.6's ρ_d does; no forced repetition beyond level 0. So the E-part of Y_Z is
  not the binding restriction at these bases: one good twin class exists at every base computed (T_s ≥ 108), and the
  counts behave like a P-adic tail law with a frozen ratio [J: seven and three bases, Z = ∅, window not included].
  The binding restrictions are the window and the prefix lists (consistent with `W3/C4-Q.md` §5: suffixes good about
  half as often as random, prefixes 1.4–1.6 times as often at e = 0).

## 7. The design: a chain of five lemmas

Route: Proposition F with P prime, P ≥ P₀ (an absolute constant), P ≤ b^(1/3 − ε); **zones by quotient**: split [0, P)
into three intervals G, H, K of about P/3 each; E(y) is designed into the digits with quotient in G, Z = the digits
with quotient in H (an interval of length about b/3, room for 2s ≤ b/5), and the window must lie in the digits with
quotient in K (one interval, so its indicator has Fourier L¹ norm O(log b) per digit). Then E, Z and the window are
automatically disjoint, and Y_Z needs: E duplicate-free inside G-digits, window inside K-digits.

| # | Statement (one line) | Status | Obstacle |
|---|---|---|---|
| L1 | Lemma D, BL, X2, PB (§3) | [P] here | none |
| L2 | P-adic tail law with avoidance: for η uniform mod P^d, Pr[2d labels distinct, quotients in G] = ρ·model·(1 + o(1)), ρ ≥ c₀ > 0, uniformly for d ≤ s | open; method: TL.6 transferred (§4(b)) | P-adic Proposition TV for the offsets; survival bound needs P ≥ P₀; the early levels' grid coincidences |
| L3 | Window count: for a good class η₀ and every class mod b − 1, #{t < Q^(s−γ) : win(Q^γ(η₀ + P^s t)) ⊆ K-digits} ≥ Q^(s−γ)·3^(−s)·e^(−o(b)) | open; method: Weyl/Vinogradov sums for the cubic in t against a product of intervals, with the archimedean density of the top digits as main term | major arcs: the coefficients carry P^s and powers of Q, so many frequencies h have h·coefficient/b^k of small denominator; saving needed only e^(O(s log log b)) but uniformly in h up to b^s |
| L4 | Prefix count: #{j : x = Mx·j ∈ I, x ≡ r₁, D(x) duplicate-free inside the H-digits} ≥ 2^(b^c) | open; **no method** [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): no method in the record that reaches a positive proportion of the labels; the nearest are SL.3 and the WeylTop sums, which reach about (ln b)³/ln ln b labels; referee §3.] | ≥ 3s/2 labels without a free digit (§5), distinctness is not a product event (Lemma PB), the tail-tree recursion needs a free digit per level and the leading digits have no levels |
| L5 | Assembly: L2 + L3 + L4 ⇒ (Q_S) (Corollary P′, residues r₁ + r₂ ∈ R_b, interval I) | [P] given L3 in every class mod b − 1 and L4 in one class | none |

**What a counterexample would look like.** L2: a P-adic grid coincidence that recurs at every level (offsets of a
level equal to earlier ones for all η) — the data show none for P = 3, 5. L3: a family in which the top digits of y³
are forced into a few values on the whole class (as y³ < b^L forces zeros in family G, Lemma Z [L, C4.5 report 2]).
L4: a forced repeat in D(x) for all j (as for 2α ≥ s + e + 3, `W3/C4-Q.md` §3 "Why g") — none known for Proposition F.

**First lemma for a prover: L2** (the only one with a complete method sketch; it is also the whole E-part of the
suffix half). *Statement.* For every ε > 0 there are P₀ and b₀ such that for every b ≥ b₀ and every factorisation
b = P·Q with P prime, P₀ ≤ P ≤ b^(1/3), gcd(P, Q) = 1, every γ with s/2 ≤ γ ≤ s, every A ⊆ [0, b) with
|A| ≤ (1 − ε)·b − 2s and every d ≤ s: with V_d(A) = {η mod P^d : the 2d labels (the d low base-b digits of (Q^γη)² and of
(Q^γη)³) are distinct and avoid A}, the ratio ρ_d(A) = |V_d(A)|/(P^d·(K)_(2d)/b^(2d)), K = b − |A|, satisfies
|ρ_d(A) − ρ_D(A)| ≤ b^(−1) for D = ⌈ln b⌉ ≤ d ≤ s, and ρ_D(A) ≥ c(ε) > 0 for an explicit share c(ε) of the classes of
η mod P allowed by (D2). *Sketch.* (i) Initial levels d ≤ D: union bound over label pairs, using Lemma D(b): two labels
collide only if offsets and quotients agree; quotients of a new level are a line in the new digit (D1), so a fixed
collision costs probability ≤ 2/P per level pair once the offsets are fixed; the grid coincidences of offsets are
counted exactly (offsets of level k lie in {⌊Q r/P^k⌋}). (ii) Projection: for k ≥ D, write η = η₀ + P^K t; Lemma BL makes
the labels of levels K…2K − 1 affine in t; separate signs as in TL.6 (2); the Cauchy–Schwarz step needs, for each
frequency vector (u, v′) on the block, the probability over η₀ that Σ_k (2u_k y₀ + 3v′_k y₀²)Q^γQ̄_k P^(2K−1−k) ≡ 0
(mod P^K): a quadratic congruence in y₀, at most about 4P^(−n′/2) for n′ the P-adic size of the frequency, which beats
(16e²)^i·e^(40i) for P ≥ P₀. (iii) Replace TV by complete sums modulo P^m: the law of the offsets
(f_k(y₀))_(k<K) at resolution 1/b over η₀ mod P^K is within b^(−Ω(K)) of its model once P^K ≥ b^(C·n) (Gauss sums for the
square, Hensel/stationary phase for the cube, P prime, η₀ a unit). (iv) Step (3)–(4) of TL.6 unchanged (the
permutation average needs only the block to be sampled without replacement in the model), with R = b^5 and the
telescoping of §4 there. The point to check first: (iii), the claim that the offsets of a block are close to uniform
jointly with the lower labels.

## 8. Verdict against the kill criterion, and the paragraph for the record

- **Continuation condition** (≤ 6 lemmas, ≤ 2 open, each with method and obstacle, first stated for a prover): **NOT
  met.** Five lemmas, three open (L2, L3, L4), and L4 has no method. [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): L4 has no method in the record that reaches a positive proportion of the labels (SL.3, LEAN610.6, EX.12 reach about (ln b)³/ln ln b labels); referee §3.]
- **Closing condition** (a forced repetition or counting obstruction empties (Q_S) on every family of Proposition F's
  kind, or > 2 lemmas without method): **not met literally.** P = 2 is emptied by a forced repeat [P]; P = 3 keeps one
  class of three and its suffix tree follows the model [C]; P ≥ 5 shows no repeat; one lemma lacks a method. [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): the line was NOT closed by a counting obstruction (a forced repeat empties P = 2 only); referee §4.]
- **Recommendation:** close the line. Step 0 makes it moot for conjecture 4: (Q_S), even proved, refutes nothing and
  does not supply Proposition E. A proof of L2 alone would be a result in its own right (a P-adic tail law) but
  serves no open statement of the program. [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): closing the (Q_S) line as a route to conjecture 4 does not forbid L2; the record should say so; referee §3.]
- **Paragraph for the record.** *C4QD (2026-12-26): (Q) and (Q_S) do not decide conjecture 4: the pinned bound pays
  for the output, so an all-pass rectangle contradicts nothing; (Q) is only necessary for a pointwise reduction from
  Orthogonal Vectors (Lemma R), and a refutation needs the OV conjecture and Proposition E. On Proposition F's
  families the suffix labels are the base-b digits of w/P^s (Lemma D): a tree with P children per node, each label an
  archimedean offset plus Q times a P-adic quotient; P = 2 forces a repeat, P = 3 leaves the cube labels without a free
  digit; inside a block the labels are affine in the new digits (Lemma BL); at e = 0, s even the prefix square list is
  the digit string of P^(3s)j² (Lemma X2); product targets of duplicate-free tuples give less than one entry in the
  model (Lemma PB). Exact counts of the suffix tree (P = 3 at seven bases to b = 150, P = 5 at three) follow the model
  with a frozen ratio after level 0. A proof of (Q_S) needs three open lemmas: a P-adic tail law (TL.6 transferred,
  complete sums modulo P^m in place of Proposition TV), a Weyl-sum window count, and a prefix count for which no
  method is known (at least 3s/2 of the 2s prefix labels have no free digit, and distinctness is not a product
  event). The line is closed.* [Note 2026-12-26 06:17 UTC, after the referee (`W3/C4-QD-REFEREE.md`): the wording for the record is the referee's (§4 of its report): "a prefix count for which no method in the record reaches a positive proportion of the labels", and "The (Q_S) line is closed as a route to conjecture 4"; the record must not state that (Q) or (Q_S) would refute conjecture 4, nor the literature sentence of §5 as checked.]

## 9. Weakest steps, not covered, slips

- **Weakest:** the transfer sketch of L2 (§4(b), §7) is [J], including the threshold P₀ and the claim that complete
  sums modulo P^m replace Proposition TV; the claim that the tail-tree recursion is the only distinctness counter in the
  record is [J] from reading TL.1–TL.6 and C4.3–C4.6 headings, not every report; the literature sentence of §5 is from
  memory, not checked at a source. Lemma PB bounds only product-target counts, not every method.
- **Not covered:** L2–L4 themselves; the tree with zones (G-quotients) and the window (only Z = ∅ counted); general
  separated families beyond Proposition F (only the mean count via Proposition T); C4.7–C4.20 (size bounds for
  rectangles with equal windows) were read by title only; no Lean; no referee.
- **Slips:** one M4 call failed on a quoting error of mine (four arguments passed as one; nothing ran) and was
  repeated correctly; the first State line was written at 06:00 UTC, nine minutes in. Nothing ran on ivory (Python on
  ivory was not used at all); nothing under `/tmp`; nothing pushed or sent.
