# Referee report on `EX/Q-CUBES-TWOSIDED.md` (Q10)

Written 2026-12-23 by an independent referee of this program, alone (start 18:03 UTC, end 18:19 UTC). Folder `EX/q10-ref/`,
M4 folder `~/claude/exq-q10ref/`. Labels: **[P]** proved here (proof in this file), **[V]** verified by my own computation
(script, command, output), **[R]** read (place), **[S]** a source's claim, unchecked, **[J]** my judgement. "The report"
is `EX/Q-CUBES-TWOSIDED.md`; its numbering is used. The outside model's answers were opened only to check the report's
first correction (§9 item 1 below), as untrusted text.

## 0. Verdict per item

1. **Statements.** Every object is defined, but five symbols are overloaded (W, F, τ, c\*, H; see §1). H1 ⇒ W3(ν) and
   W3(ν) ⇒ S3 (for the strip of length m, with S = T, on A_b): **proved as stated, with two wording repairs**.
   Proposition W (W3 can replace H1 in `CONDITIONAL.md` step 3): **proved**. I re-ran the exploration identity with my
   own code. (CT_K) is well posed. (SB_dig) **lacks one quantifier** (the interval J); repair in §6.
2. **Lemma R: proved as stated.** **Theorem D: proved as stated.** Every carry, edge and constant re-derived; the square
   factors are handled as described in §2. Tests [V]: (D) held in every case, worst |𝓓|/bound 0.071. I found the
   equality case myself: Step 3 is an equality, to 12 digits, for a single-digit flat quadratic block (|Â₁| ≡ b^(−1/2)).
3. **Lemma I: proved as stated.** The constant (13π²/4)³ = 33,004 ≤ 3.4·10⁴ and 4·√33,004 = 727 ≤ 740 are both right.
   - Condition T > 12N_F|rs| is used only in (W0). H⁴ ≤ Nb^(−γL) is used only in summing the j ≠ 0 terms of (E).
   - At H ≥ 156 (H = 169 and H = 243), checked numerically for the first time: Γ/(33,004·Σ|W|²) ≤ 0.0072, and every
     per-term bound holds, worst ratios (W0) 0.94, (W1) 0.031, (W2) 0.14 [V].
   - The counterexample (b = 3, bottom block, |𝓓| = 1) is reproduced exactly. Its mechanism is more degenerate than the
     report says (§3).
4. **Proposition S: proved as stated.** It gives H1 with exactly the parameters `CONDITIONAL.md` uses (c\* = 5·10⁻¹⁸,
   η_b = (log b)^(−1/4), averages over A_b), and more.
   - **(CT_K) survived my attempts to refute it at small b**; worst ratios are in §4. Adversarial |Δ| falls with L as a
     sampling floor would: 0.37, 0.19, 0.10, 0.058 at b = 3, L = 5…8; 0.20 and 0.057 at b = 5, L = 4, 5; 0.065 at
     b = 7, L = 4.
   - **Missing remark, which I add [J, with a sketch]:** the analogue of (CT_K) for window functions that are not digit
     products is false. Take the function g of `Q-DEGREE-LOWERING.md` Lemma 5: 𝓑 = 1 and 𝓓 ≈ 0. So (CT_K) depends
     essentially on the product structure.
5. **Theorem L: proved with one repair.** The statement allows any D ≤ L/10⁴, but the proof needs D = o(εL). As stated it
   fails for ε below about 3.3·10⁻⁴. The repair is exact: fix D := ⌈(4K+1)b/ln b⌉ (§5).
   - **What it covers.** It covers some dense terms that `Q-CUBES.md` C1/C2 do not: the f_I with τL ≤ |I| ≲ (0.105 − 2ε)L,
     and the exploration leaves with few unexplored positions. C1/C2 cover no term of the existence proof, because every
     term carries the inclusion–exclusion indicators 1_S at all exterior positions, so the gaps are never trivial.
   - **What it does not cover.** The bulk of the terms: |I| near L/2, and leaves with short explored windows. So it does
     not reduce what existence needs below "H1 for the remaining terms".
   - **"Two-sided"** holds only in the restricted sense: free factors at all square positions and at the cube positions
     outside [L − D − 3, 2L + 4D), on both sides. It is not two-sided in H1's sense: inside the window at most about L/8
     factors may be heavy.
6. **(CT_K) ⇐ (SB_dig): proved, with two small repairs** ((79) needs block lengths in [δL, 2δL]; (SB_dig) needs "for
   every J").
   - (SB_dig) is **not weaker** than (CT_K). It is a sufficient condition that bounds each of the ≤ b³ telescoping terms
     separately, at the 2m-th moment, so it is formally at least as strong.
   - Its V-twist is a disguised digit twist: for μ ≤ k < ℓ₃, on the balanced event, e((a/b)Σε_iV_i) =
     e(−(a/b)Σε_i d_k(n_i³)) [P, §6].
7. **Lower bound (61): proved as stated.** It excludes only arguments whose sole information on the window functions is
   ‖G‖₂ ≤ 1. It is consistent with Theorem L (an ℓ¹ argument) and with Proposition S (which says nothing about how to
   prove (CT)). The exclusion in item 4 (any argument valid for all bounded window functions) is stronger and more
   relevant.
8. **Rudin–Shapiro: Proposition RS proved as stated** (block version, independent corners, o(1) precision; the block sup is
   exactly 2^(−h/2)). That RS along cubes is open is the record's claim [S: `Q-LITERATURE.md` lines 181–184, a survey seen
   as a search snippet]. My own recollection agrees; I did not check it. The non-transfer to (CT_K) is correctly argued
   from the quantifiers; the "easier or harder" comparison is labelled [J], as it should be.
