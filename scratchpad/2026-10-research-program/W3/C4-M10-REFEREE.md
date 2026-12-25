# Referee report on W3/C4-M10.md (the b = 21 family derived: Lemma T, Lemma F3a, Theorem F3; Lemma T3; columns in (B/t)ℤ)

Brief: `W3/BRIEF-C4M10-REF.md`. Files: `W3/c4m10-ref/`. M4 folder: `w3-c4m-ref/m10`.

## 0. What I read

- `W3/BRIEF-C4M10-REF.md`: read whole.
- `W3/C4-M10.md` (278 lines): read whole.
- `W3/C4-M9.md`: the four dated notes read whole. The rest was compared by diff with the text I refereed (§2).
- Not reread in this job: `C4-M9.md` Lemma X and `C4-M8.md` W0, which I refereed earlier.
- `W3/BRIEF-C4M-REF.md`: not reread.
- The author's files in `W3/c4m10/`: not read.

**No finding.**
- My exact search covered every rectangle whose columns all lie in (B/t)ℤ, at 20 bases (s = 2: b = 6 … 168; s = 3: 12,
  24), meeting two fibres, with |X| ≥ 3 and every |Y| ≥ 2.
- Its largest product is always either the t = 3 family of Theorem F3 or, with four or more columns, the second family
  (B/9)·{1, 3, 5, 7}.
- **No rectangle comes near b^(s+1/3)**: the largest ratio is 0.4603, at b = 21.
- **With four or more columns, the ratio to b^(s+1/3) falls with b**: 0.197 (b = 24), 0.160 (48), 0.141 (72), 0.128 (96),
  0.119 (120), 0.107 (168).
- That 82 × 4 is the largest at b = 24 is now exhaustive (t ≤ 36).

**Every [P] statement is proved.** One harmless sign slip in Lemma T3; Theorem F3 (d) holds only for B ≥ 27b, as stated.
Theorem F3 checked from the windows at b = 21, 39, 42, 63, 147 and 273 (s = 2, 3): |X₀| equals the formula exactly, with
2^ℓ fibres and |Y(X₀)| = 2 at every one. Part (d) has 0 violations at every set with B ≥ 27b.

## 1. Verdicts

| Statement | Verdict |
|---|---|
| Four dated notes in C4-M9 | Confirmed; the rest is unchanged (diff, run on the M4). |
| Lemma T | Proved (t \| B, 0 ≤ k < t, every s); the converse for B ≥ t³b. 0 failures in 9 sets. |
| Lemma F3a | Proved: the prime 3 (both "≡ 3 mod 9"), p = 2, p \| 2u + 1, Hensel, two solutions mod p^e. |
| Theorem F3 (a)–(c) | Proved (3 \| b, s ≥ 2, ℓ ≥ 1). Confirmed from the windows at 7 family sets, incl. 9 \| b (63), 7² \| b (147), b = 273 (99,008 × 2, 4 fibres). |
| Theorem F3 (d) | Proved for B ≥ 27b only. 0 violations on every group at 9 sets with B ≥ 27b, incl. ℓ = 0 (9, 15, 24 at s = 3). |
| sup 0.46027; C ≥ 0.4602 | Right; the argument gives C ≥ 0.46027. |
| Lemma T3 | Proved; sign slip in Σλk², harmless. 0 failures in 7 sets (up to 7.8·10⁷ pairs). |
| §5 at prime bases | Proved (from Lemma X). |
| [C] t = 3 family largest; second family; nothing grows | Confirmed by an exact search, including ≥ 4 columns and b = 84, 120, 168. |
| [C] (MC) false | Confirmed (b = 14: 15 × 2 with {45, 98}; b = 21: 16 × 2 with {1, 294}). |
| [C] (MC′) row at b = 21 | Confirmed: 15 × 3 with {147, 197, 294}. |

## 2. The notes in C4-M9

