# C4-AP: conjecture 4, all-pass rectangles on valid lists: a construction, or a bound that excludes them

Brief: `W3/BRIEF-C4AP.md`. Files: `W3/c4ap/`. Labels: [P] proved here in writing, [L] read elsewhere (place named),
[C] computed (file named; exhaustive or not said), [J] judgement or model. Notation of `W3/C4-PROVE.md` §1 [L]:
L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, e = L − 2s, B = b^s, U = b^(s+e); D(x), E(y), W(x, y), R_b, n_lo, n_hi; I = the band
{x : n_lo ≤ xB, xB + B − 1 < n_hi}; separated families, Lemma S, Theorem P, Corollary P′: `W3/C4-Q.md` §3 [L].
**Nothing here proves or refutes conjecture 4, and neither outcome of this line would decide it**: the pinned bound pays
for the output, so an all-pass rectangle contradicts nothing (C4.22 [L]); (Q) and statement (b) are only necessary
conditions for pointwise Orthogonal Vectors reductions (Lemma R of C4.4, Lemma T′ of C4.32 [L]). No new theorem is
claimed: below is what I prove and what a referee should attack first (§7).

## State

Started 2026-12-27 14:24 UTC; PLACEHOLDER-FINISH. One leg, written for the referee; the repair round is next. What runs
at hand-back: §7 (end).

## 0. Result in short

1. **Targets (§1)**: (Q), (b), (Q_S), their relations; the family chosen, TZ3, and its two statements (Y0), (X).
2. **[P] In two-part separated families the record's two suffix-side simplifications exclude each other (§2.1).**
   Lemma FZ: b^a ∣ x with 2a ≥ s+e+2 forces 0 into D(x), so such prefixes pass with no zero-window suffix; then a twin
   class meets the zero window in at most one suffix (Lemma 2P).
3. **[P] A three-part family TZ3 keeps both (§2.2)**: all suffixes of one twin class in the zero window share one E-list
   and the window 0^s. On TZ3 the suffix side needs no count, and **(Q) and (b) reduce to (Y0)** (one class mod P₁^s
   with 2s distinct nonzero labels) **and (X)** (a prefix count; for (b) with one prescribed set). Both sides of TZ3 are
   e^(Θ(b ln b)) as families.
4. **(Y0)**: [P] proved when P₁ ≥ 4s (Lemma G), but TZ3 needs P₁ < b^(1/6); [C] PLACEHOLDER-Y0-SHORT.
5. **(X) is open and no method in the record reaches it (§2.4)**: many j with the ≈ s digits of K²j² and the leading
   ≤ s digits of K³j³ distinct inside a zone of b − 1 − 2s digits. The existence proof's exterior count is the right
   kind but stops at guard width 0.15L (D needs L/2), at prime powers and at the progression; EX.18–21 govern the
   middle band, which TZ3 makes zero. Model [J]: (Q) yes from b ≈ 7.5·10³, (b) from b ≈ 4.9·10⁹.
6. **The bound (§3)**: C4.34's B^(1/2+o(1)) is the square root of a product bound; a common missed set (single mask)
   gains only b^(O(log b)). [P] Arguments that use only the window cannot go below B^(1/9) (family G with zero windows).
   [P] Proposition SF: every separated family has smaller side < 2.9·B^(1/3). [P] C4.13's extremal columns are dead on
   valid lists. No bound toward b^(O(1)) or 2^(o(b)).
7. **Data (§4)**: PLACEHOLDER-DATA-0.
8. **Verdict (§5): (K1), (K2) not met; (K3) met at the end of this leg, pending the repair round.**

## 1. The targets, exactly [P for the implications]

Pinned vocabulary (`Statements.lean` lines 67–122 [L]): valid lists = `JoinInput b X Y`; a pair passes = `JoinPasses b x y`;
an **all-pass rectangle** = valid X, Y with every pair passing; its entries are alive (D(x), E(y) duplicate-free).
- **(Q)** (C4.4 §8 [L]): ∃ c > 0, infinitely many b, an all-pass rectangle with |X|, |Y| ≥ 2^(b^c). Only c ≤ 1 can hold
  (|X|, |Y| ≤ b^(s+e) = 2^(O(b log b))).