9. **Corrections.**
   - **To the lead, item 1 ((46)): the report's correction is itself wrong.** The lead's (46) is correct as written,
     up to factors b^(O(D)), and the report's Lemma G is a valid but weaker bound (§9). The error is harmless: no
     proved claim of the report depends on it.
   - Lemma I's two extra conditions: right.
   - |𝒫| ≤ b^(111D): not checked; nothing depends on it.
   - **To our record.** The withdrawal of `Q-CUBES.md` route 1's judgement is **right**, but its replacement sentence ("it
     remains right for the full box 𝓑") is imprecise. The `Q-DEGREE-LOWERING.md` sentence "its stopping point is passed
     for 𝓓" is **misleading**: that stopping point is exactly (CT), which is not passed. Repairs in §9.
   - No proved claim depends on an [L] item.
10. **Wording.** The report states nothing unconditional about existence, and presents nothing of the outside model as a
    result. "The first two-sided theorem for cubes" needs the qualifier of item 5. Two sentences for P13 are in §10.

## 1. Statements, quantifiers, W3

- **Overloaded symbols [J; wording].**
  - W is the shifted weight W(φ), the normaliser Σw_rw_s, the sum W(j,k,l) and the hypothesis W3; (CT_K) and
    Theorem L (i) use two of these on one line.
  - F is the flatness, the window function and F_c.
  - τ is CONDITIONAL's 10⁻¹⁷ in §1.4 and the carry fraction 6b^(5−3D) in Lemma R.
  - c\* is H1's constant and the kernel bound c\*(ξ) in Theorem D Step 2.
  - H is b^h and the frequency variable in (S4).
  - D clashes with CONDITIONAL's label set D.

  Rename before the text is cited.
- **S3.** It is "the special case of H1 with 𝒥 = S" only for n on A_b: H1 is stated for A_b alone, and S3 also allows
  intervals and other classes. Likewise W3(ν) ⇒ S3 holds on A_b, with λ = c = τ and S = T. Both are wording repairs.
- **Exploration identity [P, V].** I re-derived it. Each I with |I| < m follows its path to an exhausted leaf without
  reaching m r-choices. Each I with |I| ≥ m stops at the m-th r-choice, at the leaf λ with I ∩ P_λ = J_λ. The leaf
  families are disjoint and their union is everything.

  My code `q10-ref/td.py explore` tested 30 instances × m = 1…4 × {fixed, adaptive rule}: worst relative error
  6.2·10⁻¹⁴, and the exhausted leaves are exactly the sparse part (`td_small.out`).
- **Proposition W [P].** H1 enters `CONDITIONAL.md` only in step 3: the unprojected dense terms, and case B of the
  projected ones. In both places a leaf term g_λ is a W3 product:
  - flats r/2 at J_λ (|J_λ| = m), or J′ = J_λ ∖ y in case B;
  - s, with W ≤ b^(σ/4), at P_λ ∖ J_λ;
  - characters, with W ≤ 4 + ln b, on the y digits;
  - v_ψ, |v_ψ| ≤ 1, at the unexplored positions, which W3 leaves arbitrary.

  Case A only needs |c_θ| ≤ (2η_b)^(m/2), which holds since every y factor has mean ≤ 1. §17 (5) needs only modulus ≤ 1
  after the normalisation 2^(−|J_λ∩y|) [R: `CONDITIONAL.md` step 4, "uses only |f| ≤ 1"]. There are ≤ 2^(L−2g) leaves,
  against ≤ 2^L dense I. So W3 serves verbatim with K > 2.53. Whether `Q-ROUTES.md` Prop. K (K > 2.3322) also carries
  over to W3 is not claimed by the report and not checked by me.

## 2. Lemma R and Theorem D, line by line

**Lemma R [P, re-derived].**
- (a) Cube windows: ≤ 2b^(L−4D) windows, each holding ≤ b^(D+4) values of n. Square windows: ≤ b^(D+3) each. So
  |𝔅|/N₀ ≤ 4b^(5−3D)(1 + 1/b) ≤ 6b^(5−3D).
- (b) (n + sb^μ)^k ≡ n^k (mod b^μ).
- The chain gives (2/N₀)Σw_r|T′_r| ≤ (R−1)(2/S₀ + 2𝓛)^(1/2), using Σ_r w_r = (R−1)/2 and W = (R−1)(S₀−1)/2, and then
  (R) exactly.
