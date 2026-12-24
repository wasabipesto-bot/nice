# P6 for every large base: templates with large coefficients (wave 2, assignment P6B)

**Status wording of §§7b, 7c, 7c′ updated on 2026-12-24 04:08 UTC (`date -u` in the same call) after the referee's verification (`W2/REFEREE-P6B-AB.md`, sections "Part A: verification" and "Part B: verification"); no mathematics and no numbers changed. Further status wording (§0 item 6, the status paragraph, §7a heading and outcome, §7b heading with the director's dated note removed as redundant, §7c's last sentence) updated on 2026-12-24 04:09 UTC (`date -u` in the same call) after `W2/REFEREE-P6B-CERT.md` and `W2/REFEREE-P6B-AB.md`; again no mathematics and no numbers of mine changed.**

**Refereed once on 2026-12-23 (`W2/REFEREE-P6B.md`, scripts `W2/p6b-ref/`): no error in the proof of Theorem P6\*; the referee's two repairs (Corollary 1, §7 method 2) applied 2026-12-23 17:39 UTC (`date -u` in the same call); method 1 of §7 then run in full (§7a).**

*Written 2026-12-23 from 16:35 UTC (`date -u` at 16:35:00 before the first file was written) by one agent of this
program, alone, no subagents. Folder `W2/p6b/`; computations on ivory (under a second each, under the wrapper of
the machine rules (not published)) and on the M4 (`~/claude/w2-p6b/`, `nice -n 19`, one process at a time). Labels: **[P]**
proved here, proof in this report; **[V]** verified by computation (script, command, output named); **[R]** read in
the record (place given); **[J]** my judgement. P = this program's directory.
Refereed once, see the first line.*

## Status after refereeing

**Theorem P6\* (final form, as refereed once; written proof, not in Lean).** Let b ≥ 2 with b mod 5 ≠ 1, b mod 4 ≠ 3
and K := ⌊(b − 2)/5⌋ ≥ 1,404 (equivalently b ≥ 7,022). Then for every r with r²(r + 1) ≡ b(b − 1)/2 (mod b − 1) and
C = {n ∈ I_b : n ≡ r (mod b − 1)}, Λ_C = Λ_triv; equivalently every weighting w and modulus M with
Σ_{digits of n², n³} w constant mod M on C has w ≡ α + β·d with (b − 1)β ≡ 0 (mod M).

The referee (`W2/REFEREE-P6B.md`) found no error in its proof and recomputed it independently (12 bases 7,022–25,005,
68 classes; index exactly b − 1 in all classes of 7,022 and 7,029). Repairs applied: the proviso in Corollary 1 (and
§0 item 3); §7 method 2 rewritten (its F0 check fails at ≥ 522 bases of 810–3,201). **Not checked by the referee:**
my own programs and outputs beyond the files he names; the §7 class counts and cost samples (read only); the outputs
of `explore.py`, `sqpairs.py`, `sets.py`; the lower-K variant of F0 in §9 (not written out); the below-threshold
sample (read only). The certificate runs of §7a, §7b and §7c are verified by the referee's independent programs:
3,202–7,021 in `W2/REFEREE-P6B-CERT.md` (Verdict: 2,292 bases and 17,691 root classes derived by his own enumeration, "17,691 of 17,691 verified, 0 failures", none missing, none extra, no duplicates; record entry BX.8); 810–3,201 and 101–809 in `W2/REFEREE-P6B-AB.md`, sections "Part A: verification"
(9,452 of 9,452 classes, 0 failures) and "Part B: verification" (2,145 of 2,145 classes, exact mode, 0 failures).

## 0. Result in brief

1. **[P] Theorem P6\*.** For every admissible b ≥ 7,022 and every root class C of A_b, Λ_C = Λ_triv; that is, P6(b, C)
   holds: the only congruences of the digit histogram of n², n³ on C are the trivial ones. (The first admissible bases
   per residue of b mod 5 are 7,022, 7,028, 7,024, 7,025 for b ≡ 2, 3, 4, 0; the condition is K ≥ 1,404, K = ⌊(b − 2)/5⌋.)
   With the verification at 12 ≤ b ≤ 100 (BX.6), what remains of item P6 is a finite computation at 101 ≤ b ≤ 7,021 (§7).