- **(b)** (C4.32 [L]): ∃ c > 0, infinitely many b, a **single-mask** all-pass rectangle with |X|, |Y| ≥ 2^(cb): H ∩ G = ∅,
  r₁ + r₂ ∈ R_b, set D(x) = H and x ≡ r₁ (mod b−1) on X, set E(y) = G and y ≡ r₂ on Y.
- **Relations [P].** (b) ⇒ (Q) with every c′ < 1. Splitting by keys (set D(x), x mod b−1) × (set E(y), y mod b−1) cuts an
  all-pass rectangle into ≤ ((b−1)2^b)² single-mask all-pass ones; so sides ≥ b·2^((1+c)b) give (b); (Q) as stated
  (2^(b^c), c ≤ 1) does not.
- **(Q_S)** (C4.5, C4.22 [L]): (Q) inside one separated family ⟺ single-entry counts N_X, N_Y ≥ 2^(b^c) joined by one
  digit set Z (Corollary P′).
- **Family chosen: TZ3 (§2.2)**, Z = Z₀ := [1, b) ∖ set(E₀) (b − 1 − 2s digits, the largest possible), prefixes Mx·ℤ ∩ I
  in one class mod b − 1, suffixes ONE twin class inside the zero window. Why: it is the only family I know in which one
  side needs no count (an existence statement and an exact size), no window digit enters any pair, and the zone is
  maximal; the price is a smaller prefix progression than Proposition F's. Targets inside TZ3:
  **(Y0)** ∃ a unit η₀ mod P₁^s: the 2s labels of (b/P₁)^s·η₀ (digits 0..s−1 of its square and cube) are distinct, nonzero;
  **(X)** N_X := #{j : Mx·j ∈ I, ≡ r₁, D duplicate-free, set D ⊆ Z₀} ≥ 2^(b^c); for (b): N_X(H) (set D = H) ≥ 2^(cb).

## 2. The construction (first attack)

### 2.1 Two parts do not suffice [P]

**Lemma FZ.** Let x be valid, b^a ∣ x, 1 ≤ a ≤ s+e−1, 2a ≥ s+e+2. Then 0 ∈ D(x) (in the square list).
*Proof.* x = b^a·x′, len(x′²) ≤ 2(s+e−a) ≤ s+e−2 < s. (xB)² = x′²·b^(2a+2s) and the other end is (xB)² + δ,
δ = (B−1)(2xB+B−1) < (2x+1)B² < b^(3s+e+1) ≤ b^(2a+2s). Adding δ changes only positions < 3s+e+1 (those of (xB)² are 0),
so both squares have length T = 2a+2s+len(x′²) and the same digits at every position ≥ 3s+e+1; positions
[3s+e+1, 2a+2s) are zeros, a nonempty range. The top s positions [T−s, T) contain 2a+2s−1 because len(x′²) < s, and all
of them down to it are common, so `commonTop` (cap s) contains that zero. ∎ (2a ≥ s+e+3 gives two zeros: "Why g",
`W3/C4-Q.md` §3 [L].) [C] `fz_check.txt` (pinned `D_list`, b = 57, 70, 84, 100, every a, all or 3,000 random x = b^a·x′):
0 ∈ D(x) for every x tested exactly when 2a ≥ s+e+2; at 2a = s+e+1 the share is 58 % (b = 70), 26 % (b = 84), against
13–21 % for smaller a: elevated (position 3s+e is common whenever δ < b^(3s+e)), not forced.

