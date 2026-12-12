# CHECK of BLUEPRINT-T (independent paper check, line T)

Checker: one reader, alone, 2026-12-12 02:54–03:20 UTC (`date -u`). Read: BLUEPRINT-T §0–§2 in full, §3–§6 and
the appendices for how the lemmas are used; PROOF §0.2–§0.4, §1 (Lemmas 1.1–1.5, §1.1), §4–§5, §7.2–§7.3
(Lemma 7.4, Prop. 7.5), §9.3–§9.4, §10. Lean read only where the blueprint relies on a claim about it:
`DigitSumCore/Compare.lean` (`CoreHyp`, `Ebig`, `level_mass`, `G_pow_le`, the uses of `hsmall`/`hTmono`/`hT`),
`DigitSumExact/Edge.lean` (`epsB_le`), `DigitSumExact/TheoremB.lean` (`main_lower`, `M_ge_sq`). Scripts and
outputs: `PUSH24/T/check2/`. The blueprint was not edited.

## Verdict per lever

| lever | verdict |
|---|---|
| **S1** (κ = 1 − 1/k, Theorem T, §1.2, §2.1–§2.2) | **sound** |
| **S2** (Lemma V′ §1.3, Theorem A′₂ §1.4, the step §1.5) | **sound** |
| **S3** (dyadic arcs §1.6, parameters §2.3) | **sound** (as mathematics; the Lean plan's duplication is a cost, not a flaw) |

No ERROR found. One SLIP that matters if anyone copies the tables into a statement (the thresholds are rounded to
nearest, not up), and minor slips. The "floor of the method" (§1.8) is a heuristic, not a theorem; its numbers
are right as stated.

## Findings by severity

### ERROR
None.

### GAP
None that blocks formalisation. Two places where the written justification is thinner than the claim, with the
missing argument supplied:

- **G1 (§1.5, "Steps 1, 2 are word for word").** True, but the reader must also see that Step 1 applies
  Theorem A′ at degree d − 1 (not the written Theorem A) and needs f′_{d−1} ≥ d − 1 there. This holds:
  f′_2 = 4 ≥ 2 and f′_d ≥ d for all d ≥ 2 (`lowExpo_props`, proved from the recursion alone, not circular, as in
  PROOF Lemma 1.5). Recomputed d = 2…7 [c1].
- **G2 (§2.3, G^c₀ ≤ b^(a′+κ₀+1) in stage 3).** §2.2 derives it from G^g ≤ b with g = 2e + f ≥ 3. In stage 3
  only G^(e+f) ≤ b is available (from (K″_k)); the same argument works because e + f ≥ 3 (it is 6, 24, 92).
  Say so in §2.3; `low_coreHypD` needs it. Likewise b > 1024 in stage 3 uses e + f ≥ 5, not 2e + f ≥ 5.

### SLIP
- **S1 (§0 table, §2.1 table): thresholds rounded to nearest, not up.** Recomputed (60-digit Newton) roots:
  19 of the 36 entries are *below* the exact root, e.g. S2 k = 4, d = 2: table 40.48, root 40.480556; S1 k = 4:
  54.18 / 54.180720, 362.03 / 362.033850, 2243.20 / 2243.203032; S3 k = 4: 27.63 / 27.633813, 824.23 /
  824.233541. PROOF rounds up so that "b ≥ e^x" is sufficient; the blueprint does not. Harmless for the Lean
  statements (they carry (K_k) itself), and the proposed headline `b ≥ 2^59, 2^363, 2^1845` (O2) is above the
  exact roots 2^58.40, 2^362.47, 2^1844.72. **Fix: round every entry up** (S2 k = 4: 40.49, 251.25, 1278.67;
  S3 k = 4: 27.64, 163.96, 824.24; S1 k = 4: 54.19, 362.04, 2243.21).
- **S2 (§1.1).** "envelope mass ≤ 2G^(p+s)": PROOF Lemma 4.1 states 4 (and remarks 2 holds); the Lean core
  (`level_mass`, `hsmall`, `Ebig`) uses 2. Consistent with the Lean; say "(the core's constant 2)".
- **S3 (§1.6 vs §2.1).** §1.6 assumes 5·2^(a+c+4) ≤ b, §2.1 states 5·2^(2a+c+4) ≤ b. The stronger one is
  stated and also covers hp/hs (2^(2a+1), 2^(c+3) ≤ b); harmless, but use one form.
- **S4 (§1.8).** "ln b > 7.8, 14.5, 22.3": with the stated constant +2 the roots are 7.74, 14.52, 22.27 [c1];
  my computation of Σ_cells max|φ₁(t − c)| gives (2/π) ln b + 1.703 (centre on a cell edge) and + 1.962
  (centre mid-cell, the sup) for b = 2^8…2^14, so "+2" is right. The claim that no inverse theorem can give
  g_eff < 2d is a heuristic count of the major arcs, not a proof; it bounds *this method*, and nothing is built on
  it. Keep it labelled as such.

## Lever by lever

### S2a. Lemma V′ (§1.3): correct, every step
- Dirichlet with Q₁ = ⌊8/η⌋ and reduction to lowest terms: q ≤ 8/η, |ν| < η/8, gcd(z, q) = 1. Correct.
- qε ≤ (8/η)(η/16) = 1/2; m_h := q n_h − hz satisfies |hν − m_h| ≤ qε (from qhβ = hz + hν). Correct; ε ≤ 1/16
  makes n_h unique.
- m_h = 0: q | h by coprimality, h ≤ qε/ν: ≤ ε/ν values. m_h = m ≥ 1: ≤ Hν + 1/2 values of m, each class an
  AP of difference q in an interval of length 2qε/ν: ≤ 2ε/ν + 1. Correct.
- Total 2ε/ν + 2εH + Hν + 1/2 (algebra checked) < 2ε/ν + ηH/2, using 2εH ≤ ηH/8, Hν < ηH/8, 1/2 ≤ ηH/4 (this
  is exactly where **ηH ≥ 2** is used). ε = 0: the inequality forces ν = 0. Correct.
- Where applied (§1.5 Step 3): H = M − 1, ηH ≥ ηM/2 ≥ 2 ⟸ M ≥ 4/η = X₁′; ε ≤ η/16 ⟸ M^(d−1) ≥ X₂^(d−1);
  #good ≥ ηM ≥ ηH from Step 2; good h ⊆ [1, M − 1]. All hypotheses available.
- **Experiment [c2]:** exact Fractions, β = z/q + ν/q (q ≤ 24, all coprime z, 9 offsets ν incl. 0 and
  ~1/(qH²)) and 600 random rationals, H ∈ {8 … 400}; for every distinct value of ‖hβ‖ taken as the *tightest*
  ε, η set to the largest admissible value #good/H (the hardest instance: smallest q-range and smallest bound)
  and to 2/H. 76,901 admissible instances, **0 failures**, worst min_{q≤8/η}‖qβ‖ / (4ε/(ηH)) = 0.2500
  (β = 1/192, H = 8, ε = 1/96, η = 1/4). Command: `nice -n 19 timeout 300 python3 -I c2_vprime.py`.

### S2b. Theorem A′₂ (§1.4): correct, every step
- Small M (M < 2⁸δ⁻³): M² < 2¹⁶δ⁻⁶ and a + c = 16, e + f = 6: Dirichlet with N = ⌊8δ⁻²⌋ gives the claim.
- (1): Δ_hP is linear with slope 2γ₂h = βh; |S_h| ≤ min(M − h, 1/(2‖βh‖)). Correct.
- Dirichlet N = 4M + reduction: |ξ| ≤ 1/(q(4M + 1)), |hξ| < 1/(4q) for h ≤ M − 1. Correct.
- (i): ‖hβ‖ ≥ min(ρ, q − ρ)/q − 1/(4q) ≥ (3/4)min/q; ≤ M/q + 1 per class; ρ ↦ class bijective (z invertible);
  Σ_ρ 1/min(ρ, q − ρ) ≤ 2H_⌊q/2⌋ (q odd: equality; q even: 2H_{q/2−1} + 2/q ≤ 2H_{q/2}); H_n ≤ 1 + ln n with
  1 ≤ ⌊q/2⌋ ≤ 2M; (4/3)(M + q) ≤ (20/3)M. Correct.
- (ii) Claim R: 2 + (80/3)(1 + ln 512 + 3 ln u + ln t) ≤ 195.02 + 80(u − 1) + 26.67(t − 1) ≤ 195.03ut ≤ 256ut for
  u, t ≥ 1. Correct.
- (iii): J ≥ 1 is forced (else the right side is 0); q ≤ 4δ⁻² from w_h ≤ M; qj|ξ| < 1/4 so ‖hβ‖ = qj|ξ|;
  min(x, y) ≤ √(xy), Σ j^(−1/2) ≤ 2√J ≤ 2√(M/q) give 2√2·M/(q√|ξ|) and q²|ξ| ≤ 32δ⁻⁴M⁻². Correct.
- (iv): Q = 2q ≤ 8δ⁻², ‖Qγ₂‖ ≤ q|ξ| ≤ 2⁵δ⁻⁴M⁻² (main case; 13 is forced by the small case), joint 2⁶. Correct.
- **Experiments [c3, c4]:** phases reduced exactly in integers; δ := |S|/M·(1 − 10⁻¹²). Tested in the main
  case, for *every* coprime (z, q) with q ≤ 4M and |qβ − z| ≤ 1/(4M + 1) (whatever Dirichlet returns): T2 the
  conclusion with the main-case constant 2⁵ and the joint bound 2⁶; T3 q ≤ 4δ⁻² and q²|ξ| ≤ 32δ⁻⁴M⁻²; T4 the
  intermediate inequality δ²M²/2 ≤ 2Σ_{q|h}w_h; T5 the off-class bound (i). c4 (targeted, M = 2048, 6000,
  γ₂ = u/v + t/(4M²), v ≤ 6, 12 values of t through the transition, γ₁ on a grid): 4,620 sums, **230 in the main
  case, 0 failures**; worst ratios T2 0.01, T3 0.2502 (q ≤ 4δ⁻²) and 0.01, T4 0.2505, T5 0.108. c3 (general,
  M = 60…2500, plus random coefficients): 1,597 sums, 14 main-case, 119 non-trivial for T1 (the rest have
  2¹³δ⁻⁴M⁻² ≥ 1/2, where InvTop is vacuous), 0 failures. Commands: `nice -n 19 timeout 300 python3 -I
  c3_quadratic.py`, `... c4_quadratic_main.py`.

### S2c. The step d − 1 → d (§1.5) and the table: correct
- Recomputed from the proof text (not only from the recursion): Q = d·q₀·q₁ ≤ 2^(2a+6e+5+⌈log₂d⌉)δ^(−(4e+2));
  ‖q₁β‖ ≤ 8ε/(ηM) = 2^(a+3e+3f+c+5)δ^(−(2f+2e+2))M^(−d); X₁′ = 2^(a+3e+4)δ^(−(2e+2)) ≥ 16δ⁻² (so δ²M ≥ 4,
  M − 1 ≥ M/2); small M: second and third entries of the maxima. All inequalities hold for d = 3…7 [c1].
- Table recomputed exactly: (3, 2, 13, 4), (25, 10, 39, 14), (117, 42, 141, 50), (494, 170, 741, 260),
  (2016, 682, 4032, 1370); g′ = 8, 34, 134, 600, 2734; g″ = 6, 24, 92, 430, 2052; 2a′ + c′ + 4 = 23, 93, 379. The
  written table (6, 2, 16, 6) … (2064, 682, 10338, 3422) is reproduced by the written recursion. Binding
  entries: f′ first entry at d = 3, 4, second from d = 5; c′ first at d = 3, 4, second from d = 5.
- No old exponent is used silently: Step 1 calls A′_{d−1}; `hb2`, D, K₁, K₂ are formed with the exponents of
  the table being used; Dirichlet's N = ⌊2^(a′_d)δ^(−e′_d)⌋ in the small case is covered by the new second and
  third entries.
- Not testable by computation: for d = 3 every M < 2^21.3 is in the small case (M³ ≤ 2^(a′+c′)δ^(−(e′+f′)) =
  2⁶⁴δ⁻²⁴), where the conclusion is Dirichlet's; the main case needs M ≥ 2²⁰δ⁻⁷. So d ≥ 3 rests on the paper
  proof plus V′ (tested) plus the exponent arithmetic (checked exactly).

### S1. κ = 1 − 1/k and Theorem T (§1.2, §2.1, §2.2): correct
Every use of κ = 1/3 in PROOF re-derived or made unnecessary:
- Prop. 7.5 small sums (T^(1/3), 13.62, 2m₀/3): replaced by b^n ≤ T^g ⇒ G^n < X^(k−1) for T = X^k (correct: the
  bound p_T + s_T < c₀ + g·log_b T is PROOF item 3 with strict ceilings, and (G^(kg))^n ≤ b^((k−1)n)), shells
  T_j = (b^m 2^j)^k (StrictMono, unbounded: every h with Z(h) ≠ 0 is in a shell), term 2^k·b·G^c₀/(b^m 2^j),
  E_small = 2^(k+1)bG^c₀/b^m. Correct.
- E_small ≤ b^(−(2A+1)): G^c₀ ≤ b^(a′+κ₀+1) (c₀ ≤ g(a′ + κ₀ + 1), G^g ≤ b), 2^(k+1) ≤ b^k₂ (L·k₂ ≥ k + 2).
  Correct.
- E_big (PROOF used b^((p₀+s₀)/(3g))): p₀ + s₀ ≤ gkm + c₀ − 1 and (G^(kg))^m ≤ b^((k−1)m); brackets (i) via
  2πN′ ≤ 8b^A, D ≥ K₂ + A + Y + 1; (ii) (24/25)^17 = 0.4996 ≤ 1/2 with N′ ≥ 17(K₁ + 2)Y(L + 1), b < 2^(L+1);
  (iii) N′ ≥ K₁ + 2 + Y. E_big ≤ b^(−(2A+2)). Correct.
- m₀, τ₁, Y, c_ρ, item 6 (log_b 2π), item 7: replaced by the integer m, Y, W. Correct.
- Consequences of ln b > 151 (b ≥ 128, 12 ≤ b^(1/2), 13.62 ≤ b^(1/15), b² − 1 ≥ 10¹³¹): the first follows from
  b > 1024; the others are no longer used. I checked the Lean `epsB_le`: it uses HypB only for b ≥ 2^151 ⇒
  b ≥ 1000, D ≥ 4, 2D ≤ w, N′ ≥ 64, with looser constants (0.6535, 0.99999) than PROOF §9.3; `main_lower` uses
  `item4`/`item5` only through 2D ≤ w and D ≥ a′ + κ₀ + 4d + 4 for `M_ge_sq`, which the new D satisfies
  (D ≥ 2K₁ + K₂ ≥ 2a′ + 2 + 2dm + κ₀ + 1). So the claim of §3.2 about `epsB_le_gen`, `main_lower_gen` holds.
- Error: E_add/m_low = (2/1.36)b^(−2A)w^1.1535 ≤ 1.4706·w^(−0.8465) ≤ 1.48w^(−2/3) ≤ 0.0148w^(−1/3)
  (w ≥ 10⁶ from λ ≤ 10⁻³, D ≥ 1); 0.43 + 0.0148 ≤ 0.45. Correct.
- **Experiment [c1]:** at an integer b within a factor 1 + 10⁻⁹ of each threshold (not a power of 2), for S1
  (written exponents), S2, S3, d = 2, 3, k = 2, 3, 4, 8, a′ ∈ {0, 1, 3}, κ₀ ∈ {1, 2}, A ∈ {1, 2, 5}: side
  conditions, G^g ≤ b, b > 1024, hQ/hV/hp/hs (exact integers at d = 2, 60-digit logs at d = 3), K₁ + K₂ + 2 ≤ D,
  E_small ≤ b^(−(2A+1)), E_big ≤ b^(−(2A+2)): 432 sets, 0 failures.

### S3. Dyadic arcs (§1.6, §2.3): correct
- Lemma 5.1′: i = ⌊log₂ Q⌋ ≤ I_T; den(r) ≤ Qℓ < 2^(i+1)b^a′; |α − r| ≤ V_T/(Q b^w) ≤ V_{T,i} b^(−w). Correct.
- Class exponent: 2^i ≤ 2^a T^e ≤ V_T needs a ≤ c + 1 and e ≤ f (true in both tables); 2x + 3 ≤ 5x;
  b^(p_i+s_i−2) < 5·2^(a+c+4)b^(2a′+κ₀)T^(e+f) ≤ b^(2a′+κ₀+1)T^(e+f), so b^(n_i) < T^(e+f). (In ℕ: if s_i = 0 the
  factor b^(s_i−1) becomes 1 < 5x, still fine.) Correct.
- Shells: I_T + 1 ≤ N_j (log₂ b < L + 1); Σ_j (A₀ + B₀j)2^(−j) = 2A₀ + 2B₀ ⇒ E_small″ = 2^(k+1)bG^c₀N/b^m. Correct.
- §2.3: N ≤ b^(k₂+4+⌊m/L⌋) (each factor checked; the sum (a+1) + ekX ≤ 2b^(k₂+3+⌊m/L⌋)); (7/8)m ≥
  a′ + κ₀ + 2A + 2k₂ + 7 gives E_small″ ≤ b^(−(2A+1)). E_big: G^(p₀+s₀) ≤ G^c₀·(G^(k(e+f)))^m·G^(ekm) ≤
  b^(a′+κ₀+1+2(k−1)m) since G^(ek) ≤ G^(k(e+f)) ≤ b^(k−1). Correct.
- **Where g = e + f enters:** (1) the shells: justified by the class exponent; (2) the big level: there the
  exponent is still 2e + f, and it is *paid for* by doubling (k − 1)m in Y (so D ≈ 3.5× stage 2), not removed.
  The threshold condition is (K″_k) only; 5·2^(2a+c+4) ≤ b is far below it (2^25.3, 2^95.3, 2^381.3).
- The claim that ordinary `hsmall` is unsatisfiable when (2e + f)ln G ≥ ln b, and that `hsmall`, `hTmono`, `hT`
  are used only in `shells` (and `hsmall 0` once in `Generic` for 0 ≤ E_small), matches the Lean (grep).

## Recomputed tables (60-digit Newton; exact root, then rounded UP to 0.01)

ln B₀ = larger root of x = (k/(k−1))·g·ln(x + 4):

| stage | g (d = 2, 3, 4) | k = 2 | k = 4 | k = 16 | k → ∞ |
|---|---|---|---|---|---|
| S1 | 10, 46, 218 | 91.10, 587.16, 3566.71 | 54.19, 362.04, 2243.21 | 40.49, 276.59, 1734.94 | 37.18, 255.75, 1610.29 |
| S2 | 8, 34, 134 | 68.55, 409.72, 2043.31 | **40.49, 251.25, 1278.67** | 30.13, 191.29, 985.90 | 27.64, 176.70, 914.21 |
| S3 | 6, 24, 92 | 47.24, 269.31, 1323.10 | **27.64, 163.96, 824.24** | 20.47, 124.27, 633.74 | 18.75, 114.63, 587.16 |

Exact roots (k = 4): S1 54.18072, 362.03385, 2243.20303; S2 40.48056, 251.24797, 1278.66254; S3 27.63381,
163.95903, 824.23354 (base 2: 2^78.17, 2^522.30, 2^3236.26; 2^58.40, 2^362.47, 2^1844.72; 2^39.87, 2^236.54,
2^1189.12). Written x₀ = 151.375305, 946.224338, 5650.720906 reproduced. k = 3: S1 63.091, 416.930, 2567.711;
S2 47.238, 289.834, 1465.880; S3 32.335, 189.561, 946.224. k = 8: S1 44.318, 300.668, 1878.645; S2 33.019,
208.173, 1068.608; S3 22.462, 135.430, 687.517. The blueprint's entries all agree with these to within 0.006;
the differences are the rounding direction only (SLIP S1).

**Squares at b = 2^64:** (K_k) first holds at k = 8 (S1, margin (k−1)ln b − kg ln(ln b + 4) = 0.234), k = 4 (S2,
margin 8.97), k = 3 (S3, margin 18.9): the blueprint's claim is confirmed. At b = 2^59: S1 needs k = 15, S2 k = 4
(margin 0.95), S3 k = 3.

**Range conditions, d = 2, a′ = 0, κ₀ = 1, A = 1, prime-power b (λ_b = 1):**

| b | stage, k | m | K₁ | K₂ | Y | D | W | least w at C = 0 (max(W, 10⁶D²)) |
|---|---|---|---|---|---|---|---|---|
| 2^59 | S2, 4 | 7 | 57 | 114 | 28 | 316 | 1,685,672 | 9.99·10¹⁰ (2^36.5) |
| 2^59 | S3, 3 | 24 | 145 | 290 | 103 | 831 | 15,445,482 | 6.91·10¹¹ |
| 2^64 | S1, 8 | 7 | 113 | 338 | 56 | 736 | 7,117,672 | 5.42·10¹¹ |
| 2^64 | S2, 4 | 7 | 57 | 114 | 28 | 316 | 1,826,092 | 9.99·10¹⁰ |
| 2^64 | S3, 3 | 24 | 145 | 290 | 103 | 831 | 16,732,467 | 6.91·10¹¹ |

In every row the λ condition binds (W is 10⁴–10⁵ times smaller) and the least w is far below b, so A = 1 is
consistent and the range of Theorem T is non-empty; for w > b, A grows like log_b w and D linearly in A, so the
range stays non-empty. (It is a statement about P(m*) with ≥ 10¹¹ base-b digits.) D table of §2.1 confirmed:
S2 k = 4: 316, 1268, 4964; k = 16: 1240, 5048, 19832; S3 k = 4, d = 2: 1119; written D(1) = 60, 228, 1068.

## The designer's script `blueprintT_check.py`

Re-run: 9.1 s, output identical to `blueprintT_check_out.txt` up to the final "exit 0" line, 0 failures
(`check2/designer_check_rerun.txt`). What it does:
- §1 thresholds, §2 recursion, §5/§6 parameter identities: **restatements** (same formulas, re-evaluated); useful
  against arithmetic slips, not against a wrong formula. Its table printout did not catch the rounding direction.
  §5 uses only b = 2^n.
- §3 Lemma V′ and the counting inequality: a **genuine test** (random, exact), ~1,459 admissible cases; my
  adversarial version (tightest ε, largest η) agrees (worst ratio 0.25).
- §4 Theorem A′₂: a genuine but **thin** test (67 main-case sums, q ≤ 5, conclusion only, best Q over all
  Q ≤ 8δ⁻²; it does not test the proof's q or the intermediate inequalities). c4 adds 230 main-case sums and
  the intermediate steps (i)–(iii) for every admissible Dirichlet q.
- §6 class exponent: genuine (exact exponents for b = 2^n).

## What I could not check

- Theorem A′ at d ≥ 3 by experiment (small case covers every feasible M; see S2c).
- The Lean-side claims beyond the lines I read: that `big_sum`/`mid_*` copied for `CoreHypD` need no other
  change; that `epsB_le_gen`/`main_lower_gen` hypothesis lists are complete (I read `epsB_le` in full and the
  parts of `main_lower` that use `HypB`; consistent with §3.2).
- The levers of §1.9 not designed (I checked §1.9.1's arithmetic in passing: q|ξ| ≤ 12^(3/2)/2·δ⁻³M⁻²q^(−1/2) ≈
  20.8, and 84·M^(1/5) ≥ 2 + (80/3)(1 + ln 2M) at M = 256: 254.6 ≥ 195.0; not a full check).
- The "floor" (§1.8) beyond the one-digit envelope constant: it is a heuristic about this method.

## For the formalisers

1. The three paper proofs (V′, A′₂, the step) and the stage-1/3 parameter algebra passed an independent line-by-
   line check and adversarial tests; no statement in Appendix A needs to change.
2. Do not take numerical thresholds from the tables into a Lean statement without rounding up (SLIP S1); the
   statements carrying (K_k) are fine, and the k = 4 headline 2^59, 2^363, 2^1845 is valid.
3. In `low_coreHypD`, G^c₀ ≤ b^(a′+κ₀+1) and b > 1024 come from G^(e+f) ≤ b with e + f ≥ 6 (G2).
4. `vinogradov2`: the only place ηH ≥ 2 is used is 1/2 ≤ ηH/4; `main_case2` gets it from `hX1` via
   H = M − 1 ≥ M/2 (M ≥ 16).
5. `quad_main`: the constant 2⁵ (not 2¹³) comes out of the main case; 13 is forced only by `small_case` (a + c = 16).
