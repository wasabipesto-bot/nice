# S2L-A2-REFEREE-B: the chain A1 + A2 + Theorem A read as one proof of Theorem 20′, and an independent partition test

Referee B of brief `Z12/BRIEF-S2L-A2-REFEREE.md` (2027-01-01), fresh: I had not read A1, A2 or their referee reports
before this leg. Programs and outputs: `Z12/s2l-a2-refB/`. I did not read referee A's files, nor the author's test
programs (my partition test was written and run before any of them was opened, and none was opened after). Labels:
**[V]** proved by me in full or verified by an exact computation (named); **[R]** read and agreed, not checked line
by line; **[J]** judgement. Nothing here concerns the existence of nice numbers.

## 1. Verdict

- **Theorem 20′ stands as stated.** For C₀ ≥ 10⁸, 0 < η ≤ 1/20, 0 < κ < 5/32, κ′ = (κ + 5/32)/2,
  ε = min(5/32 − κ′, 1/10), 0 < ρ ≤ min(2·10⁻⁶η, εη/8), every b ∈ F₂ that satisfies (b1)–(b12), and every
  F ∈ 𝒞*(ρ): |D(F)| ≤ 2^(|T|/2)·2^(−κG) + e^(−100b). Its proof needs **one correction (C1)**: the written proof does
  not bound the errors of Steps 3–4 of A1 inside Case A. It says they are inside Corollary 3A's e^(−100b). But the
  condition (b5) cited for them gives only 2^(−G), which is far larger than e^(−100b), and (b8), named as Corollary
  3A's complete large-b condition, does not cover them. The needed bounds (≤ e^(−101b) each) hold for every b that
  satisfies (b11). So the list (b1)–(b12) suffices as printed, and the statement, the ρ-range and b₀ are unchanged
  (§3, C1). The same gap is in A1's Corollary 3A ("Steps 0–6 verbatim … b is large"), and the A1 referee's C2
  missed it.
- **No other defect.** I read the chain as one proof: A1 Part 1, the statements of A1 Lemmas 1, 2, 4, 12, Theorem 3
  and Corollary 3A, all of A2, then the A1 proofs at each interface in doubt. Lemma B, Lemma W (W0–W6), Theorem M,
  Lemmas P and Q, the balance, §2.2 (apart from C1), §2.3, §2.4 and §2.5 are right, for the reasons given in §2–§3.
  Every object is the same on both sides of every interface (§2.1). Every cited hypothesis holds where it is used
  (§2.2).
- **Theorem A as used is right [V].** (a, e, c, f) = (6, 2, 16, 6) at d = 2 and (31, 10, 74, 26) at d = 3 follow from
  the recursion of PROOF.md §0.2 (exact script). I read the proof in §1 (Lemmas 1.1–1.5 and the induction step at
  general d) with the constants in hand, and every inequality closes.
- **Independent partition test: pass.** Toy b = 22 (not used by the author), four tests (three with exceptional
  positions, one of them a per-position 𝒞* test), H ∈ {1, 3, 5}, three box configurations (w, B) = (0, 5), (1, 3),
  (0, 7): 36 cases. Box multiplicity is exactly 1. |Σ pieces − D_direct| ≤ 1.7·10⁻¹⁵ with D of size 0.02–0.13. The
  Lean kernel form of D agrees with the A1 Part 1 formula to 1.6·10⁻¹⁶ (§4).
- **The consumer:** the class, the normalisation and the rate are what `Z12/S2L-R1-CONSUMER.md` needs. 𝒞(ρ) ⊂ 𝒞*(ρ)
  for every ρ in the range, and the entropy condition holds at the largest ρ of the theorem for every η tested
  (down to 10⁻¹²) and κ ∈ {0.1, 0.125, 0.15} [V].

## 2. The chain as one proof: interfaces, hypotheses, verdicts

### 2.1 Same object on both sides [V unless marked]