The author says "two notes at two places each", so the file has four bracketed notes, all dated
"2026-12-25 13:26 UTC". They are at lines 29 and 150 (the refuted sentences "≤ 0.155·b^s for b ≥ 15" and "the ratio falls
with b") and at lines 39 and 135 (the 5-column triple at b = 21; (NF) with c₀ = 5 in my reach). `c4m10-ref/C4-M9.notes.txt`
holds them verbatim.
- They state my results correctly.
- One detail: I found two triples with 5 columns at b = 21. The note mentions the one with scattered columns, which is
  enough for what it says.

**How I checked that nothing else changed.** This time nothing ran on ivory. On the M4, `c4m10-ref/notes.py` extracted the
text of C4-M9.md as my Read tool returned it, from a copy of my session transcript, and stripped the four notes (matching
nested brackets) from a copy of the current file. The transcript copy was deleted from the M4 at once. `diff` of the two
texts shows no difference except a final newline (218 lines).

## 3. The proofs, step by step

**Lemma T.**
- With t | B, y = kB/t and u = tx + k: n = (B/t)u, so n³/N = (B/t)³u³/(bB²) = B·u³/(t³b) = B·u³/M. **Right.**
- Write u³ = QM + R. Then n³/N = QB + BR/M with 0 ≤ BR/M < B, so w = ⌊BR/M⌋. **Right.**
- k = 0 is included. Then R = t³(x³ mod b), and w = κb^(s−1), which is Corollary W0.
- "At every s ≥ 1": only t | B is needed.
- The converse: if B ≥ M and R ≠ R′, then |BR/M − BR′/M| ≥ B/M ≥ 1, so the floors differ. **Proved.**
- At b = 21, s = 2 (B = 441 < 567 = 27b) only the direction "equal R ⇒ equal window" holds. That is all parts (a)–(c) of
  Theorem F3 use; (d) is stated only for B ≥ 27b.

**Lemma F3a.**
- **The prime 3.** I recomputed both factors:
  - (1 + 3α)² + (1 + 3α)(1 + 3β) + (1 + 3β)² = 3 + 9(α + β) + 9(α² + αβ + β²) ≡ 3 (mod 9);
  - (2 + 3α)² + (2 + 3α)(2 + 3β) + (2 + 3β)² = 12 + 18(α + β) + 9(…) ≡ 3 (mod 9).
- So v₃(u³ − u′³) = v₃(u − u′) + 1, and u³ ≡ u′³ (mod 3^(a+3)) ⇔ u ≡ u′ (mod 3^(a+2)). Since u − u′ = 3(x − x′), this is
  x ≡ x′ (mod 3^(a+1)). The same holds for u + 1. **Right.**
- **p ≠ 3, (⇒).**
  - The difference of the two congruences is 3(u − u′)(u + u′ + 1) ≡ 0. I recomputed it: (u + 1)³ − u³ = 3u² + 3u + 1.
  - If p ∤ 2u + 1, the two factors sum to the unit 2u + 1, so one of them is a unit and the other ≡ 0 (mod p^e).
  - Then u′ ≡ −1 − u, together with u′³ ≡ u³, gives u³ + (u + 1)³ = (2u + 1)(u² + u + 1) ≡ 0, hence u² + u + 1 ≡ 0 (mod p^e).
    **Right.**
- **p | 2u + 1.** Then p is odd (2u + 1 is odd) and p ≠ 3, so p ≥ 5, and u ≡ −1/2 is a unit.
  - If p | w (u′ = u + w): u′³ − u³ = w(3u² + 3uw + w²), and the second factor ≡ 3u² is a unit, so w ≡ 0 (mod p^e).
  - If p ∤ w: −w(2u + 1 + w) ≡ 0 forces w ≡ −(2u + 1) ≡ 0 (mod p), a contradiction.
  - **Right.** Every step is done modulo p^e, not only p.
- **(⇐)** is right.
- "In x": 3 is invertible mod p^e. **Right.**
- **Solvability.** p = 2: u² + u + 1 is always odd, so no solutions. p ≥ 5: (2u + 1)² ≡ −3, and −3 is a square iff
  p ≡ 1 (mod 3). Hensel applies because the derivative 2u + 1 is a unit. So there are exactly two solutions mod p^e.
  **Right.**
- **Proved.**

**Theorem F3.**
- (a) For x ∈ X₀, Lemma F3a (⇐) with x₀ gives equal residues mod 27b at k = 1, 2, and Lemma T (forward direction, valid
  for every B with 3 | B) gives equal windows. **Proved** at every s ≥ 1 with 3 | B. The statement says s ≥ 2, which is
  also what (c) needs.
- (b) Classes:
  - The conditions fix one class mod 3^(a+1), one class mod each p^e outside P₁, and two mod each p^e ∈ P₁. The two are
    distinct because 2x₀ + 1 = (2u₀ + 1)/3, and (2u₀ + 1)² ≡ −3 is a unit.
  - So X₀ is 2^ℓ classes mod 3b. Modulo b (the 3-part mod 3^a fixed) these are still 2^ℓ distinct classes.
- (b) Fibres:
  - x₀³ ≡ (−1 − x₀)³ (mod p) would need (2x₀ + 1)(x₀² + x₀ + 1) ≡ 0.
  - With x₀ = (u₀ − 1)/3, x₀² + x₀ + 1 = (u₀² + u₀ + 7)/9 ≡ 6/9 = 2/3. That is a unit for p ≥ 7, and p ≡ 1 (mod 3) means p ≥ 7.
  - So the two choices differ in x³ mod p, hence mod b, and the 2^ℓ classes lie in 2^ℓ fibres.
  - **Proved.**
- (c) 3b | B (3 | b, s ≥ 2) and 3b | bB, so each class mod 3b has exactly (b − 1)B/(3b) valid prefixes. Then
  |X₀||Y| = 2·2^ℓ(b − 1)B/(3b) = (4/3)·2^(ℓ−1)(1 − 1/b)·b^s. **Proved** (exact, s ≥ 2, 3 | b).
- (d) If B ≥ 27b, Lemma T's converse turns equal windows into equal residues. Lemma F3a (⇒) with x₀ := any element of X
  gives the description. The alternative at p^e ∈ P₁ exists only where 3x₀ + 1 is a primitive cube root.
  - So every X with these two columns has |X| ≤ 2^ℓ′(b − 1)B/(3b), where ℓ′ ≤ ℓ counts the p^e at which 3x₀ + 1 is a
    primitive cube root.
  - With ℓ = 0, X is one class mod 3b, hence one class mod b, hence one fibre.
  - **Proved, for B ≥ 27b only.** For B < 27b (e.g. b = 21, s = 2) the maximality is not proved. My exact count at (21, 2)
    agrees with it (§4).
- **Not proved: |Y(X₀)| = 2.** X₀ × Y(X₀) may have more columns. The statement does not claim it, and my data give exactly
  2 (§4).
- **The supremum.**
  - ℓ = 1: the least family base is 21 = 3·7, and (1 − 1/b)b^(−1/3) decreases for b > 4.
  - ℓ ≥ 2: b ≥ 3·7·13 = 273, and each further prime ≡ 1 (mod 3) (19, 31, …) multiplies 2^(ℓ−1) by 2 and b^(1/3) by more
    than 2. So r ≤ (8/3)·273^(−1/3) = 0.4105.
  - Hence sup r = r(21) = (4/3)(20/21)/21^(1/3) = 0.460272, attained at b = 21 for every s. **Right.**
- **"C ≥ 0.4602".**
  - (MF) at b = 21 for all s forces C ≥ r(21) − 4·21^(−s−1/3) for every s, hence C ≥ 0.46027 (the supremum over s).
  - So "C ≥ 0.4602" is right, though weaker than what the argument gives. The author's remark "(the supremum is not
    attained)" is true but does not lower the bound.

