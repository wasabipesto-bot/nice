# Second referee of W3/C4-QC.md and W3/C4-QE.md (proved statements only)

Brief: `W3/BRIEF-C4Q-REF2.md`. Files: `W3/c4qce-ref2/` (scripts and their outputs side by side). Started
2026-12-24 19:46 UTC; verdicts of §1–§4 written before 20:01 UTC (both from `date -u`), BEFORE I opened the first
referee's reports or folders. Read with the director's notes at the head of each report. Definitions from
`W3/C4-Q.md` §1, §3 and `W3/C4-QS.md` §1–§3, and the pinned Lean text (`Basic.lean`, `Statements.lean` of
`Z12/src-df752ab`), which I transcribed myself (`pinned.py`).

## 1. Verdicts

| Statement | Verdict | One line |
|---|---|---|
| QC §1: s ∈ [(b − 6)/10, (b + 3)/10], e ∈ {0, 1}, fixed by b | proved as stated | L ≥ (b − 1)/5 and s ≥ (L − 1)/2; checked for every b ≤ 10⁵ |
| QC §1: d ≤ (b + 3)/5 | proved as stated | immediate from 5d − 3 ≤ b |
| QC §1: undesigned levels s − r ≤ (2s + e)·log_b P + O(1), o(b) iff log_b P → 0, Θ(b/ln b) for bounded P | proved as stated | s − r = ⌈log_b(3(Mx(b − 1) + 2))⌉ − e exactly; the O(1) is at most 2 + log_b 3 < 2.57 (defect 1 is wording only) |
| QC §1: the same for the cube list | proved after the repair I give (§2.1) | true with the SAME r as for squares, by concavity of the cube root; not derived in the report |
| QC §1: "Lemma Z needs P > b^(1/3)" | not proved as stated (defect 2) | false for e = 1; the threshold is b^(1/3 − e/(3s)); smallest counterexample b = 33, P = 3, Q = 11, y = 1331, 2662 |
| QC Lemma A | proved as stated | sharp form: at most ⌈W/b^p⌉ + 1 values; exhaustive tests, 0 failures; the "+1" mutant fails |
| QC Lemma L | proved as stated | every step checked; exhaustive over every odd b ≤ 1001, every ℓ, every κ; the true additive constant is 1/2, not 6 |
| QC Corollary L′ (idealised law only) | proved as stated | arithmetic correct; b ≥ 94 is an artefact of the constant 6: the exact count gives the greedy for every b prime to 6 in [5, 3001] |
| QE §1 exact parameters (with D1: a suffix AT MOST s digits) | proved as stated | — |
| QE Lemma T0 (with v_p(3), nonzero entries in the valid ranges) | proved as stated, formal form | its gloss "every rectangle on which Lemma S holds" is true only if "holds" means its HYPOTHESES hold; with the conclusion it is false (defect 3: b = 14, X = {32}, Y = {7}) |
| QE Proposition T, valuation inequality | proved as stated | exhaustive over v ≤ 8, s ≤ 40; the −2t/3 is needed only when v_3(b) ≡ 2 (mod 3) and e = 1 |
| QE Proposition T, Mx·My ≥ b^(s + 2e/3)·3^(−2/3) | proved as stated | the mutant without 3^(−2/3) first fails at b = 72 |
| QE Proposition T, |F_x|·|F_y| ≤ 4·3^(2/3)·b^(s + e/3) unless a side has ≤ 1 entry | proved as stated | factor 4 enough (Mx < U and My < B follow from two entries); largest ratio seen 0.997·b^(s+e/3), far inside |

## 2. The statements, step by step

### 2.1 QC §1, bookkeeping

- L = ⌊(b + 3)/5⌋ ≥ (b + 3)/5 − 4/5 = (b − 1)/5, s = ⌊L/2⌋ ≥ (L − 1)/2 ≥ (b − 6)/10; s ≤ L/2 ≤ (b + 3)/10; e = L − 2s ∈ {0, 1}.
  b alone fixes L, s, e (`book.out` (1): every b in [7, 10⁵], 0 failures). d ≤ (b + 3)/5 is 5d − 3 ≤ b rearranged.