- The pairing U(r,−s) = conj U(r,s), needed to write the s-sum symmetrically, holds.
- The conjugation pattern of the four corners (n → F, n+r → F̄, n+u → F̄, n+r+u → F) is right, and the twist cancels.
- The class statement: |J ∩ class| ≥ |J|/(2(b−1)) gives the factor 2(b − 1).

**Where the arbitrary factors go [P].**
- Cube factors below μ and square factors below μ cancel exactly in the u-step, by (b).
- Cube factors at ≥ ℓ₃ and square factors at ≥ ℓ₂ cancel in the r-step off 𝔅. This needs them unimodular, which R0
  supplies at no cost. The cost of 𝔅 is the term 24b^(5−3D).
- The square window [μ, ℓ₂) is **kept inside** as the weight w_(r,s)(n) = ∏_c G^(c). Theorem D is uniform in any |w| ≤ 1,
  so the weight costs nothing on the diagonal. In Theorem L's off-diagonal it costs its ℓ¹ mass
  ((4 + ln b)√b)^(4(5D+3)) = b^(10D+o(D)). This is the term behind the repair in §5.
- No Cauchy–Schwarz removes the square factors.

**The translate.** V is uniform mod b^(ℓ₃), common to the four corners, drawn for each fixed (r, s, n), independent of
all of them. Step 1's change of variables V′ = (V + n³) mod b^ℓ is legitimate for each n.

**Theorem D [P, re-derived step by step].**
- Step 1: the nested floors are right. a′₁ = 0 because z < b^(μ+ϖ). The upper digits move only through
  1[t ≥ H − (a′_c mod H)], so there are ≤ 4 intervals.
- Step 2: |1̂_I(ξ)| ≤ min(1, 1/(2H‖ξ/H‖)) uniformly, and Σ_ξ ≤ 2 + ln(H/2).
- Step 3: orthogonality in (a₂, a₃, a₄), then Parseval.
- Step 4: Cauchy–Schwarz against p, then Γ = H³Σp².

The constant 4(2 + ln H) is right. Corollary D (Â₁ = ∏φ̂(ξb^i/H) at real frequencies) is right.

**Tests [V].** `q10-ref/td.py chain` computes 𝓓 by brute force over V mod b^ℓ, straight from the definition, with the
optimal weight w = conj phase, so that |𝓓| = E_n|inner(n)|. It computes Γ exactly. Corner 1's block is e(d²/b); all
other digit functions of all four corners are free, chosen by coordinate ascent with 3 restarts and 2 sweeps.

Results, from `td_chain.out` (b = 3, 5, 2; 10 block positions):
- |𝓓|/bound ≤ 0.071 everywhere;
- |𝓓|/max|Â₁| ∈ [0.99, 1.34] off the bottom block;
- at b = 3, ϖ = 0: |𝓓| = 1.000000.

Steps 2 and 4 were not tested separately; they were checked by re-derivation only. They are a completion of
interval indicators and a Cauchy–Schwarz.

Step 3 equality (`td.py step3`, `td_small.out`): E_a|K_ξ|²/max|Â₁|² = 1.000000000000 for b = 3 and 5 at h = 1, and
0.50 at b = 3, h = 2. There |Â₁| is not constant: sup over real β gives 0.487 > 1/3.

## 3. Lemma I

- **Constants [P].**
  - Collision gives ‖ΔY‖, ‖ΔZ‖ < 2/H and ‖Δ(Y+Z+C)‖ < 2/H, hence ‖ΔC‖ < 6/H.
  - The Fejér minorant K_N ≥ 4(N+1)/π² on ‖x‖ ≤ 1/(2(N+1)).
  - ⌊H/12⌋ ≥ H/13 for H ≥ 156.
  - (W0): |W| ≤ 1/(2X‖6lrs/T‖) = T/(12X|lrs|) when 12|l||rs| < T.
  - (W1): `Q-CUBES.md` Lemma 4 with q₂ ≥ q_k/2.
  - Lemma G:
    - Gauss coefficients |c_m| ≤ √(2/q);
    - ≤ 4qρ + 1 pieces;
    - at most one near mode per piece; the i-th other mode at distance ≥ 3(i−1)/(8q), measured from the centre of the
      derivative range;
    - Kusmin–Landau;
    - the near mode bounded by 12 + 2.26|α₀|^(−1/2): Δ = 2(|α₀|/π)^(1/2) gives 2.257|α₀|^(−1/2) + 1, and Δ = 1/4 gives
      ≤ 11.2.
  - Squaring with (Σ₆x)² ≤ 6Σx² gives the six coefficients 1728, 61.3, 312, 110,592, 3922 and ≈ 19,975. The report
    writes 19,968 for the last one; this is immaterial.
  - The sums over (j, k, l) reproduce the orders stated. My count for the 1/(q|α₀|X²) term is HT·b^(1−D)/N, smaller than
    the report's.