**Lemma T3.**
- (u′ + k)³ − (u + k)³ = D(S + 3kT + 3k²). I recomputed it.
- The weights λ = (k₃ − k₂, k₁ − k₃, k₂ − k₁) give Σλ = 0 and Σλk = 0. **Right.**
- Σλk² = **+**(k₁ − k₂)(k₂ − k₃)(k₃ − k₁). At k = (0, 1, 2) both sides are 2. The report writes "−(k₁ − k₂)(k₂ − k₃)(k₃ − k₁)",
  a sign slip, but it then says "= ±Π", and only ±Π is used. **Harmless.**
- Then 3DΠ ≡ 0 (mod t³b) and D = t(x′ − x), so t²b | 3Π(x′ − x). **Proved** (B ≥ t³b, t | B).
- The consequences:
  - one class modulo L = t²b/gcd(t²b, 3Π): right;
  - the count ⌈(b − 1)B/L⌉ ≤ (b − 1)B/L + 1: right;
  - "if b | L then one fibre": right;
  - "meeting two fibres needs a prime p | b with v_p(3Π) > 2v_p(t)": right;
  - "this does not bound |X| uniformly in t": right, since Π can be of order t³.

**§5 at prime bases.** Take y = kB/t with t = p^τ and p ∤ k (or y in (B/t)ℤ with t < √B). Then v_p(y) ≥ s − τ, and
s − τ > ⌊s/2⌋ exactly when τ < ⌈s/2⌉, i.e. t < √B up to rounding. Lemma X of [M9] forbids such columns, and y = 0 is
excluded by W0. **Proved** as stated: no column shared across fibres is a multiple of B/t with t < √B.