A zero-window suffix (y³ < b^L) has window 0^s (Lemma Z, `W3/C4-QS.md` §2 [L]); a pair with 0 among its forced digits
then fails. **Lemma 2P.** In the shape of Propositions F and G (Mx = P^(2s+e)Q^α, My = Q^γ, b = PQ coprime, exponents the
same at every prime of Q in units of v_p(b)), with twins (2γ ≥ s: E(y) depends only on y mod P^s [L]): if some prefix
has 0 ∉ D(x), Lemma FZ (b^α ∣ x) gives 2α ≤ s+e+1, the family condition α + 2γ + 1 ≥ 2s+e gives γ ≥ (3s+e−3)/4,
and members of one twin class differ by multiples of P^s·Q^γ ≥ P^s·Q^((3s+e−3)/4) > (PQ)^((2s+e)/3) for s ≥ 10
(exponents (s−e)/3 and (s−e−9)/12). So **a twin class meets the zero window in at most one suffix.** [C] `run_b_full.out`:
PLACEHOLDER-2P.

### 2.2 Three parts: TZ3 [P]

**Definition.** b = P₁P₂Q, pairwise coprime, P₁ ≥ 3, P₂, Q ≥ 2 (each a product of full prime-power parts of b).
Exponents per prime, in units of v_p(b): on P₁ α = 2s+e, γ = 0; on P₂ γ₂ = ⌈s/2⌉, α₂ = max(⌈e/3⌉, ⌈(s+e−γ₂)/2⌉,
2s+e−2γ₂); on Q a₀ = ⌊(s+e+1)/2⌋, γ_Q = max(⌈s/2⌉, ⌈(2s+e−a₀)/2⌉). Mx = P₁^(2s+e)P₂^α₂Q^a₀, My = P₂^γ₂Q^γ_Q,
F_x = {x valid : Mx ∣ x}; for η₀ put y₀ = (b/P₁)^s·η₀ and Y(η₀) = {y : My ∣ y, y ≡ y₀ (mod P₁^s), y³ < b^L}.

**Lemma TZ.** (a) (Mx, My) satisfies the family conditions (per prime: P₁ as in Proposition F; P₂ and Q by the maxima;
3α ≥ e), so Lemma S holds on F_x × F_y: the window of (x, y) is win(y). (b) Every y ∈ Y(η₀) has E(y) = E₀ := E(y₀):
y², y³ ≡ 0 mod (P₂Q)^s (2γ₂, 2γ_Q, 3γ ≥ s) and ≡ y₀², y₀³ mod P₁^s, so y² mod B, y³ mod B are fixed by CRT. (c) win(y) = 0^s
on Y(η₀) (Lemma Z). (d) b^a ∣ Mx exactly up to a = a₀ and 2a₀ ≤ s+e+1, so Lemma FZ forces no zero on the x with
v_b(x) = a₀ (when s+e is odd about half of them get the elevated zero of §2.1; a₀ = ⌊(s+e)/2⌋ avoids it at the price
of γ_Q larger by ≤ 1; the computations use ⌊(s+e+1)/2⌋). (e) Members of Y(η₀) are spaced by P₁^s·My, prime to b − 1, so
each class mod b − 1 holds ≥ ⌊|Y(η₀)|/(b−1)⌋ of them; |Y(η₀)| ≥ ⌊(⌊C/My⌋ − P₁^s + 1)/P₁^s⌋ + 1, C = ⌊(b^L−1)^(1/3)⌋. ∎

**Theorem TZ (reduction) [P].** Let η₀ satisfy (Y0) and r₁ + r₂ ∈ R_b. With X = {x ∈ F_x ∩ I : x ≡ r₁, D(x)
duplicate-free, set D(x) ⊆ Z₀} and Y = {y ∈ Y(η₀) : y ≡ r₂}, X × Y is an all-pass rectangle of valid lists, and for
every H, X_H × Y (X_H: set D(x) = H) is a single-mask one. *Proof.* Lemma 1.1 of C4.3 [L]: (i) x ∈ I, y < B; (ii)
residues; (iii) D(x), E₀ duplicate-free and disjoint (D ⊆ Z₀); (iv) the window is 0^s (Lemma TZ (a), (c)) and 0 ∉ E₀,
0 ∉ Z₀. All y share the list E₀ (Lemma TZ (b)). ∎