| Object | A1 | A2 | Same? |
|---|---|---|---|
| A_b, the band | A_b = {len n² + len n³ = b, n² + n³ ≡ b(b−1)/2 mod b−1}; "bands" | Lemma B: one interval J; class condition n²(n+1) ≡ 0 | yes; the Lean `A b = sieveRoots b 2 3` (length filter, `DigitSumOK`) read: identical |
| frequency set, t_j, N(k) | 𝒦 = ℤ/D₂ × ℤ/D₃, D_j = b^(L_j), t_j = k_j/D_j | same; N = Σ_c S_c over admissible classes | yes |
| Ĉ, normalisation | Lemma 1: D·|A_b| = Σ ĈN, Ĉ = Φ̂₂Φ̂₃ − Ψ̂₂Ψ̂₃ | same, 1/|A_b| | yes; checked numerically (§4) |
| boxes, centres | Lemma 2 (θ lcd q ≤ B coprime to b, l mod b^w, d ≤ log₂B, a primitive) | §1(a), verbatim | yes |
| pieces | cleared q ≤ H, d ≤ G − w; A q > H; B q ≤ H, d > G − w | §2.2 | yes; a partition of the parameter set |
| D_B | S_B of Theorem 3 (Case-B boxes of the band) | D_B | yes (one band) |
| 𝒞(ρ), 𝒞*(ρ) | Part 1 (Lean `Phased`) | same | yes |
| G, L, w, v, B, H | Part 1, Part 2 | §2.3 | yes; τ = b^(G/(2·10⁵)) is new in A2, used only in Lemma W and the balance |

### 2.2 Cited items: is each hypothesis true where used?

- **Theorem 3 at κ′** (§2.2): its hypotheses are C₀ ≥ 1, 0 < η ≤ 1/20, 0 < κ′ < 5/32, ρ ≤ ε(κ′)η/8 and b ≥ b₀ via
  (b1)–(b6). Theorem 20′ defines ε from κ′ and assumes ρ ≤ εη/8, and (b4) is stated with that ε. Also
  δ = 16R/(7G) ≤ 3.874ρ/η ≤ 0.485ε ≤ ε/2. So all of them hold. [V]
- **Corollary 3A**: C₀ ≥ 10⁸ and (b8) cover its main term (Q > H/2, Σ_Q Q^(−1/40) ≤ 59(H/2)^(−1/40), d-sum
  ≤ 2^(2ε′w)(2w + 20)). (b8) needs only C₀ > 4·10³ + o(1). **They do not cover the Steps 3–4 errors: C1.**
- **Lemma 4** under (b2) and (b7): both are in the list. [V]
- **Lemma 2's cover** (used in W6): the pair (r₂, r₃) has lcd ≤ B and is a centre by the CRT split, whatever the
  common factors with b or b − 1. The b-coprime parts give θ (lcd ≤ B). The ℓ-part has ℓ^y ≤ B < ℓ^w, so it is
  killed by b^w. The 2-part has 2^x ≤ B and leaves a/2^d with d = max(x − w, 0) ≤ log₂B. Common factors of the lcd
  with b − 1 sit in θ, which is allowed. In Case B such θ are handled by A1 Lemma 10(b) (gcd(q, A, C) | (b − 1)³),
  and in the cleared case b^Gθ ∈ Θ needs only gcd(q, b) = 1. [V]
- **Lemma 2's disjointness**: needs D_min > 2B⁵b^(2w), which is in (b1). This condition is sufficient but not
  necessary: at my toy it fails for (w, B) = (1, 3), and the multiplicity was still 1. [V]
- **Lemma 12 for the model's core masks** (Lemma Q): z ↦ e(θb^iz) is phased (ξ = 1, β = θb^i), so σ ≤ 4 + ln b
  applies. [V; Lemma 12 itself R, refereed]