**[J] of §4 (two-column count at general t; densities).** Not checked as proofs (not asked). The data in §4 bear on them.

## 4. Tests and data

My programs, all my own and run on the M4:
- **`col4.c`: the exact search** over rectangles whose columns are all in (B/t)ℤ, meeting two fibres, with |X| ≥ 3 and
  |Y| ≥ 2. It does a depth-first search over column sets Y ⊆ {kB/t : 1 ≤ k < t} in increasing k, keeping at each node the
  window class X(Y) when it meets two fibres and has at least 3 elements.
  - Every such rectangle has X inside a node's class, because a subset of a one-fibre set is one-fibre. So the maxima are
    **exact for every |Y|**, including four or more columns.
  - Only t with no multiple t′ ≤ T dividing B is run, since C_t ⊆ C_t′.
- **`f3.c`:**
  - mode F: Theorem F3 from the windows, plus part (d) on every group when B ≥ 27b;
  - mode T: Lemma T on every x and every k, with the converse;
  - mode Q: Lemma T3 on every triple of columns and every group.
- **`grp.c`:** the largest two-fibre group for given columns, with its full Y(X).

**Lemma T** (`f3 T`, every valid x, every k ∈ [0, t)): (21, 2, 3), (21, 3, 3), (12, 2, 4), (12, 2, 6), (12, 3, 9), (20, 2, 5),
(8, 3, 4), (24, 3, 9), (63, 2, 3).
- 0 failures, in up to 2,861,568 cases per set.
- The converse (equal windows ⇒ equal R) has 0 failures at the three sets with B ≥ t³b: (21, 3), (8, 3, 4), (63, 2).
- The mutant (modulus t²b) fails in every set.

**Theorem F3 from the windows** (`f3 F`; every valid x grouped by its two windows):

| (b, s) | a, ℓ | largest two-fibre group = formula | fibres / classes mod b / mod 3b | \|Y(X)\| | ÷ b^s | ÷ b^(s+1/3) |
|---|---|---|---|---|---|---|
| (21, 2) | 1, 1 | 280 = 280 | 2 / 2 / 2 | 2 | 1.2698 | 0.4603 |
| (21, 3) | 1, 1 | 5,880 = 5,880 | 2 / 2 / 2 | 2 | 1.2698 | 0.4603 |
| (39, 3) | 1, 1 | 38,532 = 38,532 | 2 / 2 / 2 | 2 | 1.2991 | 0.3831 |
| (42, 2) | 1, 1 | 1,148 = 1,148 | 2 / 2 / 2 | 2 | 1.3016 | 0.3744 |
| (63, 2), (63, 3) (9 \| b) | 2, 1 | 2,604, 164,052 = formula | 2 / 2 / 2 | 2 | 1.3122 | 0.3298 |
| (147, 2) (7² \| b) | 1, 1 | 14,308 = 14,308 | 2 / 2 / 2 | 2 | 1.3243 | 0.2509 |
| **(273, 2)** | 1, 2 | **99,008 = 99,008** | **4 / 4 / 4** | **2** | **2.6569** | 0.4096 |
| (9, 3), (24, 3), (15, 3) | ℓ = 0 | no two-fibre group | — | — | — | — |

- Part (d), on every group at every set with B ≥ 27b (all but (21, 2)): 0 violations of "one class mod 3^(a+1); at each
  p^e ∥ m at most two classes, and two only as {r, −1 − r} with 3r + 1 a primitive cube root; size ≤ formula".
- The mutant "one class mod 3^(a+2)" fails on every group.