- **Where the extra conditions enter [P].**
  - T > 12N_F|rs| enters only (W0). It follows from H²b^(2D) ≤ T, since 12N_F|rs| < Hb^(2D).
  - H⁴ ≤ Nb^(−γL) controls the j ≠ 0 terms 3925q|α₀| (→ b^(2D+3)H⁴/N) and the q³α₀² term (→ H⁵T/N² ≤ H⁴/N, using
    HT ≤ N).
  - In Theorem L's range all five conditions hold. I re-derived H²/T ≤ b^(−0.006L), HT/N ≤ b^(−0.001L+D+3),
    H⁴/N ≤ b^(−0.984L) and H²b^(2D) ≤ T.
- **Numerical check at H ≥ 156 [V: `q10-ref/li.c`, `li.out`].** This is not vacuous, unlike the report's tests at
  N_F + 1 ≤ 4. b = 13, H = 169, N_F = 13, two shift pairs, all 11 block positions; b = 3, H = 243, N_F = 19, all 13
  positions. Exact Γ, against Σ over (2N_F+1)³ exponential sums:
  - Γ/(Fejér bound) ≤ 0.065;
  - Γ/(33,004·Σ|W|²) ≤ 0.0072;
  - worst per-term ratios: (W0) 0.94, (W1) 0.031, (W2) 0.14.
- **The counterexample without (W0) [V, P].** `td.py bottom 3 1 4` gives |𝓓| = 1.000000000000 at b = 3 for all 8 shift
  pairs, with the same flat phase e(d²/3) at window digit 0 of all corners, all else 1, and w = 1. At b = 5 the same
  configuration gives 0.06 to 0.15.

  The mechanism, proved here: a₃ = E₃/b^μ = 3sn² + 3s²b^μn + s³b^(2μ) ≡ 0 (mod 3) when b = 3 and μ ≥ 1, so corner 3 reads the same
  block digit as corner 1. E₄ − E₂ − E₃ ≡ 0 (mod 3b^μ) gives a₄ ≡ a₂, so corner 4 reads corner 2's. Then
  A₁Ā₃·Ā₂A₄ = |A₁|²|A₂|² = 1. So both the Z-increment and the defect C degenerate, not only C (T = 3 divides 3s and 6rs).
  The report's account ("T | 6rs") is true but incomplete; the conclusion stands.

## 4. Proposition S and attempts to refute (CT_K)

**Proposition S [P].**
- Pigeonhole: at most 246 blocks of length ⌊L/250⌋ cover [1.01L, 1.99L), and the last ends below 1.995L. One block holds
  ≥ c\*L/246 flats.
- η_b^(c\*L/246) ≤ e^(−5Kb) once ln(1/η_b) ≥ 6150K/c\* (L ≈ b/5).
- Then Theorem D with Lemma I (H ≥ 156 since h ≥ 1 and b ≥ 156) and Lemma R give |E| ≤ 2.3e^(−Kb)b^(−2.5) per interval,
  and ≤ e^(−Kb) per class.
- H1 as `CONDITIONAL.md` §2 states it (c\* = 5·10⁻¹⁸, η_b = (log b)^(−1/4), cube positions L + i with .01L ≤ i < .99L, all
  other factors arbitrary, average over A_b) is covered. A_b is a union of classes in I_b.

**Is (CT_K) false? Attempts [V: `q10-ref/ct.c`, batches `batch1.sh`, `batch2.sh`; outputs `b1.out`, `adv.out`].**

`ct` computes Δ := W⁻¹Σw_rw_s(𝓑 − 𝓓) exactly at D = 1:
- the same window functions at the four corners;
- the square weight included;
- 𝓓 by a digit/carry transfer matrix over the translate.

The transfer matrix agrees with brute force over V mod b^(ℓ₃) to 1.4·10⁻¹⁴ (`check.out`, b = 2, 3, μ = 0, 1).

| family (cube window unless said) | b = 3, L = 5 → 9 | b = 5, L = 4 → 6 | b = 7, L = 4 → 5 |
|---|---|---|---|
| all factors 1 | 0 exactly | ≤ 2·10⁻¹⁸ | 0 |
| digit characters e(θ_i d) | 0.080 → 0.0028 | 0.0075 → 0.0009 | 0.0059 → 0.0009 |
| quadratic phases e(c_i d²/b) (flat) | 0.044 → 0.0037 | 0.019 → 0.0019 | 0.0068 → 0.0015 |
| random unimodular | 0.034 → 0.0042 | 0.018 → 0.0027 | 0.0054 → 0.0028 |
| random unimodular, cube + square | 0.032 → 0.0053 | 0.023 → 0.0017 | 0.0076 → 0.0016 |
| half-set indicators | ≤ 1.2·10⁻⁸ (𝓑 = 0) | ≤ 2·10⁻⁸ | ≤ 1.5·10⁻⁸ |
| two random positions | 0.118 → 0.0053 | 0.018 → 0.0030 | 0.0076 → 0.0054 |
| **adversary** (coordinate ascent on \|Δ\|, all cube and square values) | **0.368, 0.194, 0.103, 0.058** (L = 5…8) | **0.200, 0.057** (L = 4, 5) | **0.065** (L = 4) |