**Sizes [P, asymptotic].** π₁ = log_b P₁, Q = b^q: log_b|F_x| = s(q/2 − π₁) + O(1), log_b|Y(η₀)| = s(1/6 − q/4 − π₁/2)
+ O(1). Both positive iff π₁ < min(q/2, 1/3 − q/2), hence P₁ < b^(1/6); for P₁ fixed both are b^(Θ(s)) = e^(Θ(b ln b))
for every q ∈ (0, 2/3), balanced at q = 2/9 (b^(s/9 − O(s/ln b))). Such bases are infinitely many (b = 3·2^m·p, p a prime
of the right size with 3·2^m·p ≢ 1 mod 5, by the prime number theorem in progressions [L]; b even gives 0 ∈ R_b).
[C] `tz3_scan.txt` (all splits of every admissible b ≤ 40,000): both sides ≥ 1 first at b = 1,410 = 3·47·10
(|F_x| = 24,986 exactly, `tz3_exact.txt`; |Y(η₀)| ≈ 2^2.9 per residue); ≥ 2^64 first at b = 3,354 = 3·86·13.

### 2.3 The suffix side: (Y0)

(Y0) depends only on (P₁, b/P₁, s) (Lemma TZ (b)). [C] PLACEHOLDER-Y0.
**Lemma G (greedy) [P].** If P₁ is prime and P₁ ≥ max(5, 4s), (Y0) holds. *Proof.* Choose η₀'s P₁-adic digits in turn.
By Lemma D of `W3/C4-QD.md` [L] the level-k label is c_k + (b/P₁)·a_k, with c_k ∈ [0, b/P₁) fixed by lower digits and
a_k ∈ [0, P₁) moved bijectively by the new digit t, for square and cube (steps 2y(·)t, 3y²(·)t; P₁ ∤ 6, y a unit; (D1)
as corrected [L]). A value is hit by ≤ 1 digit per list; the two new labels coincide only if c_k = c′_k and a_k = a′_k,
linear in t with slope ∝ y(2 − 3y) mod P₁, nonzero once y ≢ 2/3 at level 0. So ≤ (2k+1) + (2k+2) = 4k+3 < P₁ digits are
bad at level k ≥ 1; at level 0 the units y ≢ 1, 2/3 work (labels (b/P₁)·((b/P₁)^(−1)y^j mod P₁), nonzero). ∎
[C] `lemmaG_check.txt`: b = 2P₁ with P₁ = 53, 61, 73, 83 (P₁ ≥ 4s): good classes found at once (≥ 1.2·10⁵ each).
**Where it stops:** TZ3 needs P₁ < b^(1/6), Lemma G P₁ ≥ 4s ≈ 0.4b; in between the obstruction is the load (earlier
labels with the same offset mod b/P₁). The tail recursion TL.6 stops at the progression (its Proposition TV needs the
root uniform mod b^r; here y ≡ 0 mod My; `W3/C4-QD.md` §4(b) [L]); its P-adic transfer is L2 of C4.22, open.

### 2.4 The prefix side: (X), its model, where each method stops

**(X) in single-entry form [P].** x = Mx·j = b^(a₀)·x′, x′ = K·j, K = P₁^(2s+e−a₀)P₂^(α₂−a₀) (j prime to Q). As in Lemma FZ
the ends agree at every position ≥ 3s+e+1, which is position s+e+1−2a₀ ∈ {0, 1} of x′²: the square list is the **whole
digit string of K²j²** (≈ s digits, possibly without its last); the cube list is the leading ≤ s digits of K³j³ (≈ 1.5s
digits; the ends agree above about position s/2 of it). So (X) reads: **many j in an interval of length |F_x| =
b^(s(q/2−π₁)+O(1)), in one class mod b − 1 and the band, with the digits of K²j² and the leading digits of K³j³ distinct
inside Z₀** (for (b): forming the set H). The free length of j is about a ninth of the s square labels at q = 2/9.
[J] In K²j² the bottom ≈ s/9 digits follow j b-adically (Q choices per digit, Lemma D with the roles of the parts
exchanged), the top ≈ s/9 move archimedeanly (step ≈ 2b^(8s/9) per unit of j), the middle ≈ 7s/9 are Weyl-type
(K²j²/b^k mod 1); all of them, and the ≈ s cube labels, are functions of j's s/9 free digits.

