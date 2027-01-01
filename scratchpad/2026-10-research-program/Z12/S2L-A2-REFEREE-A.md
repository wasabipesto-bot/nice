# S2L-A2-REFEREE-A: referee A's report on `Z12/S2L-A2-MINOR.md` (the minor arcs and the assembly at b = 2ℓ)

Referee A of brief `Z12/BRIEF-S2L-A2-REFEREE.md` (2027-01-01). I am the referee of the A1 report, resumed. I did not
read the other referee's files. My own programs and outputs are in `Z12/s2l-a2-refA/`. My derivation of the Weyl
passage, written before the proof of Lemma W was read, is `Z12/s2l-a2-refA/FIRST.md`. Labels: **[V]** proved by me in
full or verified by an exact computation (named); **[R]** read and agreed, not checked line by line; **[J]** judgement.
Nothing here concerns the existence of nice numbers.

## 1. Verdict

- **Theorem 20′ stands as stated, given its two cited inputs** [see the Addendum: one gap in Corollary 3A's errors, repaired, statement and b₀ unchanged]. These are Theorem A of `DAN12/C10U/PROOF.md` at
  d = 2, 3 (cited; its numbers I re-derived from the recursion, its proof I did not re-read) and the A1 items as
  refereed and repaired (Lemmas 1, 2, 4, 12, Theorem 3, Corollary 3A). The statement is: for C₀ ≥ 10⁸,
  0 < η ≤ 1/20, κ < 5/32, 0 < ρ ≤ min(2·10⁻⁶η, εη/8), every b ∈ F₂ satisfying (b1)–(b12), and every F ∈ 𝒞*(ρ),
  |D(F)| ≤ 2^(|T|/2)·2^(−κG) + e^(−100b). (b1)–(b12) hold jointly for all large b at the consumer's constants, and
  each holds for good once it holds. [V]
- **I found no false step, no gap and nothing that needs correcting** in Lemma B, Lemma W, Theorem M, Lemmas P and Q,
  the balance, the partition §2.2, the list §2.3 (including ln C < 5·10¹³), §2.4 or §2.5.
- Lemma W is what I derived independently before reading it (FIRST.md), step for step. My exponents are τ^182 and
  2^374·b³·τ^74, and my constant 2^913 against the report's 2^919 comes only from my keeping (b − 1)^j in D_j.
- Two remarks, neither a defect:
  - the exponent 182 sits below the available 200 = ln B/ln τ only through the economy δ′k = |Z_k| in W4. Without
    it the exponent is 236 and (b9) fails for every b (§4, mutant M1).
  - Lemma B(iii) genuinely needs b^(1/6) ≥ 3, which is in (b10). It fails at b = 14, 34, 38, 58 (§4).
- **Part 0 is confirmed.** The diff of the repaired A1 against its before-repairs copy shows exactly my C1–C4 and
  nothing else (§3).
- **The record may say** that, on paper, the sparse comparison for one common character at b = 2ℓ follows from
  Theorem A and the refereed A1 items. This holds at the rate 2^(|T|/2)·2^(−κG) + e^(−100b) for every κ < 5/32, at
  ρ ≤ min(2·10⁻⁶η, εη/8), for all b beyond an explicit (huge) threshold, and it is the statement the consumer needs
  (§5).

## 2. Verdicts, item by item

| Item | Verdict | Basis |
|---|---|---|
| Lemma B (i) one band, u-length ∈ {1/6, 1/3}, L₂, L₃ constant | PROVED AS STATED | [V] proof checked; exact at all 70 b ∈ F₂, b ≤ 1000, and 327 even controls (`r4`) |
| Lemma B (ii) L₂ ∈ {2L−1, 2L}, b^(L−1) ≤ n < b^L | PROVED AS STATED | [V] same |
| Lemma B (iii) n_max ≤ 2|J| (b ≥ 729) | PROVED AS STATED | [V]; the ratio tends to 1/(1 − b^(−1/6)) ≤ 1.5; fails at b = 14, 34, 38, 58 < 729 (max 2.81), so b^(1/6) ≥ 3 is needed |
| Lemma B (iv) |A_b| ≥ |J|/(b−1) − 1; M_c relations; |J|/|A_b| ≤ 2(b−1) | PROVED AS STATED | [V]; the class condition matches the Lean `DigitSumOK` (read); exact counts (`r4`) |
| W0 set-up (γ₃, γ₂, δ ≥ 1/(4τ), X₀ ≤ 4(b−1)M, D₂ ≤ 16b³M², D₃ ≤ 64b⁴M³) | PROVED AS STATED | [V] FIRST.md; identity exact (`r5`) |
| W1 (Theorem A, d = 3; Q₃ ≤ B ≤ M) | PROVED AS STATED | [V] from the cited statement; numbers re-derived (`r5`) |
| W2 (classes mod Q₃; reduction mod 1) | PROVED AS STATED | [V]; exact on 300 instances |
| W3 (monotone ψ, Abel summation, Y) | PROVED AS STATED | [V]; 1 + 2π·2^74x ≤ 2^78x checked; Abel inequality numerically (ratio ≤ 0.9997) |
| W4 (Theorem A, d = 2, on a possibly short Z_k) | PROVED AS STATED | [V]; 2^16k⁴|Z_k|^(−6) ≤ 2^16K_s⁴Y^(−6) = 2^488Q₃²δ^(−162)M^(−2) recomputed |
| W5 (the pair; the identity with 3X₀t₃) | PROVED AS STATED | [V] my Step 5 in FIRST.md; exact (`r5`) |
| W6 (into a box; cover by A1 Lemma 2) | PROVED AS STATED | [V]; 2^374b³τ^74, 2^919b⁴τ^182, 2^455b⁴τ^90 recomputed |
| Theorem M, first claim (|N(k)| < |J|/τ on 𝔐) | PROVED AS STATED | [V] |
| "What is summed" | PROVED AS STATED | [V] (triangle inequality, product of ℓ¹ norms) |
| Lemma P | PROVED AS STATED | [V] (A1 Lemma 1 exact; A1 Lemma 12 at m = L_j, refereed) |
| Lemma Q | PROVED AS STATED | [V]; decomposition exact and bound checked by direct DFT (`r7`) |
| The balance, (b11), the ρ-range | PROVED AS STATED | [V] |
| §2.2 partition, Steps 3–4 errors inside Theorem 3 / Cor. 3A | PROVED AS STATED [superseded: GAP for Cor. 3A, repaired; see the Addendum] | [V] (A1 Lemma 2 disjointness under (b1); cases decided by (q, d)) |
| §2.3 the list, (b8), (b12), ln C < 5·10¹³ | PROVED AS STATED | [V] C₁ bound; the other factors of C [V, my product ≈ 2·10⁴] |
| §2.4 joint satisfiability, monotonicity | PROVED AS STATED | [V] own evaluation (`r6`), plus an argument for "once true, stays true" (the report has [J]) |
| §2.5 consumer | PROVED AS STATED | [V] arithmetic; the consumer's condition [R] |
| Part 0 (repairs C1–C4 of A1) | CONFIRMED | [V] diff |

## 3. Corrections, gaps, counterexamples, and what I checked in full

**No correction, gap or counterexample.** What I checked, and why each step is right:

**Lemma B.**
- (i) len N = ⌊log_b N⌋ + 1, so the condition is ⌊2u⌋ + ⌊3u⌋ = b − 2 with u = log_b n. On [k, k+1) this takes the
  values 5k, …, 5k + 3 on four intervals of lengths 1/3, 1/6, 1/6, 1/3, and never 5k + 4. So there is exactly one
  interval unless b ≡ 1 mod 5, and b = 2ℓ ≡ 1 iff ℓ ≡ 3 mod 5, which F₂ excludes.
- (iii) n_min ≤ b^(u₀) + 1 ≤ (n_max + 1)·b^(−1/6) + 1.
- (iv) n²(n + 1) ≡ ℓ(b−1) ≡ 0 is the Lean `DigitSumOK` with b(b−1)/2 = ℓ(b−1).
- The cited |A_b| ≥ b^(L−2)/2 of A1 Step 4 now follows: |A_b| ≥ |J|/(b−1) − 1 ≥ b^(L−1)/(2(b−1)) − 1 ≥ b^(L−2)/2
  once b^(L−2) ≥ 2(b−1). This was my [R] item in the A1 report; it is now [V].

**Lemma W.** My passage (FIRST.md) and the report's agree on every object.
- W1–W2: reducing mod 1 on classes mod Q₃ (not Q₃(b−1)²) suffices, because the variable is m.
- W3: ψ is monotone as a function of m = s + Q₃m″ ∈ [0, M). Abel summation needs no absolute value inside Z_k.
- W4: Theorem A applies to the initial segment Z_k of length k ≥ 1, with δ′ = |Z_k|/k ≤ 1. This is the delicate
  point. 2^16δ′^(−6)k^(−2) = 2^16k⁴|Z_k|^(−6), which is increasing in k and decreasing in |Z_k|, so it is at most
  2^16K_s⁴Y^(−6).
- W5: (b − 1)Q₂Q₃²γ₂ = q t₂ + 3X₀Q₂Q₃(a + ε₃) and q t₃ = Q₂Q₃(a + ε₃), both exact. The X₀-term is controlled
  because X₀ ≤ 4(b−1)M (Lemma B(iii)), i.e. because the band has no end effect.
- W6: A1 Lemma 2 makes every rational pair of lcd ≤ B a box centre. Its θ-part, 2-part depth and ℓ-part
  (< ℓ^w by (b1)) are all ≤ lcd ≤ B. The box is closed, so D_j‖t_j − r_j‖ ≤ B puts k in it.
- K_s ≤ 2M/Q₃ needs Q₃ ≤ M. This follows from Q₃ ≤ 2^31(4τ)^10 ≤ B ((b9)) and M ≥ 4B ((b10)).

**Theorem M and the ℓ¹ masses.**
- |N(k)| ≤ (number of admissible classes)·|J|/(bτ) < |J|/τ.
- Σ_𝔐|Ĉ| ≤ ‖Φ̂₂‖₁‖Φ̂₃‖₁ + ‖Ψ̂₂‖₁‖Ψ̂₃‖₁: no cancellation is used, and enlarging 𝔐 to 𝒦 only adds non-negative terms.
- Lemma P is A1 Lemma 12 over whole words. The cells [k/b^m, (k+1)/b^m) contain their left endpoints k/D_j, D_j = b^m.
- Lemma Q: P_ΘM(y) = Σ_θ M̃(θ)∏_i e(θb^iz_i), the core masks z ↦ e(θb^iz) are phased, |M̃| ≤ 1 and |Θ| ≤ H². Core
  positions of T cost nothing, because the model replaces their masks.
- Balance: |A_b|⁻¹|J| ≤ 2(b−1) and 2(b−1)(1 + H⁴) ≤ 4bH⁴. So |D_𝔐| ≤ 4bH⁴(4 + ln b)^b b^(ρb)τ^(−1), which is
  ≤ e^(−101b) exactly when (b11) holds.
- The method's limit ρ < G/(2·10⁵b) ≈ 3·10⁻⁶η is stated correctly. So is 3.3·10⁻⁶η for the largest τ ≤ B^(1/182).

**§2.2–§2.5.**
- Disjointness and unique parameters come from A1 Lemma 2 under (b1). The three cases partition the (q, d)-parameter
  set, and 𝔐 is the complement of all boxes. So every k is in exactly one piece.
- The Step 3/4 errors are terms inside the estimates of D_B and D_A (A1 Steps 3–6), not further pieces.
- Theorem 3 is used at κ′ with its own ε and its own ρ ≤ εη/8, matching Theorem 20′'s hypotheses. Lemma 4 and
  Corollary 3A do not depend on the masks. (b12) splits 2^(−κG) into three thirds.
- ln C: 2.2^(ω(q))q^(−1/40) ≤ ∏_(p|q) max(1, 2.2p^(−1/40)), so ln C₁ ≤ π(2.2⁴⁰)·ln 2.2 ≤ 2.2⁴⁰·ln 2.2
  = 3.93·10¹³. The remaining named factors (3, 2.2, 59, 11, 8^(1/10), e^(0.09), the error factor 3) multiply to about
  2·10⁴ < 10⁵.
- §2.5: at η = 1/20, κ = 1/8, ρ = 10⁻⁷ I get H(ρ/2) + (ρ/2)ln 2 = 9.25·10⁻⁷ against (0.6κη − ρ/2)ln 2 = 2.60·10⁻³.
  The consumer's class 𝒞(ρ) ⊂ 𝒞*(ρ), and the consumer may choose ρ. The ratio formula
  2.4·10⁻⁵(ln(10⁶/η) + 1.7)(0.1/κ) is right.

**Part 0.** `diff` of `Z12/S2L-A1-MAJOR.md` against `Z12/s2l-a1/S2L-A1-MAJOR.before-repairs.md` shows only these
changes, and its closing list of changes is accurate:
- C1: (b6) ≤ b³; Step 6 b^3.85 ≤ b⁴; the same in Corollary 3A.
- C2: my two lines in Corollary 3A.
- C3: (b7) in §3.0 and in Lemma 4; D_min > 2B⁵b^(2w) in (b1) and in Lemma 2.
- C4: 59 for 58; cores indexed y₂, y₃.
- The verdict and the attack list name (b1)–(b7).
"Under (b1)–(b7)" in Corollary 3A is harmless (it does not use (b7)).

## 4. Computations and mutants (own programs, at nice 19 on the compute machine, about 7 minutes in all; a first start of `r6` was stopped by me after 4 minutes, because converting an astronomically large ceiling to an integer stalled it, and was rerun with the ceiling bounded by y + 1)

| Program → output | Target | Outcome |
|---|---|---|
| `r4_lemmaB.py` → `r4_lemmaB.out` | Lemma B exactly (big integers) at every b ∈ F₂ with b ≤ 1000 (70 bases, the 1/6- and 1/3-interval cases both present), plus all even b ≢ 1 mod 5 as controls: J by exact 6th roots, verified at both ends; L₂, L₃; b^(L−1) ≤ n < b^L; n_max/|J|; |A_b| by exact class counts; M_c relations | **items (i), (ii), (iv) pass at every F₂ base**; (iii) holds at every F₂ base except b = 14, 34, 38, 58 (ratio up to 2.81), all < 729: the hypothesis b^(1/6) ≥ 3 in (b10) is needed and sufficient in the range |
| `r5_weyl.py` → `r5_weyl.out` | W0 identity; W2 reduction mod 1; W5 identities and inequalities (exact Fractions, 300 random instances, b up to 734, X₀ up to 10¹²); W3 variation and Abel inequality; W4 monotonicity; constants 2^488/2^550/2^551/2^374/2^919/2^455; Theorem A recursion at d = 2, 3 | **all pass**; every exponent of the report reproduced; (a, e, c, f) = (6, 2, 16, 6), (31, 10, 74, 26) from the recursion |
| `r7_lemmaQ.py` → `r7_lemmaQ.out` | Lemma Q by direct DFT at toy sizes (b = 6, 10; L = 3, 4; H = 7, 9, 11; a guard position in T with an arbitrary mask; arbitrary core mask M) | Ψ = Σ_θ M̃(θ)Π_θ pointwise to 4·10⁻¹⁵; ‖Ψ̂‖₁ ≤ Σ|M̃|‖Π̂_θ‖₁ ≤ bound in all four (e.g. 11.6 ≤ 19.1 ≤ 2.4·10⁴) |
| `r6_thresholds.py` → `r6_thresholds.out` | (b1)–(b12) at C₀ = 100000001, κ = 1/8, κ′ = 9/64, ε = 1/64, ρ = 2·10⁻⁶η, ln C = 5·10¹³, η = 1/20, 1/100, 1/1000, worst corner of every integer parameter, 50-digit Decimal, grid ratio 10^(1/40) up to ln b = 10¹⁸ | see below |

**Threshold outcome (`r6_thresholds.out`).** Each entry is the first grid point from which the condition holds. Joint
means all of (b1)–(b12), and no condition failed again anywhere up to ln b = 10¹⁸.

| η (ρ = 2·10⁻⁶η) | (b4) | (b5b) | (b2) | (b5a) | (b7) | (b11) = joint | the report (grid ratio 10^(1/20)) |
|---|---|---|---|---|---|---|---|
| 1/20 | 2.0·10³ | 2.1·10⁹ | 1.33·10¹⁰ | 3.55·10¹⁰ | 1.00·10¹¹ | **8.41·10¹⁵** | 8.91·10¹⁵ |
| 1/100 | 2.0·10³ | 2.1·10⁹ | 6.68·10¹⁰ | 1.78·10¹¹ | 4.73·10¹¹ | **4.22·10¹⁶** | 4.47·10¹⁶ |
| 1/1000 | 2.0·10³ | 2.1·10⁹ | 6.68·10¹¹ | 1.78·10¹² | 4.73·10¹² | **4.22·10¹⁷** | 4.47·10¹⁷ |

The rest ((b1), (b3), (b6), (b8), (b9), (b10), (b12), with ln C = 5·10¹³) hold from ln b ≤ 45. The closed form of
the binding condition is (0.6η/(2·10⁵) − ρ)·ln b ≥ 4C₀ + 101 + ln(4 + ln b), i.e. ln b ≥ 8.0·10¹⁵ at η = 1/20. That
is consistent with both grids. The report's table and its claim of joint satisfiability are **confirmed**.

*Once true, stays true* [V, by argument]. After dividing by b (or by b ln b), each slack is
α·x − β − γ(x) with α > 0, β constant and γ(x) = O(ln x) or O(x/b), where x = ln b. The exceptions, (b4), (b6b)
and (b10a), are trivially monotone. The coefficient α is positive exactly when the ρ-range (b11), the ratio
200 > 182 (b9), C₀/40 > 100 (b8) and κ′ > κ (b12a) hold. So each slack is eventually increasing, and the grid shows
no relapse after the first success.

**Mutants.**
- **M1, no economy in W4.** Keeping δ′^(−6) with k ≥ Y alone gives δ^(−236). Then W6 needs B ≥ τ^236, but
  ln B/ln τ = 200, so (b9) would fail for every b. The statement survives only because of the economy; the margin
  is 200/182 (`r5`, INFO lines).
- **M2, drop (b10) (short classes).**
  - Without b^(1/6) ≥ 3, Lemma B(iii) fails: n_max/|J| = 2.81 at b = 14 (`r4`). W0's X₀ ≤ 4(b−1)M and D_j bounds then
    lose their constants, and the 3X₀-term of W5 is no longer controlled by M.
  - Without b^(L−2) ≥ 16B, M_c may be smaller than Q₃. Then K_s ≤ 2M/Q₃ fails, a class mod Q₃ may be empty, and the
    pigeonhole of W2 gives nothing. The bound |J|/|A_b| ≤ 2(b−1) of the balance also needs |J| ≥ 2(b−1).
  - So Lemma W and Theorem M both need (b10).
- **M3, a frequency at a box edge.** It is in the box (the box is closed), so Lemma W is not needed there.
  - At k_j = D_jr_j ± (B + 1) the frequency is minor unless it lies in another box. Lemma W then says its class
    sums are ≤ |J|/(bτ).
  - This is consistent: W places every large sum within 2^455b⁴τ^90 (cubic) and 2^919b⁴τ^182 (quadratic) of a
    centre, both ≤ B by (b9). At offset λ ≍ B the class sum is of order |J|·λ^(−1/2) ≤ |J|·B^(−1/2) ≪ |J|/(bτ),
    since B^(1/2) = b^(G/2000) ≫ bτ = b^(1 + G/(2·10⁵)).
  - No statement fails.
- **M4, a rational pair with lcd slightly above B.** The cover statement of A1 Lemma 2 does not extend to it.
  - If the pair is not otherwise a centre, k = D·r is minor, and Lemma W says its class sums are ≤ |J|/(bτ).
  - This is consistent with the complete sums: A1 Lemma 10(b) gives ≤ 2.2^ω(b−1)^(3/4)q^(−1/4) per class, and a
    2-power part 2^d with d > log₂B gives a Gauss-type saving 2^(−d/2). Both are ≪ 1/(bτ) at q ≈ B.
  - Nothing in W needs pairs of lcd > B, so no statement fails.
- **M5, a non-phased core mask in Lemma Q.** The per-position factor σ of a non-phased mask can be of order √b: the
  chirp e(z²/2b) at b = 202 has σ ≥ 15.1 > 4 + ln b = 9.3 (`r7`). Then (4 + ln b)^(W₂+W₃) becomes about b^((W₂+W₃)/2)
  = b^(≈ b/5), far above τ = b^(G/(2·10⁵)), and (b11) fails for every b. The statement is safe because the model's
  core masks are always characters z ↦ e(θb^iz). This is a property of the model P_Θ, not of the test, so it holds
  even when T contains core positions.

## 5. What the record may state, and what it must not

**May state.**
- Given Theorem A (cited, §0.2 and §1 of `DAN12/C10U/PROOF.md`) and A1 as refereed and repaired, the following is
  proved on paper and refereed here line by line. For C₀ ≥ 10⁸, 0 < η ≤ 1/20, κ < 5/32,
  0 < ρ ≤ min(2·10⁻⁶η, εη/8) (ε = min(5/32 − κ′, 1/10), κ′ = (κ + 5/32)/2), every b ∈ F₂ beyond an explicit threshold,
  and every test whose masks off T (|T| ≤ ρb) are phased characters: |D(F)| ≤ 2^(|T|/2)·2^(−κG) + e^(−100b).
- The threshold is of order ln b ≈ 8–9·10¹⁵ at η = 1/20 and C₀ = 100000001; the balance (b11) binds.
- This is the statement the consumer needs, for a ρ it can use.

**Must not state.**
- That it is proved in Lean. The `near_bound` restatements named in S2L-R1 are not written.
- That Theorem A was re-read in this round. Referee A checked only its numbers at d = 2, 3.
- Anything about the existence of nice numbers.
- That the thresholds are evaluated finely: they are grid points, of ratio 10^(1/40) here and 10^(1/20) in the report.

## 6. What I did not check

- The proof of Theorem A (§1 of the cited document). I used only its statement and recursion at d = 2, 3.
- The A1 items I refereed before, beyond their repaired text; the author's programs and outputs (not run).
- The outside sketch (not read).
- The consumer's entropy condition as derived in `Z12/S2L-R1-CONSUMER.md` [R].
- The Lean definitions beyond `DigitSumOK`, `lengthRoots` and the A1 Part 1 set read before.

## Addendum (2027-01-01): the Case-A errors of Steps 3–4

**The gap is real, and my row on §2.2 was wrong.** A1's Corollary 3A runs Steps 0–6 "verbatim". In those steps the
replacement error (Step 3) and the completion error (Step 4) are bounded only through (b5), as 2^(−G)|𝔟| and
2^(−G)|A_b|. After normalisation by |A_b| they are ≤ 2·2^(−G) = e^(−Θ(ηb)), which is far above e^(−100b). In Case B
this is absorbed by C·b⁴·2^(−κG); in Case A it is not. (b8) bounds only the main term. So "|D_A| ≤ e^(−100b)" is not
proved as written, and my C2 of the A1 report checked the Case-A counts only at the level 2^(−G). Its sentence
"Corollary 3A stands with C1 only" is superseded here.

**The repair checks out.** Put (b5′): 10⁴H⁵B⁸b^(−v) ≤ e^(−101b) and 10⁴H⁴B¹⁰b^(w+6−L) ≤ e^(−101b).
- *Step 3 in Case A* (my C2 count): the error is ≤ 630·H²B⁸·log₂(2B)·b^(−v)|𝔟|. Since log₂(2B) ≤ H³ (ln B ≪ C₀b),
  this is ≤ 10⁴H⁵B⁸b^(−v)|𝔟| ≤ e^(−101b)|𝔟|.
- *Step 4 in Case A*: the error is ≤ 330·B¹⁰·log₂(2B)·b^(w+1) plus the e(−λz/D) term, which is
  ≤ 24π·B⁸log₂(2B)·b^(w+1−2L)·|A_b|. With |A_b| ≥ b^(L−2)/2, both together are ≤ e^(−101b)|A_b| by (b5′),
  since 660·log₂(2B) ≤ 10⁴H⁴b³.
- Hence |D_A| ≤ e^(−100b) + 2e^(−101b).

**(b11) implies (b5′) exactly**, at every value of the integers G, L, v, w allowed by their definitions:
- *First half.* Use ln H ≤ C₀b, v ≥ G/2 − 1 and ln B = (G/1000)ln b. It suffices that
  (0.492G − 1)·ln b ≥ 5C₀b + 101b + ln 10⁴. (b11) gives G·ln b ≥ 2·10⁵·X, where
  X := ln(4b) + 4C₀b + b·ln(4 + ln b) + ρb·ln b + 101b ≥ 4C₀b + 101b ≥ ln b. So the left side is
  ≥ 98400X − ln b ≥ 98399X, which exceeds the right side.
- *Second half.* It suffices that (L − w − 6 − G/100)·ln b ≥ 4C₀b + 101b + ln 10⁴. Since G = ⌊3ηL⌋ ≤ 0.15L
  (η ≤ 1/20) and w ≤ G/8, L − w − 6 − G/100 ≥ 0.979L − 6 ≥ G/(2·10⁵) for L ≥ 7. Then (b11) gives the claim,
  because its left side contains ln(4b) ≥ ln 10⁴ once b ≥ 2500.
- No computation is needed: both implications hold pointwise in the actual G, L, v, w.

**The assembly.** |D(F)| ≤ e^(−100b) + 2^(|T|/2)·[C·b⁴·2^(−κ′G) + b^(−G/2) + 3e^(−101b)]. The third part of (b12)
becomes 9e^(−101b) ≤ 2^(−κG), which holds for every b ≥ 1, because κG·ln 2 ≤ (5/32)·0.03(b + 3)·ln 2 < 101b − ln 9.
Hence **Theorem 20′ holds under (b1)–(b12) as printed, with (b5′) a consequence of (b11)**; its statement and b₀ are
unchanged. I agree with the other referee's point and its repair.

**Nothing else in my two reports relied on the Case-A errors being inside e^(−100b).**
- Theorem 3 (Case B) absorbs its errors in C·b⁴·2^(−κG).
- Lemma 4 and Theorem M do not use Steps 3–4.
- The A1 referee report's statement "Corollary 3A ≤ e^(−100b)" should be read with (b5′) added.