Each entry is the worst |Δ| over 3 seeds (adversary: 1–2 restarts, 2–3 sweeps), first and last L.

**Reading [J].** No refutation.
- Structured and random families give |Δ| decaying roughly like N₀^(−1/2), the size of sampling noise.
- The adversary's best |Δ| halves with each added digit at b = 3, about N₀^(−0.55). At b = 5 it goes from 0.200 to
  0.057, about N₀^(−0.78). It is a local search, so these values are lower bounds for the true maxima.
- In every case |avg 𝓓| is tiny and |Δ| ≈ |avg 𝓑|: the box simply has too few points at these sizes.
- Indicators give 𝓑 = 0 exactly (the 4-corner event has probability below 1/N₀), and Δ = −𝓓 of size 10⁻⁸. In the real
  regime this cannot happen for half-sets (2^(−4L) ≫ b^(−L) once b > 16) and is harmless for single-digit prescriptions:
  both sides ≤ b^(−L) ≪ e^(−4Kb).

These are toy sizes (L ≫ b/5, D = 1), and (CT_K) is an asymptotic statement at precision e^(−4Kb)b^(−10) =
b^(−20KL/ln b − 10). Every nonzero |Δ| at small b "violates" that number trivially. Small-b data cannot refute or
support the statement, only show the absence of a structural (non-decaying) discrepancy in the families tried.

**The product structure is essential [J, with a sketch I believe is complete but did not write out in full].** Let V₀ be
the set of window values ⌊m³/b^μ⌋ mod M₃, m ∈ J, so |V₀| ≤ b^L = M₃b^(−5D−3). Let g = 1 on V₀ and independent random
signs elsewhere (`Q-DEGREE-LOWERING.md` Lemma 5, with the same g at all four corners and ψ ≡ 1).
- 𝓑_(r,s) = |J(r,s)|/N₀ exactly.
- E_signs|𝓓_(r,s)|² is O(b^(−5D)). The product over the four translated points has zero sign-expectation unless every
  point off V₀ is paired, and pairing needs v ∈ V₀ − e_c or a coincidence of the e_c.

So some sign choice has |avg(𝓑 − 𝓓)| ≥ 1 − O(b^(−5D/2)) − O(b^(−2)). The analogue of (CT_K) for arbitrary bounded window
functions is therefore false. Any proof of (CT_K) must use the digit-product form of F, which (61) alone does not say.

## 5. Theorem L, line by line, and what it covers

**The proof [P, re-derived].**
- R0, Lemma R and the class step.
- The diagonal via Corollary D and Lemma I in the window range (§3).
- (S1): the Fejér tail is ≤ 1/((A+1)η) = b^(−2D).
- (S2) Lemma C: I re-derived the valuation count, 6E₀p^(−v) + 3p^(2v) per v, total ≤ 12E₀ + 5p^(2K/3); squares
  similarly.
- (S3): 456b^(−2D) plus terms b^(−μ/3), b^(−μ/2). For 𝓓 the translate is uniform on the b^(ℓ₃)-grid, so the edge fraction
  is 2b^(−2D) + 2b^(−μ).
- (S4): f̂(H) = F̂(H mod M₃)(1 − e(−H/M₃))/(2πiH/M₃). The common-translate average keeps exactly the tuples with
  Σε_cH_c ≡ 0 (mod b^(ℓ₃)), and since |a| ≤ 4A < b^(ℓ₃) this means a = 0. Each remaining term is a cubic sum with
  leading coefficient a/b^(ℓ₃) and q ∈ [b^(L−5D−3)/4, b^(2L+4D)].
- The final exponent is (1/4 − 4ε)L + 10D (square mass) − L/4 + εL/2 + 5D/4 + o(L) = −3.5εL + 11.25D + o(L).

**Repair.**
- The statement allows any D ≤ L/10⁴. Then 11.25D can reach 0.0011L, and the bound fails for ε < 3.2·10⁻⁴. The
  "O(D) = o(L)" of §1.1 is not part of the statement.
- Repair: state Theorem L with D := ⌈(4K+1)b/ln b⌉. This is the smallest allowed D, hence the smallest window, so
  hypothesis (i) is weakest there. The O(D) terms are then o(L). Alternatively keep any D ≤ εL/100.

**Theorem L as it stands after repair [P].** Fix K > 0 and ε ∈ (0, 1/16). There is b₀(K, ε) such that the following holds
for every prime power b ≥ b₀, with L = ⌈b/5⌉, D = ⌈(4K+1)b/ln b⌉, μ = L − D − 3, ℓ₃ = 2L + 4D, and n uniform on an
interval J ⊂ [b^(L−1), b^L) with |J| ≥ b^(L−1)/2 or on a class mod b − 1 inside it. Suppose:
- ∏_(μ≤j<ℓ₃) W(φ_j) ≤ b^((1/16−ε)L);
- some block B ⊂ [1.01L, 1.995L) of ≤ L/250 cube positions has ∏_B F(φ_j) ≤ e^(−5Kb).