- **Undesigned levels.** With M′ = Mx(b − 1) and Lemma R2's least admissible m = s + e + ⌈log_b(3(M′ + 2))⌉, the
  designed depth is r = s + e − ⌈log_b(3(M′ + 2))⌉, so s − r = ⌈log_b(3(M′ + 2))⌉ − e EXACTLY. Since Mx ≥ 3,
  M′ + 2 ≤ Mx·b, hence s − r < log_b Mx + log_b(3b) + 1 − e, which is the report's inequality, with
  log_b Mx = (2s + e)log_b P + e·log_b Q. Explicit constant: s − r ≤ (2s + e)log_b P + 2 + log_b 3 + e(log_b Q − 1),
  so the O(1) is below 2 + log_b 3 ≤ 2.57 for b ≥ 7; from below s − r ≥ (2s + e)log_b P − 1. Hence "o(b) exactly when
  log_b P → 0" and Θ(b/ln b) for bounded P (P ≥ 3) follow. Checked on all 10,212 splits b = P·Q (gcd 1, P ≥ 3) with
  b ≤ 3000: 0 failures, smallest slack 6·10⁻⁵ (b = 2193, P = 51) (`book.out` (2)).
- **Defect 1 (wording).** "The joint design controls both lists on the same levels" is true only as "the same r
  free top digits of x fix the first ≈ r entries of each list"; the two lists cannot be prescribed TOGETHER to depth r
  (r free digits against 2r prescribed values). The proved statement is: each list separately can be prescribed to
  depth r.