**Lemma T3** (`f3 Q`, every triple of columns, every group with three equal windows): (12, 3, 4), (8, 3, 4), (6, 4, 6),
(10, 3, 4), (12, 4, 6), (21, 4, 7), (4, 6, 8).
- 0 failures, in up to 77,771,820 pairs per set.
- The mutant "t³b | 3Π(x′ − x)" fails in every set.
- The mutant "without the 3" fails at (6, 4, 6) and (12, 4, 6). So, unlike the author's mutant, mine do fail.
- No group meets two fibres in these sets.

**The exact search over columns in (B/t)ℤ** (`col4`, `runA.out`; exhaustive over every t | B with t ≤ T and every column set,
meeting two fibres, |X| ≥ 3). Largest |X||Y|, by |Y|:

| (b, s), T | \|Y\| = 2 | \|Y\| = 3 | \|Y\| ≥ 4 | best ÷ b^(s+1/3) |
|---|---|---|---|---|
| (6, 2), 36 | 6 × 2 (0.333·b^s) | 3 × 3 (0.250) | none | 0.183 |
| (12, 2), 36 | 17 × 2 (0.236) | 10 × 3 | **10 × 4 (0.278)** | 0.121 |
| (14, 2), 28 | 24 × 2 (0.245) | none | none | 0.102 |
| (18, 2), 36 | 13 × 2 (0.080) | none | none | 0.031 |
| (20, 2), 20 | 31 × 2 (0.155) | none | none | 0.057 |
| (21, 2), 21 | **280 × 2 (1.270, t = 3)** | 32 × 3 (0.218) | none | **0.4603** |
| (24, 2), 36 | 82 × 2 | 82 × 3 | **82 × 4 (0.569)** | 0.197 |
| (28, 2), 28 | 96 × 2 (0.245) | 31 × 3 | 6 × 5 (0.038) | 0.081 |
| (30, 2), 30 | 37 × 2 (0.082) | none | none | 0.027 |
| (36, 2), 36 | 119 × 2 (0.184) | 94 × 3 | **94 × 4 (0.290)** | 0.088 |
| (42, 2), 21 | **1148 × 2 (1.302, t = 3)** | 128 × 3 (0.218) | 72 × 4 (0.163) | 0.374 |
| (48, 2), 48 | 335 × 2 | 335 × 3 | **335 × 4 (0.582)** | 0.160 |
| (60, 2), 18 | 284 × 2 (0.158) | 263 × 3 | **263 × 4 (0.292)** | 0.075 |
| (72, 2), 36 | 758 × 2 | 758 × 3 | **758 × 4 (0.585)** | 0.141 |
| **(84, 2)**, 12 | **4648 × 2 (1.318, t = 3)** | 518 × 3 (0.220) | 517 × 4 (0.293) | 0.301 |
| (96, 2), 12 | 2703 × 2 (0.587, 8 fibres) | 1352 × 3 | **1352 × 4 (0.587)** | 0.128 |
| **(120, 2)**, 24 | 2285 × 2 (0.317) | 2116 × 3 | **2116 × 4 (0.588)** | 0.119 |
| **(168, 2)**, 24 | **18704 × 2 (1.325, t = 3)** | 4157 × 3 | **4157 × 4 (0.589)** | 0.240 |
| (12, 3), 18 | 118 × 2 | 118 × 3 | **118 × 4 (0.273)** | 0.119 |
| (24, 3), 12 | 1963 × 2 | 1963 × 3 | **1963 × 4 (0.568)** | 0.197 |

- **Four or more columns:** the largest is the second family (B/9)·{1, 3, 5, 7} (or the same columns written with t = 18,
  27, 36) at every base with 12 | b. It is ≈ 0.57–0.59·b^s when 24 | b and ≈ 0.27–0.29·b^s when b ≡ 12 (mod 24).
