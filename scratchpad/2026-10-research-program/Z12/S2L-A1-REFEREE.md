# S2L-A1-REFEREE: referee report on `Z12/S2L-A1-MAJOR.md` (the primitive dyadic levels at b = 2ℓ)

Referee leg of brief `Z12/BRIEF-S2L-A1-REFEREE.md` (2027-01-01). Independent of the author. My own programs and outputs:
`Z12/s2l-a1-ref/` (the author's programs were not run). First derivations, written before the proofs of Part 3 were
read: `Z12/s2l-a1-ref/FIRST.md`. Labels: **[V]** proved by me in full, or verified by an exact computation (named);
**[R]** read and agreed, not checked line by line; **[J]** judgement. Nothing here concerns the existence of nice numbers.

## 1. Verdict

- **Theorem 3 stands with a stated correction to its threshold list; its statement is unchanged.** The condition (b6),
  second half, "(3 + ln(2B+2))² ≤ b²", is **false for every large b** (it needs ln b ≲ 1667/η), and it is **incompatible
  with (b2)** as soon as C₀ ≳ 250, in particular at the consumer's C₀ = 100000001 (§3, C1; exact arithmetic in
  `r3_thresholds.out`). So the b₀ of §3.0 does not exist as written, and "for every b ≥ b₀" is not proved by the text.
  Replacing (b6)'s second half by (3 + ln(2B+2))² ≤ b³, which holds for all large b, Step 6 gives
  b^(3/4+ε')·b³ ≤ b^3.85 ≤ b⁴, so the bound **C·b⁴·2^(|T|/2)·2^(−κG) for every κ < 5/32** survives exactly as stated,
  for every test whose masks off T are phased (possibly different) characters, |T| ≤ ρb, ρ ≤ εη/8. [V]
- **Corollary 3A stands, with the same correction C1 and nothing else.** In Case A the odd denominators run up to B,
  not H, so the Step 3 and Step 4 counts change (B³ in place of H³, p₀ ≤ B²b^w). I checked that (b5) as printed still
  covers them: the extra factor is only log₂(2B), against 16H³ and H⁴b⁵ (§3, C2). The bound ≤ e^(−100b) for C₀ ≥ 10⁸
  follows. [V]
- **Lemma 4 (cleared boxes ≤ b^(−G/2)) stands**; its last inequality needs one more large-b condition not in
  (b1)–(b6) (§3, C3). [V]
- **Lemmas 1–3 and 5–13 are proved as stated** (Lemma 9 with room in its constant: my worst case at p = 2 is 2.03
  against 2.2). Steps 0–6 are correct, including the order of summation (the l-sum exact and first; the λ-sum kept inside
  against the top-digit kernel until after completion; absolute values only then). I found **no false step and no gap
  in the mathematics of Case B**; the defects are in the threshold bookkeeping and two harmless constants.
- **Part 1** is right: D is the Lean `functional` (definitions checked), the class and normalisation are the consumer's,
  and the rate arithmetic is correct. **(20) is not proved by the report and not claimed**: Lemma 16 is open.

## 2. Verdicts, lemma by lemma and step by step

| Item | Verdict | Basis |
|---|---|---|
| Part 1: D = Lean `functional`; model = P_Θ⊗P_Θ | PROVED AS STATED | [V] own derivation + Lean definitions `functional`, `kernel`, `weight`, `fractions`, `rewritten`, `guard`, `height` read |
| Part 1: class, normalisation, rate | PROVED AS STATED | [V] arithmetic `r3_thresholds.out`; consumer's condition [R] |
| L1 factorisation (30) | PROVED AS STATED | [V] FIRST.md (i); direct DFT check (C) |
| L2 boxes: unique, disjoint, cover | PROVED AS STATED | [V]; disjointness uses D_min > 2B⁵b^(2w), unlisted but trivial (C3) |
| L3 core bounds, Lipschitz, Case-B model share | PROVED AS STATED | [V]; Θ-spacing (I) |
| L4 cleared ≤ b^(−G/2) | PROVED WITH A CORRECTION | needs (b7) 300H⁷B³4^G ≤ b^(G/4) (C3) |
| L5 / Step 3 replacement | PROVED AS STATED | [V]; Case-A count checked (C2) |
| L6 / Step 4 completion + CRT | PROVED AS STATED | [V]; CRT split exact (B); Case-A count checked (C2) |
| L7 / Step 5 Dirichlet kernel | PROVED AS STATED | [V] own estimate + (H) |
| L8 / Step 2 l-sum | PROVED AS STATED | [V] FIRST.md (ii) identical; (C) with θ ≠ 0, offsets, w = 1, 2 |
| L9 complete cubic sums, exp. 1/4 | PROVED AS STATED | [V] FIRST.md (iii); exhaustive 2^k ≤ 2^10, 3^k ≤ 3^5 (r1) |
| L10(a) conditional sums | PROVED AS STATED | [V]; floor identities and sample to w = 3, d = 12 (K) |
| L10(b) coprime sums | PROVED AS STATED | [V]; exhaustive, q sharing factors with b − 1 (A) |
| L11 two lifts, lift sum | PROVED AS STATED | [V] FIRST.md (iv); (F) |
| L12 grid envelope, σ ≤ 4 + ln b | PROVED AS STATED | [V]; (G) |
| L13 short block | PROVED AS STATED | [V] FIRST.md (v) identical; spacing/fibres by enumeration (D) |
| Step 0, Step 1 | PROVED AS STATED | [V] (constants generous) |
| Step 6 assembly | PROVED WITH A CORRECTION | (b6) (C1); Σ2^(−k/40) = 58.21, not ≤ 58 (C4) |
| Theorem 3 | PROVED WITH A CORRECTION; statement survives | C1 |
| Corollary 3A | PROVED WITH A CORRECTION; statement survives | C1 only (C2 checked) |
| (b1)–(b6) jointly satisfiable, used alone | NO as written (C1); YES after C1, plus (b7) for Lemma 4 (C3) | `r3_thresholds.out` |
| Case-B sum is a sub-sum of D's expansion | PROVED AS STATED | L1 + L2 (partition: cleared/A/B/minor) |
| Part 5(a) cube identity | PROVED AS STATED | [V] own proof + direct F ≤ 18 (J); the transfer of N9.1 [R], not checked |
| Part 5(b)–(d) | consistent | [R] |

## 3. Corrections, gaps, counterexamples in full

**C1 (threshold (b6) false for large b; Theorem 3's statement survives).** B = b^(G/1000), G ≈ 0.6ηb, so
ln(2B+2) ≈ (G/1000)·ln b ≈ 6·10⁻⁴·η·b·ln b, and "3 + ln(2B+2) ≤ b" holds iff ln b ≲ 1000/(0.6η) ≈ 1667/η (33 333 at
η = 1/20). It therefore fails for all b beyond that, contradicting "b ≥ b₀". (b2), H⁴ ≤ b^G/5, needs
4C₀b ≤ G ln b, i.e. ln b ≥ 6.67·C₀/η. The two hold together only if C₀ ≲ 250; at C₀ = 10⁸ they need
ln b ≥ 1.4·10¹⁰ and ln b ≤ 3.2·10⁴ (η = 1/20). `r3_thresholds.out` prints the windows: for C₀ = 1 there is a window,
ln b ∈ [355, 31 620] at η = 1/20. For every C₀ ≥ 100 there is none. (b6) is used only once, in Step 6, to absorb the
λ-loss (3 + ln(2B+2))² of Step 5 into b². **Correction:** read (b6) as "2B + 2 ≤ b^v and
(3 + ln(2B+2))² ≤ b³". This holds for all large b, since ln(2B+2) ≤ b ln b. Step 6's b-power becomes
b^(3/4+ε')·b³ ≤ b^3.85 ≤ b⁴ (ε' ≤ 1/10), so the final C·b⁴·2^(|T|/2)·2^(−κG) is unchanged (checked in logs up to
ln b = 10¹², `r3_thresholds.out`). The same correction applies to Corollary 3A.

**C2 (Corollary 3A, "verbatim": checked, no correction needed beyond C1).** This was a suspected defect, and I checked
it: it does not hold. In Case A, Lemma 2 caps q at B, so the boxes have lcd q ∈ (H, B]. That makes #θ ≤ B³ in Step 3
and p₀ = q·b^w·2^d ≤ B²·b^w in Step 4. Case A is non-empty only if B > H, and B/H → ∞ with b.
- Step 3's error is ≤ 70H²B·B³·B²log₂(2B)·9B²·b^(−v)|𝔟| = 630·H²B⁸log₂(2B)·b^(−v)|𝔟|, against (b5)'s 10⁴H⁵B⁸b^(−v).
  It is covered because log₂(2B) ≤ 16H³.
- Step 4's error is ≤ 3·4B⁷log₂(2B)·b·B²b^w·(2 + 8πB) ≲ 320·B¹⁰log₂(2B)·b^(w+1). The allowance is 2^(−G)|A_b| ≥
  2^(−G)b^(L−2)/2, which (b5) makes ≥ 5·10³H⁴B¹⁰b^(w+4). It is covered because log₂(2B) ≤ 15H⁴b³. The e(−λz/D) term
  is smaller still.
The author's B-exponents in (b5) carry enough slack. The rest of the Case-A chain: Q > H/2 gives
Σ_Q Q^(−1/40) ≤ 59·(H/2)^(−1/40), and the d-sum over 0 ≤ d ≤ log₂B is ≤ 2^(2ε'w)(2w + 12). H^(−1/40) = e^(−C₀b/40)
absorbs b⁴·2^(ρb/2)·2^(2ε'w)·w·e^(100b) for C₀ ≥ 10⁸. Corollary 3A stands once C1 is applied. [V]

**C3 (Lemma 4 and Lemma 2: large-b conditions outside the list).** Lemma 4 ends with "300H⁷B³4^G b^(−3G/4) ≤ b^(−G/2)
for large b". That needs 300H⁷B³4^G ≤ b^(G/4), i.e. ln b ≳ 47C₀/η. (b1)–(b6) give at most H ≤ b^(G/10) (from (b5)),
which is not enough. The inequality is true for large b, so this is bookkeeping: add it as (b7). My own count of the
cleared part gives ≤ 12.5·H⁷B³4^G b^(−3G/4) once B ≥ 6 and H² ≥ 52, so 300 is safe. Lemma 2's disjointness needs
B⁻⁴b^(−2w) > 2B/D_j, i.e. D_min > 2B⁵b^(2w). This is trivially true (D_min ≥ b^(2L−1), L ≈ b/5) but is not listed.

**C4 (harmless constants and notation).** Σ_(k≥0) 2^(−k/40) = 58.21, not ≤ 58 (C is absolute: no effect). Part 1
writes M₂(y₁)M₃(y₂) with y_j "the core of n^j". The Lean `weight` pairs the first mask with the core of n² (`core p b n 2`).
The indexing is a slip of notation only. The constants 1.85/1.94/1.57 of Lemma 9(i) are valid upper bounds. They are
looser than mine (1.77/1.82/1.38), because p^(−k) ≤ p^(−k/2) is used.

**Points attacked where I found the text right (and why).**
- *The l-sum* (Step 2). D_j b^(−w) l_j ∈ ℤ. So the admissible λ-set and every atom at positions ≥ w are independent of
  l_j. The l-sum collapses exactly to g_j(n^j mod b^w)·e(x_j⌊n^j/b^w⌋), where x_j = b^wθ_j + a_j2^(−d) + b^wλ_j/D_j.
  This is my (★) in FIRST.md, and it equals the report's P(n)∏e(λ_j(n^j − z_j)/D_j).
- *The replacement at the centre.* Atoms are π(b−1)-Lipschitz. The shifts b^iλ_j/D_j sum geometrically to ≤ πBb^(−v) per
  word. The core shift b^Gλ_j/D_j ≤ Bb^(−G−W_j) costs 2πH²Bb^(−G) through the model. Step 1's 70H²Bb^(−v) is generous.
  The λ-set has (2B+1)² elements but is only counted in the error terms, never in the main term.
- *The completion on a class mod b − 1.* For n ≡ c mod b−1, m ↦ P(c + (b−1)m) has period dividing p₀ = qb^w2^d, whether
  or not gcd(q, b−1) = 1. Blockwise partial summation against e(ψ_λ) costs ≤ p₀(2 + 4π·TV(ψ)), with TV(ψ) ≤ 2B.
- *The CRT split.* b^w2^d is coprime to (b−1)q (gcd(ℓ, 2ℓ−1) = 1), and b − 1 is a unit mod b^w2^d. So
  E_c(P) = E_c^cop·E₂ exactly; tested on true complete periods with q ∈ {3, 7, 9, 13, 21}, w = 1, 2 (B).
- *Step 5.* Σ_λ over a translate of ℤ ∩ [−B, B] is ≤ min(2B+1, 1/(2‖y‖)). The average over b^v equally spaced z is
  ≤ 2(2B+1)/b^v + 1 + ln(2B+1) + O(1/B). I verify 3 + ln(2B+2) with room (worst ratio 0.81, (H)). The λ-sum is taken
  inside 𝒯(n) before |·| over n, as required.
- *Lemma 9 at p = 2 and the reduction.* If v₂A ≥ 2 and C is odd, v(β) = 1 + v(u) < v(α), so G_u vanishes unless
  u ∈ {0, 2^(k−1)}. If v₂A = 1, the vanishing claim would be false for odd u (3Au + 2C is then divisible by 4). The
  report correctly uses only the generic bound there: |S|² ≤ 2^(−k) + 3.414·2^(−k/2). In (iii), a factor with
  v_pE < σ = min(k, v_pA, v_pC) is a mean, over a period p^(k−v_pE), of a sum of shape (ii), hence 0. This is right.
- *Lemma 13.* The b-coprime primary component of y is b^(j₀+w)θ, and multiplication by b is injective on it, so y
  determines θ. For fixed θ the a with b^(j₀)x = y are exactly one fibre of x ↦ b^(j₀)x on X₀ = {b^wθ + a2^(−d) :
  a mod 2^d}, i.e. over all residues. So Lemma 11 applies, and restricting to primitive a only drops non-negative terms.
  Distinct y differ by ≥ 1/(q_jq'_j2^d) > 1/(4Q²2^d) ≥ 2b^(−m). Pigeonhole: r* ≤ r₀/⌊(G−w)/m⌋ ≤ 16r₀m/(7G). ε_b and δ
  enter through b^m ≤ b·8Q²2^d. All as stated. Enumeration (D) confirms the one-point-per-cell property, that y
  determines θ, and the fibre size 4^(min(j₀,d)).
- *Lemma 2.* The decomposition ℚ/ℤ = (b-coprime part) ⊕ (2-part) ⊕ (ℓ-part) with ℓ-part denominator ≤ B < ℓ^w puts
  b^w·(smooth part) in ℤ + 2^(−d)ℤ. The parameters (θ, l mod b^w, a/2^d) are unique. Centres have denominators
  ≤ B²b^w. ℓ^w > B is used exactly there.
- *Lemma 3/4 and "b^Gr ∈ Θ".* b^Gθ_j has the same denominator as θ_j (coprime to b, ≤ q ≤ H). When d ≤ G − w, the
  other parts of b^Gr_j are integers. Nothing beyond Θ's definition is needed; it matches the Lean `fractions`:
  u < q ≤ H, gcd(u, q) = 1, gcd(b, q) = 1.
- *Step 6 / where 5/32 comes from.* |E₂| ≤ 2.2·2^(−(d−2w)/4) with d ≥ G − w + 1 and w ≤ G/8 gives 2^(−(G−3w)/4) ≤
  2^(−5G/32). The loss (Q2^d)^(ε') of Lemma 13 is paid by q^(−9/40) and by 1/4 − ε' ≥ 3/20. This is exactly the
  accounting I predicted in FIRST.md (v).

## 4. Computations and mutants (own programs, run at nice 19, about 2 minutes of compute in all)

| Program → output | Target | Outcome |
|---|---|---|
| `r1_cubic.c` → `r1_cubic.out` | Lemma 9, exhaustive: p = 2, k ≤ 10 (A normalised to 0, 2^v by m ↦ um); p = 3, k ≤ 5; p = 5, k ≤ 3; p = 7, 11, k ≤ 2 | max |S|p^(k/4) = 1.554 (2³, (A,C,E) = (2,1,6)); 1.509 (3³); decreasing in k (0.707 at 2¹⁰); sub-case v₂A = 1: ≤ 1.554; v₂A ≥ 2: ≤ 1.0. Case (ii): |S| ≤ 5·10⁻¹⁶. **Pass** |
| same | **mutant exponent** | max |S|p^(k/2) grows: 1.41, 2.61, 2.82, 3.70, 3.92, 4.00 (2^k, k = 1, 3, 6, 8, 9, 10); 4.39 at 3⁵. **Exponent 1/2 is false.** max |S|p^(k/3) stays in [0.9, 2.0], consistent with Hua's 1/3 (which the report does not claim) |
| `r2_checks.py` → `r2_checks.out` (A) | Lemma 10(b), exhaustive over odd q ≤ 35 coprime to b and q ∈ {81, 169, 63, 99, 111}, all classes c mod b−1, all primitive (U₂, U₃); b = 10, 14, 22, 34, 38 | ratio to 2.2^ω(q/gcd(q,A,C))^(−1/4) ≤ 0.69; to 2.2^ω(b−1)^(3/4)q^(−1/4) ≤ 0.27. **Pass**; q sharing factors with b − 1 included (9, 27, 81 at b = 10; 13, 169 at 14; 21, 63 at 22; 33, 99 at 34; 111 at 38) |
| (B) | Step 4 CRT split on a true complete period, θ ≠ 0, random masks g_j, w = 1, 2 | 14 cases, |E_c(P) − E_c^cop·E₂| ≤ 1.2·10⁻¹⁶. **Pass** |
| (C) | Step 2 identity with θ ≠ 0, real offsets λ, w = 1, 2, several b; Lemma 1 against a direct 10⁴-point DFT | max |diff| 1.4·10⁻¹³ and 3·10⁻¹⁷. **Pass** |
| (D), `r2b_extra` (D′) | Lemma 13 spacing, θ-determination, fibre sizes: b = 10, 14, Q ≤ 4, d ≤ 4, j₀ ≤ 3 | all hold in 60 cases per base. **Mutant:** the block one digit shorter than required gives 60 cell collisions at b = 14 and none at b = 10. So the length condition is needed, though 8 is not tight at toy sizes (8 → 1 gave no collision) |
| (E), (E′) | Lemma 13's inequality with masks aligned on one orbit (sum ≥ 1), r₀ = 0, 1 | sums 0.14–1.0 against bounds ≥ 8·10³. Holds; vacuous at toy sizes, as the author notes for Part 3 |
| (F) | Lemma 11 | phased two-lift ≤ 1 + √2/b (worst ratio 0.94); |f| ≤ 1: ≤ √2; lift sums ≤ ∏c. **Mutant:** the unimodular non-phased f(z) = (1 + i(−1)^z)/√2 attains exactly √2 at x = 0, so c_p = 1 + √2/b cannot be claimed for non-phased masks |
| (G), (G′) | Lemma 12, phased, b from 10 to 1006, random β | σ/(4 + ln b) ≤ 0.58. **Mutant:** the chirp e(z²/2b) at b = 202 gives σ ≥ 15.1 > 4 + ln b = 9.3 (≈ √b): the phased hypothesis is needed |
| (H) | Step 5 Dirichlet average, (B, b^v) from (1, 4) to (1000, 10⁴) | ≤ 0.81·(3 + ln(2B+2)); the translate sum ≤ min(2B+1, 1/(2‖y‖)). **Pass** |
| (I) | Lemma 3: Θ at H = 30, 40 | spacing ≥ 1/H², ≤ 1 point within 1/(2H²), |Θ| ≤ H². **Pass** |
| (J) | Part 5(a): |γ₃(F)| | matches 2^(−F/3), 0, 2^(−(F+1)/3) for F ≡ 0, 1, 2 mod 3, every F ≤ 18, direct sum. **Pass** |
| (K) | Lemma 10(a): floor identities at w ≤ 3; sampled sums at w ≤ 3, d ≤ 12 | identities exact; ratio ≤ 0.54. **Pass** |
| `r3_thresholds.py` → `.out` | (b1)–(b6) jointly; Part 1 numbers; constants 58, 11, e^0.09, 3.9 | (b2)∧(b6) empty for C₀ ≥ 100 (C1); fixed list non-empty for all large b; Part 1 thresholds reproduced (1.77·10⁻⁸ vs 2.08·10⁻³; ρ = 3.78·10⁻⁴ holds, 3.80·10⁻⁴ fails); 58.21 (C4); 10.13 ≤ 11; e^0.085; 3.874 ≤ 3.9 |

*Mutants by reasoning* [V]: (i) κ > 5/32. The d-sum's leading term 2^(−(G−3w)/4) = 2^(−5G/32) at w = ⌊G/8⌋ is attained
in the bound. So the proof gives nothing beyond 5/32 without a better exponent in Lemma 9 or a smaller w. (ii) Order of
summation. Taking |·| before the l-sum multiplies the bound by b^(2w) = b^(G/4), and b^(G/4)·2^(−5G/32) → ∞. Taking
|·| before the λ-sum multiplies by (2B+1)² = b^(G/500)·4, which exceeds 2^(5G/32) once ln b > 55. Both orders are
therefore essential, and the text keeps both.

## 5. What the record may state, and what it must not

**May state.** (1) For b = 2ℓ ∈ F₂, C₀ ≥ 1, 0 < η ≤ 1/20, κ < 5/32, ρ ≤ εη/8 (ε = min(5/32 − κ, 1/10)), and all b beyond
an explicit threshold: the Case-B boxes contribute at most C·b⁴·2^(|T|/2)·2^(−κG) to D(F), for every test whose masks
off T are phased characters (one per position allowed). This holds **with (b6) corrected as in C1**
(refereed here, independently). (2) The boxes with q > H contribute ≤ e^(−100b) for C₀ ≥ 10⁸, and the cleared boxes
≤ b^(−G/2), under C1 and, for the cleared boxes, the large-b condition (b7) of C3. (3) The bound (20) is the statement the consumer needs (Part 1). (4) The
complete cubic sums have exponent 1/4 with constant 2.2 (exponent 1/2 is false, by computation).

**Must not state.** (1) That (20), or CommonSparse at b = 2ℓ, is proved: the minor arcs (Lemma 16) are unchecked, and
so are the ℓ¹ masses there. (2) That (b1)–(b6) as printed define a valid b₀ (they do not, C1).
(3) Anything about the existence of nice numbers. (4) That the per-position cube witness of Part 5(a) is proved: the
identity is, but the transfer of N9.1's argument is [R] only.

## 6. What I did not check

Lemma 16 and the assembly (17), by the brief. The transfer of N9.1's argument in Part 5(a), and Part 5(b)–(d), beyond
reading [R]. The cited facts |A_b| ≥ b^(L−2)/2 and D_min ≥ b^(2L−1) [R]. The consumer's entropy condition as derived
in `Z12/S2L-R1-CONSUMER.md` [R]. The author's toy programs and outputs (not run, not audited). The outside model's sketch
was not read. So I cannot say where the report departs from it, beyond what the report itself says.