**Model [J]** (`model_tz.txt`; random digits, band and short lists ignored, P₁ = 3, q optimised). N_Y is exact (§2.2).
N_X ≈ |F_x|/(b−1)·(b−2s−1)_(2s)/b^(2s) (density ≈ e^(−0.072b)); N_X(H) ≈ |F_x|/(b−1)·(2s)!/b^(2s) (density ≈ e^(−0.52b)).
Both sides ≥ 1 for (Q) from b ≈ 7.5·10³ (≥ 2^64 from ≈ 1.2·10⁴); for (b) from b ≈ 4.9·10⁹ (≥ 2^(b/100) from ≈ 10¹⁰);
asymptotically 2^(Θ(b log b)). Same verdict as C4-Q §5 for Proposition F (crossover ≈ 3·10³ there). **Accuracy [P]:**
the family has e^(Θ(b ln b)) entries, so N_X ≥ |F_x ∩ I|·e^(−K₀b) with ANY constant K₀ suffices; accuracy is not the issue.

**Where each method stops.**
- *The existence proof's exterior count* (`Joint.ExteriorEstimate`, the `exterior` field of `Joint.Bounds`, relative
  accuracy 1/5; `Z12/READING-MATH.md` §1.1–1.2, `Z12/N4-EXTERIOR.md` §1 [L]): the right KIND (injective digits at both
  ends of both words at density e^(−Θ(b)), high digits by the conjecture-3 leading-curve argument). It stops at
  (i) **width**: guards g = ⌊3ηL⌋, 0 < η ≤ 1/20 (`Joint.from_three_estimates`, h1), and `Low.guard_room` needs
  4g + 4 ≤ L − 2 (I5, `Z12/N4-EXTERIOR.md` §3.1); D is the top s ≈ L/2 digits of n² and n³; (ii) **domain**: all roots of
  A_b, not the progression Mx·ℤ (modulus b^((1−q/2+π₁)s+O(1))), on which the width-s top word of x² is all of K²j²;
  (iii) **bases**: 2^k, prime powers with b mod 4 ≠ 3, b mod 5 ≠ 1 (Z12.4, Z12.7, Z12.8); no extension as it stands
  (Z12.9 [L]); live separated families need two coprime parts (Proposition PP of C4-Q [L]), TZ3 three. The condition
  "duplicate-free inside Z₀" IS of its kind (an injection of the guard digits into a token inventory; the package
  handles weighted inventories, `Z12/READING-MATH.md` §1.5 (vi) [L]); it is not the accuracy or the event that fails.
- *EX.18–EX.21* (entries in `EXPERIMENTS.md` [L]): accuracy N^(−η) = e^(−Ω(b ln b)) in total variation, ample. They stop at
  (i) **location**: cube digits in [L, 2L) (EX.20 [L+δL, 2L); EX.21 a word ending at 2L, a square word around L, low
  digits of n; "a word ending lower multiplies the real frequencies by a power of b"); D lies at [2L−s, 2L) of n² and
  [3L−s, 3L) of n³, and the window they govern is 0 on TZ3; (ii) **form** [P]: D takes ≤ |F_x| ≤ b^(s/3) values among
  b^(2s) cells, so no total-variation law can describe it (distance ≥ 1 − b^(−5s/3)); EX.21's widths stay below 2/3 of
  the free length for the same reason. Within their range a TV law would count any event, "duplicate-free inside Z₀"
  included (a sum over cells, error far below the density): the event is of their kind, the words are not. The count
  must follow j (a curve), not equidistribute labels.
- *Lemma R2 and the carry statement (K)* (`W3/C4-QS.md` §3, `W3/C4-QC.md` §4 [L]): designable depth r ≈ log_b|F_x| ≈ 0.1s,
  so a design reaches ≈ 5 % of the labels; the rest are functions of it. *Lemma PB* [L]: product targets give < 1 entry.