- Otherwise it is small: 72 × 4 at b = 42 with t = 12, k = {1, 2, 8, 9}; 6 × 5 at b = 28.
- Its ratio to b^(s+1/3) falls with b. Nothing with four or more columns exceeds 0.59·b^s.
- **b = 168 = 24·7** (the brief's test of both families at once): the t = 3 family gives 18704 × 2 = 1.3254·b^s, which is
  (4/3)(167/168), Theorem F3 with ℓ = 1. The second family gives 4157 × 4 = 0.589·b^s. **No combination is larger.**
- b = 84 and 120 behave the same way.
- **The second family's size** (confirmed by `grp` at b = 24, 48 and 72 with its full Y(X) = the four columns): 82 × 4,
  335 × 4, 758 × 4, with 4 fibres. These are slightly above (16/27)(1 − 1/b)·b^s (0.5694 against 0.5679 at b = 24) and
  converge to it (0.5891 = 0.5891 at b = 168). I did not derive it.
- A new two-column rectangle at b = 96: 2703 × 2 in 8 fibres (t = 9, k = {1, 5}), 0.587·b^s. It is below the t = 3
  family's order and falling as a ratio to b^(s+1/3).
- **Exhaustive** for every t ≤ T dividing B, at the T in the table. Not covered: t > T (e.g. t > 24 at b = 168, t > 12 at
  b = 84 and 96).

**(MC) and (MC′)** (`grp`):
- b = 14, s = 2, Y = {45, 98}: a two-fibre group of 15, with Y(X) = {45, 98}.
- b = 21, Y = {1, 294}: a group of 16, in 3 fibres, with Y(X) = {1, 294}. Both counterexamples to (MC) are confirmed; the
  groups are one larger than the author's 14 × 2 and 15 × 2.
- (MC′) row at b = 21: Y = {147, 197, 294} carries 15 × 3 = 0.102·b^s, as stated.



## 5. What the record may state

- **Lemma T** is proved: w(x, kB/t) = ⌊B·((tx + k)³ mod t³b)/(t³b)⌋ for t | B, 0 ≤ k < t, every s ≥ 1. Equal windows ⇔
  equal residues when B ≥ t³b.
- **Lemma F3a** is proved.
- **Theorem F3** (a)–(c) are proved for 3 | b, s ≥ 2, ℓ ≥ 1. (d) is proved for B ≥ 27b; for B < 27b the maximality is only
  data.
  - |X₀||Y| = (4/3)·2^(ℓ−1)(1 − 1/b)·b^s exactly, with 2^ℓ fibres and 2^ℓ classes mod b.
  - Over the family, the ratio to b^(s+1/3) has supremum 0.46027 (b = 21) and tends to 0. (MF) needs C ≥ 0.46027.
  - That Y(X₀) has exactly two columns is data, not proved.
- **Lemma T3** is proved (the sign in Σλk² is a harmless slip).
- **§5 [P]** is proved: at a prime base, no column shared across fibres is a multiple of B/t with t < √B.
- **[C]** Exact search over rectangles with all columns in (B/t)ℤ meeting two fibres (s = 2: b = 6 … 168 including 24, 48,
  84, 120, 168; s = 3: b = 12, 24; every t ≤ T dividing B, T from 12 to 48):
  - the largest rectangle is the t = 3 family wherever 3 | b and a prime ≡ 1 (mod 3) divides b;
  - with four or more columns the largest is the second family (B/9)·{1, 3, 5, 7}, about (16/27)·b^s when 24 | b;
  - nothing reaches b^(s+1/3), and every ratio to b^(s+1/3) falls with b.
- (MC) is false (b = 14, 21). The (MC′) row at b = 21 is confirmed.

## 6. Not covered; slips; what runs

**Not covered.**
- Proofs of (MF), (MC′) and the [J] counts of §4 (not my task).
- A derivation of the second family.
- Exact searches beyond the sets of §4.
- The author's `W3/c4m10/` files: not read.

**Slips.**
1. Two busy counts were in the same call as a file copy. Each was repeated in a call of its own before the start.
2. The compiles in `smoke.sh` are recorded as "prog <pid> cc …", which is the compiler driver's PID. The compiler's own
   child processes were not recorded.
3. `notes.py` ran on the M4 in a foreground call of a few seconds (its PID is in `notes.pids`). The copy of my session
   transcript on the M4 was deleted in the same call.

4. I looked once at smoke, at 13:51:17 UTC, before my estimated due time (13:53); it had finished. I looked once at
   runA and runB, at 14:17:46 UTC; both had finished.

**Not reached.**
- t > T at each base of the table.
- Bases with 12 | b beyond 168, and s = 3 beyond b = 24.
- A derivation of the second family.

**What runs.**
- smoke (driver 55597), runA (55725) and runB (55726): program PIDs are in `smoke.pids`, `runA.pids` and `runB.pids`;
  `notes.pids` has the notes extraction.
- **Nothing of mine runs.** At 14:18:04 UTC, `ps -p` over all 70 recorded PIDs found none.