- **|A_b| ≥ b^(L−2)/2** (cited in A1 Step 4 from the record; A2 says Lemma B "replaces" it, but A1 still uses it):
  it follows from Lemma B. The classes 0 and −1 are both admissible (n ≡ −1 gives n + 1 ≡ 0), so
  |A_b| ≥ 2(|J|/(b − 1) − 1) ≥ b^(L−1)/(b − 1) − 2 ≥ b^(L−2)/2 under (b10). [V; exact integers, every b ∈ F₂ with
  729 ≤ b ≤ 1400, `p2_checks.out`] This closes an [R] of the A1 referee.
- **Nothing bounded twice or not at all.** Every k lies in exactly one of 𝒦_cl, 𝒦_A, 𝒦_B, 𝔐 (the boxes are disjoint
  and the case is a function of the parameters), and 𝔐 is the complement. The Steps 3–4 errors are internal to the
  estimates of D_B and D_A; they are not pieces of D. Each is bounded once, in Theorem 3 (Case B: ≤ 3·2^(−G), inside
  C b⁴2^(−κ′G)) and in Corollary 3A (Case A: see C1).

### 2.3 Table of verdicts

| Item | Verdict | Basis |
|---|---|---|
| Lemma B (i) one band, (ii) L₂ ∈ {2L−1, 2L}, (iii) n_max ≤ 2|J|, (iv) |A_b| ≥ |J|/(b−1) − 1 | PROVED AS STATED | [V] own proof; exact big-integer check at every b ∈ F₂, 729 ≤ b ≤ 1400 (max n_max/(2|J|) = 0.750). The hypothesis b ≥ 729 is needed: (iii) fails at b = 14, 34, 38, 58 (ratio 1.40 to 1.02) |
| M_c bounds, |J|/|A_b| ≤ 2(b−1) under (b10) | PROVED AS STATED | [V] (A9 of PROOF.md: residues in an interval) |
| Theorem A at d = 2, 3 (cited) | PROVED AS STATED | [V] recursion by script; §1.1 and Lemmas 1.1–1.5 read in full |
| W0 set-up (γ₃, γ₂, δ ≥ 1/(4τ), D₂ ≤ 16b³M², D₃ ≤ 64b⁴M³) | PROVED AS STATED | [V] |
| W1–W3 (Theorem A at d = 3, classes mod Q₃, monotone ψ, Abel) | PROVED AS STATED | [V]; 1 + 2π·2^74δ^(−26) ≤ 2^78δ^(−26) |
| W4 (Theorem A at d = 2 on the partial sum) | PROVED AS STATED | [V]; k⁴|Z_k|^(−6) increasing in k, decreasing in |Z_k| |
| W5 identity and bounds | PROVED AS STATED | [V] algebra; identity exact on 2000 random rational instances |
| W6 (lcd 2^374b³τ^74, offsets 2^919b⁴τ^182 and 2^455b⁴τ^90) | PROVED AS STATED | [V] exponent bookkeeping re-derived by script from (a, e, c, f) |
| Theorem M, first claim (|N(k)| < |J|/τ on 𝔐) | PROVED AS STATED | [V] |
| "What is summed" | PROVED AS STATED | [V] |
| Lemma P | PROVED AS STATED | [V] from Lemma 1 (exact) and Lemma 12 [R] |
| Lemma Q | PROVED AS STATED | [V]; |Θ| ≤ H², |M̃| ≤ 1, guard positions in T cost ≤ b |
| Balance (b11), Theorem M second claim, ρ-range | PROVED AS STATED | [V]; (b11) from ln b ≈ 8.0·10¹⁵ (per-b form, η = 1/20), the report's grid gives 8.91·10¹⁵ |
| §2.2 partition and assembly | PROVED WITH A CORRECTION (C1); statement survives | [V] |
| §2.3 the list (b1)–(b12) | PROVED WITH A CORRECTION (C1: (b8) is not Corollary 3A's complete condition; (b11) supplies the rest) | [V] |
| §2.3 ln C < 5·10¹³ | PROVED AS STATED | [V] 2.2^40·ln 2.2 = 3.92·10¹³; the named factors multiply to ≈ 5.8·10³ (3·2.2·e^0.09·8^0.1·59·11) |
| §2.4 joint satisfiability, thresholds | PROVED AS STATED for the binding conditions | [V] by hand, per-b form: (b2) 1.33·10¹⁰, (b5) 3.39·10¹⁰, (b7) 9.4·10¹⁰, (b11) 8.0·10¹⁵ at η = 1/20. The corner method and the other lines [R]; monotonicity beyond the root [J], agreed |
| §2.5 rate and consumer | PROVED AS STATED | [V] `p2_checks.out`; the consumer's need [R] |
| Theorem 20′ | STANDS AS STATED (proof corrected by C1) | all of the above |

## 3. Corrections, gaps, counterexamples in full

**C1 (the Steps 3–4 errors in Case A are not bounded by what §2.2 cites; closed by (b11); statement unchanged).**
A1's Corollary 3A runs Theorem 3's Steps 0–6 "verbatim" with Q > H/2. Step 6 of Theorem 3 ends "adding the errors,
≤ 3·2^(−G)". In Case B that is absorbed in C b⁴2^(−κG). In Case A the claimed bound is e^(−100b) ≪ 2^(−G), so the
errors are not absorbed. A2 §2.2 writes: "The errors of Steps 3 and 4 of A1 … are terms of the estimates … of D_A
(Corollary 3A), already inside those bounds", and cites |D_A| ≤ e^(−100b) under (b1)–(b8). (b8) is only the main
term ("Corollary 3A's last step"). (b5), which bounds the errors, gives only
  Step 3 (Case A): ≤ 630·H²B⁸log₂(2B)·b^(−v)|𝔟| ≤ 10⁴H⁵B⁸b^(−v)|𝔟| ≤ 2^(−G)|𝔟|,
  Step 4 (Case A): ≤ 5·10³H⁴B¹⁰b^(w+4) ≤ 2^(−G)|A_b|
(the counts are the A1 referee's C2 [R]). After normalisation that is 2·2^(−G) = e^(−Θ(ηb)), far above e^(−100b).
So "|D_A| ≤ e^(−100b) under (b1)–(b8)" is not proved as written, and neither is A1's "b is large" (the A1 referee
checked that (b5) covers the Case-A counts at the level 2^(−G), not that this level is below e^(−100b)).
*Repair.* Let
  (b5′) 10⁴H⁵B⁸b^(−v) ≤ e^(−101b) and 10⁴H⁴B¹⁰b^(w+6−L) ≤ e^(−101b).
Then the Case-A errors are ≤ e^(−101b)(|𝔟| + |A_b|), and |D_A| ≤ e^(−100b) + 2e^(−101b).
**(b5′) follows from (b11)** [V]:
- (b11) gives (G/(2·10⁵))·ln b ≥ (4C₀ + 101)b + ln(4b).
- First half of (b5′), in logarithms: (G/2 − 1 − 8G/1000)·ln b ≥ 5C₀b + 101b + ln 10⁴. The left side is
  ≥ 0.49G ln b ≥ 98 000·(4C₀ + 101)b, which is more than enough.
- Second half: (L − w − 6 − G/100)·ln b ≥ 4C₀b + 101b + ln 10⁴. Since G ≤ 0.15L, the factor on the left is
  ≥ G/(2·10⁵) once L ≥ 7, and 4b ≥ 10⁴.
Per-b thresholds: ln b ≈ 3.4·10¹⁰ and 2.0·10⁹ at η = 1/20, against 8.0·10¹⁵ for (b11) (`p2_checks.out`).
*Assembly after the repair:*
  |D(F)| ≤ e^(−100b) + 2^(|T|/2)·[C b⁴2^(−κ′G) + b^(−G/2) + 3e^(−101b)].
The first two brackets are ≤ 2^(−κG)/3 by (b12). The third needs 9e^(−101b) ≤ 2^(−κG), which holds for every
b ≥ 1 because κG ln 2 ≤ 0.0034(b + 3). So **Theorem 20′ holds for every b satisfying (b1)–(b12) as printed**; b₀
and the statement are unchanged.
*What to write.* In §2.2: "the Case-A errors of Steps 3–4 are ≤ 2e^(−101b) by (b5′), which (b11) implies". In §2.3:
(b8) is the main term only. In A1's Corollary 3A and the A1 record: "≤ e^(−100b) + 2e^(−101b) under (b1)–(b8) and
(b5′)".

**Notes (no correction needed).**
- N1. Lemma B(i)–(iii) need b^(1/6) ≥ 3 (that is, b ≥ 729), which is in (b10). Below it (iii) is false at real bases
  (b = 14: J = [734, 1138], n_max = 1138 > 2|J| = 810). This is irrelevant for large b, and A2 states the hypothesis.
- N2. A2 says Lemma B "replaces" the cited |A_b| ≥ b^(L−2)/2, but A1's Step 4 still uses that bound. It holds by
  Lemma B plus the class −1 (§2.2). A factor-2-weaker form would also be absorbed by (b5).
- N3. In §2.4, "every condition's slack increases beyond its root" is [J] in the report. I agree for every condition
  I wrote out ((b2), (b5), (b5′), (b7), (b9), (b11), (b12)): each is α·b·ln b − β·b − O(ln b) ≥ 0 with α > 0
  after G, L, v, w are replaced by their linear corners, and (b4) and (b10) are monotone. [V for these, R for the
  rest]
- N4. Theorem M's constant 4b·H⁴ uses 2(b − 1)(1 + H⁴) ≤ 4bH⁴, which holds since H ≥ 1. [V]

**Points attacked where the text is right (and why).**
- *W2–W3.* K_s ≥ 1 because Q₃ ≤ M. The reduction (a/Q₃)(s + Q₃m″)³ ≡ as³/Q₃ uses only a ∈ ℤ. ψ is monotone because
  s + Q₃m″ ≥ 0, and its total variation is ≤ |ε₃|M³/Q₃. Abel summation gives
  |Σ g z| ≤ max_k |Z_k|·(|g(K−1)| + Σ|Δg|) with no absolute value inside Z_k.
- *W4.* Theorem A at d = 2 is applied to a sum of length k ≥ 1 with δ′ ∈ (0, 1]. Its top coefficient is that of m″²
  in P₂, namely Q₃²γ₂. The bound is then written as 2^16k⁴|Z_k|^(−6) and made uniform through k ≤ K_s and
  |Z_k| ≥ Y. This is legitimate because the exponent of k is positive and that of |Z_k| negative.
- *W5–W6.* The term 3X₀t₃ is handled exactly: multiplying by (b − 1)Q₂Q₃² turns it into 3X₀Q₂Q₃(a + ε₃). Its
  integer part 3X₀Q₂Q₃a drops mod 1, and the rest is ≤ 12(b − 1)M·2^269δ^(−90)M^(−3). This is dominated by
  2^550(b − 1)δ^(−182)M^(−2) (checked in the script: 12·2^269 ≤ 2^550). |k_j − D_jr_j| = D_j|t_j − r_j| ≤ B holds
  as real numbers, so the box condition mod D_j follows.
- *Theorem A, §1.1.* Lemma 1.2 (Vinogradov) counts good h by classes mod q: (|ν|H + 2q)(2ε/|ν| + 1), and the three
  small terms total < ηH/2. The induction step:
  - δ_h ≥ δ²/8, and f_(d−1) ≥ d − 1 is used for M_h^(f−(d−1)) ≤ M^(f−(d−1));
  - pigeonhole density η = 2^(−(a+3e+2))δ^(2e+2);
  - Lemma 1.2's hypotheses are exactly M ≥ X₁, X₂;
  - Q = dq₀q₁;
  - the small-M case uses Dirichlet and the second and third entries of the maxima.
  Everything closes at every d, and in particular at d = 2 and 3. (A6) gives the d = 1 case.
- *Lemma Q.* The digit product Π_(j,θ) has the guard masks of F and the phased core masks e(θb^iz). Linearity of the
  DFT and the triangle inequality give Σ_θ|M̃_j(θ)|·‖Π̂_(j,θ)‖₁. No cancellation between test and model is needed.

## 4. Computations (own programs; compute machine at nice 19, one process, about one minute of compute; busy count 0 at start)

| Program → output | Target | Outcome |
|---|---|---|
| `p1_partition.c` → `p1_partition.out` | §2.2 and A1 Lemmas 1–2, independently (see below) | 36 cases: box overlaps 0; |Σ pieces − D_direct| ≤ 1.7·10⁻¹⁵; full sum vs D_direct ≤ 1.7·10⁻¹⁵; Lean form vs Part 1 formula ≤ 1.6·10⁻¹⁶; chain |D_𝔐| ≤ Σ_𝔐|Ĉ|·max_𝔐|N|/|A| ≤ (mass_Φ + mass_Ψ)·max_𝔐|N|/|A| holds in all 36. **Pass** |
| `p2_checks.py` → `p2_checks.out` (shared machine, seconds) | Theorem A recursion; Lemma W exponents; W5 identity; Lemma B at real bases; thresholds incl. (b5′); ln C₁; consumer inequality | all as stated in §2.3; Lemma B needs b ≥ 729 (N1) |

**The partition test, set-up.**
- *Words and band.* b = 22 (ℓ = 11 ∈ F₂). Toy words X_j = n^j mod 22³ (L₂ = L₃ = 3, D = 10 648, |𝒦| = 1.13·10⁸).
  Guard G = 1 at both ends, core width 1. Band n ∈ [1234, 1864) with n²(n + 1) ≡ 0 mod 21, so |A| = 120.
- *Tests.*
  - T1: one common phased χ, T = ∅.
  - T2: common χ with β = 1/(2b); the low guard of n² and the core of n³ get random masks with |f| ≤ 1.
  - T3: a different phased χ at each position (𝒞*); the high guard of n³ gets the chirp e(z²/2b).
  - T4: χ = 1; both cores and the high guard of n² get random unimodular masks.
  - H ∈ {1, 3, 5}, so Θ has 1, 3 or 7 points.
- *D directly* from A1 Part 1's formula, with P_Θ taken from its definition, and separately from the Lean kernel form
  Σ_z weight(n, z)F(rewritten n z).
- *Transforms* by brute-force DFT on ℤ/D (the product formula of Lemma 1 is not used).
- *Boxes* by my own enumeration of Lemma 2's parameters: θ of lcd exactly q (q ≤ B coprime to 22), l mod b^w,
  d ≤ log₂B, a primitive. Box membership uses exact integers: |k·q2^d − N| ≤ B·q2^d. Case by (q, d) against H and
  G − w.
  - (w, B) = (0, 5): 528 centres, 55 056 frequencies in boxes.
  - (1, 3): 17 424 centres, 698 896 frequencies.
  - (0, 7): 1296 centres, 259 856 frequencies.
- *Pieces.* One pass over all of 𝒦 accumulates Ĉ(k)N(k) into the piece of k. All four pieces are non-zero except
  Case A when H ≥ every q ≤ B, as expected. The minor piece dominates (about 0.1 against 10⁻³–10⁻² for the others),
  because the toy has no saving.
- *Failure would have been:* a frequency in two boxes, |Σ pieces − D_direct| above rounding, or a broken chain
  inequality. None occurred.

## 5. The rate and the consumer

The consumer (`Z12/S2L-R1-CONSUMER.md`, read) needs, for C₀ = 100000001 and each η ∈ (0, 1/20], some ρ > 0 and
c₁ > H(ρ/2) + (ρ/2)·ln 2 (natural logarithms, the Lean split at ρ/2) with |D(F)| ≤ e^(−c₁b) for every F ∈ 𝒞(ρ) and
all large b ∈ F₂. Theorem 20′ gives what is needed:
- *Class.* 𝒞(ρ) ⊂ 𝒞*(ρ): one common Lean-phased χ off T, |T| ≤ ρb, arbitrary bounded masks on T.
- *Rate.* G ≥ 0.6η(b − 1) − 1 gives |D(F)| ≤ 2^(κ + 0.6κη)·2^(−(0.6κη − ρ/2)b) + e^(−100b), hence every
  c₁ < (0.6κη − ρ/2)·ln 2.
- *Entropy condition.* The left side increases with ρ and the right side decreases, so it suffices to check the
  largest ρ. At ρ = 2·10⁻⁶η (η = 1/20, κ = 1/8, ρ = 10⁻⁷) the sides are 9.25·10⁻⁷ and 2.60·10⁻³. It holds at every
  η ∈ {1/20, 1/100, 10⁻³, 10⁻⁶, 10⁻¹²} and κ ∈ {0.1, 0.125, 0.15} [V]. For fixed η it holds for all small ρ.
- *Constants.* C₀ = 100000001 ≥ 10⁸, and the consumer's "all large b" is b ≥ b₀(C₀, η, κ, ρ).

So the class for which Theorem 20′ is proved contains the consumer's for every ρ it can use.
The restatement of `near_bound` with a budget parameter is still not written in Lean (as A2 says).

## 6. What the record may state, and what it must not

**May state.** On paper, given Theorem A of `DAN12/C10U/PROOF.md` (re-read here for d ≤ 3) and A1 as refereed and
repaired: for b = 2ℓ ∈ F₂, C₀ ≥ 10⁸, 0 < η ≤ 1/20, 0 < κ < 5/32, 0 < ρ ≤ min(2·10⁻⁶η, εη/8), and every b beyond an
explicit threshold ((b1)–(b12); the binding condition is the balance (b11), ln b ≳ 8·10¹⁵ at η = 1/20), every test
in 𝒞*(ρ) has |D(F)| ≤ 2^(|T|/2)·2^(−κG) + e^(−100b). This is the sparse comparison for one common character at the
consumer's rate (≈ 0.6κη·ln 2 up to ≈ 0.065η) and at a ρ the consumer can use. Refereed by referee B with
correction C1, which concerns the proof only. Also: Lemma B (one band at b = 2ℓ ∈ F₂, n_max ≤ 2|J| for b ≥ 729).

**Must not state.**
- That it is machine-checked, or that the Lean restatements of `near_bound` and its callers exist.
- That b₀ is evaluated beyond the order of magnitude.
- That Corollary 3A, as written in A1, proves e^(−100b) under (b1)–(b8) alone (C1).
- Anything about the existence of nice numbers.
- That the partition test tests the asymptotic constants (it tests the identities and the partition only).

## 7. What I did not check

- *A1.* The proofs of A1 Lemmas 3, 5–11 and 13 and of Steps 0–6 beyond the interfaces: [R], refereed by the A1
  referee. I relied on their statements and on C2's Case-A counts.
- *Lemma 12.* The bound σ ≤ 4 + ln b [R].
- *§2.4.* The corner arithmetic of `t4_thresholds.py` for the non-binding conditions [R]. I re-derived only the
  thresholds named in §2.3.
- *Lean.* The Lean definitions other than `A`, `lengthRoots` and `DigitSumOK`; `Phased` and `functional` were taken
  from A1 Part 1 as refereed.
- *Consumer.* Its derivation of the entropy condition [R].
- *The author's programs and outputs* (`Z12/s2l-a2/`): not read, not run.
- *Outside sources.* The outside model's sketch was not read.
- *Lemma B below 729.* Lemma B was checked exactly only up to b = 1400, and its band search covered only
  L₂ ∈ [2L − 4, 2L + 4]. The proof covers all b ≥ 729.