Then |E ∏_j φ_j(d_j(n³)) ∏_j ψ_j(d_j(n²))| ≤ e^(−Kb), for any factors of modulus ≤ 1 at all square positions and at all
cube positions outside [μ, ℓ₃).

**What it allows, for the factors of the existence proof [P, arithmetic; J where marked].**

In `CONDITIONAL.md` steps 3 and 4, a dense term has these window factors:
- r/2 at I, flat, with W up to (4 + ln b)√b/2;
- s at the other middle positions, with W ≤ b^(σ/4);
- v_ψ = 1_D e(ψ) at the two g-ends: 0.02L positions, heavy for general ψ (even for linear ψ, W ≳ 0.8b^(1/4), from
  Σ_(h≠0)|1̂_D(h/b)| ≥ Σ|1̂_D|²/max, because D ∈ 𝒟 is Fourier-flat);
- inclusion–exclusion indicators 1_S at the exterior window positions [L − D − 3, L) ∪ [2L, 2L + 4D): heavy, O(D) of
  them.

So (i) holds iff |I| ≤ (1/8 − 3ε)L − 0.02L − O(D) ≈ (0.105 − 3ε)L. This holds for every ψ ∈ T^D and every D: the bound
is needed pointwise in ψ, and in the worst case it does not depend on ψ.

(ii) needs ≥ 20Kb/ln ln b flats in one block. Pigeonhole gives ≥ τL/246 ≈ 8·10⁻²¹b, which suffices once
ln ln b ≥ 2.5·10²¹K. This is astronomical, but of the same kind as `CONDITIONAL.md` §5.

Hence Theorem L bounds:
- in the I-expansion, every dense f_I with τL ≤ |I| ≲ 0.105L, a fraction ≈ 2^(−(1−H₂(0.107))·0.98L) of the dense terms;
- in the exploration form, every leaf with ≲ (0.105 − τ − 3ε)L unexplored positions. The report's §8 bound
  (1/8 − 4ε − τ)L omits the 0.02L ends and the O(D) exterior: a wording repair.

`Q-CUBES.md` C1/C2 cover **none** of these terms, since they need trivial factors on the gaps and every term carries 1_S at
all exterior positions. So Theorem L does cover terms the earlier results do not. But the chain needs every term, and the
terms with |I| ≈ L/2 (the bulk) and the short-window leaves are untouched. The open hypothesis shrinks only to "H1 (or W3)
for those terms" [J: a real but small step].

**"Two-sided."** `Q-ROUTES.md` §0 has no definition. In `OPEN.md` P13 the squares result EX.12 is "a first two-sided
case" with arbitrary factors at all other positions. Theorem L is two-sided only outside the window. Recommended wording:
"the first theorem for cubes with arbitrary factors on both sides of the middle window (at most about L/8 heavy factors
inside it)".

## 6. (CT_K) ⇐ (SB_dig)

- **(67) [P].** E[f | b ∣ V] = E[fΣ_(a mod b)e(aV/b)]. A_ℓ = 𝓑 because V mod b⁰ = 0, and A₀ = 𝓓.
- **(72), (74) [P].**
  - Orthogonality of the torus monomials.
  - P^m has ≤ ∏_j C(H_j+m−1, m) monomials. Cauchy–Schwarz on the coefficients and Parseval give
    sup_(|z|≤1)|P| ≤ N_m^(1/2m)Z_m^(1/2m).
  - |T_(k,a)| ≤ c₀ sup|P| holds because the conjugated corners become independent torus coordinates.
- **Deletion lemma [P].**
  - The graphs with no isolated vertex on U split into connected blocks of size ≥ 2.
  - On each block |Σ_(conn. spanning)(−1)^|E|| = T(1,0) ≤ T(1,1) = #spanning trees.
  - Summing gives the spanning forests without singletons, at most (v+1)^(v−1) of them, each with ≥ v/2 edges.
  - The leaf-removal bound p\*^|E| uses i.i.d. rows.
  - Hölder on the isolated rows (fixed z, absolute values on U); C(2m,v)(v+1)^(v−1) ≤ e(2em)^v.
  - The second form: x ≤ 1/4 gives ≤ 0.2265Z, else Z^(1/2m) < 8em√p\*. The constant 8e is right.
- **(79) [P, with a repair].**
  - The count 2^(1/δ+1) of block collections needs blocks of length in [δL, 2δL], as in §6 of the report, not only
    ≤ 2δL. With blocks of any length the count is ≤ 2^(L+5D+3), which still suffices asymptotically.
  - The mean b^(−g) and Lemma 1 (iv) for q_h ∣ b^μ are right.
  - Lemma 3 at q_h > b^μ gives b^(−(L−D−3)/4+o(L)).
- **Proposition SB [P].** N_m^(1/2m) ≤ exp((d/2C)ln(e(C+2))) ≤ e^(0.44b) at C = 3, d ≤ 1.01b. b^(−ηD) ≤ e^(−(4K+2)b).
  Summing ≤ b³ terms gives the claim.
- **Well posed?** Yes, after adding "for every interval J ⊂ [b^(L−1), b^L) with |J| ≥ b^(L−1)/2". The row law depends
  on J, and (CT_K) is quantified over J.