2. **[P] The template part (the referee's TC′, changed).** Allowing large coefficients, three explicit families of
   template pairs (degree ≤ 13) give, for every label t ≥ 9 and for t = 4, 6, 7, a template vector
   τ_t = e_t − e_c − e_{t−c} + e_0 with c = 1, 8, 3 for t ≡ 1, 2, 0 (mod 3). They are unitriangular, so for every B ≥ 9
   their span is exactly Λ_0^{≤B} ∩ ker ψ, and with Λ_0 ∩ Z^[0,8] they span Λ_0 ∩ Z^[0,B] (TC\*, §3).
3. **[P] Why labels 2, 3, 5, 8 never get a pivot.** For every polynomial with nonnegative integer coefficients, no cube
   coefficient is 2 or 5, and the numbers of cube coefficients ≡ 1 and ≡ 2 (mod 3) equal the numbers of coefficients
   ≡ 1 and ≡ 2 (mod 3). So every template vector, of any degree and height, lies in the kernel of
   ψ = (v_2, v_5, φ_1, φ_2) (φ_i = sum of the coordinates at labels ≡ i mod 3), provided the cube coefficients that do
   not cancel between the two polynomials are below b (true for every template vector used here): every template lattice has corank
   at least 4 in Λ_0 (exactly 4 once large coefficients are allowed, item 2), and the missing directions are labels
   2, 3, 5, 8 (Proposition 1). The referee's TC′ needs the
   term Λ_0 ∩ Z^[0,8], and S8 is exactly the statement that Λ_C reaches the four invariants.
4. **[P] The small-label part (the referee's S8, replaced by S8\*: Φ(Λ_C) = M).** Five explicit vectors of Λ_C —
   three "W-type" double differences (Theorem D's construction applied to three pairs of polynomials) and two
   "Q-type" square-template vectors (a pair of polynomials with equal coefficients but different squares, with a
   13-digit absorber whose digits never carry) — have images under Φ = (ψ, σ) generating the index-3 lattice M; with
   item 2 this gives Λ_C = Λ_triv (§4–§5). S8 follows as a corollary for b ≥ 7,022.
5. **[V]** Every construction checked by exact integer arithmetic: 54 bases (48 consecutive admissible bases
   7,022–7,100, all residues of b mod 5 and mod 3, and 8,000, 9,998, 10,004, 12,002, 15,000, 20,002), 324 root classes,
   every predicted vector equal to the computed one, determinant −3 in every class; and at six bases (7,022–7,030) the
   full set of roots of two classes each, with the exact index of the span of all differences equal to b − 1 (§6).
6. **[V] The range 101 ≤ b ≤ 7,021 by certificates, each range verified by the referee's independent program:**
   3,202–7,021 (§7a; `W2/REFEREE-P6B-CERT.md` (Verdict: 2,292 bases and 17,691 root classes derived by his own enumeration, "17,691 of 17,691 verified, 0 failures", none missing, none extra, no duplicates; record entry BX.8)); 810–3,201 (§7b, method 2 with the repaired layout; `W2/REFEREE-P6B-AB.md`, Part A:
   verification, 9,452 of 9,452 classes, 0 failures); 101–809 (§7c, general certificates in C; same report, Part B:
   verification, 2,145 of 2,145 classes, exact mode, 0 failures). With BX.6 (12–100) and Theorem P6\* (b ≥ 7,022)
   nothing of item P6 is open from base 12 on. The referee's TC′ with coefficients in {0, 1, 2} is not proved (and not
   needed).

## 1. The statements as the record has them

**[R] Objects.** From `W2/P6-CONGRUENCE.md` (the report) and `W2/REFEREE-P6.md` (the referee):
- Labels are the digit values 0, …, b − 1 (report §1, lines 47–48). m = b − 1. For n ∈ I_b, h(n) ∈ Z^b counts the base-b
  digits of n² and n³ (report §1 "Notation", lines 57–62). Root class C_{b,r} = {n ∈ I_b : n ≡ r (mod m)} with
  r²(r + 1) ≡ b(b − 1)/2 (mod m).
- Λ_C = span{h(n) − h(n′) : n, n′ ∈ C}; Λ_triv = {v : Σv = 0, Σ d·v_d ≡ 0 (mod m)}; Λ_0 = {v : Σv = 0, Σ d·v_d = 0}
  (report §2, lines 76–77). P6(b, C) ⇔ Λ_C = Λ_triv (report Lemma 2). Λ_0 ∩ Z^[0,B] = vectors of Λ_0 supported on
  labels 0, …, B (B ≤ m); in the implication B = b − 1 = m.
- H̃(V) = Σ over the nonzero base-b digits δ of V of (e_δ − e_0) (report §4, line 198); σ(v) = Σ d·v_d / m on Λ_triv
  (report §4, line 174).
- The leading block: b ≡ 2, 3, 4, 0 (mod 5) ⇔ K = (b − 2)/5, (b − 3)/5, (b − 4)/5, (b − 5)/5 and
  I_b = [b^(K+θ₀), b^(K+θ₁)) with (θ₀, θ₁) = (0, 1/3), (1/3, 1/2), (1/2, 2/3), (2/3, 1); A = ⌈b^θ₀⌉, and for b ≥ 64
  every n with A·b^K ≤ n < (A + 1)·b^K lies in I_b (report §4, lines 184–189; checked by the referee, §4).
- **Template, template vector, degree** (report §5.3, lines 259–264): two polynomials R̃, R̃′ (there with coefficients
  in {0, 1, 2}) with the same multiset of coefficients and the same multiset of nonzero coefficients of R̃²; placed by
  the slot lemma in two members n, n′ with the same A, u, w (so the same class), h(n) − h(n′) = Σ H̃(R̃³-coefficients)
  − Σ H̃(R̃′³-coefficients), "independent of b and of the class". Degree = the degree of the polynomials (the D of the
  slot lemma, report §4 line 192 and §5.3 line 268).
- **TC′** (referee §5, lines 161–162; report §5.4 line 286): *For every B ≥ B₀, the template vectors of polynomials with
  coefficients in {0, 1, 2}, degree ≤ B/600, all square and cube coefficients ≤ B, together with Λ_0 ∩ Z^[0,8], span
  Λ_0 ∩ Z^[0,B].*
- **S8** (referee §5, lines 162–163): *For every admissible b ≥ b₁ and every root class C, Λ_0 ∩ Z^[0,8] ⊆ Λ_C.*
- **The referee's implication** (referee §5, lines 163–168): TC′ and S8 imply P6(b, C) for every root class of every
  admissible b ≥ max(b₀ for B₀, b₁, 7,961), b₀ being the base with b − 1 ≥ B₀.

**Notation added here.** For v ∈ Z^b: φ_1(v) = Σ_{d ≡ 1 (3)} v_d, φ_2(v) = Σ_{d ≡ 2 (3)} v_d (labels 1 ≤ d ≤ m),
ψ(v) = (v_2, v_5, φ_1(v), φ_2(v)) ∈ Z⁴, and on Λ_triv Φ(v) = (ψ(v), σ(v)) ∈ Z⁵. For a finite multiset X of positive
integers write [X] = Σ_{x ∈ X} e_x (formal, labels unbounded). For a polynomial R with nonnegative integer
coefficients, co(R^e) is the multiset of its nonzero coefficients.

**The changed pair (this report).**
- **TC\*** (template part). For every t ∈ {4, 6, 7} ∪ {9, 10, 11, …} there are polynomials R_t, R′_t with nonnegative
  integer coefficients, of degree ≤ 13, with co(R_t) = co(R′_t), co(R_t²) = co(R′_t²) and
  [co(R_t³)] − [co(R′_t³)] = e_t − e_c − e_{t−c} (c = 1, 8, 3 for t ≡ 1, 2, 0 mod 3); and for every B ≥ 9,
  span{τ_4, τ_6, τ_7, τ_9, …, τ_B} = Λ_0^{≤B} ∩ ker ψ, so that together with Λ_0 ∩ Z^[0,8] they span Λ_0 ∩ Z^[0,B].
  Here τ_t = e_t − e_c − e_{t−c} + e_0. (Changes against TC′: coefficients up to (t − 1)/3 instead of {0, 1, 2};
  degree ≤ 13 instead of ≤ B/600; only the cube coefficients that differ need be ≤ B, the others may exceed b.)
- **S8\*** (small-label part). For every admissible b ≥ b₁ and every root class C, Φ(Λ_C) = M, where
  M = {(p, q, a, c, s) ∈ Z⁵ : a + 2c ≡ s·m (mod 3)}.
- **Implication\*** (§5, paragraph "Implication\* re-proved"). If b is admissible, K ≥ 640, and S8\* holds for (b, C),
  then P6(b, C); conversely P6(b, C) implies S8\*. And S8\* holds whenever K ≥ 1,404 (Theorem P6\*). The referee's S8 follows from P6(b, C) (Λ_0 ∩ Z^[0,8] ⊆ Λ_0 ⊆ Λ_triv).

## 2. The invariants of every template [P]

**Proposition 1.** Let R = Σ a_k x^k ≠ 0 with integers a_k ≥ 0, and c_j the coefficients of R³.
(i) No c_j equals 2 or 5. (ii) For i ∈ {1, 2}, #{j : c_j ≡ i (mod 3)} = #{k : a_k ≡ i (mod 3)}.
*Proof.* c_j = Σ a_{k₁}a_{k₂}a_{k₃} over ordered triples with k₁ + k₂ + k₃ = j. Group the triples by their multiset:
{k, k, k} contributes a_k³, {k, k, l} (k ≠ l) contributes 3a_k²a_l, three distinct indices contribute 6a_ka_la_l′.
So c_j ≡ [3 | j]·a_{j/3}³ ≡ [3 | j]·a_{j/3} (mod 3) (Fermat). (i) If c_j ∈ {2, 5} then c_j ≡ 2, so 3 | j and
a_{j/3} ≡ 2 (mod 3), hence a_{j/3} ≥ 2 and c_j ≥ a_{j/3}³ ≥ 8, a contradiction. (ii) By the congruence, c_j ≡ i ≠ 0
forces j = 3k with a_k ≡ i, and conversely a_k ≡ i gives c_{3k} ≡ i (so c_{3k} ≠ 0): k ↦ 3k is a bijection between
the two sets. ∎

**Corollary 1.** If co(R) = co(R′), then κ = [co(R³)] − [co(R′³)] satisfies κ_2 = κ_5 = 0 and φ_1(κ) = φ_2(κ) = 0;
the same holds for the H̃-form κ + (Σκ)·(−e_0) of the template vector. So every template vector of the report (any
coefficients, any degree) lies in Λ_0 ∩ ker ψ, *provided the cube coefficients that do not cancel between R and R′ are
below b* (the referee's repair, `REFEREE-P6B.md` §1: if a non-cancelling cube coefficient is ≥ b, H̃ splits it into
digits and ψ need not vanish; all template vectors used, those of BX.6 §5.3 and of §3 with t ≤ m, satisfy it). In particular the template lattice meets Z^[0,8] inside
Λ_T(8) := {v ∈ Λ_0 ∩ Z^[0,8] : ψ(v) = 0}, which has rank 3 (nine coordinates, six independent conditions;
`algebra.py`, "rank of constraints … kernel rank 3"). This explains the measured "labels without a pivot: 1, 2, 3, 5, 8"
at every degree (report §5.3; `W2/p6/template_D9_c2.txt`): in a Hermite form with high labels first, at most three
pivots fall in 2…8 (they are 4, 6, 7, §3). It also shows that TC′ cannot drop its term Λ_0 ∩ Z^[0,8]: the quotient
Λ_0 / (template lattice) has rank at least 4 for every B ≥ 8.

*Nearest earlier item.* O3 (report §5.3 line 265; referee §5 lines 150–152, who noted that the congruence holds for all
integer coefficients with a³ ≡ a): the Frobenius congruence mod 3 for 0/1 polynomials. Proposition 1 is the same
congruence, used as an invariant instead of an obstruction.

## 3. TC\*: three families of templates [P]

**Lemma 2 (one coincidence).** Let S, S′ ⊂ Z_{≥0} be finite with |S| = |S′|, π : S′ → S a bijection, λ : S → Z_{>0}, and
R = Σ_{s ∈ S} λ_s x^s, R′ = Σ_{s′ ∈ S′} λ_{π(s′)} x^{s′}. Suppose S and S′ are Sidon (the sums s₁ + s₂, s₁ ≤ s₂, are
pairwise distinct), S′ is B₃ (the sums of 3-element multisets are pairwise distinct), and in S exactly two 3-element
multisets M₁ ≠ M₂ have equal sums, all other 3-sums being distinct from each other and from that one. For a
3-multiset M write c(M) = (3!/Π mult!)·Π_{s ∈ M} λ_s. Then co(R) = co(R′), co(R²) = co(R′²) and
[co(R³)] − [co(R′³)] = e_{c(M₁)+c(M₂)} − e_{c(M₁)} − e_{c(M₂)}.
*Proof.* The coefficient of x^j in R^e is Σ over e-multisets M with sum j of c_e(M) (the multinomial times the product).
For a Sidon set every 2-sum is attained by one multiset, so co(R²) = {c₂(M) : M a 2-multiset of S}, and via π the same
multiset for R′. For R′ (B₃) co(R′³) = {c(M) : M a 3-multiset of S′} = {c(M) : M a 3-multiset of S} via π; for R the
same multiset with c(M₁), c(M₂) replaced by c(M₁) + c(M₂). All c(M) > 0. ∎

**The families.** {0, 1, 3} is Sidon with the single coincidence 1 + 1 + 1 = 0 + 0 + 3; {0, 1, 6, 8} is Sidon with
the single coincidence 0 + 0 + 8 = 1 + 1 + 6; {0, 1, 4} and {0, 1, 4, 13} are Sidon and B₃ (`sets.py`, `algebra.py`
item 2: "set (0, 1, 3): Sidon=True, 3-sum coincidences=[(3, 2)]", etc.). For λ ≥ 1:
- F1: R = 1 + x + λx³, R′ = 1 + x + λx⁴: c(M₁) = λ_1³ = 1, c(M₂) = 3λ_0²λ_3 = 3λ; t = 1 + 3λ, all t ≡ 1 (mod 3), t ≥ 4.
- F2: R = 1 + 2x + λx³, R′ = 1 + 2x + λx⁴: c = 8 and 3λ; t = 8 + 3λ, all t ≡ 2 (mod 3), t ≥ 11.
- F0: R = 1 + x + x⁶ + λx⁸, R′ = 1 + x + x⁴ + λx¹³: c(0,0,8) = 3λ, c(1,1,6) = 3; t = 3 + 3λ, all t ≡ 0 (mod 3), t ≥ 6.
By Lemma 2 each pair has equal coefficient and square multisets and cube difference e_t − e_c − e_{t−c}, c = 1, 8, 3.
In H̃-form (two nonzero coefficients merged into one) the template vector is τ_t = e_t − e_c − e_{t−c} + e_0.
Degrees ≤ 13; the coefficients are ≤ max(2, (t − 1)/3). [V] `algebra.py 400 20000` (output `algebra_out.txt`):
the three families checked by polynomial multiplication for λ = 1, …, 400.

**Lemma 3 (the lattice).** (a) Λ_T(8) = span{τ_4, τ_6, τ_7}, where τ_4 = e_4 − e_3 − e_1 + e_0, τ_6 = e_6 − 2e_3 + e_0,
τ_7 = e_7 − e_6 − e_1 + e_0. (b) For t ≥ 9 (and t = 4, 6, 7), τ_t ∈ Λ_0, ψ(τ_t) = 0, and τ_t = e_t + (terms at labels
< t). (c) For every B ≥ 9, span{τ_4, τ_6, τ_7, τ_9, …, τ_B} = Λ_0^{≤B} ∩ ker ψ, and adding Λ_0 ∩ Z^[0,8] gives
Λ_0 ∩ Z^[0,B]. (d) Φ(Λ_triv) = M, [Z⁵ : M] = 3, and Λ_triv ∩ ker Φ = span{τ_4, τ_6, τ_7, τ_9, …, τ_m} =: T\*.
*Proof.* (b) Σ = 1 − 1 − 1 + 1 = 0, Σ d·v = t − c − (t − c) = 0. The labels c ∈ {1, 8, 3} and t − c are below t; t − c
≡ 0 (mod 3) and t − c ≥ 3, so neither 2 nor 5 occurs; φ_1 sees +1 at t and −1 at c = 1 when t ≡ 1, φ_2 sees +1 at t and
−1 at c = 8 when t ≡ 2, and nothing otherwise. (a) The τ's satisfy the six conditions. Conversely let v ∈ Λ_T(8);
subtract v_7τ_7, then (new v_6)τ_6, then (new v_4)τ_4 (the restriction of (τ_4, τ_6, τ_7) to coordinates (4, 6, 7) is
unitriangular, `algebra_out.txt`); the rest is supported on {0, 1, 2, 3, 5, 8} with v_2 = v_5 = 0, then φ_2 = v_8 = 0,
φ_1 = v_1 = 0, Σ d·v = 3v_3 = 0, Σ v = v_0 = 0. (c) "⊆" by (b). "⊇": for v ∈ Λ_0^{≤B} ∩ ker ψ subtract v_tτ_t for
t = B, B − 1, …, 9 (each step clears label t and touches only lower labels); what is left lies in Λ_T(8), so (a)
applies. The second claim: v ∈ Λ_0 ∩ Z^[0,B] reduces in the same way to a vector in Λ_0 ∩ Z^[0,8]. (d) For v ∈ Λ_triv,
Σ d·v_d = σ(v)·m and Σ d·v_d ≡ φ_1(v) + 2φ_2(v) (mod 3), so Φ(v) ∈ M; M is the kernel of the surjection
(p, q, a, c, s) ↦ a + 2c − sm mod 3, index 3. (Equality Φ(Λ_triv) = M also holds for m ≥ 9: the images of
g_d = e_d − d·e_1 + (d − 1)·e_0, d = 2, 3, 5, 8, together with Φ(e_m − e_0) = (0, 0, [m ≡ 1], [m ≡ 2], 1), span a
lattice of index 3 (`algebra.py` item 3b for the g_d), contained in M.) If v ∈ Λ_triv and Φ(v) = 0 then σ(v) = 0, so v ∈ Λ_0 ∩ ker ψ, and (c) with
B = m gives v ∈ T\*; conversely T\* ⊆ Λ_0 ∩ ker ψ. ∎

TC\* is Lemma 2 with the families plus Lemma 3(c). It is a statement about integer polynomials only.

## 4. The slot lemma with large windows, and the five vectors [P]

**Lemma 4 (slot lemma, general form).** Let b ≥ 64 be admissible, K, A as in §1, and g ≥ 1, D ≥ 0, W = g(3D + 1),
H ≥ W. Let R(y) = Σ_{k ≤ D} a_k y^k with integers a_k ≥ 0, ρ^{(e)}_k the coefficients of R(y)^e, and P₁, P₂ ≥ 0
integers. Put n = A·b^K + P₁·b^H + P₂·b^{4H} + R(b^g). For p ∈ {2, 3} and α = (α₀, α₁, α₂) ∈ N³, e = p − |α| ≥ 0, the
*values* of the slot (p, α) are V = (p!/(α₀!α₁!α₂!e!))·A^{α₀}P₁^{α₁}P₂^{α₂}·ρ^{(e)}_k (k = 0, …, eD). Assume
 (i) K ≥ 12H + W (if P₂ = 0 is fixed for all members considered, K ≥ 3H + W suffices);
 (ii) P₁·b^H + P₂·b^{4H} + R(b^g) < b^K;
 (iii) every value is < b^g if e ≥ 1 and < b^W if e = 0.
Then n ∈ I_b, n ≡ A + P₁ + P₂ + R(1) (mod m), and h(n) = b·e_0 + Σ_{p, α, k} H̃(V).
*Proof.* (ii) gives A·b^K ≤ n < (A + 1)·b^K, so n ∈ I_b (§1); the residue holds since b ≡ 1 (mod m). By the multinomial
theorem n^p = Σ_{α, k} V·b^{E(α) + gk}, E(α) = α₀K + (α₁ + 4α₂)H. Give each value the window [E(α) + gk, E(α) + gk + g)
if e ≥ 1 and [E(α), E(α) + W) if e = 0. Inside one slot the windows are disjoint and lie in [E(α), E(α) + g(eD + 1)) ⊆
[E(α), E(α) + W). Two slots of the same p with the same α₀: α₁ + 4α₂ determines (α₁, α₂) because α₁ ≤ 3, so the E differ
by a nonzero multiple of H ≥ W. Different α₀: the slots of α₀ lie in [α₀K, α₀K + 12H + W) ⊆ [α₀K, (α₀ + 1)K) by (i)
(with P₂ = 0 only α₂ = 0 occurs and 3H replaces 12H). So all windows of one p are disjoint, and by (iii) each value
fits in its window: the base-b digits of n^p are the digits of the values, each in its window, and zeros. Since
n ∈ I_b, n² and n³ have b digits in all; the nonzero ones are the nonzero digits of the values, so
h(n) = Σ_{nonzero digits δ} e_δ + (b − #nonzero)·e_0 = b·e_0 + Σ H̃(V). ∎
(For g = 3, D = 3, P₁ = u, P₂ = w this is the report's slot lemma, with H = G = 32 > W = 30.)

**Pair principle.** If two members use the same A, P₁, P₂ and polynomials R, R′ with co(R) = co(R′), then all slots
with e = 0 and e = 1 have the same multisets of values (the e = 1 values are the slot constant times the coefficients),
so h(n_R) − h(n_{R′}) = Σ over the slots with e ∈ {2, 3} of [Σ H̃(values for R) − Σ H̃(values for R′)]. The slots with
e = 2 are (p, α) = (2, 0) with constant 1, (3, (1,0,0)) with constant 3A, (3, (0,1,0)) with constant 3P₁ and
(3, (0,0,1)) with constant 3P₂; the slot with e = 3 is (3, 0) with constant 1. Both members lie in the same class
(R(1) = R′(1)).

**Proposition 5.** Let b be admissible, C = C_{b,r} a root class.
(a) *(cube templates)* If K ≥ 640, then τ_t ∈ Λ_C for every t ∈ {4, 6, 7, 9, …, m}; so T\* ⊆ Λ_C.
(b) *(W-type)* If K ≥ 507 and b ≥ 24, then for each pair (R, R′) of the list below,
W(δ) := Σ_σ δ_σ H̃(3mσ) ∈ Λ_C, where δ = [co(R²)] − [co(R′²)]; and H̃(3mσ) = e_{3σ−1} + e_{b−3σ} − 2e_0.
(c) *(Q-type)* If K ≥ 1,404, then for the pairs D and F below,
Q(δ) := Σ_σ δ_σ [H̃(σ) + H̃(3Aσ) + Σ_i H̃(3σX_i)] + Σ_c κ_c (e_c − e_0) ∈ Λ_C, with κ = [co(R³)] − [co(R′³)] and X_i
the digits defined in the proof; 3Aσ and 3σX_i are single digits, multiples of 3.

The pairs (all with coefficients 1, 1, 1(, 1) or 1, 1, 2; squares computed by `construct.py`, function `delta`):
- D: R = 1 + x + x², R′ = 1 + x + x³; δ_D = e_3 − e_1 − e_2, κ_D = e_6 + e_7 − 3e_3 − e_4 (Theorem D's pair).
- E: R = 1 + x² + 2x³, R′ = 1 + x + 2x²; δ_E = e_1 + e_4 − e_5 (squares {1, 2, 4, 1, 4, 4} and {1, 2, 5, 4, 4}).
- F: R = 1 + x² + x³ + x⁴, R′ = 1 + x + x³ + x⁴; δ_F = −2e_1 + 2e_3 − e_4, κ_F = 2e_6 + e_7 + e_10 − e_3 − 2e_4 − 2e_9.

*Proof.* (a) Take t, its family pair (R, R′) (§3; degree ≤ 13, coefficients ≤ L := max(2, (b − 2)/3), R(1) ≤ b/3 + 3),
g = 4, D = 13, W = H = 160, P₁ = u ∈ [0, m − 1] with u ≡ r − A − R(1) (mod m), P₂ = 0. Conditions: (i) K ≥ 3H + W = 640.
(ii) u·b^160 + R(b⁴) < b^161 + b^53 < b^K. (iii) A, u ≤ b − 1, and every coefficient of R^e is ≤ R(1)^e ≤ (b/2)^e (b ≥ 18):
e = 0 values ≤ 6(b − 1)³ < b⁴ ≤ b^W; e = 1: constant ≤ 6(b − 1)², so < 3b³ < b⁴; e = 2: constant ≤ 3(b − 1), so
< b³ < b⁴; e = 3: < b³. Both members lie in C (residue A + u + R(1) ≡ r). By the pair principle and co(R²) = co(R′²),
the e = 2 slots agree too, and h(n_R) − h(n_{R′}) = Σ_{c ∈ co(R³)} H̃(c) − Σ_{c ∈ co(R′³)} H̃(c). The two multisets
differ only by {t} against {c, t − c} (Lemma 2): equal values cancel whatever their size (a value ≥ b cancels
against its equal), and t ≤ m is a single digit. So the difference is τ_t.
(b) g = 3, D = 4, W = H = 39, P₁ = u ≡ r − A − R(1), P₂ = w ∈ {0, m}: four members (R or R′, w = 0 or m), all in C
(w ≡ 0). (i) K ≥ 12·39 + 39 = 507. (ii) u·b^39 + w·b^156 + R(b³) < b^157 ≤ b^K. (iii) e = 0 values ≤ 6(b − 1)³ < b⁴;
e = 1: ≤ 6(b − 1)²·2 < b³ (b ≥ 13); e = 2: ≤ 3(b − 1)·5 < b³; e = 3: the cube coefficients of the six polynomials are
≤ 18 < b³. Double difference h(R, m) − h(R, 0) − h(R′, m) + h(R′, 0): slots without P₂ cancel inside each w-difference;
slots with α₂ ≥ 1 vanish at w = 0; among them, e = 0 slots do not involve R and e = 1 slots see equal multisets
(pair principle). The only slot with α₂ ≥ 1 and e = 2 is (3, (0,0,1)) with values 3mσ. So the double difference is
W(δ) (this is the report's construction of V, `W2/P6-CONGRUENCE.md` §4, with general δ). For 1 ≤ σ ≤ 5 and b ≥ 16,
3mσ = (3σ − 1)·b + (b − 3σ) with both digits in [1, m].
(c) J = 13, P = ⌊(b − 1)/12⌋, t′ ∈ [0, m − 1] with t′ ≡ r − A − R(1) (mod m); write t′ = X₀ + … + X₁₂ with
0 ≤ X_i ≤ P (possible since 13P ≥ 13(b − 12)/12 ≥ b − 2 for b ≥ 132), and X = Σ X_i b^i < b^13. Members:
g = 27, D = 4, W = H = 351, P₁ = X, P₂ = 0, polynomials R and R′ (coefficients 1). (i) K ≥ 3·351 + 351 = 1,404.
(ii) X·b^351 + R(b^27) < b^364 ≤ b^K. (iii) e = 0 values ≤ 6·b^39 < b^40 ≤ b^W; e = 1: constants 2A, 2X, 3A², 6AX, 3X²
are < 6b^26, coefficients 1, so values < b^27; e = 2: constants 1, 3A, 3X < 3b^13, σ ≤ 4: < b^27; e = 3: ≤ 7. By the pair
principle h(n_R) − h(n_{R′}) = Σ_σ δ_σ [H̃(σ) + H̃(3Aσ) + H̃(3Xσ)] + Σ_c κ_c H̃(c). Now 3Xσ = Σ_i 3σX_i·b^i with
3σX_i ≤ 12P ≤ b − 1, so its nonzero digits are the 3σX_i; 3Aσ ≤ 12A ≤ b − 1 (for K ≥ 1,404: A ≤ b^{2/3} + 1 and
12(b^{2/3} + 1) ≤ b − 1 for b ≥ 3,000); σ ≤ 4 < b; cube coefficients ≤ 7 < b. This is Q(δ). ∎

**Proposition 6 (the images).** Let c₁ = [b ≡ 1 (mod 3)], c₂ = 1 + [b ≡ 2 (mod 3)], b ≥ 24. Then
Φ(W(δ)) = (δ_1, δ_2, c₁Σδ, c₂Σδ, Σδ), Φ(Q(δ)) = (δ_2, δ_5, Σ_{σ ≡ 1} δ_σ, Σ_{σ ≡ 2} δ_σ, 0), and
Φ(W(δ_D)) = (−1, −1, −c₁, −c₂, −1), Φ(W(δ_E)) = (1, 0, c₁, c₂, 1), Φ(W(δ_F)) = (−2, 0, −c₁, −c₂, −1),
Φ(Q(δ_D)) = (−1, 0, −1, −1, 0), Φ(Q(δ_F)) = (0, 0, −3, 0, 0). The 5 × 5 determinant is −3 for each value of b mod 3.
*Proof.* W: the label 3σ − 1 is 2 exactly when σ = 1 and 5 exactly when σ = 2, and is ≡ 2 (mod 3); the label b − 3σ
≥ b − 15 ≥ 9 is ≡ b (mod 3); the digit sum of 3mσ is m. Q: the labels 3Aσ and 3σX_i are positive multiples of 3; κ
contributes nothing to ψ (Corollary 1); σ(Q(δ)) = [Σ_σ δ_σ σ(1 + 3A + 3t′) + Σ κ_c c]/m = 0 since Σ δ_σ σ = R(1)² − R′(1)²
= 0 and Σ κ_c c = R(1)³ − R′(1)³ = 0. The five values follow from δ_D, δ_E, δ_F. The determinant: rows 1 + 2 and 3 + 2
give (0, −1, 0, 0, 0) and (−1, 0, 0, 0, 0); the remaining 3 × 3 block on (a, c, s) of rows 4, 5, 2 is
[[−1, −1, 0], [−3, 0, 0], [c₁, c₂, 1]], determinant −3. [V] `algebra.py` item 3: −3 for b ≡ 0, 1, 2 (mod 3). ∎

## 5. The theorem [P]

**Theorem P6\*.** Let b be admissible with K ≥ 1,404 (equivalently b ≥ 7,022; the first bases are 7,022, 7,028,
7,024, 7,025 for b ≡ 2, 3, 4, 0 mod 5, as 7,023 ≡ 3 mod 4 is not admissible). Then for every root class C of A_b,
Λ_C = Λ_triv, so P6(b, C) holds; in particular Λ_0 ∩ Z^[0,8] ⊆ Λ_C (the referee's S8) and the digit histogram carries
no congruence on C beyond Σ d·h_d ≡ const (mod b − 1).
*Proof.* K ≥ 1,404 gives b ≥ 7,022 ≥ 3,000 and all conditions of Proposition 5 (K ≥ 640, 507, 1,404; b ≥ 132).
Let L ⊆ Λ_C be the span of the five vectors of Proposition 6. Φ(L) has index 3 in Z⁵ and Φ(L) ⊆ Φ(Λ_triv) ⊆ M,
which has index 3 (Lemma 3(d)); so Φ(L) = M ⊇ Φ(Λ_triv). For v ∈ Λ_triv pick ℓ ∈ L with Φ(ℓ) = Φ(v); then
v − ℓ ∈ Λ_triv ∩ ker Φ = T\* ⊆ Λ_C (Lemma 3(d), Proposition 5(a)). Hence Λ_triv ⊆ Λ_C; with Λ_C ⊆ Λ_triv (report
Lemma 1) Λ_C = Λ_triv, and P6(b, C) by report Lemma 2. ∎

**Implication\* re-proved with these constants (replacing the referee's).** For admissible b with K ≥ 640: T\* ⊆ Λ_C
(Prop. 5(a), which is TC\* realised in Λ_C), so Λ_C = Λ_triv ⇔ Φ(Λ_C) = M (⇐ is the last three lines of the proof
above with L replaced by Λ_C; ⇒ is Lemma 3(d)). With K ≥ 507 the three W-images already give the coordinates p, q, s
(rows 1 + 2, 3 + 2, 2 above), so for 3,202 ≤ b < 7,022 what is missing is only a pair of vectors of Λ_C with s = 0 whose
(a, c)-images generate {(a, c) : a + 2c ≡ 0 (mod 3)} (adjusted by the W-rows).

**What the constants are.** K ≥ 1,404 comes from the Q-type members only: the 13-digit absorber X (needed so that
3σX has no carries) forces windows of g = 27 digits because of the values 3X²ρ. The cube templates need K ≥ 640
(degree 13 of the B₃ partner of F0) and the W-type vectors K ≥ 507. [J] A smaller absorber or a smarter placement
would lower b*; I did not pursue it, since the gap below is a computation either way.

## 6. Computations [V]

All scripts in `W2/p6b/`. Ivory runs under `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 300 python3 -I …'`.

- `explore.py 8 2 90` (ivory; output `explore_D8.txt`): for each label t ≤ 90 the smallest template pair of degree ≤ 8
  with coefficients ≤ 2 whose vector has leading label t with coefficient ±1. The pairs at t = 10, 13, 16, 19, 25, 31, 37
  (e_t − e_{t−1} − e_1) and 11, 14, 17, 20, 23, 26, 32, 44 (e_t − e_8 − e_{t−8}) have the vectors of F1 and F2
  (one merged cube coefficient); that is how the families were found.
- `sqpairs.py 5 2` (ivory; `sqpairs_D5.txt`): pairs with equal coefficient multisets, grouped by the ψ-image of δ.
  With max{σ : δ_σ ≠ 0} ≤ 7 the images have rank 3 only (φ_2 = v_2 + v_5 there), rank 4 from σ = 8 on. This is why the
  W-type vectors (which break that relation) are used, and the Q-type needs only σ ≤ 4.
- `sets.py 30` (ivory; `sets_out.txt`): Sidon 4-sets with one 3-sum coincidence, and the least B₃ sets {0, 1, 4},
  {0, 1, 4, 13}.
- `algebra.py 400 20000` (ivory; `algebra_out.txt`): the three families for λ ≤ 400; the four exponent sets;
  Λ_T(8) has rank 3 and (τ_4, τ_6, τ_7) is unitriangular on (4, 6, 7); ψ(g_2), …, ψ(g_8) span an index-3 lattice;
  the five images have determinant −3 for b ≡ 0, 1, 2 (mod 3); τ_t ∈ Λ_0 ∩ ker ψ with leading coefficient 1 for
  9 ≤ t ≤ 20,000.
- `construct.py` (exact integer arithmetic, its own divide-and-conquer digit routine checked against plain division on
  3,000 random cases): builds every member of Proposition 5, asserts membership (total digit count b, residue r),
  computes the actual histograms, compares each difference with the predicted τ_t, W(δ), Q(δ), and computes the Φ-images
  and their determinant. M4 run `run1.sh` (started 16:49 UTC):
  - `construct.py --tsample 40` on the 48 admissible bases 7,022–7,100 and 8,000, 9,998, 10,004, 12,002, 15,000, 20,002
    (all four residues mod 5, all three mod 3; per class the labels t = 4–40, the last eleven up to m, and 40 random t):
    output `sample_7022_20002.txt`: **54 bases ALLOK, 324 root classes, 0 mismatches, determinant −3 in all 324**.
  - `construct.py --full --classes 2` on 7,022, 7,024, 7,025, 7,028, 7,029, 7,030: every t = 4, …, m, and the exact
    index of the span of all differences in Z^m by a sparse Hermite form: output `full_7022_7030.txt`: **12 classes,
    every τ_t (about 7,020 per class) and all five extra vectors equal to the prediction, and rank = index = b − 1 in
    each** (so P6 holds on these 12 classes also by the report's Lemma 3 directly, without the slot lemma). Run
    16:49–17:03 UTC; outputs copied to `W2/p6b/`.

## 7. The range 101 ≤ b ≤ 7,021: what remains, with a cost sample

What is open of item P6 after Theorem P6\* and BX.6 is P6(b, C) for the admissible 101 ≤ b ≤ 7,021: **4,152 bases,
29,288 root classes** (`count_classes.py`, M4, output `count_classes.txt`: 425 bases / 2,145 classes in 101–809,
1,435 / 9,452 in 810–3,201, 2,292 / 17,691 in 3,202–7,021). Three methods, each a proof for the class it certifies;
I ran samples only (M4 runs `run2.sh`, 17:03–17:06 UTC, and `run3.sh`, 17:06–17:14 UTC).

1. **3,202 ≤ b ≤ 7,021 (K ≥ 640): a 5-dimensional check.** T\* ⊆ Λ_C is Proposition 5(a), so by Implication\* the
   class is settled once the Φ-images of differences of members generate M (rank 5, determinant 3). `hybrid.py
   --phi-only` draws random members of the class (uniform in I_b, closed form of I_b checked against bisection for
   12 ≤ b < 400), computes their histograms exactly and stops when the images generate M. Sample (output
   `hybrid_phi_sample.txt`): b = 3,202, 4,000, 5,000, 6,000, 7,020, all 24 classes certified, 7 to 10 members per class,
   0.01–0.04 s per class. **Estimate: 17,691 classes × ≈ 0.03 s ≈ 10 minutes on one M4 core.**
   **What a verifier must check per class (method 1).** Given a line (b, r, K, members n_0, …, n_k): (i) b is
   admissible and K = ⌊(b − 2)/5⌋ ≥ 640 (this is what makes T\* ⊆ Λ_C a theorem, Proposition 5(a); nothing about the
   templates is computed); (ii) r²(r + 1) ≡ b(b − 1)/2 (mod b − 1), so that C is a root class; (iii) each n_i lies in
   I_b (the digit counts of n_i² and n_i³ in base b add up to b) and n_i ≡ r (mod b − 1); (iv) the histograms h(n_i)
   computed independently; (v) the vectors Φ(h(n_i) − h(n_0)) = (v_2, v_5, φ_1, φ_2, σ) — σ = (Σ d·v_d)/(b − 1), which
   must be an integer (automatic by (iii)) — span a lattice of rank 5 and determinant ±3 in Z⁵. Then Φ(Λ_C) ⊇ that
   lattice, which has index 3 and lies in M (Lemma 3(d)), so equals M, and Implication\* gives Λ_C = Λ_triv. Nothing
   else is needed: the certificate does not have to show which members are "random", nor anything about A, Y. In the
   file each member is written as n_i = A_i·b^K + Y_i (A_i, Y_i decimal, K on the line), see §7a.
2. **≈ 810 ≤ b ≤ 3,201: hybrid certificates (corrected after refereeing).** The slot lemma does not apply, so
   `hybrid.py` builds the cube-template pair for every t ≤ m with the layout n = A·b^K + u·b^(4(3 deg R′ + 1)) + R(b⁴),
   computes the actual difference of histograms and requires it to equal τ_t (then T\* ⊆ Λ_C is verified, not proved),
   then does step 1. My sample (`hybrid_tau_sample.txt`) certified every class at b = 810, 1,200, 2,000, 2,500, 3,000
   and failed at 830 and 900. **What fails** (referee, `REFEREE-P6B.md` §7, `W2/p6b-ref/f0_830_out.txt`,
   `f0_band_all.txt`): the F0 partner has degree 13, so its absorber sits at H_f = 160 while K is only 162–639 here; the
   e = 1 windows of slot (3, (1, 1, 0)), at K + 160 + 4k, overlap those of slot (3, (0, 2, 0)), at 320 + 4k′, with
   shift K − 160. At shift 1 (b = 810) a coefficient meets the same coefficient and the collision cancels between R
   and R′; from shift 4 on it meets a neighbour, which differs between R and R′, and every F0 check fails. **For which
   bases:** the referee's re-implementation (first class of each base, labels t = 6, 9, 12, 30) finds the F0 check
   failing at **522 of the 1,435 admissible bases of 810–3,201, all between 822 and 2,334** (522 of the 916 admissible
   bases there), none from 2,335 to 3,201; one class and four labels per base, so this is a lower bound. **Those bases
   have no proof by method 2 as it stands**, and my "fallback at some bases" was wrong in size: it is needed at more
   than a third of the range. The fallback (the actual vectors, which lie in Λ_C whatever they are, fed to an exact
   Hermite form with the index checked to be b − 1, or an F0 layout without the overlap) **has not been run**. The
   ≈ 8 core-hours estimate holds only for the passing bases.
3. **101 ≤ b ≤ 809: general certificates.** The families do not fit (the F0 pair needs K ≥ 161), so the report's
   certificates are needed (random members, determinants or a Hermite form modulo a determinant). Measured: the
   report's run at 33–100 took about 2 minutes for 158 classes on the M4 (report §3), the referee's whole M4
   batch (191 classes at 12–100 plus his other checks) about 2 minutes (`W2/p6-ref/m4_run.log`). Sample of the report's `gen2.py` here
   (all root classes of one base, M4, `run2.sh`/`run3.sh`, outputs `gen2_<b>.txt`, `.log`; every class certified):
   b = 150: 2.9 s for 2 classes; b = 200: 11.7 s for 2; b = 300: 109 s for 4; b = 400: 325 s for 8. Per class
   1.4, 5.9, 27, 41 s. **Estimate** (`estimate.py`, output `estimate_out.txt`: least-squares power law, exponent 3.5,
   summed over the actual class counts of every admissible base): the 2,145 classes of 101–809 cost about
   98 core-hours ≈ 4 core-days (4.0 with exponent 4, 6.7 with exponent 5, anchored at b = 400). A faster index computation (the referee's echelon modulo a
   determinant, in C) or families with a smaller layout (§9) would cut this; I did not try.

[J] So the remainder 101–3,201 is a computation of roughly 4 to 7 days of one core for 101–809 (method 3), plus
method 2 at the passing bases of 810–3,201 (about 8 core-hours) and, at the at least 522 failing bases, a fallback whose
cost is not measured. Method 1 (3,202–7,021) has been run (§7a).

## 7a. The range 3,202 to 7,021 by computation (verified by the referee's independent program, `W2/REFEREE-P6B-CERT.md`)

**[V] Method 1 run in full** (M4, one process, `nice -n 19`): every admissible 3,202 ≤ b ≤ 7,021, every root class.
Program `W2/p6b/cert.py` (with `construct.py`, `gap.py`, `hybrid.py`; sha256 of the four in `cert_sha256.txt`),
command `cert.py 3202 7021 20261223 40 cert_3202_7021.txt`. Members: n = A·b^K + Y with A uniform in [A₀, A₁]
(A₀ = ⌈b^θ₀⌉, A₁ the largest A with (A + 1)·b^K ≤ the end of I_b) and Y uniform below b^20, shifted so that n ≡ r
(mod b − 1); each n is asserted to lie in I_b (digit count) and in the class; members are drawn until the Φ-images of
h(n_i) − h(n_0) span a rank-5 lattice of determinant 3, at most 40 per class (the draw limit). This member rule (not
uniform in I_b, unlike the samples of §7) keeps each member to about 80 characters. A class not certified within 40
draws is written as a NOCERT line. Run 17:38:45–17:47:21 UTC, wall time 516 s: **2,292 bases,
17,691 root classes, 16,967 certified, 724 not certified within 40 draws** (4.1 %, every one listed in the NOCERT lines
and in the summary). [J] The cause is the sparse member rule: labels 2 and 5 occur rarely among the digits of such n,
so the coordinates v_2, v_5 of the Φ-images move slowly; no class failed for another reason.

**Second pass, declared (not silent).** The 724 classes of the NOCERT lines, and only those, were run again with the same member rule, a new
seed and a draw limit of 200: `cert_retry.py 3202 7021 20261224 200 cert_retry_3202_7021.txt cert_3202_7021.txt`
(17:47:32 UTC, wall time 39 s): **724 of 724 certified**, with up to 128 members.

**Files.** `W2/p6b/cert_3202_7021.txt` (pass 1, 17.96 MB, 17,691 lines), `W2/p6b/cert_retry_3202_7021.txt`
(pass 2, 1.42 MB, 724 lines), summary `W2/p6b/cert_3202_7021_SUMMARY.txt` (bases, classes, certified, the list of the
724 pass-1 failures, seeds, draw limits, wall times, sha256 of the programs and of both certificate files); raw
summaries `cert_3202_7021.txt.summary`, `cert_retry_3202_7021.txt.summary`. Not compressed (19.4 MB together).

**Outcome.** **[V] Every root class of every admissible base 3,202 ≤ b ≤ 7,021 (17,691 classes) has a certificate
of the kind described in §7 item 1, so, by Proposition 5(a) and Implication\*, P6(b, C) holds there; the
certificates are verified by the referee's independent program, `W2/REFEREE-P6B-CERT.md` (Verdict: 2,292 bases and 17,691 root classes derived by his own enumeration, "17,691 of 17,691 verified, 0 failures", none missing, none extra, no duplicates; record entry BX.8).** The ranges below 3,202 are §7b and §7c.

## 7b. Part A: 810 ≤ b ≤ 3,201 by method 2 repaired (verified by the referee's independent program, `W2/REFEREE-P6B-AB.md`, Part A: verification)

**Layout B** (`W2/p6b/parta.py`). For each label t ∈ {4, 6, 7, 9, …, m} a pair (R, R′) and members
n = A·b^K + u·b^H + R(b^g), u ≡ r − A − R(1) (mod m), A = ⌈b^θ₀⌉:
- F1 (t ≡ 1, t ≥ 4) and F2 (t ≡ 2, t ≥ 11) as in §3; **F0′** (t ≡ 0, t ≥ 30): R = 1 + 3x + λx³, R′ = 1 + 3x + λx⁴,
  λ = (t − 27)/3 (Lemma 2 on {0, 1, 3} / {0, 1, 4}: merged label t = 27 + 3λ, vector τ′_t = e_t − e_27 − e_{t−27} + e_0);
  all three with (g, H) = (4, 52);
- for t ∈ {6, 9, …, 27} eight fixed pairs of degree ≤ 7 and coefficients ≤ 2 (table SMALL in `parta.py`, found by
  `explore.py 7 2 30 4`, output `explore_D7_small.txt`), with (g, H) = (3, 66). Their vectors v_t are listed in
  `parta_algebra_out.txt`; each is e_t + (labels < t), in Λ_0 ∩ ker ψ, and v_6 = τ_6.

**[P] What is proved (Proposition 5(a′)).** For admissible b with K ≥ 264 (b ≥ 1,322) and every root class C, the
two members of each pair lie in C and their histogram difference is v_t (τ_t, τ′_t or the table vector). Proof:
Lemma 4 with P₂ = 0. F-families: g = 4, D = 4, W = H = 52, condition K ≥ 3·52 + 52 = 208; value bounds exactly as in
Proposition 5(a) (R(1) ≤ λ + 3 ≤ b/2); u·b^52 + R(b⁴) < b^53 ≤ b^K. Small pairs: g = 3, D = 7, W = H = 66, condition
K ≥ 264; values: e = 0 ≤ 6(b − 1)³ < b⁴; e = 1 ≤ 6(b − 1)²·2 < b³; e = 2 ≤ 3(b − 1)·9 < b³ (largest square coefficient
9); e = 3 ≤ 36; the cube coefficients that do not cancel are ≤ 36 < b; u·b^66 + R(b³) < b^67 ≤ b^K. The polynomial
facts (equal coefficient and square multisets, the cube differences) are Lemma 2 for the families and a finite exact
check for the eight pairs (`parta_algebra.py 400`, output `parta_algebra_out.txt`). **Lemma 3 carries over** with
any vectors v_t ∈ Λ_0 ∩ ker ψ of the form e_t + (labels < t) for t ∈ {4, 6, 7, 9, …, m}: v_4, v_6, v_7 lie in Λ_T(8)
and are unitriangular on (4, 6, 7), so they span it, and the top-down reduction is unchanged; hence
span{v_t} = Λ_triv ∩ ker Φ = T\* ⊆ Λ_C, and Implication\* holds for K ≥ 264 with this layout.

**[V] What is only verified per class (810 ≤ b ≤ 1,321, K < 264).** The run builds the two members of every t with the
default H; if their actual difference v fails the test "Σv = 0, Σ d·v_d = 0, ψ(v) = 0, largest label t with
v_t = 1", it tries the alternatives ALT_H (a fixed list in `parta.py`, in order) and records the H that passed. Any
such v lies in Λ_C (a difference of members), so the same reduction gives T\* ⊆ Λ_C. A class where some t passes with
no H is NOCERT.

**Test on the referee's 522 failing bases** (`ref_failing_bases.txt`, extracted from `W2/p6b-ref/f0_band_all.txt`;
`parta.py test 20261225 1 <bases>`, one random class per base, every t checked, output `parta_test_522.txt`):
at hand-back 370 of the 522 bases done (b = 822 to about 1,700, which includes every listed base below
1,322, the only ones where the layout is not proved), **every tested class passing**; 94 of the first 337 needed an
alternative H for one to eight small labels, none above b = 990. The run continues (`RUNNING.md`); the final count
will be filled in. The first test run crashed on an empty difference vector at b = 833 (`parta_test_522_crashed.txt`;
fixed: an empty v fails the test) and was restarted with the longer ALT_H list.

**Certificate format and what a verifier checks per class.** Lines `CERT b r K tau=proved | A:Y …` (K ≥ 264) or
`CERT b r K tau=checked[,alt=t:H,…] | A:Y …` (K < 264):
1. b admissible, K = ⌊(b − 2)/5⌋, r a root (as in §7, method 1), and the A:Y members: each n = A·b^K + Y in I_b and
   ≡ r; their Φ-images of differences span a rank-5 lattice of determinant ±3;
2. if `tau=proved`: K ≥ 264 (then T\* ⊆ Λ_C is Proposition 5(a′); nothing to compute);
3. if `tau=checked`: for every t ∈ {4, 6, 7, 9, …, m}: the pair of the table, H = the recorded value for t if listed
   under alt, else the default (52 for F1/F2/F0′, 66 for the small pairs), g = 4 or 3, A = ⌈b^θ₀⌉ (the least A with
   A·b^K ∈ I_b), u = (r − A − R(1)) mod (b − 1); both members in I_b and ≡ r; the difference v of their histograms
   passes the test above.
**Full run** (computed by the author's program; verified by the referee's independent program, `W2/REFEREE-P6B-AB.md`, section "Part A: verification": 9,452 of 9,452 classes, 0 failures; the two programs share the certificate format, the member rule A·b^K + Y and the τ-pair layout as data, no code): `runA.sh` started by the director 18:14:48 UTC
(PID 8567), finished 18:36:41 UTC (`runA.finished`). `cert_810_3201_a.txt.summary`: range 810–1,321, seed 20261226,
draw limit 200, KPROVED 264, **307 bases, 1,863 classes, 1,863 certified, 0 not certified**, wall 1,247.7 s (all
lines `tau=checked`, 690 of them with alternative H). `cert_810_3201_b.txt.summary`: range 1,322–3,201, seed
20261227, **1,128 bases, 7,589 classes, 7,589 certified, 0 not certified**, wall 66.0 s (all `tau=proved`).
Together 1,435 bases, 9,452 classes, the whole of 810–3,201. Files copied to `W2/p6b/` at 2026-12-23 21:06:19 UTC (`date -u`),
sizes and sha256 equal on both machines (cert a 1,179,376 B, sha256 48bf805c…; cert b 6,285,512 B, sha256 50f4726b…).
The Part A test finished with `SUMMARY classes=522 passed=522` (read by the director).

## 7c. Part B: 101 ≤ b ≤ 809 by general certificates in C (verified by the referee's independent program, `W2/REFEREE-P6B-AB.md`, Part B: verification)

**Method** (`W2/p6b/partb.py`, `W2/p6b/detmod.c`; sha256 in `partb_sha256.txt`). Criterion: BX.6 Lemma 3 — members
n_0, …, n_{k−1} of the class, rows h(n_i) − h(n_0) (i ≥ 1) on labels 1, …, m; if some m-subsets of rows have nonzero
integer determinants with gcd m, then Λ_C = Λ_triv. [P] Nothing is concluded from a computation modulo a prime:
(i) the subsets are *chosen* by elimination modulo 16,777,213 (a heuristic step; a bad choice only costs time);
(ii) each determinant D is computed modulo 24-bit primes whose product exceeds 2·(H + 1), H = Π‖row‖ the Hadamard
bound, so the CRT value in the symmetric range is D exactly; (iii) gcd and the comparison with m are exact integer
arithmetic in Python. The C code keeps entries as uint64 with lazy reduction (each product < 2^48, at most m ≤ 1,023
updates between reductions, so < 2^58).
**Members, reproducible without the program**: I_b = [lo, hi) in closed form; n_min the least n ≥ lo with n ≡ r
(mod m); N = (hi − 1 − n_min) // m + 1. If N ≤ 3m: all members n_i = n_min + i·m. Otherwise n_i = n_min + m·(X_i mod N),
X_i = the big-endian integer of SHA-256("P6B:b:r:i:0") ‖ SHA-256("P6B:b:r:i:1") ‖ … (J blocks, 256J ≥ bitlen(N) + 128),
for i = 0, …, k − 1 with k = c(m + 10), c the first of 1, 2, 4 that gives a certificate (prefix-consistent; k is on
the line). At most 8 subsets per class (64 when the whole class is used).
**Certificate line**: `CERT b r k kind s | excl_1 ; … ; excl_s | D_1 … D_s` with kind ∈ {all, sha}, excl_j the row
indices (1, …, k − 1) left out of subset j, D_j its determinant (rows in increasing index order).
**What a verifier checks per class**: regenerate the k members by the rule; each in I_b (digit counts of n², n³ add up
to b) and ≡ r (mod b − 1); r a root; the histograms; for each j the m × m determinant of the rows not in excl_j,
exactly, equal to D_j and nonzero; gcd(D_1, …, D_s) = b − 1.
**[V] Validation**: `partb.py 12 100` (M4, 4.3 s): **54 bases, 191 classes, 191 certified**, the same classes as BX.6
(all certified there), output `partb_val_12_100.txt`. b = 150, 200, 300, 400: every class certified (2, 2, 4, 8),
0.2, 0.3, 3.2, 15.9 s, i.e. 0.1, 0.15, 0.8, 2.0 s per class against 1.4, 5.9, 27, 41 s for the report's `gen2.py`
(§7 item 3): 14 to 40 times faster. Re-estimate (`estimate.py 101 809 200:0.15 300:0.8 400:1.99`, output
`estimate_partb_out.txt`): exponent 3.8, about 4 core-hours for 101–809 (8 with exponent 5).
**Full run** (computed by the author's program; verified by the referee's independent program in exact mode, `W2/REFEREE-P6B-AB.md`, section "Part B: verification": 2,145 of 2,145 classes, 0 failures; the two programs share the certificate format and the member rule of this section, no code). `runB.sh`, PID
94372, 17:57:13 – 23:44:34 UTC (2026-12-23, `runB.started`, `runB.finished`). `cert_101_809_a.txt.summary`: range
101–600, maxsub 8, **300 bases, 1,487 classes, 1,486 certified, 1 not certified: (364, 264)**, wall 5,104.9 s.
`cert_101_809_b.txt.summary`: range 601–809, **125 bases, 658 classes, 658 certified, 0 not certified**, wall
15,735.9 s. The one NOCERT line (`NOCERT 364 264 1492 gcd 2*m after 8`) is the class settled in §7c′
(`nocert_fix_1.txt`: CERTP 364 264, same k = 1,492, gcd of 8 stored determinants = m); the final NOCERT list minus
(364, 264) is empty, so no second NOCERT step was run. Together: 425 bases, 2,145 classes, the whole of 101–809, all
certified (2,144 by CERT lines, 1 by the CERTP line). Files copied to `W2/p6b/` at 2026-12-24 00:42:13 UTC (`date -u`), sha256
equal on the M4 and ivory: cert a 5088c8c8…, cert b ad3c85ca…, summaries 56bd75ae…, 49f9aa10…
(full values in `RUNNING.md`).

**What Part B proves if verified:** for every admissible b with 101 ≤ b ≤ 809 and every root class C of A_b,
Λ_C = Λ_triv, i.e. P6(b, C) in the root-class reading of BX.6 (BX.6 Lemmas 2 and 3; Lemma 7 not needed).
**What stays open for P6 after it:** if the referee's verifications of Part B, Part A (810–3,201) and BX.8
(3,202–7,021) all pass, then with BX.6 (12–100) and Theorem P6\* (b ≥ 7,022) P6(b, C) holds for every root class of
every admissible b ≥ 12, and nothing between 12 and infinity is left; the statement for small bases stays exactly
BX.6's: for every admissible b < 12 with A_b ≠ ∅ (b = 2, 4, 8, 9, 10) P6 fails on every nonempty root class (the
classes are too small). Current state: those verifications have passed — 101–809 and 810–3,201 in
`W2/REFEREE-P6B-AB.md` (sections "Part B: verification" and "Part A: verification"), 3,202–7,021 in
`W2/REFEREE-P6B-CERT.md` (BX.8) — so nothing is left from base 12 on.

### 7c′. NOCERT classes of Part B (added after the referee's pre-check, `W2/REFEREE-P6B-AB.md` §3; the CERTP line of (364, 264) verified by the referee's independent program, same report, Part B: verification)

**Lemma 7 [P].** Let C be a root class, x_1, …, x_N ∈ Λ_triv differences of members of C (on labels 1, …, m, as in BX.6
Lemma 3), L their span, and Y the N × m matrix of their coordinates in the basis f_1 = m·e_1, f_d = e_d − d·e_1
(2 ≤ d ≤ m) of Λ_triv, i.e. y_1 = (Σ_d d·x_d)/m, y_d = x_d (d ≥ 2). Suppose some m-subsets of the x_i have nonzero
determinants D_1, …, D_s with gcd g = c·m, and for every prime p | c the rank of Y over F_p is m. Then L = Λ_triv,
so Λ_C = Λ_triv and P6(b, C) holds.
*Proof.* The change of basis from (e_1, …, e_m) to (f_1, …, f_m) has determinant m, so each m × m minor of X equals m
times the corresponding minor of Y; hence the chosen minors of Y have gcd c. [Λ_triv : L] divides every nonzero
maximal minor of Y (a nonsingular m-subset spans a sublattice of L of index |minor| in Λ_triv), so it divides c.
If a prime p divided [Λ_triv : L], then Λ_triv / L would have a quotient Z/p, so L + pΛ_triv ≠ Λ_triv and the image
of L in Λ_triv / pΛ_triv ≅ F_p^m (coordinates y) would have rank < m; this contradicts the hypothesis for every p | c.
So [Λ_triv : L] = 1. ∎
*Remarks.* (i) This is the referee's repair, rewritten in the coordinates of Λ_triv, which also settles the case he
left open: a prime p dividing both c and m needs no separate treatment, because the rank is taken in
Λ_triv / pΛ_triv, not in Z^m / pZ^m (in the latter the rank is always < m when p | m, since L ⊆ Λ_triv and
Z^m / (Λ_triv + pZ^m) ≅ Z/p). For p ∤ m the two ranks agree (the change of basis is invertible mod p), so his
version is the special case. (ii) The rank mod p is an exact computation in F_p (`detmod select p`, elimination with
exact inverses mod p, p < 2^24), not a probabilistic one.

**Program** `W2/p6b/partb_nocert.py SEED S OUT FILE…`: for each `NOCERT b r k …` line it regenerates the same k
members (the rule of §7c), takes S subsets (the identity order, then shuffles from `random.Random(SEED)`), computes
and **stores** the exact determinants, factors c = g/m by trial division (complete below 10⁷, otherwise the class
stays open), and computes the F_p-rank of the full Y matrix (all k − 1 rows) for every prime p | c.
**Format** (for the verifier): `CERTP b r k kind s | excl_1 ; … ; excl_s | D_1 … D_s | p_1:e_1:rank_1 …` with
c = Π p_i^{e_i}; or `NOCERT2 b r k reason`. **A verifier checks**: the members, membership and histograms as for a
CERT line; each listed determinant exactly (rows not in excl_j, increasing order), nonzero; g = gcd(D_j) is a
multiple of m and g/m = Π p_i^{e_i} exactly; for each listed p_i (a prime): the rank over F_{p_i} of the matrix Y of
all k − 1 difference rows in the coordinates y above is m.

**Run** (M4, one process, `partb_nocert.py 20261228 8 nocert_fix_1.txt nocert_snapshot_1.txt`, PID 15173, started
18:28:21 UTC; the snapshot of the NOCERT lines at 18:28 UTC, when Part B had reached b = 493, holds one class,
(364, 264)): finished in 3.9 s (summary `nocert_fix_1.txt.summary`), output `W2/p6b/nocert_fix_1.txt`: **CERTP 364 264,
k = 1,492, 8 determinants stored, gcd = m exactly (c = 1, so the prime list is empty)**: with this seed's subsets the
class is certified by BX.6 Lemma 3 alone; Lemma 7 was not needed for it.

**At collection:** the final NOCERT list of `cert_101_809_a.txt` and `cert_101_809_b.txt` (all NOCERT lines, minus
those already treated) goes through the same program with the same parameters; its CERTP/NOCERT2 lines are reported
with the run, and a NOCERT2 class stays open (named) — then the next step would be more members (k doubled) or more
subsets, declared.

## 8. Nearest earlier item for each idea

| idea | nearest earlier item |
|---|---|
| templates: pairs with equal coefficient and square multisets | report §5.3 (`W2/P6-CONGRUENCE.md` lines 259–273) |
| mod-3 invariants of cube coefficients (Prop. 1) | O3 (report §5.3), with the referee's remark that it holds for all a³ ≡ a (`REFEREE-P6.md` §5) |
| a single designed coincidence of 3-sums on a Sidon support (Lemma 2) | separated, carry-free roots and O1 (report §5.1); "all distinct sums of ≤ 3 offsets" in `ADVISOR/2026-12-12-conj5min.md` line 209 |
| large coefficients that cancel in pairs | report §5.3's template lemma; new here: equal values cancel even when they exceed b |
| W-type double difference with w = m | Theorem D's V (report §4) |
| absorber with digits that never carry | report §4 (u absorbs the class); new here: 13 digits so that 3σX has no carries |
| reduction of P6 to a 5-dimensional image | report Lemma 2 (Q/Z duality) and Theorem D's σ |
| explicit constant b* and a finite remainder | report §4 (Theorem D: 2,082 plus computation below) |

## 9. What I did not check

The referee's TC′ with coefficients in {0, 1, 2} (not proved, not needed; the evidence stays the report's coverage of
labels 9–147 at degree 9). The measured ranks of report §5.2; the report's D = 9 template run. The theorem is not
refereed. The slot-lemma bounds are worst-case: the computations show the cube families give the predicted τ_t at far
smaller K (§7), which is not used in any proof; below K = 1,404 the Q-type members do collide (`below_threshold_sample.txt`:
at b = 3,202 and 5,002 the computed Q-vectors differ from the formula, at b = 4,000 they agree), so that threshold is
not an artefact of loose bounds. [J] Replacing F0 for t ≥ 30 by R = 1 + 3x + λx³, R′ = 1 + 3x + λx⁴ (c = 27, degree 4)
and keeping F0 only for λ ≤ 8 (where g = 3 suffices) would lower the condition of Proposition 5(a) from K ≥ 640 to
K ≥ 480; not written out.

## 10. Paragraph for `DEAD-ENDS.md`

*Cube-only templates never reach labels 2, 3, 5, 8 (2026-12-23, `W2/P6-TEMPLATES.md` §2).* For every polynomial with
nonnegative integer coefficients no cube coefficient is 2 or 5, and the numbers of cube coefficients ≡ 1 and ≡ 2
(mod 3) equal the numbers of coefficients ≡ 1 and ≡ 2 (mod 3). So every template vector (two polynomials with equal
coefficient multisets, placed in two roots of one class) is annihilated by v_2, v_5 and the two mod-3 class counts,
whatever its degree and height: the template lattice has corank ≥ 4 in Λ_0, and the missing directions (labels 2, 3,
5, 8) must come from the squares (the n² slot) or from carried digits such as those of 3(b − 1)σ. With large
coefficients the corank is exactly 4 (§3), and P6 for large b follows (§5).

## 11. Rules, and what is left running

- Alone, no subagents. Written only inside `W2/p6b/` and this report; on the M4 only inside `~/claude/w2-p6b/`. Nothing
  under `/tmp` or `/dev/shm`. Nothing pushed or sent.
- ivory: every computation under the wrapper of the machine rules (not published), one at a time, load read first (0.05–0.97).
  **Rules not followed:** (1) two ivory runs went beyond "a few seconds": a first test of `gap.py 12 300` ran 60 s
  until its own timeout (dense vectors in its Hermite form; that part of `gap.py` is not used in this report, only its
  closed-form `interval` function, which `hybrid.py` imports), and a first `hybrid.py --phi-only 3202` ran 20 s until its
  timeout (I_b by bisection was too slow; replaced by the closed form). (2) Three one-line class counts (b = 2,500, 3,000,
  400; under 0.1 s each) and an import check ran with `python3 -I` but without the wrapper. All other ivory runs took a
  few seconds at most.
- M4: `nice -n 19`, one process at a time (three sequential scripts `run1.sh`, `run2.sh`, `run3.sh`, each started after
  the previous one had finished); the busy-process count read in a separate call before each launch (4, 2, 3); no sleep,
  no waiting loop, no `pkill`/`pgrep -f`.
- Times from `date -u` in the same call.
- Final `ps` (ivory and M4, 2026-12-23 17:14 UTC, `date -u` in the same call): no process of this assignment runs on
  either machine (the processes listed for this program's user on ivory and on the M4 belong to other sessions).
  All M4 outputs are copied into `W2/p6b/`; the M4 folder `~/claude/w2-p6b/` keeps only my scripts and outputs.
- After refereeing (repairs and the §7a run): ivory used only for editing, `sha256sum`, one 0.1 s test of `cert.py`
  under the full wrapper with the load read first (0.03), and copying files; M4 runs: `cert.py` (one process, detached with `nohup`, busy count 2 read in a separate call
  first) and, after it had finished, `cert_retry.py` (busy count 0 read in a separate call first). No sleep. Final
  state: see the next line.
- Final `ps` after the §7a run (ivory and M4, 2026-12-23 17:49 UTC, `date -u` in the same call): no process of this
  assignment runs on either machine. Rules not followed in this round: none that I know of.
- Parts A and B (after the second instruction): ivory used for editing, one compile of `detmod.c` (`nice -n 19 cc -O2`,
  allowed by IVORY-RULES rule 5) and tests of a few seconds under the full wrapper; M4: busy count read in a separate call
  before each start (1, 2, 2), at most two of my processes at a time, compile with `nice -n 19`. Running at hand-back:
  see `W2/p6b/RUNNING.md`. Rules not followed: none that I know of.