- **The cube list (the director's note (1)), my proof.** Let R have r digits, leading digit ≥ 1, m₃ = 3(s + e) − r,
  a = R·b^(m₃), A = (R + 1)·b^(m₃) ≤ U³. By concavity, A^(1/3) − a^(1/3) ≥ (A − a)/(3A^(2/3)) ≥ b^(m₃)/(3U²) =
  b^(s+e−r)/3 ≥ M′ + 2. The integers x with x³ ≥ a and (x + 1)³ ≤ A form [⌈a^(1/3)⌉, ⌊A^(1/3)⌋ − 1], which has at
  least M′ consecutive members, so it contains the least x ≥ ⌈a^(1/3)⌉ with Mx | x and x ≡ r₁ (mod b − 1) (CRT,
  gcd(Mx, b − 1) = 1). Then (xB)³ and (xB + B − 1)³ < ((x + 1)B)³ ≤ A·B³ both lie in [R·b^(m₃+3s), (R + 1)·b^(m₃+3s)),
  have equal length and leading digits R; the cap s ≥ r keeps them; U/b ≤ x < U as in Lemma R2. So the cube statement
  holds with the same r (not one level fewer), and the cost is one integer cube root and one inverse.
  [C] `bookkeeping.py` (3): every split with r ≥ 1 and b ≤ 400 (298 splits), all strings R and all residues where
  (b − 1)²·b^(r−1) ≤ 60,000, otherwise 400 random R × 3 random residues: 753,852 square cases and 753,852 cube
  cases, 0 failures. Mutant (depth r + 1 with the same m-rule): 239,445 square and 255,175 cube failures (first at
  b = 57, P = 3).
- **Defect 2: "Lemma Z needs P > b^(1/3)".** A nonzero zero-window suffix y = Q^s·η of family G exists iff
  Q^(3s) < b^(2s+e) (η = 1; then also Q^s < b^s), i.e. Q^(s−e) < P^(2s+e), i.e. log_b P > 1/3 − e/(3s). For e = 0 the
  sentence is exact; for e = 1 it is false at finite b. Smallest counterexample: b = 33 (L = 7, s = 3, e = 1), P = 3 <
  33^(1/3) = 3.21, Q = 11: y = 1331 and 2662 have y³ < 33⁷ and pinned window (0, 0, 0). Thirteen such splits below
  400, all with e = 1 (`book.out` (4)). Repair: "needs P > b^(1/3 − e/(3s)), i.e. P > b^(1/3 − o(1))". Asymptotic
  conclusions unchanged.

### 2.2 QC Lemma A

- *Every child's entry lies in the parent's set.* A child is a subinterval [lo′, hi′] of [lo, hi]; x ↦ x² is
  increasing, so its two ends lie in [u, v] = [(lo·B)², (hi·B + B − 1)²]. If the child's `commonTop` list has an
  entry at absolute position p, that digit is the digit at p of the child's lower end, an integer of [u, v]. ✓.
- *All integers of [u, v] share the digits above p.* The integers with prescribed digits above p form one block
  [T·b^(p+1), (T + 1)·b^(p+1)); both ends lie in it, so all between do. If the ends have different lengths (empty
  parent list), p is the top position of v and u < b^p: the digit at p runs over 0, …, ⌊v/b^p⌋; the bound still
  holds. ✓
- *Count.* The digit at p of n ∈ [u, u + W] is ⌊n/b^p⌋ − T·b, nondecreasing; the values number
  ⌊(u + W)/b^p⌋ − ⌊u/b^p⌋ + 1 ≤ ⌈W/b^p⌉ + 1 ≤ ⌊W/b^p⌋ + 2. ✓ The sharp form ⌈W/b^p⌉ + 1 equals the stated bound
  unless b^p | W.
- Quantifiers: any interval [lo, hi] and any subinterval, any cap; no O(1). Carries at the boundary of W and the
  children with digit 0 and b − 1 (leading digit 1 and b − 1 at the root) are inside the exhaustive test.
- [C] `lemma_a.py` (own program): (i) pinned parameters (s = ⌊L/2⌋, prefixes of s + e digits, cap s), every b in
  [7, 40], every node at every depth including the root, squares and cubes: 867,318 nodes; (ii) virtual parameters,
  every b ≤ 12, s ≤ 3, prefix length ≤ 5 (b^k ≤ 3·10⁵), uncapped lists: 540,230 nodes. Failures of the set claim, of
  the children claim and of the sharp form: 0. **Mutant "+1"**: the children's entries actually take ⌊W/b^p⌋ + 2
  distinct values at 402,961 + 228,454 nodes (first pinned case b = 12; first virtual b = 2, the cylinder [6, 7],
  squares 36…49). (`lemmaA_pinned.out`, `lemmaA_virtual.out`.) So "+2" is the right constant for the floor form.

### 2.3 QC Lemma L

Every step holds: τ(σ + 2) ≡ τ(σ) + 3 (b odd; 3 need not be invertible); each parity class has m_π ≥ ⌊ℓ/2⌋ terms
and Λ = 3m_π − 2 ≤ 3(b + 1)/2 − 2 < 2b; if Λ ≤ b at most b − ℓ integers of J are bad, if Λ > b, J holds a full period;
an interval of length < 2b meets at most three blocks [kb, kb + ℓ); a run of λ integers holds ≥ ⌊λ/3⌋ ≥ (λ − 2)/3 of a
residue class mod 3; min(ℓ, Λ − (b − ℓ)) is nondecreasing in Λ. Empty classes (ℓ = 1) make the bound negative. No O(1)
hidden.
[C] `lemma_l.c` mode L: every odd b ≤ 1001, every ℓ ∈ [1, b], every κ (incremental exact counts): 251,001 cases, 0
failures; also 0 failures with −4 (the author's check). The smallest value of 1.5·min_κ N − min(ℓ, 3⌊ℓ/2⌋ − 2 − (b − ℓ))
is −1/2 (b = 9, ℓ = 8): the lemma holds with −1/2 in place of −6 on the whole range. **Mutant** (−0): fails in 111
cases, first b = 9, ℓ = 8, N = 5 < 16/3. (`lemmaL.out`.)

### 2.4 QC Corollary L′

Under its hypothesis (each level one final σ and τ on 3σ − 2τ ≡ κ, every pair of the line available, Z an interval
of length ℓ; any interval reduces to [0, ℓ) by a shift of κ): 2j used digits remove at most 2j points as σ (2
invertible) and 2j as τ (3 invertible), the diagonal σ = τ one point (σ ≡ κ); so a pair exists at level j whenever
min_κ N > 4j + 1, needed up to j = s − 1. With ℓ = ⌈0.7b⌉ and b ≥ 90, min(ℓ, 3⌊ℓ/2⌋ − 2 − (b − ℓ)) = ℓ; then
(2/3)(ℓ − 6) ≥ 0.4667b − 4 > 0.4b + 2.2 ≥ 4s + 1 for b ≥ 94. ✓ (the report's 4s + 1 is more than the needed 4s − 2).
[C] `lemma_l.c` mode Lp, every b prime to 6 in [5, 3001] (1,000 bases): the exact minimum meets the need
N ≥ 4s − 2 at EVERY base, and the report's N > 4s + 1 from b = 19 on; the closed form never fails for b ≥ 94
(`lemmaLp.out`). The statement is about the idealised law only (the director's note (3)); I did not test the true digits.

### 2.5 QE §1, exact parameters

U/b = b^(s+e−1) ≤ x < b^(s+e): exactly s + e digits. y < B = b^s: at most s digits (the director's D1). E(y) has
exactly 2s entries (pinned `lowDigits` pads zeros), D(x) at most 2s. The table (`params.out` values) agrees with my
arithmetic at b = 30, 100, 200, 256, 400 (e.g. b = 256: L = 51, s = 25, e = 1; 25 + 1/3 + log_256(4·3^(2/3)) = 25.72).

### 2.6 QE Lemma T0

Formal statement (hypotheses (S1)–(S3) on every pair): proved. Per prime p | b, v_p(3x²y) = t + 2v_p(x) + v_p(y) is
minimised at a pair of minimisers (x_p, y_p), which may depend on p; (S2) at (x_p, y_p) is exactly t + 2α_p + γ_p ≥
a(s + e); likewise (S3) and (S1). Primes not dividing b give trivial conditions. X ⊆ F_x and Y ⊆ F_y need the
valid ranges (director's note). Zero entries: v_p(0) = ∞; a zero in Y beside nonzero entries is harmless (0 ∈ F_y);
Y = {0} alone has no finite γ_p (excluded by the note).
[C] `t0.py` A: every b in [7, 40], every valuation profile realised by a valid x and by a y in [1, B) (valuations capped
at a(2s + e), which preserves every condition; the cap was checked against direct divisibility on all representative
pairs, 0 mismatches), every X, Y of at most two profiles each (at b = 30, 36, 40 only sizes 2 × 1 and 1 × 2, budget):
0 failures. **Mutant without v_p(3)**: fails at every b ≤ 40 divisible by 3 and at no other; the smallest
counterexample is **b = 9, X = {3}, Y = {3}** (n = 30; (S2) 9 | 3x²y = 81 and (S3) 81 | 3xy² = 81 hold; at p = 3, a = 2, α = γ = 1:
α + 2γ + t = 4 ≥ 4, but without t, α + 2γ = 3 < 4), smaller than the first referee's b = 30 example. (`t0A.out`.)
**Defect 3 (scope of the gloss).** Read with "Lemma S holds" = its CONCLUSION n³ ≡ y³ (mod b^(L+s)), the sentence
"every rectangle on which Lemma S holds for all pairs lies in some separated family" is false. Smallest counterexample
(`t0.py` G, every valid x and every y < B at every b ≤ 26): **b = 14 (L = 3, s = 1, e = 1), X = {32}, Y = {7}**:
n = 455, n³ − 7³ = 94,196,032 = 14⁴·2452, but 14 ∤ 32³ (S1 fails). At b ≤ 26 there are such pairs only at b = 14 (6)
and b = 26 (489), every one with a single suffix (largest 487 × 1 at b = 26, no two-column rectangle through any of
them; `cong.out`), so none is outside Proposition T's "unless one side has at most one entry". Mechanism [P, short]:
for p ≡ 1 (mod 3), p ∥ b, e = 1, z = b^s·x and v_p(x) = 0, v_p(y) = s, the factor z² + 3zy + 3y² = (z − λ₁y)(z − λ₂y)
(λ = (−3 ± √−3)/2 mod p) gains one valuation when z ≡ λy (mod p^(s+1)), which replaces the condition α_p ≥ 1 of (S1).
[J] Such "λ-rectangles" need x in one class mod p and y/p^s in one class mod p, so at p they cost about one factor p
more than the separated family they imitate, and I expect Proposition T's bound to survive them; this is NOT proved,
and Proposition T, as proved, covers only rectangles satisfying (S1)–(S3). Equal windows without the congruence are
common for single pairs (b = 7: x = 1, y = 2). Repair: read "on which Lemma S holds" as "on which the hypotheses
(S1)–(S3) of Lemma S hold", and "so this covers all of them" (QE §0 item 1) accordingly.

### 2.7 QE Proposition T

- Adding (2) and (3): 3(α + γ) + 2t ≥ (3s + 2e)v ✓. Over p | b: ∏p^(α+γ) ≥ ∏p^((s + 2e/3)v_p)·3^(−2t/3) =
  b^(s + 2e/3)·3^(−2/3·[3 | b]); extra primes of Mx, My only help. **3^(−2/3) comes from p = 3 alone** (t = 1 only
  there). Integer form used in my test: (Mx·My)³·9^[3|b] ≥ b^(3s+2e). ✓
- |F_x| ≥ 2 gives Mx ≤ U − U/b − 1 < U, and |F_x| ≤ ⌈(U − U/b)/Mx⌉ ≤ (U − U/b)/Mx + 1 ≤ 2U/Mx. |F_y| ≥ 2 gives
  My < B (0 and My are both in [0, B)) and |F_y| = ⌈B/My⌉ ≤ 2B/My. Multiplying: ≤ 4b^(2s+e)/(Mx·My) ≤
  4·3^(2/3)·b^(s+e/3). ✓ If Mx ≥ U or My ≥ B a side has at most one entry, which the statement excludes, so the factor 4
  is enough; no O(1) hidden.
- [C] `prop_t.py`. Part V: every v ≤ 8, s ≤ 40, e, t ∈ {0, 1}, every integer (α, γ) ∈ [0, v(2s + e) + 3]² meeting the
  three conditions (56,946,440 points): 0 failures. **Mutant without −2t/3** fails in 120 of the (v, s, e, t) cells,
  exactly those with t = 1, v ≡ 2 (mod 3), e = 1; the smallest is v = 2, s = 1, e = 1 (α = 1, γ = 2: α + γ = 3 <
  10/3); as a base, b = 36 (s = 3, e = 1, α = 1, γ = 6: 7 < 22/3). Elsewhere integrality alone gives the stronger bound.
  Part F: every b in [7, 300], all exponent vectors over the primes of b (complete for b ≤ 40, the Pareto-minimal
  vectors per prime for larger b, which suffice because a dominated vector has smaller F_x and F_y): 1,711,135
  vectors, 0 failures of either bound. Mutant Mx·My ≥ b^(s + 2e/3): fails at b = 72, 144, 243 (Mx = 6,
  My = 2²²·3¹⁴ at b = 72). Mutant |F_x||F_y| ≤ 4·b^(s + e/3): never fails up to 300; the largest |F_x||F_y|/b^(s + e/3)
  seen is 0.997 (b = 300), so the stated constant 4·3^(2/3) ≈ 8.32 is far from tight (not a defect). (`propT.out`.)

## 3. Defects (by number)

1. QC §1, "the joint design controls both lists on the same levels": true per list, not jointly (wording).
2. QC §1, "Lemma Z needs P > b^(1/3)": false for e = 1; threshold b^(1/3 − e/(3s)); smallest counterexample b = 33,
   P = 3, Q = 11, y = 1331.
3. QE Lemma T0's gloss and §0 item 1 "so this covers all of them": true only for the hypotheses of Lemma S; with its
   conclusion false (b = 14, {32} × {7}); the found counterexamples up to b = 26 all have one suffix.
(The cube statement of QC §1 is not a defect of truth: it holds with the same r, proof in §2.1.)

## 4. Tests in short

All on the M4, my own programs from the pinned text, foreground or detached with marker files, each under a few
minutes: `lemma_a.py`, `lemma_l.c`, `prop_t.py`, `t0.py`, `bookkeeping.py`, `cong_rect.py`, outputs `*.out` in
`W3/c4qce-ref2/`. Exhaustive ranges as stated in §2; sampled only in the cube/square design test for large b^r.
Mutants: Lemma A with +1 (fails), Lemma L with −0 (fails), Corollary L′ (none needed), T0 without v_p(3) (fails, b = 9),
Proposition T without −2t/3 (fails, b = 36 at the valuation level, b = 72 for the product), the design depth r + 1 (fails).

## 5. Against the first referee

Read after §1–§4 were written (20:01 UTC). Nothing in §1–§4 was changed afterwards.

- **Agree** on every verdict of truth: bookkeeping, Lemma A, Lemma L (also for 3 | b), Corollary L′ as a statement
  about the idealised law (both of us find b ≥ 94 an artefact: theirs with exact minima below 400, mine below 3001),
  the exact parameters with the suffix slip, Lemma T0 with v_p(3) for nonzero entries in the valid ranges,
  Proposition T. Our Proposition T enumerations agree numerically: their largest |F_x||F_y|/bound is 0.120, mine
  0.997/8.32 = 0.120.
- **Cube list (QC §1).** They: "holds by the same estimate with 3U²(M′ + 1) in place of 3U(M′ + 2)". As an upper
  estimate of (x₀ + M′)³ − R·b^(m₃) that constant is short by the factor 1 + (M′ + 1)/U + (M′ + 1)²/(3U²) (the k² and
  k³ terms), so it needs a slightly larger constant. The conclusion is right, and the concavity argument of §2.1 gives
  it with the square's own r and no loss. Both of us: true; mine is the sharper and complete form.
- **"Lemma Z needs P > b^(1/3)" (QC §1).** They treat only the reworded sentence on Corollary GZ (true for
  P ≤ b^(1/3 − ε) and large s). They do not flag that the threshold sentence itself is false at finite b for e = 1
  (b = 33). I am right on the finite statement; we agree asymptotically.
- **Lemma T0.** Same verdict. My smallest counterexample without v_p(3) is b = 9, {3} × {3}, against their b = 30
  example (both are correct; mine is minimal over b ≤ 40, exhaustively). They do not raise the scope of the gloss
  ("on which Lemma S holds"); my defect 3 is new: with Lemma S's conclusion in place of its hypotheses, T0 is false
  (b = 14, {32} × {7}), so "this covers all of them" in QE §0 must be read with the hypotheses. The record's C4.5 entry
  uses the ambiguous wording.
- **Depth of the checks.** Their Lemma A test is random (300 nodes at five bases), mine exhaustive at small
  parameters; their Lemma L test covers 17 bases, mine every odd b ≤ 1001; their T0 test is 111 random rectangles,
  mine exhaustive over profile sets of size ≤ 2 at b ≤ 40. They ran no mutation tests; mine all fail as they must.
  Neither of us tested Corollary L′ on true digits beyond their sample (theirs: the hypothesis never holds).

## 6. Not covered; slips; what runs

Not covered: Proposition E and its assumptions, (K), the model counts, the walks and searches ([J]/[C] parts, as the
brief says); a proof that Proposition T extends to the λ-rectangles of defect 3; the true digits in Corollary L′.
Slips: one test call on ivory (Lemma A at b ≤ 4, under a second, wrapped as the rules say) first failed on an import
under `python3 -I` and was rerun; Python wrote a `__pycache__` folder in my folder on ivory, removed. The M4 folder holds the compiled `lemma_l` binary
beside copies of these scripts. What runs: nothing (checked 20:01 UTC on the M4 and on ivory; PIDs started and ended by themselves: 22351, 22353, 22427, 22429, 22502, 22504, 22589,
22643).