- **Weaker or restatement? [P for the logic, J for the rest].**
  - (SB_dig) implies (CT_K), so it is at least as strong as a hypothesis.
  - It is not a restatement: it bounds each T_(k,a) separately, at the 2m-th moment, on a deleted balanced event.
  - The balanced event alone has probability ≈ C^(−0.4b²), while the target is e^(−2m(4K+2)b) ≈ e^(−84b²) at C = 3,
    K = 3. So (SB_dig) asks for cancellation of relative size e^(−Θ(b²)) inside the balanced event.
- **Observation [P].** For μ ≤ k < ℓ₃, corner 1's digit at position k of (n³ + b^kV) is (d_k(n³) + V mod b) mod b, with no
  carry in. Balance at that coordinate gives Σ_(i≤m)w_i = Σ_(i>m)w_i as integers. Hence on 𝓔,
  e((a/b)Σε_iV_i) = e(−(a/b)Σε_id_k(n_i³)). So (SB_dig) is a statement about the digit at position k of the base points'
  cubes over balanced, separated tuples: V plays no role there.

## 7. (61)

[P] Averaging over translations is an orthogonal projection; ‖ν‖₂² ≥ 1/X, ‖ν̄‖₂² ≤ 1/M₃, Parseval with the unnormalised
transform; the averaged law sits on ≤ Nb^(2D) points. The claim proved is: sup over unit-ℓ² tensors G of
|Σ G ρ̂| ≥ b^(3L/2+10D+6)/√2 (pointwise) and ≥ b^(3L/2+9D+6)/2 (averaged). So no bound |𝓑 − 𝓓| ≤ C‖G‖₂ with C < that
exists. Excluded: arguments that use only ‖G‖₂ ≤ 1 (dual large sieve, Cauchy–Schwarz in frequencies without structure).
Consistency: Theorem L uses Σ|G| ≤ ∏W (ℓ¹), not excluded; Proposition S makes no claim about how (CT) is proved. §4's
remark (failure for non-product F) is strictly stronger than (61) as an exclusion.

## 8. Rudin–Shapiro

- **Proposition RS [P].** The arguments:
  - pairs (j, j+1) with j + 1 ≤ μ cancel when u ≡ 0 (mod 2^(μ+1));
  - the corner word lives on [μ, ℓ₃];
  - the junction expansion (−1)^(xy) = Σ_c 1[x = c](−1)^(cy) gives different block products at different corners;
  - Σ_t A(t)z^t is P_(h−1)(±z) or (±z)^(2^(h−1))Q_(h−1)(±z), because (−1)^(t₀)z^t = (−z)^t, and |P|² + |Q|² = 2^(k+1)
    gives sup|Â| ≤ 2^(−h/2);
  - Lemma I at b = 2 (the Gauss bound holds for q = 2^k) with T ≈ 2^(L/2) and H ≤ 2^(2δL);
  - finitely many products; Lemma R; a dyadic decomposition.

  Lemma R's carry count is written for b ≥ 3; at b = 2 the constants change by absolute factors, as the report says.