- [J, from memory, not checked] Digit results for squares (Mauduit–Rivat; Maynard's large-base methods) exclude a bounded
  number of digits or fix digit sums; I know of none making the ≈ s digits of K²j² pairwise distinct.

## 3. The bound (second attack)

**Where C4.34's B^(1/2) comes from** [L, `contrib/lumen/missing-digit/NOTES.md` §2–4, re-derived in outline]. The
theorem bounds the PRODUCT mn ≤ b^(e+2)·B·τ(B)·A^q; B^(1/2+o(1)) is its square root. The common offset after T rows
(j ↦ j + T translates every column's residue by one amount) makes the variance statistic periodic mod T, so the
argument sees the rectangle only through occupied classes modulo growing moduli H; terminal rectangles have ≤ b
suffixes, ≤ B/H* prefixes, and number ≤ A^q·H*: the factor B. It cannot tell a balanced rectangle from a lopsided one.
**A common missed set [P, a modification of C4.34 §3 [L]; not checked by computation].** On a single-mask all-pass
rectangle every column misses the same F = H ∪ G (|F| ≥ 2s) at every window digit. Take w_z(j) = n³ mod N unshifted:
every t in the |F| intervals [fN/b, fN/b + J), f ∈ F, gives no hit, so V(j) ≥ |F|·n′²α³ and (2) becomes m′n′ ≤ AT/|F|;
(1) improves by |F|^q = b^(O(log b)). The exponent of B does not move.
**Window-only arguments cannot reach (K1) [P, from family G and Lemma Z of `W3/C4-QS.md` [L]].** With P = b^(4/9),
Q = b^(5/9) (coprime, b = PQ) family G has |F_x| ≥ (1−1/b)(Q/P)^s − 1 = b^(s/9)(1 − o(1)) prefixes and
⌈b^((2s+e)/3)/Q^s⌉ ≥ b^(s/9) zero-window suffixes (Corollary GZ), and every pair of these valid lists has window 0^s,
which avoids every F ∌ 0. So any bound that uses only "every window misses a common set F" (C4.34's hypothesis, or
the single-mask form above) leaves smaller sides ≥ B^(1/9) possible: a (K1) proof must use D(x), E(y) themselves.
[C] `famg_window.txt`: b = 70, 66, 90, all pairs (459,784): every pinned window is 0^s.

**Proposition SF [P].** For every separated family with |F_x|, |F_y| ≥ 2: |F_x|·|F_y|² ≤ 24·b^s, so the smaller side is
< 2.9·B^(1/3). *Proof.* |F_x| ≤ 2U/Mx, |F_y| ≤ 2B/My (as in Proposition T of `W3/C4-QE.md` [L]); the third family
condition, α_p + 2γ_p + v_p(3) ≥ v_p(b)(2s+e), multiplied over p, gives Mx·My² ≥ b^(2s+e)/3. ∎ [C] `sf_check.txt`: every
b ≤ 150, every exponent vector, 197,479 families with both sides ≥ 2, largest ratio to 24·b^s 0.22. With Lemma T0 of
`W3/C4-QE.md` [L, the second referee's reading: (S1)–(S3) on all pairs] the same holds for every such rectangle. So the
record's algebraic constructions, TZ3 included, live below B^(1/3); C4.34 allows B^(1/2+o(1)); both allow 2^(cb).

**C4.13's extremal family is dead on valid lists [P].** Columns y = kB/3 (3 ∣ b, `W3/C4-M10.md` [L, by its entry]): for
s ≥ 2, 9 ∣ B, so y² = B·(k²B/9) ≡ 0 mod B, E(y) has s zeros, every pair fails (iii). Its live relatives are the separated
families with live entries, capped by Proposition SF, all-pass on TZ3 only as far as (Y0) and (X) hold.

**What a (K1) proof would have to show [P + J].** At a TZ3 base with (Y0) one good prefix gives a single-mask all-pass
rectangle {x} × Y with |Y| ≥ ⌊|Y(η₀)|/(b−1)⌋ = b^(Θ(s)), and X_H × Y for every H. So (K1) implies N_X(H) ≤ 2^(o(b)) for
every H on TZ3 [P]: prefixes of Mx·ℤ ∩ I with a prescribed D-set must be rare, where the model puts 2^(Θ(b log b)) from
b ≈ 5·10⁹ [J]. That needs a forced repetition or exclusion in the digits of K²j², K³j³ of the kind of Lemma FZ, which TZ3
avoids; I know of none [J]. No argument toward b^(O(1)) or 2^(o(b)) was found.

## 4. Data [C]

Programs (own transcription of the pinned text, `pinned.py`; its self-test `selftest_2_14.txt` gives Z = 0, 1, 1, 13, 5,
23, 27 at b = 7, 8, 9, 10, 12, 13, 14, the record's values, and agrees with the four-condition form on every pair of
b ≤ 14). Long runs on the second machine (`run_1.sh`, `run_2.sh`), outputs copied to `W3/c4ap/`.

**(a) Largest all-pass rectangles on complete valid lists** (`allpass.py`; exhaustive: complete lists, the exact pass
graph, a depth-first search for the largest m × m rectangle without cut unless marked; `allpass_10_20.txt`,
`run_1_allpass.out`). Columns: alive prefixes / suffixes, Z, largest |X| at |Y| = 1, largest |Y| at |X| = 1, largest
min side; single mask: largest min side, largest product, first-moment model side (§ header of `allpass.py`), largest
one-key classes.

PLACEHOLDER-TABLE-A

PLACEHOLDER-A-TEXT

**(b) Upper bound for single-mask rectangles at larger bases** (`classes.py`, exhaustive: a single-mask rectangle lies in
one prefix and one suffix key class, so its smaller side is at most the smaller of the two largest classes;
`run_1_classes.out`): PLACEHOLDER-B.

**(c) (Y0) for P₁ = 3** (`tz_check.py y0`, depth-first over η mod 3^s, labels exact; `run_2_y0.out`): PLACEHOLDER-C.

**(d) TZ3 at b = 1410, 1830, 3354, 7872** (`tz3.py check`; `run_2_tz3.out`, the b = 1410 lines also in
`run_2_tz3_first_attempt.out`): PLACEHOLDER-D

**(e) Two-part families** (`tz_check.py full`, `run_2_twopart.out`): PLACEHOLDER-E

**Against the model.** PLACEHOLDER-MODEL

## 5. Kill criterion and verdict

- **(K1) not met.** No bound below B^(1/2+o(1)); no argument from the window alone can go below B^(1/9); on TZ3 a (K1)
  bound would force the prefix count below the model by 2^(Θ(b log b)), i.e. a forced repetition in the top digits of
  (Mx·j)², (Mx·j)³ that the model does not see (§3). For the model's prediction it would mean that prediction is wrong.
- **(K2) not met.** Neither (Q) nor (b) is proved at any base; Theorem TZ reduces both to (Y0) and (X), proves neither.
- **(K3) met at the end of this leg, pending the repair round.** The single-entry statements a proof needs (TZ3, §1,
  §2.4): **(Y0)** (one class) and **(X)** (resp. N_X(H) ≥ 2^(cb)). Where each method stops: §2.3 (Lemma G needs
  P₁ ≥ 4s, TZ3 P₁ < b^(1/6); TL.6 at the progression), §2.4 (exterior count: width 0.15L against L/2, prime powers, all
  roots; EX.18–21: middle band and total width, the part TZ3 removes; R2/(K): depth ≈ 0.1s). Data: §4.
- **For the dead-ends file.** *C4-AP (2026-12-27): (Q) and (b) of C4.32 from both sides; neither decides conjecture 4.
  In two-part separated families twin classes and the zero window exclude each other (Lemma FZ: b^a ∣ x, 2a ≥ s+e+2
  forces 0 into D(x)); a three-part family TZ3 keeps both and reduces (Q), (b) to one existence statement (Y0) (proved
  for P₁ ≥ 4s, TZ3 needs P₁ < b^(1/6); PLACEHOLDER-Y0-DE) and a prefix count (the digits of K²j² and the top digits of
  K³j³ distinct inside b − 1 − 2s digits) that no method in the record reaches (the existence proof's exterior count:
  guards ≤ 0.15L, prime powers; EX.18–21: the middle band, zero on TZ3). Model: (Q) from b ≈ 7.5·10³, (b) from ≈ 4.9·10⁹.
  Bound: nothing below B^(1/2+o(1)); window-only arguments stop at B^(1/9); separated families < 2.9·B^(1/3).
  PLACEHOLDER-DATA-DE*

## 6. What was read, what was not

**In full:** the brief, `TOOLS/IVORY-RULES.md`, `W3/C4-Q.md`, `C4-QS.md`, `C4-QC.md`, `C4-QE.md`, `C4-QD.md` (with their
referees' notes), `contrib/lumen/missing-digit/NOTES.md`, `Statements.lean` lines 1–125, `Basic.lean`'s definitions.
**In part:** `W3/C4-PROVE.md` lines 1–120; `W3/C4-REFUTE.md` lines 80–120, §8–9; `W3/C4-WQR.md` §1, §4; `Z12/READING-MATH.md`
§1; `Z12/N4-EXTERIOR.md` by search; EXPERIMENTS C4.34, C4.32, C4.33, EX.20, EX.21, titles of C4.4–C4.31, EX.18, EX.19, Z12.x.
**Not read:** `contrib-checks/pr196/` (its data quoted from the C4.34 entry); the texts of EX.18–21; TL.6's notes;
`W3/C4-M10.md`; C4.23–C4.31 beyond titles; `W3/C4-QT.md`, `C4-QW.md`, `C4-QX.md`; the referee reports themselves;
`Z12/CONSEQUENCES.md`; the outside Lean package; `Digit.lean`, `check.py`; Lemma T0's own text.

## 7. Attack first, weakest steps, slips, what runs

**Attack first.** (1) Lemma FZ and Lemma TZ (d): that the ends agree at every position ≥ 3s+e+1 and that nothing else
forces 0 or a repeat into D(x) on TZ3 (tested on samples only, §4). (2) Lemma TZ (a), (b): exponents per prime, v_p(3),
the twin identity for three parts (checked with the pinned definitions on the suffixes of §4). (3) Lemma 2P covers the
shape of Propositions F and G only; a family that splits Q is TZ3. (4) Lemma G uses (D1) of `W3/C4-QD.md` as corrected.
(5) Proposition SF uses Lemma T0 in the second referee's reading. (6) The common-missed-set step of §3 rests on C4.34 §3
as read, not re-derived line by line.
**Weakest steps.** Everything about (Q) and (b) themselves is model [J]; Theorem TZ is [P] with two open hypotheses. The
model ignores the band (a loss ≤ b^(1/3)) and short lists and treats the labels of K²j², K³j³ as random digits; no data
at TZ3 bases can test it (predicted counts there are 2^(−100) and below).
**Slips.** (1) My first construction was the two-part family (`tz_sizes.py`, its scan, run B's second half); its prefixes
are dead by Lemma FZ, found while writing; kept only as evidence for Lemma 2P. (2) My first three detached starts on the
second machine (PIDs 5402, 5403 at 14:28:50 UTC, 5514 at 14:35:35) never ran: the copy did not keep the execute bit and
`./run_*.sh` failed silently into /dev/null; found at my first look, 14:48:14. Replaced by two sequential drivers started
with `sh` (14:48:52: PIDs 5747, 5748; at most six processes). (3) Driver 5748 reached b = 1830 in its first minute, where
`tz3.py` listed the whole twin class (2.85·10⁹ suffixes); I stopped it by PID (5748, 5763, 5764) at 14:49:32 UTC at
4.2 GB resident, kept its b = 1410 lines (`run_2_tz3_first_attempt.out`), changed both scripts never to list a class,
tested b = 1830 in the foreground (timeout 300) and restarted the driver at 14:50:36 (PID 5900). (4) One busy count
(14:49) was read in a call that also copied files; it was repeated in a call of its own before each later start.
PLACEHOLDER-SLIP3(5) On ivory three instant inline commands
(two edits of my scripts, one listing of bases) ran under `timeout 20` without `nice`/`ionice`/`ulimit`; every
computation ran with all four after a load reading below 0.6.
**What runs.** PLACEHOLDER-RUNS