- **Literature [S].** `Q-LITERATURE.md` lines 181–184: searched, not found; a survey (arXiv:2105.03086, snippet only)
  lists Rudin–Shapiro along degree ≥ 3 as open. Rudin–Shapiro along squares is from Mauduit–Rivat 2018 and Müllner 2018
  [R: the record's table, lines 42, 45]. I did not consult papers.
- **[J], labelled as such in the report:** whether (CT_K) is easier or harder than the base-2 statement.

## 9. The corrections

1. **(46) of the lead: the report's correction is wrong [P].**
   - The lead (answer 2, lines 133–157) counts the modes that are stationary or within 1/q_k of stationary over the
     whole n-range: b^(O(D))(1 + |j|q_k/T) of them. It applies the second-derivative bound to those and Kusmin–Landau to
     the rest over the whole range.
   - A mode whose derivative range stays at distance ≥ 1/q from ℤ satisfies Kusmin–Landau's hypothesis on the whole
     range. The f′ ranges of the modes are 1/q-spaced translates, so the i-th has distance ≥ i/q, and the sum is
     ≤ √(2/q)·(4q/π)(1 + ln q)/X ≪ √q·log/X. This is the lead's √q_k/N up to b^(O(D)).
   - So no factor (1 + qρ) is missing. The report's Lemma G (pieces, one near mode per piece) is valid but weaker. The
     report's proved claims are unaffected: Lemma G is used only in the interior, where the extra term is negligible.
   - Withdraw §9 item 1's first bullet. Keep the H³T/N² remark: not checked by me.
2. **Lemma I's extra conditions [P]:** right (§3). That they are implied by (42) inside the lead's range is a statement
   about the lead; not checked.
3. **|𝒫| ≤ b^(111D):** not checked; used nowhere.
4. **Lemma C versus the lead's b^(−2D/p):** Lemma C is proved (§5). The comparison with the lead was not checked.
5. **`Q-CUBES.md` route 1.**
   - The old sentences (lines 238–242): "the flatness the hypothesis provides is destroyed at the first Cauchy–Schwarz,
     and from the second step on the configuration is U³ or higher, where quadratic digit phases cancel identically …
     Stops at: no step of this route uses or preserves Fourier flatness of a single digit. [J]"
   - **The withdrawal is right [P].** Theorem D bounds 𝓓 after both steps by the flatness of one undifferenced block.
     At block resolution the box is not linear (the defect moves), so quadratic phases do not cancel identically, except
     at degenerate blocks such as b = 3, ϖ = 0 (§3).
   - The replacement "It remains right for the full box 𝓑" is imprecise. For 𝓑, flatness is used through 𝓓 whenever
     (CT) holds. What is true is that 𝓑 − 𝓓 is flatness-free, and that no flatness bound on 𝓑 can hold for window
     functions that are not digit products (`Q-DEGREE-LOWERING.md` Lemma 5).
   - Suggested: "That judgement was wrong: after both steps the common-translate part is controlled by the flatness of
     one block (Theorem D). The remainder 𝓑 − 𝓓 does not involve flatness, and is open."
6. **`Q-DEGREE-LOWERING.md` verdict 2.**
   - The old sentence (line 23): "[J] Degree lowering has nothing to lower except box → mean, and that step is no easier
     than Lemma Q itself."
   - The new "Its stopping point is passed for 𝓓. It is not passed for 𝓑 − 𝓓" is misleading. The stopping point is the
     step from the box, which is exactly (CT), and it is not passed at all. What is new: the step after it (common
     translate → flatness bound) is proved (Theorem D), and nothing else is needed (Proposition S). 𝓓 is also not the
     "mean" of that sentence but an intermediate between box and mean.
   - Suggested: "Its stopping point stands, and is now identified exactly: it is (CT_K). Everything after it is proved
     (Theorem D, Lemma I), and (CT_K) suffices for H1 (Proposition S); 'no easier than Lemma Q' remains a judgement."
7. **[L] items.** None of Lemma R, Theorem D, Lemma I, Theorem L, Propositions S, W, SB or RS, (61) or the deletion lemma
   depends on an [L] item. Only §5.4's pruning statement ("(41) holds if Proposition 2's diagonal holds") does, and it is
   labelled.

## 10. Wording and the public record

The report claims nothing unconditional about existence (§8 "What does not follow"). It presents the lead as leads,
re-proved or labelled. Two changes before publication:
- qualify "first two-sided theorem" (§5);
- replace "passed for 𝓓" (§9 item 6).

**Two sentences for P13 of `PUBLIC/OPEN.md`.**

> *Checked once (EX.Q10, written and refereed):* after two van der Corput steps the average of the cube box over a
> common translate is bounded by the Fourier sup of one block of one corner, with every other factor arbitrary, so H1
> follows from a comparison (CT) between the box and its common translate that involves no flatness; (CT) is open, and
> it is false for window functions that are not digit products. Proved on the way: products with at most about L/8
> heavy factors in the cube window [L − O(b/log b), 2L + O(b/log b)) and one block of flat factors have average at most
> e^(−Kb), with arbitrary factors at all square positions and all other cube positions; this covers some terms of the
> conditional existence theorem but not most of them, so nothing unconditional about existence follows.

## 11. Files, rules, state

- **Scripts (ivory copies in `EX/q10-ref/`; M4 copies and binaries in `~/claude/exq-q10ref/`):**
  - `ct.c`: (CT_K) families and adversary; brute-force check mode 9.
  - `li.c`: Lemma I at H ≥ 156.
  - `td.py`: exploration identity, Theorem D chain by brute force, Step 3 equality, bottom block.
  - `batch1.sh`, `batch2.sh`.
- **Outputs:** `check.out`, `b1.out`, `li.out`, `td_chain.out`, `adv.out` (copied from the M4), and `td_small.out`
  (ivory).
- **ivory:** only `td.py explore/bottom/step3`, under the IVORY-RULES wrapper, load 0.29 before, a few seconds. Nothing
  under /tmp or /dev/shm.
- **M4:** busy count read before each start (2, 1, 2). Two sequential batches (PIDs 3359, 4512), each one process at a
  time under nice 19 and timeout; compiles under nice 19. No sleep, no waiting loop.
- **Rules:** no subagents, nothing pushed or sent, no model name in any file. The report under review and `EX/q10/` are
  unchanged.
- **State at 18:18 UTC (`date -u`):**
  - Both batches finished; `b2.done` reads 18:18 UTC.
  - `ps -o pid,ni,etimes,cmd -u $USER` on ivory lists only other sessions' processes.
  - On the M4, no process of `exq-q10ref` runs.
- **Not checked:**
  - the report's §5.4 (low-conductor model, Proposition 2, pruning);
  - the H³T/N² remark on the lead's (50);
  - the papers behind the literature statements;
  - Theorem D's Steps 2 and 4 numerically;
  - whether `Q-ROUTES.md` Prop. K's K > 2.3322 transfers to W3.
